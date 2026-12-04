-- FAMILY: The Rise of Podzilla (ours, 2026-12-02): upstream had no quest log for it. Texts ours
-- (lib/others/family_podzilla.lua, FamilyPodzilla.describe). Mission ids 11311-.
local S = Storage.Quest.U13_40.Podzilla

return {
	name = "The Rise of Podzilla",
	startStorageId = S.Questline,
	startStorageValue = 1,
	missions = {
		{
			name = "The Rise of Podzilla",
			storageId = S.Questline,
			missionId = 11311,
			startValue = 1,
			endValue = 17,
			description = function(player)
				return FamilyPodzilla and FamilyPodzilla.describe(player) or ""
			end,
		},
	},
}
