-- Gaia Family server: Within the Tides Quest (Quest Roadmap #29), part 1 (2026-12-01): Of Feathers and Flowers.
-- Upstream had Marapur on the map, the Timira fight and Tarun's Lost Brother part, but none of this quest:
-- Tarun had no "asuri", Gilmak Copperbeard and the palace's 12.90 creatures and princesses were missing,
-- the treasure chambers and the Marapur portal did nothing, and the carpets flew anyone to Marapur.
--
-- Sources: TibiaWiki BR backup ("Within the Tides Quest" with its coordinates and screenshots, "Gilmak
-- Copperbeard" transcript, creature pages, "Gewen"/"Iyad"/"Melian": Marapur only after Of Feathers and
-- Flowers), TibiaWiki EN ("Within the Tides Quest/Spoiler" transcripts, creature, boss and item pages).
--
-- Part 1, as on the wikis:
--   * Tarun "asuri" after The Lost Brother; the Ornate Case upstairs in the palace (32956,32673,3) gives
--     the asura leader's parchment; Tarun sends you to someone inside; Gilmak Copperbeard "nagas" names the
--     three treasure chambers and the three feathers.
--   * The princesses' rooms open for 2 Greater Fire Elementals + 3 Cave Hydras (The Flaming Orchid),
--     2 Vicious Liches + 2 Vile Destroyers (The Moonlight Aster), 1 Solitary Frost Dragon + 2 Greater
--     Energy Elementals (The Winter Bloom), killed again before every entry (EN); a princess appears when
--     you enter and can be fought again after her boss wait (EN 20 h, our boss rule). Her feather lies in
--     her corpse for every fighter who still needs one. The Flaming Orchid gives Lost Palace Raider (BR).
--   * With the feather in the backpack, flowers appear for a moment at the three spots (Ankrahmun:
--     dawnfire blossoms, Folda: frost flowers, Edron: midnight flowers that block the way); using one drops
--     you into a room with a sealed door and a chest: Silver Hand, Golden Hand, Sir Valorcrest's
--     handwritten message; his coffin (upper part, 33266,31768,10) holds the Bronze Hand. Silver on Golden,
--     then Bronze on both: the Asuri Talisman (BR message). Lost parts: the chests again after 20 h (BR).
--   * The portal in the Kha'zeel Mountains (33036,32737,2) takes whoever carries the talisman to Marapur
--     (33842,32854,7, BR); the mission is then complete and the carpets fly you there.
-- Ours (no wiki tells): the parchment's text (from BR's summary), the Ornate Case look (an ornamented
-- chest; the client name is unknown to us), Tarun's and Gilmak's in-between lines, the door messages, the
-- flowers' looks, timing and squares, an exit portal in each chamber (our map has none), the princesses'
-- loot chances, the crack into the Greater Energy Elementals' room (BR screenshot; missing on our map),
-- a princess left alone in her room goes away after 10 minutes.
Family = Family or {}
Family.withinTheTides = true

FamilyTides = FamilyTides or {}
local T = FamilyTides
T.S = Storage.Quest.U12_90.WithinTheTides

T.ITEM = {
	peacock = 38633,
	flamingo = 38634,
	swan = 38635,
	silver = 38649,
	golden = 38650,
	bronze = 38651,
	silverGolden = 38843,
	talisman = 38844,
	message = 38934,
	parchment = 2833,
	ornateCase = 39396,
	crack = 21973,
	portal = 35500,
	forcefield = 1949,
}

T.AID = {
	flower = 48823,
	exit = 48824,
}

T.PARCHMENT_TEXT = "My sisters, the portal in the mountains near Ankrahmun still leads to the isle of the nagas, our old " ..
	"foes who drove us from our home. It answers only to the artefact of three hands. Each hand rests in a hidden " ..
	"chamber, and each chamber shows itself only to one who carries a feather of the birds we hold sacred: the " ..
	"flamingo, the swan and the peacock. Guard your feathers well."

-- The three princesses and the creatures that open their rooms (TibiaWiki EN/BR).
T.BOSSES = {
	orchid = {
		name = "The Flaming Orchid",
		feather = 38634,
		door = Position(32959, 32679, 2),
		from = Position(32952, 32676, 2),
		to = Position(32958, 32682, 2),
		inside = Position(32958, 32679, 2),
		outside = Position(32960, 32679, 2),
		spawn = Position(32955, 32679, 2),
		need = { { "greater fire elemental", 2, "greater fire elementals" }, { "cave hydra", 3, "cave hydras" } },
		achievement = "Lost Palace Raider",
	},
	aster = {
		name = "The Moonlight Aster",
		feather = 38633,
		door = Position(32947, 32679, 2),
		from = Position(32940, 32676, 2),
		to = Position(32946, 32682, 2),
		inside = Position(32946, 32679, 2),
		outside = Position(32948, 32679, 2),
		spawn = Position(32943, 32679, 2),
		need = { { "vicious lich", 2, "vicious liches" }, { "vile destroyer", 2, "vile destroyers" } },
	},
	bloom = {
		name = "The Winter Bloom",
		feather = 38635,
		door = Position(32925, 32660, 8),
		from = Position(32916, 32656, 8),
		to = Position(32924, 32664, 8),
		inside = Position(32924, 32660, 8),
		outside = Position(32926, 32660, 8),
		spawn = Position(32920, 32660, 8),
		need = { { "solitary frost dragon", 1, "solitary frost dragons" }, { "greater energy elemental", 2, "greater energy elementals" } },
	},
}
T.BOSS_ORDER = { "orchid", "aster", "bloom" }

-- creature name -> boss key
T.KEY_CREATURES = {}
for key, b in pairs(T.BOSSES) do
	for _, n in ipairs(b.need) do
		T.KEY_CREATURES[n[1]] = key
	end
end

-- The treasure chambers (BR coordinates; landing squares right below the spots, ours where the BR
-- spot is rock).
T.CHAMBERS = {
	silver = {
		feather = 38634, flowerId = 38644, spot = Position(33279, 32785, 7), radius = 3, appear = true,
		land = Position(33280, 32788, 8), door = Position(33282, 32787, 8), doorOut = Position(33281, 32787, 8), doorIn = Position(33283, 32787, 8),
		chest = Position(33287, 32785, 8), item = 38649, storage = "SilverHand",
		exit = Position(33279, 32791, 8), exitTo = Position(33280, 32786, 7),
	},
	golden = {
		feather = 38635, flowerId = 38643, spot = Position(32082, 31527, 7), radius = 3, appear = true,
		land = Position(32082, 31527, 8), door = Position(32080, 31527, 8), doorOut = Position(32081, 31527, 8), doorIn = Position(32079, 31527, 8),
		chest = Position(32076, 31524, 8), item = 38650, storage = "GoldenHand",
		exit = Position(32083, 31531, 8), exitTo = Position(32082, 31528, 7),
	},
	message = {
		feather = 38633, flowerId = 38648, spot = Position(33262, 31735, 10), radius = 5, appear = false,
		land = Position(33272, 31732, 11), -- no sealed door on our map: the way to the chest is open
		chest = Position(33262, 31726, 11), item = 38934, storage = "Message",
		exit = Position(33274, 31734, 11), exitTo = Position(33262, 31736, 10),
	},
}
T.COFFIN = Position(33266, 31768, 10)
T.ORNATE_CASE = Position(32956, 32673, 3)
T.GEE_CRACK = Position(32963, 32671, 6)
T.PORTAL = Position(33036, 32737, 2)
T.PORTAL_BACK = Position(33842, 32852, 7)
T.ARRIVAL = Position(33842, 32854, 7)
T.PORTAL_OUT = Position(33036, 32739, 2)
T.CHEST_WAIT = 20 * 60 * 60 -- BR: lost parts from the chests again after 20 hours
T.BOSS_WAIT = 20 * 60 * 60 -- EN: 20 h (our boss rule applies through Family.bossWaitEnd)

function T.get(player, key)
	return math.max(0, player:getStorageValue(T.S[key]))
end

function T.set(player, key, value)
	player:setStorageValue(T.S[key], value)
end

function T.stage(player)
	return T.get(player, "Questline")
end

function T.advance(player, value)
	if T.stage(player) < value then
		T.set(player, "Questline", value)
		return true
	end
	return false
end

-- Counts items anywhere the player carries them, the extra slot too.
function T.has(player, itemId)
	if player:getItemCount(itemId) > 0 then
		return true
	end
	for slot = CONST_SLOT_FIRST, CONST_SLOT_LAST do
		local item = player:getSlotItem(slot)
		if item and item:getId() == itemId then
			return true
		end
	end
	return false
end

-- KV with the kills that open a princess's room.
local function kv(player)
	return player:kv():scoped("family-tides")
end

function T.kills(player, creatureName)
	return kv(player):get("kill-" .. creatureName) or 0
end

function T.addKill(player, creatureName)
	kv(player):set("kill-" .. creatureName, T.kills(player, creatureName) + 1)
end

function T.missing(player, key)
	local out = {}
	for _, n in ipairs(T.BOSSES[key].need) do
		local left = n[2] - T.kills(player, n[1])
		if left > 0 then
			out[#out + 1] = string.format("%d %s", left, left == 1 and n[1] or n[3])
		end
	end
	return out
end

function T.resetKills(player, key)
	for _, n in ipairs(T.BOSSES[key].need) do
		kv(player):set("kill-" .. n[1], 0)
	end
end

function T.bossWait(player, key)
	return kv(player):get("wait-" .. key) or 0
end

function T.setBossWait(player, key)
	local value = os.time() + T.BOSS_WAIT
	if Family.bossWaitEnd then
		value = Family.bossWaitEnd(value)
	end
	kv(player):set("wait-" .. key, value)
end

-- Does the player still need this princess's feather (on the quest, talisman not made, no feather)?
function T.needsFeather(player, featherId)
	local stage = T.stage(player)
	return stage >= 1 and stage < 5 and not T.has(player, featherId)
end

-- Does the player have this hand (or what it became)?
function T.hasPart(player, part)
	if T.has(player, T.ITEM.talisman) then
		return true
	end
	if part == "silver" or part == "golden" then
		return T.has(player, T.ITEM[part]) or T.has(player, T.ITEM.silverGolden)
	end
	if part == "bronze" then
		return T.has(player, T.ITEM.bronze)
	end
	if part == "message" then
		return T.has(player, T.ITEM.message) or T.has(player, T.ITEM.bronze) or T.get(player, "BronzeHand") > 0
	end
	return false
end

function T.inRoom(pos, b)
	return pos.z == b.from.z and pos.x >= b.from.x and pos.x <= b.to.x and pos.y >= b.from.y and pos.y <= b.to.y
end

-- Quest log text (ours; the wikis give none).
function T.describe(player)
	local s = T.stage(player)
	if s >= 6 then
		return "You built the Asuri Talisman and passed the portal in the Kha'zeel Mountains. You have reached Marapur, the secret island of the nagas."
	elseif s == 5 then
		return "The Asuri Talisman is complete. Use it to pass the portal high in the Kha'zeel Mountains between Tiquanda and Ankrahmun."
	elseif s == 4 then
		return "Gilmak Copperbeard overheard where the three treasure chambers are: near a dragon skeleton at the tar seas of the southern Darama desert holding a flamingo feather, east of the mountains of Folda holding a swan feather, and north of the cemetery of Stonehome holding a peacock feather. The asuri princesses in the palace own those feathers."
	elseif s == 3 then
		return "Tarun has heard stories about the nagas but knows nothing of the treasure chambers. Perhaps someone inside the Asura Palace overheard something."
	elseif s == 2 then
		return "An ornate case in the Asura Palace held a parchment about a secret portal to the home of the nagas and an artefact of three parts. Tell Tarun about it."
	end
	return "Tarun wonders where the asuri disappear to. Explore the Asura Palace once more and find out."
end

-- Part 2 (2026-12-01): Coastal Concerns.
--   * Nilavarna (BR 33729,32824,6) "mission", "yes": the sick beavers, talk to Dhira (BR); Dhira (BR
--     33726,32861,7) "mission": moon mint from the Fading Isles and a coral branch of the Great Pearl Fan
--     Reef (BR/EN; Dhira first works too, with EN's "Would you help?"). The moon mint plants give a moon
--     mint; the coral branch is Foam Stalker loot (EN/BR creature pages). In the Silvertides laboratory the
--     coral branch on the mortar gives coral powder, the moon mint and the coral powder in the refiner of
--     magic give the cure (BR/EN; the messages are ours). Dhira takes the cure (BR/EN).
--   * Nilavarna: 300 foam stalkers and two-headed turtles (both wikis), counted for everyone who hurt
--     them; then Timira the Many-Headed (EN/BR lines). Her fight is upstream's encounter with Rodrigo's
--     numbers (scripts/quests/marapur/actions_boss_timira_fight.lua); when she dies she appears as the NPC
--     Timira for a minute (EN/BR transcript). Nilavarna's report gives the Colourful Water Lily (BR/EN).
--   * Beaver Breakout (Rodrigo: the mini world change, chance ours): on 1 server start in 3, five Giant
--     Beavers run loose around their pen in Silvertides (BR: "soltos em Silvertides"), and only then the
--     water lily tames one: the Giant Beaver mount and Beaver Away (both wikis; the lily is used up and the
--     beaver goes with you, ours, like other taming).
-- Ours: Nilavarna's and Dhira's in-between lines, the lab messages, the moon mint wait, the corrupted
-- water's 10% health and mana, Timira's minute, the NPC looks, the breakout chance and squares.
T.NILAVARNA_TEXT = {
	start = {
		"We don't have many visitors here in Marapur. But we are always excited to learn more about the world out there. And as you asked: Yes, there is something that worries me. Would you help?",
	},
	accept = {
		"Your assistance is highly appreciated. Well, listen: We are keeping giant beavers as a kind of helpers and workers. They play a vital role in the harvesting and transportation of lily pads, star leaf and other plants we rely on. ...",
		"But now, many of them are sick and we need a cure. Please talk to their keeper Dhira. He will know more.",
	},
	kills = {
		"As I said, there is another problem. There are creatures living beneath this island who are more dangerous than parders or moas. Foam stalkers, a kind of elemental beasts, and huge two-headed turtles. ...",
		"Usually they stay in the reef caves of the Great Pearl Fan Reef. But lately they appear at the surface now and then. They already raided some small fishing stations and I'm afraid it won't stop there. ...",
		"Please dive down into the reef and get rid of some of them.",
	},
	timira = {
		"Great! You rendered a great favour to our island. But there is one last thing. There is a naga who is - or rather was - a highly regarded philosopher and poet amongst the mountain folk and the coastal nagas alike. ...",
		"Her name is Timira. Not a mountain naga and not a coast naga either. She feels dedicated to both of our kind and somehow it works. Well, worked. She became an esteemed counsellor to even maharani Saraki and myself. ...",
		"Her wise advice really helped to soothe the tensions between Moonfall and Silvertides. But I'm afraid, this is also the reason of her downfall. She changed, you know. She suddenly became irascible and aggressive, and even her looks changed. ...",
		"She developed more and more animalistic, even beastly aspects, quite like the nagas who defile the sunken temple these days. Therefore I'm sure that the asuri are behind it. ...",
		"There is no other explanation for Timira's sudden change. But we can't give up on her. Please, try to save her! She secluded herself in a cave underneath the Emerald Gardens.",
	},
	redeemed = {
		"Timira could be redeemed? You did not have to kill her? Praise to the Moon Goddess ... and to you of course. Now, Timira can once again further the relations of mountain folk and coast folk. ...",
		"Please take this as a sign of our gratitude. This is a flower our beavers appreciate as a kind of delicacy. One of them might follow you if you offer it.",
	},
}
T.DHIRA_TEXT = {
	ask = {
		"Yes, to be honest, there is something: We are keeping giant beavers as a kind of helpers and workers. They play a vital role in the harvesting and transportation of lily pads, star leaf and other plants we rely on. ...",
		"But now, many of them are sick and we need a cure. Would you help?",
	},
	sent = {
		"Ha, our gracious raja did not forget me and sent some help! Wonderful. Well, I already know what kind of ingredients are needed to brew a cure. But to get them is the difficult task. First, you have to find moon mint, a very rare herb. ...",
		"It grows in only some few places on these isles. I'm not completely sure, where exactly, though. But you should search the Fading Isles, I guess. ...",
		"The second ingredient is a kind of coral that only grows in the Great Pearl Fan Reef. But caution: the foam stalkers don't like it if someone tries to take their corals away. ...",
		"Feel free to use the alchemy laboratory here in Silvertides to brew the cure.",
	},
	yes = {
		"Thank you! I already know what kind of ingredients are needed to brew a cure. But to get them ist the difficult task. First, you have to find moon mint, a very rare herb. ...",
		"It grows in only some few places on these isles. I'm not completely sure, where exactly, though. But you should search the Fading Isles, I guess. ...",
		"The second ingredient is a kind of coral that only grows in the Great Pearl Fan Reef. But caution: the foam stalkers don't like it if someone tries to take their corals away. ...",
		"Feel free to use the alchemy laboratory here in Silvertides to brew the cure.",
	},
	thanks = "Thank you! With this elixir, our poor beavers will soon be cured.",
}
T.ITEM.moonMintPlant = 39131
T.ITEM.moonMint = 39132
T.ITEM.coralBranch = 39406
T.ITEM.coralPowder = 39397
T.ITEM.cure = 39398
T.ITEM.waterLily = 39548
T.KILL_TASK = 300
T.KILL_CREATURES = { ["foam stalker"] = true, ["two-headed turtle"] = true }
T.LAB_FROM = Position(33768, 32853, 7)
T.LAB_TO = Position(33776, 32855, 7)
T.MORTAR_IDS = { 34365, 34366 }
T.REFINER_IDS = { 34336, 34337, 34338, 34339, 34340, 34341, 34342 }
T.TIMIRA_NPC_POS = Position(33816, 32704, 9)
T.BEAVER_MOUNT = 201
T.BREAKOUT_CHANCE = 3 -- one server start in three (ours)
T.BREAKOUT_SPOTS = {
	Position(33720, 32849, 7),
	Position(33731, 32849, 7),
	Position(33720, 32863, 7),
	Position(33731, 32860, 7),
	Position(33716, 32863, 7),
}
T.MINT_WAIT = 10 * 60 -- ours

function T.coastal(player)
	return T.get(player, "Coastal")
end

function T.inLab(pos)
	return pos.z == T.LAB_FROM.z and pos.x >= T.LAB_FROM.x and pos.x <= T.LAB_TO.x and pos.y >= T.LAB_FROM.y and pos.y <= T.LAB_TO.y
end

-- Nilavarna's mission talk (Coastal Concerns). Returns the lines to say and whether a "yes" is awaited.
function T.nilavarnaMission(player)
	local c = T.coastal(player)
	if c == 0 then
		return T.NILAVARNA_TEXT.start, "start"
	elseif c <= 2 then
		return { "Please talk to Dhira, the keeper of our beavers. He will know more about the cure." }, nil
	elseif c == 3 then
		T.set(player, "Coastal", 4)
		T.set(player, "CoastalKills", 0)
		return T.NILAVARNA_TEXT.kills, nil
	elseif c == 4 then
		return { "Did you already kill some foam stalkers and two-headed turtles?" }, "kills"
	elseif c == 5 then
		if T.get(player, "TimiraRedeemed") >= 1 then
			T.set(player, "Coastal", 6)
			player:addItem(T.ITEM.waterLily, 1)
			return T.NILAVARNA_TEXT.redeemed, nil
		end
		return { "Please, try to save Timira! She secluded herself in a cave underneath the Emerald Gardens." }, nil
	end
	return { "Thank you again for all you did for our island." }, nil
end

function T.nilavarnaYes(player, topic)
	if topic == "start" then
		T.set(player, "Coastal", 1)
		return T.NILAVARNA_TEXT.accept
	elseif topic == "kills" then
		local done = T.get(player, "CoastalKills")
		if done < T.KILL_TASK then
			return { string.format("You have killed %d of them so far. Please get rid of %d more.", done, T.KILL_TASK - done) }
		end
		T.set(player, "Coastal", 5)
		return T.NILAVARNA_TEXT.timira
	end
	return nil
end

function T.dhiraMission(player)
	local c = T.coastal(player)
	if c == 0 then
		return T.DHIRA_TEXT.ask, "help"
	elseif c == 1 then
		T.set(player, "Coastal", 2)
		return T.DHIRA_TEXT.sent, nil
	elseif c == 2 then
		if player:removeItem(T.ITEM.cure, 1) then
			T.set(player, "Coastal", 3)
			return { T.DHIRA_TEXT.thanks }, nil
		end
		return { "Please bring me moon mint from the Fading Isles and a coral branch from the Great Pearl Fan Reef, and brew the cure in our laboratory." }, nil
	end
	return { "Our beavers are recovering, thanks to you." }, nil
end

function T.dhiraYes(player)
	if T.coastal(player) == 0 then
		T.set(player, "Coastal", 2)
		return T.DHIRA_TEXT.yes
	end
	return nil
end

function T.describeCoastal(player)
	local c = T.coastal(player)
	if c >= 6 then
		return "Timira was redeemed and Nilavarna gave you a colourful water lily. Giant beavers love them; when they run loose around Silvertides, one of them might follow you."
	elseif c == 5 then
		if T.get(player, "TimiraRedeemed") >= 1 then
			return "You redeemed Timira. Tell raja Nilavarna about it."
		end
		return "Nilavarna asked you to save Timira, a philosopher who became aggressive and beastly. She hides in a cave underneath the Emerald Gardens."
	elseif c == 4 then
		return string.format("Nilavarna asked you to kill foam stalkers and two-headed turtles in the Great Pearl Fan Reef: %d of %d.", math.min(T.get(player, "CoastalKills"), T.KILL_TASK), T.KILL_TASK)
	elseif c == 3 then
		return "Dhira thanked you for the cure. Raja Nilavarna has another problem."
	elseif c == 2 then
		return "Dhira needs moon mint from the Fading Isles and a coral branch from the foam stalkers of the Great Pearl Fan Reef. Grind the coral in the mortar and brew the cure in the refiner of magic of the Silvertides laboratory."
	end
	return "Raja Nilavarna of Silvertides asked you to help with the sick giant beavers. Their keeper Dhira knows more."
end
