-- FAMILY: Too Hot to Handle (2026-11-29): Gnomonster (Antrum of the Fallen, Swarm Madness; TibiaWiki BR/EN). Ours: upstream had no such NPC; the
-- look is ours. The lever and the rooms: FamilyTooHot.swarm.
local internalNpcName = "Gnomonster"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 2

npcConfig.outfit = {
	lookType = 493,
	lookHead = 114,
	lookBody = 114,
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

keywordHandler:addKeyword({ "mission" }, StdModule.say, { npcHandler = npcHandler, text = "In this remarkable area these crystal splinters can be salvaged. For that reason you have to slay all {creatures} there first." }) -- BR
keywordHandler:addKeyword({ "creatures" }, StdModule.say, { npcHandler = npcHandler, text = "These monsters seem to behave in an {extraordinary} way. All of them can be seen as one huge organism, like a swarm." }) -- BR
keywordHandler:addKeyword({ "extraordinary" }, StdModule.say, { npcHandler = npcHandler, text = "They bear a certain kind of immortality. If you kill one of them, it will be in resurrected within a short time." }) -- BR

npcHandler:setMessage(MESSAGE_GREET, "Hi |PLAYERNAME|")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye.") -- ours
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye.") -- ours
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
