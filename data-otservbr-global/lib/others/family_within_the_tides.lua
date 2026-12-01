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
	for slot = CONST_SLOT_FIRST or 1, CONST_SLOT_LAST or 10 do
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

-- Part 3 (2026-12-01): Star-Crossed Lovers and the observatory (Mountainous Matters I).
--   * Candra (BR 33729,32828,4) "mission", "yes": talk to Tarisu (BR 33799,32860,6) and Vrisaki (BR 33780,32734,2).
--     Tarisu sends you to Dhira first (Coastal Concerns), Vrisaki to Udu (BR 33849,32788,2) first; once the cure is
--     given / the observatory works, they name the omens (EN transcripts).
--   * Udu "mission", "yes": her sealed door (33847,32785,4) opens; down by the water wheel (33842,32787,7) the lever
--     north of it slows the wheel, a hammer repairs it (BR messages); the lens from the moa nest (33716,32777,2, BR);
--     the celestial chart at night at the three spots (EN/BR messages; within 2 squares, ours).
--   * The omens: blessed water (the pile of dry wood 33810,32760,6 gives a splint, the brightly burning flames
--     33823,32777,6 light it, it melts the frozen pond 33789-33790,32670-32671,7, then the pond gives the water),
--     the moonshine pearl (the large seashell 33889,32735,8 under the Emerald Gardens vortex; again after a minute, EN;
--     the shimmering pearl of the temple seashell 33654,32762,8 only during the mission, EN), the coral vow flower
--     (the Venerable Foam Stalker's spume next to the burnt flower 33738,32680,5) and a living damselfly (Nihaka
--     "damselfly" gives the kit; the dead damselflies at the big naga statue 33703,32805,5; a juice squeezer on a
--     mango, the flask on a honeycomb, the honeyed juice on the statue's water brings damselflies; the kit on one).
--     Candra takes the water and the pearl, Nihaka (BR 33721,32769,3) the flower and the damselfly; the second of
--     them tells of Kusuma (BR lines, both orders).
--   * Kusuma: the sealed door 33717,32767,5 opens after that; the energy vein 33711,32771,5 takes you into her room
--     (33711,32778,5) where she appears; the vein 33709,32777,5 takes you out (ours); the chest 33712,32777,5 holds
--     the gemmed lotus brooch. Candra or Nihaka: the Lilypad Backpack and Wedding Planner (BR/EN).
-- Ours: the in-between lines, door, lever and pond messages, the damselflies' number and minute, the flower's minute,
-- the chart's 2 squares, the NPC looks, Kusuma's 20 h wait by our boss rule, the vein out.
T.ITEM.glassLens = 39241
T.ITEM.chart = 39136
T.ITEM.splint = 39144
T.ITEM.burningSplint = 39137
T.ITEM.blessedWater = 39145
T.ITEM.moonshinePearl = 39134
T.ITEM.shimmeringPearl = 39135
T.ITEM.spume = 39240
T.ITEM.vowFlower = 39141
T.ITEM.vowFlowerPlant = 39140
T.ITEM.burntVowFlower = 39239
T.ITEM.kitEmpty = 4863
T.ITEM.kitDamselfly = 39340
T.ITEM.mango = 5096
T.ITEM.mangoJuice = 39338
T.ITEM.honeyJuice = 39339
T.ITEM.honeycomb = 5902
T.ITEM.hammer = 3460
T.ITEM.brooch = 39573
T.ITEM.lilypadBackpack = 39754
T.ITEM.woodPile = 39143
T.ITEM.flames = 39138
T.ITEM.waterWheel = 39542
T.ITEM.wheelLever = 39512
T.FROZEN_POND = { 39123, 39124, 39125, 39126 }
T.SEASHELL_MOON = { full = 39128, empty = 39127 }
T.SEASHELL_SHIMMER = { full = 39130, empty = 39129 }
T.UDU_DOOR = Position(33847, 32785, 4)
T.KUSUMA_DOOR = Position(33717, 32767, 5)
T.KUSUMA_VEIN_IN = Position(33711, 32771, 5)
T.KUSUMA_VEIN_OUT = Position(33709, 32777, 5)
T.KUSUMA_ROOM_FROM = Position(33709, 32777, 5)
T.KUSUMA_ROOM_TO = Position(33715, 32779, 5)
T.KUSUMA_LAND = Position(33711, 32778, 5)
T.KUSUMA_SPAWN = Position(33714, 32778, 5)
T.KUSUMA_OUT = Position(33711, 32772, 5)
T.KUSUMA_CHEST = Position(33712, 32777, 5)
T.LENS_NEST = Position(33716, 32777, 2)
T.STATUE_FROM = Position(33700, 32801, 5)
T.STATUE_TO = Position(33706, 32807, 5)
T.CHART_SPOTS = {
	{ bit = 1, pos = Position(33716, 32677, 5), text = "You chart the Turtle constellation: Eight stars that form the shape of a two-headed turtle just over the Northern horizon." },
	{ bit = 2, pos = Position(33876, 32818, 6), text = "You chart the Southern Crab constellation: Sixteen bright stars that form a crab appear low on the Southern horizon." },
	{ bit = 4, pos = Position(33747, 32786, 2), text = "You chart the Smaller Rose constellation: Ten dim stars, rising from the Western horizon, form the shape of a rose." },
}

local function hasBit(player, key, bit)
	return math.floor(T.get(player, key) / bit) % 2 == 1
end
T.hasBit = hasBit

function T.setBit(player, key, bit)
	if not hasBit(player, key, bit) then
		T.set(player, key, T.get(player, key) + bit)
	end
end

function T.isNight()
	return getTibiaTimerDayOrNight and getTibiaTimerDayOrNight() == "night"
end

local function kusumaReport(player)
	if T.get(player, "KusumaKilled") >= 1 then
		T.set(player, "Lovers", 4)
		player:addItem(T.ITEM.lilypadBackpack, 1)
		player:addAchievement("Wedding Planner")
		return true
	end
	return false
end

-- Each NPC: talk(player, message, topic) -> lines (string or table) or nil, next topic.
T.TALK = {}

T.TALK.Candra = function(player, msg, topic)
	local l = T.get(player, "Lovers")
	if topic == "help" then
		if msg == "yes" then
			T.set(player, "Lovers", 1)
			return "Thank you! Perhaps a stranger can accomplish something we can't. I guess you should talk to our shaman Tarisu. His word carries weight in this matter. He might know what to do to convince my father."
		end
		return "Oh. I understand."
	end
	if msg == "nihaka" then
		return "He is wonderful! Brave, handsome and always kind and understanding. A true prince, I tell you. I'm sure that I want be with him forever, really."
	elseif msg == "pearl" then
		return {
			"There ist a special clam, the moonshine shell. It is unique and exists only once in the waters around this island. You can find it in an old temple, that sunk below sea level long ago. ...",
			"We still consider it a sacred site and the moonshine shell rests in there, in a secret chamber. Inside the clam you will find the moonshine pearl.",
		}
	elseif msg ~= "mission" then
		return nil
	end
	if l == 0 then
		return {
			"You know, in fact there is something ... It is a very personal matter, but I'm really desperate, so I will tell you about it. I'm in love with Nihaka. The problem is, he's not one of the coast folk, but he is a mountain naga. ...",
			"The fact that his mother is the mountain nagas' maharani doesn't help, of course. Neither that my father is our raja. We want to marry but our parents are not happy about it. ...",
			"We need their approval but they won't listen to us. Would you help us?",
		}, "help"
	elseif l == 3 then
		if kusumaReport(player) then
			return {
				"You succeeded! You defeated Kusuma and convinced our parents by finding our omens. Now I can marry Nihaka and I'm sure that both of our people will benefit from this wedding, too. Thank you so much! You will get an invitation, promised! ...",
				"And please take this as a small sign of our gratitude.",
			}
		end
		return "Please, find Kusuma and get her out of the way. I'm sure she hides in a cave somewhere in the mountains."
	elseif l >= 4 then
		return "Thank you again! The wedding preparations are in full swing."
	end
	if T.get(player, "Tarisu") < 2 then
		return "Please talk to our shaman Tarisu. He might know what to do to convince my father."
	end
	-- Candra's omens: the blessed water and the moonshine pearl
	local gave = false
	if not hasBit(player, "CandraOmens", 1) and player:removeItem(T.ITEM.blessedWater, 1) then
		T.setBit(player, "CandraOmens", 1)
		gave = true
	end
	if not hasBit(player, "CandraOmens", 2) and player:removeItem(T.ITEM.moonshinePearl, 1) then
		T.setBit(player, "CandraOmens", 2)
		gave = true
	end
	local mine = T.get(player, "CandraOmens") == 3
	local his = T.get(player, "NihakaOmens") == 3
	if mine and gave then
		if his then
			T.set(player, "Lovers", 3)
			return {
				"The moonshine pearl and the holy water! You found them. Thank you so much! But there is is one last thing. I wondered why all those problems with our omens showed up right now and at the same time. ...",
				"Someone activley tried to sabotage our marriage, there is no other explanation. But nobody knew about all of this save you, Nihaka and me, our shamans, our parents ... and a friend of mine. Her name is Kusuma. ...",
				"I made some inquiries and found out that ... It hurts so much but Kusuma isn't a friend and she's not even a naga. She's a disguised asura and betrayed my confidence to gain information about our wedding plans. ...",
				"Please, find her and get her out of the way. I'm sure she hides in a cave somewhere in the mountains.",
			}
		end
		return "The moonshine pearl and the holy water! You found them. Thank you so much! Please, find Nihaka's omens as well."
	elseif mine then
		return "You already brought my omens. Please, find Nihaka's omens as well."
	elseif hasBit(player, "CandraOmens", 1) and not hasBit(player, "CandraOmens", 2) then
		return "Yes, this ist the holy water! I hope you will find the pearl as well."
	elseif hasBit(player, "CandraOmens", 2) then
		return "The moonshine pearl! I hope you will find the holy water as well."
	end
	return "Please bring me a vial of holy water from the pond on our cemetery island and a moonshine pearl."
end

T.TALK.Tarisu = function(player, msg, topic)
	if msg == "water" then
		return "There is a blessed pond from which you have to take the water. You will find it on a small island in the north, a silent and holy place where we lay to rest our departed."
	elseif msg == "pearl" then
		return {
			"There is a special clam, the moonshine shell. It is unique and exists only once in the waters around this island. You can find it in an old temple, that sunk below sea level long ago. ...",
			"We still consider it a sacred site and the moonshine shell rests in there, in a secret chamber. Inside the clam you will find the moonshine pearl.",
		}
	elseif msg ~= "mission" then
		return nil
	end
	if T.get(player, "Lovers") < 1 then
		return "The tides are calm. I have nothing to ask of you."
	end
	local t = T.get(player, "Tarisu")
	if t == 0 then
		T.set(player, "Tarisu", 1)
		return {
			"I know the raja is quite doubtful concerning his daughter's romantic choices. But in fact, I believe both of our people could benefit from this wedding: the coast folk as well as the mountain nagas. Alright, I will help Candra. ...",
			"But first I need your help as well. Some of our beavers are sick and need a cure. Please talk to their keeper Dhira, he can tell you more about the cure needed. ...",
			"And perhaps you should also talk to Vrisaki, the mountain nagas' shaman. She also might have a word in this.",
		}
	elseif t == 1 then
		if T.coastal(player) < 3 then
			return "Please help Dhira with the cure for our beavers first."
		end
		T.set(player, "Tarisu", 2)
		return {
			"Thank you for your help with the beavers. Dhira told me that they are already recovering. Now, listen. Candra needs to prove that this marriage is not ill-fated. She has to present two things that we consider good omens for a wedding: ...",
			"a vial of holy water from the pond on our cemetary island and a moonshine pearl.",
		}
	end
	return "Candra needs a vial of holy water from the pond on our cemetery island and a moonshine pearl."
end

T.TALK.Vrisaki = function(player, msg, topic)
	if msg == "naga eggs" then
		return T.vrisakiEggs(player)
	elseif msg == "flower" then
		return "Coral Vow is a very rare flower that grows only high up in the mountains. You have to search for it high above sea level."
	elseif msg == "damselfly" then
		return "We consider them as a kind of holy animals and good omens for lovers. They are very rare on this island but you can always find some at the fountain on the cliff at the southernmost part of the mountains across the bridge."
	elseif msg ~= "mission" then
		return nil
	end
	local v = T.get(player, "Vrisaki")
	if T.get(player, "Lovers") < 1 then
		return "May the mountain spirits protect and guide you."
	elseif v == 0 then
		T.set(player, "Vrisaki", 1)
		return {
			"I know the maharani is quite doubtful concerning her son's romantic choices. But in fact, I believe both of our people could benefit from this wedding: the mountain folk as well as the coast nagas. Alright, I will help Nihaka. ...",
			"But first I need your help as well. We mountain nagas operate a highly developed observatory. But something seems to be broken. Please talk to my sister Udu, our astronomer. She can tell you what's wrong with the observatory. ...",
			"And perhaps you should also talk to Tarisu, the coast nagas' shaman. He also might have a word in this.",
		}
	elseif v == 1 then
		if T.get(player, "Udu") < 5 then
			return "Please help my sister Udu with the observatory first."
		end
		T.set(player, "Vrisaki", 2)
		return "Thank you for your help with the observatory. Now, listen. Nihaka needs to prove that this marriage is not ill-fated. He has to present two things that we consider good omens for a wedding: a coral vow flower and a damselfly."
	end
	return "I think both of our people will benefit from this wedding."
end

T.TALK.Udu = function(player, msg, topic)
	if msg == "turtle" then
		return "Eight stars form the shape of a two-headed turtle. This constellation is most significant during summer and those born under it are known for generousity."
	elseif msg == "crab" then
		return "Sixteen bright stars that form the shape of a crab. This constellation is most significant during autumn and those born under it are believed to be highly independent."
	elseif msg == "rose" then
		return "Ten dim stars form the shape of a rose. The constellation represents one of our past rulers and is most significant on the spring equinox. Those born under it have unbridled passions."
	end
	local u = T.get(player, "Udu")
	if topic == "assist" then
		if msg == "yes" then
			T.set(player, "Udu", 1)
			return {
				"Thank you! Well, my observatory isn't working properly right now. Something is wrong with the mechanisms that run this entire facility. You have to go down into the cave beneath this rock spire. ...",
				"Something seems to block the water-powered mechanisms down there. The entrance is here in my house but I grant you access, of course.",
			}
		end
		return "Oh. Perhaps another time."
	end
	if msg ~= "mission" then
		return nil
	end
	if u == 0 then
		return "Indeed, there is something. I need some help with my observatory. Would you perhaps take the time and assist me?", "assist"
	elseif u == 1 then
		return "Something seems to block the water-powered mechanisms in the cave beneath this rock spire."
	elseif u == 2 then
		T.set(player, "Udu", 3)
		return "You fixed the water wheel, that's good. But I'm missing an important piece of my main telescope: the lens. A moa stole it, so perhaps you should search for it in one of their nests."
	elseif u == 3 then
		if not player:removeItem(T.ITEM.glassLens, 1) then
			return "A moa stole the lens of my main telescope. Perhaps you should search for it in one of their nests."
		end
		T.set(player, "Udu", 4)
		player:addItem(T.ITEM.chart, 1)
		return {
			"There it is! Well done, two-leg. But there is one last thing. I need some help with this celestial chart. It sill misses three important star constellations: the Turtle, the Southern Crab and the Smaller Rose. ...",
			"Please chart them by visiting the proper sites on this island. You will spot the Turtle high in the mountains of the Murmuring Wilderness. You can chart the Southern Crab at the great statue in the Sparkling Lagoon. ...",
			"And the best place to chart the Smaller Rose is the watchtower in Moonfall.",
		}
	elseif u == 4 then
		if T.get(player, "Charts") ~= 7 then
			if not T.has(player, T.ITEM.chart) then
				player:addItem(T.ITEM.chart, 1)
				return "You lost the celestial chart? Here is another one. Chart the Turtle, the Southern Crab and the Smaller Rose."
			end
			return "The chart still misses some of the three constellations: the Turtle, the Southern Crab and the Smaller Rose."
		end
		player:removeItem(T.ITEM.chart, 1)
		T.set(player, "Udu", 5)
		return "The chart is finally complete! Thank you so much for your help."
	end
	return "My observatory works again, thanks to you."
end

T.TALK.Nihaka = function(player, msg, topic)
	local l = T.get(player, "Lovers")
	if msg == "flower" then
		return "Coral Vow is a very rare flower that grows only high up in the mountains of the Murmuring Wilderness. You have to search for it high above sea level."
	elseif msg == "damselfly" then
		if T.get(player, "Vrisaki") < 2 then
			return nil
		end
		if hasBit(player, "Flags", 1) then
			return {
				"They are all dead? Terrible! I'm sure the asuri are behind it. But you have to catch one alive as a good omen. Perhaps there is a way to lure some more. Damselflies love honeyed mango juice. ...",
				"If you pour some into the holy wells water, it might attract some more of them.",
			}
		end
		if not T.has(player, T.ITEM.kitEmpty) and not T.has(player, T.ITEM.kitDamselfly) then
			player:addItem(T.ITEM.kitEmpty, 1)
		end
		return "You have to catch one alive. Take this, it might help."
	elseif msg ~= "mission" then
		return nil
	end
	if l == 3 then
		if kusumaReport(player) then
			return {
				"You succeeded! You defeated Kusuma and convinced our parents by finding our omens. Now I can marry Candra and I'm sure that both of our people will benefit from this wedding, too. Thank you so much! You will get an invitation, promised! ...",
				"And please take this as a small sign of our gratitude.",
			}
		end
		return "Please, find Kusuma and get her out of the way. I'm sure she hides in a cave somewhere in the mountains."
	elseif l >= 4 then
		return "Thank you again, my friend!"
	elseif l < 1 or T.get(player, "Vrisaki") < 2 then
		return "Greetings, two-leg. My bride and I hope for the blessing of our families."
	end
	local gave = false
	if not hasBit(player, "NihakaOmens", 1) and player:removeItem(T.ITEM.vowFlower, 1) then
		T.setBit(player, "NihakaOmens", 1)
		gave = true
	end
	if not hasBit(player, "NihakaOmens", 2) and player:removeItem(T.ITEM.kitDamselfly, 1) then
		T.setBit(player, "NihakaOmens", 2)
		gave = true
	end
	local mine = T.get(player, "NihakaOmens") == 3
	local hers = T.get(player, "CandraOmens") == 3
	if mine and gave then
		if hers then
			T.set(player, "Lovers", 3)
			return {
				"The coral vow flower and a living damselfly! You found them. Thank you so much! But there is is one last thing. Candra and I, we wondered why all those problems with our omens showed up right now and at the same time. ...",
				"Someone actively tried to sabotage our marriage, there is no other explanation. But nobody knew about all of this save you, Candra and me, our shamans, our parents ... and a friend of Candra. Her name is Kusuma. ...",
				"Candra made some inquiries and found out that Kusuma isn't her friend and she's not even a naga. She's a disguised asura and betrayed my bride's confidence to gain information about our wedding plans. ...",
				"Please, find her and get her out of the way. I'm sure she hides in a cave somewhere in the mountains.",
			}
		end
		return "The coral vow flower and a living damselfly! You found them. Thank you so much! Please, find Candra's omens as well."
	elseif mine then
		return "You already brought my omens. Please, find Candra's omens as well."
	end
	return "Please, my friend, find a coral vow flower and catch a damselfly for me. I you bring them it will prove that the omens are in our favour."
end

function T.describeLovers(player)
	local l = T.get(player, "Lovers")
	if l >= 4 then
		return "You defeated Kusuma and convinced the parents of Candra and Nihaka. The wedding of the coast folk's princess and the mountain folk's prince can take place."
	elseif l == 3 then
		return "Kusuma, a disguised asura, tried to sabotage the wedding. She hides in a cave in the mountains. Defeat her and report to Candra or Nihaka."
	end
	local parts = { "Candra of Silvertides and Nihaka of Moonfall want to marry. Their shamans Tarisu and Vrisaki may help to convince their parents." }
	if T.get(player, "Tarisu") >= 2 then
		parts[#parts + 1] = string.format("Candra's omens: holy water from the pond on the cemetery island (%s) and a moonshine pearl (%s).", hasBit(player, "CandraOmens", 1) and "delivered" or "missing", hasBit(player, "CandraOmens", 2) and "delivered" or "missing")
	end
	if T.get(player, "Vrisaki") >= 2 then
		parts[#parts + 1] = string.format("Nihaka's omens: a coral vow flower (%s) and a living damselfly (%s).", hasBit(player, "NihakaOmens", 1) and "delivered" or "missing", hasBit(player, "NihakaOmens", 2) and "delivered" or "missing")
	end
	return table.concat(parts, " ")
end

function T.describeObservatory(player)
	local u = T.get(player, "Udu")
	if u >= 5 then
		return "You repaired the water wheel, found the lens and completed Udu's celestial chart. The observatory of Moonfall works again."
	elseif u == 4 then
		return string.format("Chart three constellations at night: the Turtle high in the Murmuring Wilderness (%s), the Southern Crab at the great statue of the Sparkling Lagoon (%s), the Smaller Rose on the Moonfall watchtower (%s).", hasBit(player, "Charts", 1) and "done" or "open", hasBit(player, "Charts", 2) and "done" or "open", hasBit(player, "Charts", 4) and "done" or "open")
	elseif u == 3 then
		return "A moa stole the lens of Udu's telescope. Search the moa nests."
	elseif u == 2 then
		return "You repaired the water wheel. Tell Udu."
	end
	return "Udu's observatory does not work. Something blocks the water-powered mechanisms in the cave beneath the rock spire."
end

-- Part 4: Mountainous Matters II (the stolen naga eggs) and the extras (TibiaWiki BR quest page and EN spoiler):
--   * Saraki (BR 33722,32764,4) "mission": the asuri stole eggs, talk to Kaumudi (BR 33704,32765,7) "mission", who sends
--     you to Vrisaki "naga eggs": she gives the icicle chisel. The parder fur (Parder loot), the canary feather (Candra's
--     birdcage 33727,32822,4, after Star-Crossed Lovers) and an ice flower (the chisel on an ice cube; pretty, beautiful
--     or marvelous, EN) go into the stony face next to her (33776,32733,2; BR messages). Vrisaki "naga eggs" again: the
--     vision. The gemmed lotus brooch on the clinker wall of the sunken temple (33627,32775,9; EN 131.91|128.8 is the
--     square in front of it), then the wall lets you in; the big stone (33627-33628,32769,9) hides the bag with naga
--     eggs. Kaumudi: the Naga Nest. Saraki: Timira's story; "mission" again once Timira is redeemed (EN).
--   * The naga boats (BR): after every mission, each boat takes you to the next landing clockwise.
--   * Timira gives each fighter a naga basin the first time (EN: a guaranteed drop on the first kill).
-- Ours: the in-between lines, the chisel's chances, the birdcage, wall, stone and boat messages, NPC looks.
T.ITEM.parderFur = 39418
T.ITEM.canaryFeather = 39571
T.ITEM.iceCube = 7441
T.ITEM.chisel = 39578
T.ITEM.marvelousFlowers = 39579
T.ITEM.beautifulFlowers = 39580
T.ITEM.prettyFlower = 39581
T.ITEM.punyFlower = 39582
T.ITEM.eggBag = 39577
T.ITEM.nagaNest = 39568
T.ITEM.nagaBasin = 39755
T.ITEM.stonyFace = 39549
T.ITEM.birdcage = 39572
T.ITEM.templeWall = 39574
T.ITEM.boat = 39756

T.STONY_FACE = Position(33776, 32733, 2)
T.BIRDCAGE = Position(33727, 32822, 4)
T.TEMPLE_WALL = Position(33627, 32775, 9)
T.TEMPLE_OUTSIDE = Position(33627, 32776, 9)
T.TEMPLE_INSIDE = Position(33627, 32774, 9)
T.EGG_STONES = { Position(33627, 32769, 9), Position(33628, 32769, 9) }
-- Boats (BR): the boat square and the pier it lands you on; each boat takes you to the next pier.
T.BOATS = {
	{ name = "Silvertides", boat = Position(33789, 32868, 7), pier = Position(33790, 32867, 7) },
	{ name = "Fading Isles", boat = Position(33633, 32770, 7), pier = Position(33634, 32770, 7) },
	{ name = "Naga Cemetery", boat = Position(33777, 32660, 7), pier = Position(33777, 32661, 7) },
	{ name = "Emerald Gardens", boat = Position(33903, 32759, 7), pier = Position(33904, 32760, 7) },
}
-- The chisel (ours: the wikis give no chances): puny, pretty, beautiful, marvelous.
T.CARVINGS = {
	{ chance = 25, id = 39582, text = "You are carving a tiny flower sculpture out of the ice. It looks a bit puny, though." },
	{ chance = 25, id = 39581, text = "You are carving a pretty flower sculpture out of the ice." },
	{ chance = 25, id = 39580, text = "You are carving a beautiful flower sculpture out of the ice." },
	{ chance = 25, id = 39579, text = "You are carving a marvelous flower sculpture out of the ice." },
}
-- Stony face offerings (BR messages).
T.OFFERINGS = {
	[39418] = { bit = 1, text = "You put the piece of parder fur into the stone face's mouth." },
	[39571] = { bit = 2, text = "You put the canary feather into the stone face's mouth and its eyes begin to glow." },
	[39581] = { bit = 4, text = "You put the ice flowers into the stone face's mouth." },
	[39580] = { bit = 4, text = "You put the ice flowers into the stone face's mouth." },
	[39579] = { bit = 4, text = "You put the ice flowers into the stone face's mouth." },
}

function T.complete(player)
	return T.stage(player) >= 6 and T.coastal(player) >= 6 and T.get(player, "Lovers") >= 4 and T.get(player, "Udu") >= 5 and T.get(player, "Eggs") >= 8
end

T.TALK.Saraki = function(player, msg, topic)
	if msg ~= "mission" then
		return nil
	end
	local e = T.get(player, "Eggs")
	if e == 0 then
		T.set(player, "Eggs", 1)
		return {
			"I wanted to ask you for help with Timira. But something terrible happened, that has a higher priority right now. The asuri stole some of our eggs! Please help us to find and save them. ...",
			"Talk to Kaumudi, the hatch-mother who was in charge of the eggs. I hope to the Moon Goddess that she knows more.",
		}
	elseif e < 6 then
		return "Please help Kaumudi to find our stolen eggs. She is in the mountains, north-west of Moonfall."
	elseif e == 6 then
		T.set(player, "Eggs", 7)
		return {
			"You saved our stolen eggs! Our precious babies! I have no adequate words to express how happy we are! But there is still this other problem I told you about, right? Timira. ...",
			"She is - or should I say was - a highly regarded philosopher and poet amongst the mountain folk and the coastal nagas alike. Yes, you heard me right. She is not a mountain naga and not a coast naga either. ...",
			"She chose to feel dedicated to both of our kind. A brave decision but somehow it worked. Over the years she became an esteemed counsellor to coast and mountain folk alike. ...",
			"Even raja Nilavarna and my humble self sought her advice which was always wise and long-sighted. She really helped to soothe the tensions between Moonfall and Silvertides. ...",
			"And I fear, this is the exact reason for the misfortune that has befallen her. She ... changed. She suddenly became irascible and aggressive, and even her looks changed. ...",
			"She developed more and more animalistic, even beastly aspects, quite like the nagas who defile the sunken temple these days. Therefore I'm sure that the asuri are behind it. ...",
			"There is no other explanation for Timira's sudden change. Please, could you look after her and perhaps help her? Save her, maybe? She secluded herself in a cave underneath the Emerald Gardens.",
		}
	elseif e == 7 then
		if T.get(player, "TimiraRedeemed") ~= 1 then
			return "Please look after Timira. She secluded herself in a cave underneath the Emerald Gardens. Raja Nilavarna knows more about her."
		end
		T.set(player, "Eggs", 8)
		return "You redeemed her! That's really good news for Moonfall and Silvertides alike. Now, Timira can once again further the relations of mountain folk and coast folk."
	end
	return "Moonfall will not forget what you did for us, two-leg. May Amati guide your ways."
end

T.TALK.Kaumudi = function(player, msg, topic)
	if msg ~= "mission" then
		return nil
	end
	local e = T.get(player, "Eggs")
	if e == 0 then
		return "I care for the eggs of Moonfall's nagas. It is a lot of work, two-leg."
	elseif e == 1 then
		T.set(player, "Eggs", 2)
		return {
			"The Moon Goddess be praised, the maharani sent help! Yes, it's true, some of our eggs were stolen. What kind of monster could do such a cruel thing? Well, I'm afraid, I know all too well: The asuri have them! ...",
			"I'm quite sure about this. But unfortunately I have no idea where the eggs could be right now. Perhaps, the mountain spirits might help. You should talk to our shaman Vrisaki.",
		}
	elseif e < 5 then
		return "Perhaps the mountain spirits might help. You should talk to our shaman Vrisaki."
	elseif e == 5 then
		if not player:removeItem(T.ITEM.eggBag, 1) then
			return "Did you find our eggs? Please, bring them back to me!"
		end
		T.set(player, "Eggs", 6)
		player:addItem(T.ITEM.nagaNest, 1)
		return {
			"You saved our precious babies! Thank you so much! I'm so happy I can't even ... But wait ... what's this? One of the nests began to hatch whilst in your care. Well, that will be ... interesting. ...",
			"You have to know, naga hatchlings get imprinted on the first person they see after hatching from their eggs. In this case ... you. I'm afraid they won't accept anyone else anymore. ...",
			"You are their hatch-mother now ... uhm, caretaker if you like. Please, take good care of our little ones, my friend.",
		}
	end
	return "Please, take good care of our little ones, my friend."
end

function T.vrisakiEggs(player)
	local e = T.get(player, "Eggs")
	if e < 2 then
		return "Naga eggs? Our hatch-mother Kaumudi cares for them. Talk to her or to the maharani if you want to know more."
	elseif e == 2 then
		T.set(player, "Eggs", 3)
		player:addItem(T.ITEM.chisel, 1)
		return {
			"The mountain spirits could know where the eggs are. But the asuri are powerful and even the spirits are cautious if it comes to those demons. We need something to strengthen the spirits so that they must not fear to spy on the asuri. ...",
			"Bring the fur of a parder as a sign of protection against the frostflower asuri's cold. Bring the glowing feather of a dawn canary as a sign of protection against the midnight asuri's darkness. ...",
			"And finally, you have to carve a flower sculpture out of an ice cube as a sign of resistance against the dawnfire asuri's flames. You can create such a delicate sculpture only with an icicle chisle, though. ...",
			"Here, take mine. With the spirits' help I can craft myself another one.",
		}
	elseif e == 3 then
		if not T.has(player, T.ITEM.chisel) then
			player:addItem(T.ITEM.chisel, 1)
			return "You lost the icicle chisel? Here, take another one. Give the fur, the feather and the ice flower to the stony face next to me."
		end
		return "Give the fur of a parder, the feather of a dawn canary and a flower carved out of an ice cube to the stony face next to me."
	end
	if e == 4 then
		T.set(player, "Eggs", 5)
	end
	return "The mountain spirits are powerful enough now. Wait ... let me focus ... Yes, they are sending me a vision. The stolen eggs are in a secret room deep down in the sunken temple of the Moon Goddess."
end

function T.describeEggs(player)
	local e = T.get(player, "Eggs")
	if e >= 8 then
		return "You saved the stolen naga eggs and Timira. Moonfall and Silvertides are grateful. The naga boats take you around Marapur."
	elseif e == 7 then
		return "Saraki asked you to look after Timira, who secluded herself in a cave underneath the Emerald Gardens. Once she is redeemed, tell Saraki."
	elseif e == 6 then
		return "You brought the eggs back to Kaumudi and became the caretaker of a naga nest. Report to Saraki."
	elseif e == 5 then
		return "The stolen eggs are in a secret room deep down in the sunken temple of the Moon Goddess. The gemmed lotus brooch may open it. Bring the eggs to Kaumudi."
	elseif e == 4 then
		return "The mountain spirits are strengthened. Talk to Vrisaki about the naga eggs."
	elseif e == 3 then
		return string.format("Strengthen the mountain spirits: put the fur of a parder (%s), a canary feather (%s) and an ice flower carved with the icicle chisel (%s) into the stony face next to Vrisaki.", hasBit(player, "EggOffers", 1) and "done" or "open", hasBit(player, "EggOffers", 2) and "done" or "open", hasBit(player, "EggOffers", 4) and "done" or "open")
	elseif e == 2 then
		return "Kaumudi has no idea where the eggs are. Ask the shaman Vrisaki about the naga eggs."
	end
	return "The asuri stole some of Moonfall's eggs. Talk to Kaumudi, the hatch-mother."
end

-- Saraki's other words (TibiaWiki BR transcript).
T.SARAKI_LORE = {
	{ "job", "I'm the mountain nagas' maharani. You would call it queen, I guess." },
	{ "name", "My name is Saraki." },
	{ "asuri", {
		"The asuri once lived in Marapur, but were expelled and banished from there. Since then they have been trying to return several times. Sometimes a few of them succeed, but they are usually quickly driven away by our warriors and shamans. ...",
		"At the moment they apparently try to wreak havoc from the shadows by influencing nagas with dark magic so that they become increasingly animalistic and attack their fellows.",
	} },
	{ "son", "His name is Nihaka. A good child, really, but he has some crazy ideas lately." },
	{ "crazy", {
		"He's in love. Of course he is, he's a young man and it is quite normal for him to look for a mate. But it's Candra, a young coastal woman, he lost his heart to. ...",
		"Don't get me wrong: I have nothing against this young woman and highly respect her father Nilavarna. But a mountain naga and a coastal naga - that's perhaps not the best idea. ...",
		"Besides, he even talked about marriage! That's really the crazy idea of a lovestruck child. You have to know, two-leg, that nagas don't form families in the same way that you usually do.",
	} },
	{ "coast", {
		"The coastal nagas live in Silvertides and on the surroundings isles. At the beginning of the period we call 'the Rising', they still made great efforts to push the water back and keep it away from the island. ...",
		"In the meantime, however, they have accepted that the water and the land coalesce more and more. They regard it as a part of their lives and even a part of themselves. ...",
		"Their connection to water and the sea is incomparably stronger than ours here in Moonfall. Their buildings are now either submerged completely or rise out of the water only partially. ...",
		"Nevertheless, these buildings are often still used, and the coastal nagas travel back and forth between them on small boats. There are also paths laid across the water, often made of large lily pads. ...",
		"They are floating on the waves easily and at the same time they are stable enough for a naga to glide over them as if on solid ground.",
	} },
	{ "families", {
		"Female nagas lay eggs, but they do not take care of them themselves. Instead, they give them to larger nests for breeding. There, brood helpers take care of the eggs and also of the small nagas when they hatch. ...",
		"Our hatchlings become independent quite quickly and reach the stage of a somewhat six-year-old human child after only one year. Then they are sent back to their parents, who take care of their education. ...",
		"Or to one of the parents in case they are no longer in a relationship. Which happens quite often, because we rarely form longer, monogamous relationships. Hence my displeasure about my son's thoughts about a marriage. ...",
		"The crazy idea of two adolescents - and with someone from the other culture at that. On the other hand ... Hm, such a union could indeed strengthen the cohesion of the nagas as a whole again. ...",
		"I guess, if our shaman Vrisaki would give her blessing I would consent to this marriage. Feel free to talk about it with my son, that will do no harm, I guess.",
	} },
	{ "silvertides", "Silvertides is the city of the coast folk. You can find it in the south of Marapur, on one of the larger islands." },
	{ "moonfall", "This is our city here in the Stardance Mountains. We built it thousands of years ago. It got its name after a story which is very well kown amongst the nagas." },
	{ "stardance", "A rather poetic name, yes. And with good reason. Of course, there is a story behind it." },
	{ "story", {
		"Since the beginning of our existence, we nagas have worshipped the moon goddess Amati. She always stood high in the sky, looking down on us benevolently and lighting up the nights. ...",
		"Although we love the warmth of the suns, it is the moon that moves the sea, creating the tides. That can charge solid water with energy. That strengthens our magical powers. We think of the moon as a queen and the stars as her many maids. ...",
		"But once, in her wanderings across the night sky, Amati took a misstep and fell. She plummeted down, right above Marapur and landed in the Stardance Mountains. Hurt and alone, she didn't know how to get back up into the sky. ...",
		"And the stars missed her bitterly. Moon and stars shed many tears and mourned many nights - dark nights, without Amati's light in the sky. But then the stars decided to do something they had never done before: ...",
		"They descended from the sky and surrounded the fallen moon. Here, in these mountains, they began a magical dance. And lo and behold, Amati was healed and, with the help of the stars, was able to rise into the sky again. ...",
		"This is why the mountains in the centre of Marapur are called the Stardance Mountains and our city Moonfall. For it was at this very spot that Amati had fallen.",
	} },
	{ "rising", {
		"That's what we call it, yes. The rising of the sea level and the flooding of Marapur began centuries ago. But it progresses very slowly, so we are not forced to flee. ...",
		"The coast folk down there in Silvertides have strongly integrated the Rising into their culture and way of life. The so-called coastal nagas adapt to living with the water and take advantage of its benefits instead of resisting it. ...",
		"We, the mountain nagas, live in the Stardance Mountains that have not yet been affected by the Rising. Because of this, there are some cultural differences, for example in terms of religious customs, diet and lifestyle.",
	} },
	{ "turtle", {
		"The two-headed turtle has its name for a rather obvious reason: it has two heads. But otherwise it is a common, albeit very large, reptile. It is aquatic and lives mainly in the large reefs around and beneath Marapur. ...",
		"Although it feeds mainly on plants and fish, it can become aggressive and dangerous if you intrude on its territory.",
	} },
	{ "moa", {
		"Moas are large birds with a striking, colourful plumage. Because of their strong legs, with which they can move quickly on land, you might think that moas are incapable of flight. ...",
		"In fact, however, they are good flyers and prefer to build their nests in the high mountainous areas of Marapur.",
	} },
	{ "parder", {
		"The parder is a wild cat living here in Marapur. Its fur is of a dark ochreous ground-color, obliterated by a dark-brown blotched pattern on legs and flanks. A dark stripe also runs from the head across the neck and back. ...",
		"Be careful, two-leg: Parders prey on humanoid bipeds.",
	} },
	{ "makara", "Makara are native to the waters of Marapur. They look like a cross between a hippopotamus and a seahorse, but are clearly comparable to the former in size. Many two-legs call it a quite unusual creature, as I heard." },
	{ "foam stalker", {
		"Foam stalkers are elemental water creatures. Here on Marapur they emerge from the spray of waterfalls cascading down from the mountains. ...",
		"Since they cannot survive on land for long, they quickly retreat below sea level after their emergence and thus populate the reef caves beneath and around Marapur.",
	} },
	{ "amra", "If you want to send a letter or parcel to someone, ask Amra at the post office here in Moonfall." },
	{ "asphota", "Asphota sells tools at the market of Silvertides." },
	{ "candra", "She is the daughter of Nilavarna, the coastal nagas' raja. A very pretty girl and also polite and well educated. So yes, I can understand my son's feelings. But she is a coastal naga, after all, so I really don't know ..." },
	{ "dhira", "I'm not quite sure, but I guess he is one of the coastal nagas' beaver keepers." },
	{ "giri", "If you want to sell some gems, Giri is the one you should ask. You can find him at the market here in Moonfall." },
	{ "haani", "She is a young two-leg from Issavi and is selling two-leg friendly furniture at the market here in Moonfall." },
	{ "isika", "Isika sells ammunition at the market of Silvertides." },
	{ "kaumudi", "Kaumudi is one of our hatch-mothers. That means she cares for the eggs of all of Moonfall's nagas. You have to know, two-leg, that nagas don't form families in the same way that you usually do." },
	{ "nihaka", "Yes, that's my son you are talking about. A good child, really, but he has some crazy ideas lately." },
	{ "nilavarna", "He is the raja of the coast folk. You would call him a king, I guess. A kind and patient man who takes his responsibilities very seriously. Despite our cultural differences I always appreciate his prudence." },
	{ "nipuna", "Nipuna is selling wands and runes at the market of Silvertides." },
	{ "sessek", "He is Sissek's brother and arrived together with him from Zao, a long time ago. He runs the tavern in the House of Rest and Wisdom here in Moonfall." },
	{ "sissek", "He is a two-leg but a different kind of biped than you are. Scaly all over, like our lower bodies. He came here from Zao a long time ago. Until then we didn't know what a bank was. But he established one here in Moonfall." },
	{ "sundara", "She is a gifted alchemist and is selling potions at the market here in Moonfall." },
	{ "tarisu", "He is the coast folk's shaman. He is a powerful wave shaper and one of the wisest tide sages, according to what I have heard." },
	{ "timira", "Timira is a very well known sage and philosopher amongst my people. But I'm afraid, I can't talk about her at the moment. It's a rather unfortunate story but one I can't discuss with everyone, I'm sorry." },
	{ "udu", "She is our astronomer and has a laboratory slightly away from the city. She has vast knowledge about the night sky and the star constellations." },
	{ "vrisaki", "She is our shaman. You can find her high up above Moonfall in the sanctum of the mountain spirits. Her wise advice is always guiding us safely through all imponderables." },
	{ "ziyad", "He has a magic carpet with which he can fly through the air. If you ask him, he might be able to fly you to other islands or continents." },
}

function T.sarakiLore(message)
	if MsgContains(message, "time") then
		return "It is exactly " .. getFormattedWorldTime() .. "."
	end
	for _, e in ipairs(T.SARAKI_LORE) do
		if MsgContains(message, e[1]) then
			return e[2]
		end
	end
	return nil
end
