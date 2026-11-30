-- Gaia Family server: Too Hot to Handle Quest, parts 1-4 (2026-11-29/30): objects, teleports, timers. Ours, not upstream.
-- Rules and sources: data-otservbr-global/lib/others/family_too_hot.lua. The NPCs call FamilyTooHot from their files.
--
-- * The crypt: the bars, the tools coffin, the brush, chisel and replacement marbles, the crack.
-- * The teleport east of the crack (the diremaw room, then the hub) and the hub's three portals.
-- * Every second: the crystal shield, the heat and the sanitizers for players in the warzones.
-- * Protective layers from the warzone creatures; the Treasure Digging and Swarm Madness missions (Warzone 7),
--   Gnome Scouting and Waxworker (Warzone 8, rooms ours: tools/family/otbm/too_hot_rooms.py), Lava Fishing,
--   The Lost Structure (cave ours) and the Mega Magmaoid (Warzone 9), the Dwelling's floors by shield level.
-- * The Brainstealer's madness and Mental-Nexus (its lever: quests/too_hot_to_handle_quest/the_brainstealer.lua),
--   the eldritch casket.
--
-- Switch: Family.tooHot (false = no quest).

Family = Family or {}
Family.tooHot = true

local T = FamilyTooHot

local function on()
	return Family.tooHot
end

local function back(creature, fromPosition)
	creature:teleportTo(fromPosition, true)
end

-- the crypt objects and the levers, by position
local objects = Action()
function objects.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not on() then
		return false
	end
	local p = fromPosition
	if p == T.coffin then
		return T.useCoffin(player)
	elseif p == T.treasure.lever then
		return T.treasureLever(player)
	elseif p == T.swarm.lever then
		return T.swarmLever(player)
	elseif p == T.treasure.chest then
		return T.treasureChest(player)
	elseif p == T.scout.lever then
		return T.scoutLever(player)
	elseif p == T.wax.lever then
		return T.waxLever(player)
	elseif p == T.wax.wood then
		return T.takeWood(player)
	elseif p == T.fishing.lever then
		return T.fishingLever(player)
	elseif p == T.lost.lever then
		return T.lostLever(player)
	elseif p == T.mega.lever then
		return T.megaLever(player)
	elseif p == T.fishing.cooler then
		return T.useCooler(player) and true or false
	end
	for _, b in ipairs(T.bars) do
		if p == b then
			return T.useBars(player, p)
		end
	end
	return false
end
objects:position(T.coffin)
objects:position(T.treasure.lever)
objects:position(T.swarm.lever)
objects:position(T.treasure.chest)
objects:position(T.scout.lever)
objects:position(T.wax.lever)
objects:position(T.wax.wood)
objects:position(T.fishing.lever)
objects:position(T.lost.lever)
objects:position(T.mega.lever)
objects:position(T.fishing.cooler)
for _, b in ipairs(T.bars) do
	objects:position(b)
end
objects:register()

-- the brush, the chisel and the replacement marbles
local tools = Action()
function tools.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not on() or not toPosition or toPosition.x == CONTAINER_POSITION then
		return false
	end
	return T.repair(player, item, target, toPosition)
end
tools:id(T.brush, T.chisel, T.marble)
tools:register()

-- the Waxworker's firewood, wax and gnome pick
local waxwork = Action()
function waxwork.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not on() or not toPosition or toPosition.x == CONTAINER_POSITION then
		return false
	end
	return T.waxUse(player, item, toPosition)
end
waxwork:id(T.firewood, T.wax, T.pick)
waxwork:register()

-- the gnomish lava fishing rod and the stonesmashers
local warzone9 = Action()
function warzone9.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not on() or not toPosition or toPosition.x == CONTAINER_POSITION then
		return false
	end
	if item:getId() == T.rod then
		return T.fish(player, toPosition) and true or false
	end
	return T.smash(player, item, target, toPosition) and true or false
end
warzone9:id(T.rod, T.fiery, T.cold)
warzone9:register()

-- the eldritch casket
local casket = Action()
function casket.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not on() then
		return false
	end
	T.openCasket(player, item)
	return true
end
casket:id(T.casket)
casket:register()

-- the gnome shovel
local shovel = Action()
function shovel.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not on() or not toPosition or toPosition.x == CONTAINER_POSITION then
		return false
	end
	return T.dig(player, toPosition) and true or false
end
shovel:id(T.shovel)
shovel:register()

-- the crack, the entrance teleport, the hub portals, the mission rooms
local steps = MoveEvent()
function steps.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not on() or not player then
		return true
	end
	if position == T.crack then
		if not T.crackOpen(player) then
			player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The ground is too unstable here. Better help Brodraem first.") -- ours
			back(player, fromPosition)
		end
		return true
	end
	if position == T.entrance then
		local dest = T.entranceTeleport(player)
		if dest then
			player:teleportTo(dest)
			dest:sendMagicEffect(CONST_ME_TELEPORT)
		else
			back(player, fromPosition)
		end
		return true
	end
	for _, portal in ipairs(T.portals) do
		if position == portal.pos then
			local dest = T.useHubPortal(player, portal)
			if dest then
				player:teleportTo(dest)
				dest:sendMagicEffect(CONST_ME_TELEPORT)
			else
				back(player, fromPosition)
			end
			return true
		end
	end
	if position == T.treasure.exit then
		T.leaveTask(player, T.treasure)
		return true
	end
	for _, f in ipairs(T.floors) do
		if position == f.pos then
			local dest = T.useFloor(player, f)
			if dest then
				player:teleportTo(dest)
				dest:sendMagicEffect(CONST_ME_TELEPORT)
			else
				back(player, fromPosition)
			end
			return true
		end
	end
	for _, task in ipairs({ T.fishing, T.mega }) do
		if position == task.exit then
			T.roomExit(player, task)
			return true
		end
	end
	for _, task in ipairs({ T.scout, T.wax, T.lost }) do
		if position == task.teleport then
			if not T.enterRoom(player, task) then
				back(player, fromPosition)
			end
			return true
		elseif position == task.exit then
			T.roomExit(player, task)
			return true
		end
	end
	for _, l in ipairs(T.swarm.links) do
		if position == l.pos then
			T.swarmPortal(player, position)
			return true
		end
	end
	return true
end
steps:type("stepin")
steps:position(T.crack)
steps:position(T.entrance)
for _, portal in ipairs(T.portals) do
	steps:position(portal.pos)
end
steps:position(T.treasure.exit)
for _, task in ipairs({ T.scout, T.wax, T.lost }) do
	steps:position(task.teleport)
	steps:position(task.exit)
end
for _, task in ipairs({ T.fishing, T.mega }) do
	steps:position(task.exit)
end
for _, f in ipairs(T.floors) do
	steps:position(f.pos)
end
for _, l in ipairs(T.swarm.links) do
	steps:position(l.pos)
end
steps:register()

-- protective layers from the warzone creatures
local layer = CreatureEvent("FamilyTooHotLayer")
function layer.onDeath(creature, corpse, lastHitKiller, mostDamageKiller)
	if on() then
		T.creatureDied(creature, mostDamageKiller)
	end
	return true
end
layer:register()

local explorer = CreatureEvent("FamilyTooHotExplorer")
function explorer.onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
	return T.explorerHealth(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType)
end
explorer:register()

local fishingDeath = CreatureEvent("FamilyTooHotFishing")
function fishingDeath.onDeath(creature)
	if on() then
		T.fishingDied(creature)
	end
	return true
end
fishingDeath:register()

local megaDeath = CreatureEvent("FamilyTooHotMega")
function megaDeath.onDeath(creature)
	if on() then
		T.megaDied(creature)
	end
	return true
end
megaDeath:register()

local brainHealth = CreatureEvent("FamilyTooHotBrainHealth")
function brainHealth.onHealthChange(creature, attacker, primaryDamage, primaryType, secondaryDamage, secondaryType, origin)
	if not on() or primaryType == COMBAT_HEALING then
		return primaryDamage, primaryType, secondaryDamage, secondaryType
	end
	local total = -(math.abs(primaryDamage) + math.abs(secondaryDamage))
	local allowed = T.brainHealth(creature, total)
	if allowed ~= total then
		return math.abs(allowed), primaryType, 0, secondaryType
	end
	return primaryDamage, primaryType, secondaryDamage, secondaryType
end
brainHealth:register()

local brainDeath = CreatureEvent("FamilyTooHotBrainDeath")
function brainDeath.onDeath(creature)
	if on() then
		T.brainDied(creature)
	end
	return true
end
brainDeath:register()

local swarm = CreatureEvent("FamilyTooHotSwarm")
function swarm.onDeath(creature)
	if on() then
		T.swarmDied(creature)
	end
	return true
end
swarm:register()

-- the shield, the heat and the diremaw room, every second
local think = GlobalEvent("FamilyTooHotThink")
function think.onThink(interval)
	if not on() then
		return true
	end
	local now = os.time()
	T.taskTick(now)
	for _, player in ipairs(Game.getPlayers()) do
		T.tickPlayer(player, now)
		T.diremawCheck(player)
	end
	return true
end
think:interval(1000)
think:register()

local startup = GlobalEvent("FamilyTooHotStartup")
function startup.onStartup()
	if not on() then
		return true
	end
	local cleared = T.setup()
	for _, name in ipairs(T.creatures) do
		local mType = MonsterType(name)
		if mType then
			mType:registerEvent("FamilyTooHotLayer")
		else
			logger.error("[Family] Too Hot to Handle: unknown creature {}", name)
		end
	end
	local sw = MonsterType("Toxic Swarm")
	if sw then
		sw:registerEvent("FamilyTooHotSwarm")
	end
	local brain = MonsterType("The Brainstealer")
	if brain then
		brain:registerEvent("FamilyTooHotBrainHealth")
		brain:registerEvent("FamilyTooHotBrainDeath")
	end
	logger.info("[Family] Too Hot to Handle: {} teleports taken over", cleared)
	return true
end
startup:register()
