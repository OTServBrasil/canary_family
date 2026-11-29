-- FAMILY: Too Hot to Handle (ours, 2026-11-29): upstream had no quest log for it. Texts ours
-- (lib/others/family_too_hot.lua, FamilyTooHot.describeStory / describeShield). Mission ids 11303-11304.
local S = Storage.Quest.U12_70.TooHotToHandle

return {
	name = "Too Hot to Handle",
	startStorageId = S.Questline,
	startStorageValue = 1,
	missions = {
		{
			name = "Gnomystery Busters",
			storageId = S.Questline,
			missionId = 11303,
			startValue = 1,
			endValue = 6,
			description = function(player)
				return FamilyTooHot and FamilyTooHot.describeStory(player) or ""
			end,
		},
		{
			name = "Crystal Splinters and Protective Layer",
			storageId = S.ShieldLevel,
			missionId = 11304,
			startValue = 1,
			endValue = 7,
			description = function(player)
				return FamilyTooHot and FamilyTooHot.describeShield(player) or ""
			end,
		},
	},
}
