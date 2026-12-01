-- Gaia Family server: Vrisaki (2026-12-01). Ours: not in upstream Canary v3.6.1. The shaman of the mountain nagas in Moonfall (TibiaWiki BR 33780,32734,2).
-- Within the Tides (FamilyTides.TALK.Vrisaki): lines from the TibiaWiki BR quest page and the EN spoiler
-- transcripts; the in-between lines and farewell are ours.
local internalNpcName = "Vrisaki"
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
	lookType = 1543,
	lookHead = 0,
	lookBody = 94,
	lookLegs = 114,
	lookFeet = 0,
	lookAddons = 1,
}

npcConfig.flags = {
	floorchange = false,
}

local keywordHandler = KeywordHandler:new()
local npcHandler = NpcHandler:new(keywordHandler)
local topics = {}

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
	if not (T and Family.withinTheTides and T.TALK.Vrisaki) then
		return true
	end
	local playerId = player:getId()
	local words = { "mission", "flower", "damselfly", "naga eggs", "eggs", "egg" }
	local msg
	for _, w in ipairs(words) do
		if MsgContains(message, w) then
			msg = (w == "eggs" or w == "egg") and "naga eggs" or w
			break
		end
	end
	local topic = topics[playerId]
	if topic and not msg then
		msg = MsgContains(message, "yes") and "yes" or "no"
	end
	if not msg then
		return true
	end
	topics[playerId] = nil
	local lines, nextTopic = T.TALK.Vrisaki(player, msg, topic)
	if lines then
		npcHandler:say(lines, npc, creature)
	end
	topics[playerId] = nextTopic
	return true
end

npcHandler:setMessage(MESSAGE_GREET, "May the mountain spirits protect and guide you.")
npcHandler:setMessage(MESSAGE_FAREWELL, "May the mountain spirits protect and guide you.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "May the mountain spirits protect and guide you.")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
