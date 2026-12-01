-- Gaia Family server: Dhira (2026-12-01). Ours: not in upstream Canary v3.6.1. The keeper of the giant beavers in Silvertides, Marapur
-- (TibiaWiki BR 33726,32861,7). Within the Tides, Coastal Concerns (FamilyTides.dhiraMission): lines from the
-- TibiaWiki BR quest page and the EN spoiler transcripts; the in-between lines and farewell are ours.
local internalNpcName = "Dhira"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 1

-- Look ours (a naga; the wikis give no outfit).
npcConfig.outfit = {
	lookType = 1538,
	lookHead = 78,
	lookBody = 59,
	lookLegs = 0,
	lookFeet = 0,
	lookAddons = 0,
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
		local lines, topic = T.dhiraMission(player)
		npcHandler:say(lines, npc, creature)
		npcHandler:setTopic(playerId, topic and 1 or 0)
		npcHandler.familyTopic = npcHandler.familyTopic or {}
		npcHandler.familyTopic[playerId] = topic
		return true
	elseif npcHandler:getTopic(playerId) == 1 then
		local topic = npcHandler.familyTopic and npcHandler.familyTopic[playerId]
		npcHandler:setTopic(playerId, 0)
		if MsgContains(message, "yes") then
			local lines = T.dhiraYes(player, topic)
			if lines then
				npcHandler:say(lines, npc, creature)
			end
		else
			npcHandler:say("Oh. Well, perhaps another time.", npc, creature)
		end
		return true
	end
	return true
end

npcHandler:setMessage(MESSAGE_GREET, "Greetings, two-leg.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Take care, two-leg.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Take care, two-leg.")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
