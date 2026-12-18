local _, TG = ...
if not TG then return end

TG.SPEC_DB = {
    [250] = { name = "Blood Death Knight", role = "TANK", hit = 7.5, exp = 15.0,
        pvePrio = "Stamina > Mastery > Parry > Dodge", pvpArena = "Strength > PvP Power > Mastery > Crit", pvpBg = "Stamina > Mastery > PvP Power > Dodge",
        pveGems = "Meta: Indomitable Primal (Legendary) | Red: Fine Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Puissant Wild Jade",
        pveEnch = "Rune of the Stoneskin Gargoyle / Rune of Swordshattering",
        pvpGems = "Meta: Austere Primal | Red: Fierce Vermilion Onyx (<7.5% Exp) / Inscribed Vermilion Onyx | Yellow: Resplendent Vermilion Onyx | Blue: Radiant Wild Jade",
        pvpEnch = "Rune of Swordshattering / Rune of the Fallen Crusader",
        food = "Chun Tian Spring Rolls (+450 Stamina)", flask = "Flask of the Earth (+1500 Stamina)", altBuild = "Avoidance / Riposte Build: Parry = Dodge > Mastery | Gems: Keen/Crafty Vermilion Onyx | Ench: Rune of Swordshattering" },
    [251] = { name = "Frost Death Knight", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Strength > Mastery > Haste > Crit", pvpArena = "Strength > PvP Power > Mastery > Haste", pvpBg = "Strength > PvP Power > Mastery > Crit",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Fierce Vermilion Onyx (<7.5% Exp) / Inscribed Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Piercing Wild Jade (>=15% Hit)",
        pveEnch = "Rune of the Fallen Crusader (2H) / Razorice + Fallen Crusader (DW)",
        pvpGems = "Meta: Tyrannical Primal | Red: Sovereign Imperial Amethyst | Yellow: Resplendent Vermilion Onyx | Blue: Stormy River's Heart",
        pvpEnch = "Rune of Razorice + Rune of the Fallen Crusader",
        food = "Black Pepper Ribs and Shrimp (+300 Strength)", flask = "Flask of Winter's Bite (+1000 Strength)", altBuild = "2H Obliterate Build: Haste > Crit > Mastery | Gems: Fierce Vermilion Onyx & Quick Sun's Radiance | Ench: Fallen Crusader" },
    [252] = { name = "Unholy Death Knight", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Strength > Crit > Mastery > Haste", pvpArena = "Strength > PvP Power > Mastery > Crit", pvpBg = "Strength > PvP Power > Mastery > Haste",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Fierce Vermilion Onyx (<7.5% Exp) / Inscribed Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Etched Imperial Amethyst",
        pveEnch = "Rune of the Fallen Crusader",
        pvpGems = "Meta: Tyrannical Primal | Red: Sovereign Imperial Amethyst | Yellow: Resplendent Vermilion Onyx | Blue: Stormy River's Heart",
        pvpEnch = "Rune of the Fallen Crusader",
        food = "Black Pepper Ribs and Shrimp (+300 Strength)", flask = "Flask of Winter's Bite (+1000 Strength)", altBuild = "Festerblight / High Mastery: Strength > Mastery > Crit > Haste (BiS SoO Trinkets)" },
    [102] = { name = "Balance Druid", role = "CASTER", hit = 15.0, bps = { 3706, 5273, 10289  },
        pvePrio = "Intellect > Haste (Breakpoint) > Crit > Mastery", pvpArena = "Intellect > PvP Power > Crit > Haste", pvpBg = "Intellect > PvP Power > Haste > Crit",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Potent Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Misty Wild Jade (>=15% Hit)",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Radiant Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "10289 Haste Cap Build: Intellect > Haste (10289) > Crit > Mastery (BiS Heroic Gear)" },
    [103] = { name = "Feral Druid", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Mastery > Crit > Haste", pvpArena = "Agility > PvP Power > Mastery > Crit", pvpBg = "Agility > PvP Power > Mastery > Crit",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Expert/Deadly Vermilion Onyx (<7.5% Exp) / Delicate Primordial Ruby | Yellow: Adept Vermilion Onyx | Blue: Glinting Imperial Amethyst",
        pveEnch = "Dancing Steel (Weapon) + Greater Agility (Boots)",
        pvpGems = "Meta: Tyrannical Primal | Red: Assassin's Imperial Amethyst | Yellow: Lucent Vermilion Onyx | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel (Weapon) + Blurred Speed (Boots)",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "Rune of Re-Origination (RoRo): Keep Crit, Haste & Mastery balanced for RoRo proc" },
    [104] = { name = "Guardian Druid", role = "TANK", hit = 7.5, exp = 15.0,
        pvePrio = "Agility > Crit > Haste > Mastery", pvpArena = "Agility > PvP Power > Crit > Mastery", pvpBg = "Stamina > Agility > Mastery > Dodge",
        pveGems = "Meta: Indomitable Primal (Legendary) | Red: Crafty Vermilion Onyx (<15% Exp) / Deadly Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Piercing Wild Jade (>=15% Hit)",
        pveEnch = "Dancing Steel (Weapon) / Windsong (>79% Crit)",
        pvpGems = "Meta: Austere Primal | Red: Shifting Imperial Amethyst | Yellow: Jagged Wild Jade | Blue: Solid River's Heart",
        pvpEnch = "Dancing Steel / River's Song (Weapon)",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "Heroic Mastery Build: Mastery > Crit > Haste | Gems: Fractured Sun's Radiance (Mastery) & Puissant Wild Jade" },
    [105] = { name = "Restoration Druid", role = "HEALER", bps = { 3043, 6652, 13163  },
        pvePrio = "Intellect > Spirit > Haste (Breakpoint) > Mastery", pvpArena = "Intellect > Spirit > Haste > Mastery", pvpBg = "Intellect > Spirit > Haste > Mastery",
        pveGems = "Meta: Revitalizing Primal (Legendary) | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Sparkling River's Heart",
        pveEnch = "Jade Spirit (Weapon) + Major Spirit (Chest)",
        pvpGems = "Meta: Revitalizing Primal | Red: Purified Imperial Amethyst (Spirit) / Reckless Vermilion Onyx (Spirit) / Reckless Vermilion Onyx | Yellow: Energized Wild Jade | Blue: Sparkling River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Spirit (Chest)",
        food = "Mogu Fish Stew (+300 Int) / Steamed Crab Surprise (+300 Spirit)", flask = "Flask of the Warm Sun / Falling Leaves", altBuild = "13163 Haste Breakpoint: Intellect > Haste (13163) > Mastery > Spirit (BiS 25-man)" },
    [253] = { name = "Beast Mastery Hunter", role = "RANGED", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Crit > Haste > Mastery", pvpArena = "Agility > PvP Power > Crit > Mastery", pvpBg = "Agility > PvP Power > Crit > Mastery",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Crafty/Deft Vermilion Onyx (<7.5% Exp) / Deadly Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Glinting Imperial Amethyst",
        pveEnch = "Lord Blastington's Scope of Doom + Glorious Stats",
        pvpGems = "Meta: Tyrannical Primal | Red: Assassin's Imperial Amethyst | Yellow: Deadly Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Lord Blastington's Scope of Doom",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "High Mastery Cleave: Agility > Crit > Mastery > Haste (AoE / Beast Cleave fights)" },
    [254] = { name = "Marksmanship Hunter", role = "RANGED", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Crit > Haste > Mastery", pvpArena = "Agility > PvP Power > Crit > Haste", pvpBg = "Agility > PvP Power > Crit > Haste",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Crafty/Deft Vermilion Onyx (<7.5% Exp) / Deadly Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Glinting Imperial Amethyst",
        pveEnch = "Lord Blastington's Scope of Doom + Glorious Stats",
        pvpGems = "Meta: Tyrannical Primal | Red: Assassin's Imperial Amethyst | Yellow: Deadly Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Lord Blastington's Scope of Doom",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "High Haste Build: Agility > Crit > Haste > Mastery (Faster Aimed Shot casts)" },
    [255] = { name = "Survival Hunter", role = "RANGED", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Crit > Haste > Mastery", pvpArena = "Agility > PvP Power > Crit > Mastery", pvpBg = "Agility > PvP Power > Crit > Mastery",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Crafty/Deft Vermilion Onyx (<7.5% Exp) / Deadly Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Glinting Imperial Amethyst",
        pveEnch = "Lord Blastington's Scope of Doom + Glorious Stats",
        pvpGems = "Meta: Tyrannical Primal | Red: Assassin's Imperial Amethyst | Yellow: Deadly Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Lord Blastington's Scope of Doom",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "Mastery / AoE Build: Agility > Crit > Mastery > Haste (Serpent Spread / Multi-target)" },
    [62]  = { name = "Arcane Mage", role = "CASTER", hit = 15.0, bps = { 9762 },
        pvePrio = "Intellect > Mastery > Haste > Crit", pvpArena = "Intellect > PvP Power > Mastery > Haste", pvpBg = "Intellect > PvP Power > Mastery > Haste",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Veiled Imperial Amethyst (<15% Hit) / Zen Wild Jade (>=15% Hit)",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Zen Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "High Haste (9762+ BP): Intellect > Haste > Mastery > Crit (Faster Arcane Blast)" },
    [63]  = { name = "Fire Mage", role = "CASTER", hit = 15.0, bps = { 3056, 8096, 13163 },
        pvePrio = "Intellect > Crit > Haste (Breakpoint) > Mastery", pvpArena = "Intellect > Crit > PvP Power > Mastery", pvpBg = "Intellect > Crit > PvP Power > Haste",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Potent Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Piercing Wild Jade (>=15% Hit)",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Potent Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Radiant Wild Jade",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "13163 Haste Breakpoint: Intellect > Crit > Haste (13163) > Mastery (BiS Heroic)" },
    [64]  = { name = "Frost Mage", role = "CASTER", hit = 15.0, bps = { 12490, 14242 },
        pvePrio = "Intellect > Haste > Mastery > Crit (24% Shatter Cap)", pvpArena = "Intellect > PvP Power > Haste > Crit", pvpBg = "Intellect > PvP Power > Haste > Mastery",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Reckless Vermilion Onyx | Yellow: Quick Sun's Radiance | Blue: Lightning Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Energized Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "Mastery / Ice Lance Build: Intellect > Mastery > Haste > Crit (AoE / Cleave)" },
    [268] = { name = "Brewmaster Monk", role = "TANK", hit = 7.5, exp = 15.0,
        pvePrio = "Agility > Crit > Haste (4k-8k) > Mastery", pvpArena = "Agility > PvP Power > Crit > Haste", pvpBg = "Stamina > Agility > Mastery > Crit",
        pveGems = "Meta: Indomitable Primal (Legendary) | Red: Crafty/Deft Vermilion Onyx (<7.5% Exp) / Deadly Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Glinting Imperial Amethyst",
        pveEnch = "Dancing Steel (Weapon) + Blurred Speed (Boots)",
        pvpGems = "Meta: Austere Primal | Red: Shifting Imperial Amethyst | Yellow: Jagged Wild Jade | Blue: Solid River's Heart",
        pvpEnch = "Dancing Steel (Weapon)",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "Heroic Mastery Build: Mastery > Crit > Haste | Gems: Adept Vermilion Onyx & Fractured Sun's Radiance" },
    [269] = { name = "Windwalker Monk", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Haste > Crit > Mastery", pvpArena = "Agility > PvP Power > Crit > Mastery", pvpBg = "Agility > PvP Power > Crit > Haste",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Crafty/Deft Vermilion Onyx (<7.5% Exp) / Deadly Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Glinting Imperial Amethyst",
        pveEnch = "Dancing Steel (Main Hand + Off Hand)",
        pvpGems = "Meta: Tyrannical Primal | Red: Assassin's Imperial Amethyst | Yellow: Deadly Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel (Main Hand + Off Hand)",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "Rune of Re-Origination (RoRo): Stack Mastery slightly above Crit & Haste for RoRo" },
    [270] = { name = "Mistweaver Monk", role = "HEALER", bps = { 3145, 6141, 9158  },
        pvePrio = "Intellect > Spirit > Crit > Haste (Breakpoint)", pvpArena = "Intellect > Spirit > Crit > Haste", pvpBg = "Intellect > Spirit > Crit > Haste",
        pveGems = "Meta: Revitalizing Primal (Legendary) | Red: Potent Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Misty Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Revitalizing Primal | Red: Potent Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Radiant Wild Jade",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Int) / Steamed Crab Surprise (+300 Spirit)", flask = "Flask of the Warm Sun / Falling Leaves", altBuild = "9158 Haste Breakpoint: Intellect > Haste (9158) > Crit > Spirit (BiS Throughput)" },
    [65]  = { name = "Holy Paladin", role = "HEALER", bps = { 3506, 7170 },
        pvePrio = "Intellect > Spirit > Mastery > Haste (Breakpoint)", pvpArena = "Intellect > Spirit > Mastery > Crit", pvpBg = "Intellect > Spirit > Mastery > Haste",
        pveGems = "Meta: Revitalizing Primal (Legendary) | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Zen Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Greater Intellect (Shield)",
        pvpGems = "Meta: Revitalizing Primal | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Zen Wild Jade",
        pvpEnch = "Jade Spirit (Weapon) + Greater Intellect (Shield)",
        food = "Mogu Fish Stew (+300 Int) / Steamed Crab Surprise (+300 Spirit)", flask = "Flask of the Warm Sun / Falling Leaves", altBuild = "Eternal Flame Mastery: Intellect > Mastery > Haste (7170) > Spirit (25-man Raid)" },
    [66]  = { name = "Protection Paladin", role = "TANK", hit = 7.5, exp = 15.0, bps = { 21250 },
        pvePrio = "Haste (50%) > Mastery > Parry", pvpArena = "Strength > PvP Power > Haste > Mastery", pvpBg = "Stamina > Mastery > Haste > PvP Power",
        pveGems = "Meta: Indomitable Primal (Legendary) | Red: Wicked Vermilion Onyx (<15% Exp) / Energized Wild Jade / Artful Vermilion Onyx (<15% Exp) / Energized Wild Jade / Artful Vermilion Onyx | Yellow: Quick Sun's Radiance | Blue: Lightning Wild Jade",
        pveEnch = "Dancing Steel / Windsong (Weapon) + Greater Parry (Shield)",
        pvpGems = "Meta: Austere Primal | Red: Sovereign Imperial Amethyst | Yellow: Nimble Wild Jade | Blue: Solid River's Heart",
        pvpEnch = "Dancing Steel / Windsong (Weapon)",
        food = "Black Pepper Ribs (+300 Str) / Spring Rolls (+450 Sta)", flask = "Flask of Winter's Bite / Earth", altBuild = "Control / Mastery Build: Stamina > Mastery > Haste > Parry (Heavy Tank Damage)" },
    [70]  = { name = "Retribution Paladin", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Strength > Haste > Mastery > Crit", pvpArena = "Strength > PvP Power > Mastery > Crit", pvpBg = "Strength > PvP Power > Mastery > Crit",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Fierce Vermilion Onyx (<7.5% Exp) / Inscribed Vermilion Onyx | Yellow: Quick Sun's Radiance | Blue: Lightning Wild Jade",
        pveEnch = "Dancing Steel (Weapon) + Greater Haste (Gloves)",
        pvpGems = "Meta: Tyrannical Primal | Red: Sovereign Imperial Amethyst | Yellow: Resplendent Vermilion Onyx | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel (Weapon) + Super Strength (Gloves)",
        food = "Black Pepper Ribs and Shrimp (+300 Strength)", flask = "Flask of Winter's Bite (+1000 Strength)", altBuild = "Sanctified Wrath / Mastery: Strength > Haste (40%+) > Mastery > Crit (4T16 Bonus)" },
    [256] = { name = "Discipline Priest", role = "HEALER", bps = { },
        pvePrio = "Intellect > Spirit > Crit > Mastery", pvpArena = "Intellect > Spirit > Crit > Mastery", pvpBg = "Intellect > Spirit > Mastery > Crit",
        pveGems = "Meta: Revitalizing Primal (Legendary) | Red: Potent Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Misty Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Revitalizing Primal | Red: Potent Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Radiant Wild Jade",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Int) / Steamed Crab Surprise (+300 Spirit)", flask = "Flask of the Warm Sun / Falling Leaves", altBuild = "Shield / Mastery Build: Intellect > Mastery > Crit > Spirit (Spirit Shell Heavy)" },
    [257] = { name = "Holy Priest", role = "HEALER", bps = { 4721, 13163  },
        pvePrio = "Intellect > Spirit > Mastery > Haste (Breakpoint)", pvpArena = "Intellect > Spirit > Mastery > Haste", pvpBg = "Intellect > Spirit > Mastery > Haste",
        pveGems = "Meta: Revitalizing Primal (Legendary) | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Zen Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Revitalizing Primal | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Zen Wild Jade",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Int) / Steamed Crab Surprise (+300 Spirit)", flask = "Flask of the Warm Sun / Falling Leaves", altBuild = "13163 Haste Breakpoint: Intellect > Haste (13163) > Mastery > Spirit (Renew Spec)" },
    [258] = { name = "Shadow Priest", role = "CASTER", hit = 15.0, bps = { 8085, 10124, 14873  },
        pvePrio = "Intellect > Haste (Breakpoint) > Crit > Mastery", pvpArena = "Intellect > PvP Power > Haste > Mastery", pvpBg = "Intellect > PvP Power > Haste > Mastery",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Reckless Vermilion Onyx | Yellow: Quick Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Misty Wild Jade (>=15% Hit)",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Energized Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "14873 Haste Breakpoint: Intellect > Haste (14873) > Crit > Mastery (BiS Heroic)" },
    [259] = { name = "Assassination Rogue", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Mastery > Haste > Crit", pvpArena = "Agility > PvP Power > Mastery > Crit", pvpBg = "Agility > PvP Power > Mastery > Crit",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Adept Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Sensei's Wild Jade (>=15% Hit)",
        pveEnch = "Dancing Steel (Main Hand + Off Hand)",
        pvpGems = "Meta: Tyrannical Primal | Red: Assassin's Imperial Amethyst | Yellow: Lucent Vermilion Onyx | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel (Main Hand + Off Hand)",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "High Haste Build: Agility > Mastery > Haste > Crit (Faster Energy Regeneration)" },
    [260] = { name = "Combat Rogue", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Haste > Mastery > Crit", pvpArena = "Agility > PvP Power > Haste > Mastery", pvpBg = "Agility > PvP Power > Haste > Mastery",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Deft Vermilion Onyx / Crafty Vermilion Onyx (<7.5% Exp) / Crafty Vermilion Onyx (<7.5% Exp) | Yellow: Quick Sun's Radiance | Blue: Lightning Wild Jade",
        pveEnch = "Dancing Steel (Main Hand + Off Hand)",
        pvpGems = "Meta: Tyrannical Primal | Red: Assassin's Imperial Amethyst | Yellow: Tenuous Vermilion Onyx | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel (Main Hand + Off Hand)",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "Mastery / Cleave Build: Agility > Haste > Mastery > Crit (Blade Flurry Fights)" },
    [261] = { name = "Subtlety Rogue", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Haste > Crit > Mastery", pvpArena = "Agility > PvP Power > Mastery > Crit", pvpBg = "Agility > PvP Power > Mastery > Crit",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Deft Vermilion Onyx / Crafty Vermilion Onyx (<7.5% Exp) / Crafty Vermilion Onyx (<7.5% Exp) | Yellow: Quick Sun's Radiance | Blue: Lightning Wild Jade",
        pveEnch = "Dancing Steel (Main Hand + Off Hand)",
        pvpGems = "Meta: Tyrannical Primal | Red: Assassin's Imperial Amethyst | Yellow: Lucent Vermilion Onyx | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel (Main Hand + Off Hand)",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "Mastery / Finisher Build: Agility > Mastery > Haste > Crit (Eviscerate Heavy)" },
    [262] = { name = "Elemental Shaman", role = "CASTER", hit = 15.0, bps = { 8882, 13163  },
        pvePrio = "Intellect > Mastery > Haste > Crit", pvpArena = "Intellect > PvP Power > Mastery > Haste", pvpBg = "Intellect > PvP Power > Mastery > Haste",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Zen Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Greater Intellect (Shield)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Zen Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Greater Intellect (Shield)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "Haste / Echo Build: Intellect > Mastery > Haste (13163) > Crit (Single-Target)" },
    [263] = { name = "Enhancement Shaman", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Mastery > Haste > Crit", pvpArena = "Agility > PvP Power > Mastery > Crit", pvpBg = "Agility > PvP Power > Mastery > Haste",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Adept Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Sensei's Wild Jade (>=15% Hit)",
        pveEnch = "Dancing Steel (Main Hand + Off Hand)",
        pvpGems = "Meta: Tyrannical Primal | Red: Assassin's Imperial Amethyst | Yellow: Lucent Vermilion Onyx | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel (Main Hand + Off Hand)",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "Haste / Primal Elementalist: Agility > Mastery > Haste > Crit (BiS SoO Gear)" },
    [264] = { name = "Restoration Shaman", role = "HEALER", bps = { 3764, 7613, 8882  },
        pvePrio = "Intellect > Spirit > Crit > Haste (Breakpoint)", pvpArena = "Intellect > Spirit > Mastery > Haste", pvpBg = "Intellect > Spirit > Mastery > Haste",
        pveGems = "Meta: Revitalizing Primal (Legendary) | Red: Potent Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Misty Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Greater Intellect (Shield)",
        pvpGems = "Meta: Revitalizing Primal | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Zen Wild Jade",
        pvpEnch = "Jade Spirit (Weapon) + Greater Intellect (Shield)",
        food = "Mogu Fish Stew (+300 Int) / Steamed Crab Surprise (+300 Spirit)", flask = "Flask of the Warm Sun / Falling Leaves", altBuild = "8882 Haste Breakpoint: Intellect > Spirit > Haste (8882) > Crit > Mastery" },
    [265] = { name = "Affliction Warlock", role = "CASTER", hit = 15.0, bps = { 9778, 13737  },
        pvePrio = "Intellect > Mastery > Haste (Breakpoint) > Crit", pvpArena = "Intellect > PvP Power > Mastery > Haste", pvpBg = "Intellect > PvP Power > Mastery > Haste",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Sensei's Wild Jade (>=15% Hit)",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Zen Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "13737 Haste Breakpoint: Intellect > Haste (13737) > Mastery > Crit (BiS Heroic)" },
    [266] = { name = "Demonology Warlock", role = "CASTER", hit = 15.0, bps = { 8064, 14873  },
        pvePrio = "Intellect > Haste (Breakpoint) > Mastery > Crit", pvpArena = "Intellect > PvP Power > Mastery > Haste", pvpBg = "Intellect > PvP Power > Mastery > Haste",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Sensei's Wild Jade (>=15% Hit)",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Zen Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "Mastery / Metamorphosis: Intellect > Mastery > Haste (8064) > Crit (AoE / Burst)" },
    [267] = { name = "Destruction Warlock", role = "CASTER", hit = 15.0, bps = { },
        pvePrio = "Intellect > Mastery > Crit > Haste", pvpArena = "Intellect > PvP Power > Mastery > Crit", pvpBg = "Intellect > PvP Power > Mastery > Crit",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Sensei's Wild Jade (>=15% Hit)",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Zen Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "Crit / Ember Generation: Intellect > Crit > Mastery > Haste (Single-Target Chaos Bolt)" },
    [71]  = { name = "Arms Warrior", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Strength > Crit > Mastery > Haste", pvpArena = "Strength > PvP Power > Crit > Mastery", pvpBg = "Strength > PvP Power > Crit > Mastery",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Fierce Vermilion Onyx (<7.5% Exp) / Inscribed Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Piercing Wild Jade (>=15% Hit)",
        pveEnch = "Dancing Steel (Weapon) + Super Strength (Gloves)",
        pvpGems = "Meta: Tyrannical Primal | Red: Sovereign Imperial Amethyst | Yellow: Deadly Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel / Living Steel Weapon Chain",
        food = "Black Pepper Ribs and Shrimp (+300 Strength)", flask = "Flask of Winter's Bite (+1000 Strength)", altBuild = "Mastery / Sweeping Strikes: Strength > Crit > Mastery > Haste (Multi-Target Cleave)" },
    [72]  = { name = "Fury Warrior", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Strength > Crit > Mastery > Haste", pvpArena = "Strength > PvP Power > Crit > Mastery", pvpBg = "Strength > PvP Power > Crit > Mastery",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Fierce Vermilion Onyx (<7.5% Exp) / Inscribed Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Piercing Wild Jade (>=15% Hit)",
        pveEnch = "Dancing Steel (Main Hand + Off Hand)",
        pvpGems = "Meta: Tyrannical Primal | Red: Sovereign Imperial Amethyst | Yellow: Deadly Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel (Main Hand + Off Hand)",
        food = "Black Pepper Ribs and Shrimp (+300 Strength)", flask = "Flask of Winter's Bite (+1000 Strength)", altBuild = "Mastery / Colossus Smash: Strength > Crit > Mastery > Haste (BiS Heroic Burst)" },
    [73]  = { name = "Protection Warrior", role = "TANK", hit = 7.5, exp = 15.0,
        pvePrio = "Stamina > Mastery > Parry > Dodge", pvpArena = "Strength > PvP Power > Crit > Mastery", pvpBg = "Stamina > Mastery > Dodge > PvP Power",
        pveGems = "Meta: Indomitable Primal (Legendary) | Red: Fine Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Puissant Wild Jade",
        pveEnch = "Dancing Steel / River's Song (Weapon) + Greater Parry (Shield)",
        pvpGems = "Meta: Austere Primal | Red: Sovereign Imperial Amethyst | Yellow: Jagged Wild Jade | Blue: Solid River's Heart",
        pvpEnch = "Dancing Steel / River's Song (Weapon)",
        food = "Chun Tian Spring Rolls (+450 Stamina)", flask = "Flask of the Earth (+1500 Stamina)", altBuild = "Avoidance / Riposte Build: Parry = Dodge > Mastery | Gems: Keen/Crafty Vermilion Onyx & Fine Vermilion Onyx" },
}
function TG:ParsePct(val)
    return tonumber(string.match(tostring(val or "0"), "([%d%.]+)")) or 0
end

function TG:GetAccurateHasteRating(d, s)
    local unit = (d and d.unit) or "player"
    if UnitExists(unit) and UnitIsUnit(unit, "player") then return GetCombatRating(20) or 0 end
    if s and s.rawHaste and tonumber(s.rawHaste) and tonumber(s.rawHaste) > 0 then return tonumber(s.rawHaste) end
    local hPct = TG:ParsePct(s and s.haste)
    local hasBuff = false
    if UnitExists(unit) then
        for i = 1, 40 do
            local bName, _, _, _, _, _, _, _, _, _, sId = UnitBuff(unit, i)
            if not bName then break end
            if sId == 24907 or sId == 49868 or sId == 15473 or sId == 51470 then hasBuff = true break end
        end
    end
    local _, rCheck = UnitRace(unit)
    local div = (hasBuff and 1.05 or 1.0) * (rCheck == "Goblin" and 1.01 or 1.0)
    if div > 1.0 then hPct = (((1 + hPct / 100) / div) - 1) * 100 end
    return math.max(0, math.floor(hPct * 425))
end

function TG:FormatCapDiff(cur, req, ratingMult)
    ratingMult = ratingMult or 340
    local diff = cur - req
    if math.abs(diff) <= 0.01 then
        return string.format("|cff00ff000.00%% Cap (%d)|r", math.floor(cur * ratingMult + 0.5))
    elseif diff > 0.01 then
        return string.format("|cffffaa00+%.2f%% |cffd080ffOver|r|cffffaa00 (-%d)|r", diff, math.floor(diff * ratingMult))
    else
        return string.format("|cffff4444-%.2f%% |cffff9999Miss|r|cffff4444 (+%d)|r", math.abs(diff), math.ceil(math.abs(diff) * ratingMult))
    end
end

local INVTYPE_TO_SLOT = {
    INVTYPE_HEAD = {1}, INVTYPE_NECK = {2}, INVTYPE_SHOULDER = {3}, INVTYPE_CLOAK = {15},
    INVTYPE_CHEST = {5}, INVTYPE_ROBE = {5}, INVTYPE_WRIST = {9}, INVTYPE_HAND = {10},
    INVTYPE_WAIST = {6}, INVTYPE_LEGS = {7}, INVTYPE_FEET = {8},
    INVTYPE_FINGER = {11, 12}, INVTYPE_TRINKET = {13, 14},
    INVTYPE_WEAPON = {16, 17}, INVTYPE_2HWEAPON = {16}, INVTYPE_WEAPONMAINHAND = {16},
    INVTYPE_WEAPONOFFHAND = {17}, INVTYPE_HOLDABLE = {17}, INVTYPE_SHIELD = {17},
    INVTYPE_RANGED = {16}, INVTYPE_RANGEDRIGHT = {16},
}

local function HookSmartItemCompare(tooltip)
    if not tooltip or tooltip.__tgSmartCompare then return end
    tooltip.__tgSmartCompare = true
    tooltip:HookScript("OnTooltipSetItem", function(self)
        if TwinGearDB and TwinGearDB.showTip == false then return end
        local _, link = self:GetItem()
        if not link or not IsEquippableItem(link) then return end
        local _, _, _, baseLvl, _, _, _, _, loc = GetItemInfo(link)
        local slots = INVTYPE_TO_SLOT[loc]
        if not slots then return end

        local newIlvl = baseLvl or 0
        local tName = self:GetName()
        for i = 2, self:NumLines() do
            local txt = (_G[tName .. "TextLeft" .. i] and _G[tName .. "TextLeft" .. i]:GetText() or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
            local m = string.match(txt, "Item Level (%d+)")
            if m then newIlvl = tonumber(m); break end
        end

        local eqLink, eqIlvl = nil, 9999
        for _, sId in ipairs(slots) do
            local curL = GetInventoryItemLink("player", sId)
            if curL == link then return end
            if curL then
                local _, _, _, cLvl = GetItemInfo(curL)
                local cData = TG.Cache and TG.Cache[GetUnitName("player", true)]
                if cData and cData.items then
                    for _, it in ipairs(cData.items) do
                        if it.link == curL and it.ilvl and it.ilvl > 0 then cLvl = it.ilvl; break end
                    end
                end
                if (cLvl or 0) < eqIlvl then eqIlvl = cLvl or 0; eqLink = curL end
            else
                eqIlvl = 0; eqLink = nil
            end
        end

        local newStats = GetItemStats(link) or {}
        local oldStats = eqLink and (GetItemStats(eqLink) or {}) or {}
        local dHit = (newStats["ITEM_MOD_HIT_RATING_SHORT"] or 0) - (oldStats["ITEM_MOD_HIT_RATING_SHORT"] or 0)
        local dExp = (newStats["ITEM_MOD_EXPERTISE_RATING_SHORT"] or 0) - (oldStats["ITEM_MOD_EXPERTISE_RATING_SHORT"] or 0)
        local dSpi = (newStats["ITEM_MOD_SPIRIT_RATING_SHORT"] or 0) - (oldStats["ITEM_MOD_SPIRIT_RATING_SHORT"] or 0)

        local specIdx = GetSpecialization() or 0
        local sid = specIdx > 0 and (GetSpecializationInfo(specIdx) or 0) or 0
        local info = TG.SPEC_DB[sid]
        local _, race = UnitRace("player")
        if sid == 102 or sid == 258 or sid == 262 then dHit = dHit + dSpi end

        local diffIlvl = newIlvl - eqIlvl
        local ilvlTxt = diffIlvl > 0 and ("|cff00ff00+" .. diffIlvl .. " iLvl|r") or (diffIlvl < 0 and ("|cffff4444" .. diffIlvl .. " iLvl|r") or "|cffaaaaaa= iLvl|r")

        local warnParts = {}
        if info and info.hit and dHit < 0 then
            local reqHit = (race == "Draenei") and (info.hit - 1.0) or info.hit
            local curHit = (info.role == "CASTER") and (GetCombatRatingBonus(8) or 0) or (GetCombatRatingBonus(6) or 0)
            local afterHit = curHit + (dHit / 340)
            if afterHit + 0.05 < reqHit then
                table.insert(warnParts, string.format("|cffff4444Drops Hit to %.2f%% (Need %.1f%%)|r", afterHit, reqHit))
            end
        end
        if info and info.exp and dExp < 0 then
            local racialExp = (race == "Human" or race == "Dwarf" or race == "Orc" or race == "Gnome")
            local reqExp = racialExp and (info.exp - 1.0) or info.exp
            local afterExp = (GetExpertise() or 0) + (dExp / 340)
            if afterExp + 0.05 < reqExp then
                table.insert(warnParts, string.format("|cffff4444Drops Exp to %.2f%% (Need %.1f%%)|r", afterExp, reqExp))
            end
        end

        self:AddLine(" ")
        if #warnParts > 0 then
            self:AddDoubleLine("|cffffd100TwinGear Compare:|r " .. ilvlTxt, table.concat(warnParts, " | "))
        else
            local statDiffs = {}
            if dHit ~= 0 then table.insert(statDiffs, string.format("%s%+d Hit|r", dHit > 0 and "|cff00ff00" or "|cffffaa00", dHit)) end
            if dExp ~= 0 then table.insert(statDiffs, string.format("%s%+d Exp|r", dExp > 0 and "|cff00ff00" or "|cffffaa00", dExp)) end
            self:AddDoubleLine("|cffffd100TwinGear Compare:|r " .. ilvlTxt, #statDiffs > 0 and table.concat(statDiffs, ", ") or "|cff00ff00Caps Safe|r")
        end
        self:Show()
    end)
end

HookSmartItemCompare(GameTooltip)
HookSmartItemCompare(ItemRefTooltip)

TG.SpecRotation = {
    ["DRUID_Balance"] = {
        opener = "Pre-place 3x Wild Mushroom + Astral Communion (1 cast from Eclipse) -> Pre-pot -> Starfall -> Celestial Alignment (+ Incarnation / Nature's Vigil if talented, or 3x Treants on procs) -> Moonfire + Sunfire -> Starsurge -> Starfire/Wrath.",
        single = "Cycle Solar/Lunar Eclipse; maintain Moonfire & Sunfire (refresh right before leaving Eclipse); cast Starsurge on CD and Shooting Stars procs.",
        aoe = "Pre-place 3x Wild Mushroom -> Detonate (in Solar Eclipse!) -> Sunfire & Moonfire on all targets -> Starfall on CD -> Hurricane (Solar) or Astral Storm (Lunar).",
        mech = "Snapshot DoTs with peak Intellect/Haste procs (+ Dream of Cenarius Healing Touch if talented) and at the end of Eclipse; always detonate Mushrooms in Solar."
    },
    ["DRUID_Feral"] = {
        opener = "Pre-cast Healing Touch (if Dream of Cenarius talented) -> Prowl -> Pre-pot -> Rake -> Savage Roar -> Berserk + Tiger's Fury (+ Incarnation / Nature's Vigil if talented) -> Shred to 5 CP -> Rip.",
        single = "Maintain Savage Roar (100%), Rake (100%), Rip (100%) & Thrash (on Omen of Clarity free proc); Shred/Mangle to 5 CP; Ferocious Bite (<25% HP refreshes Rip).",
        aoe = "Keep Thrash bleed ticking on all targets -> keep Savage Roar up -> spam Swipe (use Tiger's Fury on CD for Energy).",
        mech = "Snapshot Rip & Rake using Tiger's Fury (+15%) + trinket procs (Rune of Re-Origination) + Dream of Cenarius Healing Touch (+30%, if talented)."
    },
    ["DRUID_Guardian"] = {
        opener = "Pre-pot -> Faerie Fire / Charge -> Mangle -> Thrash -> Lacerate -> Savage Defense -> Berserk (+ Incarnation / Nature's Vigil if talented).",
        single = "Mangle on CD (top Rage) -> Thrash on CD (Weakened Blows) -> Lacerate (3 stacks + Mangle resets) -> Maul only on Tooth and Claw procs.",
        aoe = "Thrash on CD -> Swipe -> Mangle -> maintain Savage Defense during physical cleave.",
        mech = "Pool 60+ Rage before heavy physical boss hits for 100% Savage Defense uptime; use Frenzied Regeneration (60 Rage) right after spike damage."
    },
    ["DRUID_Restoration"] = {
        opener = "Pre-HoT active tank with 3x Lifebloom + Rejuvenation -> pre-place Wild Mushroom -> Swiftmend (activates Harmony mastery).",
        single = "Maintain 3x Lifebloom on tank, keep Harmony mastery up (100% via Swiftmend/Regrowth), Rejuvenation + Nourish/Healing Touch.",
        aoe = "Wild Growth on CD -> pre-HoT raid with Rejuvenation -> Bloom Wild Mushrooms -> Tranquility (+ Incarnation: Tree of Life / Nature's Vigil if talented).",
        mech = "Always cast Swiftmend or Regrowth right before Tranquility so Harmony (+Mastery) buffs the entire raid channel."
    },
    ["MAGE_Frost"] = {
        opener = "Pre-pot -> Evocation/Rune of Power (if talented) -> Mirror Image -> Frostbolt -> Frozen Orb -> Icy Veins + Alter Time -> dump Ice Lance (FoF) & Frostfire Bolt (BF) -> Alter Time back.",
        single = "Maintain Bomb talent (Living Bomb / Nether Tempest / Frost Bomb) -> Frozen Orb on CD -> spend Fingers of Frost & Brain Freeze procs -> Frostbolt filler.",
        aoe = "Frozen Orb -> Blizzard / Cone of Cold -> spread Nether Tempest or detonate Frost Bomb -> cleave Ice Lances.",
        mech = "Hold Alter Time until you hold 2x Fingers of Frost + Brain Freeze + trinket procs active to double your burst window."
    },
    ["MAGE_Fire"] = {
        opener = "Pre-pot -> Invocation/Rune (if talented) -> Hardcast Pyroblast -> Living Bomb -> Icy Veins (+ Presence of Mind if talented) -> Inferno Blast -> Pyroblast! chain -> Combustion.",
        single = "Maintain Living Bomb -> cast Fireball -> convert Heating Up to Hot Streak via Inferno Blast -> unleash Pyroblast! -> Combustion after huge crit.",
        aoe = "Living Bomb (up to 3 targets) -> Inferno Blast to spread Ignite + Pyroblast DoT -> Flamestrike / Dragon's Breath.",
        mech = "Combustion damage scales strictly off your current Ignite tick — pop it right after back-to-back Pyroblast! crits with trinkets active."
    },
    ["MAGE_Arcane"] = {
        opener = "Pre-pot -> Rune of Power/Invocation (if talented) -> Arcane Blast x4 -> Mirror Image + Arcane Power + Alter Time -> Arcane Missiles (2 procs) -> Arcane Barrage -> Alter Time back.",
        single = "Conserve phase: Arcane Blast to 4 charges -> spend 2x Arcane Missiles -> clear charges with Arcane Barrage at ~85% Mana.",
        aoe = "Arcane Explosion to 4 charges -> Arcane Barrage cleave -> Nether Tempest (if talented) on multiple targets.",
        mech = "Mana Adept Mastery scales damage linearly with your current Mana % — stay near 85–95% Mana outside Arcane Power burn phases."
    },
    ["WARLOCK_Affliction"] = {
        opener = "Pre-pot -> Dark Soul: Misery + Soulburn: Soul Swap -> Haunt -> Malefic Grasp -> refresh DoTs before procs fade -> Drain Soul (<20% HP).",
        single = "Maintain Agony, Corruption & Unstable Affliction (100%) -> cast Haunt during trinket procs / high shards -> channel Malefic Grasp (Drain Soul <20%).",
        aoe = "Soulburn: Seed of Corruption -> Soul Swap full snapshotted DoTs across 2–4 targets -> Seed of Corruption spam on 5+ targets.",
        mech = "Use Soulburn: Soul Swap to snapshot Dark Soul + Meta Gem + trinket procs onto all 3 DoTs at once, then copy them to priority adds."
    },
    ["WARLOCK_Destruction"] = {
        opener = "Pre-pot -> Curse of Elements -> Immolate -> Conflagrate x2 -> Dark Soul: Instability -> Chaos Bolt x2–3 (with trinkets).",
        single = "Maintain Immolate -> Conflagrate on CD (for Backdraft) -> Incinerate to build Burning Embers -> dump Chaos Bolt at 3.5+ Embers or on procs.",
        aoe = "2 targets: Havoc + Chaos Bolt (or 3x Shadowburn <20% HP). 4+ targets: Rain of Fire + Fire and Brimstone (Immolate -> Conflagrate -> Incinerate).",
        mech = "Never cap 4 Burning Embers; save 2–3 Embers for Dark Soul / trinket procs to fire massive Chaos Bolts."
    },
    ["WARLOCK_Demonology"] = {
        opener = "Pre-pot -> Corruption -> Hand of Gul'dan -> Dark Soul + Metamorphosis -> Doom -> Soul Fire (Molten Core) / Touch of Chaos.",
        single = "Caster: Keep Corruption up, weave 2x Hand of Gul'dan (4s apart for 2-stack Shadowflame), Shadow Bolt / Soul Fire. Meta: Maintain Doom, burn Fury.",
        aoe = "Hand of Gul'dan x2 -> Metamorphosis -> Immolation Aura + Chaos Wave + Void Ray / Carrion Swarm.",
        mech = "Always snapshot Doom inside Metamorphosis while Dark Soul + trinket procs are active — each Doom crit spawns a Wild Imp."
    },
    ["PRIEST_Shadow"] = {
        opener = "Pre-pot -> Mind Blast -> Shadow Word: Pain + Vampiric Touch -> Shadowfiend (or Mindbender if talented) -> Mind Flay -> Devouring Plague (3 Orbs) -> Insanity.",
        single = "Mind Blast on CD (until 3 Orbs) -> maintain SW:Pain & Vampiric Touch -> dump 3-Orb Devouring Plague -> Mind Flay: Insanity (if talented) / SW:Death (<20%).",
        aoe = "2–3 targets: SW:Pain + Vampiric Touch on all + Mind Blast/DP (+ Cascade/Halo if talented). 4+ targets: SW:Pain on priority mobs + Mind Sear.",
        mech = "Re-apply SW:Pain and Vampiric Touch right before a major Haste/Intellect proc ends to extend high-tick DoTs."
    },
    ["PRIEST_Discipline"] = {
        opener = "Pre-shield tank with Power Word: Shield -> pre-cast Spirit Shell + Prayer of Healing 10s before big raid AoE.",
        single = "Penance & Holy Fire (or Power Word: Solace if talented) on CD -> Smite filler (Evangelism + Atonement) -> PW:Shield every 12s for Rapture mana.",
        aoe = "Pop 5-stack Evangelism Archangel (+25% healing) -> Cascade/Halo (if talented) on CD -> Prayer of Healing + Spirit Shell before boss bursts.",
        mech = "Atonement (Penance/Holy Fire/Smite) smart-heals injured allies while stacking Evangelism for Archangel burst windows."
    },
    ["PRIEST_Holy"] = {
        opener = "Activate Chakra: Sanctuary (AoE) or Serenity (Tank) -> Prayer of Mending on CD -> Renew on active tank.",
        single = "Chakra: Serenity -> Holy Word: Serenity on CD (refreshes Renew) -> Heal / Greater Heal / Flash Heal (Serendipity stacks).",
        aoe = "Chakra: Sanctuary -> Circle of Healing & Prayer of Mending on CD -> Sanctuary ground zone -> Prayer of Healing (+ Cascade/Halo if talented).",
        mech = "Drop Lightwell before pull and pair Divine Hymn with raid damage spikes right after casting Circle of Healing."
    },
    ["PALADIN_Retribution"] = {
        opener = "Pre-pot -> Judgment -> Crusader Strike -> Inquisition (3 HP) -> Avenging Wrath + Guardian of Ancient Kings (+ Holy Avenger if talented) -> Execution Sentence -> Templar's Verdict.",
        single = "Maintain Inquisition (100% uptime, refresh at 3 HP) -> Hammer of Wrath (<20% / AW) > Crusader Strike > Judgment > Exorcism -> TV at 3–5 HP.",
        aoe = "Keep Inquisition up -> Hammer of the Righteous + Divine Storm (at 3–5 HP) + Light's Hammer (if talented) on 3+ stacked targets.",
        mech = "Always snapshot Execution Sentence / Light's Hammer (if talented) during Avenging Wrath + Guardian of Ancient Kings + trinket procs."
    },
    ["PALADIN_Protection"] = {
        opener = "Pre-pot -> Judgment -> Avenger's Shield -> Crusader Strike -> Shield of the Righteous (at 3 Holy Power).",
        single = "Crusader Strike & Judgment on CD (top Holy Power) -> Avenger's Shield (Grand Crusader procs) -> Shield of the Righteous at 3–5 HP.",
        aoe = "Hammer of the Righteous + Consecration + Holy Wrath + Avenger's Shield -> Shield of the Righteous for active mitigation.",
        mech = "Time Shield of the Righteous (-physical damage) right before heavy boss melee swings; use Eternal Flame (if talented) at 3+ Bastion of Glory stacks."
    },
    ["PALADIN_Holy"] = {
        opener = "Beacon of Light on active tank -> Holy Shock on CD -> build 3 Holy Power -> Eternal Flame (if talented) or Word of Glory rolling on tanks.",
        single = "Holy Shock on CD -> Divine Light / Holy Light / Flash of Light -> spend 3 HP on Eternal Flame / Word of Glory (transfers 50% healing to Beacon).",
        aoe = "Holy Shock -> Holy Radiance (builds Daybreak + AoE) -> Light of Dawn (3 HP) (+ Holy Prism / Light's Hammer if talented) on stacked raid.",
        mech = "Keep Eternal Flame ticking on multiple raid members so Illuminated Healing absorb shields stay pre-stacked before hits."
    },
    ["DEATHKNIGHT_Blood"] = {
        opener = "Pre-pot -> Outbreak -> Death and Decay -> Heart Strike x2 -> Death Strike (Blood Shield) -> Dancing Rune Weapon.",
        single = "Maintain Frost Fever & Blood Plague -> Heart Strike (Blood Runes) -> Death Strike (Frost/Unholy Runes) -> Rune Strike (dump RP & proc Runic Empowerment).",
        aoe = "Outbreak -> Pestilence (or Roiling Blood if talented) -> Death and Decay -> Blood Boil spam (Crimson Scourge procs) -> Death Strike.",
        mech = "Hold Frost/Unholy Runes and cast Death Strike right after taking big physical boss hits to maximize your Blood Shield absorb."
    },
    ["DEATHKNIGHT_Frost"] = {
        opener = "Pre-pot -> Outbreak -> Pillar of Frost -> Empower Rune Weapon -> Obliterate (2H) or Howling Blast (DW) -> Frost Strike.",
        single = "2H: Maintain diseases, Obliterate on Killing Machine procs, Frost Strike to dump RP. DW: Howling Blast priority, Frost Strike on KM & RP dump, Soul Reaper (<35%).",
        aoe = "Howling Blast spam (uses Frost & Death Runes) -> Death and Decay (Unholy Runes) -> Frost Strike to trigger Runic Empowerment.",
        mech = "Use Plague Leech (if talented, with Outbreak/Unholy Blight ready) on CD for 2 free Death Runes and keep Soul Reaper rolling below 35% HP."
    },
    ["DEATHKNIGHT_Unholy"] = {
        opener = "Pre-pot -> Outbreak -> Summon Gargoyle -> Unholy Frenzy -> Festering Strike x2 -> Scourge Strike -> Dark Transformation.",
        single = "Keep Frost Fever & Blood Plague up (extend via Festering Strike) -> Death Coil to stack Shadow Infusion (5) for Dark Transformation -> Scourge Strike.",
        aoe = "Outbreak -> Pestilence (or Roiling Blood if talented) -> Death and Decay -> Blood Boil spam -> Dark Transformation (Ghoul cleave) -> Death Coil.",
        mech = "Snapshot Summon Gargoyle and re-apply diseases when all Strength trinkets + Rune of the Fallen Crusader proc together."
    },
    ["WARRIOR_Fury"] = {
        opener = "Pre-pot -> Charge -> Bloodthirst -> Colossus Smash -> Recklessness + Skull Banner (+ Avatar/Bloodbath if talented) -> Raging Blow + Heroic Strike.",
        single = "Outside CS: Bloodthirst on CD (Enrage), Wild Strike (Bloodsurge procs), pool Rage & 2 Raging Blow charges. Inside CS: Raging Blow + Heroic Strike (+ Storm Bolt if talented).",
        aoe = "Whirlwind (up to 3 stacks of Meat Cleaver) -> Raging Blow (cleaves up to 4 targets) -> Bladestorm / Dragon Roar (if talented).",
        mech = "Never waste Raging Blow or Heroic Strike outside Colossus Smash unless capping Rage — dump everything inside the 6s CS armor-bypass window."
    },
    ["WARRIOR_Arms"] = {
        opener = "Pre-pot -> Charge -> Mortal Strike -> Colossus Smash -> Recklessness + Skull Banner (+ Bladestorm/Bloodbath if talented) -> Slam + Heroic Strike.",
        single = "Mortal Strike on CD (generates Rage & Enrage) -> Colossus Smash -> Slam (or Execute <20% HP) -> Overpower (Taste for Blood procs).",
        aoe = "Activate Sweeping Strikes (2+ targets) -> Thunder Clap (spreads Deep Wounds) -> Bladestorm / Dragon Roar (if talented) -> Whirlwind / Slam cleave.",
        mech = "Pool Rage before Colossus Smash and dump Slam / Execute + Heroic Strike during CS; keep Sweeping Strikes up on any 2-target cleave."
    },
    ["WARRIOR_Protection"] = {
        opener = "Pre-pot -> Charge -> Shield Slam -> Revenge -> Devastate -> Shield Block / Shield Barrier -> Demoralizing Shout.",
        single = "Shield Slam & Revenge on CD (highest Rage) -> Devastate filler (Sword and Board resets) -> Heroic Strike on Ultimatum procs.",
        aoe = "Thunder Clap (Deep Wounds + Weakened Blows) -> Shockwave / Dragon Roar / Bladestorm (if talented) -> Revenge + Shield Slam cleave.",
        mech = "Use Shield Block (60 Rage) against heavy melee bosses and Shield Barrier (up to 60 Rage) against magic damage or bleeds."
    },
    ["HUNTER_Beast Mastery"] = {
        opener = "Pre-pot -> Serpent Sting -> Stampede -> Bestial Wrath + Kill Command -> Dire Beast / Fervor (if talented) -> Glaive Toss / Barrage (if talented) -> Arcane Shot.",
        single = "Kill Command on CD -> maintain Serpent Sting -> Dire Beast & Glaive Toss (if talented) on CD -> Arcane Shot (>70 Focus) -> Cobra Shot filler.",
        aoe = "Multi-Shot every 4s to keep Beast Cleave active on your pet -> Explosive Trap -> Stampede / Bestial Wrath (+ Blink Strikes / Barrage if talented).",
        mech = "Pool ~80+ Focus right before Bestial Wrath comes off cooldown so you can fit two Kill Commands inside every BW window."
    },
    ["HUNTER_Survival"] = {
        opener = "Pre-pot -> Black Arrow -> Explosive Shot -> Stampede + Rapid Fire -> Glaive Toss / A Murder of Crows (if talented) -> Arcane Shot.",
        single = "Explosive Shot on CD (and Lock and Load procs) -> Black Arrow on CD -> maintain Serpent Sting -> Arcane Shot (dump >70 Focus) -> Cobra Shot.",
        aoe = "Multi-Shot (applies Serpent Sting + Serpent Spread to all targets) -> Explosive Trap -> Glaive Toss / Barrage (if talented).",
        mech = "Space out Lock and Load Explosive Shot procs slightly (or weave an Arcane Shot between them) so you never clip Explosive Shot ticks."
    },
    ["HUNTER_Marksmanship"] = {
        opener = "Pre-pot -> Serpent Sting -> Chimera Shot -> Stampede + Rapid Fire -> Aimed Shot -> Steady Shot x2.",
        single = "Chimera Shot on CD (refreshes Serpent Sting) -> Aimed Shot (Master Marksman free instant procs & >80% HP Careful Aim) -> Steady Shot pairs.",
        aoe = "Multi-Shot -> Explosive Trap -> Barrage / Glaive Toss (if talented) -> Chimera Shot cleave.",
        mech = "Always cast Steady Shot in pairs to maintain Steady Focus (+15% Ranged Attack Speed) and pool Focus for Chimera Shot."
    },
    ["ROGUE_Assassination"] = {
        opener = "Stealth -> Mutilate -> Slice and Dice -> Vendetta + Shadow Blades -> Rupture -> Envenom -> Mutilate.",
        single = "Maintain Slice and Dice (refreshed by Envenom) & 5-CP Rupture -> Mutilate to 4–5 CP (Dispatch <35% HP & Blindside procs) -> Envenom.",
        aoe = "Keep Slice and Dice + Rupture on main target (Venomous Wounds energy) -> Fan of Knives to 5 CP -> Crimson Tempest / Envenom.",
        mech = "Pool Energy to ~70–80 before casting Envenom so you fit two Mutilates/Dispatches inside the Envenom increased poison-proc window."
    },
    ["ROGUE_Combat"] = {
        opener = "Stealth -> Ambush -> Slice and Dice -> Revealing Strike -> Adrenaline Rush + Shadow Blades -> Sinister Strike -> Eviscerate.",
        single = "Maintain Slice and Dice (100%) & Revealing Strike (100%) -> Sinister Strike to 5 CP -> Eviscerate (lowers CDs via Restless Blades).",
        aoe = "Toggle Blade Flurry ON (2+ targets) -> maintain Slice and Dice & Revealing Strike -> Sinister Strike -> Eviscerate -> Killing Spree.",
        mech = "Use Killing Spree at low Energy during Deep Insight (Red Bandit's Guile +30% damage) and pop Adrenaline Rush right after."
    },
    ["ROGUE_Subtlety"] = {
        opener = "Stealth -> Premeditation -> Slice and Dice -> Shadow Dance + Shadow Blades -> Ambush -> Rupture -> Ambush -> Eviscerate.",
        single = "Maintain Slice and Dice, 5-CP Rupture & Hemorrhage bleed -> Backstab to 5 CP -> Eviscerate (always Ambush during Shadow Dance / Vanish).",
        aoe = "Keep Slice and Dice & Rupture rolling -> Fan of Knives to 5 CP -> Crimson Tempest.",
        mech = "Maximize Find Weakness (-70% target armor) uptime by chaining Shadow Dance, Vanish, and Preparation -> Vanish windows."
    },
    ["SHAMAN_Elemental"] = {
        opener = "Pre-pot -> Unleash Elements -> Flame Shock -> Fire Elemental Totem + Ascendance (+ Elemental Mastery if talented) -> Lava Burst spam.",
        single = "Maintain Flame Shock (100%) -> Lava Burst on CD (and Lava Surge instant procs) -> Earth Shock at 7 Lightning Shield stacks -> Lightning Bolt.",
        aoe = "2–3 targets: Flame Shock on all + Lava Burst + Chain Lightning. 4+ targets: Chain Lightning spam + Earthquake + Magma Totem.",
        mech = "Drop Fire Elemental Totem when Intellect trinkets + Jade Spirit are active (it snapshots your Spell Power for its full 1-minute duration)."
    },
    ["SHAMAN_Enhancement"] = {
        opener = "Pre-pot -> Unleash Elements -> Flame Shock -> Fire Elemental + Ascendance + Feral Spirit (+ Elemental Mastery if talented) -> Stormstrike -> Lava Lash.",
        single = "Stormstrike / Windstrike on CD -> Lightning Bolt at 5 Maelstrom Weapon stacks -> Lava Lash -> Unleash Elements -> Flame Shock / Earth Shock.",
        aoe = "Flame Shock -> Lava Lash (spreads Flame Shock to nearby targets) -> Fire Nova on CD -> Chain Lightning at 5 Maelstrom stacks.",
        mech = "Sync Ascendance with Stormlash Totem, Fire Elemental, and Feral Spirit on pull for massive Windstrike + Nature burst."
    },
    ["SHAMAN_Restoration"] = {
        opener = "Earth Shield on active tank -> Riptide on CD -> Healing Rain under stacked melee/raid -> Unleash Life.",
        single = "Keep Earth Shield on tank -> Riptide on CD (triggers Tidal Waves) -> Healing Wave / Greater Healing Wave / Healing Surge.",
        aoe = "Unleash Life -> Healing Rain (100% uptime on stacked group) -> Riptide on multiple targets -> Chain Heal (bounces off Riptide).",
        mech = "Rotate Healing Tide Totem, Ascendance, and Spirit Link Totem for major raid damage; keep Water Shield up for Resurgence mana."
    },
    ["MONK_Brewmaster"] = {
        opener = "Pre-pot -> Keg Smash -> Blackout Kick (Shuffle) -> Tiger Palm -> Jab / Expel Harm -> Purifying Brew.",
        single = "Keg Smash on CD (2 Chi + Weakened Blows) -> maintain 100% Shuffle (Blackout Kick) & Tiger Power (free Tiger Palm) -> Jab / Expel Harm.",
        aoe = "Keg Smash on CD -> Breath of Fire (with Dizzying Haze) / Rushing Jade Wind (if talented) -> Spinning Crane Kick -> Blackout Kick.",
        mech = "Keep Shuffle at 100% uptime, purify Stagger with Purifying Brew at Yellow/Red, and pop Elusive Brew (10+ stacks) for melee bursts."
    },
    ["MONK_Windwalker"] = {
        opener = "Pre-pot -> Expel Harm -> Jab -> Tiger Palm -> Rising Sun Kick -> Fists of Fury (+ Invoke Xuen if talented) -> Energizing Brew -> Tigereye Brew (at 10 stacks).",
        single = "Maintain Tiger Power & Rising Sun Kick debuff (100%) -> RSK on CD -> Blackout Kick (Combo Breaker procs & Chi dump) -> Fists of Fury (low Energy).",
        aoe = "Keep RSK debuff up -> Rushing Jade Wind (if talented) / Spinning Crane Kick (3+ targets) -> Fists of Fury cleave.",
        mech = "Save 10 stacks of Tigereye Brew (+60% damage for 15s) to sync with trinket procs, Rising Sun Kick, and Fists of Fury."
    },
    ["MONK_Mistweaver"] = {
        opener = "Renewing Mist on CD (spreads to 3 allies) -> Chi Wave / Chi Burst (if talented) -> build 4 Chi -> Uplift when 5+ targets have Renewing Mist.",
        single = "Soothing Mist channel on tank -> instant Surging Mist & Enveloping Mist (at 3 Chi) -> Renewing Mist + Chi Wave on CD.",
        aoe = "Renewing Mist on CD -> Chi Burst / Chi Wave -> Uplift (heals all Renewing Mist targets) -> Revival for emergency raid-wide burst.",
        mech = "Generate Chi via Renewing Mist / Soothing Mist / Jab-Tiger Palm, spend Chi on Uplift/Enveloping Mist, and drink Mana Tea for unlimited mana."
    }
}

function TG:GetSpecRotation(classToken, specName, fullName)
    if classToken and specName then
        local k1 = tostring(classToken):upper():gsub("%s+", "") .. "_" .. tostring(specName)
        if TG.SpecRotation[k1] then return TG.SpecRotation[k1] end
    end
    if fullName then
        local fn = tostring(fullName):lower()
        for k, v in pairs(TG.SpecRotation) do
            local cls, spc = k:match("^([^_]+)_(.+)$")
            if cls and spc and fn:find(cls:lower(), 1, true) and fn:find(spc:lower(), 1, true) then
                return v
            end
        end
    end
    return nil
end
