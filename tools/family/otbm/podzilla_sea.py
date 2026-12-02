# Gaia Family server: the sea of The Rise of Podzilla's journey (2026-12-02), our own room (Rodrigo 2026-12-01: "our
# own sea room"). Our map has the expedition ship docked inside the plant (floor 6, 33849-33867,32007-32015) but not
# the open sea where Captain Seahorse meets it. Ours, on the empty ocean east of the plant (floor 7):
#   * the expedition ship at sea: a copy of the docked ship (its ladder and small boats left out), with a lever and
#     a helm on deck;
#   * the open sea west of it (walkable shallow water), eight water vortexes, and the plant's wall at the west end:
#     the westmost column of the sea is the plant's mouth.
# Positions must match FamilyPodzilla.SEA (data-otservbr-global/lib/others/family_podzilla.lua).
#
#   python3 -I tools/family/otbm/podzilla_sea.py
# writes data-otservbr-global/world/custom/family-podzilla-sea.otbm (+ side files).
import os, random, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import tiles

Z = 7
SEA_WALK = [4809, 4810, 4811, 4812, 4813, 4814]  # shallow water, walkable
SEA_DEEP = [4597, 4598, 4599, 4600]  # the ocean (not walkable)
PLANT_GROUND = 45470  # Podzilla's floor
PLANT_WALL = 45490  # Podzilla's wall
VORTEX = 7804  # water vortex
LEVER = 2772
HELM = 5425  # old steering wheel
SHIP_GROUNDS = (486, 16487)  # the deck's floor
AID = 48825  # immovable mission objects (the scripts act on their squares)

SEA = (33968, 32008, 34040, 32032)  # x0, y0, x1, y1
MOUTH_WALL = (33962, 33967)  # x range of the plant's wall west of the mouth
SHIP_DX, SHIP_DY = 167, -10  # the docked ship (33849..33867, 32007..32015, floor 6) moved here
LEVER_POS = (34023, 32000)  # docked 33856,32010
HELM_POS = (34019, 32001)  # docked 33852,32011
BOATS_BACK = [(34018, 32003), (34019, 32003)]  # docked 33851-33852,32013: its small boats, back to Edron (ours)
VORTEXES = [(34020, 32012), (34012, 32026), (34003, 32017), (33995, 32022), (33988, 32011), (33981, 32028), (33976, 32019), (34027, 32021)]

# The docked ship's squares on our map (copied from otservbr.otbm, floor 6): (x, y), item ids from the ground up.
SHIP = [
    ((33849, 32007), [16487]), ((33850, 32007), [35012]), ((33849, 32008), [16487]), ((33850, 32008), [4917, 4988]),
    ((33851, 32008), [4917]), ((33852, 32008), [4917, 4988]), ((33853, 32008), [4917]), ((33854, 32008), [4917]),
    ((33855, 32008), [4917]), ((33856, 32008), [4917, 4988]), ((33857, 32008), [4917]), ((33858, 32008), [4918]),
    ((33859, 32008), [5004]), ((33860, 32008), [5004]), ((33861, 32008), [4905, 2947]), ((33862, 32008), [5004]),
    ((33863, 32008), [5004]), ((33864, 32008), [5004]), ((33865, 32008), [4905]), ((33866, 32008), [4915]),
    ((33849, 32009), [486, 16636]), ((33850, 32009), [486, 35128]), ((33851, 32009), [486]), ((33852, 32009), [486, 35128, 35128]),
    ((33853, 32009), [486, 35128, 35128]), ((33854, 32009), [486]), ((33855, 32009), [486]), ((33856, 32009), [486]),
    ((33857, 32009), [486]), ((33858, 32009), [486, 5003]), ((33859, 32009), [486]), ((33860, 32009), [486, 35128, 35128]),
    ((33861, 32009), [486]), ((33862, 32009), [486]), ((33863, 32009), [486]), ((33864, 32009), [486]), ((33865, 32009), [486]),
    ((33866, 32009), [486, 4916]), ((33849, 32010), [486]), ((33850, 32010), [486]), ((33851, 32010), [486]),
    ((33852, 32010), [486]), ((33853, 32010), [486]), ((33854, 32010), [486]), ((33855, 32010), [486]), ((33856, 32010), [486]),
    ((33857, 32010), [486]), ((33858, 32010), [486, 4904]), ((33859, 32010), [486]), ((33860, 32010), [486]),
    ((33861, 32010), [486]), ((33862, 32010), [486]), ((33863, 32010), [486]), ((33864, 32010), [486]), ((33865, 32010), [486]),
    ((33866, 32010), [486, 5003]), ((33849, 32011), [486]), ((33850, 32011), [486]), ((33851, 32011), [486, 4940]),
    ((33852, 32011), [486]), ((33853, 32011), [486]), ((33854, 32011), [486]), ((33855, 32011), [486]), ((33856, 32011), [486, 4940]),
    ((33857, 32011), [486]), ((33858, 32011), [486]), ((33859, 32011), [486]), ((33860, 32011), [486]), ((33861, 32011), [486]),
    ((33862, 32011), [486]), ((33863, 32011), [486]), ((33864, 32011), [486]), ((33865, 32011), [486]), ((33866, 32011), [486, 4904]),
    ((33849, 32012), [486]), ((33850, 32012), [486]), ((33851, 32012), [486]), ((33852, 32012), [486]), ((33853, 32012), [486]),
    ((33854, 32012), [486]), ((33855, 32012), [486]), ((33856, 32012), [486]), ((33857, 32012), [486]), ((33858, 32012), [486]),
    ((33859, 32012), [486]), ((33860, 32012), [486]), ((33861, 32012), [486]), ((33862, 32012), [486]), ((33863, 32012), [486]),
    ((33864, 32012), [486, 35128]), ((33865, 32012), [486, 35128, 35128, 35128]), ((33866, 32012), [486, 4904]),
    ((33849, 32013), [486]), ((33850, 32013), [486, 1760]), ((33851, 32013), [486]), ((33852, 32013), [486]),
    ((33853, 32013), [486, 1764]), ((33854, 32013), [486, 35128]), ((33855, 32013), [486, 35128, 35128]), ((33856, 32013), [486]),
    ((33857, 32013), [486]), ((33858, 32013), [486, 5003]), ((33859, 32013), [486]), ((33860, 32013), [486, 35128, 35128]),
    ((33861, 32013), [486]), ((33862, 32013), [486]), ((33863, 32013), [486, 35128]), ((33864, 32013), [486, 35128]),
    ((33865, 32013), [486, 35128]), ((33866, 32013), [486, 5003]), ((33849, 32014), [486, 4931]), ((33850, 32014), [486, 4917, 4988]),
    ((33851, 32014), [486, 4917]), ((33852, 32014), [486, 4917, 4988]), ((33853, 32014), [486, 4917]), ((33854, 32014), [486, 4917, 4988]),
    ((33855, 32014), [486, 4917, 4982]), ((33856, 32014), [486, 4917, 4982]), ((33857, 32014), [486, 4917]),
    ((33858, 32014), [486, 4919]), ((33859, 32014), [5004]), ((33860, 32014), [5004]), ((33861, 32014), [4905]),
    ((33862, 32014), [5004]), ((33863, 32014), [5004]), ((33864, 32014), [5004]), ((33865, 32014), [4905]),
    ((33866, 32014), [4908]), ((33856, 32015), [4973]),
]


def build():
    rnd = random.Random(30)
    out = {}

    def put(x, y, ground, items=()):
        out[(x, y, Z)] = {'pos': (x, y, Z), 'ground': ground, 'items': list(items)}

    x0, y0, x1, y1 = SEA
    # ocean all around the sea and the ship
    sx = [x + SHIP_DX for (x, _), _ in SHIP]
    sy = [y + SHIP_DY for (_, y), _ in SHIP]
    for x in range(min(x0, min(sx)) - 3, max(x1, max(sx)) + 4):
        for y in range(min(y0, min(sy)) - 3, max(y1, max(sy)) + 4):
            put(x, y, rnd.choice(SEA_DEEP))
    for x in range(x0, x1 + 1):
        for y in range(y0, y1 + 1):
            put(x, y, rnd.choice(SEA_WALK))
    # the plant: its wall west of the mouth, and around the mouth
    for x in range(MOUTH_WALL[0], MOUTH_WALL[1] + 1):
        for y in range(y0 - 3, y1 + 4):
            put(x, y, PLANT_GROUND, [PLANT_WALL])
    for y in list(range(y0 - 3, y0)) + list(range(y1 + 1, y1 + 4)):
        for x in range(x0, x0 + 3):
            put(x, y, PLANT_GROUND, [PLANT_WALL])
    for (x, y) in VORTEXES:
        put(x, y, rnd.choice(SEA_WALK), [VORTEX])
    # the expedition ship
    for (x, y), ids in SHIP:
        tx, ty = x + SHIP_DX, y + SHIP_DY
        ground, items = (ids[0], ids[1:]) if ids and ids[0] in SHIP_GROUNDS else (rnd.choice(SEA_DEEP), ids)
        put(tx, ty, ground, items)
    for pos, iid in ((LEVER_POS, LEVER), (HELM_POS, HELM), (BOATS_BACK[0], 1761), (BOATS_BACK[1], 1763)):
        sq = out[(pos[0], pos[1], Z)]
        sq['items'].append((iid, AID))
    return list(out.values())


if __name__ == '__main__':
    root = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..'))
    out = os.path.join(root, 'data-otservbr-global', 'world', 'custom', 'family-podzilla-sea.otbm')
    squares = build()
    tiles.write(out, squares, 'Gaia Family: the sea of The Rise of Podzilla journey (ours)')
    print('wrote %s: %d squares' % (out, len(squares)))
