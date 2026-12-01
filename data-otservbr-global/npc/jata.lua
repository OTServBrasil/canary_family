-- Gaia Family server: Jata (2026-12-01). Ours: not in upstream Canary v3.6.1. The informer (guide) of Silvertides,
-- east of the depot (TibiaWiki BR 33811,32850,7). Built like the other guides (Guide Tiko): map marks, town information,
-- the family pilgrimage and hive words. Her spontaneous phrases are TibiaWiki EN's; the other lines, the marks and the
-- look are ours (the wikis give no transcript).
local internalNpcName = "Jata"
local npcType = Game.createNpcType(internalNpcName)
local npcConfig = {}

npcConfig.name = internalNpcName
npcConfig.description = internalNpcName

npcConfig.health = 100
npcConfig.maxHealth = npcConfig.health
npcConfig.walkInterval = 2000
npcConfig.walkRadius = 2

-- Look ours (a female naga; the wikis give no outfit).
npcConfig.outfit = {
	lookType = 1539,
	lookHead = 0,
	lookBody = 86,
	lookLegs = 88,
	lookFeet = 0,
	lookAddons = 0,
}

npcConfig.flags = {
	floorchange = false,
}

npcConfig.voices = {
	interval = 15000,
	chance = 50,
	{ text = "Amati's blessings! Is this your first visit to Marapur? I can show you around a little." },
	{ text = "I know all the world changes and the status the world is in. If you're interested, I can inform you." },
	{ text = "Need some help finding your way through Marapur? Let me assist you." },
	{ text = "Talk to me if you need directions." },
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

local configMarks = {
	{ mark = "temple", position = Position(33842, 32853, 7), markId = MAPMARK_TEMPLE, description = "Temple" },
	{ mark = "depot", position = Position(33774, 32840, 7), markId = MAPMARK_LOCK, description = "Depot (Silvertides)" },
	{ mark = "shops", position = Position(33775, 32840, 6), markId = MAPMARK_BAG, description = "Market of Silvertides" },
	{ mark = "depot2", position = Position(33793, 32753, 4), markId = MAPMARK_LOCK, description = "Depot (Moonfall)" },
	{ mark = "bank", position = Position(33794, 32756, 5), markId = MAPMARK_BAG, description = "Bank and post office (Moonfall)" },
	{ mark = "market", position = Position(33815, 32770, 4), markId = MAPMARK_BAG, description = "Market of Moonfall" },
	{ mark = "tavern", position = Position(33741, 32769, 5), markId = MAPMARK_BAG, description = "House of Rest and Wisdom (Moonfall)" },
}

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if table.contains({ "map", "marks" }, message) then
		npcHandler:say("Would you like me to mark locations like - for example - the depot, bank and shops on your map?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say("Here you go.", npc, creature)
		local mark
		for i = 1, #configMarks do
			mark = configMarks[i]
			player:addMapMark(mark.position, mark.markId, mark.description)
		end
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) >= 1 then
		npcHandler:say("Well, nothing wrong about exploring the town on your own. Let me know if you need something!", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

keywordHandler:addKeyword({ "information" }, StdModule.say, { npcHandler = npcHandler, text = "Currently, I can tell you all about Silvertides and Moonfall, the temple, the bank, shops and the depots, as well as about the world status." })
keywordHandler:addKeyword({ "temple" }, StdModule.say, { npcHandler = npcHandler, text = "The temple is east of here, where the portal from the Kha'zeel Mountains brings you." })
keywordHandler:addKeyword({ "bank" }, StdModule.say, { npcHandler = npcHandler, text = "The bank is in Moonfall, up in the Stardance Mountains. Sissek runs it, a lizard from Zao." })
keywordHandler:addKeyword({ "shops" }, StdModule.say, { npcHandler = npcHandler, text = "The market of Silvertides is above our depot. Moonfall has a market of its own. I can mark them for you if you'd like." })
keywordHandler:addKeyword({ "depot" }, StdModule.say, { npcHandler = npcHandler, text = "Our depot is just west of here. Moonfall has one too. You are safe from attacks there." })
keywordHandler:addKeyword({ "job" }, StdModule.say, { npcHandler = npcHandler, text = "I'll help you not to get lost in Marapur. I can mark important locations on your map and give you some information about Silvertides, Moonfall and the world status." })
keywordHandler:addKeyword({ "town" }, StdModule.say, { npcHandler = npcHandler, text = "Silvertides is the city of the coast folk. The mountain folk live in Moonfall, in the Stardance Mountains." })
keywordHandler:addKeyword({ "name" }, StdModule.say, { npcHandler = npcHandler, text = "I'm Jata. Amati's blessings!" })

npcHandler:setMessage(MESSAGE_GREET, "Amati's blessings, and welcome to Marapur! Would you like some information and a map guide?")
npcHandler:setMessage(MESSAGE_WALKAWAY, "Good bye.")
npcHandler:setMessage(MESSAGE_FAREWELL, "Good bye and enjoy your stay in Marapur, |PLAYERNAME|.")

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
-- FAMILY: Pilgrimage of Ashes (lib/others/family_pilgrimage.lua)
FamilyPilgrimage.addGuide(keywordHandler, npcHandler)

-- FAMILY: keyword "hive" tells the Hive Born world change stage (lib/others/family_hive.lua)
if FamilyHive then
	FamilyHive.setupGuide(keywordHandler, npcHandler)
end
npcHandler:addModule(FocusModule:new(), npcConfig.name, true, true, true)

-- npcType registering the npcConfig table
npcType:register(npcConfig)
