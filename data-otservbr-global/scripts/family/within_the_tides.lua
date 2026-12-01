-- Gaia Family server: Within the Tides Quest, part 1 (2026-12-01). The world side of
-- lib/others/family_within_the_tides.lua (FamilyTides): the palace's key creatures and princesses, the
-- Ornate Case, the treasure chambers, the hands and the talisman, the Marapur portal.
local T = FamilyTides

local function enabled()
	return Family.withinTheTides and T ~= nil
end

-- Startup: the Ornate Case, the crack into the Greater Energy Elementals' room (BR screenshot), the
-- chambers' exit portals (ours), the Marapur portals' squares get no map destination.
local startup = GlobalEvent("FamilyTidesStartup")
function startup.onStartup()
	if not enabled() then
		return true
	end
	local function place(pos, id, aid)
		local tile = Tile(pos)
		if not tile then
			logger.warn("[Family] Within the Tides: no square at {} {} {}", pos.x, pos.y, pos.z)
			return nil
		end
		local item = tile:getItemById(id) or Game.createItem(id, 1, pos)
		if item and aid then
			item:setActionId(aid)
		end
		return item
	end
	place(T.ORNATE_CASE, T.ITEM.ornateCase)
	place(T.GEE_CRACK, T.ITEM.crack)
	for _, c in pairs(T.CHAMBERS) do
		place(c.exit, T.ITEM.forcefield, T.AID.exit)
	end
	return true
end
startup:register()

-- Kills of the six key creatures count for everyone who hurt them (scripts of the monster files).
local kill = CreatureEvent("FamilyTidesKill")
function kill.onDeath(creature)
	if not enabled() then
		return true
	end
	local name = creature:getName():lower()
	if not T.KEY_CREATURES[name] then
		return true
	end
	for pid, _ in pairs(creature:getDamageMap()) do
		local player = Player(pid)
		if player then
			T.addKill(player, name)
		end
	end
	return true
end
kill:register()

-- A princess dies: her feather for every fighter who still needs one, the boss wait, the achievement.
local bossDeath = CreatureEvent("FamilyTidesBossDeath")
function bossDeath.onDeath(creature, corpse)
	if not enabled() then
		return true
	end
	local key
	for k, b in pairs(T.BOSSES) do
		if b.name == creature:getName() then
			key = k
		end
	end
	if not key then
		return true
	end
	local b = T.BOSSES[key]
	local feathers = 0
	for pid, _ in pairs(creature:getDamageMap()) do
		local player = Player(pid)
		if player then
			T.setBossWait(player, key)
			if T.needsFeather(player, b.feather) then
				feathers = feathers + 1
			end
			if b.achievement then
				player:addAchievement(b.achievement)
			end
		end
	end
	if corpse and corpse:isContainer() then
		for _ = 1, feathers do
			corpse:addItem(b.feather, 1)
		end
	end
	return true
end
bossDeath:register()

local function bossIn(b)
	local spectators = Game.getSpectators(b.spawn, false, false, 8, 8, 8, 8)
	for _, c in ipairs(spectators) do
		if c:isMonster() and c:getName() == b.name and T.inRoom(c:getPosition(), b) then
			return c
		end
	end
	return nil
end

local function playersIn(b)
	local out = {}
	for _, c in ipairs(Game.getSpectators(b.spawn, false, true, 8, 8, 8, 8)) do
		if T.inRoom(c:getPosition(), b) then
			out[#out + 1] = c
		end
	end
	return out
end

-- The sealed doors of the three princesses: out always, in after the kills and the boss wait.
local function useDoor(key, player)
	local b = T.BOSSES[key]
	local pos = player:getPosition()
	if T.inRoom(pos, b) then
		player:teleportTo(b.outside)
		b.outside:sendMagicEffect(CONST_ME_TELEPORT)
		return true
	end
	if T.bossWait(player, key) > os.time() then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, string.format("%s will not show herself to you again before %s.", b.name, os.date("%d %b %H:%M", T.bossWait(player, key))))
		return true
	end
	local missing = T.missing(player, key)
	if #missing > 0 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The door seems to be sealed against unwanted intruders. Still to defeat in the palace: " .. table.concat(missing, ", ") .. ".")
		return true
	end
	T.resetKills(player, key)
	player:teleportTo(b.inside)
	b.inside:sendMagicEffect(CONST_ME_TELEPORT)
	if not bossIn(b) then
		local boss = Game.createMonster(b.name, b.spawn, false, true)
		if boss then
			boss:registerEvent("FamilyTidesBossDeath")
			b.spawn:sendMagicEffect(CONST_ME_TELEPORT)
		end
	end
	b.emptySince = nil
	return true
end

for key, b in pairs(T.BOSSES) do
	local door = Action()
	function door.onUse(player, item, fromPosition, target, toPosition, isHotkey)
		if not enabled() then
			return false
		end
		return useDoor(key, player)
	end
	door:position(b.door)
	door:register()
end

-- A princess alone in her room goes away after 10 minutes (ours).
local watch = GlobalEvent("FamilyTidesBossWatch")
function watch.onThink(interval)
	if not enabled() then
		return true
	end
	for _, b in pairs(T.BOSSES) do
		local boss = bossIn(b)
		if boss and #playersIn(b) == 0 then
			b.emptySince = b.emptySince or os.time()
			if os.time() - b.emptySince >= 600 then
				boss:remove()
				b.emptySince = nil
			end
		else
			b.emptySince = nil
		end
	end
	return true
end
watch:interval(30000)
watch:register()

-- The Ornate Case: the asura leader's parchment.
local case = Action()
function case.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() or item:getId() ~= T.ITEM.ornateCase then
		return false
	end
	if T.stage(player) ~= 1 then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The ornate case is empty.")
		return true
	end
	local parchment = player:addItem(T.ITEM.parchment, 1)
	if parchment then
		parchment:setAttribute(ITEM_ATTRIBUTE_TEXT, T.PARCHMENT_TEXT)
	end
	T.advance(player, 2)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a parchment written by one of the asuri leaders.")
	return true
end
case:position(T.ORNATE_CASE)
case:register()

-- The treasure chambers: flowers appear while someone with the right feather searches near the spot.
local flowers = {}
local function showFlower(c, pos)
	local tile = Tile(pos)
	if not tile or tile:getTopCreature() or not tile:getGround() then
		return
	end
	if c.appear and (tile:hasFlag(TILESTATE_BLOCKSOLID) or tile:hasFlag(TILESTATE_FLOORCHANGE)) then
		return
	end
	local item = Game.createItem(c.flowerId, 1, pos)
	if not item then
		return
	end
	item:setActionId(T.AID.flower)
	pos:sendMagicEffect(CONST_ME_MAGIC_GREEN)
	local key = pos.x .. ":" .. pos.y .. ":" .. pos.z
	flowers[key] = true
	addEvent(function()
		local t = Tile(pos)
		local f = t and t:getItemById(c.flowerId)
		if f and f:getActionId() == T.AID.flower then
			f:remove()
		end
		flowers[key] = nil
	end, c.appear and 3000 or 15000)
end

local search = GlobalEvent("FamilyTidesFlowers")
function search.onThink(interval)
	if not enabled() then
		return true
	end
	for _, player in ipairs(Game.getPlayers()) do
		local pos = player:getPosition()
		for _, c in pairs(T.CHAMBERS) do
			if pos.z == c.spot.z and pos:getDistance(c.spot) <= c.radius and T.stage(player) >= 1 and T.has(player, c.feather) then
				if c.appear then
					if math.random(100) <= 50 then
						local p = Position(c.spot.x + math.random(-2, 2), c.spot.y + math.random(-2, 2), c.spot.z)
						if not flowers[p.x .. ":" .. p.y .. ":" .. p.z] then
							showFlower(c, p)
						end
					end
				elseif not flowers[c.spot.x .. ":" .. c.spot.y .. ":" .. c.spot.z] then
					showFlower(c, c.spot)
				end
			end
		end
	end
	return true
end
search:interval(2000)
search:register()

local flower = Action()
function flower.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	for _, c in pairs(T.CHAMBERS) do
		if item:getId() == c.flowerId and T.has(player, c.feather) then
			player:getPosition():sendMagicEffect(CONST_ME_POFF)
			player:teleportTo(c.land)
			c.land:sendMagicEffect(CONST_ME_TELEPORT)
			return true
		end
	end
	return true
end
flower:aid(T.AID.flower)
flower:register()

-- The chambers' sealed doors (open for who carries the chamber's feather or already holds its part),
-- chests and exits.
for part, c in pairs(T.CHAMBERS) do
	if c.door then
		local door = Action()
		function door.onUse(player, item, fromPosition, target, toPosition, isHotkey)
			if not enabled() then
				return false
			end
			local pos = player:getPosition()
			local inside = (c.doorIn.x - c.door.x) * (pos.x - c.door.x) > 0
			if inside then
				player:teleportTo(c.doorOut)
			elseif T.has(player, c.feather) or T.hasPart(player, part) then
				player:teleportTo(c.doorIn)
			else
				player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The door seems to be sealed against unwanted intruders.")
				return true
			end
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
			return true
		end
		door:position(c.door)
		door:register()
	end

	local chest = Action()
	function chest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
		if not enabled() then
			return false
		end
		local taken = T.get(player, c.storage)
		if T.stage(player) < 1 or T.hasPart(player, part) or (taken > 0 and os.time() < taken + T.CHEST_WAIT) then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The chest is empty.")
			return true
		end
		local got = player:addItem(c.item, 1)
		if not got then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have no room for what lies in the chest.")
			return true
		end
		T.set(player, c.storage, os.time())
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found " .. ItemType(c.item):getArticle() .. " " .. ItemType(c.item):getName() .. ".")
		return true
	end
	chest:position(c.chest)
	chest:register()
end

local exit = MoveEvent()
function exit.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end
	for _, c in pairs(T.CHAMBERS) do
		if position == c.exit then
			player:teleportTo(c.exitTo)
			c.exitTo:sendMagicEffect(CONST_ME_TELEPORT)
			return true
		end
	end
	player:teleportTo(fromPosition, true)
	return true
end
exit:type("stepin")
exit:aid(T.AID.exit)
exit:register()

-- Sir Valorcrest's coffin: the Bronze Hand, after his handwritten message (EN, BR).
local coffin = Action()
function coffin.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	local taken = T.get(player, "BronzeHand")
	if not T.has(player, T.ITEM.message) or T.hasPart(player, "bronze") or (taken > 0 and os.time() < taken + T.CHEST_WAIT) then
		return false
	end
	if not player:addItem(T.ITEM.bronze, 1) then
		return true
	end
	T.set(player, "BronzeHand", os.time())
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have found a bronze hand.")
	return true
end
coffin:position(T.COFFIN)
coffin:register()

-- Silver on Golden, then Bronze on both (BR).
local hands = Action()
function hands.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() or not target or not target.getId then
		return false
	end
	local a, b = item:getId(), target:getId()
	local function pair(x, y)
		return (a == x and b == y) or (a == y and b == x)
	end
	if pair(T.ITEM.silver, T.ITEM.golden) then
		item:remove(1)
		target:remove(1)
		player:addItem(T.ITEM.silverGolden, 1)
		player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
		return true
	elseif pair(T.ITEM.bronze, T.ITEM.silverGolden) then
		item:remove(1)
		target:remove(1)
		player:addItem(T.ITEM.talisman, 1)
		player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The artefact is now complete. You may use it to pass the portal to the secret naga island.")
		T.advance(player, 5)
		return true
	end
	return false
end
hands:id(T.ITEM.silver, T.ITEM.golden, T.ITEM.bronze, T.ITEM.silverGolden)
hands:register()

-- The Marapur portal (talisman needed) and the way back.
local portal = MoveEvent()
function portal.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() then
		return true
	end
	if position == T.PORTAL then
		if not T.has(player, T.ITEM.talisman) then
			player:teleportTo(fromPosition, true)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The portal does not react to you.")
			return true
		end
		player:teleportTo(T.ARRIVAL)
		T.ARRIVAL:sendMagicEffect(CONST_ME_TELEPORT)
		if T.advance(player, 6) then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "Your questlog has been updated.")
		end
	else
		player:teleportTo(T.PORTAL_OUT)
		T.PORTAL_OUT:sendMagicEffect(CONST_ME_TELEPORT)
	end
	return true
end
portal:type("stepin")
portal:position(T.PORTAL)
portal:position(T.PORTAL_BACK)
portal:register()

-- Part 2: Coastal Concerns (lib/others/family_within_the_tides.lua).

-- The moon mint plants of the Fading Isles.
local mint = Action()
function mint.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if T.coastal(player) ~= 2 or T.has(player, T.ITEM.moonMint) or T.has(player, T.ITEM.cure) then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have no use for this herb right now.")
		return true
	end
	if T.get(player, "MoonMint") + T.MINT_WAIT > os.time() then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The moon mint has not grown again yet.")
		return true
	end
	player:addItem(T.ITEM.moonMint, 1)
	T.set(player, "MoonMint", os.time())
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You harvest some moon mint.")
	toPosition:sendMagicEffect(CONST_ME_MAGIC_GREEN)
	return true
end
mint:id(T.ITEM.moonMintPlant)
mint:register()

-- The Silvertides laboratory: the coral branch in the mortar, the moon mint and the coral powder in the
-- refiner of magic (any order; the refiner keeps the first ingredient for that player).
local function isOne(list, id)
	for _, v in ipairs(list) do
		if v == id then
			return true
		end
	end
	return false
end

local lab = Action()
function lab.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() or not target or not target.getId or not T.inLab(toPosition) then
		return false
	end
	local tid = target:getId()
	local id = item:getId()
	if id == T.ITEM.coralBranch and isOne(T.MORTAR_IDS, tid) then
		item:remove(1)
		player:addItem(T.ITEM.coralPowder, 1)
		toPosition:sendMagicEffect(CONST_ME_POFF)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You grind the coral branch into a fine powder.")
		return true
	end
	if (id == T.ITEM.moonMint or id == T.ITEM.coralPowder) and isOne(T.REFINER_IDS, tid) then
		local store = player:kv():scoped("family-tides")
		local key = id == T.ITEM.moonMint and "refiner-mint" or "refiner-powder"
		local other = id == T.ITEM.moonMint and "refiner-powder" or "refiner-mint"
		if store:get(key) then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The refiner of magic already holds this ingredient.")
			return true
		end
		item:remove(1)
		toPosition:sendMagicEffect(CONST_ME_MAGIC_BLUE)
		if store:get(other) then
			store:set(other, false)
			player:addItem(T.ITEM.cure, 1)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The ingredients mix and bubble. You fill the cure for sick beavers into a flask.")
		else
			store:set(key, true)
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You put the " .. ItemType(id):getName() .. " into the refiner of magic. It still needs another ingredient.")
		end
		return true
	end
	return false
end
lab:id(T.ITEM.coralBranch, T.ITEM.moonMint, T.ITEM.coralPowder)
lab:register()

-- Nilavarna's 300 foam stalkers and two-headed turtles count for everyone who hurt them.
local reef = CreatureEvent("FamilyTidesReefKill")
function reef.onDeath(creature)
	if not enabled() or not T.KILL_CREATURES[creature:getName():lower()] then
		return true
	end
	for pid, _ in pairs(creature:getDamageMap()) do
		local player = Player(pid)
		if player and T.coastal(player) == 4 then
			local n = T.get(player, "CoastalKills") + 1
			T.set(player, "CoastalKills", n)
			if n == T.KILL_TASK then
				player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You have killed enough foam stalkers and two-headed turtles. Report to Nilavarna.")
			end
		end
	end
	return true
end
reef:register()

-- Timira the Many-Headed redeemed: every fighter on that step, and the philosopher appears for a minute.
local timira = CreatureEvent("FamilyTidesTimiraDeath")
function timira.onDeath(creature, corpse)
	if not enabled() then
		return true
	end
	local basins = 0
	for pid, _ in pairs(creature:getDamageMap()) do
		local player = Player(pid)
		if player and T.coastal(player) >= 5 then
			T.set(player, "TimiraRedeemed", 1)
		end
		-- EN: a naga basin is a guaranteed drop the first time a character defeats her.
		if player and player:kv():scoped("family-tides"):get("naga-basin") ~= 1 then
			player:kv():scoped("family-tides"):set("naga-basin", 1)
			basins = basins + 1
		end
	end
	if basins > 0 and corpse and corpse.isContainer and corpse:isContainer() then
		for _ = 1, basins do
			corpse:addItem(T.ITEM.nagaBasin, 1)
		end
	end
	local npc = Game.createNpc("Timira", T.TIMIRA_NPC_POS, false, true)
	if npc then
		T.TIMIRA_NPC_POS:sendMagicEffect(CONST_ME_MAGIC_GREEN)
		local id = npc:getId()
		addEvent(function()
			local n = Npc(id)
			if n then
				n:getPosition():sendMagicEffect(CONST_ME_POFF)
				n:remove()
			end
		end, 60 * 1000)
	end
	return true
end
timira:register()

-- Beaver Breakout: on some server starts the giant beavers run loose around Silvertides.
T.breakout = false
local breakout = GlobalEvent("FamilyTidesBeaverBreakout")
function breakout.onStartup()
	if not enabled() then
		return true
	end
	T.breakout = math.random(T.BREAKOUT_CHANCE) == 1
	if T.breakout then
		for _, pos in ipairs(T.BREAKOUT_SPOTS) do
			Game.createMonster("Giant Beaver", pos, false, true)
		end
		logger.info("[Family] Beaver Breakout: the giant beavers of Silvertides are loose today")
	end
	return true
end
breakout:register()

-- The colourful water lily tames a giant beaver during the Beaver Breakout.
local lily = Action()
function lily.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if not target or not target.isCreature or not target:isCreature() or target:getName() ~= "Giant Beaver" then
		return false
	end
	if player:hasMount(T.BEAVER_MOUNT) then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You already have a giant beaver.")
		return true
	end
	if not T.breakout then
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The giant beaver sniffs at the water lily but stays in its pen.")
		return true
	end
	item:remove(1)
	player:addMount(T.BEAVER_MOUNT)
	player:addAchievement("Beaver Away")
	target:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
	target:remove()
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "You tamed a giant beaver.")
	return true
end
lily:id(T.ITEM.waterLily)
lily:register()

-- Part 3: Star-Crossed Lovers and the observatory.

local function msg(player, text)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, text)
end

local function across(player, door, sideA, sideB)
	local pos = player:getPosition()
	if pos:getDistance(sideA) <= pos:getDistance(sideB) then
		player:teleportTo(sideB)
	else
		player:teleportTo(sideA)
	end
	player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
end

-- Udu's sealed door to the cave beneath her rock spire.
local uduDoor = Action()
function uduDoor.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if T.get(player, "Udu") < 1 then
		msg(player, "The door seems to be sealed against unwanted intruders.")
		return true
	end
	across(player, T.UDU_DOOR, Position(T.UDU_DOOR.x + 1, T.UDU_DOOR.y, T.UDU_DOOR.z), Position(T.UDU_DOOR.x - 1, T.UDU_DOOR.y, T.UDU_DOOR.z))
	return true
end
uduDoor:position(T.UDU_DOOR)
uduDoor:register()

-- The water wheel: the lever slows it, a hammer repairs it (BR messages).
local wheelLever = Action()
function wheelLever.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() or item:getId() ~= T.ITEM.wheelLever then
		return false
	end
	if T.get(player, "Udu") ~= 1 then
		return false
	end
	T.setBit(player, "Flags", 4)
	msg(player, "The water wheel is spinning slower now.")
	return true
end
wheelLever:position(Position(33843, 32784, 7))
wheelLever:register()

function T.useHammer(player, target)
	if not enabled() or target:getId() ~= T.ITEM.waterWheel or T.get(player, "Udu") ~= 1 then
		return false
	end
	if not T.hasBit(player, "Flags", 4) then
		msg(player, "The water wheel is spinning too fast to work on it.")
		return true
	end
	T.set(player, "Udu", 2)
	target:getPosition():sendMagicEffect(CONST_ME_BLOCKHIT)
	msg(player, "You are repairing the water wheel.")
	return true
end

-- The lens in the moa nest (BR 33716,32777,2).
local nest = Action()
function nest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() or T.get(player, "Udu") ~= 3 or T.has(player, T.ITEM.glassLens) then
		return false
	end
	player:addItem(T.ITEM.glassLens, 1)
	msg(player, "You have found a glass lens in the nest.")
	return true
end
nest:position(T.LENS_NEST)
nest:register()

-- The celestial chart at night.
local chart = Action()
function chart.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if T.get(player, "Udu") ~= 4 then
		msg(player, "The celestial chart shows the stars above Marapur.")
		return true
	end
	local pos = player:getPosition()
	for _, s in ipairs(T.CHART_SPOTS) do
		if pos.z == s.pos.z and pos:getDistance(s.pos) <= 2 then
			if T.hasBit(player, "Charts", s.bit) then
				msg(player, "You have already charted this constellation.")
			elseif not T.isNight() then
				msg(player, "You cannot see the stars by day. Come back at night.")
			else
				T.setBit(player, "Charts", s.bit)
				msg(player, s.text)
			end
			return true
		end
	end
	msg(player, "You cannot see any of the missing constellations from here.")
	return true
end
chart:id(T.ITEM.chart)
chart:register()

-- The blessed water: splint, flames, the frozen pond.
local function omenWaterDue(player)
	return T.get(player, "Tarisu") >= 2 and not T.hasBit(player, "CandraOmens", 1) and not T.has(player, T.ITEM.blessedWater)
end

local woodPile = Action()
function woodPile.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() or item:getId() ~= T.ITEM.woodPile then
		return false
	end
	if not omenWaterDue(player) or T.has(player, T.ITEM.splint) or T.has(player, T.ITEM.burningSplint) then
		msg(player, "You don't need any more wood.")
		return true
	end
	player:addItem(T.ITEM.splint, 1)
	msg(player, "You take a splint from the pile of dry wood.")
	return true
end
woodPile:position(Position(33810, 32760, 6))
woodPile:register()

local splint = Action()
function splint.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() or not target or not target.getId or target:getId() ~= T.ITEM.flames then
		return false
	end
	item:remove(1)
	player:addItem(T.ITEM.burningSplint, 1)
	toPosition:sendMagicEffect(CONST_ME_HITBYFIRE)
	msg(player, "The splint catches fire.")
	return true
end
splint:id(T.ITEM.splint)
splint:register()

local function isPond(id)
	for _, v in ipairs(T.FROZEN_POND) do
		if v == id then
			return true
		end
	end
	return false
end

local burning = Action()
function burning.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() or not target or not target.getId or not isPond(target:getId()) then
		return false
	end
	item:remove(1)
	T.setBit(player, "Flags", 2)
	toPosition:sendMagicEffect(CONST_ME_HITBYFIRE)
	msg(player, "The ice melts under the burning splint and the holy water of the pond lies open.")
	return true
end
burning:id(T.ITEM.burningSplint)
burning:register()

local pond = Action()
function pond.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if not T.hasBit(player, "Flags", 2) then
		msg(player, "The pond is frozen. This must be the work of a frost flower asura.")
		return true
	end
	if not omenWaterDue(player) then
		msg(player, "The holy water of the pond glistens in the light.")
		return true
	end
	player:addItem(T.ITEM.blessedWater, 1)
	msg(player, "You fill a vial with blessed water from the pond.")
	return true
end
for _, p in ipairs({ Position(33789, 32670, 7), Position(33790, 32670, 7), Position(33789, 32671, 7), Position(33790, 32671, 7) }) do
	pond:position(p)
end
pond:register()

-- The pearls: the moonshine pearl and, only during the mission, the temple's shimmering pearl (EN). The shells
-- close for a minute (EN).
local function shell(pos, def, pearl, due)
	local a = Action()
	function a.onUse(player, item, fromPosition, target, toPosition, isHotkey)
		if not enabled() then
			return false
		end
		if item:getId() ~= def.full then
			msg(player, "The large seashell is empty.")
			return true
		end
		if not due(player) then
			msg(player, "The large seashell holds a pearl, but you have no right to take it.")
			return true
		end
		player:addItem(pearl, 1)
		item:transform(def.empty)
		addEvent(function()
			local t = Tile(pos)
			local s = t and t:getItemById(def.empty)
			if s then
				s:transform(def.full)
			end
		end, 60 * 1000)
		msg(player, "You take the " .. ItemType(pearl):getName() .. " out of the large seashell.")
		return true
	end
	a:position(pos)
	a:register()
end
shell(Position(33889, 32735, 8), T.SEASHELL_MOON, T.ITEM.moonshinePearl, function(player)
	return T.get(player, "Tarisu") >= 2 and not T.hasBit(player, "CandraOmens", 2) and not T.has(player, T.ITEM.moonshinePearl)
end)
shell(Position(33654, 32762, 8), T.SEASHELL_SHIMMER, T.ITEM.shimmeringPearl, function(player)
	return T.get(player, "Tarisu") >= 2 and T.get(player, "Lovers") < 3 and not T.has(player, T.ITEM.shimmeringPearl)
end)

-- The coral vow flower: the spume next to the burnt flower lets a new one grow for a minute.
local VOW_BURNT = Position(33738, 32680, 5)
local spume = Action()
function spume.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() or not toPosition or toPosition.x == 65535 then
		return false
	end
	if toPosition.z ~= VOW_BURNT.z or toPosition:getDistance(VOW_BURNT) > 1 or toPosition == VOW_BURNT then
		return false
	end
	local tile = Tile(toPosition)
	if not tile or not tile:getGround() or tile:getItemById(T.ITEM.vowFlowerPlant) or tile:hasFlag(TILESTATE_BLOCKSOLID) then
		return false
	end
	local spot = toPosition
	item:remove(1)
	Game.createItem(T.ITEM.vowFlowerPlant, 1, spot)
	spot:sendMagicEffect(CONST_ME_MAGIC_GREEN)
	msg(player, "A new coral vow flower sprouts from the foamy ground.")
	addEvent(function()
		local t = Tile(spot)
		local f = t and t:getItemById(T.ITEM.vowFlowerPlant)
		if f then
			f:remove()
		end
	end, 60 * 1000)
	return true
end
spume:id(T.ITEM.spume)
spume:register()

local vow = Action()
function vow.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if T.get(player, "Vrisaki") < 2 or T.hasBit(player, "NihakaOmens", 1) or T.has(player, T.ITEM.vowFlower) then
		msg(player, "The coral vow flower is beautiful.")
		return true
	end
	item:remove()
	player:addItem(T.ITEM.vowFlower, 1)
	msg(player, "You pick the coral vow flower.")
	return true
end
vow:id(T.ITEM.vowFlowerPlant)
vow:register()

-- The damselfly: mango juice, honeyed, poured into the statue's water; the kit on a living damselfly.
local function damselflyDue(player)
	return T.get(player, "Vrisaki") >= 2 and not T.hasBit(player, "NihakaOmens", 2) and not T.has(player, T.ITEM.kitDamselfly)
end

function T.squeezeMango(player, target)
	if not enabled() or not target or target.itemid ~= T.ITEM.mango or not damselflyDue(player) then
		return false
	end
	target:remove(1)
	player:addItem(T.ITEM.mangoJuice, 1)
	return true
end

local mangoJuice = Action()
function mangoJuice.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() or not target or not target.getId or target:getId() ~= T.ITEM.honeycomb then
		return false
	end
	item:remove(1)
	target:remove(1)
	player:addItem(T.ITEM.honeyJuice, 1)
	return true
end
mangoJuice:id(T.ITEM.mangoJuice)
mangoJuice:register()

local function inStatue(pos)
	return pos.z == T.STATUE_FROM.z and pos.x >= T.STATUE_FROM.x and pos.x <= T.STATUE_TO.x and pos.y >= T.STATUE_FROM.y and pos.y <= T.STATUE_TO.y
end

local honey = Action()
function honey.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() or not toPosition or not inStatue(toPosition) then
		return false
	end
	item:remove(1)
	toPosition:sendMagicEffect(CONST_ME_WATERSPLASH)
	msg(player, "The sweet smell of honeyed mango juice spreads over the water.")
	local center = Position(33703, 32808, 5)
	for i = 1, 3 do
		local m = Game.createMonster("Emerald Damselfly", Position(center.x - 2 + i, center.y, center.z), true, true)
		if m then
			local id = m:getId()
			addEvent(function()
				local c = Creature(id)
				if c then
					c:remove()
				end
			end, 2 * 60 * 1000)
		end
	end
	return true
end
honey:id(T.ITEM.honeyJuice)
honey:register()

-- Called from the butterfly kit script (actions_butterfly.lua), which owns item 4863.
function T.useKit(player, item, target)
	if not enabled() or not target or type(target) ~= "userdata" or not target.isCreature or not target:isCreature() or target:getName() ~= "Emerald Damselfly" then
		return false
	end
	if not damselflyDue(player) then
		return false
	end
	target:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
	target:remove()
	item:transform(T.ITEM.kitDamselfly)
	msg(player, "You caught a living damselfly.")
	return true
end

-- Someone killed all the damselflies (EN message), once, when you come to the statue for Nihaka's omen.
local statue = GlobalEvent("FamilyTidesStatue")
function statue.onThink(interval)
	if not enabled() then
		return true
	end
	for _, player in ipairs(Game.getPlayers()) do
		local pos = player:getPosition()
		if pos.z == 5 and pos.x >= 33698 and pos.x <= 33708 and pos.y >= 32800 and pos.y <= 32811 and T.get(player, "Vrisaki") >= 2 and not T.hasBit(player, "Flags", 1) then
			T.setBit(player, "Flags", 1)
			msg(player, "Someone has killed all the damselflies! Just some legs and eyes and broken wings are scattered here.")
		end
	end
	return true
end
statue:interval(2000)
statue:register()

-- Kusuma: her sealed door, the energy veins, the chest.
local kusumaDoor = Action()
function kusumaDoor.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if T.get(player, "Lovers") < 3 then
		msg(player, "The door seems to be sealed against unwanted intruders.")
		return true
	end
	across(player, T.KUSUMA_DOOR, Position(T.KUSUMA_DOOR.x, T.KUSUMA_DOOR.y - 1, T.KUSUMA_DOOR.z), Position(T.KUSUMA_DOOR.x, T.KUSUMA_DOOR.y + 1, T.KUSUMA_DOOR.z))
	return true
end
kusumaDoor:position(T.KUSUMA_DOOR)
kusumaDoor:register()

local function inKusumaRoom(pos)
	return pos.z == T.KUSUMA_ROOM_FROM.z and pos.x >= T.KUSUMA_ROOM_FROM.x and pos.x <= T.KUSUMA_ROOM_TO.x and pos.y >= T.KUSUMA_ROOM_FROM.y and pos.y <= T.KUSUMA_ROOM_TO.y
end

local function kusumaIn()
	for _, c in ipairs(Game.getSpectators(T.KUSUMA_LAND, false, false, 5, 5, 3, 3)) do
		if c:isMonster() and c:getName() == "Kusuma" and inKusumaRoom(c:getPosition()) then
			return c
		end
	end
end

local vein = MoveEvent()
function vein.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player or not enabled() then
		return true
	end
	if position == T.KUSUMA_VEIN_OUT then
		player:teleportTo(T.KUSUMA_OUT)
		T.KUSUMA_OUT:sendMagicEffect(CONST_ME_ENERGYHIT)
		return true
	end
	if T.get(player, "Lovers") < 3 then
		player:teleportTo(fromPosition, true)
		return true
	end
	player:teleportTo(T.KUSUMA_LAND)
	T.KUSUMA_LAND:sendMagicEffect(CONST_ME_ENERGYHIT)
	if not kusumaIn() and T.bossWait(player, "kusuma") <= os.time() then
		local boss = Game.createMonster("Kusuma", T.KUSUMA_SPAWN, false, true)
		if boss then
			boss:registerEvent("FamilyTidesKusumaDeath")
		end
	end
	return true
end
vein:type("stepin")
vein:position(T.KUSUMA_VEIN_IN)
vein:position(T.KUSUMA_VEIN_OUT)
vein:register()

local kusumaDeath = CreatureEvent("FamilyTidesKusumaDeath")
function kusumaDeath.onDeath(creature)
	if not enabled() then
		return true
	end
	for pid, _ in pairs(creature:getDamageMap()) do
		local player = Player(pid)
		if player then
			T.setBossWait(player, "kusuma")
			if T.get(player, "Lovers") == 3 then
				T.set(player, "KusumaKilled", 1)
			end
		end
	end
	return true
end
kusumaDeath:register()

local broochChest = Action()
function broochChest.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if T.get(player, "Lovers") < 3 or T.has(player, T.ITEM.brooch) then
		msg(player, "The chest is empty.")
		return true
	end
	player:addItem(T.ITEM.brooch, 1)
	msg(player, "You have found a gemmed lotus brooch.")
	return true
end
broochChest:position(T.KUSUMA_CHEST)
broochChest:register()

-- Part 4: Mountainous Matters II (the stolen naga eggs), the naga boats, Timira's naga basin.

-- The icicle chisel on an ice cube (EN/BR messages; chances ours).
local chisel = Action()
function chisel.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() or not target or type(target) ~= "userdata" or not target.isItem or not target:isItem() or target:getId() ~= T.ITEM.iceCube then
		return false
	end
	local roll, sum = math.random(100), 0
	for _, c in ipairs(T.CARVINGS) do
		sum = sum + c.chance
		if roll <= sum then
			target:remove(1)
			player:addItem(c.id, 1)
			msg(player, c.text)
			return true
		end
	end
	return true
end
chisel:id(T.ITEM.chisel)
chisel:register()

-- Candra's birdcage: the dawn canary's feather (EN/BR: after Star-Crossed Lovers; the messages ours).
local cage = Action()
function cage.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if T.get(player, "Lovers") < 4 or T.get(player, "Eggs") ~= 3 or T.hasBit(player, "EggOffers", 2) or T.has(player, T.ITEM.canaryFeather) then
		msg(player, "A dawn canary sings in the birdcage. It belongs to princess Candra.")
		return true
	end
	player:addItem(T.ITEM.canaryFeather, 1)
	item:getPosition():sendMagicEffect(CONST_ME_YELLOWENERGY)
	msg(player, "Candra lets you take a glowing feather the dawn canary has shed.")
	return true
end
cage:position(T.BIRDCAGE)
cage:register()

-- The stony face next to Vrisaki takes the three offerings (BR messages).
local function offer(player, item)
	if not enabled() or T.get(player, "Eggs") ~= 3 then
		return false
	end
	local id = item:getId()
	if id == T.ITEM.punyFlower then
		msg(player, "This flower is too puny to please the mountain spirits.")
		return true
	end
	local o = T.OFFERINGS[id]
	if not o then
		return false
	end
	if T.hasBit(player, "EggOffers", o.bit) then
		msg(player, "The stony face already received this offering.")
		return true
	end
	item:remove(1)
	T.setBit(player, "EggOffers", o.bit)
	T.STONY_FACE:sendMagicEffect(CONST_ME_MAGIC_BLUE)
	msg(player, o.text)
	if T.get(player, "EggOffers") == 7 then
		T.set(player, "Eggs", 4)
	end
	return true
end
for id, _ in pairs({ [T.ITEM.parderFur] = true, [T.ITEM.canaryFeather] = true, [T.ITEM.punyFlower] = true, [T.ITEM.prettyFlower] = true, [T.ITEM.beautifulFlowers] = true, [T.ITEM.marvelousFlowers] = true }) do
	local a = Action()
	function a.onUse(player, item, fromPosition, target, toPosition, isHotkey)
		if not target or not toPosition or toPosition ~= T.STONY_FACE then
			return false
		end
		return offer(player, item)
	end
	a:id(id)
	a:register()
end

-- The sunken temple's secret room: the brooch on the clinker wall, then the wall lets you in (EN); the big stone
-- hides the eggs (BR/EN; messages ours).
local function wallKv(player)
	return player:kv():scoped("family-tides")
end

local broochUse = Action()
function broochUse.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() or not toPosition or toPosition ~= T.TEMPLE_WALL then
		return false
	end
	if T.get(player, "Eggs") < 5 then
		msg(player, "Nothing happens.")
		return true
	end
	wallKv(player):set("temple-wall", 1)
	T.TEMPLE_WALL:sendMagicEffect(CONST_ME_MAGIC_GREEN)
	msg(player, "The brooch fits into a lotus-shaped hollow in the wall. Something clicks inside the stone.")
	return true
end
broochUse:id(T.ITEM.brooch)
broochUse:register()

local wall = Action()
function wall.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if player:getPosition().y < T.TEMPLE_WALL.y then
		player:teleportTo(T.TEMPLE_OUTSIDE)
		T.TEMPLE_OUTSIDE:sendMagicEffect(CONST_ME_TELEPORT)
		return true
	end
	if wallKv(player):get("temple-wall") ~= 1 then
		msg(player, "There is a lotus-shaped hollow in this wall.")
		return true
	end
	player:teleportTo(T.TEMPLE_INSIDE)
	T.TEMPLE_INSIDE:sendMagicEffect(CONST_ME_TELEPORT)
	return true
end
wall:position(T.TEMPLE_WALL)
wall:register()

local eggStone = Action()
function eggStone.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	if T.get(player, "Eggs") ~= 5 or T.has(player, T.ITEM.eggBag) then
		msg(player, "There is nothing under the stone.")
		return true
	end
	player:addItem(T.ITEM.eggBag, 1)
	msg(player, "You find a bag with naga eggs hidden behind the big stone.")
	return true
end
for _, p in ipairs(T.EGG_STONES) do
	eggStone:position(p)
end
eggStone:register()

-- The naga boats (BR): after the whole quest, each boat takes you to the next landing, clockwise.
local boat = Action()
function boat.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not enabled() then
		return false
	end
	local here
	for i, b in ipairs(T.BOATS) do
		if item:getPosition() == b.boat then
			here = i
		end
	end
	if not here then
		return false
	end
	if not T.complete(player) then
		msg(player, "Only those who helped both the coast folk and the mountain folk may use the naga boats.")
		return true
	end
	local nextBoat = T.BOATS[here % #T.BOATS + 1]
	player:teleportTo(nextBoat.pier)
	nextBoat.pier:sendMagicEffect(CONST_ME_WATERSPLASH)
	msg(player, "The naga boat takes you to " .. nextBoat.name .. ".")
	return true
end
for _, b in ipairs(T.BOATS) do
	boat:position(b.boat)
end
boat:register()
