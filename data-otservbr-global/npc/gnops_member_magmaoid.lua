-- FAMILY: Too Hot to Handle (2026-11-29): the GNOPS Member of the Mega Magmaoid mission (Dwelling of the Forgotten; TibiaWiki
-- BR/EN). Ours: upstream had no such NPC; the look is ours. Shown as "GNOPS Member" (one type per warzone). The
-- mission: FamilyTooHot (Too Hot to Handle part 3).
local internalNpcName = "GNOPS Member (Magmaoid)"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = "GNOPS Member"
npcConfig.description = "GNOPS Member"

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 493,
	lookHead = 0,
	lookBody = 76,
	lookLegs = 86,
	lookFeet = 95,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)

npcType.onThink = function(npc, interval)
	npcHandler:onThink(npc, interval)
end

npcType.onAppear = function(npc, creature)
	npcHandler:onAppear(npc, creature)
end

npcType.onDisappear = function(npc, creature)
	npcHandler:onDisappear(npc, creature)
end

npcType.onMove = function(npc, creature, fromPosition, toPosition)
	npcHandler:onMove(npc, creature, fromPosition, toPosition)
end

npcType.onSay = function(npc, creature, type, message)
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

keywordHandler:addKeyword({ "war" }, StdModule.say, { npcHandler = npcHandler, text = "I wish I could accompany you on your mission but i have to stay on my post." }) -- BR
keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "Your mission is clean and simple: to kill the mega-magmaoid! Well, perhaps it's not clean and neither simple but I'm sure you can do it! Take care of his special attacks though! The bad news is, it's a LOT of damage his special attacks do! The good news is it will be spread over all that are hit by it! Clever positioning is the key here! <he watches you> Man, you are as good as dead." }) -- BR

npcHandler:setMessage(MESSAGE_GREET, "Hello! Welcome to the {war} soldier!")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye.") -- ours
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye.") -- ours
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
