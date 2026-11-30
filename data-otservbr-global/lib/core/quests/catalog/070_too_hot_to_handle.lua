-- FAMILY: Too Hot to Handle (ours, 2026-11-29): upstream had no quest log for it. Texts ours
-- (lib/others/family_too_hot.lua, FamilyTooHot.describeStory / describeShield). Mission ids 11303-11305.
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
			name = "The Brainstealer",
			storageId = S.Questline,
			missionId = 11305,
			startValue = 6,
			endValue = 7,
			description = function(player)
				if player:getStorageValue(S.Questline) >= 7 then
					return "You vanquished the Brainstealer and reported to Gnomevisor. The voices inside your head are finally silenced."
				end
				return "Something deep below the Dwelling of the Forgotten causes the madness. With a crystal shield of level 6 you can face it."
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
