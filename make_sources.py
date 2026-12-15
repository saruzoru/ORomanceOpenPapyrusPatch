# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (C) 2026 Saruzoru

"""Write the patched .psc sources from ORomance Plus 3.05's own sources.

original/Source/*.psc  (from ORomancePlus.bsa, scripts/source)  ->  Scripts/Source/*.psc

Only the Papyrus Tweaks NG check changes: it also accepts Open Papyrus. Stops if the
original text is not found exactly once (other ORomance Plus version).
Run: python make_sources.py   (build_release.py runs it too)
"""
import pathlib
import re
import sys

HERE = pathlib.Path(__file__).resolve().parent
ORIG = HERE / "original" / "Source"
OUT = HERE / "Scripts" / "Source"

MESSAGE = "ORomance Plus: Papyrus Tweaks NG or Open Papyrus is not installed. Exit the game and install one of them."

HEADER = (
    "; SPDX-License-Identifier: GPL-3.0-only\n"
    "; ORomance Plus 3.05 script by Sranger (GPL-3.0), https://www.nexusmods.com/skyrimspecialedition/mods/81635\n"
    "; Modified 2026-12-14 by Saruzoru for ORomance & Open Papyrus Patch: the Papyrus Tweaks NG check also\n"
    "; accepts Open Papyrus. No other change.\n"
)

EDITS = {
    "ORomanceScript.psc": (
        '\tif !(MiscUtil.FileExists("Data/SKSE/Plugins/PapyrusTweaks.dll"))\n'
        '\t\tdebug.MessageBox("ORomance Plus: You did not install Papyrus Tweaks NG. Please exit the game, cand try again.")\n'
        '\t\treturn\n'
        '\tendif\n'
        '\tint[] PTVersion = PapyrusTweaks.GetPapyrusTweaksVersion()\n'
        '\tif !IsVersionAtLeast(PTVersion)\n'
        '\t\tdebug.MessageBox("ORomance Plus: You have too old a version of Papyrus Tweaks NG. Please use at least version 4.1.1 , you have version:" + PapyrusTweaks.GetPapyrusTweaksVersion())\n'
        '\t\treturn\n'
        '\tendif\n',
        '\tif MiscUtil.FileExists("Data/SKSE/Plugins/PapyrusTweaks.dll")\n'
        '\t\tint[] PTVersion = PapyrusTweaks.GetPapyrusTweaksVersion()\n'
        '\t\tif !IsVersionAtLeast(PTVersion)\n'
        '\t\t\tdebug.MessageBox("ORomance Plus: You have too old a version of Papyrus Tweaks NG. Please use at least version 4.1.1 , you have version:" + PapyrusTweaks.GetPapyrusTweaksVersion())\n'
        '\t\t\treturn\n'
        '\t\tendif\n'
        '\telseif !MiscUtil.FileExists("Data/SKSE/Plugins/OpenPapyrus.dll")\n'
        f'\t\tdebug.MessageBox("{MESSAGE}")\n'
        '\t\treturn\n'
        '\tendif\n'),
    "OR_SpouseTrackerPlayerAlias.psc": (
        '\tif !(MiscUtil.FileExists("Data/SKSE/plugins/PapyrusTweaks.dll"))\n'
        '\t\tdebug.MessageBox("ORomance Plus: You did not install Papyrus Tweaks NG. Please exit the game, carefully re-read the installation instructions and requirements, and start a new game to avoid save issues.")\n'
        '\t\treturn\n'
        '\tendif\n'
        '\tint[] PTVersion = PapyrusTweaks.GetPapyrusTweaksVersion()\n'
        '\tif !IsVersionAtLeast(PTVersion)\n'
        '\t\tdebug.MessageBox("ORomance Plus: You have too old a version of Papyrus Tweaks NG. Please use at least version 4.1.1 , you have version:" + PapyrusTweaks.GetPapyrusTweaksVersion())\n'
        '\t\treturn\n'
        '\tendif\n',
        '\tif MiscUtil.FileExists("Data/SKSE/plugins/PapyrusTweaks.dll")\n'
        '\t\tint[] PTVersion = PapyrusTweaks.GetPapyrusTweaksVersion()\n'
        '\t\tif !IsVersionAtLeast(PTVersion)\n'
        '\t\t\tdebug.MessageBox("ORomance Plus: You have too old a version of Papyrus Tweaks NG. Please use at least version 4.1.1 , you have version:" + PapyrusTweaks.GetPapyrusTweaksVersion())\n'
        '\t\t\treturn\n'
        '\t\tendif\n'
        '\telseif !MiscUtil.FileExists("Data/SKSE/Plugins/OpenPapyrus.dll")\n'
        f'\t\tdebug.MessageBox("{MESSAGE}")\n'
        '\t\treturn\n'
        '\tendif\n'),
}


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    for name, (old, new) in EDITS.items():
        text = (ORIG / name).read_bytes().decode("cp1252").replace("\r\n", "\n")
        # the original has trailing spaces on some lines: allow them in the match, keep the rest of the file as is
        pat = re.compile("".join(re.escape(ln) + r"[ \t]*\n" for ln in old.split("\n")[:-1]))
        found = pat.findall(text)
        if len(found) != 1:
            sys.exit(f"{name}: Papyrus Tweaks check found {len(found)} times, expected 1")
        text = HEADER + pat.sub(lambda m: new, text)
        (OUT / name).write_bytes(text.replace("\n", "\r\n").encode("cp1252"))
        print("wrote", OUT / name)


if __name__ == "__main__":
    main()
