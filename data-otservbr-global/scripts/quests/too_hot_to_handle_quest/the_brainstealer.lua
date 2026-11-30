local config = {
	boss = {
		name = "The Brainstealer",
		position = Position(32499, 31124, 15),
	},
	requiredLevel = 250,
	playerPositions = {
		{ pos = Position(32530, 31122, 15), teleport = Position(32495, 31129, 15), effect = CONST_ME_TELEPORT },
		{ pos = Position(32531, 31122, 15), teleport = Position(32495, 31129, 15), effect = CONST_ME_TELEPORT },
		{ pos = Position(32532, 31122, 15), teleport = Position(32495, 31129, 15), effect = CONST_ME_TELEPORT },
		{ pos = Position(32533, 31122, 15), teleport = Position(32495, 31129, 15), effect = CONST_ME_TELEPORT },
		{ pos = Position(32534, 31122, 15), teleport = Position(32495, 31129, 15), effect = CONST_ME_TELEPORT },
	},
	specPos = {
		from = Position(32490, 31117, 15),
		to = Position(32506, 31132, 15),
	},
	exit = Position(32536, 31122, 15),
	-- FAMILY: Too Hot to Handle part 4 (2026-11-30): 15 minutes (BR) and only with crystal shield level 6 (BR/EN);
	-- the lever item and the fight's mechanics are in lib/others/family_too_hot.lua (FamilyTooHot.brain).
	timeToDefeat = 15 * 60,
	onUseExtra = function(player)
		if FamilyTooHot and Family and Family.tooHot and FamilyTooHot.level(player) < 6 then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Your crystal shield is too weak to face what lies beyond. You need shield level 6.")
			return false
		end
		return true
	end,
}

local lever = BossLever(config)
lever:position({ x = 32529, y = 31122, z = 15 })
lever:register()
