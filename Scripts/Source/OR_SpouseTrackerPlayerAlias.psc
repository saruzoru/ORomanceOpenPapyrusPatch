; SPDX-License-Identifier: GPL-3.0-only
; ORomance Plus 3.05 script by Sranger (GPL-3.0), https://www.nexusmods.com/skyrimspecialedition/mods/81635
; Modified 2026-12-14 by Saruzoru for ORomance & Open Papyrus Patch: the Papyrus Tweaks NG check also
; accepts Open Papyrus. No other change.
ScriptName OR_SpouseTrackerPlayerAlias extends ReferenceAlias

bool HMA_Patch_Installed = false
Float version = 3.03
bool OROVirginityReflowered_Installed = false

Event OnInit()
	if Game.isPluginInstalled("ORomancePlus_HMA.esp")
		HMA_Patch_Installed = true
	endif
	Quest ORomanceQuest = Quest.getQuest("ORomanceQuest")
	ORomanceScript ORScript = ORomanceQuest as ORomanceScript
	if Game.IsPluginInstalled("ORomancePlus_OVirginityReflowered_Patch.esp") && !OROVirginityReflowered_Installed
    	ORScript.setOVirginityScript()
    	Debug.notification("ORomance Plus OVirginity Reflowered Patch installed!")
    	OROVirginityReflowered_Installed = true
    endif 
EndEvent

Event OnPlayerLoadGame()

  	HandleInstallOrUpdates()
EndEvent

Function HandleInstallOrUpdates()
	if !(MiscUtil.FileExists("Data/Sound/fx/ORomance/ui/fail.wav"))
		debug.MessageBox("You did not install the original ORomance mod. Please exit the game, carefully re-read the installation instructions and requirements, and and start a new game to avoid save issues.")
		return
	endif
	if !(MiscUtil.FileExists("Data/SKSE/Plugins/po3_PapyrusExtender.dll"))
		debug.MessageBox("ORomance Plus: You did not install Papyrus Extender. Please exit the game, carefully re-read the installation instructions and requirements, and start a new game to avoid save issues.")
		return
	endif
	if !(MiscUtil.FileExists("Data/SKSE/Plugins/po3_Tweaks.dll"))
		debug.MessageBox("ORomance Plus: You did not install po3 Tweaks, which is a dependency for Papyrus Extender. Please exit the game, carefully re-read the installation instructions and requirements, and start a new game to avoid save issues.")
		return
	endif
	if MiscUtil.FileExists("Data/SKSE/plugins/PapyrusTweaks.dll")
		int[] PTVersion = PapyrusTweaks.GetPapyrusTweaksVersion()
		if !IsVersionAtLeast(PTVersion)
			debug.MessageBox("ORomance Plus: You have too old a version of Papyrus Tweaks NG. Please use at least version 4.1.1 , you have version:" + PapyrusTweaks.GetPapyrusTweaksVersion())
			return
		endif
	elseif !MiscUtil.FileExists("Data/SKSE/Plugins/OpenPapyrus.dll")
		debug.MessageBox("ORomance Plus: Papyrus Tweaks NG or Open Papyrus is not installed. Exit the game and install one of them.")
		return
	endif
	if !(MiscUtil.FileExists("Data/SKSE/Plugins/Fuz Ro D'oh.dll"))
		debug.MessageBox("You did not install Fuz Ro D'oh. Please exit the game, carefully re-read the installation instructions and requirements, and start a new game to avoid save issues.")
		return
	endif
	if !HMA_Patch_Installed
		if Game.isPluginInstalled("ORomancePlus_HMA.esp")

	        HMA_Patch_Installed = true
	        debug.notification("ORomance Plus HMA Patch detected!")
	    endif
    endif

    Quest ORomanceQuest = Quest.getQuest("ORomanceQuest")
    ORomanceScript ORScript = ORomanceQuest as ORomanceScript

    if Game.IsPluginInstalled("OStim.esp")
    	if ORScript.bridge == None
	    	ORScript.bridge = ORomanceQuest as oromanceostimscript
			(ORScript.bridge).startup()
			(ORScript.bridge).onload()
			debug.notification("Setting up Ostim for ORomance Plus")
		endif
    endif
    if Game.IsPluginInstalled("ORomancePlus_OVirginityReflowered_Patch.esp") && !OROVirginityReflowered_Installed
    	ORScript.setOVirginityScript()
    	Debug.notification("ORomance Plus OVirginity Reflowered Patch installed!")
    	OROVirginityReflowered_Installed = true
    endif

   	if version < 2.07
    	Quest ORomanceSpouseTrackerQuest = Quest.getQuest("ORomanceSpouseTrackerQuest")
		ORomanceSpouseHouseScript TrackerScript = ORomanceSpouseTrackerQuest as ORomanceSpouseHouseScript
		ReferenceAlias[] newSpouseArray = new ReferenceAlias[11]
		int i = 0
		while (i < (TrackerScript.SpouseAliasArray).length)
			newSpouseArray[i] = (TrackerScript.SpouseAliasArray)[i]
			i = i + 1
		endwhile
		;spouses 8-11 (4) onward
		newSpouseArray[i + 1] = ORomanceSpouseTrackerQuest.getAlias(88) as ReferenceAlias
		newSpouseArray[i + 2] = ORomanceSpouseTrackerQuest.getAlias(89) as ReferenceAlias
		newSpouseArray[i + 3] = ORomanceSpouseTrackerQuest.getAlias(90) as ReferenceAlias
		newSpouseArray[i + 4] = ORomanceSpouseTrackerQuest.getAlias(91) as ReferenceAlias
		TrackerScript.SpouseAliasArray = newSpouseArray
    	debug.trace("OR_SpouseTrackerPlayerAlias: " + TrackerScript.SpouseAliasArray)
    	;need to update HouseArrays 1 - 7
    	
    	TrackerScript.SpouseHouseArray = updateSpouseHousearray(ORomanceSpouseTrackerQuest, TrackerScript.SpouseHouseArray, 0)
    	TrackerScript.SpouseHouseArray2 = updateSpouseHousearray(ORomanceSpouseTrackerQuest, TrackerScript.SpouseHouseArray2, 1)
    	TrackerScript.SpouseHouseArray3 = updateSpouseHousearray(ORomanceSpouseTrackerQuest, TrackerScript.SpouseHouseArray3, 2)
    	TrackerScript.SpouseHouseArray4 = updateSpouseHousearray(ORomanceSpouseTrackerQuest, TrackerScript.SpouseHouseArray4, 3)
    	TrackerScript.SpouseHouseArray5 = updateSpouseHousearray(ORomanceSpouseTrackerQuest, TrackerScript.SpouseHouseArray5, 4)
    	TrackerScript.SpouseHouseArray6 = updateSpouseHousearray(ORomanceSpouseTrackerQuest, TrackerScript.SpouseHouseArray6, 5)
    	TrackerScript.SpouseHouseArray7 = updateSpouseHousearray(ORomanceSpouseTrackerQuest, TrackerScript.SpouseHouseArray7, 6)

    	debug.notification("ORomance version update 2.07") 
    	version = 2.07
   	endif
   	if (version >= 2.07) && version < 2.09
    	ORScript.ORUnregisterAllKeys()
    	OUIScript UIScript = ORomanceQuest as OUIScript
    	UIScript.OUIUnregisterAllKeys()

    	;re-register
    	;ORKey 0x006E6A
    	int ORKey = ((game.GetFormFromFile(0x006E6A, "ORomance.esp") as GlobalVariable).GetValueInt())
    	ORScript.ORRegisterKey( ORKey )
    	;GVORLeft 0x73D2
    	int ORLeft = ((game.GetFormFromFile(0x73D2, "ORomance.esp" ) as GlobalVariable).GetValueInt())
    	UIScript.OUIRegisterKey( ORLeft)
		;GVORRight 0x73D3
		int ORRight = ((game.GetFormFromFile(0x73D3, "ORomance.esp") as GlobalVariable).GetValueInt())
		UIScript.OUIRegisterKey( ORRight )
		;GVORAcceptKey 0x0F47
		int ORAcceptKey = ((game.GetFormFromFile( 0x0F47, "ORomancePlus.esp") as GlobalVariable).GetValueInt())
		UIScript.OUIRegisterKey( ORAcceptKey )
    	version = 2.09
    	debug.notification("ORomance Plus upgraded to version 2.09")
    endif
    if version < 3.03
    	if Game.IsPluginInstalled("OStim.esp")
	    	if ORScript.bridge != None
		    	ORScript.bridge = ORomanceQuest as oromanceostimscript
		    	(ORScript.bridge).startup()
				(ORScript.bridge).onload()
			endif
		endif
		debug.notification("Applying ORomance Plus v3.03 update")
		version = 3.03
    endif
EndFunction

ReferenceAlias[] Function updateSpouseHousearray(Quest ORomanceSpouseTrackerQuest, ReferenceAlias[] houseArray, int offset)
	int i = 0
	ReferenceAlias[] newHouseArray = new ReferenceAlias[18]
   while (i < 9)
   	newHouseArray[i] = houseArray[i]
    	i = i + 1
   endwhile

   if offset == 0
  		newHouseArray[9] = ORomanceSpouseTrackerQuest.getAlias(87) as ReferenceAlias
  	else
  		newHouseArray[9] = ORomanceSpouseTrackerQuest.getAlias(87 + 8 + offset) as ReferenceAlias
  	endif
	newHouseArray[10] = ORomanceSpouseTrackerQuest.getAlias(134 + offset) as ReferenceAlias
	newHouseArray[11] = ORomanceSpouseTrackerQuest.getAlias(145 + offset) as ReferenceAlias
	newHouseArray[12] = ORomanceSpouseTrackerQuest.getAlias(156 + offset) as ReferenceAlias
	newHouseArray[13] = ORomanceSpouseTrackerQuest.getAlias(167 + offset) as ReferenceAlias
	newHouseArray[14] = ORomanceSpouseTrackerQuest.getAlias(178 + offset) as ReferenceAlias
	newHouseArray[15] = ORomanceSpouseTrackerQuest.getAlias(189 + offset) as ReferenceAlias
	newHouseArray[16] = ORomanceSpouseTrackerQuest.getAlias(200 + offset) as ReferenceAlias
	newHouseArray[17] = ORomanceSpouseTrackerQuest.getAlias(211 + offset) as ReferenceAlias

	return newHouseArray
EndFunction


;Papyrus Tweaks NG version check function helper, check if at least ver 4.1.1
bool Function IsVersionAtLeast(int[] PTversion)
	if PTversion.Length < 3
		return false
	endif

	; Major version
	if PTversion[0] > 4
		return true
	elseif PTversion[0] < 4
		return false
	endif

	; Minor version
	if PTversion[1] > 1
		return true
	elseif PTversion[1] < 1
		return false
	endif

	; Patch version
	return PTversion[2] >= 1
EndFunction