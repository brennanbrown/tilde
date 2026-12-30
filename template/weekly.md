# weekly

Things to do once a week, grouped by host. Daily tasks are in
[daily.md](daily.md). (status notes are quoted below each section).

## every host: IRC sessions

pink, club, and envs are set up for a persistent
[byobu](wiki/glossary.md#byobu) session so IRC stays connected while
I'm logged out. A server reboot kills those sessions, so check them
weekly.

- [ ] tilde.pink: `ssh -t brennan@tilde.pink byobu`, then `irssi`
- [ ] tilde.club: `ssh -t brennan@tilde.club byobu`, then `weechat`
- [ ] envs.net: `ssh -t envs.net byobu`, then `weechat`
- [ ] Optional, tilde.town: `ssh -t brennan@tilde.town byobu`, then
      `town chat` for the local `#tildetown` channel
- [ ] Detach with `F6` (not `exit`) so the session keeps running

> 2026-10-05: no tmux/byobu session and no IRC client running on any
> host.

## tilde.town

- [ ] `town mail`: read the `announce`, `meta`, and `town` mailing
      lists (subscriptions are in `~/.townlists`)
- [ ] `town bbj`: catch up on forum threads
- [ ] `cat ~/guestbook.txt` for new signatures; sign theirs back
- [ ] `town frnds` / `town chat`: see who's around and say hi
- [ ] Check the botany garden for neighbours whose plants are drying out
- [ ] Add or tend something in the [town square](wiki/townsquare.md):
      drop a file in `/town/square` or a page in
      `/town/square/public_html/` (served at tilde.town/square)
- [ ] Optional: join the town planet by creating `~/.planetfeeds` with
      your feed URL, then check with `town planet list`

> 2026-10-05: new mail in `/var/spool/mail/brennan` (last delivery
> 2026-10-03). Newest guestbook signature is `~oxis`, 2026-02-14.

## tilde.pink

The capsule source is `~/Projects/brennan.day/oldnet/pink/`, not this
repo: `pink/` here is a one-way mirror and `./sync.sh` overwrites it.

- [ ] Write a gemlog post as
      `oldnet/pink/gemlog/YYYY-MM-DD-slug.gmi`, starting with a `#`
      title line
- [ ] Add a dated link at the top of `oldnet/pink/gemlog/index.gmi`
      (`=> YYYY-MM-DD-slug.gmi YYYY-MM-DD: Title`); that date prefix is
      how gemini aggregators detect new posts
- [ ] Publish and verify:

```sh
rsync -avz --exclude='.DS_Store' ~/Projects/brennan.day/oldnet/pink/ tilde.pink:public_gemini/
printf 'gemini://tilde.pink/~brennan/gemlog/\r\n' \
  | openssl s_client -connect tilde.pink:1965 -quiet -servername tilde.pink 2>/dev/null | head -3
```

- [ ] Update `.plan`. There are two, and neither lives in
      `oldnet/pink/`, so edit them on the server: `~/.plan` (what
      `finger` shows) and `~/public_gemini/.plan` (the gemini page).
- [ ] Check `~/guestbook.txt`, and replies on Station and Gemini BBS
      (both linked from `index.gmi`)

> 2026-10-05: one gemlog post so far (2026-09-20). `public_gemini/.plan`
> says "Last updated: 2026-09-20" and still lists porting the guides,
> which are now up. No guestbook signatures yet. Two stale Amanda links
> to fix: `index.gmi` ("Amanda, my plant", in `oldnet/pink/`) and
> `public_gemini/.plan` both still point at the plant orphaned by the
> lost cert; they should point at Barbara
> (`gemini://astrobotany.mozz.us/public/5b0ab14e019144de90f5540dda7829cd/m1`).

## cosmic.voyage

- [ ] Refresh [wiki/relay.md](wiki/relay.md) with the commands at the
      bottom of that page
- [ ] `roster`: look for newly claimed ships
- [ ] `alpine`: check local mail for replies from other authors
- [ ] Before a later entry does more with the Meridian's signal, mail
      its author (`~waywardwanderer`) first: the system rules say to
      ask before entangling another author's storyline. 003 only
      overhears it so far.
- [ ] Drop into `#cosmic` on tilde.chat

## tilde.club

Mail here is forwarded to `mail@brennanbrown.ca` (`~/.forward`), so
there's no server inbox to check.

- [ ] Optional blog post: `cd ~/public_html/blog && bb post`. It
      publishes to the web, and to gopher through the
      `public_gopher/blog` symlink
- [ ] Optional: write a `~/.plan` (club has none)

> 2026-10-05: the only blog post is "Hello, World!" from 2026-01-20.
> `~/.mail/new` is empty.

## sdf.org

Login is `bren`, and SDF doesn't allow rsync, so deploy page edits with
`cat file | ssh sdf.org 'cat > ~/html/file'`.

- [ ] Review new entries in `guestbook.cgi`'s data file and remove
      spam: `ssh sdf.org 'tail -c 2000 ~/guestbook.dat'`
- [ ] Read mail in the `/mail/bren` spool with `alpine` or `mutt`
- [ ] Skim `bboard`; drop into `com`
- [ ] Optional: a `phlog` post (the gopherhole is still nearly empty)

> 2026-10-05: newest guestbook entry is from `rosie`, 2026-09-25. Mail
> spool last changed 2026-09-22.

## envs.net

- [ ] `mutt`: check mail (it lives on the IMAP server, not in `~`)
- [ ] Check twtxt mentions with the helper in `~/.bash_aliases`:
      `twtxt_mention_url https://brennan.day/twtxt.txt`
- [ ] Optional: `bbj`

## tilde.green

- [ ] Log in and read mail with `mutt`

tilde.green says it doesn't mind idle accounts; its motd only warns
about accounts that have *never* logged in, so this is a light check.

> 2026-10-05: one unread message in `/var/mail/brennan` from
> 2026-10-03 (probably the welcome mail).

## tilde.team

- [ ] Check [tilde.team/news](https://tilde.team/news/) to see whether
      shell logins are back. When they are, add a `team/` mirror to
      `sync.sh` and a row to the README table.

## this repo

Do this last, after the hosts.

- [ ] `./sync.sh` to pull every mirror
- [ ] `git status` and review the diff before committing
- [ ] Update wiki pages that drifted during the week (host pages,
      [genawaaboonagak](wiki/genawaaboonagak.md),
      [relay](wiki/relay.md))
- [ ] `./build.sh` to rebuild `docs/`

> 2026-10-05: `cosmic/ships/Genawaaboonagak/003.txt` is now mirrored
> locally.
