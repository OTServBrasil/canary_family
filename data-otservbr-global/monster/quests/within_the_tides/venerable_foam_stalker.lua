-- Gaia Family server: Venerable Foam Stalker (2026-12-01), Within the Tides Quest. Ours, not upstream: the special
-- foam stalker of the Great Pearl Fan Reef (one spawn by the stone snake pagoda, 33763,32776,9; TibiaWiki EN). Built
-- from the Foam Stalker file ("treat it as a regular Foam Stalker", EN) with EN health, experience, damage modifiers and
-- loot items (chances ours); its foam stalker spume always drops (BR/EN quest pages: "guaranteed").
local mType = Game.createMonsterType("Venerable Foam Stalker")
local monster = {}

monster.description = "a venerable foam stalker"
monster.experience = 3740
monster.outfit = {
	lookType = 1562,
}

monster.health = 5650
monster.maxHealth = 5650
monster.race = "blood"
monster.corpse = 39344
monster.speed = 180
monster.manaCost = 0

monster.changeTarget = {
	interval = 2000,
	chance = 0,
}

monster.flags = {
	summonable = false,
	attackable = true,
	hostile = true,
	convinceable = false,
	pushable = false,
	rewardBoss = false,
	illusionable = false,
	canPushItems = true,
	canPushCreatures = false,
	staticAttackChance = 90,
	targetDistance = 2,
	runHealth = 0,
	healthHidden = false,
	isBlockable = false,
	canWalkOnEnergy = true,
	canWalkOnFire = false,
	canWalkOnPoison = false,
}

monster.light = {
	level = 0,
	color = 0,
}

monster.voices = {
	interval = 5000,
	chance = 10,
	{ text = "splash", yell = false },
	{ text = "gurgle", yell = false },
	{ text = "dribble", yell = false },
}

monster.loot = {
	{ name = "foam stalker spume", chance = 100000 },
	{ name = "platinum coin", chance = 50000, maxCount = 5 },
	{ name = "strong mana potion", chance = 25000, maxCount = 2 },
	{ name = "coral branch", chance = 25000 },
	{ name = "white pearl", chance = 15000 },
	{ name = "black pearl", chance = 10000 },
	{ name = "small emerald", chance = 10000 },
	{ name = "soul orb", chance = 10000 },
	{ name = "remains of a fish", chance = 10000 },
	{ id = 3130, chance = 10000 }, -- twigs
	{ name = "flotsam", chance = 10000 },
	{ id = 3289, chance = 5000 }, -- staff
	{ name = "combat knife", chance = 5000 },
	{ name = "halberd", chance = 5000 },
	{ name = "spike sword", chance = 3000 },
	{ name = "mercenary sword", chance = 2000 },
	{ name = "tusk shield", chance = 2000 },
	{ name = "orichalcum pearl", chance = 2000 },
	{ id = 281, chance = 1000 }, -- giant shimmering pearl (green)
	{ name = "glacier shoes", chance = 1000 },
	{ name = "terra boots", chance = 1000 },
}

monster.attacks = {
	{ name = "melee", interval = 2000, chance = 100, minDamage = -100, maxDamage = -300 },
	{ name = "foamsplash", interval = 5000, chance = 50, minDamage = -100, maxDamage = -300 },
	{ name = "combat", interval = 2500, chance = 35, type = COMBAT_ICEDAMAGE, minDamage = -100, maxDamage = -300, length = 6, spread = 0, effect = CONST_ME_LOSEENERGY },
	{ name = "combat", interval = 2000, chance = 45, type = COMBAT_ICEDAMAGE, minDamage = -100, maxDamage = -300, range = 4, radius = 1, target = true, effect = CONST_ME_ICEATTACK, shootEffect = CONST_ANI_ICE },
	{ name = "combat", interval = 1000, chance = 15, type = COMBAT_ICEDAMAGE, minDamage = -100, maxDamage = -300, radius = 4, target = false, effect = CONST_ME_ICEAREA },
}

monster.defenses = {
	defense = 64,
	armor = 64,
	mitigation = 1.74,
	{ name = "combat", interval = 2000, chance = 20, type = COMBAT_HEALING, minDamage = 80, maxDamage = 113 },
}

monster.elements = {
	{ type = COMBAT_PHYSICALDAMAGE, percent = 0 },
	{ type = COMBAT_ENERGYDAMAGE, percent = -30 },
	{ type = COMBAT_EARTHDAMAGE, percent = 0 },
	{ type = COMBAT_FIREDAMAGE, percent = 80 },
	{ type = COMBAT_LIFEDRAIN, percent = 0 },
	{ type = COMBAT_MANADRAIN, percent = 0 },
	{ type = COMBAT_DROWNDAMAGE, percent = 0 },
	{ type = COMBAT_ICEDAMAGE, percent = 20 },
	{ type = COMBAT_HOLYDAMAGE, percent = 0 },
	{ type = COMBAT_DEATHDAMAGE, percent = 0 },
}

monster.immunities = {
	{ type = "paralyze", condition = true },
	{ type = "outfit", condition = false },
	{ type = "invisible", condition = true },
	{ type = "bleed", condition = false },
}

mType:register(monster)
