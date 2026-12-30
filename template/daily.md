# daily

Things to do every day across my accounts, ordered by what breaks
first if skipped. Checked against the live servers on 2026-10-05
(status notes are quoted below each section).

Quick list:

- [ ] Astrobotany: water Barbara (and shake for coins)
- [ ] tilde.town: water my botany plant, then water a neighbour's
- [ ] cosmic.voyage: write and `log` the next Genawaaboonagak entry
- [ ] tilde.town: write a feels entry

## Astrobotany: water Barbara

[Astrobotany](gemini://astrobotany.mozz.us/) is a gemini plant game,
not a tilde, but pink's `.plan` and capsule list it as something I
tend.

Amanda, the old plant, is orphaned: her TLS client certificate was
destroyed on 2026-09-23, so there is no way to sign in as that plant's
owner. Barbara is the replacement, registered to the current
certificate under the username `bren`.

- [ ] Open `gemini://astrobotany.mozz.us/app` in Lagrange with my
      current client certificate and water
- [ ] Shake the plant for coins
- [ ] Optional: water someone else's plant from the garden (each
      plant can be watered by me once every 6 hours)

The rules, from the game's source: one watering lasts 24 hours, and
the plant only grows while it has water. It is "dry" after 1 day,
wilting after 3, and dead after 5. A shake pays out at most 100 coins
(1 coin per watered hour), so shake at least every 4 days or coins
are lost. Fertilizer lasts 3 days.

Status check without logging in:

```sh
printf 'gemini://astrobotany.mozz.us/public/5b0ab14e019144de90f5540dda7829cd/m1\r\n' \
  | openssl s_client -connect astrobotany.mozz.us:1965 -quiet -servername astrobotany.mozz.us 2>/dev/null \
  | grep -E 'stage|age|water'
```

> 2026-10-05: Barbara is a brand-new seed (age 0 days). Amanda's public
> page still exists at the old URL but is permanently dry and cannot
> be watered without the lost cert.

## tilde.town: botany

```sh
ssh brennan@tilde.town
town botany
```

- [ ] Water my plant
- [ ] Visit the garden and water `~fruit`'s plant: they watered mine
      on 2026-01-15, 2026-05-01, and 2026-05-11 (`~/.botany/visitors.json`)

The rules: water every 24 hours or the plant stops growing; 5 days
without water kills it. Visitors' waterings count, so neighbours can
cover for me. A plant grown to full maturity gives the next generation
a 20% growth bonus.

> 2026-10-05: the old seed died unwatered and was harvested (recorded
> in `~/.botany/harvest_file.*`; its local copy is kept as
> `town/.botany/*.old` in this repo). A fresh generation-1 seed was
> planted on 2026-10-05. Water it daily.

## cosmic.voyage: send a log

The full procedure and the entry template are in
[wiki/genawaaboonagak.md](wiki/genawaaboonagak.md#writing-the-next-entry).
Short version:

```sh
ssh cosmic.voyage
latest                      # anything new on the relay since yesterday?
cd ~/ships/Genawaaboonagak
micro 004.txt               # next file number
wc -L 004.txt               # must be 80 or less; 67 is gopher-safe
log                         # y for the new file, type a title, confirm
```

- [ ] Run `latest` and read anything new before writing
- [ ] Write the entry, check the width, and `log` it
- [ ] Add a line for it under "decisions made" in
      [wiki/genawaaboonagak.md](wiki/genawaaboonagak.md)

Continuity so far (from the files on the server):

| file | date | Mission Day | Watcher-04 silent | relay title |
|---|---|---|---|---|
| `001.txt` | 2026-10-03 | 4388 | 41 days | Assumption of Command |
| `002.txt` | 2026-10-04 | 4391 | 44 days | Fair Third Night |
| `003.txt` | 2026-10-05 | 4393 | 46 days | A Voice in the Wash |

- Watcher-04's silence is always Mission Day minus 4347.
- 003's header, to carry forward: Ascension `07h 39m 28s`
  (+3s per entry so far), Declination `+19 deg 10'`, Distance
  `2.87 ly`, Fix `RS001 two-star`, flux `655 W/m2` (flare), sail
  `reefed double, rode`, watchers afield: twelve.
- Widths so far: 68, 61, 62.

Gotchas:

- Write on the server (or anywhere outside this repo, then `scp`).
  Never draft in `cosmic/ships/` here: `./sync.sh` uses `--delete`.
- `log` asks about every unpublished `.txt` in the directory, so keep
  drafts out of it.

## tilde.town: feels

```sh
town feels      # or: town neofeels
```

- [ ] Write today's entry

ttbp is built for one entry per day: each one is
`~/.ttbp/entries/YYYYMMDD.txt`, and writing again on the same day
edits that day's file. My config publishes to the web
(`tilde.town/~brennan/blog`) and gopher (`~/public_gopher/feels`), and
pink's `.finger` card points readers at the gopher feed.

> 2026-10-05: the latest entry is 20260924.txt, so it has been 11
> days.
