-- Gaia Family server: The Rise of Podzilla Quest (EN: Podzilla Quest), Quest Roadmap #30 (it opens the Rootwalker
-- Outfits). Part 1 (2026-12-02): the hunting area, Gunther, the sea journey, Atui, the demon root, Two Lips and the
-- Crimson Death Blossom (part I). Upstream had the Podzilla area on the map (floors 4-11) with no creatures, no NPCs
-- and no quest: the Rootthings, Quaras, Doctor Marrow and The Rootkraken existed as creature files only.
--
-- Sources: TibiaWiki BR backup ("The Rise of Podzilla Quest" with dialogue and coordinates, "Podzilla Bottom/Maw/
-- Stalk", the NPC and creature pages), TibiaWiki EN ("Podzilla Quest/Spoiler", item and achievement pages).
-- Rodrigo (2026-12-01): four parts; our own sea room with the boat game; family numbers for team goals and bosses.
--
-- Part 1, as on the wikis:
--   * Gunther (Edron, BR 33172,31778,7) and his whole talk (BR); Captain Seahorse "gunther" + "yes" takes you to the
--     expedition ship at sea; after a failed journey 10 minutes of rest (BR line); after the first success
--     "shortcut" sails you straight to Podzilla (BR/EN).
--   * The sea journey (EN/BR): the lever turns everyone on deck into a boat with 100 points; storms, water vortexes
--     and ghost ships take points away; sail west into the plant's mouth. At 0 you are washed ashore on Meriana (BR).
--   * Atui (BR 33833,32012,7) and his whole talk; the demon root (EN message, drunk for a minute; Holzkopf after 100,
--     EN); the green vortex north-west of Atui leads to the ramp up to Two Lips (EN); Two Lips (BR 33810,31983,6)
--     speaks only to someone who ate a demon root (EN/BR: "communicate from mind to mind").
--   * The Crimson Death Blossom's lair (EN entrance 33848,32058,8; on our map the closed cave 33841-33880,
--     32036-32070,8 with its 13 corrupted roots, item 48412): 13 Rootthing Bucklers guard the roots, a magical
--     shield protects each root and breaks only to physical damage (BR); once every buckler is dead (BR message)
--     the amber sickle cuts a root (BR messages; it may break, BR); 10 roots per player (EN/BR); as soon as a
--     buckler is back, no more roots (EN). Cutting all 13 in one round starts the cocoons for 2 hours (part 3).
--   * Spawns (BR area pages): rootthings in Podzilla Stalk (floors 8-9), quaras in Podzilla Bottom (floors 10-11).
-- Ours (no wiki tells): the whole sea room and its numbers (hazard counts, point losses, 10-minute limit, the boat
-- look), the shields' and bucklers' looks, the bucklers' 2-minute return and half health (family numbers),
-- the sickle's 25% break chance, the boat back to Edron on the docked expedition ship, Captain Seahorse's
-- shortcut line and in-between lines, the spawn layout.
--
-- Part 2 (2026-12-02), as on the wikis:
--   * Protect the Bloom: the portal east of Two Lips (BR/EN) leads to a lever room; the lever takes everyone there
--     into the sacred garden. Invader Bugs walk anticlockwise towards The Bloom (50 health, BR); each that reaches it
--     costs one point; Wildly Growing Plants drop powerful seeds (6 colours, BR) and come back after 15 s; a seed on
--     fertile earth grows a blooming tower for 60 s (BR) whose spells kill bugs, which turn into insect tarsi.
--   * Two Lips: "<Still prove worth!>" and "<You seek heart!...>" (BR).
--   * Quara Quarrel: in the heart-shaped room (our map, floor 9) quara kindlers and rootthing conservators fight
--     over the Plant Heart; potent dews on the floor, used on the heart, lower its fire ("The dew soothed the burning
--     heart", BR); when the fire is down to 1, everyone there on the mission is done (EN). Then Two Lips again (EN).
--   * The Sprout Sentinel (BR 33819,32000,9): "herder", "help" (BR) starts For the Sprout (part 3).
-- Ours: the garden (the map had none; tools/family/otbm/podzilla_rooms.py) and its layout, the goal of 50 bugs
-- (wiki 100 for up to five) and the fire's start at 50 (wiki 100), the bug, dew, fire and tower timings, each
-- colour's tower pattern, the 15-minute limit, the looks, Two Lips' line after the heart, the Sentinel talking only
-- after a demon root, the quara kindlers' stats. Not done: the quaras' 5% stronger spells while the heart burns.
--
-- Part 3 (2026-12-03, scripts/family/podzilla_part3.lua), as on the wikis:
--   * For the Sprout: the teleport next to the Sprout Sentinel (BR/EN) leads to a lever room; pest bugs try to eat the
--     fledgling sprouts; killing a writhing mass leaves a green vortex that charges you with corrupted energy, a
--     spell every 5 s, 9 times (BR), in a random pattern that kills the bugs and also hurts the sprouts (EN).
--     "VICTORY! You defeated enough pest bugs to frighten them off!" (BR); after a failure 2 hours of rest (BR).
--   * Symbiosis / Crimson Death Blossom II: the Sentinel's lines (BR); for two hours after the 13 roots, rootthing
--     cocoons on the 29 BR spots of floors 8 and 9; each hatches into a pupated or enraged pupated rootthing, a
--     blightling or a thorn lily (EN); 20 pupated ones for everyone who hurt them (EN, shared kills).
--   * Coin Toss: the teleport at the bottom (BR/EN) leads to a lever room and a maze; hitting the charged energy coil
--     makes an Overload and the coil recharges in 60 s (BR); an Overload killed next to the weakened energy barrier
--     blows it up (BR/EN); powered barriers are immortal; a gold coin tossed on the powergenerator hurts it and it
--     moves (EN); undergrowths grow back elsewhere (BR); 10 minutes (BR); out among the quaras (BR).
-- Ours: both rooms (tools/family/otbm/podzilla_rooms.py) and their layouts, 50 bugs (wiki 100 for five), 4 coins,
-- every creature's stats except the 15,000 health of the pupated rootthing and thorn lily (EN; halved, family
-- numbers), looks, the spell patterns, the timings not named above, the hatch chances, the messages not quoted.
Family = Family or {}
Family.podzilla = true

FamilyPodzilla = FamilyPodzilla or {}
local P = FamilyPodzilla
P.S = Storage.Quest.U13_40.Podzilla

P.ITEM = {
	demonRoot = 48510,
	sickle = 48413,
	root = 48412,
}

P.GUNTHER_POS = Position(33172, 31778, 7)
P.ATUI_POS = Position(33833, 32012, 7)
P.TWO_LIPS_POS = Position(33810, 31983, 6)
P.SENTINEL_POS = Position(33819, 32000, 9)
P.EDRON_DOCK = Position(33175, 31771, 6) -- Captain Seahorse's ship (his "kick" squares)
P.MERIANA = Position(32340, 32539, 7)

-- The expedition ship docked inside the plant (our map, floor 6): where the journey ends.
P.PLANT_SHIP = Position(33860, 32011, 6)
P.PLANT_BOATS = { Position(33851, 32013, 6), Position(33852, 32013, 6) } -- the small boats on it: back to Edron (ours)

-- The green vortexes (EN: north-west of Atui; our map: no destination).
P.GREEN_VORTEX_IN = Position(33815, 31997, 7)
P.GREEN_VORTEX_IN_TO = Position(33818, 31999, 7)
P.GREEN_VORTEX_OUT = Position(33817, 31998, 7)
P.GREEN_VORTEX_OUT_TO = Position(33814, 31996, 7)

-- The Crimson Death Blossom's lair.
P.LAIR_VORTEX_IN = Position(33848, 32058, 8)
P.LAIR_ARRIVAL = Position(33857, 32066, 8)
P.LAIR_VORTEX_OUT = Position(33857, 32068, 8)
P.LAIR_EXIT = Position(33846, 32060, 8)
P.LAIR_FROM = Position(33841, 32036, 8)
P.LAIR_TO = Position(33880, 32070, 8)
-- The 13 roots (our map) and, for each, where its buckler and its shield stand (lair squares in front of it).
P.ROOTS = {
	{ root = Position(33843, 32053, 8), buckler = Position(33843, 32052, 8), shield = Position(33842, 32052, 8) },
	{ root = Position(33845, 32048, 8), buckler = Position(33844, 32049, 8), shield = Position(33844, 32048, 8) },
	{ root = Position(33851, 32055, 8), buckler = Position(33850, 32054, 8), shield = Position(33851, 32054, 8) },
	{ root = Position(33854, 32051, 8), buckler = Position(33853, 32052, 8), shield = Position(33853, 32051, 8) },
	{ root = Position(33855, 32063, 8), buckler = Position(33855, 32064, 8), shield = Position(33855, 32062, 8) },
	{ root = Position(33856, 32060, 8), buckler = Position(33856, 32061, 8), shield = Position(33856, 32059, 8) },
	{ root = Position(33858, 32049, 8), buckler = Position(33857, 32050, 8), shield = Position(33858, 32050, 8) },
	{ root = Position(33860, 32039, 8), buckler = Position(33859, 32040, 8), shield = Position(33860, 32040, 8) },
	{ root = Position(33860, 32045, 8), buckler = Position(33859, 32044, 8), shield = Position(33860, 32044, 8) },
	{ root = Position(33866, 32040, 8), buckler = Position(33865, 32039, 8), shield = Position(33865, 32040, 8) },
	{ root = Position(33867, 32055, 8), buckler = Position(33866, 32054, 8), shield = Position(33866, 32055, 8) },
	{ root = Position(33875, 32055, 8), buckler = Position(33874, 32056, 8), shield = Position(33875, 32056, 8) },
	{ root = Position(33880, 32051, 8), buckler = Position(33879, 32051, 8), shield = Position(33879, 32052, 8) },
}
P.ROOTS_NEEDED = 10 -- per player (EN/BR)
P.BUCKLER_RETURN = 120 -- seconds after a buckler dies (ours)
P.SICKLE_BREAK = 25 -- percent (ours)
P.COCOON_TIME = 2 * 60 * 60 -- cocoons after all 13 roots in one round (EN)

-- The sea room (ours; tools/family/otbm/podzilla_sea.py builds it on floor 7 east of the plant).
P.SEA = {
	shipFrom = Position(34016, 31997, 7), shipTo = Position(34034, 32005, 7), -- the expedition ship's deck
	shipArrival = Position(34027, 32001, 7),
	lever = Position(34023, 32000, 7),
	helm = Position(34019, 32001, 7),
	boatsBack = { Position(34018, 32003, 7), Position(34019, 32003, 7) }, -- the ship's small boats: back to Edron (ours)
	from = Position(33968, 32008, 7), to = Position(34040, 32032, 7), -- the open sea
	start = { Position(34036, 32018, 7), Position(34036, 32020, 7), Position(34036, 32022, 7), Position(34037, 32019, 7), Position(34037, 32021, 7) },
	mouthX = 33968, -- the plant's mouth: the westmost column of the sea
	vortexes = {
		Position(34020, 32012, 7), Position(34012, 32026, 7), Position(34003, 32017, 7), Position(33995, 32022, 7),
		Position(33988, 32011, 7), Position(33981, 32028, 7), Position(33976, 32019, 7), Position(34027, 32021, 7),
	},
	storms = 5, ghostShips = 4,
	points = 100, -- per player (BR/EN)
	stormLoss = 5, shipLoss = 4, vortexLoss = 10, -- ours
	limit = 10 * 60, -- ours
	rest = 10 * 60, -- BR/EN: 10 minutes after a failure
	boatLook = 1763, -- a small boat (ours)
}

function P.enabled()
	return Family.podzilla == true
end

function P.get(player, key)
	return math.max(0, player:getStorageValue(P.S[key]))
end

function P.set(player, key, value)
	player:setStorageValue(P.S[key], value)
end

function P.has(player, id)
	return player:getItemCount(id) > 0
end

function P.kv(player)
	return player:kv():scoped("family-podzilla")
end

function P.inBox(pos, from, to)
	return pos.z == from.z and pos.x >= from.x and pos.x <= to.x and pos.y >= from.y and pos.y <= to.y
end

function P.inLair(pos)
	return P.inBox(pos, P.LAIR_FROM, P.LAIR_TO)
end

-- Gunther (TibiaWiki BR transcript; the chain of words leads to his question).
P.GUNTHER = {
	{ "adventurer", "I hoped to meet an adventurer such as you! No one is listening to me, they claim I am mad, but I am not!" },
	{ "mad", "Yes, YES! I've seen IT!" },
	{ "seen", "It was a plant! On open seas!!! I swear! And it was humongous!" },
	{ "humongous", "It was as big as a castle! And that was only the part I could see over water! And it moved!!!" },
	{ "moved", "Yes it was slowly but steadily heading straight for the mainland." },
	{ "mainland", "I can't tell where or when it arrives at the shores. But somewhere at some point it will! And it will be a disaster!" },
	{ "disaster", "Can you imagine the damage a gigantic walking plant will cause? It will raze cities, stomp out armies! It has to be stopped!" },
	{ "stopped", { "I called in a few favours from the adventurer's guild and the explorer society to fund an expedition to seek out that monster. ...", "All I need now is some brave souls to man the ships and destroy that monster!" } },
}

-- Atui (TibiaWiki BR transcript).
P.ATUI = {
	{ "forsaken", "It's yet another place that has been tainted by the vile touch of Doctor Marrow!" },
	{ "marrow", "He somehow fused animals and humans into abominations like me! But I endured. I escaped! And I swore revenge!" },
	{ "revenge", "I managed to follow Marrow and his new Quara allies to this thing here." },
	{ "thing", "It's a gigantic walking plant that Marrow somehow stumbled upon. While in hiding, I could even hear his nefarious plans!" },
	{ "plans", "You see, Marrow and his henchmen are here to harvest a precious resin from the plant. Only the gods know what he might need it for." },
	{ "harvest", "Yes, they harvest the resin, which brought them in conflict with some native plant people. Yet while harvesting the resin, Marrow found out a horrible detail." },
	{ "detail", "When they hurt certain plant veins, the giant plant reacts. Now he is misusing this fact, to make it walk towards the mainland." },
	{ "mainland", "Marrow figured he'd not only harvest the plant for its resin, he would also use the monster to pay back the society that shunned him and his amoral ideas." },
	{ "society", "He will use the plant monster as a weapon of mass destruction and to devastate whole cities!" },
	{ "devastate", { "I have no clue what could stop the plant monster from the outside, BUT we can kill Marrow here and now. ...", "As soon as they stop harming the plant-thing it will probably get dormant again. So all we have to do, is to fight our way down to Marrow's lair deep down in the plant's stalk." } },
	{ "deep", "We better go separate ways. I have my own, stealthy methods. You will somehow have to handle Marrow's minions and the inhabitants of the plant." },
	{ "inhabitants", { "There are some native species here. Some sentient plants and the usual giant insects, you know. ...", "The plant people are a strange lot, however. They revere the plant as their ancestor and its amber as sacred. I know because I talked to them!" } },
	{ "talked", { "Well they don't talk like we'd do! They somehow communicate directly from mind to mind. This only works for plantlife though, as far as I can tell. ...", "By chance, however, I found a way to communicate with them, so to speak." } },
	{ "communicate", { "Stranded here I was kind of desperate for food. I ate anything I could get. It gave me a bad stomach several times, I tell you.", "But the worst was the demon root, as I called it!" } },
	{ "root", "As soon as you digest it, or rather try to, the thing will burrow its roots into your system! It will give you the headache of a lifetime!" },
	{ "headache", { "Turned out, that's actually a good thing! That thing seems to be rather symbiotic. As the plant people told me, it will do me no harm.", "And after death I'd become the fertiliser for a neat little tree it seems! Not that I'd care when I'm dead. However the thing has a side effect." } },
	{ "effect", "Remember those roots, that burrow into your brain? Well they allow the priests of the plant people to communicate with you. If they like to, that is." },
	{ "priests", "Some of them are the only ones willing to interact with us! Without their help you probably won't make it to Marrow's lair." },
}

-- Two Lips (TibiaWiki BR transcript): the chain stranger, help, invaders, leader, worth.
P.TWO_LIPS = {
	{ "stranger", "<You outsider. But you may help.>" },
	{ "help", "<My people desperate. Invaders came. Invaders destroy!>" },
	{ "invaders", "<You go down! Destroy leader of invaders!>" },
	{ "leader", "<Before you go, prove worth!>" },
}
-- After the Crimson Death Blossom (BR transcript of the report).
P.TWO_LIPS_LEADER_LATER = "<Still prove worth!>"

function P.atuiHelp(player)
	local q = P.get(player, "Questline")
	if q < 2 then
		return nil
	end
	if q == 2 then
		P.set(player, "Questline", 3)
	end
	return {
		"Yes, they might be of help, but first things first! You'll need a demon root and devour it. ...",
		"Luckily most plant creatures here might carry one around. They are rare but eventually you might loot one of them. Good luck.",
	}
end

function P.twoLipsWorth(player)
	local q = P.get(player, "Questline")
	if q < 3 then
		return "<You outsider. Who sent you?>"
	end
	if q == 3 then
		P.set(player, "Questline", 4)
		return "<You Go! You destroy Crimson Death Blossom!>"
	end
	if q == 4 then
		if P.get(player, "RootsCut") < P.ROOTS_NEEDED then
			return "<You Go! You destroy Crimson Death Blossom!>"
		end
		P.set(player, "Questline", 5)
		q = 5
	end
	if q == 5 then
		return "<Crimson Death Blossom defeated! Now enter sacred garden. Use portal! Get seed! Use seed to protect heart bloom!>"
	end
	if q == 6 or q == 7 then
		P.set(player, "Questline", 7)
		return "<You seek heart! Protect heart from evil sea people!>"
	end
	-- after the heart (EN: report to Two Lips once again; the line is ours)
	if q == 8 then
		P.set(player, "Questline", 9)
	end
	return "<Heart saved! You go deeper! Sprout herder needs help below!>"
end

function P.twoLipsLeader(player)
	return P.get(player, "Questline") >= 5 and P.TWO_LIPS_LEADER_LATER or nil
end

-- Sprout Sentinel (TibiaWiki BR transcript): "herder", then "help" starts For the Sprout (part 3).
P.SENTINEL = {
	{ "herder", "<Raising sprouts. Countering corruption from below. Need help!>" },
}

P.PUPATED_NEEDED = 20 -- per player (BR/EN)

function P.sentinelHelp(player)
	local q = P.get(player, "Questline")
	if q < 9 then
		return "<Herder busy. Help plant priests first!>"
	end
	if q == 9 then
		P.set(player, "Questline", 10)
		q = 10
	end
	if q == 10 then
		return "<You help! Go fight pest bugs, protect sprouts long enough! Kill bugs with power of rotten plant matter.>"
	end
	if q == 11 then
		P.set(player, "Questline", 12)
		q = 12
	end
	if q == 12 and P.get(player, "PupatedKilled") < P.PUPATED_NEEDED then
		return "<You helped! Sprout safe! But Crimson Death Blossom not defeated! Spreads cocoons! You destroy cocoons!>"
	end
	if q == 12 or q == 13 then
		P.set(player, "Questline", 14)
	end
	return "<Praised be killer of inanimate cocoons! Now find way to break shimmer-wall of enemy leader!>"
end

function P.describe(player)
	local q = P.get(player, "Questline")
	if q >= 15 then
		return "You destroyed the powergenerator that fed the shimmer-wall around Doctor Marrow's lair. The way to his lair is open: the blue sphere south of the Coin Toss teleport, at the bottom of the plant."
	elseif q == 14 then
		return "The Sprout Sentinel wants you to break the shimmer-wall of the enemy leader. Take some gold coins to the teleport at the bottom of the plant (third floor below the cave hole) and destroy the powergenerator."
	elseif q == 13 or (q == 12 and P.get(player, "PupatedKilled") >= P.PUPATED_NEEDED) then
		return "You killed 20 pupated rootthings. Report to the Sprout Sentinel."
	elseif q == 12 then
		return string.format("The Sprout Sentinel wants you to destroy the cocoons the Crimson Death Blossom spreads in the stalk (only for two hours after its 13 roots were cut). Kill the cocoons; kill the pupated rootthings that hatch (%d/%d).", math.min(P.get(player, "PupatedKilled"), P.PUPATED_NEEDED), P.PUPATED_NEEDED)
	elseif q == 11 then
		return "You saved the fledgling sprouts. Report to the Sprout Sentinel."
	elseif q == 10 then
		return "The Sprout Sentinel needs you to fight pest bugs and protect the sprouts. Use the teleport next to him; kill the writhing masses and step on their green vortexes to be charged with corrupted energy."
	elseif q == 9 then
		return "Two Lips sends you deeper: talk to the Sprout Sentinel on the second floor below the cave hole, north-west, down the ramp."
	elseif q == 8 then
		return "The Plant Heart is saved from the quaras' fire. Report to Two Lips."
	elseif q == 7 then
		return "Two Lips wants you to protect the Plant Heart: in the heart-shaped room on the second floor below the cave hole, north-east, use the potent dews on the burning heart until its fire is out."
	elseif q == 6 then
		return "You protected The Bloom in the sacred garden. Report to Two Lips."
	elseif q == 5 then
		return "Two Lips sends you into the sacred garden: the portal east of it. Kill the wildly growing plants, throw their seeds on the fertile earth beside the track and let the blooming towers kill the invader bugs before they reach The Bloom."
	elseif q == 4 then
		return string.format("Two Lips wants you to destroy the Crimson Death Blossom. Its lair is behind the vortex under the waterfall on the first floor of the stalk. Kill every Rootthing Buckler, break the magical shields and cut the corrupted roots with an amber sickle (%d/%d).", math.min(P.get(player, "RootsCut"), P.ROOTS_NEEDED), P.ROOTS_NEEDED)
	elseif q == 3 then
		if P.get(player, "RootEaten") < 1 then
			return "Atui told you that the plant people speak from mind to mind. Eat a demon root, which rootthings carry, then look for their priests through the green vortex north-west of Atui."
		end
		return "The demon root lets you hear the plant people. Talk to Two Lips: go through the green vortex north-west of Atui and up the ramp."
	elseif q == 2 then
		return "You reached the plant's inside on the expedition ship. Go down the stairs north of the ship and offer Atui your help."
	end
	return "Gunther saw a gigantic plant moving towards the mainland. Ask Captain Seahorse in Edron about Gunther to join the expedition."
end

-- Captain Seahorse (Edron): "gunther" + "yes" sails you to the expedition ship at sea (BR lines); after a failed
-- journey he wants you to rest (BR line); after the first success "shortcut" sails you to Podzilla (BR/EN; line ours).
function P.setupCaptain(keywordHandler, npcHandler)
	local node = keywordHandler:addKeyword({ "gunther" }, function(npc, creature, message, keywords, parameters, node)
		local player = Player(creature)
		if not player or not P.enabled() or not npcHandler:checkInteraction(npc, creature) then
			return false
		end
		if P.get(player, "Questline") < 1 then
			npcHandler:say("Gunther? The fellow who keeps telling everyone about a giant plant on the open sea? Talk to him if you want to hear his story.", npc, creature)
			npcHandler:setTopic(player:getId(), 0)
			return true
		end
		npcHandler:say("Ah, yes. I am aware you are to rendezvous with a ship at the high seas. Are you ready to embark? Yes or no?", npc, creature)
		npcHandler:setTopic(player:getId(), 48971)
		return true
	end)
	keywordHandler:addKeyword({ "yes" }, function(npc, creature, message, keywords, parameters, node)
		local player = Player(creature)
		if not player or npcHandler:getTopic(player:getId()) ~= 48971 then
			return false
		end
		npcHandler:setTopic(player:getId(), 0)
		if P.get(player, "JourneyRest") > os.time() then
			npcHandler:say("While I'm indeed aware that you are to rendezvous with a ship at the high seas, you still look a bit rough from your last endeavour. Rest up a few minutes first.", npc, creature)
			return true
		end
		npcHandler:say("Set the sails!", npc, creature)
		npcHandler:removeInteraction(npc, creature)
		player:teleportTo(P.SEA.shipArrival)
		P.SEA.shipArrival:sendMagicEffect(CONST_ME_WATERSPLASH)
		return true
	end)
	keywordHandler:addKeyword({ "shortcut" }, function(npc, creature, message, keywords, parameters, node)
		local player = Player(creature)
		if not player or not P.enabled() or not npcHandler:checkInteraction(npc, creature) then
			return false
		end
		if P.get(player, "Questline") < 2 then
			npcHandler:say("A shortcut? I only know the way to the expedition ship. Ask me about Gunther.", npc, creature)
			return true
		end
		npcHandler:say("The plant again? Fine, I know the way by now. Set the sails!", npc, creature)
		npcHandler:removeInteraction(npc, creature)
		player:teleportTo(P.PLANT_SHIP)
		P.PLANT_SHIP:sendMagicEffect(CONST_ME_WATERSPLASH)
		return true
	end)
end

-- ===== Part 2 =====
-- Protect the Bloom (BR/EN; the garden is ours, tools/family/otbm/podzilla_rooms.py).
P.ITEM.seeds = { 45646, 45647, 45648, 45649, 45650, 45651 } -- powerful pink, red, light blue, violet, purple, yellow
P.ITEM.tarsus = 48512
P.BLOOM = {
	teleport = Position(33836, 31982, 6), -- east of Two Lips (BR/EN)
	back = Position(33835, 31982, 6),
	leverFrom = Position(33975, 32051, 7), leverTo = Position(33981, 32055, 7),
	leverArrival = Position(33976, 32053, 7),
	lever = Position(33981, 32053, 7),
	exit = Position(33975, 32051, 7),
	from = Position(33973, 32061, 7), to = Position(33999, 32087, 7),
	start = { Position(33985, 32085, 7), Position(33986, 32085, 7), Position(33987, 32085, 7), Position(33988, 32085, 7), Position(33989, 32085, 7) },
	bloom = Position(33992, 32068, 7), -- The Bloom at the track's north-east corner
	bugStart = Position(33991, 32068, 7),
	plants = { Position(33975, 32063, 7), Position(33997, 32063, 7), Position(33975, 32085, 7), Position(33997, 32085, 7) },
	fertile = {
		Position(33978, 32067, 7), Position(33978, 32070, 7), Position(33978, 32073, 7), Position(33978, 32076, 7), Position(33978, 32079, 7), Position(33978, 32082, 7),
		Position(33980, 32066, 7), Position(33981, 32082, 7), Position(33983, 32066, 7), Position(33984, 32082, 7), Position(33986, 32066, 7), Position(33987, 32082, 7),
		Position(33989, 32066, 7), Position(33990, 32082, 7), Position(33992, 32066, 7), Position(33993, 32082, 7), Position(33994, 32068, 7), Position(33994, 32071, 7),
		Position(33994, 32074, 7), Position(33994, 32077, 7), Position(33994, 32080, 7),
	},
	goal = 50, -- kills (wiki 100 for up to five; family numbers, ours)
	bloomPoints = 50, -- BR
	plantReturn = 15, -- seconds (BR)
	seedLife = 60, towerLife = 60, -- seconds (BR)
	bugEvery = 3, bugStep = 600, -- ours
	towerEvery = 1500, -- ours
	limit = 15 * 60, -- ours
}
-- The track: from the bug start west along the north edge, south along the west edge, east along the south edge,
-- north along the east edge, then The Bloom (BR: north, left, south, right).
do
	local path, x0, y0, x1, y1 = {}, 33980, 32068, 33992, 32080
	for x = 33991, x0, -1 do path[#path + 1] = Position(x, y0, 7) end
	for y = y0 + 1, y1 do path[#path + 1] = Position(x0, y, 7) end
	for x = x0 + 1, x1 do path[#path + 1] = Position(x, y1, 7) end
	for y = y1 - 1, y0 + 1, -1 do path[#path + 1] = Position(x1, y, 7) end
	P.BLOOM.path = path
end
-- Each seed's blooming tower (EN: different patterns; ours: which pattern each colour gets).
P.TOWERS = {
	[45646] = { name = "pink", shape = "diamond", size = 2 },
	[45647] = { name = "red", shape = "rings", size = 4 },
	[45648] = { name = "light blue", shape = "beam", size = 4 },
	[45649] = { name = "violet", shape = "square", size = 4 },
	[45650] = { name = "purple", shape = "square", size = 2 },
	[45651] = { name = "yellow", shape = "plus", size = 4 },
}

-- Quara Quarrel (EN/BR): the heart-shaped room on floor 9 (our map), the Plant Heart object, potent dews.
P.HEART = {
	from = Position(33871, 31967, 9), to = Position(33892, 31993, 9),
	squares = { Position(33879, 31980, 9), Position(33880, 31981, 9), Position(33879, 31981, 9), Position(33881, 31981, 9), Position(33880, 31982, 9), Position(33881, 31982, 9) },
	center = Position(33880, 31981, 9),
	start = 50, -- wiki 100 for up to five; family numbers (ours)
	rise = 8, -- seconds for the fire to grow by one (ours)
	dewEvery = 4, dewMax = 6, dewLife = 30, -- ours
	-- the quara kindlers and rootthing conservators are spawns in world/otservbr-monster.xml
}
P.ITEM.dew = 48422

-- ===== Part 3 =====
P.SENTINEL_TELEPORT = Position(33820, 31999, 9)
P.SENTINEL_BACK = Position(33819, 32001, 9)
-- For the Sprout (BR/EN; the room is ours, tools/family/otbm/podzilla_rooms.py).
P.SPROUT = {
	leverFrom = Position(34007, 32051, 7), leverTo = Position(34011, 32055, 7),
	leverArrival = Position(34008, 32053, 7),
	lever = Position(34011, 32053, 7),
	exit = Position(34007, 32051, 7),
	from = Position(34005, 32061, 7), to = Position(34039, 32095, 7),
	start = { Position(34020, 32086, 7), Position(34021, 32086, 7), Position(34022, 32086, 7), Position(34023, 32086, 7), Position(34024, 32086, 7) },
	sprouts = { Position(34020, 32076, 7), Position(34024, 32076, 7), Position(34020, 32080, 7), Position(34024, 32080, 7), Position(34022, 32075, 7), Position(34022, 32081, 7), Position(34019, 32078, 7), Position(34025, 32078, 7) },
	masses = { Position(34022, 32062, 7), Position(34022, 32094, 7), Position(34006, 32078, 7), Position(34038, 32078, 7) },
	corners = { Position(34006, 32062, 7), Position(34038, 32062, 7), Position(34006, 32094, 7), Position(34038, 32094, 7) },
	goal = 50, -- bugs (wiki 100 for up to five; family numbers, ours)
	rest = 2 * 60 * 60, -- after a failure (BR)
	charge = 45, casts = 9, castEvery = 5, -- BR: 45 seconds, a spell every 5 seconds, 9 times
	vortexLife = 30, massReturn = 30, -- ours
	bugEvery = 2, bugStep = 700, bugBite = 25, -- ours
	sproutHurt = 100, -- what the players' energy does to a sprout (EN: it hurts them; amount ours)
	limit = 15 * 60, -- ours
	vortex = 22761, -- the green vortex (Podzilla's own)
}
-- The cocoons (BR coordinates; active for two hours after the 13 roots, EN).
P.COCOONS = {
	Position(33846, 31982, 8), Position(33826, 31976, 8), Position(33809, 31982, 8), Position(33810, 32027, 8), Position(33822, 32035, 8), Position(33805, 32071, 8), Position(33815, 32081, 8),
	Position(33835, 32085, 8), Position(33895, 32077, 8), Position(33892, 32067, 8), Position(33901, 32052, 8), Position(33868, 31980, 8), Position(33867, 31994, 8),
	Position(33802, 32010, 9), Position(33799, 31975, 9), Position(33845, 31975, 9), Position(33865, 31968, 9), Position(33903, 31978, 9), Position(33906, 31991, 9), Position(33866, 32026, 9),
	Position(33871, 32037, 9), Position(33910, 32072, 9), Position(33911, 32069, 9), Position(33913, 32064, 9), Position(33912, 32061, 9), Position(33905, 32065, 9), Position(33800, 32083, 9),
	Position(33800, 32052, 9), Position(33805, 32026, 9),
}
P.COCOON_RETURN = 3 * 60 -- ours
-- What hatches (EN: four creatures; the chances are ours).
P.HATCH = { { "Pupated Rootthing", 35 }, { "Enraged Pupated Rootthing", 15 }, { "Blightling", 25 }, { "Thorn Lily", 25 } }
-- Coin Toss (BR/EN; the maze is ours).
P.COIN = {
	teleport = Position(33848, 31986, 10), -- BR/EN
	outside = Position(33848, 31990, 10), -- "in the middle of the quaras" (BR), ours
	leverFrom = Position(33973, 32095, 7), leverTo = Position(33977, 32099, 7),
	leverArrival = Position(33974, 32097, 7),
	lever = Position(33977, 32097, 7),
	leverExit = Position(33973, 32095, 7),
	from = Position(33971, 32105, 7), to = Position(34007, 32141, 7),
	start = { Position(33987, 32126, 7), Position(33988, 32126, 7), Position(33990, 32126, 7), Position(33991, 32126, 7), Position(33986, 32126, 7) },
	coil = Position(33989, 32121, 7),
	exit = Position(33989, 32125, 7),
	coilRecharge = 60, -- BR
	limit = 10 * 60, -- BR
	hits = 4, -- coins to destroy the generator (ours, family numbers)
	blast = 2, -- an Overload's explosion reaches this far (ours)
	ways = {
		{ name = "north", barriers = { Position(33988, 32118, 7), Position(33989, 32118, 7), Position(33990, 32118, 7) }, generator = Position(33989, 32107, 7),
			growth = { Position(33989, 32114, 7), Position(33988, 32112, 7), Position(33990, 32111, 7), Position(33989, 32110, 7) } },
		{ name = "south", barriers = { Position(33988, 32128, 7), Position(33989, 32128, 7), Position(33990, 32128, 7) }, generator = Position(33989, 32139, 7),
			growth = { Position(33989, 32132, 7), Position(33988, 32134, 7), Position(33990, 32135, 7), Position(33989, 32136, 7) } },
		{ name = "west", barriers = { Position(33984, 32122, 7), Position(33984, 32123, 7), Position(33984, 32124, 7) }, generator = Position(33973, 32123, 7),
			growth = { Position(33980, 32123, 7), Position(33978, 32122, 7), Position(33977, 32124, 7), Position(33976, 32123, 7) } },
		{ name = "east", barriers = { Position(33994, 32122, 7), Position(33994, 32123, 7), Position(33994, 32124, 7) }, generator = Position(34005, 32123, 7),
			growth = { Position(33998, 32123, 7), Position(34000, 32122, 7), Position(34001, 32124, 7), Position(34002, 32123, 7) } },
	},
	growthReturn = 20, -- ours
}
