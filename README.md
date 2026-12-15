# ORomance & Open Papyrus Patch

Skyrim SE/AE mod. Lets [ORomance Plus](https://www.nexusmods.com/skyrimspecialedition/mods/81635) 3.05 run with
[Open Papyrus](https://www.nexusmods.com/skyrimspecialedition/mods/202134) instead of Papyrus Tweaks NG.

ORomance Plus stops when `Data/SKSE/Plugins/PapyrusTweaks.dll` is missing. This patch changes that check in two of its
scripts: with Papyrus Tweaks NG the check is unchanged; with Open Papyrus it passes; with neither it stops as before.

## Contents

| Path | What |
|---|---|
| `original/Source/*.psc` | ORomance Plus 3.05's own sources, unmodified (from `ORomancePlus.bsa`). |
| `Scripts/Source/*.psc` | The patched sources. |
| `make_sources.py` | Writes `Scripts/Source` from `original/Source`; stops if the check text differs. |
| `compile_stubs/*.psc` | Interface of the ORomance Plus OVirginity patch script, for compiling only. Do not ship. |

## Build

Requirements: Creation Kit Papyrus compiler with the vanilla and SKSE script sources, and the script sources of
ORomance Plus (its other scripts, in `ORomancePlus.bsa`), ORomance, OStim Standalone, PapyrusUtil SE,
powerofthree's Papyrus Extender, iWant Widgets, Papyrus Tweaks NG and the SkyUI SDK.

```
python make_sources.py
PapyrusCompiler.exe Scripts\Source -all -f=<Data>\Source\Scripts\TESV_Papyrus_Flags.flg ^
  -i="Scripts\Source;compile_stubs;<other sources>;<Data>\Source\Scripts" -o=out\Scripts
```

Install layout:

```
Scripts/ORomanceScript.pex
Scripts/OR_SpouseTrackerPlayerAlias.pex
Scripts/Source/ORomanceScript.psc
Scripts/Source/OR_SpouseTrackerPlayerAlias.psc
```

## License

GPL-3.0. See [LICENSE](LICENSE). This program is distributed without any warranty.
The scripts are ORomance Plus by Sranger (GPL-3.0), based on ORomance by Sairion, modified by Saruzoru (2026);
they are GPL-3.0-only. `make_sources.py` and the stub: Copyright (C) 2026 Saruzoru, GPL-3.0-or-later.
