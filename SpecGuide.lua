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
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Fierce Vermilion Onyx (<7.5% Exp) / Inscribed Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Piercing Wild Jade",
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
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Potent Vermilion Onyx / Purified Imperial Amethyst (<15% Hit) / Purified Imperial Amethyst (<15% Hit) | Yellow: Smooth Sun's Radiance | Blue: Purified Imperial Amethyst",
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
        pveGems = "Meta: Indomitable Primal (Legendary) | Red: Crafty Vermilion Onyx (<15% Exp) / Deadly Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Piercing Wild Jade",
        pveEnch = "Dancing Steel (Weapon) / Windsong (>79% Crit)",
        pvpGems = "Meta: Austere Primal | Red: Shifting Imperial Amethyst | Yellow: Jagged Wild Jade | Blue: Solid River's Heart",
        pvpEnch = "Dancing Steel / River's Song (Weapon)",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "Heroic Mastery Build: Mastery > Crit > Haste | Gems: Fractured Sun's Radiance (Mastery) & Puissant Wild Jade" },
    [105] = { name = "Restoration Druid", role = "HEALER", bps = { 3043, 6652, 13163  },
        pvePrio = "Intellect > Spirit > Haste (Breakpoint) > Mastery", pvpArena = "Intellect > Spirit > Haste > Mastery", pvpBg = "Intellect > Spirit > Haste > Mastery",
        pveGems = "Meta: Revitalizing Primal (Legendary) | Red: Artful Vermilion Onyx / Purified Imperial Amethyst (<15% Hit) / Purified Imperial Amethyst (<15% Hit) | Yellow: Fractured Sun's Radiance | Blue: Sparkling River's Heart",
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
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Artful Vermilion Onyx / Purified Imperial Amethyst (<15% Hit) / Purified Imperial Amethyst (<15% Hit) | Yellow: Fractured Sun's Radiance | Blue: Veiled Imperial Amethyst",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Zen Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "High Haste (9762+ BP): Intellect > Haste > Mastery > Crit (Faster Arcane Blast)" },
    [63]  = { name = "Fire Mage", role = "CASTER", hit = 15.0, bps = { 3056, 8096, 13163 },
        pvePrio = "Intellect > Crit > Haste (Breakpoint) > Mastery", pvpArena = "Intellect > Crit > PvP Power > Mastery", pvpBg = "Intellect > Crit > PvP Power > Haste",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Potent Vermilion Onyx / Purified Imperial Amethyst (<15% Hit) / Purified Imperial Amethyst (<15% Hit) | Yellow: Smooth Sun's Radiance | Blue: Piercing Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Potent Vermilion Onyx / Purified Imperial Amethyst (<15% Hit) / Purified Imperial Amethyst (<15% Hit) | Yellow: Smooth Sun's Radiance | Blue: Radiant Wild Jade",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "13163 Haste Breakpoint: Intellect > Crit > Haste (13163) > Mastery (BiS Heroic)" },
    [64]  = { name = "Frost Mage", role = "CASTER", hit = 15.0, bps = { 12490, 14242 },
        pvePrio = "Intellect > Haste > Mastery > Crit (24% Shatter Cap)", pvpArena = "Intellect > PvP Power > Haste > Crit", pvpBg = "Intellect > PvP Power > Haste > Mastery",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Reckless Vermilion Onyx / Veil Imperial Amethyst (<15% Hit) / Veil Imperial Amethyst (<15% Hit) | Yellow: Quick Sun's Radiance | Blue: Lightning Wild Jade",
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
        pveGems = "Meta: Revitalizing Primal (Legendary) | Red: Potent Vermilion Onyx / Purified Imperial Amethyst (<15% Hit) / Purified Imperial Amethyst (<15% Hit) | Yellow: Smooth Sun's Radiance | Blue: Misty Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Revitalizing Primal | Red: Potent Vermilion Onyx / Purified Imperial Amethyst (<15% Hit) / Purified Imperial Amethyst (<15% Hit) | Yellow: Smooth Sun's Radiance | Blue: Radiant Wild Jade",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Int) / Steamed Crab Surprise (+300 Spirit)", flask = "Flask of the Warm Sun / Falling Leaves", altBuild = "9158 Haste Breakpoint: Intellect > Haste (9158) > Crit > Spirit (BiS Throughput)" },
    [65]  = { name = "Holy Paladin", role = "HEALER", bps = { 3506, 7170 },
        pvePrio = "Intellect > Spirit > Mastery > Haste (Breakpoint)", pvpArena = "Intellect > Spirit > Mastery > Crit", pvpBg = "Intellect > Spirit > Mastery > Haste",
        pveGems = "Meta: Revitalizing Primal (Legendary) | Red: Artful Vermilion Onyx / Purified Imperial Amethyst (<15% Hit) / Purified Imperial Amethyst (<15% Hit) | Yellow: Fractured Sun's Radiance | Blue: Zen Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Greater Intellect (Shield)",
        pvpGems = "Meta: Revitalizing Primal | Red: Artful Vermilion Onyx / Purified Imperial Amethyst (<15% Hit) / Purified Imperial Amethyst (<15% Hit) | Yellow: Fractured Sun's Radiance | Blue: Zen Wild Jade",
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
        pveGems = "Meta: Revitalizing Primal (Legendary) | Red: Potent Vermilion Onyx / Purified Imperial Amethyst (<15% Hit) / Purified Imperial Amethyst (<15% Hit) | Yellow: Smooth Sun's Radiance | Blue: Misty Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Revitalizing Primal | Red: Potent Vermilion Onyx / Purified Imperial Amethyst (<15% Hit) / Purified Imperial Amethyst (<15% Hit) | Yellow: Smooth Sun's Radiance | Blue: Radiant Wild Jade",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Int) / Steamed Crab Surprise (+300 Spirit)", flask = "Flask of the Warm Sun / Falling Leaves", altBuild = "Shield / Mastery Build: Intellect > Mastery > Crit > Spirit (Spirit Shell Heavy)" },
    [257] = { name = "Holy Priest", role = "HEALER", bps = { 4721, 13163  },
        pvePrio = "Intellect > Spirit > Mastery > Haste (Breakpoint)", pvpArena = "Intellect > Spirit > Mastery > Haste", pvpBg = "Intellect > Spirit > Mastery > Haste",
        pveGems = "Meta: Revitalizing Primal (Legendary) | Red: Artful Vermilion Onyx / Purified Imperial Amethyst (<15% Hit) / Purified Imperial Amethyst (<15% Hit) | Yellow: Fractured Sun's Radiance | Blue: Zen Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Revitalizing Primal | Red: Artful Vermilion Onyx / Purified Imperial Amethyst (<15% Hit) / Purified Imperial Amethyst (<15% Hit) | Yellow: Fractured Sun's Radiance | Blue: Zen Wild Jade",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Int) / Steamed Crab Surprise (+300 Spirit)", flask = "Flask of the Warm Sun / Falling Leaves", altBuild = "13163 Haste Breakpoint: Intellect > Haste (13163) > Mastery > Spirit (Renew Spec)" },
    [258] = { name = "Shadow Priest", role = "CASTER", hit = 15.0, bps = { 8085, 10124, 14873  },
        pvePrio = "Intellect > Haste (Breakpoint) > Crit > Mastery", pvpArena = "Intellect > PvP Power > Haste > Mastery", pvpBg = "Intellect > PvP Power > Haste > Mastery",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Reckless Vermilion Onyx / Veil Imperial Amethyst (<15% Hit) / Veil Imperial Amethyst (<15% Hit) | Yellow: Quick Sun's Radiance | Blue: Purified Imperial Amethyst",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Energized Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "14873 Haste Breakpoint: Intellect > Haste (14873) > Crit > Mastery (BiS Heroic)" },
    [259] = { name = "Assassination Rogue", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Mastery > Haste > Crit", pvpArena = "Agility > PvP Power > Mastery > Crit", pvpBg = "Agility > PvP Power > Mastery > Crit",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Adept Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Sensei's Wild Jade",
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
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Artful Vermilion Onyx / Purified Imperial Amethyst (<15% Hit) / Purified Imperial Amethyst (<15% Hit) | Yellow: Fractured Sun's Radiance | Blue: Zen Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Greater Intellect (Shield)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Zen Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Greater Intellect (Shield)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "Haste / Echo Build: Intellect > Mastery > Haste (13163) > Crit (Single-Target)" },
    [263] = { name = "Enhancement Shaman", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Mastery > Haste > Crit", pvpArena = "Agility > PvP Power > Mastery > Crit", pvpBg = "Agility > PvP Power > Mastery > Haste",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Adept Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Sensei's Wild Jade",
        pveEnch = "Dancing Steel (Main Hand + Off Hand)",
        pvpGems = "Meta: Tyrannical Primal | Red: Assassin's Imperial Amethyst | Yellow: Lucent Vermilion Onyx | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel (Main Hand + Off Hand)",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "Haste / Primal Elementalist: Agility > Mastery > Haste > Crit (BiS SoO Gear)" },
    [264] = { name = "Restoration Shaman", role = "HEALER", bps = { 3764, 7613, 8882  },
        pvePrio = "Intellect > Spirit > Crit > Haste (Breakpoint)", pvpArena = "Intellect > Spirit > Mastery > Haste", pvpBg = "Intellect > Spirit > Mastery > Haste",
        pveGems = "Meta: Revitalizing Primal (Legendary) | Red: Potent Vermilion Onyx / Purified Imperial Amethyst (<15% Hit) / Purified Imperial Amethyst (<15% Hit) | Yellow: Smooth Sun's Radiance | Blue: Misty Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Greater Intellect (Shield)",
        pvpGems = "Meta: Revitalizing Primal | Red: Artful Vermilion Onyx / Purified Imperial Amethyst (<15% Hit) / Purified Imperial Amethyst (<15% Hit) | Yellow: Fractured Sun's Radiance | Blue: Zen Wild Jade",
        pvpEnch = "Jade Spirit (Weapon) + Greater Intellect (Shield)",
        food = "Mogu Fish Stew (+300 Int) / Steamed Crab Surprise (+300 Spirit)", flask = "Flask of the Warm Sun / Falling Leaves", altBuild = "8882 Haste Breakpoint: Intellect > Spirit > Haste (8882) > Crit > Mastery" },
    [265] = { name = "Affliction Warlock", role = "CASTER", hit = 15.0, bps = { 9778, 13737  },
        pvePrio = "Intellect > Mastery > Haste (Breakpoint) > Crit", pvpArena = "Intellect > PvP Power > Mastery > Haste", pvpBg = "Intellect > PvP Power > Mastery > Haste",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Artful Vermilion Onyx / Purified Imperial Amethyst (<15% Hit) / Purified Imperial Amethyst (<15% Hit) | Yellow: Fractured Sun's Radiance | Blue: Sensei's Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Zen Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "13737 Haste Breakpoint: Intellect > Haste (13737) > Mastery > Crit (BiS Heroic)" },
    [266] = { name = "Demonology Warlock", role = "CASTER", hit = 15.0, bps = { 8064, 14873  },
        pvePrio = "Intellect > Haste (Breakpoint) > Mastery > Crit", pvpArena = "Intellect > PvP Power > Mastery > Haste", pvpBg = "Intellect > PvP Power > Mastery > Haste",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Artful Vermilion Onyx / Purified Imperial Amethyst (<15% Hit) / Purified Imperial Amethyst (<15% Hit) | Yellow: Fractured Sun's Radiance | Blue: Sensei's Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Zen Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "Mastery / Metamorphosis: Intellect > Mastery > Haste (8064) > Crit (AoE / Burst)" },
    [267] = { name = "Destruction Warlock", role = "CASTER", hit = 15.0, bps = { },
        pvePrio = "Intellect > Mastery > Crit > Haste", pvpArena = "Intellect > PvP Power > Mastery > Crit", pvpBg = "Intellect > PvP Power > Mastery > Crit",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Artful Vermilion Onyx / Purified Imperial Amethyst (<15% Hit) / Purified Imperial Amethyst (<15% Hit) | Yellow: Fractured Sun's Radiance | Blue: Sensei's Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Zen Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "Crit / Ember Generation: Intellect > Crit > Mastery > Haste (Single-Target Chaos Bolt)" },
    [71]  = { name = "Arms Warrior", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Strength > Crit > Mastery > Haste", pvpArena = "Strength > PvP Power > Crit > Mastery", pvpBg = "Strength > PvP Power > Crit > Mastery",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Fierce Vermilion Onyx (<7.5% Exp) / Inscribed Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Piercing Wild Jade",
        pveEnch = "Dancing Steel (Weapon) + Super Strength (Gloves)",
        pvpGems = "Meta: Tyrannical Primal | Red: Sovereign Imperial Amethyst | Yellow: Deadly Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel / Living Steel Weapon Chain",
        food = "Black Pepper Ribs and Shrimp (+300 Strength)", flask = "Flask of Winter's Bite (+1000 Strength)", altBuild = "Mastery / Sweeping Strikes: Strength > Crit > Mastery > Haste (Multi-Target Cleave)" },
    [72]  = { name = "Fury Warrior", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Strength > Crit > Mastery > Haste", pvpArena = "Strength > PvP Power > Crit > Mastery", pvpBg = "Strength > PvP Power > Crit > Mastery",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Fierce Vermilion Onyx (<7.5% Exp) / Inscribed Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Piercing Wild Jade",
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
