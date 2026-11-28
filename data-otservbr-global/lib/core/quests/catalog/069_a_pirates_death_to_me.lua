-- FAMILY: A Pirate's Death to Me (ours, 2026-11-28): upstream had no quest log for it. Texts ours
-- (lib/others/family_pirate_death.lua, FamilyPirateDeath.describe). Mission id 11302.
local S = Storage.Quest.U8_7.APiratesDeathToMe

return {
	name = "A Pirate's Death to Me",
	startStorageId = S.Mark,
	startStorageValue = 1,
	missions = {
		{
			name = "The Ghost Captain's Crew",
			storageId = S.Mark,
			missionId = 11302,
			startValue = 1,
			endValue = 5,
			description = function(player)
				return FamilyPirateDeath and FamilyPirateDeath.describe(player) or "Ask Smaralda south of the Thais lighthouse for a soul seeing."
			end,
		},
	},
}
