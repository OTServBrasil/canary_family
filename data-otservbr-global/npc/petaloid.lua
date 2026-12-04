-- Gaia Family server: Petaloid (2026-12-03). Ours: not in upstream Canary v3.6.1. A rootthing in Podzilla Maw
-- (TibiaWiki BR 33826,31983,6; EN one square north-west) who rewards 20 processed blue tea leaves with Podzilla's
-- Finest or, rarely, a petrified leaf (Rootwalker addon 2). Its talk is the TibiaWiki BR transcript (hi, leaves, yes,
-- yes); like Two Lips it speaks from mind to mind, so only to someone who ate a demon root (ours). The lines without
-- leaves, without room, after "no", the farewell and the look are ours.
local internalNpcName = "Petaloid"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 0

-- Look ours (a rootthing; the wikis give no outfit).
npcConfig.outfit = {
	lookType = 1763,
	lookHead = 0,
	lookBody = 0,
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
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local P = FamilyPodzilla
	if not (P and P.enabled()) then
		return true
	end
	local pid = player:getId()
	if P.get(player, "RootEaten") < 1 then
		npcHandler:say("<...>", npc, creature)
		return true
	end
	if MsgContains(message, "leaves") or MsgContains(message, "leaf") then
		npcHandler:say(P.PETALOID.leaves, npc, creature)
		npcHandler:setTopic(pid, 1)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(pid) == 1 then
		npcHandler:say(P.PETALOID.room, npc, creature)
		npcHandler:setTopic(pid, 2)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(pid) == 2 then
		npcHandler:say(P.petaloidTrade(player), npc, creature)
		npcHandler:setTopic(pid, 0)
	elseif MsgContains(message, "no") and npcHandler:getTopic(pid) > 0 then
		npcHandler:say(P.PETALOID.no, npc, creature)
		npcHandler:setTopic(pid, 0)
	end
	return true
end

-- The greeting depends on the demon root: without it, the plant creature only rustles (ours).
local function greetCallback(npc, creature)
	local player = Player(creature)
	if player and FamilyPodzilla and FamilyPodzilla.get(player, "RootEaten") < 1 then
		npcHandler:setMessage(MESSAGE_GREET, "<The plant creature rustles, but you hear nothing.>")
	else
		npcHandler:setMessage(MESSAGE_GREET, FamilyPodzilla and FamilyPodzilla.PETALOID.greet or "<...>")
	end
	return true
end
npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:setMessage(MESSAGE_GREET, "<Greeting, requiring help! Take advice? Have blue leaves? Ask!>")
npcHandler:setMessage(MESSAGE_FAREWELL, "<...>")
npcHandler:setMessage(MESSAGE_WALKAWAY, "<...>")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
