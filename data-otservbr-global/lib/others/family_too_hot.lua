-- Gaia Family server: Too Hot to Handle Quest, part 1 (2026-11-29): the cursed crypt, the hidden entrance, the gnomes'
-- hub with the crystal shield, the heat and the protective layers, and the two tasks of Warzone 7 (Antrum of the
-- Fallen). Upstream had the map, the warzone creatures and a Brainstealer lever only.
--
-- Sources: TibiaWiki BR "Too Hot To Handle Quest" (dialogue, coordinates, shield table, tasks), TibiaWiki EN "Too Hot
-- to Handle Quest/Spoiler" (coffin messages, the crack, the diremaw room, heat and shield rules, task rules), the EN
-- NPC and creature pages; creature looks from the RME creature list (Toxic Swarm 1401) and the EN pictures (Tunnel
-- Devourer = the eyeless devourer look).
--
-- Rodrigo agreed (2026-11-29): the mechanics as on the wikis but the numbers for one or two players (task times,
-- creature health); the tasks wait until the next midnight (his boss rule; Tibia 20 h); the shield and heat numbers
-- of the wikis. Ours where no wiki tells: the heat rise (+1 every 20 s) and its messages, the sanitizer's speed, the
-- treasure and devourer chances, the swarm rooms' order, the repaired crypt objects counting per player (the objects
-- stay as they are, so both of you can repair them), the bars of the crypt opening on use.
--
-- Part 2 (2026-11-29): the Grotto of the Lost (Warzone 8) with Gnome Scouting and Waxworker. Our map lacks both
-- mission rooms: ours are built by tools/family/otbm/too_hot_rooms.py (the scouting cave where BR puts its end,
-- 32474,31142,15). Ours there: the Hungry Menaces' waves, the lava hole eruptions, the research speed, the
-- explorer's health, the wax and firewood deadlines (25 and 35 s; BR "every other twenty / thirty seconds"), the
-- woodpile's 10 s (BR 20 s), the blisters' rhythm, the picks handed out at the start.
--
-- Loaded from lib/others/load.lua. Parts 3-4 (Warzone 9, the Brainstealer) come later.

FamilyTooHot = {
	TOPIC = 5501,
	-- items
	chisel = 36543, brush = 36544, marble = 36545, shovel = 36981, whiteGem = 32769, casket = 36836,
	pick = 36715, wax = 36712, firewood = 36722, blister = 36711,
	-- places
	crypt = { x1 = 32590, y1 = 31838, x2 = 32616, y2 = 31864, z = 9 },
	bars = { Position(32600, 31865, 9), Position(32601, 31865, 9), Position(32602, 31865, 9) },
	coffin = Position(32612, 31867, 9),
	crack = Position(32604, 31845, 9),
	entrance = Position(32630, 31839, 10), -- the teleport east of the crack
	entranceBack = Position(32630, 31841, 10),
	diremawRoom = { x1 = 32621, y1 = 31820, x2 = 32638, y2 = 31830, z = 10 },
	diremawArrival = Position(32630, 31829, 10),
	hub = { x1 = 32640, y1 = 31808, x2 = 32680, y2 = 31845, z = 10 },
	hubArrival = Position(32660, 31829, 10),
	portals = {
		{ pos = Position(32653, 31816, 10), level = 1, to = Position(32676, 31787, 10), name = "Antrum of the Fallen" },
		{ pos = Position(32651, 31823, 10), level = 2, to = Position(32143, 31448, 14), name = "Grotto of the Lost" },
		{ pos = Position(32663, 31819, 10), level = 3, closed = true, name = "Dwelling of the Forgotten" }, -- part 3
	},
	-- the warzones: the shield and the heat run here (walk graph of floors 9-12, 2026-11-29)
	zones = {
		{ x1 = 32596, y1 = 31726, x2 = 32686, y2 = 31805, z = 10 }, -- Antrum of the Fallen
		{ x1 = 32597, y1 = 31720, x2 = 32665, y2 = 31790, z = 11 },
		{ x1 = 32692, y1 = 31766, x2 = 32712, y2 = 31802, z = 10 }, -- Treasure Digging
		{ x1 = 32670, y1 = 31715, x2 = 32700, y2 = 31746, z = 11 }, -- Swarm Madness
		{ x1 = 32112, y1 = 31407, x2 = 32193, y2 = 31476, z = 14 }, -- Grotto of the Lost
		{ x1 = 32116, y1 = 31410, x2 = 32181, y2 = 31466, z = 15 },
		{ x1 = 32422, y1 = 31134, x2 = 32480, y2 = 31154, z = 15 }, -- Gnome Scouting (ours)
		{ x1 = 32408, y1 = 31161, x2 = 32424, y2 = 31176, z = 15 }, -- Waxworker (ours)
	},
	sanitizer = 36703, -- the gnomish sanitizer (a floor)
	-- the shield (BR/EN)
	capacity = { 360, 540, 720, 1080, 1440, 1800, 2160 },
	cost = { [2] = 20, [3] = 40, [4] = 75, [5] = 120, [6] = 180 },
	shieldTick = 5, burnPercent = 45, -- BR: 45% of the health as fire every 5 s once the shield is gone
	heatEvery = 20, heatMad = 50, madPercent = 7.5, madEvery = 5, coolEvery = 2, coolBy = 5, -- 50 and 7.5% EN; the rest ours
	layerCost = 20,
	creatures = {
		"Afflicted Strider", "Blemished Spawn", "Cave Chimera", "Eyeless Devourer", "Lavafungus", "Lavaworm",
		"Streaked Devourer", "Tremendous Tyrant", "Varnished Diremaw", "Diremaw",
	},
}

local T = FamilyTooHot

local function S()
	return Storage.Quest.U12_70.TooHotToHandle
end
T.S = S

function T.get(player, key)
	return math.max(0, player:getStorageValue(S()[key]))
end

function T.set(player, key, value)
	player:setStorageValue(S()[key], value)
end

function T.kv(player)
	return player:kv():scoped("family-too-hot")
end

function T.today()
	return os.date("%Y-%m-%d")
end

function T.player(cid)
	return Player(cid)
end

local function inBox(pos, b)
	return pos.z == b.z and pos.x >= b.x1 and pos.x <= b.x2 and pos.y >= b.y1 and pos.y <= b.y2
end
T.inBox = inBox

function T.inZone(pos)
	for _, b in ipairs(T.zones) do
		if inBox(pos, b) then
			return true
		end
	end
	return false
end

function T.recruited(player)
	return player:getStorageValue(Storage.Quest.U9_60.BigfootsBurden.QuestLine) >= 25
end

local function say(npcHandler, npc, creature, text)
	npcHandler:say(text, npc, creature)
	return true
end

-- Questline: 1 Gnomystery's favour, 2 Brodraem's job, 3 repairs reported (crack open), 4 diremaws seen,
-- 5 news told (the hub), 6 Gnomevisor gave the crystal shield.

-- ---------------------------------------------------------------- Gnomystery

function T.gnomystery(npc, creature, message, npcHandler)
	if not Family.tooHot then
		return false
	end
	local player = creature:getPlayer()
	local id = player:getId()
	local q = T.get(player, "Questline")
	if npcHandler:getTopic(id) == T.TOPIC then
		npcHandler:setTopic(id, 0)
		if MsgContains(message, "yes") then
			T.set(player, "Questline", 1)
			return say(npcHandler, npc, creature, "Splendid! I knew I could count on you! Brodraem is right there.") -- BR
		end
		return say(npcHandler, npc, creature, "Maybe another time then.") -- ours
	end
	if MsgContains(message, "talk") then
		if q == 4 then
			return say(npcHandler, npc, creature, "Do you have any {news} for me?") -- BR
		end
		if q == 0 then
			return say(npcHandler, npc, creature, "I'm always here for a talk but maybe you could do me a {favour}.") -- BR
		end
		if q >= 5 then
			return say(npcHandler, npc, creature, "You could still help my friends down there if you are looking for another adventure.") -- BR
		end
		return say(npcHandler, npc, creature, "Have you found a way into the crypt? Brodraem is right there.") -- ours
	end
	if MsgContains(message, "favour") or MsgContains(message, "favor") then
		if q > 0 then
			return say(npcHandler, npc, creature, "Have you found a way into the crypt? Brodraem is right there.") -- ours
		end
		if not T.recruited(player) then
			return say(npcHandler, npc, creature, "I only trust recruits of the gnomes with this. Go and see Gnomerik in the Gnomebase first.") -- ours (EN: Bigfoot's Burden recruitment first)
		end
		npcHandler:setTopic(id, T.TOPIC)
		return say(npcHandler, npc, creature, {
			"We suspect that there is an entrance to an unknown place in the crypt behind me. But as it is, the crypt is closed and Brodraem, the crypt keeper is not letting us in. ...",
			"Maybe you can find a way to be let in and take a look around for us? Are you up for that?",
		}) -- BR
	end
	if MsgContains(message, "news") then
		if q ~= 4 then
			return say(npcHandler, npc, creature, q >= 5 and "You already told me everything. Thank you!" or "You have no news for me yet.") -- ours
		end
		T.set(player, "Questline", 5)
		return say(npcHandler, npc, creature, {
			"So we were right. There is an entrance! We will send out people to get more knowledge about this place immediately. ...",
			"Brodraem will not refuse to let us pass now that we have proof. Thank you! ...",
			"You could still help my friends down there if you are looking for another adventure.",
		}) -- BR
	end
	return false
end

-- ---------------------------------------------------------------- Brodraem Orcbeard

function T.repairsDone(player)
	return T.get(player, "Sarcophagi") >= 5 and T.get(player, "Columns") >= 3 and T.get(player, "Floors") >= 4
end

function T.brodraem(npc, creature, message, npcHandler)
	if not Family.tooHot then
		return false
	end
	local player = creature:getPlayer()
	local id = player:getId()
	local q = T.get(player, "Questline")
	if npcHandler:getTopic(id) == T.TOPIC then
		npcHandler:setTopic(id, 0)
		if not MsgContains(message, "yes") then
			return say(npcHandler, npc, creature, "Then I will have to keep the crypt closed.") -- ours
		end
		T.set(player, "Questline", 2)
		return say(npcHandler, npc, creature, {
			"I appreciate that. Take the chisel, the brush and some of these immaculate floor tiles. You can find them in the wooden coffin next to me. ...",
			"Then clean five dirty sarcophagi, repair three broken columns and fill four holes in the floor with the new tiles. ...",
			"Tell me when you completed this tasks, then I might be able to open the crypt again.",
		}) -- BR
	end
	if q == 2 and T.repairsDone(player) then
		T.set(player, "Questline", 3)
		player:addItem(T.whiteGem, 1)
		return say(npcHandler, npc, creature, {
			"Thank you so much. Now there should be a chance to open the crypt again. ...",
			"Take this as an appreciation for your work.",
		}) -- BR
	end
	if MsgContains(message, "business") then
		return say(npcHandler, npc, creature, "Well, I have to make the coffins and sarcophagi my customers want. Their wishes can be very different and sometimes impossible.") -- BR
	end
	if MsgContains(message, "incidents") or MsgContains(message, "incident") then
		if q == 1 then
			npcHandler:setTopic(id, T.TOPIC)
			return say(npcHandler, npc, creature, {
				"First I thought it would be enough to clean the sarcophagi more often. But then some of the floor tiles broke and some columns crumbled. ...",
				"I had so much to do that I had to stop my business. You want me to hire you for investigating the crypt?",
			}) -- BR
		end
		if q == 2 then
			return say(npcHandler, npc, creature, string.format("You have cleaned %d of five sarcophagi, repaired %d of three columns and filled %d of four holes.", math.min(5, T.get(player, "Sarcophagi")), math.min(3, T.get(player, "Columns")), math.min(4, T.get(player, "Floors")))) -- ours
		end
		return say(npcHandler, npc, creature, "First I thought it would be enough to clean the sarcophagi more often. But then some of the floor tiles broke and some columns crumbled.") -- BR
	end
	return false
end

-- ---------------------------------------------------------------- the crypt

function T.useBars(player, pos)
	if T.get(player, "Questline") < 2 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The crypt is closed. Brodraem, the crypt keeper, does not let anyone in.") -- ours
		return true
	end
	local p = player:getPosition()
	local dest = p.y > pos.y and Position(pos.x, pos.y - 1, pos.z) or Position(pos.x, pos.y + 1, pos.z)
	player:teleportTo(dest)
	dest:sendMagicEffect(CONST_ME_POFF)
	return true
end

function T.useCoffin(player)
	local q = T.get(player, "Questline")
	if q < 2 then
		return false
	end
	if q >= 3 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You don't need this stuff in the coffin anymore.") -- EN
		return true
	end
	local last = T.get(player, "Coffin")
	if os.time() < last + 3600 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The coffin is restocked once an hour. Come back later.") -- EN
		return true
	end
	T.set(player, "Coffin", os.time())
	player:addItem(T.chisel, 1)
	player:addItem(T.brush, 1)
	player:addItem(T.marble, 5)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You take a chisel, a brush and five replacement marbles from the coffin.") -- ours
	return true
end

local function isSarcophagus(id)
	return id and ((id >= 35977 and id <= 35978) or (id >= 35980 and id <= 35995))
end

local function topId(tile, check)
	for _, it in ipairs(tile and tile:getItems() or {}) do
		if check(it:getId()) then
			return it:getId()
		end
	end
end

-- one key per sarcophagus (its western or northern part)
local function sarcophagusKey(pos)
	local p = Position(pos.x, pos.y, pos.z)
	for _ = 1, 3 do
		local w = Tile(Position(p.x - 1, p.y, p.z))
		if w and topId(w, isSarcophagus) then
			p = Position(p.x - 1, p.y, p.z)
		else
			break
		end
	end
	for _ = 1, 3 do
		local n = Tile(Position(p.x, p.y - 1, p.z))
		if n and topId(n, isSarcophagus) then
			p = Position(p.x, p.y - 1, p.z)
		else
			break
		end
	end
	return string.format("s-%d-%d", p.x, p.y)
end

local REPAIR = {
	Sarcophagi = { need = 5, done = "You clean the dirty sarcophagus.", all = "You have cleaned five sarcophagi.", again = "You have already cleaned this sarcophagus." },
	Columns = { need = 3, done = "You restore the broken column with the chisel.", all = "You have repaired three columns.", again = "You have already repaired this column." },
	Floors = { need = 4, done = "You fill the hole with a replacement marble.", all = "You have filled four holes.", again = "You have already filled this hole." },
} -- messages ours

-- the tools on the crypt's objects (one count per object and player)
function T.repair(player, item, target, toPosition)
	if not inBox(toPosition, T.crypt) or T.get(player, "Questline") ~= 2 then
		return false
	end
	local tile = Tile(toPosition)
	local kind, key
	if item:getId() == T.brush and topId(tile, isSarcophagus) then
		kind, key = "Sarcophagi", sarcophagusKey(toPosition)
	elseif item:getId() == T.chisel and topId(tile, function(id) return id == 36541 end) then
		kind, key = "Columns", string.format("c-%d-%d", toPosition.x, toPosition.y)
	elseif item:getId() == T.marble then
		local g = tile and tile:getGround()
		if g and g:getId() >= 35996 and g:getId() <= 35998 then
			kind, key = "Floors", string.format("f-%d-%d", toPosition.x, toPosition.y)
		end
	end
	if not kind then
		return false
	end
	local r = REPAIR[kind]
	local done = T.get(player, kind)
	if done >= r.need then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, r.all)
		return true
	end
	local kv = T.kv(player)
	if kv:get(key) then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, r.again)
		return true
	end
	kv:set(key, true)
	if kind == "Floors" then
		item:remove(1)
	end
	T.set(player, kind, done + 1)
	toPosition:sendMagicEffect(kind == "Sarcophagi" and CONST_ME_POFF or CONST_ME_BLOCKHIT)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, done + 1 >= r.need and r.all or r.done)
	if T.repairsDone(player) then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The crypt looks much better now. Report to Brodraem.") -- ours
	end
	return true
end

-- the big crack in the crypt: only after Brodraem's reward
function T.crackOpen(player)
	return T.get(player, "Questline") >= 3
end

-- the teleport east of the crack: the diremaw room the first time, then the hub
T.diremaws = {}

function T.entranceTeleport(player)
	local q = T.get(player, "Questline")
	if q >= 5 then
		return T.hubArrival
	end
	if q == 3 then
		local alive = 0
		for _, mid in ipairs(T.diremaws) do
			if Creature(mid) then
				alive = alive + 1
			end
		end
		if alive < 3 then
			T.diremaws = {}
			local spots = { { 32624, 31821 }, { 32628, 31822 }, { 32633, 31821 }, { 32626, 31825 }, { 32632, 31825 }, { 32636, 31823 } }
			for _, s in ipairs(spots) do
				local m = Game.createMonster("Diremaw", Position(s[1], s[2], 10), false, true)
				if m then
					T.diremaws[#T.diremaws + 1] = m:getId()
				end
			end -- EN: a room with 6 diremaws
		end
		return T.diremawArrival
	end
	if q == 4 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have seen enough down there. Tell Gnomystery the news.") -- ours
	end
	return nil
end

-- walking into the north of the diremaw room (BR/EN)
function T.diremawCheck(player)
	local pos = player:getPosition()
	if T.get(player, "Questline") == 3 and inBox(pos, T.diremawRoom) and pos.y <= 31824 then
		T.set(player, "Questline", 4)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "It feels like you should have heard about these creatures already.") -- BR (EN: "This place triggers memories! You have seen these creatures already somewhere else.")
		return true
	end
	return false
end

-- ---------------------------------------------------------------- Gnomevisor and the crystal shield

function T.level(player)
	return T.get(player, "ShieldLevel")
end

function T.cap(player)
	return T.capacity[T.level(player)] or 0
end

function T.giveShield(player, level)
	T.set(player, "ShieldLevel", level)
	T.set(player, "Shield", T.capacity[level])
	T.kv(player):set("renewed", T.today())
end

function T.gnomevisor(npc, creature, message, npcHandler)
	if not Family.tooHot then
		return false
	end
	local player = creature:getPlayer()
	local q = T.get(player, "Questline")
	if MsgContains(message, "expecting") then
		if q < 5 then
			return false
		end
		if q == 5 then
			T.set(player, "Questline", 6)
			T.giveShield(player, 1)
		end
		return say(npcHandler, npc, creature, {
			"To enter the areas behind these portals you have to be protected by a crystal shield provided by us. It takes a lot of resources. ...",
			"That's why it is quite weak for now and doesn't last long. Only use it in the area with the lowest heat level and take care that it doesn't run out. ...",
			"As the heat rises moving on, we need to continuously upgrade the crystal shield for you to reach deeper into the unknown areas. ...",
			"As mentioned it takes a lot of resources to do so. That's why we need you to extract crystal {splinters} to upgrade the shields.",
		}) -- BR
	end
	if MsgContains(message, "splinters") then
		return say(npcHandler, npc, creature, "You can earn crystal splinters by helping my fellow gnomes with their scientific research! We have established {missions} in the area to gain more knowledge and extract crystal splinters.") -- BR
	end
	if MsgContains(message, "missions") then
		return say(npcHandler, npc, creature, "To get to our research missions, you need a protective {layer} that can be build up by harvesting the energy the monsters in the areas set free when dying.") -- BR
	end
	if MsgContains(message, "layer") then
		return say(npcHandler, npc, creature, "Since the ancient teleporter that take you to our research missions, take a toll on everyone that uses them, make sure you harvested enough energy to use them.") -- BR
	end
	if MsgContains(message, "shield") then
		local level = T.level(player)
		if level == 0 then
			return say(npcHandler, npc, creature, "You do not have a crystal shield yet.") -- ours
		end
		local cost = T.cost[level + 1]
		if not cost then
			return say(npcHandler, npc, creature, string.format("Your crystal shield is at level %d. I cannot upgrade it any further with crystal splinters.", level)) -- ours
		end
		local have = T.get(player, "Splinters")
		if have < cost then
			return say(npcHandler, npc, creature, string.format("Your crystal shield is at level %d. To upgrade it I need %d crystal splinters, you have %d.", level, cost, have)) -- ours
		end
		T.set(player, "Splinters", have - cost)
		T.giveShield(player, level + 1)
		player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
		if level + 1 == 3 then
			player:addItem(T.casket, 1) -- BR: an eldritch casket with shield level 3
		end
		return say(npcHandler, npc, creature, string.format("Excellent! Your crystal shield is now at level %d and fully charged. It will protect you deeper in the unknown areas.", level + 1)) -- ours
	end
	return false
end

function T.useHubPortal(player, portal)
	if portal.closed then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The gnomes are still securing the way to " .. portal.name .. ".") -- ours (family: parts 2 and 3 come later)
		return nil
	end
	if T.level(player) < portal.level then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format("Your crystal shield is too weak for %s. Ask Gnomevisor about your {shield}.", portal.name):gsub("[{}]", "")) -- ours
		return nil
	end
	if T.get(player, "Shield") <= 0 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Your crystal shield is depleted. It will be renewed tomorrow when you enter the hall.") -- ours
		return nil
	end
	return portal.to
end

-- ---------------------------------------------------------------- shield, heat and protective layers

T.state = {} -- per player: shieldAt, heatAt, coolAt, madAt, inZone, warned

function T.updateIcons(player, inZone)
	if inZone then
		player:setIcon("family-thth-shield", CreatureIconCategory_Quests, CreatureIconQuests_BlueShield, T.get(player, "Shield"))
		local heat = T.get(player, "Heat")
		if heat > 0 then
			player:setIcon("family-thth-heat", CreatureIconCategory_Quests, CreatureIconQuests_Fire, heat)
		else
			player:removeIcon("family-thth-heat")
		end
	else
		player:removeIcon("family-thth-shield")
		player:removeIcon("family-thth-heat")
	end
end

local HEAT_TEXT = { [25] = "You start to hear whispering voices in your head.", [40] = "The voices in your head grow louder and louder!" } -- ours

-- one second of a player's life down there; also called by the self-test with its own clock
function T.tickPlayer(player, now)
	if T.level(player) == 0 then
		return
	end
	local st = T.state[player:getId()] or {}
	T.state[player:getId()] = st
	local pos = player:getPosition()
	-- the daily renewal in the main hall
	if inBox(pos, T.hub) and T.kv(player):get("renewed") ~= T.today() then
		T.set(player, "Shield", T.cap(player))
		T.kv(player):set("renewed", T.today())
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Your crystal shield has been renewed.") -- ours
	end
	local zone = T.inZone(pos)
	if not zone then
		if st.inZone then
			T.updateIcons(player, false)
		end
		st.inZone = false
		-- the heat fades outside (ours)
		local heat = T.get(player, "Heat")
		if heat > 0 and now >= (st.coolAt or 0) then
			st.coolAt = now + 5
			T.set(player, "Heat", math.max(0, heat - 5))
		end
		return
	end
	if not st.inZone then
		st.inZone = true
		st.shieldAt, st.heatAt, st.madAt, st.coolAt = now + T.shieldTick, now + T.heatEvery, now + T.madEvery, now + T.coolEvery
	end
	local changed = false
	if now >= st.shieldAt then
		st.shieldAt = now + T.shieldTick
		local shield = T.get(player, "Shield")
		if shield > 0 then
			T.set(player, "Shield", shield - 1)
			changed = true
			if shield - 1 == 60 then
				player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Your crystal shield is about to run out!") -- ours
			end
		else
			local dmg = math.floor(player:getMaxHealth() * T.burnPercent / 100)
			doTargetCombatHealth(0, player, COMBAT_FIREDAMAGE, -dmg, -dmg, CONST_ME_HITBYFIRE)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Your crystal shield is depleted! The heat is burning you!") -- ours
		end
	end
	local heat = T.get(player, "Heat")
	if T.level(player) < 7 then
		local tile = Tile(pos)
		local ground = tile and tile:getGround()
		if ground and ground:getId() == T.sanitizer then
			if heat > 0 and now >= st.coolAt then
				st.coolAt = now + T.coolEvery
				heat = math.max(0, heat - T.coolBy)
				T.set(player, "Heat", heat)
				pos:sendMagicEffect(CONST_ME_ICEATTACK)
				changed = true
			end
		elseif now >= st.heatAt then
			st.heatAt = now + T.heatEvery
			heat = heat + 1
			T.set(player, "Heat", heat)
			changed = true
			if HEAT_TEXT[heat] then
				player:sendTextMessage(MESSAGE_EVENT_ADVANCE, HEAT_TEXT[heat])
			end
		end
		if heat >= T.heatMad and now >= st.madAt then
			st.madAt = now + T.madEvery
			local dmg = math.max(1, math.floor(player:getHealth() * T.madPercent / 100))
			doTargetCombatHealth(0, player, COMBAT_DEATHDAMAGE, -dmg, -dmg, CONST_ME_MORTAREA)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Madness is hurting you!") -- EN
		end
	end
	if changed or not st.icons then
		st.icons = true
		T.updateIcons(player, true)
	end
end

-- a warzone creature died: a protective layer for every player who fought it (and his party)
function T.creatureDied(creature, mostDamageKiller)
	local pos = creature:getPosition()
	if not T.inZone(pos) then
		return
	end
	local got = {}
	local function give(player)
		if not player or got[player:getId()] or T.level(player) == 0 then
			return
		end
		got[player:getId()] = true
		local n = T.get(player, "Layers") + 1
		T.set(player, "Layers", n)
		player:sendTextMessage(MESSAGE_STATUS, string.format("You harvested a protective layer (%d).", n)) -- ours
	end
	for cid in pairs(creature:getDamageMap() or {}) do
		local p = Player(cid)
		if p then
			give(p)
		end
	end
	if mostDamageKiller and mostDamageKiller:isPlayer() then
		for _, p in ipairs(Participants(mostDamageKiller, true)) do
			give(p)
		end
	end
end

-- ---------------------------------------------------------------- the tasks

function T.doneToday(player, key)
	return T.kv(player):get("task-" .. key) == T.today()
end

-- checks every player on the lever room's floor, spends their layers and returns them
function T.gather(player, task)
	if task.state then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Someone is already doing this mission.") -- ours
		return nil
	end
	local crew = {}
	for _, cr in ipairs(Game.getSpectators(task.leverCenter, false, true, 7, 7, 6, 6)) do
		local p = cr:getPlayer()
		if p and inBox(p:getPosition(), task.leverRoom) then
			crew[#crew + 1] = p
		end
	end
	for _, p in ipairs(crew) do
		local why
		if T.level(p) < task.level then
			why = p:getName() .. "'s crystal shield is too weak for this mission."
		elseif T.doneToday(p, task.key) then
			why = p:getName() .. " has already done this mission today. Come back after midnight."
		elseif T.get(p, "Layers") < T.layerCost then
			why = string.format("%s needs %d protective layers to use the teleporter (has %d).", p:getName(), T.layerCost, T.get(p, "Layers"))
		end
		if why then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, why) -- ours
			return nil
		end
	end
	if #crew == 0 then
		return nil
	end
	for _, p in ipairs(crew) do
		T.set(p, "Layers", T.get(p, "Layers") - T.layerCost)
	end
	return crew
end

function T.taskMessage(task, text)
	for cid in pairs(task.state and task.state.crew or {}) do
		local p = T.player(cid)
		if p then
			p:sendTextMessage(MESSAGE_EVENT_ADVANCE, text)
		end
	end
end

function T.endTask(task, won)
	local st = task.state
	if not st then
		return
	end
	task.state = nil
	for _, mid in ipairs(st.monsters or {}) do
		local c = Creature(mid)
		if c then
			c:remove()
		end
	end
	if task.cleanup then
		task.cleanup(st)
	end
	for cid in pairs(st.crew) do
		local p = T.player(cid)
		if p then
			if won then
				T.set(p, "Splinters", T.get(p, "Splinters") + task.reward)
				T.kv(p):set("task-" .. task.key, T.today())
				p:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format("Mission complete! You received %d crystal splinters (%d in total).", task.reward, T.get(p, "Splinters"))) -- ours
			else
				p:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You failed the mission.") -- ours
			end
			if inBox(p:getPosition(), task.room) then
				p:teleportTo(task.out)
				task.out:sendMagicEffect(CONST_ME_TELEPORT)
			end
		end
	end
end

function T.startTask(task, crew, arrival)
	local token = math.random(1, 1000000000)
	task.state = { crew = {}, monsters = {}, token = token, started = os.time() }
	for _, p in ipairs(crew) do
		task.state.crew[p:getId()] = true
		p:teleportTo(arrival)
	end
	arrival:sendMagicEffect(CONST_ME_TELEPORT)
	addEvent(function()
		if task.state and task.state.token == token then
			if task.winAtEnd then
				T.endTask(task, true)
				return
			end
			T.taskMessage(task, "Time is up!") -- ours
			T.endTask(task, false)
		end
	end, task.time * 1000)
	return task.state
end

function T.leaveTask(player, task)
	local st = task.state
	if st and st.crew[player:getId()] then
		st.crew[player:getId()] = nil
		if next(st.crew) == nil then
			T.endTask(task, false)
		end
	end
	player:teleportTo(task.out)
	task.out:sendMagicEffect(CONST_ME_TELEPORT)
end

-- Treasure Digging (Gnomoney; BR/EN: 3 minutes, 10 splinters; family: 4 minutes)
T.treasure = {
	key = "treasure", level = 1, reward = 10, time = 240,
	leverRoom = { x1 = 32697, y1 = 31768, x2 = 32706, y2 = 31775, z = 10 }, leverCenter = Position(32701, 31771, 10),
	lever = Position(32699, 31771, 10),
	room = { x1 = 32692, y1 = 31782, x2 = 32710, y2 = 31801, z = 10 },
	dig = { x1 = 32692, y1 = 31785, x2 = 32709, y2 = 31801, z = 10 },
	chest = Position(32693, 31782, 10), exit = Position(32695, 31782, 10),
	arrival = Position(32694, 31783, 10), out = Position(32685, 31756, 10),
	treasureChest = 36980, devourerHealth = 4000, -- EN 10000
}

function T.treasure.cleanup(st)
	local chest = st.chestPos and Tile(st.chestPos)
	local it = chest and chest:getItemById(T.treasure.treasureChest)
	if it then
		it:remove()
	end
end

function T.treasureLever(player)
	local task = T.treasure
	local crew = T.gather(player, task)
	if not crew then
		return true
	end
	local st = T.startTask(task, crew, task.arrival)
	st.dug, st.digs, st.shovels = {}, 0, {}
	T.taskMessage(task, "Dig out the treasure! Shovels can be found in the chest. You have four minutes.") -- ours
	return true
end

function T.treasureChest(player)
	local st = T.treasure.state
	if not st or not st.crew[player:getId()] then
		return false
	end
	if st.shovels[player:getId()] then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You already took a shovel.") -- ours
		return true
	end
	st.shovels[player:getId()] = true
	player:addItem(T.shovel, 1)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You take a gnome shovel.") -- ours
	return true
end

-- outcome of one dig (the self-test passes its own roll)
function T.dig(player, toPosition, roll)
	local task = T.treasure
	local st = task.state
	if not st or not st.crew[player:getId()] or not inBox(toPosition, task.dig) then
		return false
	end
	if st.found then
		return true
	end
	if (st.exhausted or {})[player:getId()] and os.time() < st.exhausted[player:getId()] then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You are still exhausted.") -- ours
		return true
	end
	local key = toPosition.x * 100000 + toPosition.y
	if st.dug[key] then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have already dug here.") -- ours
		return true
	end
	st.dug[key] = true
	st.digs = st.digs + 1
	roll = roll or math.random()
	local treasure = math.min(0.6, 0.05 + 0.03 * st.digs) -- ours
	local devourer = math.min(0.35, 0.08 + 0.015 * st.digs) -- ours: the more wrong holes, the more devourers (EN)
	toPosition:sendMagicEffect(CONST_ME_POFF)
	if roll < treasure then
		st.found = true
		st.chestPos = Position(toPosition.x, toPosition.y, toPosition.z)
		Game.createItem(task.treasureChest, 1, toPosition)
		toPosition:sendMagicEffect(CONST_ME_TUTORIALARROW)
		T.taskMessage(task, "You found the treasure!") -- ours
		local token = st.token
		addEvent(function()
			if task.state and task.state.token == token then
				T.endTask(task, true)
			end
		end, 5000)
		return "treasure"
	end
	roll = (roll - treasure) / (1 - treasure)
	local alive = 0
	for _, mid in ipairs(st.monsters) do
		if Creature(mid) then
			alive = alive + 1
		end
	end
	if roll < devourer and alive < 4 then
		local m = Game.createMonster("Tunnel Devourer", toPosition, false, true)
		if m then
			st.monsters[#st.monsters + 1] = m:getId()
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You woke up a tunnel devourer!") -- ours
		end
		return "devourer"
	end
	if roll < devourer + 0.3 then
		st.exhausted = st.exhausted or {}
		st.exhausted[player:getId()] = os.time() + 3
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "This was quite exhausting. You need a little break.") -- EN
		return "stones"
	end
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You dig but find nothing.") -- ours
	return "nothing"
end

-- Swarm Madness (Gnomonster; BR/EN: 2 minutes, 10 splinters, 5 rooms with 2 swarms, 8 more in the central room,
-- the last two killed in the same turn; family: 4 minutes, swarms with less health, "same turn" = within 2 s)
T.swarm = {
	key = "swarm", level = 1, reward = 10, time = 240,
	leverRoom = { x1 = 32674, y1 = 31717, x2 = 32683, y2 = 31726, z = 11 }, leverCenter = Position(32678, 31721, 11),
	lever = Position(32676, 31720, 11),
	room = { x1 = 32672, y1 = 31729, x2 = 32698, y2 = 31746, z = 11 },
	out = Position(32662, 31726, 11),
	central = { x1 = 32681, y1 = 31743, x2 = 32685, y2 = 31745, z = 11 },
	arrival = Position(32683, 31744, 11),
	rooms = {
		{ x1 = 32673, y1 = 31730, x2 = 32678, y2 = 31734, z = 11 }, -- 1 north-west
		{ x1 = 32681, y1 = 31730, x2 = 32689, y2 = 31734, z = 11 }, -- 2 north
		{ x1 = 32691, y1 = 31730, x2 = 32697, y2 = 31734, z = 11 }, -- 3 north-east
		{ x1 = 32691, y1 = 31736, x2 = 32697, y2 = 31741, z = 11 }, -- 4 south-east
		{ x1 = 32673, y1 = 31736, x2 = 32678, y2 = 31741, z = 11 }, -- 5 south-west
	},
	-- portal -> where it leads (ours): the central room's portal, then rooms 1-5, then the room back to the centre
	links = {
		{ pos = Position(32687, 31744, 11), to = Position(32676, 31731, 11) },
		{ pos = Position(32675, 31734, 11), to = Position(32685, 31732, 11) },
		{ pos = Position(32680, 31732, 11), to = Position(32694, 31732, 11) },
		{ pos = Position(32690, 31732, 11), to = Position(32694, 31739, 11) },
		{ pos = Position(32693, 31736, 11), to = Position(32675, 31738, 11) },
		{ pos = Position(32678, 31738, 11), to = Position(32684, 31738, 11) },
		{ pos = Position(32688, 31738, 11), to = Position(32683, 31744, 11) },
	},
	centralMax = 8, respawnDelay = 10, sameTurn = 2,
}

local function freeIn(box)
	for _ = 1, 40 do
		local p = Position(math.random(box.x1, box.x2), math.random(box.y1, box.y2), box.z)
		local t = Tile(p)
		if t and t:getGround() and not t:hasFlag(TILESTATE_BLOCKSOLID) and not t:hasFlag(TILESTATE_TELEPORT) and not t:getTopCreature() then
			return p
		end
	end
end
T.freeIn = freeIn

function T.swarmSpawn(box)
	local st = T.swarm.state
	local p = st and freeIn(box)
	local m = p and Game.createMonster("Toxic Swarm", p, false, true)
	if m then
		st.monsters[#st.monsters + 1] = m:getId()
		p:sendMagicEffect(CONST_ME_GREEN_RINGS)
	end
	return m
end

function T.swarmLever(player)
	local task = T.swarm
	local crew = T.gather(player, task)
	if not crew then
		return true
	end
	local st = T.startTask(task, crew, task.arrival)
	st.kills, st.central, st.pending, st.deaths = 0, 0, 0, {}
	for _, room in ipairs(task.rooms) do
		T.swarmSpawn(room)
		T.swarmSpawn(room)
	end
	T.taskMessage(task, "Slay the whole swarm! You have four minutes.") -- ours
	return true
end

function T.swarmAlive()
	local st = T.swarm.state
	local n = 0
	for _, mid in ipairs(st and st.monsters or {}) do
		local c = Creature(mid)
		if c and c:getHealth() > 0 then
			n = n + 1
		end
	end
	return n
end

function T.swarmDied(creature, now)
	local task = T.swarm
	local st = task.state
	if not st then
		return
	end
	now = now or systemTime() / 1000
	st.kills = st.kills + 1
	local pos = creature:getPosition()
	if inBox(pos, task.central) then
		st.deaths[#st.deaths + 1] = now
	end
	if not inBox(pos, task.central) and st.central < task.centralMax then
		st.central = st.central + 1
		st.pending = st.pending + 1
		local token = st.token
		addEvent(function()
			if task.state and task.state.token == token then
				task.state.pending = task.state.pending - 1
				T.swarmSpawn(task.central)
			end
		end, task.respawnDelay * 1000)
		return
	end
	-- the swarm is gone when nothing is alive (this one still counts until it is removed) and nothing waits
	if T.swarmAlive() <= 1 and st.pending == 0 and st.central >= task.centralMax then
		local d = st.deaths
		if #d >= 2 and d[#d] - d[#d - 1] <= task.sameTurn then
			T.taskMessage(task, "The swarm is destroyed!") -- ours
			local token = st.token
			addEvent(function()
				if task.state and task.state.token == token then
					T.endTask(task, true)
				end
			end, 1000)
			return "won"
		end
		T.taskMessage(task, "The last two swarms did not die together. The swarm reforms!") -- ours (BR/EN: kill the last two in the same turn)
		st.deaths = {}
		T.swarmSpawn(task.central)
		T.swarmSpawn(task.central)
		return "reform"
	end
end

function T.swarmPortal(player, pos)
	local task = T.swarm
	local st = task.state
	if not st or not st.crew[player:getId()] then
		player:teleportTo(task.out)
		return
	end
	for _, l in ipairs(task.links) do
		if l.pos == pos then
			player:teleportTo(l.to)
			l.to:sendMagicEffect(CONST_ME_TELEPORT)
			return
		end
	end
end

-- the mission rooms that are entered straight from a teleport (ours): the room is also the lever room
function T.enterRoom(player, task)
	if T.level(player) < task.level then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Your crystal shield is too weak for this mission.") -- ours
		return false
	end
	if task.state then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Someone is already doing this mission.") -- ours
		return false
	end
	player:teleportTo(task.arrival)
	task.arrival:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end

function T.roomExit(player, task)
	if task.state and task.state.crew[player:getId()] then
		T.leaveTask(player, task)
		return
	end
	player:teleportTo(task.out)
	task.out:sendMagicEffect(CONST_ME_TELEPORT)
end

local function dist(a, b)
	return math.max(math.abs(a.x - b.x), math.abs(a.y - b.y))
end

-- Gnome Scouting (GNOPS Member; BR/EN: 10 minutes, 20 splinters, escort the explorer to the ruins, research to 10, back)
T.scout = {
	key = "scout", level = 2, reward = 20, time = 600,
	leverRoom = { x1 = 32424, y1 = 31146, x2 = 32430, y2 = 31152, z = 15 }, leverCenter = Position(32427, 31149, 15),
	lever = Position(32426, 31147, 15), exit = Position(32424, 31149, 15),
	room = { x1 = 32422, y1 = 31134, x2 = 32480, y2 = 31154, z = 15 },
	arrival = Position(32428, 31149, 15), out = Position(32181, 31410, 14), teleport = Position(32181, 31408, 14),
	ruins = Position(32474, 31142, 15),
	areas = {
		{ x1 = 32431, y1 = 31148, x2 = 32445, y2 = 31150, z = 15 }, { x1 = 32443, y1 = 31136, x2 = 32445, y2 = 31150, z = 15 },
		{ x1 = 32443, y1 = 31136, x2 = 32460, y2 = 31138, z = 15 }, { x1 = 32458, y1 = 31136, x2 = 32460, y2 = 31146, z = 15 },
		{ x1 = 32458, y1 = 31144, x2 = 32468, y2 = 31146, z = 15 }, { x1 = 32468, y1 = 31138, x2 = 32478, y2 = 31147, z = 15 },
	},
	holes = { { 32436, 31148 }, { 32440, 31150 }, { 32444, 31143 }, { 32450, 31138 }, { 32455, 31136 }, { 32459, 31141 }, { 32464, 31146 }, { 32470, 31139 } },
	researchEvery = 6, researchGoal = 10, menaceEvery = 25, menaceMax = 6, eruptEvery = 4,
}

function T.scoutLever(player)
	local task = T.scout
	local crew = T.gather(player, task)
	if not crew then
		return true
	end
	T.scoutStart(crew, player)
	return true
end

function T.scoutStart(crew, master)
	local task = T.scout
	local st = T.startTask(task, crew, task.arrival)
	local explorer = Game.createMonster("Gnomish Explorer", task.arrival, false, true)
	if explorer then
		if master and type(master) == "userdata" then
			explorer:setMaster(master)
		end
		st.explorer = explorer:getId()
		st.monsters[#st.monsters + 1] = explorer:getId()
	end
	st.research, st.nextResearch, st.nextMenace, st.nextErupt = 0, 0, os.time() + 10, os.time() + task.eruptEvery
	T.taskMessage(task, "Guide the gnomish explorer to the ancient ruins in the east, protect him while he researches and bring him back here. You have ten minutes.") -- ours
	return st
end

function T.scoutTick(now)
	local task = T.scout
	local st = task.state
	if not st then
		return
	end
	local explorer = st.explorer and Creature(st.explorer)
	if not explorer or explorer:getHealth() <= 0 then
		T.taskMessage(task, "The gnomish explorer died! The mission failed.") -- ours (BR/EN: should he die your mission failed)
		T.endTask(task, false)
		return "dead"
	end
	local epos = explorer:getPosition()
	-- the research at the ruins
	if st.research < task.researchGoal then
		if dist(epos, task.ruins) <= 3 and epos.z == task.ruins.z then
			if now >= st.nextResearch then
				if st.nextResearch > 0 then
					st.research = st.research + 1
					epos:sendMagicEffect(CONST_ME_HEARTS)
					explorer:setIcon("family-thth-research", CreatureIconCategory_Quests, CreatureIconQuests_ExclamationMark, st.research)
					if st.research >= task.researchGoal then
						explorer:say("I'M DONE! Lets get out of here quick!", TALKTYPE_MONSTER_YELL) -- BR
					end
				end
				st.nextResearch = now + task.researchEvery
			end
		else
			st.nextResearch = 0
		end
	elseif dist(epos, task.arrival) <= 2 and epos.z == task.arrival.z then
		T.taskMessage(task, "You brought the gnomish explorer back safely!") -- ours
		T.endTask(task, true)
		return "won"
	end
	-- the hungry menaces go for him
	local menaces = 0
	for _, mid in ipairs(st.monsters) do
		local c = Creature(mid)
		if c and c:getName() == "Hungry Menace" then
			menaces = menaces + 1
			if dist(c:getPosition(), epos) <= 7 then
				c:selectTarget(explorer)
			end
		end
	end
	if now >= st.nextMenace then
		st.nextMenace = now + task.menaceEvery
		for _ = 1, 2 do
			if menaces < task.menaceMax then
				for _ = 1, 10 do
					local box = task.areas[math.random(#task.areas)]
					local p = freeIn(box)
					if p and dist(p, epos) >= 4 and dist(p, epos) <= 10 then
						local m = Game.createMonster("Hungry Menace", p, false, true)
						if m then
							st.monsters[#st.monsters + 1] = m:getId()
							menaces = menaces + 1
						end
						break
					end
				end
			end
		end
	end
	-- the lava holes erupt
	if now >= st.nextErupt then
		st.nextErupt = now + task.eruptEvery
		for _ = 1, 2 do
			local h = task.holes[math.random(#task.holes)]
			for dx = -1, 1 do
				for dy = -1, 1 do
					local p = Position(h[1] + dx, h[2] + dy, task.room.z)
					p:sendMagicEffect(CONST_ME_FIREAREA)
					local t = Tile(p)
					local c = t and t:getTopCreature()
					if c and (c:isPlayer() or c:getId() == st.explorer) then
						doTargetCombatHealth(0, c, COMBAT_FIREDAMAGE, -150, -250, CONST_ME_HITBYFIRE)
					end
				end
			end
		end
	end
end

-- players cannot hurt the explorer
function T.explorerHealth(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType)
	if attacker and attacker:isPlayer() and primaryType ~= COMBAT_HEALING then
		return 0, primaryType, 0, secondaryType
	end
	return primaryDamage, primaryType, secondaryDamage, secondaryType
end

-- Waxworker (Gnomnerdia; BR/EN: 3 minutes, 10 splinters, keep the fire with firewood and wax)
T.wax = {
	key = "wax", level = 2, reward = 10, time = 180, winAtEnd = true,
	leverRoom = { x1 = 32410, y1 = 31163, x2 = 32422, y2 = 31174, z = 15 }, leverCenter = Position(32416, 31168, 15),
	room = { x1 = 32410, y1 = 31163, x2 = 32422, y2 = 31174, z = 15 },
	lever = Position(32412, 31173, 15), exit = Position(32416, 31174, 15),
	arrival = Position(32416, 31172, 15), out = Position(32187, 31422, 14), teleport = Position(32188, 31421, 14),
	fireplace = { Position(32415, 31163, 15), Position(32416, 31163, 15) }, wood = Position(32411, 31163, 15),
	blisters = { x1 = 32410, y1 = 31166, x2 = 32422, y2 = 31171, z = 15 },
	woodTime = 25, waxTime = 35, pileCooldown = 10, blisterEvery = 6, blisterLife = 15, blisterMax = 4,
}

function T.waxLever(player)
	local task = T.wax
	local crew = T.gather(player, task)
	if not crew then
		return true
	end
	T.waxStart(crew)
	return true
end

function T.waxStart(crew)
	local task = T.wax
	local st = T.startTask(task, crew, task.arrival)
	local now = os.time()
	st.woodDue, st.waxDue, st.nextBlister, st.blisters, st.pile, st.said = now + task.woodTime, now + task.waxTime, now + 2, {}, {}, {}
	for _, p in ipairs(crew) do
		p:addItem(T.pick, 1)
	end
	T.taskMessage(task, "Keep the fire going: firewood from the pile and wax from the black blisters. You have three minutes.") -- ours
	return st
end

function T.wax.cleanup(st)
	for _, b in ipairs(st.blisters or {}) do
		local t = Tile(b.pos)
		local it = t and t:getItemById(T.blister)
		if it then
			it:remove()
		end
	end
	for cid in pairs(st.crew) do
		local p = T.player(cid)
		if p then
			for _, id in ipairs({ T.pick, T.wax, T.firewood }) do
				local n = p:getItemCount(id)
				if n > 0 then
					p:removeItem(id, n)
				end
			end
		end
	end
end

function T.isFireplace(pos)
	for _, f in ipairs(T.wax.fireplace) do
		if f == pos then
			return true
		end
	end
	return false
end

-- the woodpile
function T.takeWood(player, now)
	local st = T.wax.state
	if not st or not st.crew[player:getId()] then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "There is no need for firewood now.") -- ours
		return true
	end
	now = now or os.time()
	if now < (st.pile[player:getId()] or 0) then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have to wait a moment before you can take more firewood.") -- ours
		return true
	end
	st.pile[player:getId()] = now + T.wax.pileCooldown
	player:addItem(T.firewood, 1)
	return true
end

-- firewood or wax on the fireplace, the pick on a blister
function T.waxUse(player, item, toPosition, now)
	local task = T.wax
	local st = task.state
	if not st or not st.crew[player:getId()] then
		return false
	end
	now = now or os.time()
	local id = item:getId()
	if (id == T.firewood or id == T.wax) and T.isFireplace(toPosition) then
		item:remove(1)
		toPosition:sendMagicEffect(CONST_ME_HITBYFIRE)
		if id == T.firewood then
			st.woodDue = now + task.woodTime
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You feed the fire with firewood.") -- ours
		else
			st.waxDue = now + task.waxTime
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You add the wax to the fire. It starts to melt.") -- ours
		end
		return true
	end
	if id == T.pick then
		local t = Tile(toPosition)
		local b = t and t:getItemById(T.blister)
		if not b then
			return false
		end
		b:remove()
		toPosition:sendMagicEffect(CONST_ME_BLOCKHIT)
		local w = player:addItem(T.wax, 1)
		if type(w) == "userdata" then
			w:decay()
		end
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You collect some pieces of eldritch wax. Hurry, they dissolve quickly!") -- ours
		return true
	end
	return false
end

local WAX_PROGRESS = { [60] = "The wax begins to soften.", [120] = "The wax is melting! Keep going!" } -- ours

function T.waxTick(now)
	local task = T.wax
	local st = task.state
	if not st then
		return
	end
	if now >= st.woodDue then
		T.taskMessage(task, "The fire went out! The research is for nothing.") -- ours (BR: if you fail to keep to the strict time schedule...)
		T.endTask(task, false)
		return "wood"
	end
	if now >= st.waxDue then
		T.taskMessage(task, "The fire ran out of wax! The research is for nothing.") -- ours
		T.endTask(task, false)
		return "wax"
	end
	local elapsed = now - st.started
	for at, text in pairs(WAX_PROGRESS) do
		if elapsed >= at and not st.said[at] then
			st.said[at] = true
			T.taskMessage(task, text)
		end
	end
	-- blisters come and go
	for i = #st.blisters, 1, -1 do
		local b = st.blisters[i]
		if now >= b.gone then
			local t = Tile(b.pos)
			local it = t and t:getItemById(T.blister)
			if it then
				it:remove()
			end
			table.remove(st.blisters, i)
		end
	end
	if now >= st.nextBlister then
		st.nextBlister = now + task.blisterEvery
		local alive = 0
		for _, b in ipairs(st.blisters) do
			local t = Tile(b.pos)
			if t and t:getItemById(T.blister) then
				alive = alive + 1
			end
		end
		local p = alive < task.blisterMax and freeIn(task.blisters)
		if p and not Tile(p):getItemById(T.blister) then
			Game.createItem(T.blister, 1, p)
			st.blisters[#st.blisters + 1] = { pos = p, gone = now + task.blisterLife }
		end
	end
end

function T.taskTick(now)
	T.scoutTick(now)
	T.waxTick(now)
end

-- ---------------------------------------------------------------- quest log

function T.describeStory(player)
	local q = T.get(player, "Questline")
	local text = {
		[1] = "Gnomystery suspects an entrance to an unknown place in the crypt north of him. Brodraem Orcbeard, the crypt keeper, does not let anyone in.",
		[2] = string.format("Brodraem hired you: clean five dirty sarcophagi (%d), repair three broken columns (%d) and fill four holes in the floor (%d). The tools are in the wooden coffin next to him.", math.min(5, T.get(player, "Sarcophagi")), math.min(3, T.get(player, "Columns")), math.min(4, T.get(player, "Floors"))),
		[3] = "The crypt is open again. Look for the entrance Gnomystery suspects: go north through the crypt to the big crack.",
		[4] = "You found a hidden place full of diremaws. Tell Gnomystery the news.",
		[5] = "Gnomystery's people found the hub behind the crypt. Talk to Gnomevisor there.",
		[6] = "Gnomevisor gave you a crystal shield.",
	}
	return text[q] or text[6]
end

function T.describeShield(player)
	local level = T.level(player)
	local cost = T.cost[level + 1]
	return string.format("Crystal shield level %d (%d of %d). Crystal splinters: %d%s. Protective layers: %d (%d open a mission's teleporter).", level, T.get(player, "Shield"), T.cap(player), T.get(player, "Splinters"), cost and string.format(", %d needed for the next level", cost) or "", T.get(player, "Layers"), T.layerCost)
end -- ours

-- ---------------------------------------------------------------- startup

function T.setup()
	local cleared = 0
	local function clear(pos)
		local t = Tile(pos)
		for _, it in ipairs(t and t:getItems() or {}) do
			if it.setDestination then
				it:setDestination(Position(0, 0, 0))
				cleared = cleared + 1
			end
		end
	end
	clear(T.entrance)
	for _, p in ipairs(T.portals) do
		clear(p.pos)
	end
	clear(T.scout.teleport)
	clear(T.wax.teleport)
	return cleared
end
