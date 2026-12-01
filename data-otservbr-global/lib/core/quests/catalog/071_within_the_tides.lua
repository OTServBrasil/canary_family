-- FAMILY: Within the Tides (ours, 2026-12-01): upstream had no quest log for it. Texts ours
-- (lib/others/family_within_the_tides.lua, FamilyTides.describe). Mission ids 11306-11310.
local S = Storage.Quest.U12_90.WithinTheTides

return {
	name = "Within the Tides",
	startStorageId = S.Questline,
	startStorageValue = 1,
	missions = {
		{
			name = "Of Feathers and Flowers",
			storageId = S.Questline,
			missionId = 11306,
			startValue = 1,
			endValue = 6,
			description = function(player)
				return FamilyTides and FamilyTides.describe(player) or ""
			end,
		},
		{
			name = "Coastal Concerns",
			storageId = S.Coastal,
			missionId = 11307,
			startValue = 1,
			endValue = 6,
			description = function(player)
				return FamilyTides and FamilyTides.describeCoastal(player) or ""
			end,
		},
		{
			name = "Mountainous Matters",
			storageId = S.Udu,
			missionId = 11308,
			startValue = 1,
			endValue = 5,
			description = function(player)
				return FamilyTides and FamilyTides.describeObservatory(player) or ""
			end,
		},
		{
			name = "Star-Crossed Lovers",
			storageId = S.Lovers,
			missionId = 11309,
			startValue = 1,
			endValue = 4,
			description = function(player)
				return FamilyTides and FamilyTides.describeLovers(player) or ""
			end,
		},
		{
			name = "Mountainous Matters II",
			storageId = S.Eggs,
			missionId = 11310,
			startValue = 1,
			endValue = 8,
			description = function(player)
				return FamilyTides and FamilyTides.describeEggs(player) or ""
			end,
		},
	},
}
