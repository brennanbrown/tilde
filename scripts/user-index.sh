#!/bin/sh
# Build a browseable index of user sites across the pubnixes.
# Writes browse/index.html + browse/index.gmi: one section per host,
# users sorted by most-recently-touched index file. Slow (a few
# minutes) because it stats remote dirs over ssh.
set -u
cd "$(dirname "$0")/.."
OUT=browse
mkdir -p "$OUT"
SSH="ssh -n -o BatchMode=yes -o ConnectTimeout=5"

# web spaces: "host display-name url-base index-glob"
WEB="tilde.town|tilde.town|https://tilde.town/~
tilde.club|tilde.club|https://tilde.club/~
envs.net|envs.net|https://envs.net/~
tilde.green|tilde.green|https://tilde.green/~
rw.rs|rw.rs|https://rw.rs/~
cosmic.voyage|cosmic.voyage|https://cosmic.voyage/~"

DATA=/tmp/user-index.$$
: > "$DATA"

collect_web() { # host base
  users=$($SSH "$1" 'ls -lt /home/*/public_html/index.*' 2>/dev/null \
    | sed -n 's|.*/home/\([^/]*\)/.*|\1|p' | awk '!seen[$1]++' | head -50)
  for u in $users; do echo "$1|$2$u/|~$u" >> "$DATA"; done
}

echo "$WEB" | while IFS='|' read -r host name base; do
  echo "== $name"
  collect_web "$host" "$base"
done

# pink: web + gemini (+ gopher, same ~ path)
echo "== tilde.pink"
for u in $($SSH tilde.pink 'ls -lt /home/*/public_html/index.*' 2>/dev/null \
    | sed -n 's|.*/home/\([^/]*\)/.*|\1|p' | awk '!seen[$1]++' | head -30); do
  echo "tilde.pink|https://tilde.pink/~$u/|~$u" >> "$DATA"
done
for u in $($SSH tilde.pink 'ls -lt /home/*/public_gemini/index.gmi' 2>/dev/null \
    | sed -n 's|.*/home/\([^/]*\)/.*|\1|p' | awk '!seen[$1]++' | head -40); do
  echo "tilde.pink|gemini://tilde.pink/~$u|~$u (gemini)" >> "$DATA"
done

# sdf: webdirs are /www/<grp>/<letter>/<user> -> http://user.sdf.org
echo "== sdf.org (af group sample)"
for u in $($SSH sdf.org 'ls -lt /www/af/*/*/index.html' 2>/dev/null \
    | sed -n 's|.*/www/af/./\([^/]*\)/.*|\1|p' | head -25); do
  echo "sdf.org|http://$u.sdf.org|~$u" >> "$DATA"
done

# ---- html ----
{
cat <<'HDR'
<!doctype html><html><head><meta charset="utf-8">
<title>tilde user sites</title>
<style>
body{background:#121212;color:#f2f2f2;font:15px/1.5 ui-monospace,monospace;
max-width:56em;margin:2em auto;padding:0 1em}
a{color:#86baff;text-decoration:none} a:hover{color:#00e5ff}
h1{color:#de8296} h2{color:#e8a468;border-bottom:1px solid #333;padding-bottom:.2em}
li{margin:.15em 0;list-style:square} ul{padding-left:1.4em}
.mut{color:#b3b3b3;font-size:.9em} .gem a{color:#00e5ff}
</style></head><body>
<h1>tilde user sites</h1>
HDR
printf '<p class="mut">generated %s by scripts/user-index.sh; sorted by\nnewest index file first. gemini links need a gemini client.</p>\n' \
  "$(date '+%Y-%m-%d %H:%M')"
last=""
grep . "$DATA" | while IFS='|' read -r host url label; do
  if [ "$host" != "$last" ]; then
    [ -n "$last" ] && echo "</ul>"
    echo "<h2>$host</h2><ul>"
    last="$host"
  fi
  cls=""; case "$url" in gemini:*) cls=' class="gem"';; esac
  echo "<li$cls><a href=\"$url\">$label</a></li>"
done
echo "</ul></body></html>"
} > "$OUT/index.html"

# ---- gemini ----
{
echo "# tilde user sites"
echo
echo "Generated $(date '+%Y-%m-%d'). Sorted by newest index file."
last=""
grep . "$DATA" | while IFS='|' read -r host url label; do
  if [ "$host" != "$last" ]; then
    echo; echo "## $host"; echo
    last="$host"
  fi
  echo "=> $url $label"
done
} > "$OUT/index.gmi"

count=$(grep -c . "$DATA")
rm -f "$DATA"
echo "wrote $OUT/index.html + $OUT/index.gmi ($count links)"
