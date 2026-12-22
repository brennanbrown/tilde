#!/bin/sh
# Mirror tildeverse home directories into this repo.
# rsync mirrors use --delete: files removed remotely are removed here as well.
set -eu
cd "$(dirname "$0")"

rsync -az --timeout=60 --delete --exclude-from=sync.excludes brennan@tilde.town:~/ town/
# pink's public_gemini is excluded: it is the capsule's canonical source
# (push-side via the publishing.gmi rsync), not a pulled mirror.
rsync -az --timeout=60 --delete --exclude-from=sync.excludes --exclude=/public_gemini/ brennan@tilde.pink:~/ pink/
rsync -az --timeout=60 --delete --exclude-from=sync.excludes brennan@tilde.club:~/ club/
# cosmic's ~/ships entries are symlinks into /var/gopher (the QEC relay
# tree); the symlink is excluded and its target is pulled as a real dir.
rsync -az --timeout=60 --delete --exclude-from=sync.excludes --exclude=/ships/ brennan@cosmic.voyage:~/ cosmic/
rsync -azL --timeout=60 --delete brennan@cosmic.voyage:~/ships/Genawaaboonagak/ cosmic/ships/Genawaaboonagak/
rsync -az --timeout=60 --delete --exclude-from=sync.excludes brennan@envs.net:~/ envs/
rsync -az --timeout=60 --delete --exclude-from=sync.excludes brennan@tilde.green:~/ green/
rsync -az --timeout=60 --delete --exclude-from=sync.excludes brennan@rw.rs:~/ rwrs/

# SDF does not permit rsync for this account class; pull via tar over SSH.
# ~/gopher and ~/html are symlinks outside $HOME. Contents are pulled into
# sdf/gopher/ and sdf/html/, and symlinks are excluded.
ssh sdf.org 'tar czf - -C ~ --exclude=./gopher --exclude=./html --exclude=./vmail --exclude=./.terminfo.cdb .' | tar xzf - -C sdf/
ssh sdf.org 'tar czf - -C /ftp/pub/users/bren .' | tar xzf - -C sdf/gopher/
ssh sdf.org 'tar czf - -C /www/af/b/bren .' | tar xzf - -C sdf/html/
