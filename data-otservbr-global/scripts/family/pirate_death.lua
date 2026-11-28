-- Gaia Family server: A Pirate's Death to Me, items, objects and timers (2026-11-28). Ours, not upstream.
-- Rules and sources: data-otservbr-global/lib/others/family_pirate_death.lua; the ship: tools/family/otbm/ghost_ship.py.
--
-- * The scum bag, Smaralda's crystal ball, the boarding room's lever and exit.
-- * The ship: the telescopes, the charging tile, vortexes and grates, the shrines, the kit chest and duster
--   wardrobe, the emergency kit and the ghost duster.
-- * The Spectral Scum raids every two hours (the first ten minutes after startup), Smaralda's table and ball
--   at startup. The undead experience bonus is applied in data/events/scripts/player.lua (onGainExperience).
-- Smaralda calls FamilyPirateDeath from her own file.
--
-- Switch: Family.pirateDeath (false = no event).

Family = Family or {}
Family.pirateDeath = true

local P = FamilyPirateDeath

local function on()
	return Family.pirateDeath
end

local bag = Action()
function bag.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not on() then
		return false
	end
	return P.useBag(player, item, target)
end
bag:id(P.bag)
bag:register()

local tools = Action()
function tools.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not on() then
		return false
	end
	if item.itemid == P.kit then
		return P.useKit(player, item, target, toPosition)
	end
	return P.useDuster(player, item, target)
end
tools:id(P.kit, P.duster)
tools:register()

local objects = Action()
function objects.onUse(player, item, fromPosition, target, toPosition, isHotkey)
	if not on() then
		return false
	end
	local p = fromPosition
	if p == P.table then
		return P.useBall(player)
	elseif p == P.lever then
		item:transform(item.itemid == 2772 and 2773 or 2772)
		return P.pullLever(player)
	elseif p == P.chest or p == P.wardrobe then
		return P.useLocker(player, p)
	elseif p.z == 12 then
		return P.useTelescope(player, p)
	end
	return P.useShrine(player, p)
end
objects:position(P.table)
objects:position(P.lever)
objects:position(P.chest)
objects:position(P.wardrobe)
for _, pos in pairs(P.telescopes) do
	objects:position(pos)
end
for _, pos in pairs(P.shrines) do
	objects:position(pos)
end
objects:register()

local steps = MoveEvent()
function steps.onStepIn(creature, item, position, fromPosition)
	if not on() then
		return true
	end
	if position == P.room_exit then
		local player = creature:getPlayer()
		if player then
			P.leaveRoom(player)
		end
		return true
	end
	P.stepMiddle(creature, position)
	return true
end
steps:type("stepin")
steps:position(P.room_exit)
steps:position(P.charge)
for _, pos in ipairs(P.vortexes) do
	steps:position(pos)
end
for _, pos in ipairs(P.grates) do
	steps:position(pos)
end
steps:register()

local raids = GlobalEvent("FamilyPirateDeathScum")
function raids.onThink(interval)
	if on() then
		P.scumRaid()
	end
	return true
end
raids:interval(P.scumRaidEvery * 1000)
raids:register()

local startup = GlobalEvent("FamilyPirateDeathStartup")
function startup.onStartup()
	if on() then
		P.setup()
		addEvent(P.scumRaid, P.scumFirst * 1000)
		local t = Tile(P.room_exit)
		local ff = t and t:getItemById(1949)
		if ff then
			ff:setDestination(Position(0, 0, 0))
		end
	end
	return true
end
startup:register()
