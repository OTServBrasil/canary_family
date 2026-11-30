-- FAMILY: Too Hot to Handle (2026-11-29): Gnomevisor (the hub below the Kazordoon crypt; TibiaWiki BR/EN). Ours: upstream had no such NPC; the
-- look is ours. Talk: FamilyTooHot.gnomevisor.
local internalNpcName = "Gnomevisor"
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
	lookHead = 94,
	lookBody = 86,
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
	if FamilyTooHot and npcHandler:checkInteraction(npc, creature) and FamilyTooHot.gnomevisor(npc, creature, message, npcHandler) then
		return
	end
	npcHandler:onSay(npc, creature, type, message)
end

npcType.onCloseChannel = function(npc, creature)
	npcHandler:onCloseChannel(npc, creature)
end

keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I am Gnomevisor." }) -- ours

npcHandler:setMessage(MESSAGE_GREET, "Hello! I've been {expecting} you.")
-- after the Brainstealer, until reported (BR)
npcHandler:setCallback(CALLBACK_GREET, function(npc, creature)
	local player = Player(creature)
	if FamilyTooHot and player and FamilyTooHot.get(player, "Questline") == 6 and FamilyTooHot.kv(player):get("brainstealer") then
		npcHandler:setMessage(MESSAGE_GREET, "Hello! The madness fade away. We can breathe again! It was your {doing}, wasn't it?")
	else
		npcHandler:setMessage(MESSAGE_GREET, "Hello! I've been {expecting} you.")
	end
	return true
end)
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye.") -- ours
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye.") -- ours
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
