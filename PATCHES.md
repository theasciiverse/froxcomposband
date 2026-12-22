# Changes from upstream

This is the Asciiverse packaging of FroxComposband 7.3.2 by Gliktch
(github.com/Gliktch/froxcomposband), the maintained fork of
FrogComposband, itself grown from PosChengband, Hengband and Zangband.
`main` is upstream's `main` at commit `d6de564d` (2026-10-24, still
7.3.2, past the `v7.3.2` tag), merged on 2026-12-06, with upstream's
history; the `upstream` remote points there.

We ship the terminal (curses) version only.

## The game

Unchanged in play, apart from the content cuts below. The version line
says "(Development)" because upstream sets `VERSION_IS_DEVELOPMENT`, as in
its own release builds.

## Content

The Asciiverse catalog carries no sexual content (David, 2026-12-06), so
these are cut. Whole entries are dropped; where a gap would show or the
code needs a value, a short line in the same spirit takes the old one's
place. One commit each, from `v7.3.2-av.4`.

- **The Sexy personality** (`src/personality.c`) is `DEPRECATED`: never
  offered, rolled or taken into a Split personality, and the generated
  Personalities help skips it. Its slot stays, so the other personalities
  and saves keep their numbers; its name is now "Unused". The FAQ,
  beginner's guide, monster help, glossary and version history no longer
  mention it (`lib/help/faq.txt`, `tang.txt`, `monster.txt`,
  `glossary.txt`, `version.txt`, `vers_old.txt`).
- **The Sexy Swimsuit** (`lib/edit/k_info.txt`) has no allocation, so it
  is never generated, and is renamed Strange Garment, as is its monster
  form (`lib/edit/r_info.txt` 1283, `src/r_rag.c`, reached only by a Sexy
  Rag); the Politician's reward for the Spawning Pits
  (`lib/edit/q_spawning_pits.txt`) and the pickup rules for it
  (`lib/pref/pickpref.prf`) are cut; a startup news screen
  (`lib/file/news6.txt`) and two tile-file comments say Strange Garment;
  the FAQ answer about it and a rumour are cut.
- **Aphrodite's demigod children** (`src/demigod.c`): her description
  loses "pleasure, and procreation" and "sex appeal", the Kiss power is
  Charm, and two of its replies ("Impudent Strumpet!", "You ain't my
  type!") are cut.
- **The spell Kiss of Succubus** (`src/spells_h.c`, `src/do-spell.c`) is
  Demon's Nexus.
- **Monster names and descriptions** (`lib/edit/r_info.txt`): Moire, Queen
  of Rebma keeps her first sentence; Yibb-Tstll's quote is replaced by a
  line after Hengband's Japanese description; the Daemonette of Slaanesh
  loses her bikini; the Courts of Chaos demon loses "Nude" and "sexless";
  the Keeper of Secrets' "perverted" magic is "dark"; Jasra, Brand's
  Mistress is Jasra, Queen of Kashfa, with a new line (also in the
  speech files and `lib/help/monster.txt`).
- **Monster speech** (`lib/file/monspeak.txt`, `monfrien.txt`,
  `monfear.txt`): the sexual-orientation, "Lowbrow sex industries",
  "divine nation", orc-shop, lycra-leggings, "really naughty" and "Babes"
  lines.
- **Name lists and rumours** (`lib/file/`): Lolita, Sex Beast, Libido,
  Great god Porno, Nudeity, Chastity Belt, of Teleporno, of Hentai
  (twice), Kiss of Succubus, of the Eternal Virgin, Unsexy Whip,
  Indecent Light of Yeduson; five rumours.
- **The temple keeper** Mistress Chastity (`src/shop.c`) is Prudence the
  Modest.
- **Mutations and spells** (`src/mut_a.c`, `src/r_mummy.c`,
  `src/spells_s.c`): the Impotence mutation is Dull Channeling (staffs
  and rods feel dull), the Mummy's Curse of Impotence is the Curse of the
  Barren Tomb, and the Sterility mutation's texts lose "doing the nasty",
  "mass impotence" and "abstinence"; the rumour about the mutation uses
  its new name.
- **Change of sex** (`src/devices.c`, `src/effects.c`): the activation
  keeps its plain message; the quips after it are cut, and it no longer
  cures the old Impotence mutation.
- **Hallucination verbs** (`src/tables.c`): emasculates, molests, gropes,
  disrobes, caresses and violates.

## Build settings

`asciiverse/build.sh` configures `--with-no-install` (data read from
`./lib`) and adds `-DUSE_PRIVATE_PATHS -DPRIVATE_USER_PATH="/var/tmp"`,
the two defines `--with-private-dirs` would add (configure accepts only
one of the two options). So the game reads its data next to it and keeps
saves, scores, bones and its data cache in
`${XDG_DATA_HOME:-~/.local/share}/FroxComposband`, upstream's own
per-user folder. Then, as upstream's release does, a first run generates
the class, race and monster help pages (`scripts/release/generate-help.sh`).
That run happens once, in the x86_64 Linux build; the macOS builds take
its pages (`HELP_FROM`, `scripts/release/apply-generated-help.sh`), as
upstream's release workflow does. The helper script runs the game under
`timeout`, which macOS runners lack, so a run there made no pages.

## Windows (since v7.3.2-av.5)

Windows x64 and ARM64 get the terminal version, not upstream's graphical
`main-win.c`: the curses frontend drawing in the Windows console through
PDCurses 3.9 (`asciiverse/win-pdcurses.sh`, pinned, wide characters and
UTF-8), built in MSYS2 (UCRT64 gcc for x64, CLANGARM64 clang for ARM64)
and linked statically. There is no configure run: the build script puts
`asciiverse/autoconf-windows.h` in place as `src/autoconf.h` (only what
MinGW and PDCurses have, plus `WIN32_CONSOLE_MODE`, `USE_PRIVATE_PATHS`
and a `PRIVATE_USER_PATH`) and compiles the object lists of
`src/Makefile.src` with `main.c` and `main-gcu.c`. The help pages come
from the Linux build, as for macOS. The archive is a zip with
`froxcomposband.exe` beside `lib\`; the build works in `out-win/` (a
file named `build` is tracked here). Code changes, each for this edition
only:

- `src/main.c`: its `main()` is compiled under `WINDOWS` when
  `WIN32_CONSOLE_MODE` is set; `init_stuff()` takes the `lib` folder
  beside the `.exe` (`GetModuleFileNameA()`), wherever the game is
  started from; `create_user_dir()`, called only with `SET_UID` (never
  on Windows), is compiled only then.
- `src/main-gcu.c`: no Unix terminal driver (termios, termio, tchars), as
  on the Amiga; PDCurses handles the console. `usleep()` goes through
  `Sleep()`, as in Angband's own console code.
- `src/init2.c`: the player's files (saves, scores, bones, the data
  cache) go to `%APPDATA%\FroxComposband`, not into the install folder
  as upstream's Windows code does, since av replaces that folder on
  updates.

## Packaging

- `asciiverse/froxcomposband` (new): the start script, for the av archive
  and the system packages; runs the game from the folder that holds `lib/`.
- `asciiverse/build.sh`, `asciiverse/stage.sh`, `asciiverse/nfpm.yaml`
  (new): static Linux build in Alpine, macOS builds (both architectures on
  the Intel runner since v7.3.2-av.5, arm64 cross-built with
  `configure --host`), the av archive, and .deb/.rpm/.apk/Arch
  packages.
- `asciiverse/macos-ncursesw-config` (new): stands in for the
  `ncursesw6-config` script that configure looks for and macOS lacks.
- `asciiverse/autoconf-windows.h`, `asciiverse/win-pdcurses.sh` (new):
  the Windows build's `autoconf.h` and its PDCurses.
- `asciiverse/COPYING` (new): the repository has no licence file; this
  quotes the Moria/Angband notice its sources carry.
- `asciiverse/record-preview.py` (new): records the catalog preview.
- `.github/workflows/release.yml` (new): builds all of it on a tag.
- `.github/workflows/release-builds.yml` (removed): upstream's release
  job fires on every `v*` tag, so on our `v7.3.2-av.1` it would have built
  and published its own Windows, macOS and Linux files into our release.
- `.gitignore`: `stage/`.

## Not changed

- No graphical front ends (X11, SDL, Cocoa, `main-win.c`).
- Licence: the Moria/Angband notice, free to share but not for profit,
  hence `LicenseRef-Free-Noncommercial`.
