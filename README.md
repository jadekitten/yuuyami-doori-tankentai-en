# Yuuyami Doori Tankentai (PS1): English v0.9 update

An update for the English fan translation of **Yuuyami Doori Tankentai** (夕闇通り探検隊, *Twilight Street Detective Club*; Spike, PlayStation, 1999, `SLPS-02274`).

**The dialogue translation is not ours.** It comes from [Lukabratzee's project](https://github.com/Lukabratzee/yuuyami-doori-tankentai-english-translation) (v0.1-raw), which translated the script and most of the menus and worked out the game's formats. This update goes on top of that patch, so you need both. Please thank them for the script.

Both parts were made with AI. The dialogue is still a **raw machine translation**: this update repairs lines that were broken, but nobody has edited the whole script.

This repository contains no disc image. You need your own copy of the Japanese disc.

| | | |
|---|---|---|
| ![Title screen](screenshots/title.png) | ![Dialogue](screenshots/dialogue.png) | ![Town map](screenshots/town_map.png) |

## What this update adds
- **Dialogue repairs:** about 560 choice prompts had swallowed the start of the next line, five scenes had subtitles one line early or late, and one line was still in Japanese.
- **Title and logos:** English logo on the title screen, in the opening video and in the corner during story scenes, plus surname plates.
- **Opening video:** the montage captions are redrawn in English.
- **Maps:** 32 street maps, the town map and the park sign are in English. Several wrong place names are corrected.
- **Results and ending screens:** redrawn in English.
- **Credits:** both staff rolls are in English.
- **Notebook date:** now in English, month first (`5/ 6 We 19:31`).
- **Shadows (new in v0.9):** the shadows under the characters no longer turn into black bars.
- **Clearer street map (new in v0.9):** the map you open with R1 has new white lettering with a black outline, and names no longer run into each other.
- **Damaged labels:** several repaired, such as "Insert a memory card" and "Day 100".

## Applying the patch
1. Download `YDT-EN-v0.9-update.zip` from [Releases](https://github.com/jadekitten/yuuyami-doori-tankentai-en/releases/latest) and unpack it.
2. Download `YDT-EN-20261117.xdelta` from [Lukabratzee's releases](https://github.com/Lukabratzee/yuuyami-doori-tankentai-english-translation/releases) and put it in the same folder.

**Easy way (Windows, from `.bin` or `.chd`):** put `xdelta3.exe` (and `chdman.exe` for a `.chd`) in the same folder and run this in PowerShell:

```powershell
.\apply.ps1 -Source "D:\games\Yuuyami Doori Tankentai (Japan).bin"
```

It checks each step and does not change your original.

**By hand:** apply the two patches in order.

```sh
xdelta3 -d -s "Yuuyami Doori Tankentai (Japan).bin" YDT-EN-20261117.xdelta base.bin
xdelta3 -d -s base.bin YDT-EN-v0.9-update.xdelta "Yuuyami Doori Tankentai (English v0.9).bin"
```

Keep the supplied `.cue` next to the finished `.bin` and open the `.cue`.

| Image (one MODE2/2352 track) | Size | SHA-256 |
|---|---|---|
| Japanese disc (CRC32 `9d2b1afe`) | 723,656,304 | `4885915096181831537544cb5504a214b0590b50aecd1d02346576ade3e01789` |
| After the first patch (CRC32 `ced9415c`) | 728,564,928 | `2aecd9b14655b3c3eb82179afec1aae8fa45c49ccf7a3734231e63b12b099ec6` |
| Finished English v0.9 | 728,564,928 | `b99c39f708837fc68503cba6a33ad34fe2847721b88f1cff5dc9c6df5787a0b9` |

## Known limits
- **Not played through.** It was tested in an emulator from the start through the prologue to the first walking section, plus the R1 maps, the notebook (in v0.8) and the first school scenes, which were reached by skipping ahead. The later game and a real console are untested.
- Not yet seen in the running game: the repaired choice prompts, the five re-timed scenes, the round street maps, the park sign, both staff rolls and the "Day 100" label.
- Still Japanese: some text in the opening video, and writing that is part of photographs.
- Staff names and the surnames use the most likely reading and may be wrong.
- No debug menu was found in the game's files, so there is no code for one.

Reports of bugs and wrong lines are welcome in Issues.

## Legal
Fan project, not affiliated with or endorsed by the rights holders. The base translation belongs to its authors and is not included here.
