```
   ░██    ░██ ░██        ░██
   ░██        ░██        ░██
░████████ ░██ ░██  ░████████  ░███████  
   ░██    ░██ ░██ ░██    ░██ ░██    ░██ 
   ░██    ░██ ░██ ░██    ░██ ░█████████ 
   ░██    ░██ ░██ ░██   ░███ ░██        
    ░████ ░██ ░██  ░█████░██  ░███████  

   ░████       ░████        ░████        
  ░██ ░██ ░██ ░██ ░██  ░██ ░██ ░██ ░██   
       ░████       ░████       ░████     

```

# tilde

My files from the Tildeverse and other public-access Unix servers,
mirrored locally over SSH and tracked in git. Each top-level directory
mirrors one remote home directory (or its web/gopher space).

## Layout

| Dir | Host | URL |
|---|---|---|
| [`town/`](town/) | tilde.town | https://tilde.town/~brennan |
| [`pink/`](pink/) | tilde.pink | gemini://tilde.pink/~brennan |
| [`club/`](club/) | tilde.club | https://tilde.club/~brennan |
| [`green/`](green/) | tilde.green | https://tilde.green/~brennan |
| [`sdf/`](sdf/) | sdf.org | http://bren.sdf.org |
| [`cosmic/`](cosmic/) | cosmic.voyage | https://cosmic.voyage/Genawaaboonagak |
| [`envs/`](envs/) | envs.net | https://envs.net/~brennan |
| [`rwrs/`](rwrs/) | rw.rs | https://rw.rs/~brennan |
| [`smolpub/`](smolpub/) | smol.pub | https://brennan.smol.pub |
| [`listings/`](listings/) | nightfall.city | https://nightfall.city/shore/brennan/ |

### [`town/`](town/): tilde.town

A social pubnix started in 2014 by ~vilmibm: an intentional community
built around shared tools and interaction rather than web hosting. The
account I currently use most.

- [`public_html/`](town/public_html/): homepage
- [`.ttbp/`](town/.ttbp/): [ttbp](https://github.com/modgethanc/ttbp)
  ("tilde.town blogging platform") feels blog: entries, rendered HTML
  ([`www/`](town/.ttbp/www/)), and gopher output
- [`.botany/`](town/.botany/): tilde.town plant game data
- [`.prosaic/`](town/.prosaic/): poetry-generation templates (haiku,
  sonnet, etc.)
- [`public_gopher/`](town/public_gopher/),
  [`public_gemini/`](town/public_gemini/): gopherhole and capsule roots
- [`guestbook.txt`](town/guestbook.txt),
  [weechat](town/.config/weechat/)/[micro](town/.config/micro/)/[elinks](town/.config/elinks/)
  configs, assorted dotfiles

### [`pink/`](pink/): tilde.pink

A Gemini-first tilde: the community centers on capsules and gemlogs
rather than traditional http web hosting.

- [`public_gemini/`](pink/public_gemini/): canonical source of my main
  Gemini capsule: gemlog, guides (*Beginner's Guide to Gemini*,
  *Blogging on Gemini*, *Publishing Workflow*), poetry, book/film/music
  shelf pages, and [`.plan`](pink/public_gemini/.plan)/[`.project`](pink/public_gemini/.project)/[`.finger`](pink/public_gemini/.finger).
  Unlike the other mirrors this directory is push-side: `sync.sh`
  excludes it, and deploys run the other way with
  `rsync -avz pink/public_gemini/ tilde.pink:public_gemini/`
- [`pink-old/`](pink-old/): archived previous version of the capsule
- [`public_gopher/`](pink/public_gopher/): gopherhole
- [`.byobu/`](pink/.byobu/), `.irssi/`,
  [`.config/micro/`](pink/.config/micro/): shell session and editor
  configs

### [`club/`](club/): tilde.club

The server that kicked off the 2014 tilde revival; a general-purpose
community pubnix with web, gopher, and gemini spaces.

- [`public_html/`](club/public_html/): homepage plus a bashblog-style
  blog ([`blog/`](club/public_html/blog/), with
  [`feed.rss`](club/public_html/blog/feed.rss) and
  [`gophermap`](club/public_html/blog/gophermap))
- [`public_gopher/blog`](club/public_gopher/blog),
  [`public_gemini/`](club/public_gemini/): mirrors of the same posts
- [`sieve/`](club/sieve/): mail filter rules
- [`.byobu/`](club/.byobu/),
  [weechat](club/.config/weechat/)/irssi/[micro](club/.config/micro/)
  configs

### [`sdf/`](sdf/): SDF Public Access UNIX

The oldest and largest pubnix around: a non-profit public-access UNIX
system running since 1987 (as a BBS, shells since the 90s), on NetBSD.
Login is `bren`, not `brennan`. SDF keeps nearly nothing in `$HOME`; the
content sits at paths symlinked from `~`, and those targets are mirrored
into local directories instead:

- [`html/`](sdf/html/) ← `/www/af/b/bren`: the bren.sdf.org site (plain
  HTML+CSS, geek code, public keys page,
  [`guestbook.cgi`](sdf/html/guestbook.cgi))
- [`gopher/`](sdf/gopher/) ← `/ftp/pub/users/bren`: gopherhole

### [`cosmic/`](cosmic/): cosmic.voyage

A tilde built around a collaborative science-fiction story. My ship,
`Genawaaboonagak`, is at `~/ships/Genawaaboonagak` on the server, a
symlink into `/var/gopher/` (the relay's publish tree). `sync.sh` pulls
its target into [`cosmic/ships/`](cosmic/ships/), similar to SDF's
symlinked dirs.

### [`envs/`](envs/): envs.net

A well-established German pubnix with a large service roster: shell
accounts, mail, chat, and web/gemini/gopher hosting. Configured for
mail and chat (mutt, weechat, byobu);
[`public_html/`](envs/public_html/) pages generated from `template/`.

### [`green/`](green/): tilde.green

A small general-purpose tilde community pubnix.
[`public_html/`](green/public_html/) pages generated from `template/`.

### [`rwrs/`](rwrs/): rw.rs

The "random web server": an open-source tildeverse pubnix (Debian,
running since 2019) with a 199X aesthetic. Minimal box: no `micro`, no
`byobu`; publishing is just `~/public_html`. Pages generated from
`template/`.

### [`melonland/`](melonland/): MelonLand Everyone Site

Local source for [my MelonLand Everyone page](https://everyone.melonland.net/brennan).
MelonLand pages are published manually by pasting `index.html` into the
authenticated pad editor; this directory is not pushed by `sync.sh`.
Raster assets hotlinked by the page are stored in
[`town/public_html/melonland/`](town/public_html/melonland/) and deployed
to `https://tilde.town/~brennan/melonland/` with:

```sh
rsync -avz town/public_html/melonland/ brennan@tilde.town:~/public_html/melonland/
```

### [`template/`](template/): shared pubnix pages

Source of truth for the accounts **green**, **cosmic**, **envs**, 
**rwrs**; town/club/sdf have their own pages, and pink is
gemini-only):

- [`tilde.css`](template/tilde.css): shared stylesheet, copied into each
  `public_html/`; per-host tint via `<body class="envs|green|cosmic">`
- [`pages/`](template/pages/): shared body of pages in Markdown
- [`art/`](template/art/): per-host ASCII banner for the index page
- [`skel.html`](template/skel.html): page skeleton (`{{TOKEN}}`
  placeholders)
- [`generate.py`](template/generate.py): host registry (the `HOSTS`
  table) plus generator

Run:

```sh
python3 template/generate.py
```

to (re)write each host's `public_html/{index,writing,keys,support}.html`
and copy `tilde.css`. Edit the template files, re-run, re-upload.

### [`smolpub/`](smolpub/): smol.pub capsule source

A hosted publishing service for the small web rather than a shell
pubnix: gemini/gopher/web pages are managed through its web UI. This
dir is the local source for `gemini://brennan.smol.pub`: capsule pages
(`home.gmi`, `about.gmi`, `links.gmi`, `gemini-guide.gmi`), gemtext
versions of site posts in [`posts/`](smolpub/posts/), Smol Pub
header/footer in [`templates/`](smolpub/templates/), admin/public CSS in
[`theme/`](smolpub/theme/), and [`setup.md`](smolpub/setup.md)
describing the Smol Pub knobs.

### [`scripts/`](scripts/)

- [`convert-to-gemtext.js`](scripts/convert-to-gemtext.js): Markdown →
  Gemtext converter (`node scripts/convert-to-gemtext.js in.md out.gmi`)

### [`listings/`](listings/)

Nightfall City is a fictional-city-themed indie web directory; the
"shore" lists residents' sites. Descriptions submitted to web
directories and webrings:
[`brennan-day.txt`](listings/brennan-day.txt) (Writer's Lane),
[`nightfall.txt`](listings/nightfall.txt) (Nightfall City).

## Syncing

```sh
./sync.sh
```

- Most hosts pull with `rsync -az --delete
  --exclude-from=`[`sync.excludes`](sync.excludes). `--delete` makes
  these mirrors, not archives: files removed remotely are removed here
  too. Edit `sync.excludes` to skip paths.
- **cosmic** does the same for `~`, plus a follow-the-symlink pull for
  its ship dir.
- **pink** additionally excludes `public_gemini/` and can be deployed
  with `rsync -avz pink/public_gemini/ tilde.pink:public_gemini/`
- **sdf** doesn't allow rsync for this account class, so it pulls via
  `ssh ... tar`. The `~/gopher` and `~/html` symlinks are excluded from
  the home tarball so re-syncs do not overwrite the
  [`gopher/`](sdf/gopher/)/[`html/`](sdf/html/) dirs; `~/vmail` and the
  generated `.terminfo.cdb` are excluded as credentials/tool clutter.
  Deploy a changed page with `cat file | ssh bren@sdf.org 'cat > ~/html/file'`.

## Not tracked

[`.gitignore`](.gitignore) ignores credentials (`.ssh/`, `.gnupg/`,
`.keychain/`, weechat `sec.conf`/`irc.conf`, `.pinerc`, `.muttrc`, and
similar), mail, logs and shell histories, caches, OS clutter, and
private local directories.

## License

AGPL-3.0-or-later, see [`LICENSE`](LICENSE). Dotfiles and configs keep
their original licenses.
