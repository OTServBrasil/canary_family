-- Gaia Family server: Nilavarna (2026-12-01). Ours: not in upstream Canary v3.6.1. The raja of Silvertides in Marapur (TibiaWiki BR
-- 33729,32824,6). Within the Tides, Coastal Concerns (FamilyTides.nilavarnaMission): lines from the TibiaWiki BR
-- quest page and the EN spoiler transcripts; the in-between lines and farewell are ours.
local internalNpcName = "Nilavarna"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 0

-- Look ours (a naga; the wikis give no outfit).
npcConfig.outfit = {
	lookType = 1539,
	lookHead = 114,
	lookBody = 88,
	lookLegs = 94,
	lookFeet = 0,
	lookAddons = 1,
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

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player then
		return false
	end
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local T = FamilyTides
	if not (T and Family.withinTheTides) then
		return true
	end
	local playerId = player:getId()
	if MsgContains(message, "mission") then
		local lines, topic = T.nilavarnaMission(player)
		npcHandler:say(lines, npc, creature)
		npcHandler:setTopic(playerId, topic and 1 or 0)
		npcHandler.familyTopic = npcHandler.familyTopic or {}
		npcHandler.familyTopic[playerId] = topic
		return true
	elseif npcHandler:getTopic(playerId) == 1 then
		local topic = npcHandler.familyTopic and npcHandler.familyTopic[playerId]
		npcHandler:setTopic(playerId, 0)
		if MsgContains(message, "yes") then
			local lines = T.nilavarnaYes(player, topic)
			if lines then
				npcHandler:say(lines, npc, creature)
			end
		else
			npcHandler:say("As you wish.", npc, creature)
		end
		return true
	end
	return true
end

npcHandler:setMessage(MESSAGE_GREET, "Greetings, two-leg. What a rare sight around here.")
npcHandler:setMessage(MESSAGE_FAREWELL, "May the tides guide you, two-leg.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "May the tides guide you, two-leg.")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
