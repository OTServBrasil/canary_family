-- Gaia Family server: Saraki (2026-12-01). Ours: not in upstream Canary v3.6.1. The maharani of the mountain nagas in Moonfall (TibiaWiki BR 33722,32764,4).
-- Within the Tides, Mountainous Matters II (FamilyTides.TALK.Saraki): lines from the TibiaWiki BR quest page and the EN
-- spoiler transcripts. Her other words and spontaneous phrases are the TibiaWiki BR transcript; the in-between lines
-- and the look are ours.
local internalNpcName = "Saraki"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 0
npcConfig.walkRadius = 0

-- Look ours (a naga; the wikis give no outfit).
-- Look ours (a naga queen; the wikis give no outfit).
npcConfig.outfit = {
	lookType = 1538,
	lookHead = 0,
	lookBody = 79,
	lookLegs = 87,
	lookFeet = 0,
	lookAddons = 3,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "My son and his crazy ideas." },
	{ text = "The asuri are back to cause trouble, I'm sure ..." },
	{ text = "We are lucky to have Timira. Her wisdom helped us many times." },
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
	if not (T and Family.withinTheTides and T.TALK.Saraki) then
		return true
	end
	local playerId = player:getId()
	local words = { "mission" }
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
		local lines = FamilyTides.SARAKI_LORE and FamilyTides.sarakiLore(message)
		if lines then
			npcHandler:say(lines, npc, creature)
		end
		return true
	end
	topics[playerId] = nil
	local lines, nextTopic = T.TALK.Saraki(player, msg, topic)
	if lines then
		npcHandler:say(lines, npc, creature)
	end
	topics[playerId] = nextTopic
	return true
end

npcHandler:setMessage(MESSAGE_GREET, "Greetings, traveller. May the Moon Goddess bless you.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Farewell. May Amati guide your ways.")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Farewell. May Amati guide your ways.")
npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

npcType:register(npcConfig)
