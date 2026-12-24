local _, TG = ...
if not TG then return end

TG.SPEC_DB = {
    [250] = { name = "Blood Death Knight", role = "TANK", hit = 7.5, exp = 15.0,
        pvePrio = "Hit (7.50% / 2,550) = Expertise (15.00% / 5,100) > Mastery > Parry > Dodge > Stam", pvpArena = "Strength > PvP Power > Mastery > Crit", pvpBg = "Stamina > Mastery > PvP Power > Dodge",
        pveGems = "Meta: Indomitable Primal (Legendary) | Red: Fine Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Puissant Wild Jade",
        pveEnch = "Rune of the Stoneskin Gargoyle / Rune of Swordshattering",
        pvpGems = "Meta: Austere Primal | Red: Fierce Vermilion Onyx (<7.5% Exp) / Inscribed Vermilion Onyx | Yellow: Resplendent Vermilion Onyx | Blue: Radiant Wild Jade",
        pvpEnch = "Rune of Swordshattering / Rune of the Fallen Crusader",
        food = "Chun Tian Spring Rolls (+450 Stamina)", flask = "Flask of the Earth (+1500 Stamina)", altBuild = "Avoidance / Riposte Build: Parry = Dodge > Mastery | Gems: Keen/Crafty Vermilion Onyx | Ench: Rune of Swordshattering" },
    [251] = { name = "Frost Death Knight", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Strength > Hit (7.50% / 2,550) = Expertise (7.50% / 2,550) > Mastery > Haste > Crit", pvpArena = "Strength > PvP Power > Mastery > Haste", pvpBg = "Strength > PvP Power > Mastery > Crit",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Fierce Vermilion Onyx (<7.5% Exp) / Inscribed Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Piercing Wild Jade (>=15% Hit)",
        pveEnch = "Rune of the Fallen Crusader (2H) / Razorice + Fallen Crusader (DW)",
        pvpGems = "Meta: Tyrannical Primal | Red: Sovereign Imperial Amethyst | Yellow: Resplendent Vermilion Onyx | Blue: Stormy River's Heart",
        pvpEnch = "Rune of Razorice + Rune of the Fallen Crusader",
        food = "Black Pepper Ribs and Shrimp (+300 Strength)", flask = "Flask of Winter's Bite (+1000 Strength)", altBuild = "2H Obliterate Build: Haste > Crit > Mastery | Gems: Fierce Vermilion Onyx & Quick Sun's Radiance | Ench: Fallen Crusader" },
    [252] = { name = "Unholy Death Knight", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Strength > Hit (7.50% / 2,550) = Expertise (7.50% / 2,550) > Crit > Mastery > Haste", pvpArena = "Strength > PvP Power > Mastery > Crit", pvpBg = "Strength > PvP Power > Mastery > Haste",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Fierce Vermilion Onyx (<7.5% Exp) / Inscribed Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Etched Imperial Amethyst",
        pveEnch = "Rune of the Fallen Crusader",
        pvpGems = "Meta: Tyrannical Primal | Red: Sovereign Imperial Amethyst | Yellow: Resplendent Vermilion Onyx | Blue: Stormy River's Heart",
        pvpEnch = "Rune of the Fallen Crusader",
        food = "Black Pepper Ribs and Shrimp (+300 Strength)", flask = "Flask of Winter's Bite (+1000 Strength)", altBuild = "Festerblight / High Mastery: Strength > Mastery > Crit > Haste (BiS SoO Trinkets)" },
    [102] = { name = "Balance Druid", role = "CASTER", hit = 15.0, bps = { 3706, 5273, 10289 },
        pvePrio = "Intellect > Hit / Spirit (15.00% / 5,100) > Haste (10,289 BP) > Crit > Mastery", pvpArena = "Intellect > PvP Power > Crit > Haste", pvpBg = "Intellect > PvP Power > Haste > Crit",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Potent Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Misty Wild Jade (>=15% Hit)",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Radiant Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "10289 Haste Cap Build: Intellect > Haste (10289) > Crit > Mastery (BiS Heroic Gear)" },
    [103] = { name = "Feral Druid", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Mastery > Hit (7.50% / 2,550) = Expertise (7.50% / 2,550) > Crit > Haste", pvpArena = "Agility > PvP Power > Mastery > Crit", pvpBg = "Agility > PvP Power > Mastery > Crit",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Expert/Deadly Vermilion Onyx (<7.5% Exp) / Delicate Primordial Ruby | Yellow: Adept Vermilion Onyx | Blue: Glinting Imperial Amethyst",
        pveEnch = "Dancing Steel (Weapon) + Greater Agility (Boots)",
        pvpGems = "Meta: Tyrannical Primal | Red: Assassin's Imperial Amethyst | Yellow: Lucent Vermilion Onyx | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel (Weapon) + Blurred Speed (Boots)",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "Symbiosis: Feral Spirit (Shaman Wolves DPS CD) | Rune of Re-Origination (RoRo): Balance Crit/Haste/Mastery" },
    [104] = { name = "Guardian Druid", role = "TANK", hit = 7.5, exp = 15.0,
        pvePrio = "Stam (to Comfort) > Hit (7.50% / 2,550) = Exp (15.00% / 5,100) > Crit > Haste > Agility > Mastery / Dodge", pvpArena = "Agility > PvP Power > Crit > Mastery", pvpBg = "Stamina > Agility > Mastery > Dodge",
        pveGems = "Meta: Indomitable Primal (Legendary) | Red: Crafty Vermilion Onyx (<15% Exp) / Deadly Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Piercing Wild Jade (>=15% Hit)",
        pveEnch = "Dancing Steel (Weapon) / Windsong (>79% Crit)",
        pvpGems = "Meta: Austere Primal | Red: Shifting Imperial Amethyst | Yellow: Jagged Wild Jade | Blue: Solid River's Heart",
        pvpEnch = "Dancing Steel / River's Song (Weapon)",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "Heroic Mastery Build: Mastery > Crit > Haste | Gems: Fractured Sun's Radiance (Mastery) & Puissant Wild Jade" },
    [105] = { name = "Restoration Druid", role = "HEALER", bps = { 3043, 6652, 13163 },
        pvePrio = "Intellect > Haste (13,163 BP) > Spirit (to Comfort) > Mastery > Crit", pvpArena = "Intellect > Spirit > Haste > Mastery", pvpBg = "Intellect > Spirit > Haste > Mastery",
        pveGems = "Meta: Revitalizing Primal (Legendary) | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Sparkling River's Heart",
        pveEnch = "Jade Spirit (Weapon) + Major Spirit (Chest)",
        pvpGems = "Meta: Revitalizing Primal | Red: Purified Imperial Amethyst (Spirit) / Reckless Vermilion Onyx (Spirit) / Reckless Vermilion Onyx | Yellow: Energized Wild Jade | Blue: Sparkling River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Spirit (Chest)",
        food = "Mogu Fish Stew (+300 Int) / Steamed Crab Surprise (+300 Spirit)", flask = "Flask of the Warm Sun / Falling Leaves", altBuild = "13163 Haste Breakpoint: Intellect > Haste (13163) > Mastery > Spirit (BiS 25-man)" },
    [253] = { name = "Beast Mastery Hunter", role = "RANGED", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Hit (7.50% / 2,550) = Expertise (7.50% / 2,550) > Crit > Haste > Mastery", pvpArena = "Agility > PvP Power > Crit > Mastery", pvpBg = "Agility > PvP Power > Crit > Mastery",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Crafty/Deft Vermilion Onyx (<7.5% Exp) / Deadly Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Glinting Imperial Amethyst",
        pveEnch = "Lord Blastington's Scope of Doom + Glorious Stats",
        pvpGems = "Meta: Tyrannical Primal | Red: Assassin's Imperial Amethyst | Yellow: Deadly Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Lord Blastington's Scope of Doom",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "High Mastery Cleave: Agility > Crit > Mastery > Haste (AoE / Beast Cleave fights)" },
    [254] = { name = "Marksmanship Hunter", role = "RANGED", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Hit (7.50% / 2,550) = Expertise (7.50% / 2,550) > Crit > Haste > Mastery", pvpArena = "Agility > PvP Power > Crit > Haste", pvpBg = "Agility > PvP Power > Crit > Haste",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Crafty/Deft Vermilion Onyx (<7.5% Exp) / Deadly Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Glinting Imperial Amethyst",
        pveEnch = "Lord Blastington's Scope of Doom + Glorious Stats",
        pvpGems = "Meta: Tyrannical Primal | Red: Assassin's Imperial Amethyst | Yellow: Deadly Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Lord Blastington's Scope of Doom",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "High Haste Build: Agility > Crit > Haste > Mastery (Faster Aimed Shot casts)" },
    [255] = { name = "Survival Hunter", role = "RANGED", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Hit (7.50% / 2,550) = Expertise (7.50% / 2,550) > Crit > Haste > Mastery", pvpArena = "Agility > PvP Power > Crit > Mastery", pvpBg = "Agility > PvP Power > Crit > Mastery",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Crafty/Deft Vermilion Onyx (<7.5% Exp) / Deadly Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Glinting Imperial Amethyst",
        pveEnch = "Lord Blastington's Scope of Doom + Glorious Stats",
        pvpGems = "Meta: Tyrannical Primal | Red: Assassin's Imperial Amethyst | Yellow: Deadly Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Lord Blastington's Scope of Doom",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "Mastery / AoE Build: Agility > Crit > Mastery > Haste (Serpent Spread / Multi-target)" },
    [62]  = { name = "Arcane Mage", role = "CASTER", hit = 15.0, bps = { 9762 },
        pvePrio = "Intellect > Hit (15.00% / 5,100) > Mastery > Haste > Crit", pvpArena = "Intellect > PvP Power > Mastery > Haste", pvpBg = "Intellect > PvP Power > Mastery > Haste",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Veiled Imperial Amethyst (<15% Hit) / Zen Wild Jade (>=15% Hit)",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Zen Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "High Haste (9762+ BP): Intellect > Haste > Mastery > Crit (Faster Arcane Blast)" },
    [63]  = { name = "Fire Mage", role = "CASTER", hit = 15.0, bps = { },
        pvePrio = "Intellect > Hit (15.00% / 5,100) > Crit > Haste > Mastery", pvpArena = "Intellect > Crit > PvP Power > Mastery", pvpBg = "Intellect > Crit > PvP Power > Haste",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Potent Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Piercing Wild Jade (>=15% Hit)",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Potent Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Radiant Wild Jade",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "13163 Haste Breakpoint: Intellect > Crit > Haste (13163) > Mastery (BiS Heroic)" },
    [64]  = { name = "Frost Mage", role = "CASTER", hit = 15.0, bps = { 14242 },
        pvePrio = "Intellect > Hit (15.00% / 5,100) > Haste (14,242 BP) > Mastery > Crit (24% Shatter)", pvpArena = "Intellect > PvP Power > Haste > Crit", pvpBg = "Intellect > PvP Power > Haste > Mastery",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Reckless Vermilion Onyx | Yellow: Quick Sun's Radiance | Blue: Lightning Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Energized Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "Mastery / Ice Lance Build: Intellect > Mastery > Haste > Crit (AoE / Cleave)" },
    [268] = { name = "Brewmaster Monk", role = "TANK", hit = 7.5, exp = 15.0,
        pvePrio = "Expertise (15.00% / 5,100) > Hit (7.50% / 2,550) > Mastery / Crit (10-Man / Elusive Brew) > Agility > Haste (4,000 – 10,000 Comfort)", pvpArena = "Agility > PvP Power > Crit > Haste", pvpBg = "Stamina > Agility > Mastery > Crit",
        pveGems = "Meta: Indomitable Primal (Legendary) | Red: Crafty/Deft Vermilion Onyx (<7.5% Exp) / Deadly Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Glinting Imperial Amethyst",
        pveEnch = "Dancing Steel (Weapon) + Blurred Speed (Boots)",
        pvpGems = "Meta: Austere Primal | Red: Shifting Imperial Amethyst | Yellow: Jagged Wild Jade | Blue: Solid River's Heart",
        pvpEnch = "Dancing Steel (Weapon)",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "Heroic Mastery Build: Mastery > Crit > Haste | Gems: Adept Vermilion Onyx & Fractured Sun's Radiance" },
    [269] = { name = "Windwalker Monk", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Hit (7.50% / 2,550) = Expertise (7.50% / 2,550) > Haste (to ~12,000–13,500 Comfort) > Crit > Mastery", pvpArena = "Agility > PvP Power > Crit > Mastery", pvpBg = "Agility > PvP Power > Crit > Haste",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Crafty/Deft Vermilion Onyx (<7.5% Exp) / Deadly Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Glinting Imperial Amethyst",
        pveEnch = "Dancing Steel (Main Hand + Off Hand)",
        pvpGems = "Meta: Tyrannical Primal | Red: Assassin's Imperial Amethyst | Yellow: Deadly Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel (Main Hand + Off Hand)",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "Rune of Re-Origination (RoRo): Stack Mastery slightly above Crit & Haste for RoRo" },
    [270] = { name = "Mistweaver Monk", role = "HEALER", bps = { 3145, 6141, 9158 },
        pvePrio = "Crit > Haste (9,158 BP) > Intellect > Mastery > Spirit (to Comfort)", pvpArena = "Intellect > Spirit > Crit > Haste", pvpBg = "Intellect > Spirit > Crit > Haste",
        pveGems = "Meta: Revitalizing Primal (Legendary) | Red: Potent Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Misty Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Revitalizing Primal | Red: Potent Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Radiant Wild Jade",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Int) / Steamed Crab Surprise (+300 Spirit)", flask = "Flask of the Warm Sun / Falling Leaves", altBuild = "9158 Haste Breakpoint: Intellect > Haste (9158) > Crit > Spirit (BiS Throughput)" },
    [65]  = { name = "Holy Paladin", role = "HEALER", bps = { 3506, 5335, 7170 },
        pvePrio = "Intellect > Spirit (to Comfort) > Haste (7,170 BP) > Mastery > Crit", pvpArena = "Intellect > Spirit > Mastery > Crit", pvpBg = "Intellect > Spirit > Mastery > Haste",
        pveGems = "Meta: Revitalizing Primal (Legendary) | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Zen Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Greater Intellect (Shield)",
        pvpGems = "Meta: Revitalizing Primal | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Zen Wild Jade",
        pvpEnch = "Jade Spirit (Weapon) + Greater Intellect (Shield)",
        food = "Mogu Fish Stew (+300 Int) / Steamed Crab Surprise (+300 Spirit)", flask = "Flask of the Warm Sun / Falling Leaves", altBuild = "Eternal Flame Mastery: Intellect > Mastery > Haste (7170) > Spirit (25-man Raid)" },
    [66]  = { name = "Protection Paladin", role = "TANK", hit = 7.5, exp = 15.0, bps = { 21250 },
        pvePrio = "Hit (7.50% / 2,550) > Expertise (15.00% Hard Cap / 5,100) > Haste (to 50% / 21,250) > Mastery > Parry / Dodge", pvpArena = "Strength > PvP Power > Haste > Mastery", pvpBg = "Stamina > Mastery > Haste > PvP Power",
        pveGems = "Meta: Indomitable Primal (Legendary) | Red: Wicked Vermilion Onyx (<15% Exp) / Energized Wild Jade / Artful Vermilion Onyx (<15% Exp) / Energized Wild Jade / Artful Vermilion Onyx | Yellow: Quick Sun's Radiance | Blue: Lightning Wild Jade",
        pveEnch = "Dancing Steel / Windsong (Weapon) + Greater Parry (Shield)",
        pvpGems = "Meta: Austere Primal | Red: Sovereign Imperial Amethyst | Yellow: Nimble Wild Jade | Blue: Solid River's Heart",
        pvpEnch = "Dancing Steel / Windsong (Weapon)",
        food = "Black Pepper Ribs (+300 Str) / Spring Rolls (+450 Sta)", flask = "Flask of Winter's Bite / Earth", altBuild = "Control / Mastery Build: Stamina > Mastery > Haste > Parry (Heavy Tank Damage)" },
    [70]  = { name = "Retribution Paladin", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Strength > Hit (7.50% / 2,550) = Expertise (7.50% / 2,550) > Haste (to ~40–50% Comfort) > Mastery > Crit", pvpArena = "Strength > PvP Power > Mastery > Crit", pvpBg = "Strength > PvP Power > Mastery > Crit",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Fierce Vermilion Onyx (<7.5% Exp) / Inscribed Vermilion Onyx | Yellow: Quick Sun's Radiance | Blue: Lightning Wild Jade",
        pveEnch = "Dancing Steel (Weapon) + Greater Haste (Gloves)",
        pvpGems = "Meta: Tyrannical Primal | Red: Sovereign Imperial Amethyst | Yellow: Resplendent Vermilion Onyx | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel (Weapon) + Super Strength (Gloves)",
        food = "Black Pepper Ribs and Shrimp (+300 Strength)", flask = "Flask of Winter's Bite (+1000 Strength)", altBuild = "Sanctified Wrath / Mastery: Strength > Haste (40%+) > Mastery > Crit (4T16 Bonus)" },
    [256] = { name = "Discipline Priest", role = "HEALER", bps = { 17000 },
        pvePrio = "Intellect > Spirit (to Comfort — ~10,000–13,000) > Crit > Mastery > Haste", pvpArena = "Intellect > Spirit > Crit > Mastery", pvpBg = "Intellect > Spirit > Mastery > Crit",
        pveGems = "Meta: Revitalizing Primal (Legendary) | Red: Potent Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Misty Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Revitalizing Primal | Red: Potent Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Radiant Wild Jade",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Int) / Steamed Crab Surprise (+300 Spirit)", flask = "Flask of the Warm Sun / Falling Leaves", altBuild = "Shield / Mastery Build: Intellect > Mastery > Crit > Spirit (Spirit Shell Heavy)" },
    [257] = { name = "Holy Priest", role = "HEALER", bps = { 3039, 4721, 9224 },
        pvePrio = "Intellect > Haste (9,224 BP) > Spirit (to Comfort) > Mastery > Crit", pvpArena = "Intellect > Spirit > Mastery > Haste", pvpBg = "Intellect > Spirit > Mastery > Haste",
        pveGems = "Meta: Revitalizing Primal (Legendary) | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Zen Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Revitalizing Primal | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Zen Wild Jade",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Int) / Steamed Crab Surprise (+300 Spirit)", flask = "Flask of the Warm Sun / Falling Leaves", altBuild = "13163 Haste Breakpoint: Intellect > Haste (13163) > Mastery > Spirit (Renew Spec)" },
    [258] = { name = "Shadow Priest", role = "CASTER", hit = 15.0, bps = { 8085, 10124, 14873 },
        pvePrio = "Intellect > Hit / Spirit (15.00% / 5,100) > Haste (14,873 BP) > Crit > Mastery", pvpArena = "Intellect > PvP Power > Haste > Mastery", pvpBg = "Intellect > PvP Power > Haste > Mastery",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Reckless Vermilion Onyx | Yellow: Quick Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Misty Wild Jade (>=15% Hit)",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Energized Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "14873 Haste Breakpoint: Intellect > Haste (14873) > Crit > Mastery (BiS Heroic)" },
    [259] = { name = "Assassination Rogue", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Hit (7.50% / 2,550) = Expertise (7.50% / 2,550) > Mastery > Haste > Crit", pvpArena = "Agility > PvP Power > Mastery > Crit", pvpBg = "Agility > PvP Power > Mastery > Crit",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Adept Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Sensei's Wild Jade (>=15% Hit)",
        pveEnch = "Dancing Steel (Main Hand + Off Hand)",
        pvpGems = "Meta: Tyrannical Primal | Red: Assassin's Imperial Amethyst | Yellow: Lucent Vermilion Onyx | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel (Main Hand + Off Hand)",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "High Haste Build: Agility > Mastery > Haste > Crit (Faster Energy Regeneration)" },
    [260] = { name = "Combat Rogue", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Hit (7.50% / 2,550) = Expertise (7.50% / 2,550) > Haste > Mastery > Crit", pvpArena = "Agility > PvP Power > Haste > Mastery", pvpBg = "Agility > PvP Power > Haste > Mastery",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Deft Vermilion Onyx / Crafty Vermilion Onyx (<7.5% Exp) / Crafty Vermilion Onyx (<7.5% Exp) | Yellow: Quick Sun's Radiance | Blue: Lightning Wild Jade",
        pveEnch = "Dancing Steel (Main Hand + Off Hand)",
        pvpGems = "Meta: Tyrannical Primal | Red: Assassin's Imperial Amethyst | Yellow: Tenuous Vermilion Onyx | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel (Main Hand + Off Hand)",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "Mastery / Cleave Build: Agility > Haste > Mastery > Crit (Blade Flurry Fights)" },
    [261] = { name = "Subtlety Rogue", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Hit (7.50% / 2,550) = Expertise (7.50% / 2,550) > Mastery > Haste > Crit", pvpArena = "Agility > PvP Power > Mastery > Crit", pvpBg = "Agility > PvP Power > Mastery > Crit",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Deft Vermilion Onyx / Crafty Vermilion Onyx (<7.5% Exp) / Crafty Vermilion Onyx (<7.5% Exp) | Yellow: Quick Sun's Radiance | Blue: Lightning Wild Jade",
        pveEnch = "Dancing Steel (Main Hand + Off Hand)",
        pvpGems = "Meta: Tyrannical Primal | Red: Assassin's Imperial Amethyst | Yellow: Lucent Vermilion Onyx | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel (Main Hand + Off Hand)",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "Mastery / Finisher Build: Agility > Mastery > Haste > Crit (Eviscerate Heavy)" },
    [262] = { name = "Elemental Shaman", role = "CASTER", hit = 15.0, bps = { 8882, 13163 },
        pvePrio = "Intellect > Hit / Spirit (15.00% / 5,100) > Mastery > Haste > Crit", pvpArena = "Intellect > PvP Power > Mastery > Haste", pvpBg = "Intellect > PvP Power > Mastery > Haste",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Zen Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Greater Intellect (Shield)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Zen Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Greater Intellect (Shield)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "Haste / Echo Build: Intellect > Mastery > Haste (13163) > Crit (Single-Target)" },
    [263] = { name = "Enhancement Shaman", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Agility > Hit (7.50% / 2,550) = Expertise (7.50% / 2,550) > Mastery > Haste > Crit", pvpArena = "Agility > PvP Power > Mastery > Crit", pvpBg = "Agility > PvP Power > Mastery > Haste",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Adept Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Sensei's Wild Jade (>=15% Hit)",
        pveEnch = "Dancing Steel (Main Hand + Off Hand)",
        pvpGems = "Meta: Tyrannical Primal | Red: Assassin's Imperial Amethyst | Yellow: Lucent Vermilion Onyx | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel (Main Hand + Off Hand)",
        food = "Chun Tian Spring Rolls (+450 Stamina) / Sea Mist Rice Noodles", flask = "Flask of the Earth (+1500 Stamina) / Spring Blossoms", altBuild = "Haste / Primal Elementalist: Agility > Mastery > Haste > Crit (BiS SoO Gear)" },
    [264] = { name = "Restoration Shaman", role = "HEALER", bps = { 3764, 5676, 7613, 8882 },
        pvePrio = "Intellect > Spirit (to Comfort) > Haste (to Cap) > Mastery > Crit", pvpArena = "Intellect > Spirit > Mastery > Haste", pvpBg = "Intellect > Spirit > Mastery > Haste",
        pveGems = "Meta: Revitalizing Primal (Legendary) | Red: Potent Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Misty Wild Jade",
        pveEnch = "Jade Spirit (Weapon) + Greater Intellect (Shield)",
        pvpGems = "Meta: Revitalizing Primal | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Zen Wild Jade",
        pvpEnch = "Jade Spirit (Weapon) + Greater Intellect (Shield)",
        food = "Mogu Fish Stew (+300 Int) / Steamed Crab Surprise (+300 Spirit)", flask = "Flask of the Warm Sun / Falling Leaves", altBuild = "8882 Haste Breakpoint: Intellect > Spirit > Haste (8882) > Crit > Mastery" },
    [265] = { name = "Affliction Warlock", role = "CASTER", hit = 15.0, bps = { 6637, 9778, 13737 },
        pvePrio = "Intellect > Hit (15.00% / 5,100) > Haste (13,737 BP) > Mastery > Crit", pvpArena = "Intellect > PvP Power > Mastery > Haste", pvpBg = "Intellect > PvP Power > Mastery > Haste",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Sensei's Wild Jade (>=15% Hit)",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Zen Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "13737 Haste Breakpoint: Intellect > Haste (13737) > Mastery > Crit (BiS Heroic)" },
    [266] = { name = "Demonology Warlock", role = "CASTER", hit = 15.0, bps = { 3036, 8094 },
        pvePrio = "Intellect > Hit (15.00% / 5,100) > Haste (8,094 BP) > Mastery > Crit", pvpArena = "Intellect > PvP Power > Mastery > Haste", pvpBg = "Intellect > PvP Power > Mastery > Haste",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Sensei's Wild Jade (>=15% Hit)",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Zen Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "Mastery / Metamorphosis: Intellect > Mastery > Haste (8064) > Crit (AoE / Burst)" },
    [267] = { name = "Destruction Warlock", role = "CASTER", hit = 15.0, bps = { },
        pvePrio = "Intellect > Hit (15.00% / 5,100) > Mastery > Crit > Haste", pvpArena = "Intellect > PvP Power > Mastery > Crit", pvpBg = "Intellect > PvP Power > Mastery > Crit",
        pveGems = "Meta: Sinister Primal (Legendary) | Red: Artful Vermilion Onyx | Yellow: Fractured Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Sensei's Wild Jade (>=15% Hit)",
        pveEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        pvpGems = "Meta: Tyrannical Primal | Red: Mysterious Imperial Amethyst | Yellow: Zen Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Jade Spirit (Weapon) + Major Intellect (Cloak)",
        food = "Mogu Fish Stew (+300 Intellect)", flask = "Flask of the Warm Sun (+1000 Intellect)", altBuild = "Crit / Ember Generation: Intellect > Crit > Mastery > Haste (Single-Target Chaos Bolt)" },
    [71]  = { name = "Arms Warrior", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Strength > Hit (7.50% / 2,550) = Expertise (7.50% / 2,550) > Crit > Mastery > Haste", pvpArena = "Strength > PvP Power > Crit > Mastery", pvpBg = "Strength > PvP Power > Crit > Mastery",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Fierce Vermilion Onyx (<7.5% Exp) / Inscribed Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Piercing Wild Jade (>=15% Hit)",
        pveEnch = "Dancing Steel (Weapon) + Super Strength (Gloves)",
        pvpGems = "Meta: Tyrannical Primal | Red: Sovereign Imperial Amethyst | Yellow: Deadly Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel / Living Steel Weapon Chain",
        food = "Black Pepper Ribs and Shrimp (+300 Strength)", flask = "Flask of Winter's Bite (+1000 Strength)", altBuild = "Mastery / Sweeping Strikes: Strength > Crit > Mastery > Haste (Multi-Target Cleave)" },
    [72]  = { name = "Fury Warrior", role = "MELEE", hit = 7.5, exp = 7.5,
        pvePrio = "Strength > Hit (7.50% / 2,550) = Expertise (7.50% / 2,550) > Crit > Mastery > Haste", pvpArena = "Strength > PvP Power > Crit > Mastery", pvpBg = "Strength > PvP Power > Crit > Mastery",
        pveGems = "Meta: Capacitive Primal (Legendary) | Red: Fierce Vermilion Onyx (<7.5% Exp) / Inscribed Vermilion Onyx | Yellow: Smooth Sun's Radiance | Blue: Purified Imperial Amethyst (<15% Hit) / Piercing Wild Jade (>=15% Hit)",
        pveEnch = "Dancing Steel (Main Hand + Off Hand)",
        pvpGems = "Meta: Tyrannical Primal | Red: Sovereign Imperial Amethyst | Yellow: Deadly Wild Jade | Blue: Stormy River's Heart",
        pvpEnch = "Dancing Steel (Main Hand + Off Hand)",
        food = "Black Pepper Ribs and Shrimp (+300 Strength)", flask = "Flask of Winter's Bite (+1000 Strength)", altBuild = "Mastery / Colossus Smash: Strength > Crit > Mastery > Haste (BiS Heroic Burst)" },
    [73]  = { name = "Protection Warrior", role = "TANK", hit = 7.5, exp = 15.0,
        pvePrio = "Hit (7.50% / 2,550) = Expertise (15.00% / 5,100 Hard Cap) > Mastery = Parry > Dodge > Stam", pvpArena = "Strength > PvP Power > Crit > Mastery", pvpBg = "Stamina > Mastery > Dodge > PvP Power",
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
            self:AddDoubleLine("|cffffd100TwinGear Compare:|r " .. ilvlTxt, warnParts[1])
            for wi = 2, #warnParts do
                self:AddDoubleLine(" ", warnParts[wi])
            end
        else
            local statDiffs = {}
            if dHit ~= 0 then table.insert(statDiffs, string.format("%s%+d Hit|r", dHit > 0 and "|cff00ff00" or "|cffffaa00", dHit)) end
            if dExp ~= 0 then table.insert(statDiffs, string.format("%s%+d Exp|r", dExp > 0 and "|cff00ff00" or "|cffffaa00", dExp)) end
            self:AddDoubleLine("|cffffd100TwinGear Compare:|r " .. ilvlTxt, #statDiffs > 0 and table.concat(statDiffs, ", ") or "|cff00ff00Caps Safe|r")
        end
        self:Show()
    end)
end

-- HookSmartItemCompare(GameTooltip)
-- HookSmartItemCompare(ItemRefTooltip)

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

TG.GuideClassOrder = {
    { cls = "DEATHKNIGHT", name = "Death Knight", specs = { "Blood", "Frost", "Unholy" } },
    { cls = "DRUID",       name = "Druid",        specs = { "Balance", "Feral", "Guardian", "Restoration" } },
    { cls = "HUNTER",      name = "Hunter",       specs = { "Beast Mastery", "Marksmanship", "Survival" } },
    { cls = "MAGE",        name = "Mage",         specs = { "Arcane", "Fire", "Frost" } },
    { cls = "MONK",        name = "Monk",         specs = { "Brewmaster", "Mistweaver", "Windwalker" } },
    { cls = "PALADIN",     name = "Paladin",      specs = { "Holy", "Protection", "Retribution" } },
    { cls = "PRIEST",      name = "Priest",       specs = { "Discipline", "Holy", "Shadow" } },
    { cls = "ROGUE",       name = "Rogue",        specs = { "Assassination", "Combat", "Subtlety" } },
    { cls = "SHAMAN",      name = "Shaman",       specs = { "Elemental", "Enhancement", "Restoration" } },
    { cls = "WARLOCK",     name = "Warlock",      specs = { "Affliction", "Demonology", "Destruction" } },
    { cls = "WARRIOR",     name = "Warrior",      specs = { "Arms", "Fury", "Protection" } },
}

TG.TwinStarGuides = TG.TwinStarGuides or {}

TG.TwinStarGuides["DEATHKNIGHT_Blood"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff66ccffStamina (to Survive Spike)|r > |cff00ff88Hit (7.50% / 2,550)|r = |cff00ff88Expertise (7.50% / 2,550)|r > |cffcc88ffMastery (Blood Shield)|r > |cffff9933Parry|r > |cffccccccDodge|r > |cffff9933Haste|r
• |cff66ccffWhy Mastery #1 Avoidance/Mitigation Stat?|r Every |cff66ccffDeath Strike|r heals you and grants a physical absorb shield (|cffcc88ffBlood Shield|r) scaling directly with Mastery — completely smoothing out massive 25HC melee hits from Garrosh, Thok, and Malkorok!
• |cff66ccffParry vs Dodge (Riposte 5.4.8):|r In Patch 5.4.8, |cffcc88ffRiposte|r converts 75% of your Parry + Dodge rating into Critical Strike! Always stack Parry higher than Dodge (Parry gives slightly better DR and scales with Strength).
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Haste/Dodge/Crit into Hit (7.50% / 2,550 rating; 2,210 Draenei) and Expertise soft cap (7.50% / 2,550 rating; 2,210 Orc with Axe or Human with Sword/Mace — prevents Death Strike misses/parries!), then dump everything into Mastery -> Parry!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Indomitable Primal Diamond (Legendary Tank) / Austere Primal Diamond
• |cffff4444Red:|r Keen Vermilion Onyx (+160 Parry / +160 Mastery) or Defender's Imperial Amethyst (+80 Parry / +120 Stam)
• |cffffd100Yellow:|r Fractured Sun's Radiance (+320 Mastery)
• |cff4488ffBlue:|r Puissant Wild Jade (+160 Mastery / +120 Stam) or Sensei's Wild Jade (+160 Mastery / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Ox Horn | Cloak: +300 Stamina (or +180 Crit for DPS) | Chest: +300 Stamina (or +80 Stats) | Bracers: +170 Dodge (or +180 Mastery) | Gloves: +170 Mastery | Legs: Ironscale Leg Armor | Boots: Pandaren's Step (+140 Mastery + Run Speed) | Weapon (2H): Rune of the Stoneskin Gargoyle (or Rune of Swordshattering)
• |cff66ccffConsumables:|r Flask of the Earth (+1,500 Stam) or Flask of Winter's Bite (+1,000 Str) | Mogu Fish Stew / Chun Tian Spring Rolls | Armor Potion (+4,000 Armor) / Potion of Mogu Power

|cffffd100BEST PROFESSIONS (TANK SURVIVAL & UTILITY)|r
1. |cffffd100Blacksmithing:|r +2 extra sockets (+640 Mastery or +480 Stamina) — #1 flexible tank profession.
2. |cffffd100Engineering:|r Nitro Boosts (essential mobility for Blood DK!) + Synapse Springs (+1,920 Str for Vengeance burst) + Phase Fingers (+480 Dodge).
3. |cffffd100Leatherworking / Jewelcrafting:|r Fur Lining (+750 Stamina) / +480 Mastery via Serpent's Eyes.]=],

[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — TwinStar Helios SoO)|r

• |cffffd100T15 — Roiling Blood:|r [Best Overall] |cff66ccffBlood Boil|r automatically spreads |cffcc88ffBlood Plague|r and |cffcc88ffFrost Fever|r to all nearby targets — mandatory for SoO add waves (Galakras, Spoils, Garrosh).
• |cffffd100T30 — Purgatory:|r [Mandatory Raid Tank] Fatal blows place you in |cffcc88ffShroud of Purgatory|r for 3 sec instead of killing you; healing received absorbs the fatal damage. Saves wipes on 25HC! (Use |cff66ccffAnti-Magic Zone|r only when heavy raid magic DR is assigned.)
• |cffffd100T45 — Death's Advance:|r [Best Overall] +10% passive movement speed and active +30% speed burst while preventing slows below 100% — essential for Blood DK's low mobility. (|cff66ccffChilblains|r for kiting adds on Garrosh/Sha.)
• |cffffd100T60 — Death Pact:|r [Best Emergency Heal] Instantly heals 50% of max HP by sacrificing your |cff66ccffRaise Dead|r ghoul on a 2-min CD. (|cff66ccffDeath Siphon|r is strong for DPS-oriented farming.)
• |cffffd100T75 — Runic Corruption:|r [Best Smooth Rune Regen] Spending Runic Power via |cff66ccffRune Strike|r gives a 45% chance to increase rune regeneration by +100% for 3 sec — smooth, predictable Death Strike flow without overcapping.
• |cffffd100T90 — Remorseless Winter / Gorefiend's Grasp:|r [Fight-Specific] |cff66ccffGorefiend's Grasp|r grips all adds onto the boss (mandatory on Galakras, Spoils, Sha of Pride, Garrosh); |cff66ccffRemorseless Winter|r for AoE stuns on adds.

|cffffd100GLYPHS (MoP 5.4.8)|r
• |cff00ff88Major 1:|r Glyph of Vampiric Blood (Increases healing received by an additional +15% during Vampiric Blood — removes the max HP bonus, turning it into a massive Death Strike healing amplifier!)
• |cff00ff88Major 2:|r Glyph of Anti-Magic Shell (Causes Anti-Magic Shell to absorb all magic damage up to its cap instead of 75% — huge for soaking 25HC magic mechanics)
• |cff00ff88Major 3:|r Glyph of Outbreak (Removes the 30-sec CD on Outbreak, costing 30 Runic Power instead — instant disease refresh anytime)
• |cffccccccMinor:|r Glyph of Path of Frost | Glyph of Tranquil Grip | Glyph of Resilient Grip]=],

[3] = [=[|cffffd100PULL OPENER & SINGLE-TARGET ROTATION (MoP 5.4.8)|r

|cffffd100PRE-PULL & OPENER (BOSS TANKING)|r
1. |cffff9933-12s Pre-Pull:|r Cast |cff66ccffArmy of the Dead|r (4-sec channel — grants massive pre-pull damage reduction while channeling and establishes snap threat).
2. |cffff9933-1s Pre-Pull:|r Drink |cff66ccffArmor Potion|r (or Potion of Mogu Power) -> cast |cff66ccffOutbreak|r as you run in -> |cff66ccffDeath Grip|r / |cff66ccffDark Command|r if needed.
3. |cff66ccffDeath Strike|r (immediately build your first |cffcc88ffBlood Shield|r and activate |cffcc88ffBlade Barrier|r by keeping Blood Runes on CD).
4. |cff66ccffHeart Strike|r x2 (spend both Blood Runes -> converts them to Death Runes via |cffcc88ffReaping|r for extra Death Strikes).
5. |cff66ccffRune Strike|r (dump Runic Power to proc |cffcc88ffRunic Corruption|r and refresh runes faster).

|cffffd100ACTIVE MITIGATION & PRIORITY ROTATION|r
• |cffffd1001. Death Strike (Core Survival):|r Always spend Frost + Unholy (or Death) Runes on |cff66ccffDeath Strike|r right after taking a heavy boss hit to maximize healing + |cffcc88ffBlood Shield|r size. Never waste Death Strike at 100% HP unless runes would cap!
• |cffffd1002. Keep Both Diseases Active:|r Maintain |cffcc88ffBlood Plague|r and |cffcc88ffFrost Fever|r 100% of the time (|cffcc88ffScarlet Fever|r reduces boss physical damage by 10%!). Refresh via |cff66ccffOutbreak|r or |cff66ccffBlood Boil|r (with |cffcc88ffCrimson Scourge|r free procs).
• |cffffd1003. Heart Strike (Blood Runes):|r Spend Blood Runes on |cff66ccffHeart Strike|r (cleaves up to 3 targets) so |cffcc88ffReaping|r turns them into Death Runes for your next Death Strike.
• |cffffd1004. Rune Strike (Runic Power Dump):|r Cast |cff66ccffRune Strike|r whenever above 60 Runic Power (or whenever runes are recharging) to trigger |cffcc88ffRunic Corruption|r.
• |cffffd1005. Soul Reaper (<35% Boss HP):|r Use |cff66ccffSoul Reaper|r on cooldown below 35% HP for huge Vengeance-scaled execute damage + +50% Haste when target dies.]=],

[4] = [=[|cffffd100AOE & MULTI-TARGET TANKING (2+ TARGETS)|r

• |cffffd1002-3 Targets (Cleave):|r
   -> Apply diseases via |cff66ccffOutbreak|r -> |cff66ccffBlood Boil|r (spreads diseases automatically with |cffcc88ffRoiling Blood|r).
   -> Drop |cff66ccffDeath and Decay|r on cooldown (especially on free |cffcc88ffCrimson Scourge|r procs!).
   -> Use |cff66ccffHeart Strike|r on Blood Runes (hits 3 targets) and |cff66ccffDeath Strike|r on Frost/Unholy/Death Runes for continuous |cffcc88ffBlood Shield|r.

• |cffffd1004+ Targets (Heavy AoE Waves — Galakras, Spoils, Garrosh):|r
   -> Group mobs tightly with |cff66ccffGorefiend's Grasp|r -> stun with |cff66ccffRemorseless Winter|r.
   -> Drop |cff66ccffDeath and Decay|r -> spam |cff66ccffBlood Boil|r using Blood + Death Runes (with high Vengeance, Blood Boil deals massive AoE threat and refreshes diseases!).
   -> Keep 1 pair of Frost/Unholy Runes ready for emergency |cff66ccffDeath Strike|r heals whenever your HP drops.]=],

[5] = [=[|cffffd100DEFENSIVE COOLDOWNS, PROCS & MACROS (MoP 5.4.8)|r

|cffffd100DEFENSIVE COOLDOWN ROTATION|r
• |cff66ccffBone Shield (1-min CD):|r Keep up on cooldown (20% flat damage reduction for 6 charges — pop pre-pull and every minute).
• |cff66ccffVampiric Blood (1-min CD):|r Pair with |cff66ccffGlyph of Vampiric Blood|r (+40% healing received for 10 sec) right before big tank hits or before chaining 2x |cff66ccffDeath Strike|r.
• |cff66ccffAnti-Magic Shell (45-sec CD):|r Pop before every magic tank buster or raid magic burst — absorbs huge damage and floods you with Runic Power!
• |cff66ccffRune Tap (30-sec CD):|r Instant 10% max HP heal for 1 Blood Rune (or free via |cffcc88ffWill of the Necropolis|r when dropping below 30% HP!).
• |cff66ccffIcebound Fortitude (3-min CD):|r Major 50% damage reduction + stun immunity for 12 sec — save for lethal boss phases (Garrosh Empowered Whirling, Malkorok Blood Rage).
• |cff66ccffDancing Rune Weapon (1.5-min CD):|r +20% Parry for 12 sec + doubles disease/melee damage and threat; also generates double Blood Shield if used before Death Strike.
• |cff66ccffRaise Dead + Death Pact (2-min CD):|r Emergency 50% max HP instant heal when |cffcc88ffPurgatory|r triggers!

|cffffd100KEY PROCS TO TRACK|r
• |cffcc88ffScent of Blood (Up to 5 Stacks):|r Auto-attacks/dodges/parries stack up to 5x (+20% Death Strike healing & +10 Runic Power per stack) — try to cast Death Strike at 4-5 stacks when safe!
• |cffcc88ffCrimson Scourge:|r Free |cff66ccffBlood Boil|r or |cff66ccffDeath and Decay|r — always spend immediately.
• |cffcc88ffWill of the Necropolis:|r Dropping below 30% HP grants 25% damage reduction for 8 sec and resets |cff66ccffRune Tap|r for free.

|cffffd100RECOMMENDED MACROS|r
• |cffffd1001. Emergency Ghoul + Death Pact Macro (1-Button 50% Heal):|r
#showtooltip Death Pact
/cast [nopet] Raise Dead
/cast Death Pact

• |cffffd1002. Vampiric Blood + Death Strike Burst Heal:|r
#showtooltip Vampiric Blood
/cast Vampiric Blood
/cast Death Strike

• |cffffd1003. Cursor Death and Decay:|r
#showtooltip Death and Decay
/cast [@cursor] Death and Decay

• |cffffd1004. Mouseover Death Grip:|r
#showtooltip Death Grip
/cast [@mouseover,harm,nodead] Death Grip
]=],

[6] = [=[|cffffd100BIS GEAR LIST — BLOOD DEATH KNIGHT (5.4.8)|r
• |cffffd100Head:|r |cffa335eeFaceguard of Cyclopean Dread|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeChoker of the Final Word|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Shoulders:|r |cffa335eeShoulderguards of Cyclopean Dread|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Qian-Ying, Fortitude of Niuzao|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeEarthbreaker's Steaming Chestplate|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Wrists:|r |cffa335eeBlood Rage Bracers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Hands:|r |cffa335eeHandguards of Cyclopean Dread|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeUntarnishable Greatbelt|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Legs:|r |cffa335eeLegguards of Cyclopean Dread|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Paragons)|r
• |cffffd100Feet:|r |cffa335eeTreads of Unchained Hate|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Ring 1:|r |cffa335eeGalakrond Control Band|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Ring 2:|r |cffa335eeAsgorathian Blood Seal|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Trinket 1:|r |cffa335eeSkeer's Bloodsoaked Talisman|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r
• |cffffd100Trinket 2:|r |cffa335eeCurse of Hubris|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Weapon:|r |cffa335eeHellscream's Decapitator|r |cffff8000[582 Heroic Heirloom]|r |cffaaaaaa(Garrosh)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Trinkets:|r

   |cff66ccff»|r |cffa335eeRook's Unlucky Talisman|r |cffff8000[572 -> 588]|r — best all-around defensive trinket.
   |cff66ccff»|r |cffa335eeVial of Living Corruption|r |cffff8000[572 -> 588]|r — best cooldown reduction trinket.
   |cff66ccff»|r |cffa335eeThok's Tail Tip|r |cffff8000[566 -> 582]|r — viable alternative for more DPS.

• |cffffd100Weapons:|r

   |cff66ccff»|r |cffa335eeGar'tok, Strength of the Faithful|r |cffff8000[572 -> 588]|r — best overall 2H weapon.
   |cff66ccff»|r |cffa335eeBritomart's Jagged Pike|r |cffff8000[566 -> 582]|r — best co-BIS 2H weapon.
   |cff66ccff»|r |cffa335eeXal'atoh, Desecrated Image of Gorehowl|r |cffff8000[566 -> 582]|r — strong alternative if Expertise is already capped.

• |cffffd100Tier Sets & Off-Pieces:|r Drop Tier 15 immediately for higher ilvl; aim for 4-piece Tier 16 with these off-sets:

   |cff66ccff»|r |cffa335eeEarthbreaker's Steaming Chestplate|r |cffff8000[572 -> 588]|r — off-set for Avoidance setup.
   |cff66ccff»|r |cffa335eeLegplates of Unthinking Strife|r |cffff8000[566 -> 582]|r — off-set for Mastery build.
   |cff66ccff»|r |cffa335eeLegplates of Willful Doom|r |cffff8000[572 -> 588]|r — alternative off-set for Mastery build.

|cffffd1002. WEAPON CHOICE|r
• Only Two-Handed Axes, Two-Handed Swords, or Two-Handed Maces with Strength as primary stat are viable.

• |cffffd100Offensive / DPS Tank Setup (WowSims P5):|r

   |cff66ccff»|r |cffff8000Gong-Lu, Strength of Xuen|r |cffff8000[600 -> 616 4/4 Leg]|r — DPS Cloak swap (Wrathion).
   |cff66ccff»|r |cffa335eeHelm of the Night Watchman|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeBlackfuse's Blasting Cord|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eePauldrons of Violent Eruption|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeChestplate of Congealed Corrosion|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeWall-Borer Bracers|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeTar-Coated Gauntlets|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eePoisonbinder Girth|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeGreaves of Cyclopean Dread|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeGreaves of Sublime Superiority|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeSorrowpath Signet|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeThok's Tail Tip|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.]=],
}

TG.TwinStarGuides["DEATHKNIGHT_Frost"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff00ff88Dual-Wield Masterfrost (#1 SoO Overall):|r
|cffff4444Strength|r > |cff00ff88Hit (7.50% / 2,550)|r = |cff00ff88Expertise (7.50% / 2,550)|r > |cffcc88ffMastery (Frozen Heart)|r > |cffff9933Haste|r > |cffccccccCritical Strike|r

|cff66ccff2H Obliterate Frost (Alternative Pure ST):|r
|cffff4444Strength|r > |cff00ff88Hit (7.50% / 2,550)|r = |cff00ff88Expertise (7.50% / 2,550)|r > |cffff9933Haste|r > |cffccccccCritical Strike|r > |cffcc88ffMastery (Frozen Heart)|r
• |cff66ccffWhy Dual-Wield Mastery Beats 2H in Siege of Orgrimmar?|r In 572 WF gear, Dual-Wield Frost spams |cff66ccffHowling Blast|r and |cff66ccffFrost Strike|r — both scale directly with Mastery: Frozen Heart (+75%+ Frost damage!) and dominate every cleave/add fight in SoO!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Critical Strike into Hit (7.50% / 2,550; 2,210 Draenei) and Expertise (7.50% / 2,550; 2,210 Orc w/ Axe or Human w/ Sword/Mace), then stack Mastery -> Haste (for DW) or Haste -> Crit (for 2H)!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Capacitive Primal Diamond (Legendary DPS) / Reverberating Primal Diamond
• |cffff4444Red:|r Fierce Vermilion Onyx (+80 Str / +160 Haste) or Inscribed Vermilion Onyx (+80 Str / +160 Crit) or Bold Primordial Ruby (+160 Str)
• |cffffd100Yellow:|r Fractured Sun's Radiance (+320 Mastery — #1 for DW Masterfrost!) or Quick Sun's Radiance (+320 Haste — #1 for 2H Frost)
• |cff4488ffBlue:|r Sensei's Wild Jade (+160 Mastery / +160 Hit) or Etched Imperial Amethyst (+80 Str / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Tiger Fang | Cloak: +180 Crit | Chest: +80 Stats | Bracers: +180 Str | Gloves: +170 Str | Legs: Angerhide Leg Armor | Boots: Pandaren's Step (+140 Mastery + Run Speed) | Runeforging: DW = MH Razorice + OH Fallen Crusader | 2H = Rune of the Fallen Crusader
• |cff00ff88Consumables:|r Flask of Winter's Bite (+1,000 Str) | Black Pepper Ribs and Shrimp (+300 Str) | Potion of Mogu Power (+4,000 Str)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Str every 1m — aligns with Pillar of Frost!) + |cffffd100Blacksmithing|r (+2 sockets = +640 Mastery/Haste)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Orc|r (Blood Fury +4,514 AP + +1% Axe Expertise w/ Malkorok's Skullcleaver — #1 Frost DPS!) / |cff00ff88Troll|r (Berserking +20% Haste) | Alliance: |cff00ff88Human|r (+1% Sword/Mace Exp w/ Xifeng) / |cff00ff88Worgen|r (+1% Crit)]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 56 – Tier 90)|r
• |cffffd100T56:|r |cff66ccffPlague Leech|r [25s CD — consume diseases right before Blood Plague expires for free Death Runes — #1 DPS!] or |cff66ccffUnholy Blight|r [90s CD instant AoE disease spread — avoid Roiling Blood since Frost never casts Blood Boil!]
• |cffffd100T57:|r |cff66ccffAnti-Magic Zone|r [40% raid-wide DR bubble for 3s, 2m CD — #1 raid utility!] or |cff66ccffLichborne|r (Fear break + emergency self-heal) / |cff66ccffPurgatory|r (3m CD cheat-death)
• |cffffd100T58:|r |cff66ccffDeath's Advance|r [+10% passive speed + 30% sprint for 6s on 30s CD — #1 default!] or |cff66ccffAsphyxiate|r (30s CD 5s stun/silence)
• |cffffd100T60:|r |cff66ccffDeath Pact|r [50% max HP instant heal at zero rune/RP cost, 2m CD — zero DPS loss!]
• |cffffd100T75:|r |cff66ccffBlood Tap|r [#1 DPS for both Dual-Wield & 2H — manually convert 5 Blood Charges into Death Runes off-GCD!] or |cff66ccffRunic Empowerment|r [Simpler passive alternative — never take Runic Corruption]
• |cffffd100T90:|r |cff66ccffGorefiend's Grasp|r [20-yd AoE mass-grip on 1m CD — great for grouping adds in SoO!] or |cff66ccffRemorseless Winter|r (AoE stun for add waves)

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Regenerative Magic|r (Reduces AMS CD by up to 50% when not fully broken — more Runic Power generation!)
• |cff66ccffGlyph of Anti-Magic Shell|r (Increases AMS magic absorption from 75% to 100% — converts magic hits into free Runic Power!)
• |cff66ccffGlyph of Loud Horn|r (+10 Runic Power from Horn of Winter, doubles CD — small DPS gain) / |cff66ccffGlyph of Shifting Presences|r (Keep 70% RP when swapping Presences) / |cff66ccffGlyph of Icebound Fortitude|r
• |cff00ff88Minor Glyphs:|r |cff66ccffGlyph of Tranquil Grip|r (Death Grip no longer taunts!) + |cff66ccffGlyph of Army of the Dead|r (Ghouls do not taunt adds!)]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (MoP 5.4.8 — Pre-Pull Army + Pillar + Raise Dead!)|r
1. |cff888888T-6s:|r Activate |cff66ccffFrost Presence|r + |cff66ccffHorn of Winter|r -> channel |cff66ccffArmy of the Dead|r pre-pull (zero combat GCDs wasted!).
2. |cff888888T-1s:|r Pop |cff00ff88Potion of Mogu Power|r (+4,000 Str) -> cast |cff66ccffOutbreak|r -> pop |cff66ccffPillar of Frost|r (+20% Str) + |cff66ccffRaise Dead|r (Ghoul snapshots opener procs & potion!).
3. |cff00ff88Pull Burst:|r Execute your Dual-Wield or 2H priority below -> press |cff66ccffEmpower Rune Weapon|r as soon as all runes are depleted and Runic Power is low!

|cffffd100DUAL-WIELDING (MASTERFROST) PRIORITY — #1 OVERALL & CLEAVE|r
|cffffd1001.|r Cast |cff66ccffFrost Strike|r when at 89+ Runic Power OR whenever |cffcc88ffKilling Machine|r procs (in DW, spend Killing Machine on Frost Strike, NOT Obliterate!).
|cffffd1002.|r Cast |cff66ccffHowling Blast|r whenever both Death Runes or both Frost Runes are active.
|cffffd1003.|r Cast |cff66ccffSoul Reaper|r on cooldown when target is at or below 35% HP (or ~5s before it hits 35%!).
|cffffd1004.|r Keep |cffcc88ffFrost Fever|r (|cff66ccffHowling Blast|r) & |cffcc88ffBlood Plague|r (|cff66ccffPlague Strike|r — use an Unholy Rune, NOT a Death Rune!) up 100%; cast |cff66ccffPlague Leech|r right before Blood Plague expires!
|cffffd1005.|r Cast |cff66ccffHowling Blast|r on |cffcc88ffRime|r procs -> cast |cff66ccffObliterate|r when 1 Unholy Rune is active (with |cff66ccffBlood Tap|r) -> |cff66ccffHowling Blast|r -> |cff66ccffFrost Strike|r at 40+ RP -> filler |cff66ccffHorn of Winter|r.

|cffffd100TWO-HANDED (2H OBLITERATE) ALTERNATIVE PRIORITY|r
• Keep diseases up (|cff66ccffOutbreak|r / |cff66ccffPlague Strike|r / |cff66ccffHowling Blast|r — +25% Obliterate damage!) -> |cff66ccffSoul Reaper|r (<35% HP) -> |cff66ccffHowling Blast|r (|cffcc88ffRime|r procs only) -> |cff66ccffObliterate|r (always spend |cffcc88ffKilling Machine|r on Obliterate!) -> |cff66ccffFrost Strike|r -> |cff66ccffHorn of Winter|r.]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (Same for Dual-Wield & 2H!)|r

|cffffd1001.|r |cff00ff88Howling Blast Spam:|r Cast |cff66ccffHowling Blast|r on every available Frost and Death Rune (cleaves 10-yd radius with zero target cap!).
|cffffd1002.|r |cff00ff88Unholy Runes & Disease Spread:|r Drop |cff66ccffDeath and Decay|r (or cast |cff66ccffPlague Strike|r when DnD is on CD) ONLY when both Unholy Runes are active. Spread |cffcc88ffBlood Plague|r via |cff66ccffPestilence|r or |cff66ccffUnholy Blight|r if enemies will live at least `30 / number_of_adds` seconds (e.g., 10s+ for 3 adds)!
|cffffd1003.|r |cff00ff88Runic Power Dump:|r Cast |cff66ccffFrost Strike|r to avoid capping Runic Power and generate |cffcc88ffBlood Charges|r for more Howling Blasts -> filler |cff66ccffHorn of Winter|r.]=],
[5] = [=[|cffffd100COOLDOWNS, ANTI-MAGIC SHELL RP CHEESE & RAID UTILITY|r
• |cffffd100Pillar of Frost (1m CD):|r +20% Strength & knockback immunity for 20s — use on cooldown paired with on-use trinkets / Synapse Springs!
• |cffffd100Raise Dead (2m CD) & Army of the Dead (10m CD):|r Summon Ghoul (1m duration) on cooldown stacked with |cff66ccffPillar of Frost|r & Bloodlust/Heroism; cast |cff66ccffArmy of the Dead|r pre-pull (-6s) or during boss downtime.
• |cffffd100Empower Rune Weapon (5m CD):|r Refreshes all 6 runes + grants 30 Runic Power — press when all runes are depleted and RP is low!
• |cffffd100Anti-Magic Shell DPS Trick:|r Time |cff66ccffAnti-Magic Shell|r (with |cff66ccffGlyph of Anti-Magic Shell|r + |cff66ccffGlyph of Regenerative Magic|r) right before predictable raid magic damage to generate massive bonus Runic Power for extra |cff66ccffFrost Strikes|r!
• |cffffd100Raid Utility:|r |cff66ccffAnti-Magic Zone|r (40% raid magic DR), |cff66ccffRaise Ally|r (instant combat res), |cff66ccffGorefiend's Grasp|r, |cff66ccffDeath Grip|r, |cff66ccffMind Freeze|r, |cff66ccffDark Simulacrum|r, and |cff66ccffHorn of Winter|r (+10% AP).
|cffffd100RECOMMENDED FROST DK MACROS|r

• |cffffd1001. Mouseover Raise Ally (Battle Rez):|r
|cff66ccff#showtooltip Raise Ally|r
|cff66ccff/cast [@mouseover,help][@target] Raise Ally|r
|cffccccccCasts Raise Ally on your mouseover target if friendly, otherwise on your current target.|r

• |cffffd1002. Pillar of Frost + Raise Dead Burst:|r
|cff66ccff#showtooltip Pillar of Frost|r
|cff66ccff/cast Pillar of Frost|r
|cff66ccff/use 10|r
|cff66ccff/cast Raise Dead|r
|cffccccccPillar of Frost and Synapse Springs are off-GCD so your Ghoul immediately snapshots +20% Strength.|r

• |cffffd1003. Frost Strike + Blood Tap:|r
|cff66ccff#showtooltip Frost Strike|r
|cff66ccff/cast Blood Tap|r
|cff66ccff/cast Frost Strike|r
|cffccccccAutomatically converts Blood Charges into Death Runes without overcapping.|r

• |cffffd1004. Stopcasting Mind Freeze:|r
|cff66ccff#showtooltip Mind Freeze|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,exists][@target] Mind Freeze|r
|cffccccccInterrupts your focus target if set, otherwise your current target.|r]=],
[6] = [=[|cffffd100BIS GEAR LIST — FROST DEATH KNIGHT (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHelmet of Cyclopean Dread|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeMalkorok's Tainted Dog Tags|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Shoulders:|r |cffa335eePauldrons of Cyclopean Dread|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Gong-Lu, Strength of Xuen|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeBreastplate of Cyclopean Dread|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeBracers of Blind Hatred|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Norushen)|r
• |cffffd100Hands:|r |cffa335eeGauntlets of Cyclopean Dread|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeAshen Wall Girdle|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Legs:|r |cffa335eeLegplates of Willful Doom|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Feet:|r |cffa335eeMalkorok's Giant Stompers|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Ring 1:|r |cffa335eeDevilfang Band|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Ring 2:|r |cffa335eeBloodclaw Band|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Trinket 1:|r |cffa335eeSkeer's Bloodsoaked Talisman|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Paragons)|r
• |cffffd100Trinket 2:|r |cffa335eeThok's Tail Tip|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Main Hand:|r |cffa335eeSiegecrafter's Forge Hammer|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Off-Hand:|r |cffa335eeSiegecrafter's Forge Hammer|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Trinkets:|r

   |cff66ccff»|r |cffa335eeThok's Tail Tip|r |cffff8000[566 -> 582]|r — #1 overall DPS trinket.
   |cff66ccff»|r |cffa335eeEvil Eye of Galakras|r |cffff8000[572 -> 588]|r — close #2; strong DPS + faster personal CDs.
   |cff66ccff»|r |cffa335eeSkeer's Bloodsoaked Talisman|r |cffff8000[566 -> 582]|r — viable alternative if top two haven't dropped.
   |cff66ccff»|r |cffa335eeFusion-Fire Core|r |cffff8000[572 -> 588]|r — best for heavy cleave (Spoils, Galakras), weak on single-target.

• |cffffd100Weapons (Item Level First):|r

   |cff66ccff»|r |cffa335eeMalkorok's Skullcleaver|r |cffff8000[572 -> 588]|r — top 1H Warforged Axe with Hit/Crit (x2 for Dual-Wield).
   |cff66ccff»|r |cffa335eeHellscream's Doomblade|r |cffff8000[582 Heroic Heirloom]|r — top 1H Heirloom (x2 for Dual-Wield).
   |cff66ccff»|r |cffa335eeGreatsword of Pride's Fall|r |cffff8000[572 -> 588]|r — top 2H with Critical Strike.
   |cff66ccff»|r |cffa335eeXal'atoh, Desecrated Image of Gorehowl|r |cffff8000[566 -> 582]|r — strong 2H alternative.
   |cff66ccff»|r |cffa335eeHellscream's Decapitator|r |cffff8000[582 Heroic Heirloom]|r — top 2H Heirloom.

• |cffffd100Tier Sets & Off-Piece:|r Drop Tier 15 immediately for higher ilvl; both Tier 16 bonuses (~2% DPS each) are high priority with WF Legs off-set:

   |cff66ccff»|r |cffa335eeLegplates of Willful Doom|r |cffff8000[572 -> 588]|r — ideal Tier 16 off-set piece.

• |cffffd1002H Obliterate Alternative (WowSims P5):|r

   |cff66ccff»|r |cffa335eeHelm of the Night Watchman|r |cffff8000[566 -> 582 4/4 HC]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeWall-Borer Bracers|r |cffff8000[566 -> 582 4/4 HC]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eePoisonbinder Girth|r |cffff8000[566 -> 582 4/4 HC]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeGreaves of Cyclopean Dread|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeWolf-Rider Spurs|r |cffff8000[566 -> 582 4/4 HC]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeSeal of the Forgotten Kings|r |cffff8000[566 -> 582 4/4 HC]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeAsgorathian Blood Seal|r |cffff8000[566 -> 582 4/4 HC]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeGreatsword of Pride's Fall|r |cffff8000[566 -> 582 4/4 HC]|r — WowSims P5 alternative swap.]=],
}

TG.TwinStarGuides["DEATHKNIGHT_Unholy"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cffff4444Strength|r > |cff00ff88Hit (7.50% / 2,550)|r = |cff00ff88Expertise (7.50% / 2,550)|r > |cffccccccCritical Strike|r > |cffcc88ffMastery (Dreadblade)|r > |cffff9933Haste|r
• |cff66ccffWhy Critical Strike > Mastery > Haste in 5.4.8 SoO?|r With |cffa335eeEvil Eye of Galakras|r + |cffa335eeThok's Tail Tip|r + 4-Set Tier 16, Critical Strike amplifies |cff66ccffScourge Strike|r, |cff66ccffDeath Coil|r, |cff66ccffSoul Reaper|r, and |cff66ccffSummon Gargoyle|r — while Mastery: Dreadblade boosts ALL Shadow damage (|cff66ccffBlood Plague|r, |cff66ccffDeath and Decay|r, |cff66ccffSoul Reaper|r, and Scourge Strike's Shadow portion)!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Haste into Hit (7.50% / 2,550 rating; 2,210 Draenei) and Expertise (7.50% / 2,550 rating; 2,210 Orc w/ Axe or Human w/ Sword/Mace), then stack Critical Strike -> Mastery!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Capacitive Primal Diamond (Legendary DPS) / Reverberating Primal Diamond
• |cffff4444Red:|r Inscribed Vermilion Onyx (+80 Str / +160 Crit) or Bold Primordial Ruby (+160 Str)
• |cffffd100Yellow:|r Smooth Sun's Radiance (+320 Crit) or Inscribed Vermilion Onyx (+80 Str / +160 Crit)
• |cff4488ffBlue:|r Piercing Wild Jade (+160 Crit / +160 Hit) or Etched Imperial Amethyst (+80 Str / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Tiger Fang | Cloak: +180 Crit | Chest: +80 Stats | Bracers: +180 Str | Gloves: +170 Str | Legs: Angerhide Leg Armor | Boots: Pandaren's Step (+140 Mastery + Run Speed) | 2H Runeforge: Rune of the Fallen Crusader
• |cff00ff88Consumables:|r Flask of Winter's Bite (+1,000 Str) | Black Pepper Ribs and Shrimp (+300 Str) | Potion of Mogu Power (+4,000 Str)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Str every 1m — snapshots Diseases & Summon Gargoyle!) + |cffffd100Blacksmithing|r (+2 sockets = +640 Crit)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Orc|r (Blood Fury +4,514 AP + +2% Ghoul/Gargoyle Pet Damage + +1% Axe Expertise w/ Xal'atoh — #1 Unholy DPS!) / |cff00ff88Troll|r (Berserking +20% Haste) | Alliance: |cff00ff88Worgen|r (+1% Crit — #1 Alliance Unholy!)]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 56 – Tier 90)|r
• |cffffd100T56:|r |cff66ccffPlague Leech|r [25s CD — highest pure ST DPS, activates 1 Blood + 1 Frost Death Rune!] or |cff66ccffRoiling Blood|r [Blood Boil spreads diseases automatically — #1 for frequent add waves in SoO!] / |cff66ccffUnholy Blight|r (90s CD instant AoE spread)
• |cffffd100T57:|r |cff66ccffAnti-Magic Zone|r [40% raid-wide DR bubble for 3s, 2m CD — #1 raid utility!] or |cff66ccffLichborne|r (Fear break + self-heal) / |cff66ccffPurgatory|r (3m CD cheat-death)
• |cffffd100T58:|r |cff66ccffDeath's Advance|r [+10% passive speed + 30% sprint for 6s on 30s CD — #1 default!] or |cff66ccffAsphyxiate|r (30s CD 5s stun/silence)
• |cffffd100T60:|r |cff66ccffDeath Pact|r [50% max HP instant heal at zero rune/RP cost, 2m CD — zero DPS loss!]
• |cffffd100T75:|r |cff66ccffBlood Tap|r [#1 DPS if managed properly — convert 5 Blood Charges into Death Runes off-GCD!] or |cff66ccffRunic Corruption|r / |cff66ccffRunic Empowerment|r [Very close passive alternatives]
• |cffffd100T90:|r |cff66ccffGorefiend's Grasp|r [20-yd AoE mass-grip on 1m CD — great for grouping adds in SoO!] or |cff66ccffRemorseless Winter|r (AoE stun for add waves)

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Regenerative Magic|r (Reduces AMS CD by up to 50% when not fully broken — more Runic Power!)
• |cff66ccffGlyph of Anti-Magic Shell|r (Increases AMS magic absorption from 75% to 100% — converts magic hits into free Runic Power!)
• |cff66ccffGlyph of Festering Blood|r (Blood Boil deals full disease-boosted damage even without diseases — huge on short-lived add waves!)
• |cff66ccffGlyph of Pestilence|r (+5 yd Roiling Blood spread radius) / |cff66ccffGlyph of Unholy Frenzy|r (Removes self-damage) / |cff66ccffGlyph of Loud Horn|r
• |cff00ff88Minor Glyphs:|r |cff66ccffGlyph of Tranquil Grip|r (Death Grip no longer taunts!) + |cff66ccffGlyph of Army of the Dead|r (Ghouls do not taunt adds!)]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (MoP 5.4.8 — Pre-Pull Army + Gargoyle + Festerblight!)|r
1. |cff888888T-6s:|r Activate |cff66ccffUnholy Presence|r + |cff66ccffHorn of Winter|r -> channel |cff66ccffArmy of the Dead|r pre-pull (zero combat GCDs wasted!).
2. |cff888888T-1s:|r Pop |cff00ff88Potion of Mogu Power|r (+4,000 Str) -> cast |cff66ccffOutbreak|r -> pop |cff66ccffUnholy Frenzy|r + |cff66ccffSummon Gargoyle|r (Gargoyle scales with Spell Haste — pair with Bloodlust/Heroism!).
3. |cff00ff88Festerblight Snapshot (+6% ST DPS):|r Once |cffcc88ffRune of the Fallen Crusader|r + trinkets + potion are all up, reapply/extend your super-charged diseases with |cff66ccffOutbreak|r & |cff66ccffFestering Strike|r (even using Death Runes!) to keep those snapshot diseases ticking for the entire fight!

|cffffd100SINGLE-TARGET PRIORITY (Unholy Presence — Dark Transformation & 4T16)|r
|cffffd1001.|r Keep |cffcc88ffFrost Fever|r & |cffcc88ffBlood Plague|r at 100% uptime (apply via |cff66ccffOutbreak|r / |cff66ccffPlague Strike|r, extend via |cff66ccffFestering Strike|r — each disease boosts Scourge Strike by +18%!).
|cffffd1002.|r Cast |cff66ccffSoul Reaper|r on cooldown at or below 35% HP (or ~5s before the target hits 35%!).
|cffffd1003.|r Cast |cff66ccffDark Transformation|r on cooldown (at 5 stacks of Shadow Infusion on your Ghoul).
|cffffd1004.|r Cast |cff66ccffDeath Coil|r if |cffcc88ffDark Transformation|r is NOT active (with |cff00ff884-Set Tier 16|r, Death Coil also extends active Dark Transformation by +2s per cast!).
|cffffd1005.|r Cast |cff66ccffScourge Strike|r (<90 RP) -> |cff66ccffFestering Strike|r (<90 RP) -> |cff66ccffDeath Coil|r at 90+ RP or on |cffcc88ffSudden Doom|r procs -> |cff66ccffScourge Strike|r -> |cff66ccffFestering Strike|r -> |cff66ccffHorn of Winter|r -> |cff66ccffDeath Coil|r.]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (Short Burst vs. Sustained AoE!)|r

|cffffd1001.|r |cff00ff88Spread Diseases:|r Apply diseases and spread them via |cff66ccffBlood Boil|r (with |cffcc88ffRoiling Blood|r) or |cff66ccffPestilence|r / |cff66ccffUnholy Blight|r.
|cffffd1002.|r |cff00ff88Short-Duration AoE (Fast-Dying Adds):|r Pop |cff66ccffDark Transformation|r -> drop |cff66ccffDeath and Decay|r -> cast |cff66ccffBlood Boil|r -> |cff66ccffScourge Strike|r -> spend |cffcc88ffSudden Doom|r / high RP on |cff66ccffDeath Coil|r -> filler |cff66ccffIcy Touch|r.
|cffffd1003.|r |cff00ff88Sustained AoE (Long-Living Packs):|r Drop |cff66ccffDeath and Decay|r -> cast |cff66ccffFestering Strike|r to convert all Blood & Frost runes into Death Runes -> spam |cff66ccffBlood Boil|r on all Death Runes -> spend leftover Unholy runes on |cff66ccffScourge Strike|r!]=],
[5] = [=[|cffffd100COOLDOWNS, GARGOYLE SCALING & RAID UTILITY|r
• |cffffd100Summon Gargoyle (3m CD):|r Free of rune/RP cost! Scales with Spell Haste (Bloodlust/Time Warp) & snapshots Attack Power — use on cooldown and align with Heroism/Bloodlust!
• |cffffd100Unholy Frenzy (3m CD):|r +20% melee/ranged Haste for 30s (zero self-damage w/ Glyph) — use on cooldown (does NOT buff Gargoyle, and stacks cleanly with Bloodlust!).
• |cffffd100Empower Rune Weapon (5m CD) & Army of the Dead (10m CD):|r Use |cff66ccffEmpower Rune Weapon|r when all runes are depleted & RP is low; cast |cff66ccffArmy of the Dead|r pre-pull (-6s) or during boss downtime.
• |cffffd100Anti-Magic Shell RP Trick:|r Time |cff66ccffAnti-Magic Shell|r before predictable magic hits for massive bonus Runic Power to feed extra |cff66ccffDeath Coils|r.
• |cffffd100Raid Utility:|r |cff66ccffAnti-Magic Zone|r (40% raid magic DR), |cff66ccffRaise Ally|r (instant combat res), |cff66ccffGorefiend's Grasp|r, |cff66ccffDeath Grip|r, |cff66ccffMind Freeze|r, |cff66ccffDark Simulacrum|r, |cff66ccffEbon Plaguebringer|r (+4% physical damage taken), and |cff66ccffHorn of Winter|r (+10% AP).
|cffffd100RECOMMENDED UNHOLY DK MACROS|r

• |cffffd1001. Mouseover Raise Ally (Battle Rez):|r
|cff66ccff#showtooltip Raise Ally|r
|cff66ccff/cast [@mouseover,help][@target] Raise Ally|r
|cffccccccBattle-rezzes a dead raid member on mouseover without dropping your boss target.|r

• |cffffd1002. Death Coil + Blood Tap:|r
|cff66ccff#showtooltip Death Coil|r
|cff66ccff/cast Death Coil|r
|cff66ccff/cast Blood Tap|r
|cffccccccAutomatically spends Blood Charges on every Death Coil without overcapping.|r

• |cffffd1003. Death Coil + Ctrl Ghoul Heal:|r
|cff66ccff#showtooltip Death Coil|r
|cff66ccff/cast [mod:ctrl,@pet][] Death Coil|r
|cffccccccCasts Death Coil on your target normally, or heals your Ghoul when holding Ctrl.|r

• |cffffd1004. Focus / Target Mind Freeze:|r
|cff66ccff#showtooltip Mind Freeze|r
|cff66ccff/cast [@focus,exists][@target] Mind Freeze|r
|cffccccccInterrupts your focus target or current target off-GCD.|r]=],
[6] = [=[|cffffd100BIS GEAR LIST — UNHOLY DEATH KNIGHT (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHelmet of Cyclopean Dread|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeMalkorok's Tainted Dog Tags|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Shoulders:|r |cffa335eePauldrons of Cyclopean Dread|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Gong-Lu, Strength of Xuen|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeBreastplate of Cyclopean Dread|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeBracers of Blind Hatred|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Norushen)|r
• |cffffd100Hands:|r |cffa335eeGauntlets of Cyclopean Dread|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeDemolisher's Reinforced Belt|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Legs:|r |cffa335eeLegplates of Willful Doom|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Feet:|r |cffa335eeWolf-Rider Spurs|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Ring 1:|r |cffa335eeSeal of the Forgotten Kings|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Ring 2:|r |cffa335eeBloodclaw Band|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Trinket 1:|r |cffa335eeThok's Tail Tip|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Trinket 2:|r |cffa335eeEvil Eye of Galakras|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Galakras)|r
• |cffffd100Weapon:|r |cffa335eeXal'atoh, Desecrated Image of Gorehowl|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Garrosh)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Trinkets:|r

   |cff66ccff»|r |cffa335eeThok's Tail Tip|r |cffff8000[566 -> 582]|r — #1 overall DPS trinket.
   |cff66ccff»|r |cffa335eeEvil Eye of Galakras|r |cffff8000[572 -> 588]|r — close #2; strong DPS + faster personal CDs.
   |cff66ccff»|r |cffa335eeSkeer's Bloodsoaked Talisman|r |cffff8000[566 -> 582]|r — viable alternative if top two haven't dropped.
   |cff66ccff»|r |cffa335eeFusion-Fire Core|r |cffff8000[572 -> 588]|r — best for heavy cleave (Spoils, Galakras), weak on single-target.

• |cffffd100Weapons (Item Level First — Stat Weights Very Close):|r

   |cff66ccff»|r |cffa335eeGreatsword of Pride's Fall|r |cffff8000[572 -> 588]|r — top 2H Warforged sword.
   |cff66ccff»|r |cffa335eeGar'tok, Strength of the Faithful|r |cffff8000[572 -> 588]|r — top 2H Warforged mace.
   |cff66ccff»|r |cffa335eeXal'atoh, Desecrated Image of Gorehowl|r |cffff8000[566 -> 582]|r — top 2H axe.
   |cff66ccff»|r |cffa335eeHellscream's Decapitator|r |cffff8000[582 Heroic Heirloom]|r — top 2H Heirloom.

• |cffffd100Tier 16 Set Bonuses & Off-Pieces:|r Bonuses are weak (<1% DPS), so eventually drop 4-piece for 2-piece + these Warforged off-sets:

   |cff66ccff»|r |cffa335eeDarkfallen Shoulderplates|r |cffff8000[572 -> 588]|r — ideal Warforged Shoulders off-set.
   |cff66ccff»|r |cffa335eeBreastplate of Shamanic Mirrors|r |cffff8000[572 -> 588]|r — ideal Warforged Chest off-set.
   |cff66ccff»|r |cffa335eeLegplates of Willful Doom|r |cffff8000[572 -> 588]|r — ideal Warforged Legs off-set.]=],
}

TG.TwinStarGuides["DRUID_Balance"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff66ccffIntellect|r > |cff00ff88Hit / Spirit (15.00% / 5,100)|r > |cffccccccCritical Strike|r > |cffff9933Haste (to Breakpoint)|r > |cffcc88ffMastery (Total Eclipse)|r > |cffff9933Haste|r
• |cff66ccffBalance of Power Passive:|r Every point of Spirit on Leather healer gear converts 1:1 into Spell Hit rating (so Restoration Leather pieces with Spirit + Crit/Haste are equally BiS!).
• |cff66ccffWhy Critical Strike #1 Secondary Stat?|r Every Critical Strike from |cff66ccffMoonfire|r and |cff66ccffSunfire|r ticks triggers |cffcc88ffShooting Stars|r — resetting |cff66ccffStarsurge|r's cooldown and making it instant cast! In 572 WF gear with 40%+ Crit, Shooting Stars procs constantly!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Mastery into Hit/Spirit until 15.00% (5,100 rating; 4,760 for Draenei), reach your target Haste breakpoint (5,273 or 10,289), and dump everything else into Critical Strike!

|cffffd100HASTE BREAKPOINTS (MoP 5.4.8 — With 5% Raid Haste + Nature's Grace)|r
• |cff00ff885,273 Haste|r (Standard SoO Cap — +2 extra Moonfire & Sunfire ticks during Nature's Grace -> then stack Crit!)
• |cff00ff8810,289 Haste|r (High-Haste 25HC WF BiS Cap — +3 extra Moonfire & Sunfire ticks during Nature's Grace -> then stack Crit!)

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Sinister Primal Diamond (Legendary DPS) / Burning Primal Diamond
• |cffff4444Red:|r Potent Vermilion Onyx (+80 Int / +160 Crit) or Reckless Vermilion Onyx (+80 Int / +160 Haste) or Brilliant Primordial Ruby (+160 Int)
• |cffffd100Yellow:|r Smooth Sun's Radiance (+320 Crit) or Quick Sun's Radiance (+320 Haste — until 5,273 / 10,289 cap)
• |cff4488ffBlue:|r Piercing Wild Jade (+160 Crit / +160 Hit) or Purified Imperial Amethyst (+80 Int / +160 Spirit)

• |cff66ccffEnchants:|r Shoulders: Greater Crane Wing | Cloak: +180 Int | Chest: +80 Stats | Bracers: +180 Int | Gloves: +170 Haste (or +170 Mastery) | Legs: Greater Cerulean Spellthread | Boots: Pandaren's Step | Weapon: Jade Spirit | Off-Hand: +165 Int
• |cff00ff88Consumables:|r Flask of the Warm Sun (+1,000 Int) | Mogu Fish Stew (+300 Int) | Potion of the Jade Serpent (+4,000 Int)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Int every 1m — aligns with Celestial Alignment & Incarnation!) + |cffffd100Tailoring|r (Lightweave Embroidery +2,000 Int proc) or |cffffd100Blacksmithing|r (+2 sockets = +640 Crit)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Troll|r (Berserking +20% Haste — #1 Balance DPS!) / |cffccccccTauren|r (War Stomp) | Alliance: |cff00ff88Worgen|r (+1% Crit — #1 Alliance Balance!) / |cffccccccNight Elf|r (Shadowmeld)]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffFeline Swiftness|r [+15% passive movement speed — #1 default choice!] or |cff66ccffDisplacer Beast|r (20-yd blink + 50% sprint for 4s on 30s CD)
• |cffffd100T30:|r |cff66ccffYsera's Gift|r [Heals 5% max HP every 5s passively, or lowest raid member at full HP — #1 default!] or |cff66ccffRenewal|r (30% instant self-heal on 2m CD)
• |cffffd100T45:|r |cff66ccffTyphoon|r (cone knockback + 6s daze) | |cff66ccffMass Entanglement|r (AoE 20s root) | |cff66ccffFaerie Swarm|r (50% slow)
• |cffffd100T60:|r |cff66ccffIncarnation: Chosen of Elune|r [+25% Arcane & Nature damage for 30s, 3m CD — aligns with Celestial Alignment!] or |cff66ccffForce of Nature|r [3 Treant charges, 20s recharge — equal DPS overall, great on movement fights!]
• |cffffd100T75:|r |cff66ccffUrsol's Vortex|r (AoE pull-back zone) | |cff66ccffDisorienting Roar|r (3s AoE disorient) | |cff66ccffMighty Bash|r (5s single-target stun)
• |cffffd100T90:|r |cff66ccffHeart of the Wild|r [+6% passive Intellect & Stamina + 45s emergency Tranquility/off-healing — #1 raid choice!] or |cff66ccffDream of Cenarius|r [Healing Touch boosts next Eclipse by +25% — marginally higher DPS if played flawlessly]

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Stampede|r (Cast Stampeding Roar directly inside Moonkin Form without losing a GCD shifting!)
• |cff66ccffGlyph of Rebirth|r (Combat-resurrected allies return at 100% health instead of 60%!)
• |cff66ccffGlyph of Stampeding Roar|r (+30 yd radius on Stampeding Roar for raid-wide movement mechanics)
• |cff66ccffGlyph of Innervate|r (Grants you 10% of your own max mana when casting Innervate on a healer)]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (MoP 5.4.8 — 1 Wrath from Lunar Eclipse!)|r
1. |cff888888Pre-Pull Setup:|r Channel |cff66ccffAstral Communion|r out of combat until your bar is 1 |cff66ccffWrath|r away from |cff66ccffEclipse (Lunar)|r!
2. |cff888888T-2s:|r Pop |cff00ff88Potion of the Jade Serpent|r (+4,000 Int) -> cast |cff66ccffStarfall|r -> pre-cast |cff66ccffWrath|r (triggers Lunar Eclipse & resets Starfall!).
3. |cff00ff88Lunar Burst:|r Pop |cff66ccffIncarnation: Chosen of Elune|r -> apply |cff66ccffMoonfire|r & |cff66ccffSunfire|r -> cast |cff66ccffStarfall|r immediately -> spam |cff66ccffStarfire|r (spending every instant |cffcc88ffShooting Stars|r Starsurge immediately!) until you exit Lunar Eclipse.
4. |cff00ff88Celestial Alignment Chain:|r Right as you exit Lunar Eclipse (with ~15s left on Incarnation!), pop |cff66ccffCelestial Alignment|r -> cast |cff66ccffMoonfire|r (applies BOTH DoTs!) -> cast |cff66ccffStarfall|r -> spam |cff66ccffStarfire|r & instant |cffcc88ffStarsurge|r -> refresh both DoTs right before Celestial Alignment expires!

|cffffd100SINGLE-TARGET ROTATION & DOT RULES|r
|cffffd1001.|r Cast instant |cff66ccffStarsurge|r (|cffcc88ffShooting Stars|r proc) IMMEDIATELY — #1 top priority so procs are never overwritten!
|cffffd1002.|r Maintain |cff66ccffMoonfire|r & |cff66ccffSunfire|r at 100% uptime: always cast the eclipsed DoT right when entering that Eclipse (|cff66ccffMoonfire|r in Lunar, |cff66ccffSunfire|r in Solar), and refresh the non-eclipsed DoT right before expiry. (When applying both together, cast the non-eclipsed DoT first to build a |cffcc88ffLunar Shower|r stack for the eclipsed DoT!).
|cffffd1003.|r Cast |cff66ccffStarsurge|r on cooldown (hard-casted when not proc'd).
|cffffd1004.|r Cast |cff66ccffStarfall|r on cooldown during |cff66ccffEclipse (Lunar)|r (entering Lunar resets its CD!).
|cffffd1005.|r Cycle |cff66ccffWrath|r (to Lunar Eclipse) <-> |cff66ccffStarfire|r (to Solar Eclipse).]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (Multi-Dotting & Shooting Stars Engine!)|r

|cffffd1001.|r |cff00ff88Pre-Pull / Movement Mushrooms:|r Only plant |cff66ccffWild Mushroom|r before the pull or while moving — NEVER interrupt your normal rotation to plant mushrooms!
|cffffd1002.|r |cff00ff88Spread & Stacked Multi-Target (2+ Targets):|r Apply your eclipsed DoT to ALL targets first, then your non-eclipsed DoT to all targets (use |cffcc88ffLunar Shower|r while moving!).
|cffffd1003.|r |cff00ff88Shooting Stars Machine Gun:|r With multiple DoTs ticking, |cffcc88ffShooting Stars|r procs constantly — spend every instant |cff66ccffStarsurge|r immediately and keep |cff66ccffStarfall|r active during Lunar Eclipse!]=],
[5] = [=[|cffffd100COOLDOWNS, ECLIPSE TIMING & SYMBIOSIS UTILITY|r
• |cffffd100Incarnation -> Celestial Alignment Stagger (3m CD):|r Do NOT press both at the same time! Incarnation (30s) only works during an Eclipse or Celestial Alignment. Pop |cff66ccffIncarnation|r as you enter Lunar Eclipse (15s), then pop |cff66ccffCelestial Alignment|r (15s) right as Lunar Eclipse ends for 30 full seconds of empowered damage!
• |cffffd100Force of Nature (3 Charges, 20s Recharge):|r If talented, line up Treant charges with Intellect trinket procs (they snapshot Int, Haste & Crit!), while never sitting at 3/3 charges.
• |cffffd100Best Symbiosis Targets:|r Mage (|cff66ccffMirror Image|r — small DPS boost), Death Knight (|cff66ccffAnti-Magic Shell|r), Rogue (|cff66ccffCloak of Shadows|r), Warlock (|cff66ccffUnending Resolve|r), or Hunter (|cff66ccffMisdirection|r).
• |cffffd100Raid Utility & Off-Healing:|r |cff66ccffHeart of the Wild|r + |cff66ccffTranquility|r (massive emergency raid CD), |cff66ccffInnervate|r (on healers), |cff66ccffStampeding Roar|r (in Moonkin Form w/ Glyph), |cff66ccffRebirth|r (100% HP w/ Glyph), |cff66ccffSolar Beam|r + |cff66ccffUrsol's Vortex|r, and |cff66ccffRemove Corruption|r.
|cffffd100RECOMMENDED BALANCE DRUID MACROS|r

• |cffffd1001. Safe Instant Healing Touch:|r
|cff66ccff#showtooltip Healing Touch|r
|cff66ccff/run SetCVar("autoUnshift",0)|r
|cff66ccff/cast Nature's Swiftness|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Healing Touch|r
|cff66ccff/run SetCVar("autoUnshift",1)|r
|cffccccccCasts instant Healing Touch (for Dream of Cenarius or emergencies) without accidentally dropping Moonkin Form.|r

• |cffffd1002. Mouseover Rebirth:|r
|cff66ccff#showtooltip Rebirth|r
|cff66ccff/cast [@mouseover,help,dead][@target,dead] Rebirth|r
|cffccccccInstant mouseover combat rez on raid frames.|r

• |cffffd1003. Mouseover Remove Corruption:|r
|cff66ccff#showtooltip Remove Corruption|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Remove Corruption|r
|cffccccccDispels Curse/Poison on mouseover raid frames without dropping your target.|r

• |cffffd1004. Mouseover Innervate:|r
|cff66ccff#showtooltip Innervate|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Innervate|r
|cffccccccCasts Innervate on a healer on mouseover (or yourself if no friendly mouseover).|r
]=],
[6] = [=[|cffffd100BIS GEAR LIST — BALANCE DRUID (5.4.8)|r
• |cffffd100Head:|r |cffa335eeDarkfang Mask|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Neck:|r |cffa335eeNecklace of Fading Light|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Shoulders:|r |cffa335eeShoulderwraps of the Shattered Vale|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Xing-Ho, Breath of Yu'lon|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeVestment of the Shattered Vale|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeBracers of Purified Spirit|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Hands:|r |cffa335eeGloves of the Shattered Vale|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeSeal of Karmic Return|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Legs:|r |cffa335eeLeggings of the Shattered Vale|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Paragons)|r
• |cffffd100Feet:|r |cffa335eeBoots of Perilous Infusion|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Ring 1:|r |cffa335eeLaser-Slice Signet|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Ring 2:|r |cffa335eeSignet of the Dinomancers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Thok)|r
• |cffffd100Trinket 1:|r |cffa335eePurified Bindings of Immerseus|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Trinket 2:|r |cffa335eeKardris' Toxic Totem|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Main Hand:|r |cffa335eeRik'kal's Bloody Scalpel|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r
• |cffffd100Off-Hand:|r |cffa335eeJuggernaut's Power Core|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Trinkets:|r

   |cff66ccff»|r |cffa335eePurified Bindings of Immerseus|r |cffff8000[572 -> 588]|r — mandatory #1 main trinket in Tier 16.
   |cff66ccff»|r |cffa335eeKardris' Toxic Totem|r |cffff8000[572 -> 588]|r — top secondary trinket (no stats, easy swap without reforging).
   |cff66ccff»|r |cffa335eeBlack Blood of Y'Shaarj|r |cffff8000[566 -> 582]|r — equal to Kardris at same ilvl; snapshot Moonfire/Sunfire at 10 stacks.
   |cff66ccff»|r |cffa335eeFrenzied Crystal of Rage|r |cffff8000[572 -> 588]|r — situational secondary for cleave/AoE fights (no stats, easy swap).


• |cffffd100Weapons (Item Level First — 1H + Off-Hand vs. 2H Staff):|r

   |cff66ccff»|r |cffa335eeHellscream's Warmace|r |cffff8000[582 Heroic Heirloom]|r — #1 1H Heirloom Mace (Garrosh).
   |cff66ccff»|r |cffa335eeRik'kal's Bloody Scalpel|r |cffff8000[572 -> 588]|r — top Warforged 1H Dagger (Paragons).
   |cff66ccff»|r |cffa335eeKardris' Scepter|r |cffff8000[572 -> 588]|r — top Warforged 1H Mace (Dark Shamans).
   |cff66ccff»|r |cffa335eeJuggernaut's Power Core|r |cffff8000[572 -> 588]|r — top Warforged Off-Hand (Iron Juggernaut).
   |cff66ccff»|r |cffa335eeRevelations of Y'Shaarj|r |cffff8000[572 -> 588]|r — strong Warforged Off-Hand alternative (Garrosh).
   |cff66ccff»|r |cffa335eeGaze of Arrogance|r |cffff8000[572 -> 588]|r — top Warforged 2H Staff (Sha of Pride).
• |cffffd100Set Bonuses & Gearing:|r Break Tier 15 4-piece as soon as you get 2-piece Tier 16; drop Tier 15 2-piece when you can finally equip Tier 16 4-piece. Always prioritise Tier set pieces over non-set pieces of higher item level.]=],
}

TG.TwinStarGuides["DRUID_Feral"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff00ff96Agility|r > |cffcc88ffMastery (Razor Claws)|r > |cff00ff88Hit (7.50% / 2,550)|r = |cff00ff88Expertise (7.50% / 2,550)|r > |cffccccccCritical Strike|r > |cffff9933Haste|r
• |cff66ccffWhy Mastery #1 Secondary Stat?|r Mastery: Razor Claws increases the damage of ALL your bleed abilities (|cff66ccffRip|r, |cff66ccffRake|r, and |cff66ccffThrash|r) by up to 80%+ — and since bleeds account for 55%+ of Feral's total raid DPS (and snapshot Savage Roar, Tiger's Fury, Dream of Cenarius & trinket procs!), Mastery scales exponentially!
• |cff66ccffCritical Strike Synergy (Primal Fury):|r Every Critical Strike with |cff66ccffShred|r, |cff66ccffMangle|r, or |cff66ccffRake|r generates 2 Combo Points instead of 1 via |cffcc88ffPrimal Fury|r!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Haste into Hit (7.50% / 2,550 rating; 2,210 Draenei) and Expertise (7.50% / 2,550 rating), then stack Mastery -> Critical Strike!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Capacitive Primal Diamond (Legendary DPS) / Agile Primal Diamond
• |cffff4444Red:|r Adept Vermilion Onyx (+80 Agi / +160 Mastery) or Delicate Primordial Ruby (+160 Agi)
• |cffffd100Yellow:|r Fractured Sun's Radiance (+320 Mastery) or Adept Vermilion Onyx (+80 Agi / +160 Mastery)
• |cff4488ffBlue:|r Sensei's Wild Jade (+160 Mastery / +160 Hit) or Glinting Imperial Amethyst (+80 Agi / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Tiger Claw | Cloak: +180 Crit | Chest: +80 Stats | Bracers: +180 Agi | Gloves: +170 Mastery (or +170 Expertise) | Legs: Shadowleather Leg Armor | Boots: Blurred Speed (+140 Agi + Run Speed) | 2H Polearm / Staff: Dancing Steel
• |cff00ff88Consumables:|r Flask of Spring Blossoms (+1,000 Agi) | Sea Mist Rice Noodles (+300 Agi) | Virmen's Bite (+4,000 Agi)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Agi every 1m — snapshots Rip & Rake!) + |cffffd100Blacksmithing|r (+2 sockets = +640 Mastery) or |cffffd100Leatherworking|r (+500 Agi bracer enchant)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Troll|r (Berserking +20% Haste — #1 Feral DPS!) / |cffccccccTauren|r (War Stomp) | Alliance: |cff00ff88Night Elf|r (Shadowmeld -> Stealth Ravage +100% Crit Rake snapshot — #1 Alliance Feral!) / |cff00ff88Worgen|r (+1% Crit)]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffDisplacer Beast|r [20-yd blink + 50% sprint in Cat Form — bypasses fire-wall mechanics safely!] or |cff66ccffWild Charge|r (15s CD leap behind target) / |cff66ccffFeline Swiftness|r (+15% passive speed)
• |cffffd100T30:|r |cff66ccffYsera's Gift|r [Heals 5% max HP every 5s passively, or lowest raid member at full HP — #1 choice!] or |cff66ccffRenewal|r (30% instant self-heal, 2m CD)
• |cffffd100T45:|r |cff66ccffTyphoon|r (cone knockback + 6s daze) | |cff66ccffMass Entanglement|r (AoE 20s root) | |cff66ccffFaerie Swarm|r (50% slow)
• |cffffd100T60:|r |cff66ccffForce of Nature|r [3 Treant charges, 20s recharge — #1 ST DPS when paired with Agility/Mastery trinket procs!] or |cff66ccffSoul of the Forest|r [+4 Energy per Combo Point spent on finishers — #1 for AoE/cleave fights!]
• |cffffd100T75:|r |cff66ccffUrsol's Vortex|r (AoE pull-back zone) | |cff66ccffDisorienting Roar|r (3s AoE disorient) | |cff66ccffMighty Bash|r (5s single-target stun)
• |cffffd100T90:|r |cff66ccffDream of Cenarius|r [+20% Healing Touch & +30% damage on your next 2 melee abilities after Healing Touch — #1 pure ST DPS!] or |cff66ccffHeart of the Wild|r [+6% passive Agi/Stam/Int + 45s Hurricane AoE / emergency Tranquility — #1 all-around raid choice!]

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Cat Form|r (+20% healing received while in Cat Form — mandatory survivability glyph!)
• |cff66ccffGlyph of Shred|r (Removes Shred's behind-target positional requirement during Berserk & Tiger's Fury — mandatory!)
• |cff66ccffGlyph of Savagery|r (Lets you cast a 12s Savage Roar with 0 Combo Points pre-pull or during downtime!) / |cff66ccffGlyph of Stampeding Roar|r / |cff66ccffGlyph of Rebirth|r]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (MoP 5.4.8 — Pre-Pull Healing Touch + Prowl + Rip!)|r
1. |cff888888T-4s:|r Pre-cast |cff66ccffHealing Touch|r (activates |cffcc88ffDream of Cenarius|r +30% damage on your next 2 melee abilities!).
2. |cff888888T-1.5s:|r Shift into |cff66ccffCat Form|r -> pop |cff00ff88Virmen's Bite|r (+4,000 Agi) -> enter |cff66ccffProwl|r -> cast glyphed |cff66ccffSavage Roar|r (0 CP).
3. |cff00ff88Pull & Snapshot:|r Open with |cff66ccffRavage|r -> |cff66ccffRake|r -> apply 5-CP |cff66ccffRip|r (pop |cff66ccffTiger's Fury|r + |cff66ccffBerserk|r once initial trinket procs line up to snapshot massive Rake & Rip bleeds!).

|cffffd100SINGLE-TARGET ROTATION & BLEED SNAPSHOTTING|r
|cffffd1001.|r Maintain |cff66ccffSavage Roar|r (+40% physical damage) at 100% uptime (preferably refreshed at 5 Combo Points).
|cffffd1002.|r Maintain 5-CP |cff66ccffRip|r at 100% uptime: below 25% boss HP, refresh Rip using 5-CP |cff66ccffFerocious Bite|r! (Snapshot a mega-Rip right around 25% HP and carry it with Ferocious Bite until the boss dies!).
|cffffd1003.|r Maintain |cff66ccffRake|r (15s bleed) at 100% uptime — immediately overwrite Rake whenever you have a stronger Agility/Mastery/Dream of Cenarius snapshot!
|cffffd1004.|r Keep |cff66ccffFaerie Fire|r (30s -12% Armor) up if no other Druid/Warrior/Rogue/Hunter provides it.
|cffffd1005.|r Combo Point Builders: use |cff66ccffMangle|r by default, or |cff66ccffShred|r on |cffcc88ffClearcasting|r procs, near max Energy, or during |cff66ccffBerserk|r.
|cffffd1006.|r Filler: maintain |cff66ccffThrash|r (~40–50% uptime) when bleeds & Savage Roar are safe -> dump excess Energy/CP with 50-Energy |cff66ccffFerocious Bite|r above 25% HP.]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (2–3 Targets vs. 5+ Targets!)|r

|cffffd1001.|r |cff00ff88Savage Roar & Thrash Baseline:|r Keep |cff66ccffSavage Roar|r active on yourself and maintain Cat |cff66ccffThrash|r on all enemies (for sustained AoE after tanks have threat, you can even shift to Bear Form for a second independent Bear Thrash bleed!).
|cffffd1002.|r |cff00ff882–3 Long-Living Targets (Cleave):|r Maintain |cff66ccffRip|r on your primary target and |cff66ccffRake|r on all targets (during |cff66ccffBerserk|r or Bloodlust/Heroism, maintain 5-CP Rip on ALL targets!).
|cffffd1003.|r |cff00ff885–6+ Targets or Short-Lived Adds:|r Spam |cff66ccffSwipe|r exclusively (or pop |cff66ccffHeart of the Wild|r + channel |cff66ccffHurricane|r for massive caster-scaled AoE burst!).]=],
[5] = [=[|cffffd100COOLDOWNS, DREAM OF CENARIUS & SYMBIOSIS UTILITY|r
• |cffffd100Tiger's Fury (30s CD):|r +15% physical damage for 6s + restores 60 Energy — use on cooldown ONLY when at 35 or less Energy (pair with Synapse Springs / on-use trinkets!).
• |cffffd100Berserk (3m CD):|r -50% Energy cost for 15s — always press |cff66ccffTiger's Fury|r FIRST, then |cff66ccffBerserk|r immediately after (Tiger's Fury cannot be cast while Berserk is active!).
• |cffffd100Dream of Cenarius Weaving:|r Hold your free instant |cffcc88ffPredatory Swiftness|r |cff66ccffHealing Touch|r procs until right before casting |cff66ccffRip|r, |cff66ccffRake|r, |cff66ccffThrash|r, or |cff66ccffFerocious Bite|r — NEVER waste the +30% buff on Mangle/Shred!
• |cffffd100Force of Nature (3 Charges, 20s Recharge):|r Dump Treant charges during major Agility/Mastery trinket procs (Treants snapshot your stats for their Rake bleeds!) without capping at 3/3.
• |cffffd100Best Symbiosis Targets:|r Warlock (|cff66ccffSoul Swap|r — copies full Rip & Rake onto a new target!), Warrior (|cff66ccffShattering Blow|r — 10s -20% armor raid CD!), Rogue (|cff66ccffRedirect|r), or Shaman (|cff66ccffFeral Spirit|r).
|cffffd100RECOMMENDED FERAL DRUID MACROS|r

• |cffffd1001. Tiger's Fury + Synapse Springs:|r
|cff66ccff#showtooltip Tiger's Fury|r
|cff66ccff/cast Tiger's Fury|r
|cff66ccff/use 10|r
|cffccccccLines up Engineering Synapse Springs (+1,920 Agi) with Tiger's Fury for empowered Rake and Rip snapshots.|r

• |cffffd1002. Mouseover Rebirth:|r
|cff66ccff#showtooltip Rebirth|r
|cff66ccff/cast [@mouseover,help,dead][@target,dead] Rebirth|r
|cffccccccCombat-rezzes your mouseover target without dropping combo points on the boss.|r

• |cffffd1003. Mouseover Remove Corruption:|r
|cff66ccff#showtooltip Remove Corruption|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Remove Corruption|r
|cffccccccDispels Curse/Poison on mouseover raid frames.|r

• |cffffd1004. Focus / Target Skull Bash:|r
|cff66ccff#showtooltip Skull Bash|r
|cff66ccff/cast [@focus,exists][@target] Skull Bash|r
|cffccccccInterrupts your focus target if set, otherwise your current target.|r]=],
[6] = [=[|cffffd100BIS GEAR LIST — FERAL DRUID (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHeadpiece of the Shattered Vale|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeImmerseus' Crystalline Eye|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Shoulders:|r |cffa335eeSpaulders of the Shattered Vale|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Fen-Yu, Fury of Xuen|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeRaiment of the Shattered Vale|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeBomber's Blackened Wristwatch|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Hands:|r |cffa335eeGrips of the Shattered Vale|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeCord of Black Dreams|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Legs:|r |cffa335eeRiou's Vigilant Leggings|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Feet:|r |cffa335eePandaren Roofsprinters|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Ring 1:|r |cffa335eeSwift Serpent Signet|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Ring 2:|r |cffa335eeKil'ruk's Band of Ascendancy|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r
• |cffffd100Trinket 1:|r |cffa335eeHaromm's Talisman|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Trinket 2:|r |cffa335eeRune of Re-Origination|r |cffff8000[541 -> 549 2/2 TF]|r |cffaaaaaa(Lei Shen)|r
• |cffffd100Weapon:|r |cffa335eeHalberd of Inner Shadows|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Malkorok)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Trinkets:|r

   |cff66ccff»|r |cffa335eeRune of Re-Origination|r |cffff8000[541 -> 549]|r — #1 single-target trinket (Heroic / Heroic TF 543–549).
   |cff66ccff»|r |cffa335eeHaromm's Talisman|r |cffff8000[572 -> 588]|r — #1 Siege of Orgrimmar trinket.
   |cff66ccff»|r |cffa335eeTicking Ebon Detonator|r |cffff8000[572 -> 588]|r — replaces Rune if you don't have Heroic Rune.
   |cff66ccff»|r |cffa335eeAssurance of Consequence|r |cffff8000[572 -> 588]|r — pulls ahead on multi-target; boosts 4pc set value.
   |cff66ccff»|r |cffa335eeSigil of Rampage|r |cffff8000[572 -> 588]|r — strong multi-target / cleave trinket.

• |cffffd100Weapons (Item Level First):|r

   |cff66ccff»|r |cffa335eeHalberd of Inner Shadows|r |cffff8000[572 -> 588]|r — top Warforged Polearm.
   |cff66ccff»|r |cffa335eeTrident of Corrupted Waters|r |cffff8000[572 -> 588]|r — top Warforged Polearm (Immerseus).
   |cff66ccff»|r |cffa335eeKor'kron Spire of Supremacy|r |cffff8000[572 -> 588]|r — top Warforged Staff.
   |cff66ccff»|r |cffa335eeHellscream's Pig Sticker|r |cffff8000[582 Heroic Heirloom]|r — top Heirloom Polearm.

• |cffffd100Tier Sets & Off-Piece:|r Go with highest total ilvl (T16 2pc ~ T15 4pc). With Assurance of Consequence, keep 4pc T15 unless 2pc/2pc gives +1–2 avg ilvl:

   |cff66ccff»|r |cffa335eeRiou's Vigilant Leggings|r |cffff8000[572 -> 588]|r — ideal Warforged Tier 16 off-set piece.

• |cffffd100Rune of Re-Origination (RoRo) Setup (WowSims P5):|r Keep Crit, Haste & Mastery within ~5–10 points of each other via reforging/gems so |cffa335eeRune of Re-Origination|r converts all secondary stats into Mastery.]=],
}

TG.TwinStarGuides["DRUID_Guardian"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff66ccffStamina (to Comfort)|r > |cff00ff88Hit (7.50% / 2,550)|r = |cff00ff88Expertise (15.00% / 5,100)|r > |cffff9933Critical Strike|r > |cffccccccHaste|r > |cff00ff96Agility|r > |cffcc88ffMastery / Dodge|r
• |cff66ccffWhy Crit #1 Secondary Stat?|r Critical Strikes trigger |cffcc88ffPrimal Fury|r (+15 Rage per crit!), giving massive Savage Defense (Dodge) & Frenzied Regeneration (Heal) uptime!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Dodge/Mastery into Hit (7.50% / 2,550 rating) and Expertise hard cap (15.00% / 5,100 rating — prevents parries and doubles Rage generation!), then dump everything into Critical Strike -> Haste (extra auto-attacks = more Tooth and Claw procs!).

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Indomitable Primal Diamond (Legendary Tank) / Austere Primal Diamond
• |cffff4444Red:|r Crafty Vermilion Onyx (+160 Expertise / +160 Crit) or Delicate Primordial Ruby (+160 Agi)
• |cffffd100Yellow:|r Smooth Sun's Radiance (+320 Crit)
• |cff4488ffBlue:|r Piercing Wild Jade (+160 Crit / +160 Hit) or Jagged Wild Jade (+160 Crit / +120 Stam)

• |cff66ccffEnchants:|r Shoulders: Greater Tiger Claw | Cloak: +180 Crit (or +300 Stam) | Chest: +80 Stats (or +300 Stam) | Bracers: +180 Agi (or +170 Dodge) | Gloves: +170 Expertise (or +170 Haste) | Legs: Ironscale Leg Armor | Boots: Blurred Speed (+140 Agi + Run Speed) | Weapon (2H): Dancing Steel (or River's Song)
• |cff00ff88Consumables:|r Flask of Spring Blossoms (+1,000 Agi) or Flask of the Earth (+1,500 Stam) | Sea Mist Rice Noodles (+300 Agi) | Potion of the Mountains / Virmen's Bite

|cffffd100TANK GEMMING STRATEGY — WHY & WHEN TO SWAP|r
• |cff66ccffWhy Two Setups?|r Crit is Guardian Druid's #1 throughput & survival stat because it triggers |cff66ccffPrimal Fury|r (+15 Rage per crit) and |cff66ccffTooth and Claw|r:
• |cffff993325HC Progression (Tank Survival):|r Gem Stamina/Mastery (Solid River's Heart / Puissant Wild Jade) to survive heavy physical/magic spikes.
• |cff00ff8810HC / Farm (Tank DPS):|r Gem pure Crit (Smooth Sun's Radiance) for maximum Rage generation, Savage Defense uptime and Vengeance DPS.

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Blacksmithing|r (+2 sockets = +640 Crit or +480 Stam) + |cffffd100Engineering|r (Synapse Springs +1,920 Agi + Phase Fingers +2,880 Dodge + Nitro Boosts) or |cffffd100Leatherworking|r (+750 Stam bracer enchant)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Tauren|r (+5% Base HP) / |cff00ff88Troll|r (+20% Haste) | Alliance: |cff00ff88Night Elf|r (+2% Dodge chance) / |cff00ff88Worgen|r (+1% Crit)
• |cffffd10025HC Progression vs 10HC Farm:|r |cffff993325HC Prog:|r Gem Stamina/Mastery (Solid River's Heart / Puissant Wild Jade) for heavy spike survival. |cff00ff8810HC Farm:|r Gem pure Crit (Smooth Sun's Radiance) for maximum Rage & Tooth and Claw uptime.
]=],

[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffFeline Swiftness|r [+15% passive movement speed — #1 default!] or |cff66ccffWild Charge|r (Bear charge + 4s root — avoid Displacer Beast since Cat Form wipes your Vengeance!)
• |cffffd100T30:|r |cff66ccffCenarion Ward|r [30s CD HoT shield — highest survival throughput!] or |cff66ccffYsera's Gift|r (passive 5% max HP every 5s) / |cff66ccffRenewal|r (30% max HP off-GCD heal, 2m CD)
• |cffffd100T45:|r |cff66ccffTyphoon|r (cone knockback + 6s daze) | |cff66ccffMass Entanglement|r (AoE 20s root) | |cff66ccffFaerie Swarm|r (50% slow)
• |cffffd100T60:|r |cff66ccffIncarnation: Son of Ursoc|r [1.5s CD on Mangle, Thrash, Lacerate & Growl for 30s — #1 DPS & burst Rage!] or |cff66ccffSoul of the Forest|r [+30% Rage & +15% damage from Mangle passively — best steady Rage gen]
• |cffffd100T75:|r |cff66ccffUrsol's Vortex|r (AoE pull-back zone) | |cff66ccffDisorienting Roar|r (3s AoE disorient) | |cff66ccffMighty Bash|r (5s single-target stun)
• |cffffd100T90:|r |cff66ccffDream of Cenarius|r [+20% Healing Touch, +10% Mangle Crit, Mangle crits grant instant free Healing Touch scaling with Attack Power inside Bear Form — #1 survival!] or |cff66ccffHeart of the Wild|r (+6% passive Stam/Agi/Int + 45s off-tank DPS burst)

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Might of Ursoc|r (+20% max HP boost for +2m CD — huge for surviving lethal tank spikes)
• |cff66ccffGlyph of Survival Instincts|r (-60s CD for 50% duration — great when heavy boss abilities hit every <3 minutes)
• |cff66ccffGlyph of Stampeding Roar|r (+30 yd radius on Stampeding Roar)
• |cff66ccffGlyph of Rebirth|r (Combat-resurrected allies return at 100% HP) / |cff66ccffGlyph of Fae Silence|r (3s silence on Bear Faerie Fire, 15s CD)]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (MoP 5.4.8 — Bear Form + Enrage + Berserk!)|r
1. |cff888888T-2s:|r Enter |cff66ccffBear Form|r + |cff66ccffMark of the Wild|r -> pop |cff00ff88Potion of the Mountains|r (+4,000 Armor) or |cff00ff88Virmen's Bite|r (+4,000 Agi) -> press |cff66ccffEnrage|r (+20 Rage + 10 Rage over 10s).
2. |cff00ff88Pull Threat & Mitigation:|r Cast |cff66ccffMangle|r -> |cff66ccffThrash|r -> |cff66ccffFaerie Fire|r -> pop |cff66ccffBerserk|r (0s CD 3-target Mangle for huge snap threat!) and spend initial Rage on |cff66ccffSavage Defense|r (+45% Dodge).

|cffffd100SINGLE-TARGET TANKING & ACTIVE MITIGATION PRIORITY|r
|cffffd1001.|r Cast |cff66ccffMangle|r on cooldown (Lacerate, Thrash & Faerie Fire have a 25% chance to reset Mangle's CD — consume procs immediately!).
|cffffd1002.|r Maintain the 16s |cff66ccffThrash|r bleed (applies -10% physical damage |cffcc88ffWeakened Blows|r).
|cffffd1003.|r Maintain the 30s |cff66ccffFaerie Fire|r debuff (-12% Armor).
|cffffd1004.|r Spam |cff66ccffLacerate|r (during |cff66ccffIncarnation: Son of Ursoc|r, skip Lacerate and spam 1.5s-CD Mangle while keeping Thrash & Faerie Fire up!).
|cffffd1005.|r Cast off-GCD |cff66ccffMaul|r ONLY when |cffcc88ffTooth and Claw|r procs (reduces the boss's next melee attack — debuff stacks!) OR when near 100 Rage and neither Savage Defense nor Frenzied Regeneration is needed.]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE TANKING (Thrash + Berserk Cleave + Swipe!)|r

|cffffd1001.|r |cff00ff88Thrash Bleed & Weakened Blows:|r Apply and maintain the 16s |cff66ccffThrash|r bleed across all nearby enemies.
|cffffd1002.|r |cff00ff88Mangle Target-Cycling:|r Cast |cff66ccffMangle|r on cooldown, cycling onto enemies where your threat is lowest (during |cff66ccffBerserk|r, Mangle cleaves 3 targets with zero cooldown!).
|cffffd1003.|r |cff00ff88Swipe & Mitigation:|r Cast |cff66ccffSwipe|r on cooldown -> spend |cffcc88ffTooth and Claw|r procs on |cff66ccffMaul|r -> keep |cff66ccffSavage Defense|r rolling against multi-mob melee swings!]=],
[5] = [=[|cffffd100ACTIVE MITIGATION, COOLDOWNS & SYMBIOSIS|r
• |cffffd100Savage Defense (Proactive — 3 Charges, 9s Recharge):|r +45% Dodge for 6s (60 Rage) — press BEFORE heavy melee strings or dodgeable special boss attacks!
• |cffffd100Frenzied Regeneration (Reactive — 1.5s CD):|r Converts up to 60 Rage into an instant heal — press AFTER taking heavy damage (never use Glyph of Frenzied Regeneration!).
• |cffffd100Major Survival CDs:|r |cff66ccffBarkskin|r (-20% DR for 12s, 30s CD in 5.4 — use liberally!), |cff66ccffSurvival Instincts|r (-50% DR for 12s, 3m CD — press BEFORE lethal hits!), and |cff66ccffMight of Ursoc|r (+30% current & max HP for 20s, 3m CD).
• |cffffd100Dream of Cenarius & Off-Role Burst:|r Cast free instant |cff66ccffHealing Touch|r procs inside Bear Form whenever |cffcc88ffDream of Cenarius|r triggers (scales with Attack Power!); if running |cff66ccffHeart of the Wild|r while off-tanking, pop Agi potion + Berserk in Cat Form, then spam Wrath!
• |cffffd100Best Symbiosis Targets (Always Buff Your Co-Tank!):|r Death Knight (|cff66ccffBone Shield|r), Monk (|cff66ccffElusive Brew|r), Paladin (|cff66ccffConsecration|r), or Warrior (|cff66ccffSpell Reflection|r).
|cffffd100RECOMMENDED GUARDIAN DRUID MACROS|r

• |cffffd1001. Cancel Hand of Protection:|r
|cff66ccff/cancelaura Hand of Protection|r
|cffccccccImmediately removes Hand of Protection so the boss never turns onto melee DPS.|r

• |cffffd1002. Mouseover Rebirth:|r
|cff66ccff#showtooltip Rebirth|r
|cff66ccff/cast [@mouseover,help,dead][@target,dead] Rebirth|r
|cffccccccQuick combat rez on raid frames without losing your boss target.|r

• |cffffd1003. Mouseover Remove Corruption:|r
|cff66ccff#showtooltip Remove Corruption|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Remove Corruption|r
|cffccccccDispels Curse/Poison on mouseover allies.|r

• |cffffd1004. Focus / Target Skull Bash:|r
|cff66ccff#showtooltip Skull Bash|r
|cff66ccff/cast [@focus,exists][@target] Skull Bash|r
|cffccccccOff-GCD interrupt on your focus target or current target.|r]=],
[6] = [=[|cffffd100BIS GEAR LIST — GUARDIAN DRUID (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHeadguard of the Shattered Vale|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeGleaming Eye of the Devilsaur|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Thok)|r
• |cffffd100Shoulders:|r |cffa335eeRicocheting Shoulderguards|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Cloak:|r |cffff8000Qian-Le, Courage of Niuzao|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeTunic of the Shattered Vale|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeLaser Burn Bracers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Hands:|r |cffa335eeHandguards of the Shattered Vale|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeCord of Black Dreams|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Legs:|r |cffa335eeBreeches of the Shattered Vale|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Paragons)|r
• |cffffd100Feet:|r |cffa335eeUnrepentant Heels|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Galakras)|r
• |cffffd100Ring 1:|r |cffa335eeReality Ripper Ring|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Norushen)|r
• |cffffd100Ring 2:|r |cffa335eeSwift Serpent Signet|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Trinket 1:|r |cffa335eeVial of Living Corruption|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Trinket 2:|r |cffa335eeHaromm's Talisman|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Weapon:|r |cffa335eeTrident of Corrupted Waters|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Trinkets:|r

   |cff66ccff»|r |cffa335eeVial of Living Corruption|r |cffff8000[572 -> 588]|r — always take as your #1 first trinket.
   |cff66ccff»|r |cffa335eeTalisman of Bloodlust|r |cffff8000[541 -> 549]|r — best 2nd trinket for maximum Rage generation.
   |cff66ccff»|r |cffa335eeSigil of Rampage|r |cffff8000[566 -> 582]|r — best 2nd trinket for DPS (cleave/AoE).
   |cff66ccff»|r |cffa335eeHaromm's Talisman|r |cffff8000[572 -> 588]|r — best 2nd trinket for single-target DPS.
   |cff66ccff»|r |cffa335eeRook's Unlucky Talisman|r |cffff8000[572 -> 588]|r — 2nd trinket option for survivability (AoE DR).
   |cff66ccff»|r |cffa335eeCurse of Hubris|r |cffff8000[566 -> 582]|r — 2nd trinket option for survivability.

• |cffffd100Best Weapon:|r

   |cff66ccff»|r |cffa335eeTrident of Corrupted Waters|r |cffff8000[572 -> 588]|r — #1 BiS Polearm (Immerseus).

• |cffffd100Tier Sets & Off-Piece:|r Break Tier 15 immediately. Aim for 5pc T16 on Normal; on Heroic use 4pc T16 + upgraded trash Hands:

   |cff66ccff»|r |cffa335eeSiid's Silent Stranglers|r |cffff8000[566 -> 582]|r — Heroic off-set Hands (Siege of Orgrimmar trash).

• |cffffd100Offensive / Crit Tank Setup (WowSims P5):|r

   |cff66ccff»|r |cffa335eeShoulderguards of the Shattered Vale|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeFen-Yu, Fury of Xuen|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeGloves of the Golden Protector|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeRing of Restless Energy|r |cffff8000[566 -> 582 4/4 HC]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeThok's Tail Tip|r |cffff8000[566 -> 582 4/4 HC]|r — WowSims P5 alternative swap.]=],
}

TG.TwinStarGuides["DRUID_Restoration"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff66ccffIntellect|r > |cff00ff88Spirit (to Comfort)|r > |cffff9933Haste (to Breakpoint)|r > |cffcc88ffMastery (Harmony)|r > |cffccccccCritical Strike|r > |cffff9933Haste|r
• |cff66ccffWhy Mastery #1 Throughput Stat?|r Mastery: Harmony increases ALL periodic healing (|cff66ccffRejuvenation|r, |cff66ccffWild Growth|r, |cff66ccffLifebloom|r, |cff66ccffTranquility|r) by +20%+ whenever you cast a direct heal (Swiftmend / Regrowth / Nourish) every 20s!

|cffffd100HASTE BREAKPOINTS (MoP 5.4.8 — With 5% Raid Haste)|r
• |cffcccccc3,043 Haste|r (Starter Cap — +1 extra Rejuvenation tick & +2 extra Wild Growth ticks)
• |cffcccccc6,652 Haste|r (Mid-Gear Cap — +2 extra Rejuvenation ticks)
• |cff00ff8813,163 Haste|r (Main T16 / SoO BiS Cap — +3 extra Rejuvenation ticks, +3 Wild Growth ticks & +4 Tranquility ticks -> then stack Mastery!)
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Crit/Haste into Spirit until comfortable mana regen (~11,000–14,000 Spirit), hit your target Haste breakpoint (3,043 / 6,652 / 13,163), and dump everything else into Mastery!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Courageous Primal Diamond (Legendary Healer) / Revitalizing Primal Diamond
• |cffff4444Red:|r Artful Vermilion Onyx (+80 Int / +160 Mastery) or Brilliant Primordial Ruby (+160 Int)
• |cffffd100Yellow:|r Fractured Sun's Radiance (+320 Mastery) or Quick Sun's Radiance (+320 Haste — to reach 13,163 cap)
• |cff4488ffBlue:|r Zen Wild Jade (+160 Mastery / +160 Spirit) or Purified Imperial Amethyst (+80 Int / +160 Spirit)

• |cff66ccffEnchants:|r Shoulders: Greater Crane Wing | Cloak: +180 Int | Chest: +80 Stats (or +300 Spirit) | Bracers: +180 Int | Gloves: +170 Mastery (or +170 Haste) | Legs: Greater Pearlescent Spellthread | Boots: Pandaren's Step | Weapon: Jade Spirit | Off-Hand: +165 Int
• |cff00ff88Consumables:|r Flask of the Warm Sun (+1,000 Int) or Falling Leaves (+1,000 Spirit) | Mogu Fish Stew (+300 Int) | Master Mana Potion / Potion of Focus

|cffffd100HEALER GEMMING & SPIRIT — WHY & WHEN TO SWAP|r
• |cff66ccffWhy Two Setups?|r Resto Druids scale around |cff66ccffHaste breakpoints|r (extra Rejuvenation/Wild Growth ticks) — excess Spirit gives zero healing output:
• |cffff993325HC Progression (Healer Mana):|r Maintain the 13,163 Haste breakpoint + higher Spirit (~12k+) to sustain Rejuvenation & Wild Growth on long fights.
• |cff00ff8810HC / Farm (Healer Throughput):|r Drop excess Spirit (~9–10k) and stack Mastery/Haste for maximum HoT healing throughput.

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Tailoring|r (Darkglow Embroidery +3,000 Spirit proc — huge mana regen!) + |cffffd100Blacksmithing|r (+2 sockets = +640 Mastery/Haste) or |cffffd100Engineering|r (Synapse Springs +1,920 Int every 1m)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Troll|r (Berserking +20% Haste — supercharges Tranquility!) > |cffccccccTauren|r | Alliance: |cff00ff88Night Elf|r (Shadowmeld -> Drink out of combat!) / |cff00ff88Worgen|r (+1% Crit)
• |cffffd10025HC Progression vs 10HC Farm:|r |cffff993325HC Prog:|r Maintain 13,163 Haste breakpoint + higher Spirit (~12k+) for long progression encounters. |cff00ff8810HC Farm:|r Drop excess Spirit (~9–10k) and stack Mastery/Haste for raw throughput.
]=],

[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffFeline Swiftness|r [+15% passive movement speed — #1 default choice!] or |cff66ccffWild Charge|r (fly to an ally in caster form / 20-yd leap in Travel Form)
• |cffffd100T30:|r |cff66ccffYsera's Gift|r [Heals 5% max HP every 5s passively, or lowest raid member within 100 yds at full HP — #1 choice!] or |cff66ccffCenarion Ward|r (30s reactive HoT shield for tanks/debuff targets)
• |cffffd100T45:|r |cff66ccffTyphoon|r (cone knockback + 6s daze) | |cff66ccffMass Entanglement|r (AoE 20s root) | |cff66ccffFaerie Swarm|r (50% slow)
• |cffffd100T60:|r |cff66ccffIncarnation: Tree of Life|r [+15% healing for 30s, instant Regrowth, Wild Growth hits +2 targets, multi-Lifebloom — #1 burst!] or |cff66ccffSoul of the Forest|r [+100% Haste on next spell after Swiftmend — huge with Wild Growth or fast Tranquility!]
• |cffffd100T75:|r |cff66ccffUrsol's Vortex|r (AoE pull-back zone) | |cff66ccffDisorienting Roar|r (3s AoE disorient) | |cff66ccffMighty Bash|r (5s single-target stun)
• |cffffd100T90:|r |cff66ccffHeart of the Wild|r [+6% passive Intellect & Stamina + 45s CD granting +25% healing — #1 default!] or |cff66ccffNature's Vigil|r (90s CD +12% healing/damage for 30s) / |cff66ccffDream of Cenarius|r (free Wrath smart-heals)

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Efflorescence|r (+20% Swiftmend healing & ties Efflorescence permanently to your Wild Mushroom — mandatory in 5.4!)
• |cff66ccffGlyph of Regrowth|r (+40% critical strike chance on Regrowth, removing its HoT — massive tank/emergency throughput!)
• |cff66ccffGlyph of Wild Growth|r (+1 target on Wild Growth for +2s CD — #1 in 25-man raids; swap for |cff66ccffGlyph of Rebirth|r or |cff66ccffGlyph of Stampede|r in 10-man!)
• |cff00ff88Minor Glyph:|r |cff66ccffGlyph of the Sprouting Mushroom|r (MUST-HAVE — lets you place Wild Mushroom / Efflorescence anywhere on the ground instead of only under a target!)]=],
[3] = [=[|cffffd100PRE-PULL SETUP & HARMONY UPKEEP (MoP 5.4.8 — 100% Harmony!)|r
1. |cff888888T-5s:|r Place |cff66ccffWild Mushroom|r under melee/stack position (with |cff66ccffGlyph of Efflorescence|r, it creates a permanent Efflorescence zone!) -> stack 3x |cff66ccffLifebloom|r + |cff66ccffRejuvenation|r on the main tank.
2. |cff00ff88100% Harmony Rule:|r Keep |cffcc88ffMastery: Harmony|r active 100% of the fight by casting at least one direct heal (|cff66ccffSwiftmend|r, |cff66ccffRegrowth|r, |cff66ccffHealing Touch|r, or |cff66ccffNourish|r) every 20 seconds!

|cffffd100SINGLE-TARGET & TANK HEALING PRIORITY|r
|cffffd1001.|r Keep 3 stacks of |cff66ccffLifebloom|r on the active tank at 100% uptime (casting Lifebloom on the off-tank during a swap transfers all 3 stacks in 1 GCD without restacking!).
|cffffd1002.|r Keep |cff66ccffRejuvenation|r rolling on the tank and debuff targets.
|cffffd1003.|r Cast |cff66ccffSwiftmend|r on cooldown (15s CD) for instant spot-healing & refreshing |cffcc88ffMastery: Harmony|r.
|cffffd1004.|r Spend |cffcc88ffOmen of Clarity|r (Clearcasting) procs on free glyphed |cff66ccffRegrowth|r (+40% Crit + triggers |cffcc88ffLiving Seed|r!) or |cff66ccffHealing Touch|r -> use |cff66ccffNature's Swiftness|r + |cff66ccffHealing Touch|r on cooldown -> filler |cff66ccffNourish|r (+20% healing on HoT targets) during low damage.]=],
[4] = [=[|cffffd100RAID & AOE HEALING PRIORITY (Pre-HoT + Wild Growth + Bloom!)|r

|cffffd1001.|r |cff00ff88Wild Growth on Cooldown:|r Cast |cff66ccffWild Growth|r on cooldown whenever multiple raid members are injured (pair with |cffcc88ffSoul of the Forest|r after Swiftmend for +100% Haste!).
|cffffd1002.|r |cff00ff88Proactive Pre-HoTing:|r Blankets injured/targeted players with |cff66ccffRejuvenation|r BEFORE predictable AoE damage hits (10% of Rejuvenation overhealing also charges your Wild Mushroom up to 33% max HP!).
|cffffd1003.|r |cff00ff88Efflorescence & Wild Mushroom: Bloom:|r Keep |cff66ccffWild Mushroom|r positioned under stacked groups (re-casting moves it while keeping its stored healing!), detonate with |cff66ccffWild Mushroom: Bloom|r during heavy spikes, and immediately replant it!
|cffffd1004.|r |cff00ff88Genesis Emergency Burst:|r Cast |cff66ccffGenesis|r only when multiple players have active Rejuvenations and need rapid emergency burst healing (consumes Rejuvenation early — avoid overusing to save mana!).]=],
[5] = [=[|cffffd100HEALING COOLDOWNS, TREE OF LIFE, MANA & SYMBIOSIS|r
• |cffffd100Tranquility (3m / 8m CD):|r Massive 8s channeled raid-wide heal + HoT — coordinate with other healers and channel for the full duration.
• |cffffd100Incarnation: Tree of Life (3m CD):|r +15% healing for 30s — cast |cff66ccffWild Growth|r on CD, spread 1-stack |cff66ccffLifebloom|r across as many raid members as possible (floods you with |cffcc88ffOmen of Clarity|r procs!), and spam free instant |cff66ccffRegrowth|r!
• |cffffd100Ironbark (1m CD) & Heart of the Wild (6m CD):|r Use |cff66ccffIronbark|r (-20% DR for 12s) on tanks or mechanics targets; pop |cff66ccffHeart of the Wild|r (+25% healing for 45s) for extended heavy damage phases.
• |cffffd100Mana Management (Innervate):|r Cast |cff66ccffInnervate|r on cooldown as soon as you drop below ~80% mana so you get maximum uses per fight without wasting mana.
• |cffffd100Best Symbiosis Targets:|r Shaman (|cff66ccffSpiritwalker's Grace|r — cast Tranquility while moving!), Mage (|cff66ccffIce Block|r), Hunter (|cff66ccffDeterrence|r), Death Knight (|cff66ccffIcebound Fortitude|r), or Paladin (|cff66ccffCleanse|r).
|cffffd100RECOMMENDED RESTORATION DRUID MACROS|r

• |cffffd1001. Emergency Instant Healing Touch:|r
|cff66ccff#showtooltip Healing Touch|r
|cff66ccff/cast Nature's Swiftness|r
|cff66ccff/cast [@mouseover,help,nodead][@target,help,nodead][@player] Healing Touch|r
|cffccccccOne-button instant massive single-target emergency heal.|r

• |cffffd1002. Mouseover Rejuvenation:|r
|cff66ccff#showtooltip Rejuvenation|r
|cff66ccff/cast [@mouseover,help,nodead][@target,help,nodead][@player] Rejuvenation|r
|cffccccccCasts Rejuvenation on mouseover raid frames (use the same template for Lifebloom, Swiftmend & Wild Growth).|r

• |cffffd1003. Mouseover Nature's Cure:|r
|cff66ccff#showtooltip Nature's Cure|r
|cff66ccff/cast [@mouseover,help,nodead][@target,help,nodead][@player] Nature's Cure|r
|cffccccccDispels Magic/Curse/Poison on mouseover allies without changing targets.|r

• |cffffd1004. Mouseover Rebirth / Innervate:|r
|cff66ccff#showtooltip Rebirth|r
|cff66ccff/cast [@mouseover,help,dead][@target,dead] Rebirth|r
|cffccccccInstant mouseover combat rez (use the same template for Innervate).|r]=],
[6] = [=[|cffffd100BIS GEAR LIST — RESTORATION DRUID (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHelm of the Shattered Vale|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeNecklace of Fading Light|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Shoulders:|r |cffa335eeMantle of the Shattered Vale|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Jina-Kang, Kindness of Chi-Ji|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeRobes of the Shattered Vale|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeBracers of Purified Spirit|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Hands:|r |cffa335eeHandwraps of the Shattered Vale|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeSeal of Karmic Return|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Legs:|r |cffa335eeLegwraps of the Shattered Vale|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Paragons)|r
• |cffffd100Feet:|r |cffa335eeSalt Water Sandals|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Ring 1:|r |cffa335eeLaser-Slice Signet|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Ring 2:|r |cffa335eeSeal of Eternal Sorrow|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Trinket 1:|r |cffa335eePrismatic Prison of Pride|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Trinket 2:|r |cffa335eeDysmorphic Samophlange of Discontinuity|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Main Hand:|r |cffa335eeHellscream's Warmace|r |cffff8000[582 Heroic Heirloom]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Off-Hand:|r |cffa335eeJuggernaut's Power Core|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Trinkets:|r

   |cff66ccff»|r |cffa335eePrismatic Prison of Pride|r |cffff8000[566 -> 582]|r — #1 BiS healing trinket; replace T15 trinkets ASAP even with Normal before HC (Sha of Pride).
   |cff66ccff»|r |cffa335eeDysmorphic Samophlange of Discontinuity|r |cffff8000[566 -> 582]|r — #2 BiS healing trinket (Siegecrafter).


• |cffffd100Weapons (Item Level First — 1H + Off-Hand vs. 2H Staff):|r

   |cff66ccff»|r |cffa335eeHellscream's Warmace|r |cffff8000[582 Heroic Heirloom]|r — #1 1H Heirloom Mace (Garrosh).
   |cff66ccff»|r |cffa335eeRik'kal's Bloody Scalpel|r |cffff8000[572 -> 588]|r — top Warforged 1H Dagger (Paragons).
   |cff66ccff»|r |cffa335eeKardris' Scepter|r |cffff8000[572 -> 588]|r — top Warforged 1H Mace (Dark Shamans).
   |cff66ccff»|r |cffa335eeJuggernaut's Power Core|r |cffff8000[572 -> 588]|r — top Warforged Off-Hand (Iron Juggernaut).
   |cff66ccff»|r |cffa335eeRevelations of Y'Shaarj|r |cffff8000[572 -> 588]|r — strong Warforged Off-Hand alternative (Garrosh).
   |cff66ccff»|r |cffa335eeGaze of Arrogance|r |cffff8000[572 -> 588]|r — top Warforged 2H Staff (Sha of Pride).
• |cffffd100Set Bonuses & Gearing:|r Tier 16 2-piece bonus is a must-have ASAP. Aim for Tier 16 4-piece bonus if raiding 25-man (otherwise ignore it). Always prioritise Tier pieces over higher ilvl non-set items.]=],
}

TG.TwinStarGuides["HUNTER_BeastMastery"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff00ff96Agility|r > |cff00ff88Hit (7.50% / 2,550)|r = |cff00ff88Expertise (7.50% / 2,550)|r > |cffff9933Critical Strike|r > |cffff9933Haste|r > |cffcc88ffMastery (Master of Beasts)|r
• |cff66ccffWhy Crit > Haste > Mastery in 5.4.8?|r Ranged attacks in MoP ARE dodgeable (so 7.50% Expertise is mandatory!). Critical Strike triggers |cffcc88ffGo for the Throat|r (+15 Pet Focus on crit) and |cffcc88ffCobra Strikes|r (next 2 pet Basic Attacks auto-crit!), scaling exponentially with Stampede & Bestial Wrath!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Mastery (and excess Haste) into Hit (7.50% / 2,550 rating; 2,210 Draenei) and Expertise (7.50% / 2,550 rating; 2,210 Troll with Bow / Dwarf with Gun), then stack Critical Strike -> Haste.

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Capacitive Primal Diamond (Legendary DPS) / Agile Primal Diamond
• |cffff4444Red:|r Deft Vermilion Onyx (+80 Agi / +160 Crit) or Delicate Primordial Ruby (+160 Agi)
• |cffffd100Yellow:|r Smooth Sun's Radiance (+320 Crit) or Deft Vermilion Onyx (+80 Agi / +160 Crit)
• |cff4488ffBlue:|r Piercing Wild Jade (+160 Crit / +160 Hit) or Glinting Imperial Amethyst (+80 Agi / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Tiger Claw | Cloak: +180 Crit | Chest: +80 Stats | Bracers: +180 Agi | Gloves: +170 Haste (or +170 Expertise) | Legs: Shadowleather Leg Armor | Boots: Blurred Speed (+140 Agi + Run Speed) | Ranged Weapon: Lord Blastington's Scope of Doom (+1,800 Agi proc!)
• |cff00ff88Consumables:|r Flask of Spring Blossoms (+1,000 Agi) | Sea Mist Rice Noodles (+300 Agi) | Virmen's Bite (+4,000 Agi)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Agi every 1m — aligns with Bestial Wrath!) + |cffffd100Blacksmithing|r (+2 sockets = +640 Crit or +320 Agi) or |cffffd100Leatherworking|r (+500 Agi bracer enchant)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Orc|r (Blood Fury +4,514 AP + +2% Pet Damage — #1 BM DPS!) > |cff00ff88Troll|r (+20% Haste + +1% Bow Crit) | Alliance: |cff00ff88Worgen|r (+1% Crit) > |cffccccccDraenei|r (+1% Hit) / |cffccccccDwarf|r (+1% Gun Crit)]=],

[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffCrouching Tiger, Hidden Chimera|r [-60s Deterrence CD & -10s Disengage CD — #1 for most raid encounters!] or |cff66ccffPosthaste|r (breaks roots + 60% sprint for 8s after Disengage)
• |cffffd100T30:|r |cff66ccffBinding Shot|r [45s CD 5s AoE stun / instant interrupt when placed at target edge — #1 raid utility!] or |cff66ccffWyvern Sting|r / |cff66ccffIntimidation|r
• |cffffd100T45:|r |cff66ccffAspect of the Iron Hawk|r [-10% passive damage reduction — #1 for progression!] or |cff66ccffExhilaration|r (30% self-heal + 100% pet heal, 2m CD)
• |cffffd100T60:|r |cff66ccffDire Beast|r [30s CD — #1 single-target DPS, grants 5 Focus per attack!] or |cff66ccffFervor|r [50 Focus to you & pet + 50 Focus over 10s — #1 for AoE w/ Blink Strikes!]
• |cffffd100T75:|r |cff66ccffBlink Strikes|r [+50% pet Basic Attack damage + 30-yd teleport behind target — #1 overall choice for SoO target-swaps & multi-target!] or |cff66ccffA Murder of Crows|r (slightly ahead on pure single-target)
• |cffffd100T90:|r |cff66ccffGlaive Toss|r [15s CD — #1 single-target DPS!] or |cff66ccffBarrage|r [20s CD — #1 for AoE / add waves!]

|cffffd100PET SPEC, MAJOR & MINOR GLYPHS|r
• |cff00ff88Pet Spec:|r |cff66ccffFerocity|r (Highest raid DPS — grants |cff66ccffRabid|r; bring Spirit Beast / Shale Spider / Core Hound / Wolf for missing raid buffs!)
• |cff66ccffGlyph of Animal Bond|r (+10% healing received for both you & your pet — mandatory!)
• |cff66ccffGlyph of Deterrence|r (Increases Deterrence damage reduction from 30% to 50% — mandatory!)
• |cff66ccffGlyph of Liberation|r (Heals 5% max HP on Disengage) / |cff66ccffGlyph of Endless Wrath|r (Pet cannot die during Bestial Wrath) / |cff66ccffGlyph of Disengage|r
• |cff00ff88Minor Glyphs:|r |cff66ccffGlyph of Lesser Proportion|r (shrinks pet size so melee can see mechanics) + |cff66ccffGlyph of Aspect of the Cheetah|r]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (MoP 5.4.8 — Bestial Wrath + Kill Command + Stampede!)|r
1. |cff888888T-2s:|r Activate |cff66ccffAspect of the Hawk|r (or |cff66ccffIron Hawk|r) -> apply |cff66ccffHunter's Mark|r -> pop |cff00ff88Virmen's Bite|r (+4,000 Agi) -> pre-cast |cff66ccffCobra Shot|r.
2. |cff00ff88Pull Burst:|r Pop |cff66ccffBestial Wrath|r (off-GCD) + |cff66ccffKill Command|r + |cff66ccffRapid Fire|r -> cast |cff66ccffStampede|r -> |cff66ccffDire Beast|r -> |cff66ccffGlaive Toss|r -> |cff66ccffSerpent Sting|r -> dump Focus with |cff66ccffArcane Shot|r & your 2nd |cff66ccffKill Command|r before Bestial Wrath ends!

|cffffd100SINGLE-TARGET PRIORITY (Focus & Pet Command Mastery)|r
|cffffd1001.|r Keep |cff66ccffHunter's Mark|r active on the target.
|cffffd1002.|r Cast |cff66ccffKill Command|r on cooldown (6s CD — when target-switching, command `/petattack` FIRST so your pet swaps immediately!).
|cffffd1003.|r Cast |cff66ccffKill Shot|r on cooldown below 20% HP (fires twice!).
|cffffd1004.|r Apply |cff66ccffSerpent Sting|r once (automatically refreshed by |cff66ccffCobra Shot|r).
|cffffd1005.|r Cast |cff66ccffGlaive Toss|r (15s CD) -> |cff66ccffDire Beast|r (30s CD, ideally right before Bestial Wrath for bonus Focus).
|cffffd1006.|r Cast |cff66ccffFocus Fire|r at 5 stacks of pet |cffcc88ffFrenzy|r (+30% ranged haste for 20s — NEVER cast Focus Fire during Bestial Wrath!).
|cffffd1007.|r Dump excess Focus with |cff66ccffArcane Shot|r (never cap at 120 Focus!) -> regenerate Focus with |cff66ccffCobra Shot|r.]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (Beast Cleave Breakpoints!)|r

|cffffd1001.|r |cff00ff882 Targets:|r Run your single-target rotation while weaving |cff66ccffMulti-Shot|r to trigger |cffcc88ffBeast Cleave|r on your pet (do NOT delay Kill Command for 100% Beast Cleave uptime), and keep |cff66ccffSerpent Sting|r up on both targets.
|cffffd1002.|r |cff00ff883–4 Targets (Cleave):|r Run your single-target rotation while casting |cff66ccffMulti-Shot|r once every 4 seconds to maintain 100% uptime on |cffcc88ffBeast Cleave|r!
|cffffd1003.|r |cff00ff885+ Targets (Heavy AoE):|r Abandon Kill Command & Arcane Shot -> spam |cff66ccffMulti-Shot|r as fast as Focus allows -> |cff66ccffKill Shot|r (<20% HP) -> |cff66ccffGlaive Toss|r or |cff66ccffBarrage|r (rotate your character while channeling Barrage to sweep wide packs!) -> |cff66ccffCobra Shot|r (drop |cff66ccffExplosive Trap|r only if 5+ enemies will stay inside for all 20s).]=],
[5] = [=[|cffffd100COOLDOWNS, PET MANAGEMENT & RAID UTILITY|r
• |cffffd100Bestial Wrath (1m CD — Reduced by Assurance of Consequence):|r Pool Focus beforehand so you fit TWO |cff66ccffKill Commands|r and zero Cobra Shots inside its 10s window!
• |cffffd100Rabid (90s Pet CD — Disable Auto-Cast!):|r Macro or manually trigger |cff66ccffRabid|r (+70% pet attack speed for 20s) stacked with |cff66ccffBestial Wrath|r!
• |cffffd100Rapid Fire & Stampede:|r With |cff00ff882-Set Tier 16|r, use |cff66ccffRapid Fire|r strictly on cooldown (do not hold it). Save |cff66ccffStampede|r (5m CD) for pull & burn phases paired with your 2nd Virmen's Bite potion (Rapid Fire does not buff Stampede beasts in 5.4).
• |cffffd100Exotic Pet Raid Buffs:|r Spirit Beast (+3,000 Mastery + Spirit Mend), Shale Spider (+5% Stats), Core Hound (Bloodlust/Heroism), Wolf/Devilsaur (+5% Crit), Water Strider (+10% Spell Power & +5% Crit).
• |cffffd100Raid Utility & Survival:|r |cff66ccffMisdirection|r (snap tank threat), |cff66ccffTranquilizing Shot|r (Enrage & Magic dispel), |cff66ccffBinding Shot|r (AoE stun/interrupt), |cff66ccffDeterrence|r (50% DR + deflection w/ Glyph), |cff66ccffFeign Death|r, and |cff66ccffMaster's Call|r.
|cffffd100RECOMMENDED BEAST MASTERY MACROS|r

• |cffffd1001. Bestial Wrath Burst:|r
|cff66ccff#showtooltip Bestial Wrath|r
|cff66ccff/cast Bestial Wrath|r
|cff66ccff/use 10|r
|cff66ccff/cast Rabid|r
|cff66ccff/cast Kill Command|r
|cffccccccStacks Bestial Wrath, Synapse Springs, pet Rabid and Kill Command in a single button.|r

• |cffffd1002. Smart Misdirection:|r
|cff66ccff#showtooltip Misdirection|r
|cff66ccff/cast [@mouseover,help,nodead][@focus,help,nodead][@pet,nodead] Misdirection|r
|cffccccccTransfers threat to your mouseover tank, focus tank, or pet automatically.|r

• |cffffd1003. Cancel Deterrence:|r
|cff66ccff/cancelaura Deterrence|r
|cffccccccSeparate keybind to cancel Deterrence immediately after soaking a mechanic.|r]=],
[6] = [=[|cffffd100BIS GEAR LIST — BEAST MASTERY HUNTER (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHeadguard of the Unblinking Vigil|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeImmerseus' Crystalline Eye|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Shoulders:|r |cffa335eeSpaulders of the Unblinking Vigil|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Fen-Yu, Fury of Xuen|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeAncient Archer's Chestguard|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Wrists:|r |cffa335eeBracers of Infinite Pipes|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Hands:|r |cffa335eeGloves of the Unblinking Vigil|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeArrowflight Girdle|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Legs:|r |cffa335eeLegguards of the Unblinking Vigil|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Paragons)|r
• |cffffd100Feet:|r |cffa335eeRavager's Pathwalkers|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Ring 1:|r |cffa335eeRing of Restless Energy|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Ring 2:|r |cffa335eeKil'ruk's Band of Ascendancy|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Paragons)|r
• |cffffd100Trinket 1:|r |cffa335eeAssurance of Consequence|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Trinket 2:|r |cffa335eeTicking Ebon Detonator|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Weapon:|r |cffa335eeKor'kron Hand Cannon|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Malkorok)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Trinkets:|r

   |cff66ccff»|r |cffa335eeTicking Ebon Detonator|r |cffff8000[572 -> 588]|r — #1 BiS Agility trinket (Siegecrafter Blackfuse).
   |cff66ccff»|r |cffa335eeAssurance of Consequence|r |cffff8000[572 -> 588]|r — #2 BiS cooldown-reduction trinket (Sha of Pride).

• |cffffd100Best Weapon:|r

   |cff66ccff»|r |cffa335eeHisek's Reserve Longbow|r |cffff8000[572 -> 588]|r — #1 BiS Ranged weapon (Paragons of the Klaxxi).

• |cffffd100Tier Sets & Off-Piece:|r Drop Tier 15 as soon as you get Tier 16 (especially 4pc T16). Prioritise Tier pieces over higher ilvl non-set pieces:

   |cff66ccff»|r |cffa335eeLeggings of Unabashed Anger|r |cffff8000[572 -> 588]|r — ideal Warforged Tier 16 off-set piece.]=],
}

TG.TwinStarGuides["HUNTER_Marksmanship"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff00ff96Agility|r > |cff00ff88Hit (7.50% / 2,550)|r = |cff00ff88Expertise (7.50% / 2,550)|r > |cffff9933Critical Strike|r > |cffff9933Haste|r > |cffcc88ffMastery (Wild Quiver)|r
• |cff66ccffWhy Crit > Haste > Mastery in 5.4.8?|r Ranged attacks in MoP ARE dodgeable (so 7.50% Expertise is mandatory!). Critical Strike maximizes |cffcc88ffCareful Aim|r (+75% Crit above 80% HP), |cffcc88ffChimera Shot|r, and |cffcc88ffAimed Shot|r damage, while Haste smooths Steady Shot Focus generation.
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Mastery into Hit (7.50% / 2,550 rating; 2,210 Draenei) and Expertise (7.50% / 2,550 rating; 2,210 Troll with Bow / Dwarf with Gun), then dump everything into Critical Strike -> Haste.

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Capacitive Primal Diamond (Legendary DPS) / Agile Primal Diamond
• |cffff4444Red:|r Deadly Vermilion Onyx (+80 Agi / +160 Crit) or Delicate Primordial Ruby (+160 Agi)
• |cffffd100Yellow:|r Smooth Sun's Radiance (+320 Crit) or Deadly Vermilion Onyx (+80 Agi / +160 Crit)
• |cff4488ffBlue:|r Piercing Wild Jade (+160 Crit / +160 Hit) or Glinting Imperial Amethyst (+80 Agi / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Tiger Claw | Cloak: +180 Crit | Chest: +80 Stats | Bracers: +180 Agi | Gloves: +170 Haste (or +170 Expertise) | Legs: Shadowleather Leg Armor | Boots: Blurred Speed (+140 Agi + Run Speed) | Ranged Weapon: Lord Blastington's Scope of Doom (+1,800 Agi proc!)
• |cff00ff88Consumables:|r Flask of Spring Blossoms (+1,000 Agi) | Sea Mist Rice Noodles (+300 Agi) | Virmen's Bite (+4,000 Agi)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Agi every 1m — aligns with Rapid Fire!) + |cffffd100Blacksmithing|r (+2 sockets = +640 Crit or +320 Agi) or |cffffd100Leatherworking|r (+500 Agi bracer enchant)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Troll|r (Berserking +20% Haste + +1% Bow Crit — #1 MM DPS!) > |cff00ff88Orc|r (Blood Fury +4,514 AP) | Alliance: |cff00ff88Worgen|r (+1% Crit) > |cffccccccDraenei|r (+1% Hit) / |cffccccccDwarf|r (+1% Gun Crit)]=],

[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffCrouching Tiger, Hidden Chimera|r [-60s Deterrence CD & -10s Disengage CD — #1 for most raid encounters!] or |cff66ccffPosthaste|r (breaks roots + 60% sprint for 8s after Disengage)
• |cffffd100T30:|r |cff66ccffBinding Shot|r [45s CD 5s AoE stun / instant interrupt when placed at target edge — #1 raid utility!] or |cff66ccffWyvern Sting|r / |cff66ccffIntimidation|r
• |cffffd100T45:|r |cff66ccffAspect of the Iron Hawk|r [-10% passive damage reduction — #1 for progression!] or |cff66ccffExhilaration|r (30% self-heal + 100% pet heal, 2m CD)
• |cffffd100T60:|r |cff66ccffDire Beast|r [30s CD — #1 single-target DPS, grants 5 Focus per attack!] or |cff66ccffFervor|r [50 Focus to you & pet + 50 Focus over 10s — great for burst & AoE!]
• |cffffd100T75:|r |cff66ccffA Murder of Crows|r [2m CD, 1m CD below 20% HP — #1 pure single-target DPS!] or |cff66ccffBlink Strikes|r [+50% pet Basic Attack damage + 30-yd teleport — #1 for multi-target / target-switching!]
• |cffffd100T90:|r |cff66ccffGlaive Toss|r [15s CD — #1 single-target DPS!] or |cff66ccffBarrage|r [20s CD — #1 for AoE / add waves!]

|cffffd100PET SPEC, MAJOR & MINOR GLYPHS|r
• |cff00ff88Pet Spec:|r |cff66ccffFerocity|r (Highest raid DPS — grants |cff66ccffRabid|r; bring Wolf / Cat / Hyena / Dragonhawk if missing a raid buff!)
• |cff66ccffGlyph of Aimed Shot|r (Lets you cast Aimed Shot while moving — mandatory DPS glyph!)
• |cff66ccffGlyph of Animal Bond|r (+10% healing received for both you & your pet — mandatory!)
• |cff66ccffGlyph of Deterrence|r (Increases Deterrence damage reduction from 30% to 50% — mandatory!)
• |cff66ccffGlyph of Chimera Shot|r / |cff66ccffGlyph of Liberation|r (Situational self-healing swaps)
• |cff00ff88Minor Glyphs:|r |cff66ccffGlyph of Lesser Proportion|r (shrinks pet size) + |cff66ccffGlyph of Aspect of the Cheetah|r]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (MoP 5.4.8 — Pre-Cast Aimed Shot + Careful Aim >80% HP!)|r
1. |cff888888T-2s:|r Activate |cff66ccffAspect of the Hawk|r (or |cff66ccffIron Hawk|r) -> apply |cff66ccffHunter's Mark|r -> pop |cff00ff88Virmen's Bite|r (+4,000 Agi) -> pre-cast |cff66ccffAimed Shot|r.
2. |cff00ff88Pull & >80% HP Careful Aim:|r Cast |cff66ccffChimera Shot|r -> |cff66ccffStampede|r -> |cff66ccffRapid Fire|r + |cff66ccffDire Beast|r (or Fervor) + |cff66ccffA Murder of Crows|r -> |cff66ccffGlaive Toss|r -> |cff66ccffSerpent Sting|r. While the boss is above 80% HP (|cffcc88ffCareful Aim|r grants +75% Crit to Aimed & Steady Shot!), dump ALL Focus into hard-cast |cff66ccffAimed Shot|r instead of Arcane Shot!

|cffffd100SINGLE-TARGET PRIORITY (<80% HP — Steady Focus & Master Marksman)|r
|cffffd1001.|r Keep |cff66ccffHunter's Mark|r active on the target.
|cffffd1002.|r Apply |cff66ccffSerpent Sting|r once (refreshed automatically by |cff66ccffChimera Shot|r).
|cffffd1003.|r Cast a pair of consecutive |cff66ccffSteady Shots|r whenever |cffcc88ffSteady Focus|r (+15% ranged attack speed & +3 Focus per Steady Shot) has less than 4s left!
|cffffd1004.|r Cast |cff66ccffChimera Shot|r strictly on cooldown (9s CD).
|cffffd1005.|r Cast instant |cff66ccffAimed Shot|r at 3 stacks of |cffcc88ffMaster Marksman|r (with |cff00ff884-Set Tier 16|r, fire the 2nd empowered Aimed Shot immediately after!).
|cffffd1006.|r Cast |cff66ccffKill Shot|r (<20% HP) -> |cff66ccffGlaive Toss|r -> |cff66ccffDire Beast|r -> |cff66ccffSteady Shot|r (Focus generator) -> dump Focus with |cff66ccffAimed Shot|r (during Rapid Fire / Bloodlust) or |cff66ccffArcane Shot|r (standard dump).]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (2–3 Targets vs. 4+ Targets Bombardment!)|r

|cffffd1001.|r |cff00ff882–3 Targets:|r Execute your standard single-target rotation on one priority target (weaving |cff66ccffGlaive Toss|r through all enemies).
|cffffd1002.|r |cff00ff884+ Targets (Bombardment AoE):|r Abandon Arcane Shot & Chimera Shot -> cast pairs of |cff66ccffSteady Shots|r to keep |cffcc88ffSteady Focus|r active -> spam |cff66ccffMulti-Shot|r as often as Focus allows (Multi-Shot crits trigger |cffcc88ffBombardment|r: -20 Focus cost & +60% Multi-Shot damage for 5s!).
|cffffd1003.|r |cff00ff88Procs & Traps:|r Spend instant |cffcc88ffMaster Marksman|r procs on |cff66ccffAimed Shot|r (2x w/ 4T16) -> |cff66ccffKill Shot|r (<20% HP) -> drop |cff66ccffExplosive Trap|r if adds live 10s+ (pop |cff66ccffRapid Fire|r for massive burst Multi-Shot AoE!).]=],
[5] = [=[|cffffd100COOLDOWNS, PET MANAGEMENT & RAID UTILITY|r
• |cffffd100Rapid Fire (3m CD — Reduced by Assurance of Consequence):|r +40% ranged haste for 15s — use on pull (>80% HP Careful Aim!) and strictly on cooldown with |cff00ff882-Set Tier 16|r (do not hold it or stack it with Bloodlust/Heroism).
• |cffffd100Stampede (5m CD) & Rabid (90s Pet CD):|r Use |cff66ccffStampede|r on pull and during burn phases paired with your 2nd Virmen's Bite potion; use Ferocity pet's |cff66ccffRabid|r (+70% pet attack speed for 20s) on cooldown.
• |cffffd100A Murder of Crows (2m CD / 1m CD <20% HP):|r Use on cooldown and align with the <20% HP execute phase for rapid resets.
• |cffffd100Raid Utility & Survival:|r |cff66ccffTrueshot Aura|r (+10% AP), |cff66ccffMisdirection|r (snap tank threat), |cff66ccffTranquilizing Shot|r (Enrage & Magic dispel), |cff66ccffCounter Shot|r (24s interrupt), |cff66ccffBinding Shot|r (AoE stun), |cff66ccffDeterrence|r (50% DR + deflection w/ Glyph), and |cff66ccffFeign Death|r.
|cffffd100RECOMMENDED MARKSMANSHIP MACROS|r

• |cffffd1001. Smart Misdirection:|r
|cff66ccff#showtooltip Misdirection|r
|cff66ccff/cast [@mouseover,help,nodead][@focus,help,nodead][@pet,nodead] Misdirection|r
|cffccccccMisdirects onto your mouseover or focus tank without dropping your target.|r

• |cffffd1002. Cancel Deterrence:|r
|cff66ccff/cancelaura Deterrence|r
|cffccccccCancels Deterrence cleanly after soaking without risking accidental double-tap cancels.|r

• |cffffd1003. Stopcasting Counter Shot:|r
|cff66ccff#showtooltip Counter Shot|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,exists][@target] Counter Shot|r
|cffccccccCancels current Aimed/Steady Shot to interrupt your focus target or current target.|r

• |cffffd1004. Pet Attack + Mend Pet:|r
|cff66ccff#showtooltip Mend Pet|r
|cff66ccff/petattack [@target,harm,nodead]|r
|cff66ccff/cast Mend Pet|r
|cffccccccSends your pet onto your target while healing it.|r
]=],
[6] = [=[|cffffd100BIS GEAR LIST — MARKSMANSHIP HUNTER (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHeadguard of the Unblinking Vigil|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeGleaming Eye of the Devilsaur|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Shoulders:|r |cffa335eeSpaulders of the Unblinking Vigil|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Fen-Yu, Fury of Xuen|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeTunic of the Unblinking Vigil|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeDagryn's Fuselight Bracers|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Galakras)|r
• |cffffd100Hands:|r |cffa335eeGloves of the Unblinking Vigil|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeArrowflight Girdle|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Legs:|r |cffa335eeLeggings of Unabashed Anger|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Norushen)|r
• |cffffd100Feet:|r |cffa335eeRavager's Pathwalkers|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Ring 1:|r |cffa335eeSwift Serpent Signet|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Galakras)|r
• |cffffd100Ring 2:|r |cffa335eeReality Ripper Ring|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Norushen)|r
• |cffffd100Trinket 1:|r |cffa335eeAssurance of Consequence|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Trinket 2:|r |cffa335eeHaromm's Talisman|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Weapon:|r |cffa335eeHisek's Reserve Longbow|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Paragons)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Trinkets:|r

   |cff66ccff»|r |cffa335eeHaromm's Talisman|r |cffff8000[572 -> 588]|r — #1 BiS Multistrike trinket (Dark Shamans).
   |cff66ccff»|r |cffa335eeAssurance of Consequence|r |cffff8000[566 -> 582]|r — #2 BiS cooldown-reduction trinket (Sha of Pride).

• |cffffd100Best Weapon:|r

   |cff66ccff»|r |cffa335eeHisek's Reserve Longbow|r |cffff8000[566 -> 582]|r — #1 BiS Ranged weapon (Paragons of the Klaxxi).

• |cffffd100Tier Sets & Off-Piece:|r Drop Tier 15 as soon as you get Tier 16 (especially 4pc T16). Prioritise Tier pieces over higher ilvl non-set pieces:

   |cff66ccff»|r |cffa335eeLeggings of Unabashed Anger|r |cffff8000[572 -> 588]|r — ideal Warforged Tier 16 off-set piece.]=],
}

TG.TwinStarGuides["HUNTER_Survival"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff00ff96Agility|r > |cff00ff88Hit (7.50% / 2,550)|r = |cff00ff88Expertise (7.50% / 2,550)|r > |cffccccccCritical Strike|r > |cffff9933Haste|r > |cffcc88ffMastery (Essence of the Viper)|r
• |cff66ccffWhy Critical Strike #1 Secondary Stat?|r Survival has high natural weapon/nature scaling, and Critical Strikes amplify |cff66ccffExplosive Shot|r, |cff66ccffBlack Arrow|r, and |cff66ccffArcane Shot|r directly alongside |cffa335eeHaromm's Talisman|r multistrikes and |cffcc88ffThrill of the Hunt|r Focus-free casts!
• |cff66ccffHaste vs Mastery (5.4.8):|r Haste increases Focus regeneration, auto-shot speed, and |cff66ccffStampede|r / |cff66ccffDire Beast|r pet attacks, outperforming Mastery on single-target while Mastery remains very close on heavy Serpent Spread AoE.
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Mastery (and excess Haste) into Hit (7.50% / 2,550 rating; 2,210 Draenei) and Expertise (7.50% / 2,550 rating — mandatory so ranged shots cannot be dodged!), then stack Critical Strike -> Haste!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Capacitive Primal Diamond (Legendary DPS) / Agile Primal Diamond
• |cffff4444Red:|r Deadly Vermilion Onyx (+80 Agi / +160 Crit) or Delicate Primordial Ruby (+160 Agi)
• |cffffd100Yellow:|r Smooth Sun's Radiance (+320 Crit) or Deadly Vermilion Onyx
• |cff4488ffBlue:|r Glinting Imperial Amethyst (+80 Agi / +160 Hit) or Piercing Wild Jade (+160 Crit / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Tiger Claw | Cloak: +180 Critical Strike | Chest: +80 All Stats | Bracers: +180 Agility | Gloves: +170 Haste (or Engineering Synapse Springs) | Legs: Shadowleather Leg Armor | Boots: Blurred Speed (+140 Agi + Run Speed) | Ranged Weapon: Lord Blastington's Scope of Doom (+1,800 Agi proc)
• |cff66ccffConsumables:|r Flask of Spring Blossoms (+1,000 Agi) | Sea Mist Rice Noodles (+300 Agi) | Virmen's Bite (+4,000 Agi Potion)

|cffffd100BEST PROFESSIONS (MAX DPS)|r
1. |cffffd100Engineering:|r Synapse Springs (+1,920 Agi every 1 min) + Nitro Boosts + Goblin Glider — #1 DPS profession.
2. |cffffd100Blacksmithing:|r +2 extra sockets (+640 Crit) — #2 DPS profession.
3. |cffffd100Leatherworking / Alchemy:|r Fur Lining (+500 Agi) / Mixology (+320 Agi).]=],

[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — TwinStar Helios SoO)|r

• |cffffd100T15 — Posthaste:|r [Best Overall] |cff66ccffDisengage|r frees you from all movement-impairing effects and boosts movement speed by +60% for 8 sec — unbeatable for SoO mechanics.
• |cffffd100T30 — Binding Shot / Wyvern Sting:|r [Utility] |cff66ccffBinding Shot|r provides an AoE stun on add waves (Galakras, Spoils, Garrosh); |cff66ccffWyvern Sting|r for 30-sec single-target CC.
• |cffffd100T45 — Iron Hawk:|r [Mandatory Raid Survival] Reduces all damage taken by 10% passively — essential for 25HC progression. (|cff66ccffSpirit Bond|r for soloing/heavy rot fights.)
• |cffffd100T60 — Thrill of the Hunt:|r [Best Overall] Spending Focus has a 30% chance to make your next 3 |cff66ccffArcane Shot|r or |cff66ccffMulti-Shot|r casts cost 20 less Focus — massive DPS gain on both single-target and AoE! (|cff66ccffDire Beast|r is close on pure single-target.)
• |cffffd100T75 — A Murder of Crows / Blink Strikes:|r [Fight-Specific] |cff66ccffA Murder of Crows|r for pure single-target & execute (<20% HP resets CD to 1 min!); |cff66ccffBlink Strikes|r for heavy add-switching and cleave fights.
• |cffffd100T90 — Glaive Toss:|r [Best Overall] Low Focus cost (15 Focus), 15-sec CD, high single-target & cleave damage that scales with Attack Power. (|cff66ccffBarrage|r only for massive burst AoE waves.)

|cffffd100GLYPHS (MoP 5.4.8)|r
• |cff00ff88Major 1:|r Glyph of Animal Bond (Increases all healing done to you and your pet by +10% — huge survivability)
• |cff00ff88Major 2:|r Glyph of Deterrence (Increases damage reduction of Deterrence from 30% to 50% against AoE/unavoidable mechanics)
• |cff00ff88Major 3:|r Glyph of Liberation (Heals you for 5% of max HP every time you use Disengage — pairs with Posthaste!)
• |cffccccccMinor:|r Glyph of Fetch | Glyph of Aspect of the Cheetah | Glyph of Revive Pet]=],

[3] = [=[|cffffd100PULL OPENER & SINGLE-TARGET ROTATION (MoP 5.4.8)|r

|cffffd100PRE-PULL & OPENER (MAX BURST)|r
1. |cffff9933-2s Pre-Pull:|r Apply |cff66ccffHunter's Mark|r -> drink |cff66ccffVirmen's Bite|r potion -> pre-cast |cff66ccffGlaive Toss|r (or |cff66ccffCobra Shot|r) at -1s.
2. |cffff99330.0s (Pull):|r Cast |cff66ccffBlack Arrow|r (starts ticking immediately to proc |cffcc88ffLock and Load|r).
3. Cast |cff66ccffStampede|r + |cff66ccffRapid Fire|r + Engineering Gloves + |cff66ccffA Murder of Crows|r.
4. Cast |cff66ccffExplosive Shot|r (and immediately chain all free |cffcc88ffLock and Load|r Explosive Shots!).
5. Cast |cff66ccffSerpent Sting|r (then keep it refreshed automatically via |cff66ccffCobra Shot|r).
6. Dump excess Focus with |cff66ccffArcane Shot|r (prioritizing |cffcc88ffThrill of the Hunt|r stacks) and rebuild Focus with |cff66ccffCobra Shot|r.

|cffffd100SINGLE-TARGET PRIORITY ROTATION|r
• |cffffd1001. Explosive Shot:|r Cast on cooldown AND immediately whenever |cffcc88ffLock and Load|r procs (2 free charges, no CD — never clip the dot, cast back-to-back as Explosive Shot damage rolls/stacks in MoP 5.4!).
• |cffffd1002. Black Arrow:|r Keep on cooldown on targets that will live at least 15+ sec (triggers |cffcc88ffLock and Load|r).
• |cffffd1003. Serpent Sting:|r Apply once per target; |cff66ccffCobra Shot|r automatically extends its duration by +6 sec per cast.
• |cffffd1004. A Murder of Crows:|r Cast on cooldown (and execute below 20% HP).
• |cffffd1005. Glaive Toss:|r Cast every 15 sec on cooldown (highest damage-per-Focus filler).
• |cffffd1006. Arcane Shot (Focus Dump):|r Cast whenever above 65-70 Focus (or at 30+ Focus during |cffcc88ffThrill of the Hunt|r) so you never Focus-cap.
• |cffffd1007. Cobra Shot (Focus Builder):|r Cast whenever low on Focus to regenerate +14 Focus and extend |cffcc88ffSerpent Sting|r.]=],

[4] = [=[|cffffd100AOE & CLEAVE ROTATION (2+ TARGETS)|r

• |cffffd1002-3 Targets (Cleave):|r
   -> Maintain |cff66ccffSerpent Sting|r on all targets (apply via 1x |cff66ccffMulti-Shot|r thanks to |cffcc88ffSerpent Spread|r!).
   -> Keep |cff66ccffBlack Arrow|r on the primary target to feed |cffcc88ffLock and Load|r procs.
   -> Cast |cff66ccffExplosive Shot|r on cooldown + all |cffcc88ffLock and Load|r procs -> cast |cff66ccffGlaive Toss|r through all targets -> dump Focus with |cff66ccffMulti-Shot|r (if |cffcc88ffThrill of the Hunt|r is up) or |cff66ccffArcane Shot|r.

• |cffffd1004+ Targets (Heavy AoE Waves — Galakras, Spoils, Garrosh):|r
   -> Drop |cff66ccffExplosive Trap|r under the pack (ticks fast and triggers |cffcc88ffLock and Load|r!).
   -> Cast |cff66ccffMulti-Shot|r (applies |cffcc88ffSerpent Sting|r to every enemy via |cffcc88ffSerpent Spread|r — huge instant + periodic damage!).
   -> Cast |cff66ccffGlaive Toss|r / |cff66ccffBarrage|r on cooldown -> spend free |cffcc88ffLock and Load|r charges on |cff66ccffExplosive Shot|r -> spam |cff66ccffMulti-Shot|r (especially with |cffcc88ffThrill of the Hunt|r!) and weave |cff66ccffCobra Shot|r only when out of Focus.]=],

[5] = [=[|cffffd100COOLDOWNS, PROCS & MACROS (MoP 5.4.8)|r

|cffffd100MAJOR OFFENSIVE COOLDOWNS|r
• |cff66ccffStampede (5-min CD -> reduced by Assurance of Consequence!):|r Summons all 5 active pets for 20 sec — always align with |cff66ccffRapid Fire|r, Bloodlust/Heroism, and trinket procs (|cffa335eeTicking Ebon Detonator|r / |cffa335eeHaromm's Talisman|r).
• |cff66ccffRapid Fire (3-min CD -> reduced by Assurance of Consequence!):|r +40% Ranged Haste for 15 sec — use on pull and on cooldown; skyrockets Focus regeneration and Cobra Shot speed.
• |cff66ccffA Murder of Crows (2-min CD):|r Align with trinket procs; below 20% boss HP its CD resets to 1 min if the target dies or is used in execute phase.
• |cff66ccffDeterrence (3-min CD -> reduced by Assurance of Consequence!):|r 2 charges! Deflects 100% of attacks + 50% AoE DR (with glyph) for 5 sec — best raid soak CD in the game.

|cffffd100KEY PROCS TO TRACK|r
• |cffcc88ffLock and Load (2 Charges):|r Triggered by |cff66ccffBlack Arrow|r / |cff66ccffExplosive Trap|r ticks — makes your next 2 |cff66ccffExplosive Shot|r casts completely free with zero cooldown! Spend immediately.
• |cffcc88ffThrill of the Hunt (3 Stacks):|r Reduces Focus cost of your next 3 |cff66ccffArcane Shot|r or |cff66ccffMulti-Shot|r casts by 20 Focus — huge for burst AoE and Focus efficiency.
• |cffcc88ffTier 16 4-Piece Bonus:|r |cff66ccffExplosive Shot|r has a 40% chance to not consume a charge of |cffcc88ffLock and Load|r — allows chains of 4-6 consecutive free Explosive Shots!

|cffffd100RECOMMENDED MACROS|r
• |cffffd1001. Burst Opener Macro (Rapid Fire + Gloves + Racial):|r
#showtooltip Rapid Fire
/cast Rapid Fire
/use 10
/cast Blood Fury
/cast Berserking

• |cffffd1002. Explosive Shot + Cancel Deterrence/Hand of Protection:|r
#showtooltip Explosive Shot
/cancelaura Deterrence
/cancelaura Hand of Protection
/cast Explosive Shot

• |cffffd1003. Cursor Explosive Trap (No Ground Target Click):|r
#showtooltip Explosive Trap
/cast [@cursor] Explosive Trap

• |cffffd1004. Misdirection to Focus / Tank Macro:|r
#showtooltip Misdirection
/cast [@focus,help,nodead][@pet,exists,nodead] Misdirection
]=],

[6] = [=[|cffffd100BIS GEAR LIST — SURVIVAL HUNTER (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHeadguard of the Unblinking Vigil|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeGleaming Eye of the Devilsaur|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Shoulders:|r |cffa335eeSpaulders of the Unblinking Vigil|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Fen-Yu, Fury of Xuen|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeAncient Archer's Chestguard|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Wrists:|r |cffa335eeWristguards of Ruination|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Hands:|r |cffa335eeGloves of the Unblinking Vigil|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeArrowflight Girdle|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Legs:|r |cffa335eeLegguards of the Unblinking Vigil|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Paragons)|r
• |cffffd100Feet:|r |cffa335eeRavager's Pathwalkers|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Ring 1:|r |cffa335eeKil'ruk's Band of Ascendancy|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Paragons)|r
• |cffffd100Ring 2:|r |cffa335eeRing of Restless Energy|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Trinket 1:|r |cffa335eeAssurance of Consequence|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Trinket 2:|r |cffa335eeHaromm's Talisman|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Weapon:|r |cffa335eeKor'kron Hand Cannon|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Malkorok)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Trinkets:|r

   |cff66ccff»|r |cffa335eeAssurance of Consequence|r |cffff8000[566 -> 582]|r — #1 BiS cooldown-reduction trinket (Sha of Pride).
   |cff66ccff»|r |cffa335eeHaromm's Talisman|r |cffff8000[572 -> 588]|r — #2 BiS Multistrike trinket (Dark Shamans).

• |cffffd100Best Weapon:|r

   |cff66ccff»|r |cffa335eeHisek's Reserve Longbow|r |cffff8000[566 -> 582]|r — #1 BiS Ranged weapon (Paragons of the Klaxxi).

• |cffffd100Tier Sets & Off-Piece:|r Drop Tier 15 as soon as you get Tier 16 (especially 4pc T16). Prioritise Tier pieces over higher ilvl non-set pieces:

   |cff66ccff»|r |cffa335eeLeggings of Unabashed Anger|r |cffff8000[572 -> 588]|r — ideal Warforged Tier 16 off-set piece.]=],
}

TG.TwinStarGuides["MAGE_Arcane"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff66ccffIntellect|r > |cff00ff88Hit (15.00% / 5,100)|r > |cffcc88ffMastery (Mana Adept)|r > |cffff9933Haste|r > |cffccccccCritical Strike|r
• |cff66ccffWhy Mastery #1 Secondary Stat?|r Mastery: Mana Adept increases ALL spell damage by up to 85%+ based on how full your Mana bar is — making staying above 85–90% Mana during your Conserve phase and dumping into 4-stack |cff66ccffArcane Blast|r / |cff66ccffArcane Missiles|r scale astronomically in 572 WF gear!
• |cff66ccffHaste Synergy (Faster Mana Regen + Extra Bomb Ticks):|r Haste directly increases your base Mana regeneration rate inside |cff66ccffRune of Power|r AND adds extra ticks to |cff66ccffLiving Bomb|r / |cff66ccffNether Tempest|r!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Critical Strike into Hit until 15.00% (5,100 rating; 4,760 for Gnome/Draenei), then stack Mastery -> Haste!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Sinister Primal Diamond (Legendary DPS) / Burning Primal Diamond
• |cffff4444Red:|r Artful Vermilion Onyx (+80 Int / +160 Mastery) or Reckless Vermilion Onyx (+80 Int / +160 Haste) or Brilliant Primordial Ruby (+160 Int)
• |cffffd100Yellow:|r Fractured Sun's Radiance (+320 Mastery) or Artful Vermilion Onyx (+80 Int / +160 Mastery)
• |cff4488ffBlue:|r Sensei's Wild Jade (+160 Mastery / +160 Hit) or Veiled Imperial Amethyst (+80 Int / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Crane Wing | Cloak: +180 Int | Chest: +80 Stats | Bracers: +180 Int | Gloves: +170 Mastery (or +170 Haste) | Legs: Greater Cerulean Spellthread | Boots: Pandaren's Step | Weapon: Jade Spirit | Off-Hand: +165 Int
• |cff00ff88Consumables:|r Flask of the Warm Sun (+1,000 Int) | Mogu Fish Stew (+300 Int) | Potion of the Jade Serpent (+4,000 Int)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Int every 1m — aligns with Alter Time + Arcane Power!) + |cffffd100Tailoring|r (Lightweave Embroidery +2,000 Int proc) or |cffffd100Blacksmithing|r (+2 sockets = +640 Mastery)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Troll|r (Berserking +20% Haste — #1 Arcane DPS!) / |cffccccccGoblin|r (+1% Haste) | Alliance: |cff00ff88Worgen|r (+1% Crit) / |cff00ff88Draenei|r (+1% Hit) / |cff00ff88Gnome|r (+5% Max Mana + +1% Sword/Dagger Hit)]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffIce Floes|r [3 charges, 20s recharge — ONLY choice! Use every time you move and to set up your next Rune of Power without losing casts!]
• |cffffd100T30:|r |cff66ccffTemporal Shield|r [15% DR for 4s + heals 100% of damage taken over 6s, off-GCD — #1 default choice!] or |cff66ccffIce Barrier|r (for surviving lethal one-shot hits)
• |cffffd100T45:|r |cff66ccffRing of Frost|r (10s AoE freeze) or |cff66ccffFrostjaw|r (8s silence + root)
• |cffffd100T60:|r |cff66ccffGreater Invisibility|r [90% DR for 3s + removes 2 DoTs like Mark of Arrogance on Sha of Pride!] or |cff66ccffCauterize|r (Cheat death — follow up with Ice Block!)
• |cffffd100T75 (SoO Cheatsheet):|r |cff66ccffLiving Bomb|r [ST & 2–3 spread targets: Immerseus, Sha of Pride, Juggernaut, Dark Shaman, Nazgrim, Malkorok, Thok, Siegecrafter, Paragons, Garrosh] | |cff66ccffNether Tempest|r [Fallen Protectors, Norushen, Galakras, Spoils] | |cff66ccffFrost Bomb|r [5+ stacked targets]
• |cffffd100T90:|r |cff66ccffRune of Power|r [+15% Spell Damage + +75% Mana Regen — ONLY viable T90 talent for Arcane in 5.4!]

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Arcane Power|r (Doubles duration to 30s & CD to 3m — mandatory in T16 to align with Alter Time!)
• |cff66ccffGlyph of Rapid Displacement|r (2 Blink charges — swap for |cff66ccffGlyph of Cone of Cold|r on Immerseus!)
• |cff66ccffGlyph of Arcane Explosion|r (+5 yd radius — swap for |cff66ccffGlyph of Cone of Cold|r on Garrosh Hellscream!)
• |cff66ccffGlyph of Evocation|r (Default filler — grants 1% HP/sec passive heal while standing in Rune of Power!)
• |cff00ff88Minor Glyphs:|r |cff66ccffGlyph of Loose Mana|r (MUST-HAVE — Mana Gem HoT resets with Alter Time for extra mana!) + |cff66ccffGlyph of Momentum|r (Blink in movement direction)]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (Rune + Mirror Image + Alter Time!)|r
1. |cff888888T-5s:|r Place TWO |cff66ccffRune of Power|r (one under you, one at your planned movement spot) -> cast |cff66ccffArcane Brilliance|r + |cff66ccffMage Armor|r (use |cff66ccffFrost Armor|r on pure single-target like Iron Juggernaut!).
2. |cff888888T-3s:|r Cast |cff66ccffMirror Image|r pre-pull (zero combat GCDs wasted!).
3. |cff888888T-1.5s:|r Pop |cff00ff88Potion of the Jade Serpent|r (+4,000 Int) -> pre-cast |cff66ccffArcane Blast|r -> apply |cff66ccffNether Tempest|r or |cff66ccffLiving Bomb|r (snapshots opener procs!).
4. |cff00ff88Pull & Alter Time:|r Build to 4 |cffcc88ffArcane Charges|r with |cff66ccffArcane Blast|r (hold |cffcc88ffArcane Missiles|r until 4 charges!) -> once trinkets proc (fish with |cff66ccffFire Blast|r -> |cff66ccffArcane Missiles|r -> |cff66ccffArcane Barrage|r instead of wasting mana on Arcane Blast if trinkets delay!), pop |cff66ccffArcane Power|r + |cff66ccffAlter Time|r -> dump |cff66ccffArcane Missiles|r > |cff66ccffArcane Blast|r -> cast |cff66ccffArcane Barrage|r right before Alter Time expires (free 4-charge hit before Alter Time restores your charges, mana & buffs!).

|cffffd100SINGLE-TARGET ROTATION (4-Charge & Profound Magic Priority!)|r
|cffffd1001.|r Keep |cff66ccffRune of Power|r at 100% uptime (use |cff66ccffIce Floes|r when moving to place your next Rune without losing cast time!).
|cffffd1002.|r Maintain |cff66ccffLiving Bomb|r or |cff66ccffNether Tempest|r at 100% uptime (clip early whenever major trinkets / Arcane Power / boss damage buffs proc, and always refresh right before a damage buff fades!).
|cffffd1003.|r Cast |cff66ccffArcane Missiles|r ONLY when at 4 (and only 4!) stacks of |cffcc88ffArcane Charge|r (delay spending charges while building up!).
|cffffd1004.|r Cast |cff66ccffArcane Barrage|r ONLY when ALL three conditions are met: (a) 4 stacks of |cffcc88ffArcane Charge|r, (b) NO |cffcc88ffArcane Missiles|r procs, AND (c) fewer than 2 stacks of |cffcc88ffProfound Magic|r (2-Set Tier 16 bonus).
|cffffd1005.|r Filler: cast |cff66ccffArcane Blast|r.]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (Situation-Based Priority!)|r

|cffffd1001.|r |cff00ff882–4 Targets (Cleave & Multi-Dot):|r Run your single-target 4-Charge rotation on the priority target while keeping |cff66ccffNether Tempest|r active on every enemy that will live long enough for it to expire!
|cffffd1002.|r |cff00ff88Heavy AoE on High-Health Enemies:|r Keep |cff66ccffNether Tempest|r up on as many durable targets as possible -> spam |cff66ccffArcane Explosion|r to build 4 |cffcc88ffArcane Charges|r -> dump 4 charges with |cff66ccffArcane Barrage|r (hits 5 targets for +200% damage!).
|cffffd1003.|r |cff00ff88Heavy AoE on Low-Health Enemies:|r Cast glyphed |cff66ccffCone of Cold|r on cooldown and spam |cff66ccffArcane Explosion|r (do NOT waste GCDs applying Nether Tempest to enemies that die quickly!).]=],
[5] = [=[|cffffd100COOLDOWNS, ALTER TIME MASTERY & RAID UTILITY|r
• |cffffd100Arcane Power + Alter Time Combo (3m CD w/ Glyph):|r Always build 4 |cffcc88ffArcane Charges|r first (saving |cffcc88ffArcane Missiles|r procs beforehand is ideal, but never delay Alter Time if you have 0 procs!). If running |cffa335eeBlack Blood of Y'Shaarj|r, wait until 6s remain on its stacking buff before pressing |cff66ccffAlter Time|r; if running |cffa335eePurified Bindings|r + |cffa335eeKardris' Toxic Totem|r, align Alter Time with Purified Bindings (longer proc duration!).
• |cffffd100During & After Alter Time:|r Spam |cff66ccffArcane Missiles|r > |cff66ccffArcane Blast|r (ignore mana cost!), cast a 4-charge |cff66ccffArcane Barrage|r right before Alter Time expires, and after Alter Time resets your buffs, cast |cff66ccffArcane Barrage|r slightly more often during the remaining |cff66ccffArcane Power|r (+10% mana cost).
• |cffffd100Movement Mastery:|r Use |cff66ccffIce Floes|r to drop a new |cff66ccffRune of Power|r while moving; on long runs where 4 |cffcc88ffArcane Charges|r are about to drop, tap |cff66ccffArcane Explosion|r if any enemy is in range to refresh the 10s duration!
• |cffffd100Unmatched Raid Utility:|r |cff66ccffTime Warp|r (Raid Bloodlust/Heroism), |cff66ccffTemporal Shield|r (25s CD 100% self-heal), |cff66ccffGreater Invisibility|r (90% DR mechanic cheese), |cff66ccffIce Block|r, |cff66ccffSpellsteal|r, and |cff66ccffCounterspell|r.
|cffffd100RECOMMENDED ARCANE MAGE MACROS|r

• |cffffd1001. Arcane Power + Alter Time Burst:|r
|cff66ccff#showtooltip Arcane Power|r
|cff66ccff/use Brilliant Mana Gem|r
|cff66ccff/cast Arcane Power|r
|cff66ccff/cast Alter Time|r
|cffccccccPop at 4 Arcane Charges with Missile procs; Alter Time snapshots and resets Arcane Power + Mana Gem.|r

• |cffffd1002. Focus / Target Counterspell:|r
|cff66ccff#showtooltip Counterspell|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,exists][@target] Counterspell|r
|cffccccccInterrupts your focus target if set, otherwise your current target.|r

• |cffffd1003. Stopcasting Ice Block Toggle:|r
|cff66ccff#showtooltip Ice Block|r
|cff66ccff/stopcasting|r
|cff66ccff/cancelaura Ice Block|r
|cff66ccff/cast Ice Block|r
|cffccccccPress once to cancel cast and soak lethal damage; press again to drop Ice Block immediately.|r

• |cffffd1004. Stopcasting Blink:|r
|cff66ccff#showtooltip Blink|r
|cff66ccff/stopcasting|r
|cff66ccff/cast Blink|r
|cffccccccCancels your current cast so Blink teleports you out of danger instantly.|r
]=],
[6] = [=[|cffffd100BIS GEAR LIST — ARCANE MAGE (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHood of Swirling Senses|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Neck:|r |cffa335eeUntainted Guardian's Chain|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Norushen)|r
• |cffffd100Shoulders:|r |cffa335eeChronomancer Mantle|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Xing-Ho, Breath of Yu'lon|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeChronomancer Robes|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeAvool's Ancestral Bracers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Hands:|r |cffa335eeChronomancer Gloves|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeBelt of Ominous Trembles|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Legs:|r |cffa335eeChronomancer Leggings|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Paragons)|r
• |cffffd100Feet:|r |cffa335eeBone-Inlaid Sandals|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Ring 1:|r |cffa335eeIyyokuk's Hereditary Seal|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r
• |cffffd100Ring 2:|r |cffa335eeSignet of the Dinomancers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Thok)|r
• |cffffd100Trinket 1:|r |cffa335eePurified Bindings of Immerseus|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Trinket 2:|r |cffa335eeKardris' Toxic Totem|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Main Hand:|r |cffa335eeImmaculately Preserved Wand|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Off-Hand:|r |cffa335eeRevelations of Y'Shaarj|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Trinkets:|r

   |cff66ccff»|r |cffa335eePurified Bindings of Immerseus|r |cffff8000[572 -> 588]|r — #1 BiS caster amplification trinket (Immerseus).
   |cff66ccff»|r |cffa335eeKardris' Toxic Totem|r |cffff8000[572 -> 588]|r — #2 BiS multistrike trinket (Dark Shamans).

• |cffffd100Weapons:|r

   |cff66ccff»|r |cffa335eeArcweaver Spell Sword|r |cffff8000[572 -> 588]|r — top 1H Warforged Main Hand (General Nazgrim).
   |cff66ccff»|r |cffa335eeJuggernaut's Power Core|r |cffff8000[572 -> 588]|r — top Warforged Off-Hand (Iron Juggernaut).
   |cff66ccff»|r |cffa335eeGaze of Arrogance|r |cffff8000[572 -> 588]|r — top 2H Staff option (Sha of Pride).

• |cffffd100Tier Sets & Off-Piece:|r Go for both Tier 16 set bonuses as soon as you can, and always prioritise Tier pieces over higher ilvl non-set pieces:

   |cff66ccff»|r |cffa335eeLeggings of Furious Flame|r |cffff8000[566 -> 582]|r — ideal Heroic Tier 16 off-set piece.]=],
}

TG.TwinStarGuides["MAGE_Fire"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff66ccffIntellect|r > |cff00ff88Hit (15.00% / 5,100)|r > |cffccccccCritical Strike|r > |cffcc88ffMastery (Ignite)|r > |cffff9933Haste|r
• |cff66ccffWhy Critical Strike #1 Secondary Stat (Critical Mass 1.3x Multiplier!)?|r Fire's |cffcc88ffCritical Mass|r passive multiplies ALL Critical Strike rating on your gear by 1.3x! In 572 WF gear, Fire reaches 50%+ unbuffed Crit — triggering back-to-back |cffcc88ffHeating Up|r -> |cffcc88ffPyroblast!|r (Hot Streak) chains AND fueling massive |cffcc88ffIgnite|r ticks for |cff66ccffCombustion|r!
• |cff66ccffWhy Mastery #2 Secondary Stat?|r Mastery: Ignite amplifies every Fireball, Pyroblast, and Inferno Blast into a massive rolling Ignite DoT — which directly powers |cff66ccffCombustion|r and |cff66ccffInferno Blast|r AoE spread!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Haste into Hit until 15.00% (5,100 rating; 4,760 for Gnome/Draenei), then dump ALL remaining stats into Critical Strike -> Mastery!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Sinister Primal Diamond (Legendary DPS) / Burning Primal Diamond
• |cffff4444Red:|r Potent Vermilion Onyx (+80 Int / +160 Crit) or Brilliant Primordial Ruby (+160 Int)
• |cffffd100Yellow:|r Smooth Sun's Radiance (+320 Crit — #1 Gem in every Yellow & Prismatic socket!)
• |cff4488ffBlue:|r Piercing Wild Jade (+160 Crit / +160 Hit) or Veiled Imperial Amethyst (+80 Int / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Crane Wing | Cloak: +180 Int | Chest: +80 Stats | Bracers: +180 Int | Gloves: +170 Mastery (or +170 Haste) | Legs: Greater Cerulean Spellthread | Boots: +175 Haste (Greater Haste) | Weapon: Jade Spirit | Off-Hand: +165 Int
• |cff00ff88Consumables:|r Flask of the Warm Sun (+1,000 Int) | Mogu Fish Stew (+300 Int) | Potion of the Jade Serpent (+4,000 Int)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Int every 1m — aligns with Alter Time + Combustion!) + |cffffd100Tailoring|r (Lightweave Embroidery +2,000 Int proc) or |cffffd100Blacksmithing|r (+2 sockets = +640 Crit)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Troll|r (Berserking +20% Haste — #1 Fire DPS & extra Combustion ticks!) / |cffccccccGoblin|r (+1% Haste) | Alliance: |cff00ff88Worgen|r (+1% Crit — #1 Alliance Fire Mage!) / |cff00ff88Draenei|r (+1% Hit)]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffPresence of Mind|r [90s CD — ONLY choice! Instant Pyroblast in your opener & every 90s (an already instant Pyroblast does NOT consume PoM!)]
• |cffffd100T30:|r |cff66ccffTemporal Shield|r [15% DR for 4s + heals 100% of damage taken over 6s, off-GCD — #1 default choice!] or |cff66ccffIce Barrier|r (for surviving lethal one-shot hits)
• |cffffd100T45:|r |cff66ccffRing of Frost|r (10s AoE freeze) or |cff66ccffFrostjaw|r (8s silence + root)
• |cffffd100T60:|r |cff66ccffGreater Invisibility|r [90% DR for 3s + removes 2 DoTs like Mark of Arrogance on Sha of Pride!] or |cff66ccffCauterize|r (Cheat death — follow up with Ice Block!)
• |cffffd100T75 ( SoO Cheatsheet):|r |cff66ccffLiving Bomb|r [Immerseus, Norushen, Sha of Pride, Galakras, Juggernaut, Dark Shaman, Nazgrim, Malkorok, Thok, Siegecrafter, Paragons, Garrosh] | |cff66ccffNether Tempest|r [Fallen Protectors, Spoils of Pandaria]
• |cffffd100T90:|r |cff66ccffInvocation|r [+15% Spell Damage for 1m — default for all movement fights!] or |cff66ccffRune of Power|r [Shorter cast time than Evocation — use on pure zero-movement fights!]

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Combustion|r (Doubles duration to 20s & CD to 90s — mandatory in T16 to align with Alter Time & opener procs!)
• |cff66ccffGlyph of Inferno Blast|r (Spreads Pyroblast, Ignite & Combustion to 4 targets instead of 3 — mandatory in T16!)
• |cff66ccffGlyph of Cone of Cold|r (+200% Cone of Cold damage — #1 third glyph for short-lived add waves in T16!)
• |cff66ccffGlyph of Rapid Displacement|r / |cff66ccffGlyph of Evocation|r (Situational utility swaps)
• |cff00ff88Minor Glyph:|r |cff66ccffGlyph of Momentum|r (Blink in the direction you are moving while staying facing the boss)]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (T-6s -> 0s — Mega Alter Time + Combustion!)|r
1. |cff888888T-6s:|r Finish |cff66ccffEvocation|r (grants +15% |cffcc88ffInvoker's Energy|r for 60s!) -> cast |cff66ccffArcane Brilliance|r + |cff66ccffMolten Armor|r (+5% Crit!).
2. |cff888888T-2.5s:|r Pop |cff00ff88Potion of the Jade Serpent|r (+4,000 Int) -> pre-cast |cff66ccffPyroblast|r (hard-cast on pull!).
3. |cff00ff88Pull (0s):|r Apply |cff66ccffLiving Bomb|r -> cast |cff66ccffFireball|r until you get |cffcc88ffHeating Up|r -> cast |cff66ccffInferno Blast|r (guaranteed Crit -> turns Heating Up into |cffcc88ffPyroblast!|r Hot Streak!) -> pop |cff66ccffMirror Image|r + |cff66ccffPresence of Mind|r + |cff66ccffBerserking|r + |cff66ccffSynapse Springs|r -> press |cff66ccffAlter Time|r -> fire instant |cff66ccffPyroblast!|r + PoM |cff66ccffPyroblast!|r -> Alter Time snaps back -> fire instant |cff66ccffPyroblast!|r + PoM |cff66ccffPyroblast!|r -> cast |cff66ccffCombustion|r on the mega-Ignite!

|cffffd100SINGLE-TARGET ROTATION (Heating Up -> Hot Streak Chain!)|r
|cffffd1001.|r Maintain |cffcc88ffInvoker's Energy|r (+15% damage via Evocation) at 100% uptime!
|cffffd1002.|r Keep |cff66ccffLiving Bomb|r at 100% uptime (refresh in the last 1.5s / right after it explodes).
|cffffd1003.|r |cff00ff88Double-Proc Rule (Never Waste Heating Up!):|r When you have BOTH |cffcc88ffPyroblast!|r (Hot Streak) AND |cffcc88ffHeating Up|r active at the same time, cast |cff66ccffFireball|r AND immediately press instant |cff66ccffPyroblast!|r right as Fireball finishes — if Fireball crits, you instantly chain into another Pyroblast!
|cffffd1004.|r Whenever you have ONLY |cffcc88ffHeating Up|r (without Hot Streak), cast |cff66ccffInferno Blast|r (8s CD — 100% guaranteed Crit!) to instantly convert Heating Up into |cffcc88ffPyroblast!|r (Hot Streak).
|cffffd1005.|r Filler: cast |cff66ccffFireball|r (and spend 4-Set T16 |cffcc88ffFiery Adept|r +100% Crit procs on Pyroblast!).]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (Inferno Blast DoT Spread & Mega Combustion!)|r

|cffffd1001.|r |cff00ff882–4 Targets (Inferno Blast Spread — Unbeatable Cleave in MoP!):|r Build a massive |cffcc88ffIgnite|r + |cff66ccffPyroblast|r DoT + |cff66ccffLiving Bomb|r on your main target -> cast |cff66ccffInferno Blast|r (spreads Living Bomb, Ignite, Pyroblast DoT, AND |cff66ccffCombustion|r to 4 targets at once with Glyph!!).
|cffffd1002.|r |cff00ff885+ Stacked Targets (Heavy AoE):|r Drop |cff66ccffFlamestrike|r (ground fire DoT) -> spread |cff66ccffLiving Bomb|r + mega |cffcc88ffIgnite|r + |cff66ccffCombustion|r via |cff66ccffInferno Blast|r -> cast |cff66ccffDragon's Breath|r -> spam |cff66ccffFlamestrike|r / |cff66ccffArcane Explosion|r!]=],
[5] = [=[|cffffd100COOLDOWNS, MEGA COMBUSTION & RAID UTILITY|r
• |cffffd100Alter Time + Combustion Combo (90s CD w/ Glyph):|r Save |cffcc88ffPyroblast!|r (Hot Streak) + |cffcc88ffHeating Up|r -> wait for |cffa335eePurified Bindings|r / |cffa335eeKardris' Toxic Totem|r procs -> pop |cff66ccffPresence of Mind|r + |cff66ccffSynapse Springs|r -> press |cff66ccffAlter Time|r -> fire 2x instant Pyroblasts -> Alter Time snaps back -> fire 2x more instant Pyroblasts -> immediately cast |cff66ccffCombustion|r on the 200k+ Ignite tick (and spread it to all adds with |cff66ccffInferno Blast|r)!
• |cffffd1004-Set Tier 16 Synergy:|r Consuming Pyroblast! has a 10% chance to guarantee your next Pyroblast will critically strike — feeding massive back-to-back Ignites!
• |cffffd100Unmatched Raid Utility:|r |cff66ccffTime Warp|r (Raid Bloodlust/Heroism), |cff66ccffTemporal Shield|r (25s CD 100% self-heal), |cff66ccffGreater Invisibility|r (90% DR mechanic cheese), |cff66ccffIce Block|r, |cff66ccffSpellsteal|r, and |cff66ccffCounterspell|r.
|cffffd100RECOMMENDED FIRE MAGE MACROS|r

• |cffffd1001. Instant Combustion Snapshot:|r
|cff66ccff#showtooltip Combustion|r
|cff66ccff/stopcasting|r
|cff66ccff/cast Combustion|r
|cffccccccCancels your current Fireball cast so Combustion snapshots your peak Ignite immediately.|r

• |cffffd1002. Presence of Mind + Alter Time:|r
|cff66ccff#showtooltip Alter Time|r
|cff66ccff/cast Presence of Mind|r
|cff66ccff/cast Alter Time|r
|cffccccccSnapshots Heating Up + Pyroblast! procs and gives a free instant Pyroblast.|r

• |cffffd1003. Stopcasting Ice Block Toggle:|r
|cff66ccff#showtooltip Ice Block|r
|cff66ccff/stopcasting|r
|cff66ccff/cancelaura Ice Block|r
|cff66ccff/cast Ice Block|r
|cffccccccInstant panic immunity; press a second time to cancel Ice Block and resume DPS.|r

• |cffffd1004. Stopcasting Counterspell:|r
|cff66ccff#showtooltip Counterspell|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,exists][@target] Counterspell|r
|cffccccccCancels current Fireball cast to interrupt your focus target or current target.|r
]=],
[6] = [=[|cffffd100BIS GEAR LIST — FIRE MAGE (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHood of Swirling Senses|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Neck:|r |cffa335eeUntainted Guardian's Chain|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Norushen)|r
• |cffffd100Shoulders:|r |cffa335eeChronomancer Mantle|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Xing-Ho, Breath of Yu'lon|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeChronomancer Robes|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeBracers of Sonic Projection|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r
• |cffffd100Hands:|r |cffa335eeChronomancer Gloves|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeMiasmic Skullbelt|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Legs:|r |cffa335eeChronomancer Leggings|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Paragons)|r
• |cffffd100Feet:|r |cffa335eeToxic Tornado Treads|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Ring 1:|r |cffa335eePetrified Pennyroyal Ring|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Fallen Protectors)|r
• |cffffd100Ring 2:|r |cffa335eeSignet of the Dinomancers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Thok)|r
• |cffffd100Trinket 1:|r |cffa335eePurified Bindings of Immerseus|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Trinket 2:|r |cffa335eeKardris' Toxic Totem|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Main Hand:|r |cffa335eeImmaculately Preserved Wand|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Off-Hand:|r |cffa335eeRevelations of Y'Shaarj|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Trinkets:|r

   |cff66ccff»|r |cffa335eePurified Bindings of Immerseus|r |cffff8000[572 -> 588]|r — #1 BiS caster amplification trinket (Immerseus).
   |cff66ccff»|r |cffa335eeBlack Blood of Y'Shaarj|r |cffff8000[566 -> 582]|r — #2 BiS ramping Intellect proc trinket (Garrosh Hellscream).

• |cffffd100Weapons:|r

   |cff66ccff»|r |cffa335eeArcweaver Spell Sword|r |cffff8000[572 -> 588]|r — top 1H Warforged Main Hand (General Nazgrim).
   |cff66ccff»|r |cffa335eeJuggernaut's Power Core|r |cffff8000[572 -> 588]|r — top Warforged Off-Hand (Iron Juggernaut).
   |cff66ccff»|r |cffa335eeGaze of Arrogance|r |cffff8000[572 -> 588]|r — top 2H Staff option (Sha of Pride).

• |cffffd100Tier Sets & Off-Piece:|r Equip Tier 16 2-piece and 4-piece bonuses as soon as you get them, and always prioritise Tier pieces over higher ilvl non-set pieces:

   |cff66ccff»|r |cffa335eeLeggings of Furious Flame|r |cffff8000[566 -> 582]|r — ideal Heroic Tier 16 off-set piece.]=],
}

TG.TwinStarGuides["MAGE_Frost"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff66ccffIntellect|r > |cff00ff88Hit (15.00% / 5,100)|r > |cffff9933Haste (to 14,242)|r > |cffcc88ffMastery (Icicles)|r > |cffff9933Haste|r > |cffccccccCritical Strike (to 24% Shatter Cap)|r

|cffffd100HASTE & CRIT BREAKPOINTS (MoP 5.4.8)|r
• |cff00ff8814,242 Haste (50.00% Raid-Buffed Haste)|r (Main T16 / SoO BiS target with 5% Raid Haste — lowers Frostbolt & GCD to 1.0s during Icy Veins/Bloodlust and adds +5 extra Nether Tempest ticks; after 14,242 Haste, prioritize Mastery!)
• |cffcc88ff24.00% Crit (Shatter Cap)|r (Shatter grants 2x Crit + 50% = 100% Crit against Frozen / Fingers of Frost targets — NEVER gem or reforge Crit past ~24% raid-buffed!)
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge excess Crit (above 24% raid-buffed) into Spell Hit until 15.00% (5,100 rating; 4,760 for Draenei), then into Haste up to 14,242 rating, and dump remaining stats into Mastery!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Sinister Primal Diamond (Legendary DPS) / Burning Primal Diamond
• |cffff4444Red:|r Reckless Vermilion Onyx (+80 Int / +160 Haste) or Artful Vermilion Onyx (+80 Int / +160 Mastery — after 14,242 Haste) or Brilliant Primordial Ruby (+160 Int)
• |cffffd100Yellow:|r Quick Sun's Radiance (+320 Haste — until 14,242 Haste) or Fractured Sun's Radiance (+320 Mastery — after 14,242 Haste)
• |cff4488ffBlue:|r Lightning Wild Jade (+160 Haste / +160 Hit) or Sensei's Wild Jade (+160 Mastery / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Crane Wing | Cloak: +180 Int | Chest: +80 Stats | Bracers: +180 Int | Gloves: +170 Haste (or +170 Mastery) | Legs: Greater Cerulean Spellthread | Boots: Pandaren's Step | Weapon: Jade Spirit | Off-Hand: +165 Int
• |cff00ff88Consumables:|r Flask of the Warm Sun (+1,000 Int) | Mogu Fish Stew (+300 Int) | Potion of the Jade Serpent (+4,000 Int)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Int every 1m — aligns with Frozen Orb & Icy Veins!) + |cffffd100Tailoring|r (Lightweave Embroidery +2,000 Int proc) or |cffffd100Blacksmithing|r (+2 sockets = +640 Haste/Mastery)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Troll|r (Berserking +20% Haste — #1 Frost DPS!) > |cffccccccGoblin|r (+1% Haste) | Alliance: |cff00ff88Worgen|r (+1% Crit) / |cff00ff88Pandaren|r (2x Food = +300 Int) > |cffccccccDraenei|r (+1% Hit)]=],

[2] = [=[|cffffd100RECOMMENDED TALENTS (Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffIce Floes|r [3 charges, 20s recharge — #1 DPS choice for casting while moving!] or |cff66ccffBlazing Speed|r (emergency sprint when Blink isn't enough)
• |cffffd100T30:|r |cff66ccffTemporal Shield|r [15% DR for 4s + heals 100% of damage taken over 6s, off-GCD — #1 default choice!] or |cff66ccffIce Barrier|r (for surviving lethal one-shot hits)
• |cffffd100T45:|r |cff66ccffRing of Frost|r (10s AoE freeze) or |cff66ccffFrostjaw|r (8s silence + root)
• |cffffd100T60:|r |cff66ccffGreater Invisibility|r [90% DR for 3s + removes 2 DoTs like Mark of Arrogance on Sha of Pride!] or |cff66ccffCauterize|r (Cheat death — follow up with Ice Block!)
• |cffffd100T75 (SoO Heroic Cheatsheet):|r |cff66ccffLiving Bomb|r [ST & 2–3 spread targets: Norushen, Sha of Pride, Juggernaut, Dark Shaman, Nazgrim 10m, Malkorok, Thok, Paragons] | |cff66ccffNether Tempest|r [Fallen Protectors, Nazgrim 25m, Spoils, Siegecrafter HC] | |cff66ccffFrost Bomb|r [Immerseus HC, Galakras]
• |cffffd100T90:|r |cff66ccffInvocation|r [+15% Spell Damage for 1m — #1 default choice for mobility!] or |cff66ccffIncanter's Ward|r [Passive +6% damage — never activate it; ~3% behind Invocation for a simpler rotation]

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Icy Veins|r (Converts +20% Haste into +20% damage on Frostbolt, FFB & Ice Lance — prevents GCD capping during Bloodlust/Time Warp!)
• |cff66ccffGlyph of Cone of Cold|r (+200% Cone of Cold damage — #1 for short-lived add waves in SoO!)
• |cff66ccffGlyph of Water Elemental|r (ST fights — lets pet cast while moving!) / |cff66ccffGlyph of Splitting Ice|r (Cleave/AoE fights — Ice Lance & Icicles hit a 2nd target for 50% damage!)
• |cff00ff88Minor Glyph:|r |cff66ccffGlyph of Momentum|r (Blink in the direction you are moving while staying facing the boss)]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (Frozen Orb + Icy Veins + Alter Time!)|r
1. |cff888888T-5s:|r Activate |cff66ccffFrost Armor|r + |cff66ccffArcane Brilliance|r -> channel |cff66ccffEvocation|r for |cffcc88ffInvoker's Energy|r (+15% spell damage for 1m!).
2. |cff888888T-3s:|r Cast |cff66ccffMirror Image|r pre-pull (zero combat GCDs wasted!).
3. |cff888888T-2s:|r Pop |cff00ff88Potion of the Jade Serpent|r (+4,000 Int) -> pre-cast |cff66ccffFrostbolt|r -> cast |cff66ccffFrozen Orb|r -> apply |cff66ccffLiving Bomb|r or |cff66ccffNether Tempest|r (if running Frost Bomb, pre-cast Frost Bomb at T-1s -> Frozen Orb!).
4. |cff00ff88Pull & Alter Time:|r Spam |cff66ccffFrostbolt|r until you hold 2 charges of |cffcc88ffFingers of Frost|r + a |cffcc88ffBrain Freeze|r proc -> pop |cff66ccffIcy Veins|r -> wait for trinket procs -> pop |cff66ccffAlter Time|r -> dump all |cffcc88ffFingers of Frost|r & |cffcc88ffBrain Freeze|r procs before Alter Time expires, then dump the restored procs!

|cffffd100SINGLE-TARGET ROTATION (Mastery: Icicles & Shatter Priority!)|r
|cffffd1001.|r Keep |cffcc88ffInvoker's Energy|r at 100% uptime (refresh your Mage Bomb BEFORE recasting Evocation!).
|cffffd1002.|r Maintain |cff66ccffLiving Bomb|r / |cff66ccffNether Tempest|r (clip early whenever major trinkets / weapon enchants proc; otherwise refresh right before expiry).
|cffffd1003.|r Cast |cff66ccffFrozen Orb|r on cooldown (ideally when at 0 Fingers of Frost charges so rapid FoF procs aren't wasted!).
|cffffd1004.|r Cast Water Elemental |cff66ccffFreeze|r ONLY when rootable adds are present (raid bosses are immune to Freeze — hitting 2+ adds grants 2 Fingers of Frost charges!).
|cffffd1005.|r Cast instant |cff66ccffFrostfire Bolt|r immediately as soon as |cffcc88ffBrain Freeze|r procs (regardless of Fingers of Frost charges!).
|cffffd1006.|r Cast |cff66ccffIce Lance|r whenever you have 1 or 2 charges of |cffcc88ffFingers of Frost|r (do NOT manually dump 5 |cffcc88ffIcicles|r — gaining a 6th Icicle automatically launches a stored one!).
|cffffd1007.|r Filler: cast |cff66ccffFrostbolt|r (use |cff66ccffIce Floes|r while moving).]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (Shatter + Cone of Cold Combo!)|r

|cffffd1001.|r |cff00ff882–3 Spread Targets:|r Maintain |cff66ccffLiving Bomb|r on all targets and run your single-target priority (use pet |cff66ccffFreeze|r on 2 rootable adds for instant 2x Fingers of Frost!).
|cffffd1002.|r |cff00ff882–4 Stacked Targets (Cleave):|r Maintain |cff66ccffNether Tempest|r on all targets -> cast glyphed |cff66ccffCone of Cold|r (+200% damage!) on cooldown -> run single-target rotation with |cff66ccffGlyph of Splitting Ice|r (Ice Lance & Icicles cleave a 2nd target for 50% damage!).
|cffffd1003.|r |cff00ff885+ Stacked Targets (Heavy AoE):|r Cast |cff66ccffFrost Bomb|r on cooldown -> cast |cff66ccffFrozen Orb|r + glyphed |cff66ccffCone of Cold|r -> channel |cff66ccffBlizzard|r between Frost Bomb cooldowns. |cff00ff88Shatter Burst Combo:|r Cast |cff66ccffFrost Bomb|r -> cast |cff66ccffFlamestrike|r -> trigger pet |cff66ccffFreeze|r (or Frost Nova) right before Flamestrike & Frost Bomb land so both get full Shatter Crit!]=],
[5] = [=[|cffffd100COOLDOWNS, ALTER TIME EXTENSION & RAID UTILITY|r
• |cffffd100Icy Veins + Alter Time (26s Extension!):|r Pop |cff66ccffIcy Veins|r on cooldown -> wait for your major trinket procs (or until 6s remain on Icy Veins if trinkets delay) while holding 2 |cffcc88ffFingers of Frost|r + 1 |cffcc88ffBrain Freeze|r -> press |cff66ccffAlter Time|r -> dump all procs -> Alter Time resets Icy Veins (+6s = 26s total!), trinkets, and all your procs!
• |cffffd100Mirror Image (3m CD):|r Cast pre-pull (-3s) and on cooldown whenever images can attack for their full 30s duration.
• |cffffd100Unrivaled Kiting & Control:|r Combine |cff66ccffFrost Nova|r, |cff66ccffDeep Freeze|r, |cff66ccffRing of Frost|r, glyphed |cff66ccffCone of Cold|r, and |cff66ccffBlink|r to kite add waves effortlessly.
• |cffffd100Unmatched Raid Utility:|r |cff66ccffTime Warp|r (Raid Bloodlust/Heroism), |cff66ccffTemporal Shield|r (25s CD 100% self-heal off-GCD), |cff66ccffGreater Invisibility|r (90% DR & DoT removal), |cff66ccffIce Block|r, |cff66ccffSpellsteal|r, and |cff66ccffCounterspell|r.
|cffffd100RECOMMENDED FROST MAGE MACROS|r

• |cffffd1001. Water Elemental Freeze:|r
|cff66ccff#showtooltip Freeze|r
|cff66ccff/cast Freeze|r
|cffccccccBinds your Water Elemental's Freeze directly to your bar for instant 1–2x Fingers of Frost on rootable adds without interrupting your own cast.|r

• |cffffd1002. Blazing Speed / Ice Floes:|r
|cff66ccff#showtooltip|r
|cff66ccff/use Blazing Speed|r
|cff66ccff/use Ice Floes|r
|cffccccccSingle mobility keybind that casts whichever Tier 1 movement talent you currently have selected.|r

• |cffffd1003. Stopcasting Counterspell:|r
|cff66ccff#showtooltip Counterspell|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,exists][@target] Counterspell|r
|cffccccccCancels your current cast to interrupt your focus target or current target.|r

• |cffffd1004. Stopcasting Ice Block Toggle:|r
|cff66ccff#showtooltip Ice Block|r
|cff66ccff/stopcasting|r
|cff66ccff/cancelaura Ice Block|r
|cff66ccff/cast Ice Block|r
|cffccccccCancels cast for instant immunity; press again to cancel Ice Block immediately.|r
]=],
[6] = [=[|cffffd100BIS GEAR LIST — FROST MAGE (5.4.8)|r
• |cffffd100Head:|r |cffa335eeEbon Ritual Hood|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Neck:|r |cffa335eeUntainted Guardian's Chain|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Norushen)|r
• |cffffd100Shoulders:|r |cffa335eeChronomancer Mantle|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Xing-Ho, Breath of Yu'lon|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeChronomancer Robes|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeAvool's Ancestral Bracers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Hands:|r |cffa335eeChronomancer Gloves|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeBelt of Ominous Trembles|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Legs:|r |cffa335eeChronomancer Leggings|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Paragons)|r
• |cffffd100Feet:|r |cffa335eeBone-Inlaid Sandals|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Ring 1:|r |cffa335eeExtinguished Ember of Galakras|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Ring 2:|r |cffa335eeSignet of the Dinomancers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Thok)|r
• |cffffd100Trinket 1:|r |cffa335eePurified Bindings of Immerseus|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Trinket 2:|r |cffa335eeKardris' Toxic Totem|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Main Hand:|r |cffa335eeRik'kal's Bloody Scalpel|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r
• |cffffd100Off-Hand:|r |cffa335eeRevelations of Y'Shaarj|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Main Trinket:|r

   |cff66ccff»|r |cffa335eePurified Bindings of Immerseus|r |cffff8000[572 -> 588]|r — #1 mandatory BiS amplification trinket (Immerseus).

• |cffffd100Secondary Trinket Options:|r

   |cff66ccff»|r |cffa335eeKardris' Toxic Totem|r |cffff8000[572 -> 588]|r — #2 BiS Multistrike trinket; no passive stats so easy to swap without reforging.
   |cff66ccff»|r |cffa335eeBlack Blood of Y'Shaarj|r |cffff8000[566 -> 582]|r — equal to Kardris at same ilvl; snapshot Living Bomb / Nether Tempest at 10 stacks.
   |cff66ccff»|r |cffa335eeFrenzied Crystal of Rage|r |cffff8000[572 -> 588]|r — situational Cleave trinket (or single-target if 12+ ilvl higher).

• |cffffd100Weapons:|r

   |cff66ccff»|r |cffa335eeArcweaver Spell Sword|r |cffff8000[572 -> 588]|r — top 1H Warforged Main Hand (General Nazgrim).
   |cff66ccff»|r |cffa335eeJuggernaut's Power Core|r |cffff8000[572 -> 588]|r — top Warforged Off-Hand (Iron Juggernaut).
   |cff66ccff»|r |cffa335eeGaze of Arrogance|r |cffff8000[572 -> 588]|r — top 2H Staff option (Sha of Pride).

• |cffffd100Tier Sets & Off-Pieces:|r T16 2pc is mandatory; T16 4pc is ~2% passive DPS (Warforged off-pieces can beat 4pc):

   |cff66ccff»|r |cffa335eeLeggings of Furious Flame|r |cffff8000[566 -> 582]|r — ideal Heroic Tier 16 off-set piece.]=],
}

TG.TwinStarGuides["MONK_Brewmaster"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff00ff88Expertise (15.00% / 5,100)|r > |cff00ff88Hit (7.50% / 2,550)|r > |cffcc88ffMastery (25-Man Survival)|r / |cffff9933Critical Strike (10-Man / Elusive Brew)|r > |cff00ff96Agility|r > |cffff9933Haste (4,000 – 10,000 Comfort)|r
• |cff66ccffWhy 15% Expertise First?|r Zero parries on |cff66ccffKeg Smash|r and |cff66ccffJab|r guarantees 100% |cffcc88ffShuffle|r (+20% Parry & +20% Stagger) and |cffcc88ffPurifying Brew|r Chi generation!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge excess Haste (above ~6,500–9,000 comfort) into Expertise hard cap (15.00% / 5,100 rating; 4,760 with weapon racial) and Hit (7.50% / 2,550 rating; 2,210 Draenei), then into Mastery (25HC progression) or Critical Strike (10HC / DPS).

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Indomitable Primal Diamond (Legendary Tank) / Agile Primal Diamond (10HC / Farm DPS)
• |cffff4444Red:|r Keen Vermilion Onyx (+160 Exp / +160 Mastery), Crafty Vermilion Onyx (+160 Exp / +160 Crit) or Delicate Primordial Ruby (+160 Agi)
• |cffffd100Yellow:|r Fractured Sun's Radiance (+320 Mastery — 25HC Survival) or Smooth Sun's Radiance (+320 Crit — 10HC / Elusive Brew)
• |cff4488ffBlue:|r Sensei's Wild Jade (+160 Mastery / +160 Hit) or Puissant Wild Jade (+160 Mastery / +120 Stam)

• |cff66ccffEnchants:|r Shoulders: Greater Tiger Claw | Cloak: +180 Crit (or +300 Stam) | Chest: +80 Stats (or +300 Stam) | Bracers: +180 Agi (or +170 Dodge) | Gloves: +170 Expertise (or +170 Mastery) | Legs: Ironscale Leg Armor (or Shadowleather Leg Armor) | Boots: Blurred Speed (+140 Agi + Run Speed) | Weapons (DW): 2x Dancing Steel (or River's Song)
• |cff00ff88Consumables:|r Flask of Spring Blossoms (+1,000 Agi) or Flask of the Earth (+1,500 Stam) | Sea Mist Rice Noodles (+300 Agi) | Potion of the Mountains / Virmen's Bite

|cffffd100TANK GEMMING STRATEGY — WHY & WHEN TO SWAP|r
• |cff66ccffWhy Two Setups?|r Brewmasters balance two core mechanics: Mastery strengthens physical |cff66ccffStagger|r smoothing, while Crit generates |cff66ccffElusive Brew|r stacks:
• |cffff993325HC Progression (Tank Survival):|r Stack Mastery > Crit so heavy boss melee hits are smoothed safely into Stagger.
• |cff00ff8810HC / Farm (Tank DPS):|r Stack Crit > Mastery for near-100% Elusive Brew dodge uptime and huge Keg Smash / Rushing Jade Wind DPS.

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Blacksmithing|r (+2 sockets = +640 Mastery/Crit or +480 Stam) + |cffffd100Engineering|r (Synapse Springs +1,920 Agi + Phase Fingers +2,880 Dodge + Nitro Boosts) or |cffffd100Leatherworking|r (+750 Stam bracer enchant)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Orc|r (Blood Fury +4,514 AP + +1% Axe/Fist Exp) / |cff00ff88Pandaren|r (2x Food = +300 Agi/Stam) | Alliance: |cff00ff88Night Elf|r (+2% Dodge) / |cff00ff88Human|r (+1% Sword/Mace Exp) / |cff00ff88Dwarf|r (Stoneform -10% Damage Taken)
• |cffffd10025HC Progression vs 10HC Farm:|r |cffff993325HC Prog:|r Stack Mastery > Crit for physical Stagger smoothing on hard-hitting bosses. |cff00ff8810HC Farm:|r Stack Crit > Mastery for maximum Elusive Brew uptime and Keg Smash / RJW DPS.
]=],

[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffTiger's Lust|r [30s CD — clears roots/snares + 70% sprint for 6s on self or ally — #1 default!] or |cff66ccffCelerity|r (+1 Roll charge & -5s recharge)
• |cffffd100T30:|r |cff66ccffChi Wave|r [15s CD free smart-heal + damage bounce — #1 default!] or |cff66ccffChi Burst|r (30s CD 40-yd cone AoE heal/damage for stacked raids)
• |cffffd100T45:|r |cff66ccffAscension|r [+1 max Chi (5) & +15% Energy regen — #1 for safely pooling Chi for Purifying Brew & Guard!] or |cff66ccffChi Brew|r [45s CD — instant 2 Chi + 5 Elusive Brew stacks for boss/add pickups!] / |cff66ccffPower Strikes|r
• |cffffd100T60:|r |cff66ccffCharging Ox Wave|r (30s CD 30-yd 3s stun) | |cff66ccffLeg Sweep|r (45s CD 5-yd 5s stun) | |cff66ccffRing of Peace|r (AoE disarm/silence)
• |cffffd100T75:|r |cff66ccffDampen Harm|r [-50% damage on next 3 hits >=20% HP, 1.5m CD — works on BOTH physical & magic spikes!] or |cff66ccffDiffuse Magic|r [-90% magic damage for 6s + clears all magic debuffs!] / |cff66ccffHealing Elixirs|r (passive 15% self-heal on Brew/Tea)
• |cffffd100T90:|r |cff66ccffInvoke Xuen, the White Tiger|r [3m CD — #1 ST & cleave DPS; Xuen taking hits also grants you Vengeance!] or |cff66ccffRushing Jade Wind|r [Instant non-channeled Spinning Crane Kick — #1 for 3+ target AoE!]

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Fortifying Brew|r (Increases Fortifying Brew DR from 20% to 25% for 10% instead of 20% max HP — great for proactive mitigation!)
• |cff66ccffGlyph of Zen Meditation|r (Lets you move while channeling Zen Meditation — prevents accidental movement cancels!)
• |cff66ccffGlyph of Enduring Healing Sphere|r (Greatly extends Gift of the Ox sphere duration so you can stockpile healing orbs for heavy spikes!) / |cff66ccffGlyph of Fortuitous Spheres|r / |cff66ccffGlyph of Touch of Death|r (0 Chi cost)
• |cff00ff88Minor Glyphs:|r |cff66ccffGlyph of Spirit Roll|r + |cff66ccffGlyph of Water Roll|r]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (MoP 5.4.8 — Ox Statue + Shuffle + Power Guard!)|r
1. |cff888888T-10s:|r Activate |cff66ccffStance of the Sturdy Ox|r + |cff66ccffLegacy of the Emperor|r -> place |cff66ccffSummon Black Ox Statue|r near the raid (triggers raid smart-Guards & enables AoE taunt via Provoke!).
2. |cff888888T-1s:|r Pop |cff00ff88Potion of the Mountains|r (+4,000 Armor) or |cff00ff88Virmen's Bite|r (+4,000 Agi) -> pull with |cff66ccffKeg Smash|r (2 Chi) -> cast |cff66ccffBlackout Kick|r immediately to activate |cffcc88ffShuffle|r (+20% Parry & +20% Stagger)!
3. |cff00ff88Buff Setup:|r Cast |cff66ccffTiger Palm|r (activates |cffcc88ffTiger Power|r 30% armor ignore & |cffcc88ffPower Guard|r +15% Guard) -> cast |cff66ccffGuard|r.

|cffffd100SINGLE-TARGET TANKING & ACTIVE MITIGATION PRIORITY|r
|cffffd1001.|r Keep |cffcc88ffShuffle|r (+20% Parry & +20% Stagger) at 100% uptime via |cff66ccffBlackout Kick|r (its duration stacks up to 2 minutes!).
|cffffd1002.|r Purify heavy |cffcc88ffStagger|r damage with off-GCD |cff66ccffPurifying Brew|r (1 Chi, 1s CD — clear Yellow/Red Stagger right after big boss hits!).
|cffffd1003.|r Chi Builders (never overcap Chi!): |cff66ccffKeg Smash|r strictly on cooldown (8s CD, grants 2 Chi + applies |cffcc88ffWeakened Blows|r & |cffcc88ffDizzying Haze|r) -> |cff66ccffExpel Harm|r whenever below 100% HP (no CD & resets below 35% HP via |cffcc88ffDesperate Measures|r!) -> |cff66ccffJab|r (primary Energy dump).
|cffffd1004.|r Cast |cff66ccffGuard|r on cooldown or before heavy hits (ALWAYS ensure |cffcc88ffPower Guard|r from Tiger Palm is active first for +15% shield + 30% increased self-healing!).
|cffffd1005.|r Filler: |cff66ccffChi Wave|r (15s CD) & free |cff66ccffTiger Palm|r (0 Energy, 0 CD — keeps Tiger Power & Power Guard active).]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE TANKING (Keg Smash + Rushing Jade Wind + Statue Taunt!)|r

|cffffd1001.|r |cff00ff88Maintain Shuffle First:|r Always keep |cffcc88ffShuffle|r active via |cff66ccffBlackout Kick|r before spending Chi on AoE damage.
|cffffd1002.|r |cff00ff882 Targets:|r Run your single-target rotation while switching targets for threat.
|cffffd1003.|r |cff00ff883+ Targets (AoE):|r Cast |cff66ccffKeg Smash|r on cooldown (hits all enemies within 8 yds + applies |cffcc88ffDizzying Haze|r) -> cast |cff66ccffRushing Jade Wind|r (or channel |cff66ccffSpinning Crane Kick|r) -> cast |cff66ccffBreath of Fire|r on Dizzying Haze targets ONLY when Shuffle is safely stacked and you have spare Chi!
|cffffd1004.|r |cff00ff88AoE Taunt Trick:|r Cast |cff66ccffProvoke|r directly on your |cff66ccffBlack Ox Statue|r to taunt ALL enemies within 8 yds of the statue onto you!]=],
[5] = [=[|cffffd100BREWMASTER COOLDOWNS, ELUSIVE BREW & RAID UTILITY|r
• |cffffd100Elusive Brew (6s CD, off-GCD):|r +30% Dodge for 1s per stack (up to 15 stacks from auto-attack crits) — pop at 6+ stacks BEFORE heavy melee strings (do not cap at 15 stacks!).
• |cffffd100Fortifying Brew (3m CD):|r +20% max HP, -20% all damage taken, and +20% Stagger for 20s (25% DR / +10% HP w/ Glyph) — use preemptively and pair with |cff66ccffPurifying Brew|r!
• |cffffd100Zen Meditation (3m CD):|r -90% damage taken for 8s (breaks on melee hit — best for massive raid magic phases or soaking one big hit; |cff66ccffGlyph of Zen Meditation|r lets you move while channeling!).
• |cffffd100Avert Harm (3m CD):|r Redirects 20% of damage taken by allies within 10 yds to you for 6s (can be Staggered, or completely negated if a Paladin casts |cff66ccffHand of Protection|r on you!).
• |cffffd100Gift of the Ox & Touch of Death:|r Strafe over spawned healing orbs whenever injured; use |cff66ccffTouch of Death|r (0 Chi w/ Glyph) to execute adds below your max HP.
• |cffffd100Raid Utility:|r |cff66ccffLegacy of the Emperor|r (+5% Stats), |cff66ccffSpear Hand Strike|r (15s interrupt), |cff66ccffClash|r (gap closer + AoE stun), |cff66ccffDetox|r, and |cff66ccffTiger's Lust|r.
|cffffd100RECOMMENDED BREWMASTER MACROS|r

• |cffffd1001. Provoke + Shift Statue AoE Taunt:|r
|cff66ccff#showtooltip Provoke|r
|cff66ccff/target [mod:shift] Black Ox Statue|r
|cff66ccff/cast Provoke|r
|cff66ccff/targetlasttarget [mod:shift]|r
|cffccccccTaunts your target normally, or pulses an AoE taunt from your Black Ox Statue when holding Shift.|r

• |cffffd1002. Cancel Hand of Protection:|r
|cff66ccff/cancelaura Hand of Protection|r
|cffccccccRemoves Hand of Protection immediately so the boss stays on you.|r

• |cffffd1003. Mouseover Detox:|r
|cff66ccff#showtooltip Detox|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Detox|r
|cffccccccDispels Poison/Disease on mouseover raid frames.|r]=],
[6] = [=[|cffffd100BIS GEAR LIST — BREWMASTER MONK (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHood of Blackened Tears|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Neck:|r |cffa335eeGleaming Eye of the Devilsaur|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Thok)|r
• |cffffd100Shoulders:|r |cffa335eeShoulderguards of Seven Sacred Seals|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Qian-Le, Courage of Niuzao|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeRobes of the Blackened Watcher|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Norushen)|r
• |cffffd100Wrists:|r |cffa335eeLaser Burn Bracers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Hands:|r |cffa335eeGloves of the Golden Protector|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Norushen)|r
• |cffffd100Waist:|r |cffa335eeCord of Black Dreams|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Legs:|r |cffa335eeLegguards of Seven Sacred Seals|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Paragons)|r
• |cffffd100Feet:|r |cffa335eeUnrepentant Heels|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Ring 1:|r |cffa335eeReality Ripper Ring|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Norushen)|r
• |cffffd100Ring 2:|r |cffa335eeRing of Restless Energy|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Trinket 1:|r |cffa335eeHaromm's Talisman|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Trinket 2:|r |cffa335eeThok's Tail Tip|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Thok)|r
• |cffffd100Main Hand:|r |cffa335eeSoftfoot's Last Resort|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Fallen Protectors)|r
• |cffffd100Off-Hand:|r |cffa335eeSoftfoot's Last Resort|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Fallen Protectors)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Trinkets:|r

   |cff66ccff»|r |cffa335eeTicking Ebon Detonator|r |cffff8000[572 -> 588]|r — #1 BiS Agility/Crit proc trinket (Blackfuse).
   |cff66ccff»|r |cffa335eeVial of Living Corruption|r |cffff8000[572 -> 588]|r — #2 BiS cooldown reduction trinket (Malkorok).

• |cffffd100Weapons (Crit vs Mastery):|r Dual-wielding and 2H are very close in threat and DPS:

   |cff66ccff»|r |cffa335eeHellscream's Cleaver|r |cffff8000[582 Heroic Heirloom]|r — ideal 1H Heirloom for Critical Strike (x2).
   |cff66ccff»|r |cffa335eeKorven's Crimson Crescent|r |cffff8000[572 -> 588]|r — realistic Warforged 1H for Critical Strike (x2).
   |cff66ccff»|r |cffa335eeHellscream's Pig Sticker|r |cffff8000[582 Heroic Heirloom]|r — ideal 2H Heirloom Polearm for Mastery.
   |cff66ccff»|r |cffa335eeHalberd of Inner Shadows|r |cffff8000[572 -> 588]|r — realistic Warforged 2H Polearm for Mastery.

• |cffffd100Tier Sets & Off-Piece:|r 4pc Tier 16 is very strong; all 5 T16 pieces work for Crit, while Mastery prefers a Warforged off-set shoulder:

   |cff66ccff»|r |cffa335eeShoulderguards of the Righteous Stand|r |cffff8000[572 -> 588]|r — top Warforged Mastery off-set shoulders.]=],
}

TG.TwinStarGuides["MONK_Mistweaver"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff66ccffIntellect|r > |cff00ff88Spirit (to Comfort)|r > |cffff9933Haste (to Breakpoint)|r > |cffff9933Critical Strike|r > |cffcc88ffMastery (Gift of the Serpent)|r > |cffff9933Haste|r
• |cff66ccffWhy Crit #1 Throughput Stat after Haste Cap?|r Every heal that Crits has a 50% chance to generate an extra stack of |cffcc88ffMana Tea|r (which restores 4% of your max Mana per stack!) — making Critical Strike both your strongest throughput stat AND an endless Mana engine!

|cffffd100HASTE BREAKPOINTS (MoP 5.4.8 — With 5% Raid Haste)|r
• |cffcccccc3,145 Haste|r (Starter Cap — +2 extra Renewing Mist ticks & +1 extra Enveloping Mist tick)
• |cff00ff886,141 Haste|r (Main T16 / SoO BiS Cap — +3 extra Renewing Mist ticks & +2 extra Enveloping Mist ticks -> then stack Crit!)
• |cff00ff889,158 Haste|r (25HC WF High-Gear Cap — +4 extra Renewing Mist ticks; best in full 572 WF gear -> then stack Crit!)
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Mastery into Spirit until comfortable mana regen (~10,000–13,000 Spirit — Mistweavers need less Spirit than other healers thanks to Mana Tea!), reach your target Haste breakpoint (6,141 or 9,158), and dump everything else into Critical Strike!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Courageous Primal Diamond (Legendary Healer) / Revitalizing Primal Diamond
• |cffff4444Red:|r Potent Vermilion Onyx (+80 Int / +160 Crit) or Brilliant Primordial Ruby (+160 Int)
• |cffffd100Yellow:|r Smooth Sun's Radiance (+320 Crit — main gem after Haste cap) or Quick Sun's Radiance (+320 Haste — to reach 6,141 / 9,158 cap)
• |cff4488ffBlue:|r Misty Wild Jade (+160 Crit / +160 Spirit) or Purified Imperial Amethyst (+80 Int / +160 Spirit)

• |cff66ccffEnchants:|r Shoulders: Greater Crane Wing | Cloak: +180 Int | Chest: +80 Stats (or +300 Spirit) | Bracers: +180 Int | Gloves: +170 Haste (or +170 Mastery) | Legs: Greater Pearlescent Spellthread | Boots: Pandaren's Step | Weapon: Jade Spirit | Off-Hand: +165 Int
• |cff00ff88Consumables:|r Flask of the Warm Sun (+1,000 Int) or Falling Leaves (+1,000 Spirit) | Mogu Fish Stew (+300 Int) | Master Mana Potion / Potion of Focus

|cffffd100HEALER GEMMING & SPIRIT — WHY & WHEN TO SWAP|r
• |cff66ccffWhy Two Setups?|r Mistweavers generate massive mana from |cff66ccffMana Tea|r (which scales with Crit!), allowing much lower Spirit than other healers:
• |cffff993325HC Progression (Healer Mana):|r Hit the 9,158 Haste breakpoint with comfortable Spirit (~9–10k) for sustained Renewing Mist + Uplift spam.
• |cff00ff8810HC / Farm (Healer Throughput):|r Run low Spirit (~7–8k) + full Crit gems for huge Mana Tea returns, Eminence & Fistweaving throughput.

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Tailoring|r (Darkglow Embroidery +3,000 Spirit proc) + |cffffd100Blacksmithing|r (+2 sockets = +640 Crit/Haste) or |cffffd100Engineering|r (Synapse Springs +1,920 Int every 1m — aligns with Revival!)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Troll|r (Berserking +20% Haste) / |cff00ff88Pandaren|r (2x Food = +300 Int) | Alliance: |cff00ff88Pandaren|r (+300 Int) / |cff00ff88Human|r (+3% Spirit) / |cff00ff88Worgen|r (+1% Crit)
• |cffffd10025HC Progression vs 10HC Farm:|r |cffff993325HC Prog:|r Hit 9,158 Haste breakpoint with comfortable Spirit for sustained Uplift/Revival phases. |cff00ff8810HC Farm:|r Low Spirit (~7–8k via Mana Tea) + full Crit gems for huge Eminence & Fistweaving throughput.
]=],

[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffTiger's Lust|r [30s CD — clears roots/snares + 70% sprint for 6s on self or ally — #1 default!] or |cff66ccffCelerity|r (+1 Roll / Chi Torpedo charge & -5s recharge)
• |cffffd100T30:|r |cff66ccffChi Wave|r [15s CD free smart-heal bounce — #1 in 10-man!] or |cff66ccffChi Burst|r [30s CD 40-yd cone AoE heal — #1 in 25-man & stacked fights!]
• |cffffd100T45:|r |cff66ccffChi Brew|r [45s CD — instant 2 Chi + 2 Mana Tea stacks — #1 on-demand Uplift burst!] or |cff66ccffAscension|r (+15% max Mana & +1 Chi) / |cff66ccffPower Strikes|r (extra Chi every 20s; strong w/ Courageous Primal Diamond)
• |cffffd100T60:|r |cff66ccffLeg Sweep|r (45s CD 5s AoE stun) | |cff66ccffCharging Ox Wave|r (30s CD 3s ranged stun) | |cff66ccffRing of Peace|r (AoE disarm/silence)
• |cffffd100T75:|r |cff66ccffDiffuse Magic|r [-90% magic damage for 6s + clears all magic debuffs, 1.5m CD — #1 raid survival!] or |cff66ccffDampen Harm|r (-50% damage on next 3 hits >=20% HP)
• |cffffd100T90:|r |cff66ccffInvoke Xuen, the White Tiger|r [3m CD — heals nearby allies via Eminence for 45s — strong smart-healing CD!] or |cff66ccffChi Torpedo|r [Roll through stacked raid members for huge zero-mana AoE healing!]

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Renewing Mists|r (Renewing Mist jumps to the farthest injured player within 40 yds instead of nearest within 20 yds — huge on spread fights!)
• |cff66ccffGlyph of Targeted Expulsion|r (Lets you cast Expel Harm on allies for 50% healing — great instant Chi builder!)
• |cff66ccffGlyph of Zen Meditation|r (Lets you move while channeling Zen Meditation to soak mechanics safely!)
• |cff66ccffGlyph of Detox|r (Heals target on successful dispel) / |cff66ccffGlyph of Spinning Crane Kick|r (100% move speed while channeling — note: Glyph of Mana Tea was removed in 5.4!)
• |cff00ff88Minor Glyphs:|r |cff66ccffGlyph of Spirit Roll|r + |cff66ccffGlyph of Water Roll|r]=],
[3] = [=[|cffffd100PRE-PULL SETUP & FISTWEAVING ENGINE (MoP 5.4.8 — Statue + Muscle Memory)|r
1. |cff888888T-10s:|r Activate |cff66ccffStance of the Wise Serpent|r + |cff66ccffLegacy of the Emperor|r -> place |cff66ccffSummon Jade Serpent Statue|r near the raid (mirrors 25% of your damage via |cffcc88ffEminence|r & copies your Soothing Mist at 50% power!).
2. |cff00ff88Low-Damage Fistweaving:|r Cast |cff66ccffExpel Harm|r on CD (1 Chi) + |cff66ccffJab|r -> ALWAYS consume |cffcc88ffMuscle Memory|r (+150% damage + 4% mana restore!) on |cff66ccffBlackout Kick|r (keep |cffcc88ffSerpent's Zeal|r up 100%) or |cff66ccffTiger Palm|r (keep |cffcc88ffTiger Power|r up 100% & stack |cffcc88ffVital Mists|r to 5 for a free instant |cff66ccffSurging Mist|r!).

|cffffd100SINGLE-TARGET & TANK HEALING PRIORITY|r
|cffffd1001.|r Channel |cff66ccffSoothing Mist|r on the injured target (while channeling, |cff66ccffEnveloping Mist|r & |cff66ccffSurging Mist|r become instant-cast and land automatically on your Soothing Mist target!).
|cffffd1002.|r Moderate/High Damage: apply 3-Chi |cff66ccffEnveloping Mist|r (massive single-target HoT) during Soothing Mist.
|cffffd1003.|r Emergency Spike: cast instant 5-stack |cffcc88ffVital Mists|r |cff66ccffSurging Mist|r, or channel |cff66ccffSoothing Mist|r -> instant |cff66ccffSurging Mist|r (generates 1 Chi).
|cffffd1004.|r Movement Healing: place |cff66ccffHealing Spheres|r (0.5s GCD) directly under moving/injured players (expired spheres still smart-heal nearby allies for 50%!).]=],
[4] = [=[|cffffd100RAID & AOE HEALING PRIORITY (Renewing Mist + Thunder Focus Tea + Uplift!)|r

|cffffd1001.|r |cff00ff88Renewing Mist on Cooldown:|r Cast |cff66ccffRenewing Mist|r strictly on cooldown (8s CD, 1 Chi — jumps 3 times to injured allies!).
|cffffd1002.|r |cff00ff88Thunder Focus Tea + Uplift Extension (45s CD):|r Before heavy raid-wide damage, pop off-GCD |cff66ccffThunder Focus Tea|r (1 Chi) -> cast |cff66ccffUplift|r to refresh |cff66ccffRenewing Mist|r duration on ALL active targets (lets you blanket 14–16 players simultaneously!).
|cffffd1003.|r |cff00ff88Uplift Spam & Chi Generation:|r Spend 2 Chi on |cff66ccffUplift|r whenever multiple Renewing Mist targets take damage -> build rapid Chi via |cff66ccffRenewing Mist|r, |cff66ccffExpel Harm|r, |cff66ccffChi Brew|r, |cff66ccffSoothing Mist|r + |cff66ccffSurging Mist|r, or |cff66ccffSpinning Crane Kick|r (generates 1 Chi when hitting 3+ combined allies/enemies — great on stacked movement!).]=],
[5] = [=[|cffffd100HEALING COOLDOWNS, MANA TEA & RAID UTILITY|r
• |cffffd100Revival (3m CD):|r Instant raid-wide smart-heal with 100-yd vision range that ALSO dispels all Magic, Poison, and Disease effects — coordinate with other healers for major raid spikes or mass-dispels!
• |cffffd100Life Cocoon (2m CD):|r Places a large absorb shield on a tank/target for 12s and increases all your healing on them by +50% while active.
• |cffffd100Invoke Xuen, the White Tiger (3m CD):|r 45s smart-healing CD via |cffcc88ffEminence|r — use during heavy sustained raid damage.
• |cffffd100Mana Tea Management (No Glyph in 5.4!):|r Every 4 Chi spent grants 1 stack of |cff66ccffMana Tea|r (Crit chance doubles stacks gained; up to 20 stacks). Channel |cff66ccffMana Tea|r during low-damage windows (restores 4% max mana per 0.5s tick!).
• |cffffd100Raid Utility & Survival:|r |cff66ccffLegacy of the Emperor|r (+5% Stats), |cff66ccffDetox|r (8s Magic/Poison/Disease dispel), |cff66ccffSpear Hand Strike|r (15s interrupt), |cff66ccffTiger's Lust|r, |cff66ccffDiffuse Magic|r, and |cff66ccffZen Meditation|r.
|cffffd100RECOMMENDED MISTWEAVER MACROS|r

• |cffffd1001. Mouseover Soothing Mist:|r
|cff66ccff#showtooltip Soothing Mist|r
|cff66ccff/cast [@mouseover,help,nodead][@target,help,nodead][@player] Soothing Mist|r
|cffccccccHeals mouseover raid frames while keeping the boss targeted for Jab/Tiger Palm Fistweaving.|r

• |cffffd1002. Mouseover Life Cocoon / Detox:|r
|cff66ccff#showtooltip Life Cocoon|r
|cff66ccff/cast [@mouseover,help,nodead][@target,help,nodead][@player] Life Cocoon|r
|cffccccccInstant external CD on mouseover (use the same template for Renewing Mist, Enveloping Mist & Detox).|r

• |cffffd1003. Focus / Target Spear Hand Strike:|r
|cff66ccff#showtooltip Spear Hand Strike|r
|cff66ccff/cast [@focus,exists][@target] Spear Hand Strike|r
|cffccccccMelee interrupt on your focus target or current target while Fistweaving.|r

• |cffffd1004. Stopcasting Revival:|r
|cff66ccff#showtooltip Revival|r
|cff66ccff/stopcasting|r
|cff66ccff/cast Revival|r
|cffccccccCancels current channel so raid-wide Revival heal + mass dispel lands immediately.|r
]=],
[6] = [=[|cffffd100BIS GEAR LIST — MISTWEAVER MONK (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHelm of Seven Sacred Seals|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeNecklace of Fading Light|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Shoulders:|r |cffa335eeMantle of Seven Sacred Seals|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Jina-Kang, Kindness of Chi-Ji|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeVest of Seven Sacred Seals|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeBracers of Purified Spirit|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Hands:|r |cffa335eeHandwraps of Seven Sacred Seals|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeDragonmaw Emergency Strap|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Legs:|r |cffa335eeLegwraps of Seven Sacred Seals|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Paragons)|r
• |cffffd100Feet:|r |cffa335eeSalt Water Sandals|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Ring 1:|r |cffa335eeLaser-Slice Signet|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Ring 2:|r |cffa335eeSeal of Eternal Sorrow|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Trinket 1:|r |cffa335eePrismatic Prison of Pride|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Trinket 2:|r |cffa335eeThok's Acid-Grooved Tooth|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Thok)|r
• |cffffd100Main Hand:|r |cffa335eeHellscream's Warmace|r |cffff8000[582 Heroic Heirloom]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Off-Hand:|r |cffa335eeRevelations of Y'Shaarj|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Trinkets (3-Way Tie):|r Any two of these three trinkets are equally strong for Mistweaver:

   |cff66ccff»|r |cffa335eePrismatic Prison of Pride|r |cffff8000[572 -> 588]|r — top static Spirit and stat amplification (Sha of Pride).
   |cff66ccff»|r |cffa335eeThok's Acid-Grooved Tooth|r |cffff8000[572 -> 588]|r — smart AoE cleave heal proc (Thok).
   |cff66ccff»|r |cffa335eeNazgrim's Burnished Insignia|r |cffff8000[572 -> 588]|r — multistrike healing proc (Nazgrim).


• |cffffd100Weapons (Item Level First — 1H + Off-Hand vs. 2H Staff):|r

   |cff66ccff»|r |cffa335eeHellscream's Warmace|r |cffff8000[582 Heroic Heirloom]|r — #1 1H Heirloom Mace (Garrosh).
   |cff66ccff»|r |cffa335eeRik'kal's Bloody Scalpel|r |cffff8000[572 -> 588]|r — top Warforged 1H Dagger (Paragons).
   |cff66ccff»|r |cffa335eeKardris' Scepter|r |cffff8000[572 -> 588]|r — top Warforged 1H Mace (Dark Shamans).
   |cff66ccff»|r |cffa335eeJuggernaut's Power Core|r |cffff8000[572 -> 588]|r — top Warforged Off-Hand (Iron Juggernaut).
   |cff66ccff»|r |cffa335eeRevelations of Y'Shaarj|r |cffff8000[572 -> 588]|r — strong Warforged Off-Hand alternative (Garrosh).
   |cff66ccff»|r |cffa335eeGaze of Arrogance|r |cffff8000[572 -> 588]|r — top Warforged 2H Staff (Sha of Pride).
• |cffffd100Set Bonuses & Gearing:|r Always prioritise Tier pieces over higher ilvl non-set items. Replace your Tier 15 4pc as soon as you acquire Tier 16 2pc, and keep both 2pc bonuses active until you collect 4 pieces of Tier 16.]=],
}

TG.TwinStarGuides["MONK_Windwalker"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff00ff96Agility|r > |cff00ff88Hit (7.50% / 2,550)|r = |cff00ff88Expertise (7.50% / 2,550)|r > |cffff9933Haste (to ~12,000–13,500 Comfort)|r > |cffff9933Critical Strike|r > |cffcc88ffMastery (Bottled Fury)|r
• |cff66ccffWhy Haste -> Crit -> Mastery in 5.4.8?|r With |cffa335eeRune of Re-Origination|r removed/nerfed in SoO and |cffa335eeAssurance of Consequence|r + |cffa335eeHaromm's Talisman|r / |cffa335eeTicking Ebon Detonator|r, stacking Haste up to ~12,000–13,500 rating gives seamless Energy regeneration & Chi generation without Energy-capping during Energizing Brew, after which Critical Strike scales best!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Mastery into Hit (7.50% / 2,550 rating; 2,210 Draenei) and Expertise (7.50% / 2,550 rating; 2,210 with weapon racial), then into Haste up to ~12,500 rating, and dump remaining stats into Critical Strike!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Capacitive Primal Diamond (Legendary DPS) / Agile Primal Diamond
• |cffff4444Red:|r Deft Vermilion Onyx (+80 Agi / +160 Haste), Deadly Vermilion Onyx (+80 Agi / +160 Crit) or Delicate Primordial Ruby (+160 Agi)
• |cffffd100Yellow:|r Quick Sun's Radiance (+320 Haste — until ~12,500 Haste) or Smooth Sun's Radiance (+320 Crit — after Haste cap)
• |cff4488ffBlue:|r Lightning Wild Jade (+160 Haste / +160 Hit) or Piercing Wild Jade (+160 Crit / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Tiger Claw | Cloak: +180 Crit | Chest: +80 Stats | Bracers: +180 Agi | Gloves: +170 Haste | Legs: Shadowleather Leg Armor | Boots: Blurred Speed (+140 Agi + Run Speed) | Weapons (DW): 2x Dancing Steel
• |cff00ff88Consumables:|r Flask of Spring Blossoms (+1,000 Agi) | Sea Mist Rice Noodles (+300 Agi) | Virmen's Bite (+4,000 Agi)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Agi every 1m — aligns with Tigereye Brew & Fists of Fury!) + |cffffd100Blacksmithing|r (+2 sockets = +640 Haste/Crit or +320 Agi) or |cffffd100Leatherworking|r (+500 Agi bracer enchant)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Troll|r (Berserking +20% Haste — #1 WW DPS!) > |cff00ff88Orc|r (Blood Fury +4,514 AP + +1% Axe/Fist Exp) / |cff00ff88Pandaren|r (+300 Agi) | Alliance: |cff00ff88Pandaren|r (2x Food = +300 Agi) / |cff00ff88Worgen|r (+1% Crit) / |cff00ff88Human|r (+1% Sword/Mace Exp)]=],

[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffTiger's Lust|r [30s CD — clears roots/snares + 70% sprint for 6s on self or ally — #1 default!] or |cff66ccffCelerity|r / |cff66ccffMomentum|r
• |cffffd100T30:|r |cff66ccffChi Wave|r [15s CD free bounce — #1 single-target DPS!] or |cff66ccffChi Burst|r [30s CD 40-yd cone — #1 for 3+ target AoE!]
• |cffffd100T45:|r |cff66ccffChi Brew|r [45s CD — instant 2 Chi + 2 Tigereye Brew stacks — #1 overall for on-demand burst & trinket proc alignment!] or |cff66ccffAscension|r [+1 max Chi (5) & +15% Energy regen — #1 for heavy AoE spam!]
• |cffffd100T60:|r |cff66ccffLeg Sweep|r [45s CD 5s AoE stun — top SoO utility!] | |cff66ccffRing of Peace|r (AoE disarm/silence) | |cff66ccffCharging Ox Wave|r (30s CD 3s ranged stun)
• |cffffd100T75:|r |cff66ccffDiffuse Magic|r [-90% magic damage for 6s + clears all magic debuffs, 1.5m CD — #1 raid survival!] or |cff66ccffDampen Harm|r (-50% damage on next 3 hits >=20% HP over 45s)
• |cffffd100T90:|r |cff66ccffInvoke Xuen, the White Tiger|r [3m CD — #1 single-target DPS!] or |cff66ccffRushing Jade Wind|r [Instant non-channeled Spinning Crane Kick — #1 when cleaving 3+ targets for most of the fight!]

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Touch of Karma|r (Increases Touch of Karma range to 20 yds so you can pop it even out of melee range!)
• |cff66ccffGlyph of Zen Meditation|r (Lets you move while channeling Zen Meditation to soak mechanics safely!)
• |cff66ccffGlyph of Fortuitous Spheres|r (Free Healing Sphere when dropping below 25% HP, 30s ICD) / |cff66ccffGlyph of Touch of Death|r (0 Chi cost) / |cff66ccffGlyph of Spinning Crane Kick|r
• |cff00ff88Minor Glyphs (DPS Gain!):|r |cff66ccffGlyph of Blackout Kick|r (Always deals the +20% behind-target DoT even when forced to stand in front of a boss!) + |cff66ccffGlyph of Spirit Roll|r / |cff66ccffGlyph of Water Roll|r]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (MoP 5.4.8 — Tiger Power + Chi Brew + 10-Stack Tigereye Brew!)|r
1. |cff888888T-1s:|r Activate |cff66ccffStance of the Fierce Tiger|r + |cff66ccffLegacy of the Emperor|r -> pop |cff00ff88Virmen's Bite|r (+4,000 Agi) -> cast |cff66ccffInvoke Xuen, the White Tiger|r -> |cff66ccffJab|r -> |cff66ccffTiger Palm|r (activates |cffcc88ffTiger Power|r 30% armor ignore!).
2. |cff00ff88Burst Window:|r Pop |cff66ccffChi Brew|r (2 charges = 4 Chi + 4 Tigereye Brew stacks) -> |cff66ccffRising Sun Kick|r -> |cff66ccffFists of Fury|r -> once you reach 10 stacks of |cff66ccffTigereye Brew|r (+60% damage for 15s!), pop it with |cff66ccffRising Sun Kick|r & |cff66ccffBlackout Kick|r spam!

|cffffd100SINGLE-TARGET PRIORITY (Combo Breaker & Fists of Fury Rules)|r
|cffffd1001.|r Keep |cffcc88ffTiger Power|r (+30% armor ignore, 20s) at 100% uptime via |cff66ccffTiger Palm|r.
|cffffd1002.|r Cast |cff66ccffRising Sun Kick|r strictly on cooldown (8s CD — maintains +20% physical damage debuff on all enemies within 8 yds!).
|cffffd1003.|r Cast |cff66ccffFists of Fury|r on cooldown ONLY when all 4 conditions hold: (a) Rising Sun Kick won't come off CD mid-channel, (b) Energy won't cap during channel, (c) Tiger Power has >=5s left, (d) you don't need to move!
|cffffd1004.|r Spend |cffcc88ffCombo Breaker|r procs (free |cff66ccffBlackout Kick|r / |cff66ccffTiger Palm|r) BEFORE casting |cff66ccffJab|r again so procs are never overwritten!
|cffffd1005.|r Chi Builders (when <=2 Chi): |cff66ccffExpel Harm|r (only if missing at least 2x Jab's damage in HP) -> |cff66ccffJab|r -> |cff66ccffChi Brew|r (keep at least 1 charge recharging & align w/ burst!).
|cffffd1006.|r Cast |cff66ccffChi Wave|r (15s CD, if Energy won't cap) -> dump excess Chi with |cff66ccffBlackout Kick|r (if completely starved of Energy & Chi, tap |cff66ccffFlying Serpent Kick|r + instant cancel for free landing damage!).]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (Storm, Earth, and Fire + Rushing Jade Wind!)|r

|cffffd1001.|r |cff00ff882–3 Equal-Priority Targets (10s+ Lifetime):|r Send 1 |cff66ccffStorm, Earth, and Fire|r clone onto the 2nd target (or 2 clones across 3 targets), then execute your normal single-target rotation (|cff66ccffRising Sun Kick|r spreads its +20% physical debuff to all enemies within 8 yds!). Note: cancel clones when single-target priority burn is required.
|cffffd1002.|r |cff00ff883+ Targets (Heavy AoE):|r Place 2 |cff66ccffStorm, Earth, and Fire|r clones on the two longest-living targets -> keep |cffcc88ffTiger Power|r active -> prioritize |cff66ccffRushing Jade Wind|r (or |cff66ccffSpinning Crane Kick|r) -> |cff66ccffRising Sun Kick|r + |cff66ccffChi Burst|r -> dump Chi with |cff66ccffBlackout Kick|r!]=],
[5] = [=[|cffffd100COOLDOWNS, TIGEREYE BREW & RAID UTILITY|r
• |cffffd100Tigereye Brew (Max 20 Stacks — Consumes up to 10 = +60% Damage for 15s!):|r Pop at 10+ stacks (never cap at 20!) and align with |cff00ff88Rune of Re-Origination / Ticking Ebon Detonator / Haromm's Talisman|r procs, Bloodlust/Heroism, or boss vulnerability windows!
• |cffffd100Energizing Brew (1m CD):|r Restores 60 Energy over 6s — use strictly on cooldown whenever below 40 Energy (never cap at 100 Energy or pair with Fists of Fury!).
• |cffffd100Invoke Xuen, the White Tiger (3m CD):|r Summons Xuen for 45s — use on pull and on cooldown (save briefly only if an upcoming multi-target cleave phase is imminent).
• |cffffd100Touch of Karma & Survival:|r |cff66ccffTouch of Karma|r (90s CD — redirects incoming damage up to your max HP onto the boss = huge defensive AND offensive DPS gain!), |cff66ccffFortifying Brew|r (20% DR + 20% HP), |cff66ccffDiffuse Magic|r (90% magic DR), and |cff66ccffZen Meditation|r (90% DR).
• |cffffd100Raid Utility:|r |cff66ccffLegacy of the White Tiger|r (+5% Crit) + |cff66ccffLegacy of the Emperor|r (+5% Stats), |cff66ccffSpear Hand Strike|r (15s interrupt), |cff66ccffTouch of Death|r (instant execute on adds <= your max HP), |cff66ccffDetox|r, and |cff66ccffTiger's Lust|r.
|cffffd100RECOMMENDED WINDWALKER MACROS|r

• |cffffd1001. Mouseover Storm, Earth, and Fire:|r
|cff66ccff#showtooltip Storm, Earth, and Fire|r
|cff66ccff/cast [@mouseover,harm,nodead][@target] Storm, Earth, and Fire|r
|cffccccccSends a clone onto an off-target on mouseover without dropping your primary target.|r

• |cffffd1002. Tigereye Brew + Synapse Springs:|r
|cff66ccff#showtooltip Tigereye Brew|r
|cff66ccff/cast Tigereye Brew|r
|cff66ccff/use 10|r
|cffccccccPairs Engineering Synapse Springs with 10-stack Tigereye Brew windows.|r

• |cffffd1003. Focus / Target Spear Hand Strike:|r
|cff66ccff#showtooltip Spear Hand Strike|r
|cff66ccff/cast [@focus,exists][@target] Spear Hand Strike|r
|cffccccccOff-GCD interrupt on your focus target or current target.|r

• |cffffd1004. Cancel Touch of Karma / Detox:|r
|cff66ccff#showtooltip Detox|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Detox|r
|cffccccccDispels Poison/Disease on mouseover raid frames without dropping your target.|r
]=],
[6] = [=[|cffffd100BIS GEAR LIST — WINDWALKER MONK (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHeadpiece of Seven Sacred Seals|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeImmerseus' Crystalline Eye|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Shoulders:|r |cffa335eeSpaulders of Seven Sacred Seals|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Fen-Yu, Fury of Xuen|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeTunic of Seven Sacred Seals|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeBomber's Blackened Wristwatch|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Hands:|r |cffa335eeGrips of Seven Sacred Seals|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeCord of Black Dreams|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Legs:|r |cffa335eeRiou's Vigilant Leggings|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Feet:|r |cffa335eePandaren Roofsprinters|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Ring 1:|r |cffa335eeReality Ripper Ring|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Norushen)|r
• |cffffd100Ring 2:|r |cffa335eeKil'ruk's Band of Ascendancy|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r
• |cffffd100Trinket 1:|r |cffa335eeRune of Re-Origination|r |cffff8000[541 -> 549 2/2 TF]|r |cffaaaaaa(Lei Shen)|r
• |cffffd100Trinket 2:|r |cffa335eeHaromm's Talisman|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Main Hand:|r |cffa335eeKorven's Crimson Crescent|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r
• |cffffd100Off-Hand:|r |cffa335eeKorven's Crimson Crescent|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Trinkets:|r

   |cff66ccff»|r |cffa335eeHaromm's Talisman|r |cffff8000[572 -> 588]|r — #1 BiS trinket (Dark Shamans).
   |cff66ccff»|r |cffa335eeTicking Ebon Detonator|r |cffff8000[572 -> 588]|r — #2 BiS trinket (Siegecrafter).
   |cff66ccff»|r |cffa335eeAssurance of Consequence|r |cffff8000[572 -> 588]|r — viable alternative (Sha of Pride).

• |cffffd100Weapons & Gear Rules:|r

   |cff66ccff»|r |cffa335eeHellscream's Cleaver|r |cffff8000[582 Heroic Heirloom]|r — dual-wield 2.6-speed 1H weapons before Heroic Warforged.
   |cff66ccff»|r |cffffd100Gearing Priority:|r Always prioritise Tier set pieces over higher ilvl non-set items.]=],
}

TG.TwinStarGuides["PALADIN_Holy"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff66ccffIntellect|r > |cff00ff88Spirit (to Comfort)|r > |cffff9933Haste (to 3,506)|r > |cffcc88ffMastery (Illuminated Healing)|r > |cffff9933Haste (to 7,170)|r > |cffccccccCritical Strike|r
• |cff66ccffWhy Mastery #1 Throughput Stat?|r Mastery: Illuminated Healing places an absorb shield for up to 30%+ of EVERY direct & AoE heal you cast (Holy Radiance, Light of Dawn, Eternal Flame, Holy Shock) — preventing spike deaths across the entire raid!

|cffffd100HASTE BREAKPOINTS (MoP 5.4.8 — 5% Raid Haste + 10% Seal of Insight)|r
• |cff00ff883,506 Haste (25.03% Cap)|r (+3rd extra Eternal Flame tick — mandatory starter cap before stacking Mastery!)
• |cffcccccc5,335 Haste (30.00% Cap)|r (+2nd extra Sacred Shield tick)
• |cff00ff887,170 Haste (34.98% Cap)|r (+4th extra Eternal Flame tick — ideal T16 / SoO BiS cap before dumping everything into Mastery!)
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Crit/Haste into Spirit until comfortable mana regen (~13,000–16,000 Spirit depending on 10m/25m), hit your target Haste breakpoint (3,506 or 7,170), and dump everything else into Mastery!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Courageous Primal Diamond (Legendary Healer) / Revitalizing Primal Diamond
• |cffff4444Red:|r Artful Vermilion Onyx (+80 Int / +160 Mastery) or Brilliant Primordial Ruby (+160 Int)
• |cffffd100Yellow:|r Fractured Sun's Radiance (+320 Mastery) or Quick Sun's Radiance (+320 Haste — to reach 3,506 / 7,170 cap)
• |cff4488ffBlue:|r Zen Wild Jade (+160 Mastery / +160 Spirit) or Purified Imperial Amethyst (+80 Int / +160 Spirit)

• |cff66ccffEnchants:|r Shoulders: Greater Crane Wing | Cloak: +180 Int | Chest: +80 Stats (or +300 Spirit) | Bracers: +180 Int | Gloves: +170 Mastery | Legs: Greater Pearlescent Spellthread | Boots: Pandaren's Step | Weapon: Jade Spirit | Shield: +165 Int
• |cff00ff88Consumables:|r Flask of the Warm Sun (+1,000 Int) or Falling Leaves (+1,000 Spirit) | Mogu Fish Stew (+300 Int) | Master Mana Potion / Potion of Focus

|cffffd100HEALER GEMMING & SPIRIT — WHY & WHEN TO SWAP|r
• |cff66ccffWhy Two Setups?|r Holy Paladins convert overhealing and direct heals into absorb shields via |cff66ccffIlluminated Healing|r (Mastery):
• |cffff993325HC Progression (Healer Mana):|r Maintain 7,170 Haste + Mastery with higher Spirit (~12k+) for heavy tank & raid triage.
• |cff00ff8810HC / Farm (Healer Throughput):|r Lower Spirit and stack pure Mastery/Int for massive Eternal Flame & Illuminated Healing absorb shields.

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Tailoring|r (Darkglow Embroidery +3,000 Spirit proc — huge mana regen!) + |cffffd100Blacksmithing|r (+2 sockets = +640 Mastery) or |cffffd100Engineering|r (Synapse Springs +1,920 Int every 1m — aligns with Avenging Wrath & Divine Favor!)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Blood Elf|r (Arcane Torrent restores 2% Mana + 1 Holy Power every 2m!) / |cff00ff88Tauren|r (+5% Base HP) | Alliance: |cff00ff88Human|r (+3% Spirit — #1 Alliance Healer!) / |cffccccccDwarf|r (Stoneform -10% DR)
• |cffffd10025HC Progression vs 10HC Farm:|r |cffff993325HC Prog:|r 7,170 Haste + Mastery with higher Spirit for heavy tank & raid triage. |cff00ff8810HC Farm:|r Lower Spirit and stack pure Mastery/Int for massive Eternal Flame & Illuminated Healing shields.
]=],

[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffSpeed of Light|r [45s CD — +70% movement speed for 8s — #1 default!] or |cff66ccffPursuit of Justice|r (+15% to +30% passive speed)
• |cffffd100T30:|r |cff66ccffFist of Justice|r [30s CD 6s stun at 20-yd range — #1 default!] or |cff66ccffRepentance|r / |cff66ccffEvil is a Point of View|r
• |cffffd100T45:|r |cff66ccffEternal Flame|r [30s HoT + direct heal; every HoT tick transfers through Beacon of Light & triggers Mastery shields — #1 choice!] or |cff66ccffSacred Shield|r / |cff66ccffSelfless Healer|r
• |cffffd100T60:|r |cff66ccffUnbreakable Spirit|r [-50% CD on Divine Shield, Divine Protection & Lay on Hands — #1 survival!] or |cff66ccffClemency|r [2 charges on all Hand spells — #1 raid utility!] / |cff66ccffHand of Purity|r (-80% DoT damage, 30s CD)
• |cffffd100T75:|r |cff66ccffHoly Avenger|r [2m CD — +30% healing & 3 Holy Power per generator for 18s — #1 on-demand burst w/ good Spirit!] or |cff66ccffDivine Purpose|r [25% chance for free 3-HP Eternal Flame — #1 when mana-starved!] / |cff66ccffSanctified Wrath|r
• |cffffd100T90:|r |cff66ccffHoly Prism|r [20s CD — cast on boss/add near melee to smart-heal 5 allies — #1 default!] or |cff66ccffLight's Hammer|r [1m CD 16s AoE smart-heal — #1 for stacked raid fights!]

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Hand of Sacrifice|r (Removes the damage transfer onto you so you can safely externals tanks anytime — mandatory!)
• |cff66ccffGlyph of Divinity|r (Lay on Hands restores 10% of your max mana for +2m CD — great mana return!)
• |cff66ccffGlyph of Protector of the Innocent|r (Heals you for 20% of your Eternal Flame healing on allies) / |cff66ccffGlyph of Divine Protection|r (20% Physical + 20% Magic DR) / |cff66ccffGlyph of Light of Dawn|r (10-man swap) / |cff66ccffGlyph of Beacon of Light|r
• |cff00ff88Minor Glyphs:|r |cff66ccffGlyph of the Righteous Retreat|r (+50% Hearthstone cast speed during Divine Shield)]=],
[3] = [=[|cffffd100PRE-PULL SETUP & MASTERY SHIELDING (MoP 5.4.8 — 5 HP + Beacon + Shield)|r
1. |cff888888T-15s:|r Activate |cff66ccffSeal of Insight|r + place |cff66ccffBeacon of Light|r on the main tank -> cast |cff66ccffHoly Shock|r & |cff66ccffFlash of Light|r on your Beacon target (builds 5 Holy Power via |cffcc88ffTower of Radiance|r) -> drink to 100% mana!
2. |cff888888T-3s:|r Pre-heal the tanks (and cast |cff66ccffHoly Radiance|r on stacked raid members) to pre-stack |cffcc88ffIlluminated Healing|r Mastery shields up to 33% of your max HP before pull!

|cffffd100SINGLE-TARGET & TANK HEALING PRIORITY|r
|cffffd1001.|r Keep |cff66ccffBeacon of Light|r on the tank taking the heaviest sustained damage and maintain 3-HP |cff66ccffEternal Flame|r on both tanks.
|cffffd1002.|r Cast |cff66ccffHoly Shock|r strictly on cooldown (6s CD — crits proc |cffcc88ffInfusion of Light|r, reducing your next |cff66ccffDivine Light|r or |cff66ccffHoly Radiance|r cast time by 1.5s!).
|cffffd1003.|r Moderate/High Damage: cast |cff66ccffDivine Light|r (casting directly on your Beacon target generates 1 Holy Power via |cffcc88ffTower of Radiance|r!).
|cffffd1004.|r Emergency Spike: cast |cff66ccffFlash of Light|r ONLY if the target would die before a Divine Light lands.
|cffffd1005.|r Low Damage / Filler: cast |cff66ccffHoly Light|r (transfers 100% through Beacon of Light!) or weave |cff66ccffDenounce|r for bonus progression DPS when mana is safe.]=],
[4] = [=[|cffffd100RAID & AOE HEALING PRIORITY (Eternal Flame Blanketing + Daybreak!)|r

|cffffd1001.|r |cff00ff88Eternal Flame Blanketing (3 Holy Power):|r Spend 3 Holy Power (and |cffcc88ffDivine Purpose|r procs) on |cff66ccffEternal Flame|r across as many injured raid members as possible — every HoT tick transfers to your Beacon tank!
|cffffd1002.|r |cff00ff88Holy Power Generation & Daybreak:|r Cast |cff66ccffHoly Shock|r on cooldown (consumes up to 2 |cffcc88ffDaybreak|r stacks from Holy Radiance to AoE-heal nearby allies for 75% per stack!) -> cast |cff66ccffHoly Radiance|r on stacked raid groups -> use |cff66ccffCrusader Strike|r in melee during lighter raid damage to save mana.
|cffffd1003.|r |cff00ff88Light of Dawn (3 Holy Power):|r Use |cff66ccffLight of Dawn|r instead of Eternal Flame ONLY when 6+ stacked players in front of you will benefit without heavy overhealing (use |cff66ccffGlyph of Light of Dawn|r in 10-man).]=],
[5] = [=[|cffffd100HEALING COOLDOWNS, MANA & PALADIN RAID UTILITY|r
• |cffffd100Avenging Wrath (3m CD):|r +20% healing & damage for 20s — stagger with Divine Favor & Guardian of Ancient Kings for sustained raid-wide damage phases!
• |cffffd100Guardian of Ancient Kings (3m CD):|r Duplicates all single-target heals on the healed target & grants +10% haste for 15s (single-target only in 5.4!).
• |cffffd100Divine Favor (3m CD):|r +20% spell haste & +20% crit chance for 20s — ideal for rapid Holy Radiance + Eternal Flame blanketing.
• |cffffd100Devotion Aura (3m CD):|r -20% magic damage taken & silence/interrupt immunity for all raid members within 40 yds for 6s — coordinate in healer cooldown rotations!
• |cffffd100Divine Plea (2m CD):|r Restores mana equal to 135% of your Spirit every 3s for 9s (uses full Spirit value in 5.4 — pop early around 75–80% mana!).
• |cffffd100Hand Spells & Survival:|r |cff66ccffHand of Sacrifice|r (30% tank DR w/ zero self-damage w/ Glyph!), |cff66ccffLay on Hands|r (+10% mana w/ Glyph of Divinity), |cff66ccffHand of Protection|r (clears physical bleeds/debuffs), |cff66ccffHand of Salvation|r, |cff66ccffHand of Freedom|r, |cff66ccffDivine Shield|r (bubble through mechanics), and |cff66ccffCleanse|r.
|cffffd100RECOMMENDED HOLY PALADIN MACROS|r

• |cffffd1001. Stopcasting Mouseover Hand of Sacrifice:|r
|cff66ccff#showtooltip Hand of Sacrifice|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@mouseover,help,nodead][@target,help,nodead] Hand of Sacrifice|r
|cffccccccCancels your current cast so external cooldowns land immediately (use the same template for HoP, Freedom & Lay on Hands).|r

• |cffffd1002. Mouseover Beacon of Light:|r
|cff66ccff#showtooltip Beacon of Light|r
|cff66ccff/cast [@mouseover,help,nodead][@target,help,nodead] Beacon of Light|r
|cffccccccSwaps Beacon of Light on mouseover raid frames (same for Cleanse & Holy Shock).|r

• |cffffd1003. Stopcasting Divine Shield Toggle:|r
|cff66ccff#showtooltip Divine Shield|r
|cff66ccff/stopcasting|r
|cff66ccff/cancelaura Divine Shield|r
|cff66ccff/cast Divine Shield|r
|cffccccccInstant immunity to survive lethal mechanics; press again to cancel early.|r
]=],
[6] = [=[|cffffd100BIS GEAR LIST — HOLY PALADIN (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHeadguard of Winged Triumph|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeNecklace of Fading Light|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Shoulders:|r |cffa335eeMantle of Winged Triumph|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Jina-Kang, Kindness of Chi-Ji|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeBreastplate of Winged Triumph|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeSmoldering Drakescale Bracers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Hands:|r |cffa335eeGloves of Winged Triumph|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeGreatbelt of Living Waters|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Legs:|r |cffa335eeWindfire Legplates|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Feet:|r |cffa335eeWaterwalker Greatboots|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Ring 1:|r |cffa335eeLaser-Slice Signet|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Ring 2:|r |cffa335eeSeal of Eternal Sorrow|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Trinket 1:|r |cffa335eePrismatic Prison of Pride|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Trinket 2:|r |cffa335eeDysmorphic Samophlange of Discontinuity|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Main Hand:|r |cffa335eeHellscream's Warmace|r |cffff8000[582 Heroic Heirloom]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Off-Hand:|r |cffa335eeHellscream's Barrier|r |cffff8000[582 Heroic Heirloom]|r |cffaaaaaa(Garrosh)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Trinkets:|r

   |cff66ccff»|r |cffa335eePrismatic Prison of Pride|r |cffff8000[566 -> 582]|r — #1 BiS healing trinket (Sha of Pride).
   |cff66ccff»|r |cffa335eeDysmorphic Samophlange of Discontinuity|r |cffff8000[566 -> 582]|r — #2 BiS healing trinket (Siegecrafter).


• |cffffd100Weapons & Shields (Item Level First):|r

   |cff66ccff»|r |cffa335eeHellscream's Warmace|r |cffff8000[582 Heroic Heirloom]|r — #1 1H Heirloom Mace (Garrosh).
   |cff66ccff»|r |cffa335eeKardris' Scepter|r |cffff8000[572 -> 588]|r — top Warforged 1H Mace (Dark Shamans).
   |cff66ccff»|r |cffa335eeHorned Mace of the Old Ones|r |cffff8000[566 -> 582]|r — strong Heroic 1H Mace (Garrosh).
   |cff66ccff»|r |cffa335eeShield of Mockery|r |cffff8000[572 -> 588]|r — top Warforged Intellect Shield (Thok).
• |cffffd100Set Bonuses & Gearing:|r Break Tier 15 set bonuses as soon as you get higher ilvl gear. Both Tier 16 set bonuses (2P and 4P) are strong, so always prioritise Tier pieces over higher ilvl non-set items.]=],
}

TG.TwinStarGuides["PALADIN_Protection"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff00ff88Hit (7.50% / 2,550)|r -> |cff00ff88Expertise (15.00% Hard Cap / 5,100)|r -> |cffff9933Haste (to 50% / 21,250)|r > |cffcc88ffMastery (Redoubt)|r > |cffccccccParry / Dodge|r
• |cff66ccffWhy Hit/Exp Hard Cap + Haste?|r Expertise (15% hard cap!) prevents boss parries (no parry-haste!) and Hit (7.5%) ensures Crusader Strike & Judgment hit reliably, while Haste lowers Sacred Shield / Holy Power cooldowns and boosts Bastion of Glory uptime!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Cap Hit (7.5%) & Expertise (15% hard cap), push Haste toward 50% (21,250 rating with raid buffs / trinkets), and dump remaining stats into Mastery!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Indomitable Primal Diamond (Legendary Tank)
• |cffffff44Red:|r Fine Vermilion Onyx (+80 Str / +160 Parry) or Etched Imperial Amethyst (+80 Str / +160 Hit)
• |cffffd100Yellow:|r Fractured Sun's Radiance (+320 Mastery) or Quick Sun's Radiance (+320 Haste)
• |cff4488ffBlue:|r Puissant Wild Jade (+160 Mastery / +160 Stamina) or Rigid River's Heart (+320 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Crane Wing | Cloak: +180 Str | Chest: +80 Stats (or +300 Stamina) | Bracers: +180 Str | Gloves: +170 Mastery | Legs: Angler's / Shadowleather Leg Armor | Boots: Pandaren's Step | Weapon: River's Song / Dancing Steel | Shield: +165 Str
• |cff00ff88Consumables:|r Flask of the Earth (+1,500 Stamina) or Winter's Bite (+1,000 Str) | Chun Tian Spring Rolls (+450 Stamina) | Potion of the Mountains

|cffffd100TANK GEMMING STRATEGY — WHY & WHEN TO SWAP|r
• |cff66ccffWhy Two Setups?|r Protection Paladins rely on |cff66ccffSanctity of Battle|r (Haste lowers Crusader Strike & Judgment CDs) for |cff66ccffShield of the Righteous|r uptime:
• |cffff993325HC Progression (Tank Survival):|r Hit 15% Exp -> 50% Haste cap using Stamina/Mastery hybrid gems to survive heavy magic & melee spikes.
• |cff00ff8810HC / Farm (Tank DPS):|r Pure Haste gems + Sanctified Wrath + DPS cloak/trinkets for rapid Holy Power & massive Vengeance bursts.

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Str every 1m) + |cffffd100Blacksmithing|r (+2 sockets) or |cffffd100Alchemy|r (Mixology)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Blood Elf|r (Arcane Torrent +1 Holy Power!) / |cff00ff88Tauren|r (+5% Base HP) | Alliance: |cffccccccDwarf|r (Stoneform -10% DR) / |cff00ff88Human|r (+1% Expertise with Swords/Maces)
• |cffffd10025HC Progression vs 10HC Farm:|r |cffff993325HC Prog:|r Hit 15% Exp -> 50% Haste cap with Stamina/Mastery hybrid gems for heavy magic/melee spikes. |cff00ff8810HC Farm:|r Pure Haste gems + Sanctified Wrath for maximum Holy Power & Vengeance bursts.
]=],

[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffSpeed of Light|r [45s CD — +70% movement speed for 8s] or |cff66ccffPursuit of Justice|r (+15% to +30% passive speed) / |cff66ccffLong Arm of the Law|r
• |cffffd100T30:|r |cff66ccffFist of Justice|r [30s CD 6s stun at 20-yd range — #1 default!] or |cff66ccffRepentance|r / |cff66ccffEvil is a Point of View|r
• |cffffd100T45:|r |cff66ccffEternal Flame|r [+100% self-cast HoT power multiplied by Bastion of Glory — heals 3–4x more than Sacred Shield at 4–5 stacks — #1 default!] or |cff66ccffSacred Shield|r (strong alternative for massive single-hit spikes)
• |cffffd100T60:|r |cff66ccffUnbreakable Spirit|r [-50% CD on Divine Shield, Divine Protection & Lay on Hands — #1 default!] or |cff66ccffClemency|r [2 charges on Hand spells — e.g. double Hand of Protection to clear bleeds!] / |cff66ccffHand of Purity|r (-80% DoT damage)
• |cffffd100T75:|r |cff66ccffHoly Avenger|r [2m CD — +30% damage/healing & 3 Holy Power per generator for 18s — #1 controlled mitigation & burst!] or |cff66ccffDivine Purpose|r [25% free 3-HP finisher — highest average when tanking continuously!] / |cff66ccffSanctified Wrath|r
• |cffffd100T90:|r |cff66ccffLight's Hammer|r [1m CD 16s AoE damage + smart-heal — #1 overall!] or |cff66ccffExecution Sentence|r (#1 pure ST DPS/self-heal) / |cff66ccffHoly Prism|r (20s CD instant 5-target snap aggro)

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of the Alabaster Shield|r (Blocks boost your next Shield of the Righteous damage by +10%, up to 3 stacks — solid DPS/threat!)
• |cff66ccffGlyph of Focused Shield|r (+30% Avenger's Shield single-target damage when no multi-target cleave is needed)
• |cff66ccffGlyph of Divine Protection|r (Splits Divine Protection into 20% Physical + 20% Magic DR) / |cff66ccffGlyph of Consecration|r (ranged targeting for add pickups) / |cff66ccffGlyph of Hand of Sacrifice|r (removes self-damage transfer while tanking!) / |cff66ccffGlyph of the Battle Healer|r
• |cff00ff88Minor Glyphs:|r |cff66ccffGlyph of Focused Wrath|r (turns Holy Wrath into single-target so you never break nearby CC!) + |cff66ccffGlyph of the Righteous Retreat|r]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (MoP 5.4.8 — Seal of Insight + SotR + Bastion of Glory)|r
1. |cff888888T-10s:|r Ensure |cff66ccffRighteous Fury|r & |cff66ccffSeal of Insight|r are active.
2. |cff888888T-1s:|r Pop |cff00ff88Potion of the Mountains|r (+4,000 Armor) -> pull with |cff66ccffAvenger's Shield|r -> |cff66ccffJudgment|r -> |cff66ccffCrusader Strike|r -> fire off-GCD 3-HP |cff66ccffShield of the Righteous|r immediately!

|cffffd100SINGLE-TARGET GENERATOR PRIORITY & ACTIVE MITIGATION|r
|cffffd1001.|r |cff66ccffCrusader Strike|r strictly on cooldown (generates 1 Holy Power & applies |cffcc88ffWeakened Blows|r -10% physical damage).
|cffffd1002.|r |cff66ccffJudgment|r strictly on cooldown (generates 1 Holy Power — moves ahead of Crusader Strike if using Sanctified Wrath during Avenging Wrath!).
|cffffd1003.|r |cff66ccffAvenger's Shield|r (cast whether or not |cffcc88ffGrand Crusader|r procced — Grand Crusader procs also grant 1 Holy Power!).
|cffffd1004.|r |cff66ccffHoly Wrath|r -> |cff66ccffExecution Sentence|r / |cff66ccffLight's Hammer|r -> |cff66ccffHammer of Wrath|r (<20% HP or Avenging Wrath) -> |cff66ccffConsecration|r -> |cff66ccffHoly Prism|r.
|cffffd1005.|r |cff00ff88Off-GCD Holy Power Spenders:|r Spend 3 Holy Power on |cff66ccffShield of the Righteous|r (-25%+ physical damage for 3s, duration stacks, and builds |cffcc88ffBastion of Glory|r up to 5 stacks — never overcap at 5 HP!). Refresh 3-HP self-cast |cff66ccffEternal Flame|r at 3–5 stacks of Bastion of Glory (or use reactive |cff66ccffWord of Glory|r after heavy magic hits!).]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE TANKING (Hammer of the Righteous + Consecration!)|r

|cffffd1001.|r |cff00ff882–3 Targets:|r Run your standard single-target rotation while tab-targeting between enemies.
|cffffd1002.|r |cff00ff884–9 Targets:|r Replace Crusader Strike with |cff66ccffHammer of the Righteous|r -> |cff66ccffJudgment|r -> prioritize |cff66ccffConsecration|r ahead of un-procced Avenger's Shield -> |cff66ccffAvenger's Shield|r -> |cff66ccffHoly Wrath|r -> |cff66ccffLight's Hammer|r.
|cffffd1003.|r |cff00ff8810+ Targets:|r With massive |cffcc88ffGrand Crusader|r resets, prioritize procced |cff66ccffAvenger's Shield|r above Hammer of the Righteous & Judgment for maximum Holy Power & SotR uptime!]=],
[5] = [=[|cffffd100DEFENSIVE COOLDOWNS, DIVINE SHIELD TAUNT TRICK & UTILITY|r
• |cffffd100Guardian of Ancient Kings (3m CD):|r -50% all damage taken for 12s — your strongest wall for lethal physical/magic spikes or healer movement phases.
• |cffffd100Ardent Defender (3m CD):|r -20% all damage taken for 10s AND prevents a fatal killing blow by healing you to 15% max HP!
• |cffffd100Divine Protection (1m CD / 30s w/ Unbreakable Spirit):|r -40% magic damage for 10s (or 20% physical + 20% magic w/ |cff66ccffGlyph of Divine Protection|r).
• |cffffd100Holy Avenger (2m CD) & Avenging Wrath (3m CD):|r |cff66ccffHoly Avenger|r gives 3 Holy Power per generator for 18s (100% SotR uptime!); |cff66ccffAvenging Wrath|r boosts self-healing & DPS by +20% for 20s.
• |cffffd100Divine Shield Taunt Cheese:|r Cast |cff66ccffReckoning|r (forces 3s boss fixate) -> immediately pop |cff66ccffDivine Shield|r to clear dangerous bleeds/debuffs -> cancel Divine Shield within 2s so the boss never switches onto your raid!
• |cffffd100Raid Utility:|r |cff66ccffBlessing of Kings|r (+5% Stats), |cff66ccffBlessing of Might|r (+3,000 Mastery), |cff66ccffDevotion Aura|r (-20% raid magic DR), |cff66ccffRebuke|r (15s interrupt), |cff66ccffHand of Sacrifice / Protection / Freedom / Salvation|r, |cff66ccffLay on Hands|r, and |cff66ccffCleanse|r.
|cffffd100RECOMMENDED PROTECTION PALADIN MACROS|r

• |cffffd1001. Bubble-Taunt Toggle (Divine Shield):|r
|cff66ccff#showtooltip Divine Shield|r
|cff66ccff/cancelaura Divine Shield|r
|cff66ccff/cast Divine Shield|r
|cffccccccPress once to clear lethal debuffs, press again immediately to drop bubble and keep boss aggro.|r

• |cffffd1002. Cancel Hand of Protection:|r
|cff66ccff/cancelaura Hand of Protection|r
|cffccccccRemoves external Hand of Protection instantly so the boss never switches targets.|r

• |cffffd1003. Focus / Target Rebuke:|r
|cff66ccff#showtooltip Rebuke|r
|cff66ccff/cast [@focus,exists][@target] Rebuke|r
|cffccccccInterrupts your focus target or current target.|r]=],
[6] = [=[|cffffd100BIS GEAR LIST — PROTECTION PALADIN (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHelm of the Night Watchman|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Neck:|r |cffa335eeJuggernaut's Ignition Keys|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Shoulders:|r |cffa335eeShoulderguards of Winged Triumph|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Qian-Ying, Fortitude of Niuzao|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeChestplate of Congealed Corrosion|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Wrists:|r |cffa335eeBubble-Burst Bracers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Hands:|r |cffa335eeHandguards of Winged Triumph|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eePoisonbinder Girth|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Fallen Protectors)|r
• |cffffd100Legs:|r |cffa335eeLegplates of Unthinking Strife|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Feet:|r |cffa335eeWolf-Rider Spurs|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Ring 1:|r |cffa335eeAsgorathian Blood Seal|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Ring 2:|r |cffa335eeSeal of the Forgotten Kings|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Trinket 1:|r |cffa335eeVial of Living Corruption|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Trinket 2:|r |cffa335eeSkeer's Bloodsoaked Talisman|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r
• |cffffd100Main Hand:|r |cffa335eeMalkorok's Skullcleaver|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Off-Hand:|r |cffa335eeVisage of the Monstrous|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Malkorok)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Trinkets:|r

   |cff66ccff»|r |cffa335eeVial of Living Corruption|r |cffff8000[572 -> 588]|r — #1 BiS trinket for Protection Paladin (Malkorok).
   |cff66ccff»|r |cffa335eeThok's Tail Tip|r |cffff8000[572 -> 588]|r — best Haste/DPS option for 2nd trinket (Thok).
   |cff66ccff»|r |cffa335eeRook's Unlucky Talisman|r |cffff8000[572 -> 588]|r — strong Stamina/mitigation option (Fallen Protectors).
   |cff66ccff»|r |cffa335eeCurse of Hubris|r |cffff8000[566 -> 582]|r — alternative Stamina trinket (Garrosh).


• |cffffd100Weapons & Shields (Haste / Control):|r

   |cff66ccff»|r |cffa335eeSiegecrafter's Forge Hammer|r |cffff8000[572 -> 588]|r — top Warforged Tank 1H Mace (Siegecrafter).
   |cff66ccff»|r |cffa335eeKil'ruk's Furious Blade|r |cffff8000[566 -> 582]|r — top Haste/Hit 1H Sword (Paragons).
   |cff66ccff»|r |cffa335eeVisage of the Doomed|r |cffff8000[572 -> 588]|r — top Warforged Tank Shield (Sha of Pride).
   |cff66ccff»|r |cffa335eeThok's Acid-Grooved Tooth|r |cffff8000[572 -> 588]|r — strong Warforged Shield alternative (Thok).
• |cffffd100Set Bonuses & Gearing:|r Tier 16 2P is weak; keep Tier 15 4P (or 2P) until you can jump straight to Tier 16 4P for the Stamina and mitigation upgrade. Always prioritise Tier pieces over higher ilvl non-set items.

• |cffffd100Offensive / Haste-DPS Tank Setup (WowSims P5):|r

   |cff66ccff»|r |cffa335eeMalkorok's Tainted Dog Tags|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeTusks of Mannoroth|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeGong-Lu, Strength of Xuen|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeTar-Coated Gauntlets|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeLegplates of Winged Triumph|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeThok's Tail Tip|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.]=],
}

TG.TwinStarGuides["PALADIN_Retribution"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cffc41f3bStrength|r > |cff00ff88Hit (7.50% / 2,550)|r = |cff00ff88Expertise (7.50% / 2,550)|r > |cffff9933Haste (to ~40–50% Comfort)|r > |cffcc88ffMastery (Hand of Light)|r > |cffccccccCritical Strike|r
• |cff66ccffWhy Haste -> Mastery -> Crit in 5.4.8?|r Haste reduces the global cooldown and cooldowns of |cff66ccffCrusader Strike|r, |cff66ccffJudgment|r, |cff66ccffExorcism|r, and |cff66ccffHammer of Wrath|r — accelerating Holy Power generation for |cff66ccffTemplar's Verdict|r and 4-Set T16 |cff66ccffDivine Storm|r procs!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Critical Strike (and excess Mastery) into Hit (7.50% / 2,550 rating; 2,210 Draenei) and Expertise (7.50% / 2,550 rating; 2,210 Human with Sword/Mace or Dwarf with Mace), then stack Haste -> Mastery.

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Capacitive Primal Diamond (Legendary DPS) / Reverberating Primal Diamond
• |cffff4444Red:|r Fierce Vermilion Onyx (+80 Str / +160 Haste) or Bold Primordial Ruby (+160 Str)
• |cffffd100Yellow:|r Quick Sun's Radiance (+320 Haste) or Fierce Vermilion Onyx (+80 Str / +160 Haste)
• |cff4488ffBlue:|r Lightning Wild Jade (+160 Haste / +160 Hit) or Etched Imperial Amethyst (+80 Str / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Tiger Fang | Cloak: +180 Crit | Chest: +80 Stats | Bracers: +180 Str | Gloves: +170 Haste (or +170 Str) | Legs: Angerhide Leg Armor | Boots: Pandaren's Step | Weapon (2H): Dancing Steel
• |cff00ff88Consumables:|r Flask of Winter's Bite (+1,000 Str) | Black Pepper Ribs and Shrimp (+300 Str) | Potion of Mogu Power (+4,000 Str)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Str every 1m — aligns with Avenging Wrath & Execution Sentence!) + |cffffd100Blacksmithing|r (+2 sockets = +640 Haste or +320 Str)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Blood Elf|r (Arcane Torrent +1 Holy Power every 2m — #1 Horde Ret DPS!) / |cffccccccTauren|r | Alliance: |cff00ff88Human|r (+1% Sword/Mace Exp — #1 Alliance Ret DPS!) / |cffccccccDraenei|r (+1% Hit)]=],

[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffLong Arm of the Law|r [+45% speed for 3s on every Judgment — #1 default!] or |cff66ccffSpeed of Light|r (+70% for 8s, 45s CD) / |cff66ccffPursuit of Justice|r
• |cffffd100T30:|r |cff66ccffFist of Justice|r [30s CD 6s stun at 20-yd range — #1 default!] or |cff66ccffRepentance|r / |cff66ccffEvil is a Point of View|r
• |cffffd100T45:|r |cff66ccffSacred Shield|r [30s absorb shield every 6s, costs 0 Holy Power — #1 personal survival!] or |cff66ccffSelfless Healer|r [3-stack instant Flash of Light on allies — #1 raid off-healing!]
• |cffffd100T60:|r |cff66ccffUnbreakable Spirit|r [-50% CD on Divine Shield, Divine Protection & Lay on Hands — #1 default!] or |cff66ccffClemency|r [2 charges on Hand spells!] / |cff66ccffHand of Purity|r (-80% DoT damage)
• |cffffd100T75:|r |cff66ccffSanctified Wrath|r [+50% Avenging Wrath duration (30s) & -50% Hammer of Wrath CD — #1 raid DPS!] or |cff66ccffHoly Avenger|r [2m CD — aligns with Avenging Wrath for on-demand add burst!] / |cff66ccffDivine Purpose|r
• |cffffd100T90:|r |cff66ccffExecution Sentence|r [1m CD — #1 single-target DPS!] or |cff66ccffLight's Hammer|r [1m CD — #1 for AoE!]

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Templar's Verdict|r (-10% damage taken for 6s after Templar's Verdict or Exorcism — huge progression DR!)
• |cff66ccffGlyph of Double Jeopardy|r (+20% Judgment damage when cast on a different second target — cleave DPS boost!)
• |cff66ccffGlyph of Mass Exorcism|r (Turns Exorcism into melee AoE — swap in for multi-target/cleave fights!)
• |cff66ccffGlyph of Hand of Sacrifice|r (Removes self-damage transfer so you can safely external tanks!) / |cff66ccffGlyph of Divine Protection|r (20% Physical + 20% Magic DR) / |cff66ccffGlyph of Inquisition|r
• |cff00ff88Minor Glyphs:|r |cff66ccffGlyph of the Righteous Retreat|r]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (MoP 5.4.8 — 60s Inquisition + GoAK Strength Snapshot!)|r
1. |cff888888T-1s:|r Activate |cff66ccffSeal of Truth|r -> pop |cff00ff88Potion of Mogu Power|r (+4,000 Str) -> pop |cff66ccffGuardian of Ancient Kings|r + |cff66ccffAvenging Wrath|r together (with |cffcc88ffSanctified Wrath|r; if not running Sanctified Wrath, pop GoAK 10s earlier!).
2. |cff00ff88Inquisition & Execution Sentence Snapshot:|r Build 3 Holy Power (|cff66ccffJudgment|r -> |cff66ccffCrusader Strike|r -> |cff66ccffExorcism|r) -> activate 60s |cff66ccffInquisition|r (+30% Holy damage) -> wait until |cff66ccffGuardian of Ancient Kings|r reaches full Strength stacks before casting |cff66ccffExecution Sentence|r (snapshots Strength on cast!).

|cffffd100SINGLE-TARGET PRIORITY (Pool to 5 Holy Power Rule!)|r
|cffffd1001.|r Keep 3-HP |cff66ccffInquisition|r (60s duration in 5.4) active at 100% uptime (begin pooling 3 HP when ~5s remain).
|cffffd1002.|r Cast |cff66ccffTemplar's Verdict|r immediately at 5 Holy Power (always prioritize Holy Power generators over TV when at 3–4 HP so you never waste cooldowns!).
|cffffd1003.|r Cast |cff66ccffExecution Sentence|r on cooldown.
|cffffd1004.|r Cast |cff66ccffHammer of Wrath|r on cooldown (<20% HP or during Avenging Wrath — with |cffcc88ffSanctified Wrath|r, weave `HoW -> Generator -> HoW -> TV`!).
|cffffd1005.|r Cast |cff66ccffCrusader Strike|r on cooldown -> |cff66ccffJudgment|r on cooldown -> free |cffcc88ff4-Set Tier 16|r |cff66ccffDivine Storm|r procs -> |cff66ccffExorcism|r (resets via |cffcc88ffThe Art of War|r) -> |cff66ccffTemplar's Verdict|r at 3–4 HP only when all generators are on CD.]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (2–3 Targets Cleave vs. 4+ Targets Seal Swap!)|r

|cffffd1001.|r |cff00ff882–3 Targets (Cleave):|r Keep |cff66ccffSeal of Truth|r active -> replace Templar's Verdict with |cff66ccffDivine Storm|r (except 4T15 procs on 2–3 targets) and replace Crusader Strike with |cff66ccffHammer of the Righteous|r. Tab-target constantly to stack |cffcc88ffCensure|r on every target & trigger |cff66ccffGlyph of Double Jeopardy|r (+20% Judgment)!
|cffffd1002.|r |cff00ff884+ Targets (Heavy AoE):|r Switch to |cff66ccffSeal of Righteousness|r if targets will live 30s+ (or during movement downtime) -> drop |cff66ccffLight's Hammer|r -> spam |cff66ccffHammer of the Righteous|r, |cff66ccffJudgment|r, |cff66ccffExorcism|r (w/ Glyph of Mass Exorcism), and |cff66ccffDivine Storm|r!]=],
[5] = [=[|cffffd100COOLDOWNS, TIER 16 PROCS & PALADIN RAID UTILITY|r
• |cffffd100Avenging Wrath (2m CD — 30s w/ Sanctified Wrath):|r +20% damage & healing + unlocks |cff66ccffHammer of Wrath|r — use as often as possible and align with |cff66ccffGuardian of Ancient Kings|r (3m CD) + Bloodlust/Heroism or boss burn phases!
• |cffffd1004-Set Tier 16 Divine Storm Procs:|r Watching for free empowered |cff66ccffDivine Storm|r procs from |cff00ff884-Set Tier 16|r is huge even on pure single-target — fire them immediately ahead of Exorcism & 3-HP TV!
|cffffd100RECOMMENDED RETRIBUTION PALADIN MACROS|r

• |cffffd1001. Mouseover Hand of Sacrifice:|r
|cff66ccff#showtooltip Hand of Sacrifice|r
|cff66ccff/cast [@mouseover,help,nodead][@target,help,nodead] Hand of Sacrifice|r
|cffccccccApplies external raid utility on mouseover without losing your boss target (same for HoP/Freedom/Lay on Hands).|r

• |cffffd1002. Focus / Target Rebuke:|r
|cff66ccff#showtooltip Rebuke|r
|cff66ccff/cast [@focus,exists][@target] Rebuke|r
|cffccccccInterrupts your focus target if set, otherwise your current target.|r
• |cffffd100Raid Utility & Survival:|r |cff66ccffDevotion Aura|r (-20% raid magic DR + silence/interrupt immunity), |cff66ccffBlessing of Kings|r (+5% Stats), |cff66ccffBlessing of Might|r (+3,000 Mastery), |cff66ccffRebuke|r (15s interrupt), |cff66ccffDivine Protection|r (-40% magic DR / 20% phys+magic w/ Glyph), |cff66ccffDivine Shield|r, and |cff66ccffCleanse|r.

• |cffffd1003. Divine Shield Toggle:|r
|cff66ccff#showtooltip Divine Shield|r
|cff66ccff/cancelaura Divine Shield|r
|cff66ccff/cast Divine Shield|r
|cffccccccPress once to soak lethal mechanics; press again immediately to cancel bubble and resume DPS.|r

• |cffffd1004. Mouseover Cleanse:|r
|cff66ccff#showtooltip Cleanse|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Cleanse|r
|cffccccccDispels Poison/Disease on mouseover raid frames without dropping your target.|r
]=],
[6] = [=[|cffffd100BIS GEAR LIST — RETRIBUTION PALADIN (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHelmet of Winged Triumph|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeMalkorok's Tainted Dog Tags|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Shoulders:|r |cffa335eePauldrons of Winged Triumph|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Gong-Lu, Strength of Xuen|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeBattleplate of Winged Triumph|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeBracers of Blind Hatred|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Norushen)|r
• |cffffd100Hands:|r |cffa335eeGauntlets of Winged Triumph|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeDemolisher's Reinforced Belt|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Legs:|r |cffa335eeLegplates of Unthinking Strife|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Feet:|r |cffa335eeWolf-Rider Spurs|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Ring 1:|r |cffa335eeBloodclaw Band|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Ring 2:|r |cffa335eeSeal of the Forgotten Kings|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Trinket 1:|r |cffa335eeEvil Eye of Galakras|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Galakras)|r
• |cffffd100Trinket 2:|r |cffa335eeThok's Tail Tip|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Weapon:|r |cffa335eeGreatsword of Pride's Fall|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Trinkets:|r

   |cff66ccff»|r |cffa335eeThok's Tail Tip|r |cffff8000[566 -> 582]|r — #1 BiS trinket for Retribution Paladin (Thok).
   |cff66ccff»|r |cffa335eeEvil Eye of Galakras|r |cffff8000[572 -> 588]|r — #2 BiS trinket for Retribution Paladin (Galakras).

• |cffffd100Set Bonuses & Weapons:|r Tier 16 2P is weak while 4P is very strong; hold 4P Tier 15 until you can equip 4P Tier 16. Always take the highest item level 2H weapon (prioritise Haste if below 40% Haste cap) and Tier pieces over non-set items.]=],
}

TG.TwinStarGuides["PRIEST_Discipline"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff66ccffIntellect|r > |cff00ff88Spirit (to Comfort — ~10,000–13,000)|r > |cffff9933Critical Strike|r > |cffcc88ffMastery (Shield Discipline)|r > |cffccccccHaste|r
• |cff66ccffWhy Crit > Mastery > Haste for Discipline in 5.4.8?|r Critical heals trigger |cffcc88ffDivine Aegis|r (places an absorb shield equal to 100% of the crit bonus!), double-dipping with Mastery: Shield Discipline! Plus |cffcc88ffRapture|r restores Mana every 12s scaled off Spirit — letting Discipline run lower Spirit than other healers and dump stats into Critical Strike!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Haste into Spirit until comfortable mana regen (~10,000–13,000 Spirit — higher on 25HC progression), then dump everything into Critical Strike -> Mastery!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Courageous Primal Diamond (Legendary Healer) / Revitalizing Primal Diamond
• |cffff4444Red:|r Potent Vermilion Onyx (+80 Int / +160 Crit) or Brilliant Primordial Ruby (+160 Int)
• |cffffd100Yellow:|r Smooth Sun's Radiance (+320 Crit — #1 Discipline gem!)
• |cff4488ffBlue:|r Misty Wild Jade (+160 Crit / +160 Spirit) or Purified Imperial Amethyst (+80 Int / +160 Spirit)

• |cff66ccffEnchants:|r Shoulders: Greater Crane Wing | Cloak: +180 Int | Chest: +80 Stats (or +300 Spirit) | Bracers: +180 Int | Gloves: +170 Mastery | Legs: Greater Pearlescent Spellthread | Boots: Pandaren's Step | Weapon: Jade Spirit | Off-Hand: +165 Int
• |cff00ff88Consumables:|r Flask of the Warm Sun (+1,000 Int) or Falling Leaves (+1,000 Spirit) | Mogu Fish Stew (+300 Int) | Master Mana Potion / Potion of Focus

|cffffd100HEALER GEMMING & SPIRIT — WHY & WHEN TO SWAP|r
• |cff66ccffWhy Two Setups?|r Discipline Priests scale exponentially with |cff66ccffCrit|r (Divine Aegis shields + stronger Atonement) and recover mana via |cff66ccffRapture|r:
• |cffff993325HC Progression (Healer Mana):|r Crit > Mastery with balanced Spirit (~10–11k) for reliable Spirit Shell & Prayer of Healing ramps.
• |cff00ff8810HC / Farm (Healer Throughput):|r Run low Spirit (~8k) + full Crit gems for massive Atonement, Divine Star & Divine Aegis throughput.

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Tailoring|r (Darkglow Embroidery +3,000 Spirit proc) + |cffffd100Blacksmithing|r (+2 sockets = +640 Crit) or |cffffd100Engineering|r (Synapse Springs +1,920 Int every 1m — aligns with Spirit Shell & Archangel!)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Troll|r (Berserking +20% Haste — supercharges Spirit Shell & Prayer of Healing!) / |cff00ff88Blood Elf|r (+2% Mana) | Alliance: |cff00ff88Human|r (+3% Spirit) / |cff00ff88Worgen|r (+1% Crit)
• |cffffd10025HC Progression vs 10HC Farm:|r |cffff993325HC Prog:|r Crit > Mastery with balanced Spirit (~10–11k) for reliable Spirit Shell & Prayer of Healing ramps. |cff00ff8810HC Farm:|r Low Spirit (~8k) + full Crit gems for massive Atonement & Divine Star throughput.
]=],

[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffVoid Tendrils|r (20s AoE root on up to 5 enemies) | |cff66ccffPsyfiend|r | |cff66ccffDominate Mind|r
• |cffffd100T30:|r |cff66ccffBody and Soul|r [+60% speed for 4s on Power Word: Shield & Leap of Faith — #1 targeted sprint!] or |cff66ccffAngelic Feather|r [+80% speed for 6s, 3 charges — great for personal movement!]
• |cffffd100T45:|r |cff66ccffPower Word: Solace|r [10s CD, 0 mana, restores 1% max mana + smart-heals via Atonement — #1 default!] or |cff66ccffMindbender|r (1m CD Shadowfiend upgrade — zero-effort mana regen)
• |cffffd100T60:|r |cff66ccffDesperate Prayer|r [2m CD — instant 30% max HP self-heal — #1 default!] or |cff66ccffAngelic Bulwark|r (passive 20% HP shield below 30% HP, 90s ICD)
• |cffffd100T75:|r |cff66ccffTwist of Fate|r [+15% damage & healing for 10s after damaging/healing a <35% HP target — double-dips with Atonement — #1 choice!] or |cff66ccffDivine Insight|r (Penance removes Weakened Soul) / |cff66ccffPower Infusion|r
• |cffffd100T90:|r |cff66ccffDivine Star|r [15s CD 24-yd yo-yo — #1 for stacked raids!] | |cff66ccffHalo|r [40s CD — peak healing at exactly 25 yds!] | |cff66ccffCascade|r [25s CD — #1 for spread raids!]

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Penance|r (Lets you cast Penance while moving for +20% mana cost — near-mandatory on movement encounters!)
• |cff66ccffGlyph of Inner Sanctum|r (-6% spell damage taken while Inner Fire is active — great passive survival!)
• |cff66ccffGlyph of Weakened Soul|r (Reduces Weakened Soul duration by 2s so you can re-shield targets faster)
• |cff66ccffGlyph of Fade|r (-10% damage taken for 10s on 30s CD) / |cff66ccffGlyph of Holy Fire|r (+10-yd Atonement range) / |cff66ccffGlyph of Binding Heal|r (10-man swap) / |cff66ccffGlyph of Mass Dispel|r]=],
[3] = [=[|cffffd100PRE-PULL SPIRIT SHELL & ATONEMENT ENGINE (MoP 5.4.8)|r
1. |cff888888T-15s:|r Ensure |cff66ccffInner Fire|r & |cff66ccffPower Word: Fortitude|r are active -> at |cff888888T-12s|r, pop |cff66ccffSpirit Shell|r and cast |cff66ccffPrayer of Healing|r across raid groups to pre-stack absorb shields up to 60% of your max HP, then cast |cff66ccffPower Word: Shield|r on tanks!
2. |cff00ff88Atonement Healing (Low/Moderate Damage):|r Cast |cff66ccffPower Word: Solace|r (or Holy Fire) -> |cff66ccffPenance|r -> |cff66ccffSmite|r (smart-heals lowest ally within 40 yds for 90% of damage dealt & stacks |cffcc88ffEvangelism|r to 5 for |cff66ccffArchangel|r! Keep your own HP topped off, as Atonement heals you for only 50%).

|cffffd100SINGLE-TARGET & TANK HEALING PRIORITY|r
|cffffd1001.|r Cast |cff66ccffPower Word: Shield|r on the active tank roughly every 12s (triggers |cffcc88ffRapture|r mana return & grants |cffcc88ffBorrowed Time|r -15% cast time on your next spell!).
|cffffd1002.|r Cast |cff66ccffPenance|r on cooldown (unless the tank needs immediate |cff66ccffGreater Heal|r spam).
|cffffd1003.|r Keep |cff66ccffPrayer of Mending|r bouncing on cooldown.
|cffffd1004.|r High Sustained Damage: weave |cff66ccffPower Word: Shield|r (Borrowed Time) -> |cff66ccffGreater Heal|r (reduces Weakened Soul by 2s via |cffcc88ffStrength of Soul|r).
|cffffd1005.|r Emergency: cast |cff66ccffFlash Heal|r or |cff66ccffBinding Heal|r (if you also need healing).]=],
[4] = [=[|cffffd100RAID & AOE HEALING PRIORITY (Archangel + Spirit Shell Pre-Shielding!)|r

|cffffd1001.|r |cff00ff88Pre-Shielding Burst Phases (1m CD, 10s Duration in 5.4):|r ~10s before heavy raid-wide damage hits, pop 5-stack |cff66ccffArchangel|r (+25% healing for 18s) + |cff66ccffSpirit Shell|r (+ |cff66ccffInner Focus|r) and cast |cff66ccffPrayer of Healing|r across raid groups to blanket zero-overheal absorb shields!
|cffffd1002.|r |cff00ff88Ongoing Raid Damage:|r Cast |cff66ccffPrayer of Mending|r on cooldown -> cast |cff66ccffDivine Star|r (stacked), |cff66ccffHalo|r (at 25 yds), or |cff66ccffCascade|r (spread) -> blanket |cff66ccffPower Word: Shield|r on vulnerable targets -> cast |cff66ccffPrayer of Healing|r when 3+ players in a group need healing (use |cff66ccffBinding Heal|r w/ Glyph if heavily spread).]=],
[5] = [=[|cffffd100COOLDOWNS, MANA MANAGEMENT & PRIEST UTILITY|r
• |cffffd100Power Word: Barrier (3m CD):|r Reduces all damage taken by 25% for 10s inside the dome — coordinate for stacked raid damage phases.
• |cffffd100Pain Suppression (3m CD):|r Reduces all damage taken by 40% for 8s — use proactively on tanks before lethal spikes.
• |cffffd100Void Shift (6m CD — Off-GCD):|r Swaps health % with an ally — macro |cff888888/cast [@player] Power Word: Shield -> /cast [@mouseover] Void Shift|r and follow immediately with |cff66ccffDesperate Prayer|r!
• |cffffd100Inner Focus (45s CD — Reduced by Greater Heal):|r +25% Crit & 0 mana cost on your next Prayer of Healing / Greater Heal — use strictly on cooldown!
• |cffffd100Mana Regeneration:|r Proc |cffcc88ffRapture|r every ~12s via Power Word: Shield, cast |cff66ccffMindbender|r (1m CD) / |cff66ccffShadowfiend|r (3m CD) on cooldown, and channel |cff66ccffHymn of Hope|r (6m CD — prioritizes healers in 5.4; even 1 tick + cancel grants +15% max mana for 8s!).
• |cffffd100Raid Utility:|r |cff66ccffPower Word: Fortitude|r (+10% Stamina), |cff66ccffPurify|r (Magic/Disease dispel), |cff66ccffMass Dispel|r, |cff66ccffLeap of Faith|r, and |cff66ccffFade|r (-10% DR w/ Glyph).
|cffffd100RECOMMENDED DISCIPLINE PRIEST MACROS|r

• |cffffd1001. Atonement Penance (Target / Focus / Target-of-Target):|r

|cff66ccff#showtooltip Penance|r
|cff66ccff/cast [@focus,harm,nodead][@target,harm,nodead][@targettarget,harm,nodead] Penance|r
|cffccccccFires offensive Penance at your focus, enemy target, or tank's target without dropping your friendly healing target (use the same template for Holy Fire & Smite; bind separately from healing Penance).|r

• |cffffd1002. Mouseover Power Word: Shield:|r

|cff66ccff#showtooltip Power Word: Shield|r
|cff66ccff/cast [@mouseover,help,nodead][@target,help,nodead][@player] Power Word: Shield|r
|cffccccccInstant mouseover shields on raid frames (use the same template for Pain Suppression, Levitate & Purify).|r

• |cffffd1003. Mouseover Leap of Faith:|r

|cff66ccff#showtooltip Leap of Faith|r
|cff66ccff/cast [@mouseover,help,nodead][@target,help,nodead] Leap of Faith|r
|cffccccccPulls a raid member out of danger on mouseover without losing your target.|r
]=],
[6] = [=[|cffffd100BIS GEAR LIST — DISCIPLINE PRIEST (5.4.8)|r
• |cffffd100Head:|r |cffa335eeCowl of the Ternion Glory|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeNecklace of Fading Light|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Shoulders:|r |cffa335eeMantle of the Ternion Glory|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Jina-Kang, Kindness of Chi-Ji|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeRobes of the Ternion Glory|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeBracers of the Broken Fault|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Norushen)|r
• |cffffd100Hands:|r |cffa335eeHandwraps of the Ternion Glory|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeSash of the Last Guardian|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Fallen Protectors)|r
• |cffffd100Legs:|r |cffa335eeLeggings of Furious Flame|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Feet:|r |cffa335eeSandals of Two Little Bees|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils)|r
• |cffffd100Ring 1:|r |cffa335eeLaser-Slice Signet|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Ring 2:|r |cffa335eeSeal of Eternal Sorrow|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Trinket 1:|r |cffa335eePrismatic Prison of Pride|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Trinket 2:|r |cffa335eeDysmorphic Samophlange of Discontinuity|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Main Hand:|r |cffa335eeHellscream's Warmace|r |cffff8000[582 Heroic Heirloom]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Off-Hand:|r |cffa335eePurehearted Cricket Cage|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Fallen Protectors)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Trinkets:|r

   |cff66ccff»|r |cffa335eePrismatic Prison of Pride|r |cffff8000[566 -> 582]|r — #1 BiS healing trinket; replace T15 trinkets ASAP before going for HC (Sha of Pride).
   |cff66ccff»|r |cffa335eeDysmorphic Samophlange of Discontinuity|r |cffff8000[566 -> 582]|r — #2 BiS healing trinket (Siegecrafter).


• |cffffd100Weapons (Item Level First — 1H + Off-Hand vs. 2H Staff):|r

   |cff66ccff»|r |cffa335eeHellscream's Warmace|r |cffff8000[582 Heroic Heirloom]|r — #1 1H Heirloom Mace (Garrosh).
   |cff66ccff»|r |cffa335eeRik'kal's Bloody Scalpel|r |cffff8000[572 -> 588]|r — top Warforged 1H Dagger (Paragons).
   |cff66ccff»|r |cffa335eeKardris' Scepter|r |cffff8000[572 -> 588]|r — top Warforged 1H Mace (Dark Shamans).
   |cff66ccff»|r |cffa335eeJuggernaut's Power Core|r |cffff8000[572 -> 588]|r — top Warforged Off-Hand (Iron Juggernaut).
   |cff66ccff»|r |cffa335eeRevelations of Y'Shaarj|r |cffff8000[572 -> 588]|r — strong Warforged Off-Hand alternative (Garrosh).
   |cff66ccff»|r |cffa335eeGaze of Arrogance|r |cffff8000[572 -> 588]|r — top Warforged 2H Staff (Sha of Pride).
• |cffffd100Set Bonuses & Gearing:|r Tier 16 2-piece bonus is a must-have ASAP. Aim for Tier 16 4-piece bonus if raiding 25-man (otherwise ignore it). Always prioritise Tier pieces over higher ilvl non-set items.]=],
}

TG.TwinStarGuides["PRIEST_Holy"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff66ccffIntellect|r > |cff00ff88Spirit (to Comfort)|r > |cffff9933Haste (to Breakpoint)|r > |cffcc88ffMastery (Echo of Light)|r > |cffccccccCritical Strike|r > |cffff9933Haste|r
• |cff66ccffWhy Mastery #1 Throughput Stat?|r Mastery: Echo of Light places a stacking 6-second HoT on targets for up to 30%+ of EVERY direct heal you cast (Circle of Healing, Prayer of Healing, Renew, Flash Heal, Divine Star) — accounting for 25–35% of your total raid healing!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Critical Strike into Spirit until comfortable mana regen (~12,000–15,000 Spirit), reach your target Haste breakpoint (4,721 or 9,224), and dump all remaining stats into Mastery!

|cffffd100HASTE BREAKPOINTS (MoP 5.4.8 — With 5% Raid Haste)|r
• |cffcccccc3,039 Haste|r (Starter Cap — +2 extra Renew ticks in Chakra: Serenity / +1 base Renew tick)
• |cff00ff884,721 Haste|r (Main T16 / SoO BiS Cap — +2 extra Renew ticks & +2 extra Divine Hymn ticks -> then stack Mastery!)
• |cff00ff889,224 Haste|r (High-Haste Renew Blanketing Build — +3 extra Renew ticks; viable in 572 WF gear if mana allows)

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Courageous Primal Diamond (Legendary Healer) / Revitalizing Primal Diamond
• |cffff4444Red:|r Artful Vermilion Onyx (+80 Int / +160 Mastery) or Brilliant Primordial Ruby (+160 Int)
• |cffffd100Yellow:|r Fractured Sun's Radiance (+320 Mastery) or Quick Sun's Radiance (+320 Haste — until 4,721 / 9,224 cap)
• |cff4488ffBlue:|r Zen Wild Jade (+160 Mastery / +160 Spirit) or Purified Imperial Amethyst (+80 Int / +160 Spirit)

• |cff66ccffEnchants:|r Shoulders: Greater Crane Wing | Cloak: +180 Int | Chest: +80 Stats (or +300 Spirit) | Bracers: +180 Int | Gloves: +170 Mastery (or +170 Haste) | Legs: Greater Pearlescent Spellthread | Boots: Pandaren's Step | Weapon: Jade Spirit | Off-Hand: +165 Int
• |cff00ff88Consumables:|r Flask of the Warm Sun (+1,000 Int) or Falling Leaves (+1,000 Spirit) | Mogu Fish Stew (+300 Int) | Master Mana Potion / Potion of Focus

|cffffd100HEALER GEMMING & SPIRIT — WHY & WHEN TO SWAP|r
• |cff66ccffWhy Two Setups?|r Holy Priests rely on |cff66ccffHaste breakpoints|r for extra Renew / Sanctuary ticks and have high mana demand during AoE phases:
• |cffff993325HC Progression (Healer Mana):|r Hit the 9,224 Haste breakpoint + high Spirit (~13k+) for sustained Sanctuary & Circle of Healing spam.
• |cff00ff8810HC / Farm (Healer Throughput):|r Drop to the 4,721 Haste breakpoint with lower Spirit and stack Mastery (Echo of Light) for raw AoE healing.

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Tailoring|r (Darkglow Embroidery +3,000 Spirit proc — huge mana regen!) + |cffffd100Blacksmithing|r (+2 sockets = +640 Mastery/Haste) or |cffffd100Engineering|r (Synapse Springs +1,920 Int every 1m — aligns with Divine Hymn!)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Troll|r (Berserking +20% Haste — supercharges Divine Hymn!) / |cff00ff88Blood Elf|r (+2% Mana via Arcane Torrent) | Alliance: |cff00ff88Human|r (+3% Spirit — #1 Alliance Healer!) / |cff00ff88Draenei|r (Gift of the Naaru)
• |cffffd10025HC Progression vs 10HC Farm:|r |cffff993325HC Prog:|r 9,224 Haste breakpoint + high Spirit (~13k+) for sustained Sanctuary & Circle of Healing spam. |cff00ff8810HC Farm:|r 4,721 Haste breakpoint + low Spirit and max Mastery for raw AoE throughput.
]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffVoid Tendrils|r (20s AoE root on up to 5 enemies) | |cff66ccffPsyfiend|r | |cff66ccffDominate Mind|r
• |cffffd100T30:|r |cff66ccffAngelic Feather|r [+80% speed for 6s, 3 charges — #1 default; never interferes with a Disc Priest's Weakened Soul!] or |cff66ccffBody and Soul|r
• |cffffd100T45:|r |cff66ccffMindbender|r [1m CD — steady mana regen for 25-man!] or |cff66ccffFrom Darkness, Comes Light|r [free instant Flash Heals + Serendipity — #1 in 10-man!] / |cff66ccffPower Word: Solace|r (1% max mana per cast)
• |cffffd100T60:|r |cff66ccffDesperate Prayer|r [2m CD — instant 30% max HP self-heal — #1 default!] or |cff66ccffAngelic Bulwark|r (passive 20% HP shield below 30% HP, 90s ICD)
• |cffffd100T75:|r |cff66ccffDivine Insight|r [40% chance on Greater Heal / PoH to reset Prayer of Mending & bounce all charges — #1 in 25-man!] or |cff66ccffPower Infusion|r [#1 in 10-man!] / |cff66ccffTwist of Fate|r (+15% healing below 20% HP)
• |cffffd100T90:|r |cff66ccffCascade|r [25s CD — #1 in 10-man & spread raids; refreshes Renew in Chakra: Serenity!] | |cff66ccffDivine Star|r [15s CD 24-yd yo-yo — #1 in stacked raids!] | |cff66ccffHalo|r (40s CD, peak at 25 yds)

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Circle of Healing|r (Heals 1 extra raid target for +35% mana cost — top throughput at high Spirit gear levels!)
• |cff66ccffGlyph of Lightspring|r / |cff66ccffGlyph of Lightwell|r (Boosts automatic <50% HP smart-healing & adds +2 charges to Lightwell)
• |cff66ccffGlyph of Renew|r (+33% Renew tick healing for -3s duration — #1 in 10-man while maintaining Renew via Chakra: Serenity!)
• |cff66ccffGlyph of Binding Heal|r (+3rd target in 10-man) / |cff66ccffGlyph of Fade|r (-10% DR on 30s CD) / |cff66ccffGlyph of Prayer of Mending|r / |cff66ccffGlyph of Spirit of Redemption|r]=],
[3] = [=[|cffffd100PRE-PULL SETUP & CHAKRA SELECTION (MoP 5.4.8)|r
1. |cff888888T-15s:|r Ensure |cff66ccffInner Fire|r & |cff66ccffPower Word: Fortitude|r are active -> place |cff66ccffLightwell|r near the raid (heals <50% HP players automatically in 5.4!).
2. |cff00ff88Choose Your Chakra:|r Enter |cff66ccffChakra: Sanctuary|r for 25-man raid healing (-2s Circle of Healing CD & unlocks Holy Word: Sanctuary), or |cff66ccffChakra: Serenity|r for 10-man & tank/single-target healing (+25% ST healing & refreshes Renew!).

|cffffd100SINGLE-TARGET & TANK HEALING PRIORITY (Chakra: Serenity)|r
|cffffd1001.|r Keep |cff66ccffRenew|r rolling on the tank and refresh it automatically via |cff66ccffHoly Word: Serenity|r on cooldown (also grants +25% Crit chance on the target for 6s!).
|cffffd1002.|r Keep |cff66ccffPrayer of Mending|r bouncing on the tank on cooldown.
|cffffd1003.|r Low/Moderate Damage: cast |cff66ccffHeal|r; Moderate/High Sustained Damage: cast |cff66ccffGreater Heal|r.
|cffffd1004.|r Emergency Spike: cast |cff66ccffFlash Heal|r or |cff66ccffBinding Heal|r (builds |cffcc88ffSerendipity|r stacks to hasten your next |cff66ccffGreater Heal|r or |cff66ccffPrayer of Healing|r!). Note: avoid Power Word: Shield when a Disc Priest is in your raid!]=],
[4] = [=[|cffffd100RAID & AOE HEALING PRIORITY (25-Man Sanctuary vs. 10-Man Serenity!)|r

|cffffd1001.|r |cff00ff8825-Man Raid Healing (Chakra: Sanctuary):|r Cast |cff66ccffCircle of Healing|r strictly on cooldown (whenever 3+ players are injured) -> keep |cff66ccffPrayer of Mending|r on CD & consume |cffcc88ffDivine Insight|r procs immediately -> drop |cff66ccffHoly Word: Sanctuary|r on stacked melee/raid right before heavy damage (heals 6 most injured players for 30s) -> pre-HoT with |cff66ccffRenew|r -> spam |cff66ccffPrayer of Healing|r on groups with 3+ injured players!
|cffffd1002.|r |cff00ff8810-Man Raid Healing (Chakra: Serenity):|r Blanket |cff66ccffRenew|r across 3–8 raid members and refresh them via |cff66ccffHoly Word: Serenity|r + |cff66ccffCascade|r on CD (swap into |cff66ccffChakra: Sanctuary|r + |cff66ccffPrayer of Healing|r when the whole raid stacks!).]=],
[5] = [=[|cffffd100HEALING COOLDOWNS, MANA MANAGEMENT & PRIEST UTILITY|r
• |cffffd100Divine Hymn (3m CD):|r Channeled 8s smart-heal on the 5 lowest-health raid members + increases healing received by +10% for 8s — coordinate in healer rotations!
• |cffffd100Guardian Spirit (3m CD):|r Increases all healing received by +60% for 10s AND prevents a killing blow by healing the target to 50% max HP!
• |cffffd100Void Shift (6m CD — Off-GCD):|r Swaps health % with a low-HP ally — immediately follow with |cff66ccffDesperate Prayer|r (or Healthstone) to top yourself off!
• |cffffd100Lightwell (3m CD):|r Drop slightly before heavy raid damage phases for free automatic smart-healing.
• |cffffd100Mana Regeneration:|r Cast |cff66ccffMindbender|r (1m CD) / |cff66ccffShadowfiend|r (3m CD) on cooldown, and channel |cff66ccffHymn of Hope|r (6m CD — prioritizes healers in 5.4; even 1 tick + cancel grants +15% max mana for 8s!).
• |cffffd100Raid Utility:|r |cff66ccffPower Word: Fortitude|r (+10% Stamina), |cff66ccffPurify|r (Magic/Disease dispel), |cff66ccffMass Dispel|r, |cff66ccffLeap of Faith|r, and |cff66ccffFade|r (-10% DR w/ Glyph).
|cffffd100RECOMMENDED HOLY PRIEST MACROS|r

• |cffffd1001. Mouseover Guardian Spirit:|r
|cff66ccff#showtooltip Guardian Spirit|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@mouseover,help,nodead][@target,help,nodead][@player] Guardian Spirit|r
|cffccccccCancels current cast and saves a dying target immediately on mouseover.|r

• |cffffd1002. Mouseover Heal / Purify:|r
|cff66ccff#showtooltip Renew|r
|cff66ccff/cast [@mouseover,help,nodead][@target,help,nodead][@player] Renew|r
|cffccccccFast mouseover healing on raid frames (use the same template for Circle of Healing, Prayer of Mending, Leap of Faith & Purify).|r

• |cffffd1003. Mouseover Leap of Faith:|r
|cff66ccff#showtooltip Leap of Faith|r
|cff66ccff/cast [@mouseover,help,nodead][@target,help,nodead] Leap of Faith|r
|cffccccccPulls an ally out of lethal mechanics on mouseover.|r
]=],
[6] = [=[|cffffd100BIS GEAR LIST — HOLY PRIEST (5.4.8)|r
• |cffffd100Head:|r |cffa335eeCowl of the Ternion Glory|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeNecklace of Fading Light|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Shoulders:|r |cffa335eeMantle of the Ternion Glory|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Jina-Kang, Kindness of Chi-Ji|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeRobes of the Ternion Glory|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeBracers of the Broken Fault|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Norushen)|r
• |cffffd100Hands:|r |cffa335eeHandwraps of the Ternion Glory|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeSash of the Last Guardian|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Fallen Protectors)|r
• |cffffd100Legs:|r |cffa335eeLeggings of Furious Flame|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Feet:|r |cffa335eeSandals of Two Little Bees|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils)|r
• |cffffd100Ring 1:|r |cffa335eeLaser-Slice Signet|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Ring 2:|r |cffa335eeSeal of Eternal Sorrow|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Trinket 1:|r |cffa335eePrismatic Prison of Pride|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Trinket 2:|r |cffa335eeDysmorphic Samophlange of Discontinuity|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Main Hand:|r |cffa335eeHellscream's Warmace|r |cffff8000[582 Heroic Heirloom]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Off-Hand:|r |cffa335eePurehearted Cricket Cage|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Fallen Protectors)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Trinkets:|r

   |cff66ccff»|r |cffa335eePrismatic Prison of Pride|r |cffff8000[566 -> 582]|r — #1 BiS healing trinket; replace T15 trinkets ASAP before going for HC (Sha of Pride).
   |cff66ccff»|r |cffa335eeDysmorphic Samophlange of Discontinuity|r |cffff8000[566 -> 582]|r — #2 BiS healing trinket (Siegecrafter).
   |cff66ccff»|r |cffa335eeNazgrim's Burnished Insignia|r |cffff8000[572 -> 588]|r — viable alternative if one of the top two trinkets does not drop (Nazgrim).


• |cffffd100Weapons (Item Level First — 1H + Off-Hand vs. 2H Staff):|r

   |cff66ccff»|r |cffa335eeHellscream's Warmace|r |cffff8000[582 Heroic Heirloom]|r — #1 1H Heirloom Mace (Garrosh).
   |cff66ccff»|r |cffa335eeRik'kal's Bloody Scalpel|r |cffff8000[572 -> 588]|r — top Warforged 1H Dagger (Paragons).
   |cff66ccff»|r |cffa335eeKardris' Scepter|r |cffff8000[572 -> 588]|r — top Warforged 1H Mace (Dark Shamans).
   |cff66ccff»|r |cffa335eeJuggernaut's Power Core|r |cffff8000[572 -> 588]|r — top Warforged Off-Hand (Iron Juggernaut).
   |cff66ccff»|r |cffa335eeRevelations of Y'Shaarj|r |cffff8000[572 -> 588]|r — strong Warforged Off-Hand alternative (Garrosh).
   |cff66ccff»|r |cffa335eeGaze of Arrogance|r |cffff8000[572 -> 588]|r — top Warforged 2H Staff (Sha of Pride).
• |cffffd100Set Bonuses & Gearing:|r Tier 16 2-piece bonus is a must-have ASAP. Aim for Tier 16 4-piece bonus if raiding 25-man (otherwise ignore it). Always prioritise Tier pieces over higher ilvl non-set items.]=],
}

TG.TwinStarGuides["PRIEST_Shadow"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff66ccffIntellect|r > |cff00ff88Hit / Spirit (15.00% / 5,100)|r > |cffff9933Haste (to Breakpoint)|r > |cffff9933Critical Strike|r > |cffcc88ffMastery (Shadowy Recall)|r > |cffff9933Haste|r
• |cff66ccffTwisted Faith Passive:|r Every point of Spirit on your gear converts 1:1 into Spell Hit rating (so healer cloth with Spirit is equally viable!). Critical Strike triggers extra |cffcc88ffShadowy Apparitions|r on SW:Pain ticks!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Mastery into Hit/Spirit until 15.00% (5,100 rating; 4,760 for Draenei), reach your target Haste breakpoint (10,124 or 14,873), and dump remaining stats into Critical Strike -> Mastery!

|cffffd100HASTE BREAKPOINTS (MoP 5.4.8 — With 5% Raid Haste)|r
• |cffcccccc8,085 Haste|r (Starter Cap — +2 Vampiric Touch & Devouring Plague ticks, +3 Shadow Word: Pain ticks)
• |cff00ff8810,124 Haste|r (Standard SoO Cap — +3 VT & DP ticks, +4 SW:Pain ticks -> then stack Crit!)
• |cff00ff8814,873 Haste|r (Main 25HC WF BiS Cap — +4 Vampiric Touch & Devouring Plague ticks, +5 Shadow Word: Pain ticks -> then stack Crit!)

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Sinister Primal Diamond (Legendary DPS) / Burning Primal Diamond
• |cffff4444Red:|r Reckless Vermilion Onyx (+80 Int / +160 Haste) or Potent Vermilion Onyx (+80 Int / +160 Crit) or Brilliant Primordial Ruby (+160 Int)
• |cffffd100Yellow:|r Quick Sun's Radiance (+320 Haste — until 10,124 / 14,873 cap) or Smooth Sun's Radiance (+320 Crit — after Haste cap)
• |cff4488ffBlue:|r Lightning Wild Jade (+160 Haste / +160 Hit) or Purified Imperial Amethyst (+80 Int / +160 Spirit)

• |cff66ccffEnchants:|r Shoulders: Greater Crane Wing | Cloak: +180 Int | Chest: +80 Stats | Bracers: +180 Int | Gloves: +170 Haste | Legs: Greater Cerulean Spellthread | Boots: Pandaren's Step | Weapon: Jade Spirit | Off-Hand: +165 Int
• |cff00ff88Consumables:|r Flask of the Warm Sun (+1,000 Int) | Mogu Fish Stew (+300 Int) | Potion of the Jade Serpent (+4,000 Int)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Int every 1m — snapshots DoTs & Shadowfiend!) + |cffffd100Tailoring|r (Lightweave Embroidery +2,000 Int proc) or |cffffd100Blacksmithing|r (+2 sockets = +640 Haste/Crit)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Troll|r (Berserking +20% Haste — #1 Shadow DPS!) > |cffccccccGoblin|r (+1% Haste) | Alliance: |cff00ff88Worgen|r (+1% Crit — #1 Alliance Shadow DPS!) > |cffccccccDraenei|r (+1% Hit)]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffVoid Tendrils|r [20s AoE root on up to 5 enemies — #1 default!] | |cff66ccffPsyfiend|r | |cff66ccffDominate Mind|r
• |cffffd100T30:|r |cff66ccffBody and Soul|r [+60% speed for 4s on Power Word: Shield & Leap of Faith; never drops Shadowform — #1 default!] or |cff66ccffAngelic Feather|r (+80% for 6s, 3 charges)
• |cffffd100T45:|r |cff66ccffSolace and Insanity|r [+99% Mind Flay damage during 3-Orb Devouring Plague — #1 single-target!] or |cff66ccffFrom Darkness, Comes Light|r [#1 multi-DoT!] / |cff66ccffMindbender|r (#1 heavy movement/burst)
• |cffffd100T60:|r |cff66ccffDesperate Prayer|r [2m CD — instant 30% max HP self-heal — #1 default!] or |cff66ccffAngelic Bulwark|r (passive 20% HP shield below 30% HP, 90s ICD)
• |cffffd100T75:|r |cff66ccffTwist of Fate|r [+15% damage & healing for 10s after damaging/healing a <35% HP target — #1 overall!] or |cff66ccffDivine Insight|r [5% SW:Pain tick resets instant Mind Blast — #1 multi-target movement!]
• |cffffd100T90:|r |cff66ccffHalo|r [40s CD — #1 ST & stacked DPS at exact 25-yd range!] | |cff66ccffCascade|r [25s CD — #1 spread multi-target!] | |cff66ccffDivine Star|r (15s CD 24-yd yo-yo — strong progression healing)

|cffffd100MAJOR & MINOR GLYPHS (Note: Dark Binding is baseline in 5.4!)|r
• |cff66ccffGlyph of Inner Sanctum|r (-6% spell damage taken while Inner Fire is active — top progression survivability!)
• |cff66ccffGlyph of Fade|r (-10% all damage taken for 10s on a 30s CD — turns Fade into a minor defensive wall!)
• |cff66ccffGlyph of Focused Mending|r (Bounces Prayer of Mending solely between you and your target for steady self-healing) / |cff66ccffGlyph of Vampiric Embrace|r (+25% burst raid heal) / |cff66ccffGlyph of Mass Dispel|r / |cff66ccffGlyph of Dispersion|r (-15s CD)]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (MoP 5.4.8 — Shadowform + Inner Fire + DoT Snapshots)|r
1. |cff888888T-10s:|r Ensure |cff66ccffShadowform|r, |cff66ccffInner Fire|r, & |cff66ccffPower Word: Fortitude|r are active.
2. |cff888888T-2.5s:|r Pop |cff00ff88Potion of the Jade Serpent|r (+4,000 Int) -> pre-cast |cff66ccffVampiric Touch|r -> |cff66ccffMind Blast|r -> |cff66ccffShadow Word: Pain|r -> summon |cff66ccffShadowfiend|r / |cff66ccffMindbender|r (after Bloodlust/Heroism if popped on pull!) -> |cff66ccffMind Flay|r filler.

|cffffd100SINGLE-TARGET PRIORITY (3-Orb Devouring Plague + Insanity Channel)|r
|cffffd1001.|r Cast |cff66ccffDevouring Plague|r at 3 Shadow Orbs (ensure |cff66ccffSW: Pain|r & |cff66ccffVampiric Touch|r have >=7.5s left first so you don't interrupt your Insanity channel!).
|cffffd1002.|r Cast |cff66ccffMind Blast|r strictly on cooldown when at <3 Shadow Orbs (fire |cffcc88ffDivine Insight|r procs immediately!).
|cffffd1003.|r Cast |cff66ccffShadow Word: Death|r on targets below 20% HP when at <3 Shadow Orbs (always fire BOTH charges back-to-back!).
|cffffd1004.|r Channel |cff66ccffMind Flay (Insanity)|r while |cff66ccffDevouring Plague|r is active (clip the final tick when chaining consecutive Mind Flays!).
|cffffd1005.|r Maintain |cff66ccffShadow Word: Pain|r & |cff66ccffVampiric Touch|r (refresh just before the final tick; DoTs snapshot Spell Power & Haste on cast!).
|cffffd1006.|r Channel |cff66ccffMind Flay|r as filler (while moving, fire your 2nd |cff66ccffSW: Death|r charge or refresh |cff66ccffSW: Pain|r).]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (Multi-DoT Mana Engine vs. Mind Sear)|r

|cffffd1001.|r |cff00ff882–4 Persistent Targets:|r Keep |cff66ccffShadow Word: Pain|r & |cff66ccffVampiric Touch|r rolling on every target (each VT tick restores 2% max mana!) -> spend 3-Orb |cff66ccffDevouring Plague|r + |cff66ccffMind Flay (Insanity)|r -> snipe |cff66ccffShadow Word: Death|r on dying adds for extra Orbs!
|cffffd1002.|r |cff00ff885 Targets:|r Keep |cff66ccffSW: Pain|r & |cff66ccffVampiric Touch|r up on all 5 targets, then channel |cff66ccffMind Sear|r.
|cffffd1003.|r |cff00ff886+ Targets:|r Skip DoTs and channel |cff66ccffMind Sear|r directly (ideally targeting a tank or melee DPS standing in the center of the pack!).]=],
[5] = [=[|cffffd100COOLDOWNS, SURVIVAL & SHADOW RAID UTILITY|r
• |cffffd100Shadowfiend (3m CD) / Mindbender (1m CD):|r Cast after Bloodlust/Heroism (or with |cffcc88ffJade Spirit|r / trinket procs) for maximum 15s attack speed & damage.
• |cffffd100Vampiric Embrace (3m CD):|r 50% of all single-target damage you deal heals nearby raid members for 15s — strong off-healing CD during heavy raid damage!
• |cffffd100Dispersion (2m CD):|r Reduces all damage taken by 90%, grants snare immunity, and restores 6% max mana/sec for 6s — use to survive lethal mechanics or soak phases (can be cancelled early!).
• |cffffd100Void Shift (6m CD — Off-GCD):|r Swaps health % with an ally — immediately follow with |cff66ccffDesperate Prayer|r (or Healthstone) to top yourself off!
• |cffffd100Raid Utility:|r |cff66ccffPower Word: Fortitude|r (+10% Stamina), |cff66ccffHymn of Hope|r (6m CD raid healer mana), |cff66ccffMass Dispel|r, |cff66ccffLeap of Faith|r, and |cff66ccffFade|r (-10% DR w/ Glyph).
|cffffd100RECOMMENDED SHADOW PRIEST MACROS|r

• |cffffd1001. Dispersion Toggle (Soak & Cancel):|r
|cff66ccff#showtooltip Dispersion|r
|cff66ccff/stopcasting|r
|cff66ccff/cancelaura Dispersion|r
|cff66ccff/cast Dispersion|r
|cffccccccPress once to cancel cast and soak with 90% DR; press again to cancel Dispersion early and resume DPS.|r

• |cffffd1002. Mouseover Leap of Faith:|r
|cff66ccff#showtooltip Leap of Faith|r
|cff66ccff/cast [@mouseover,help,nodead][@target,help,nodead] Leap of Faith|r
|cffccccccPulls a raid member out of danger on mouseover without dropping your boss target.|r

• |cffffd1003. Mouseover Power Word: Shield:|r
|cff66ccff#showtooltip Power Word: Shield|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Power Word: Shield|r
|cffccccccApplies instant Body and Soul speed boost on mouseover or self without dropping target.|r
]=],
[6] = [=[|cffffd100BIS GEAR LIST — SHADOW PRIEST (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHood of Swirling Senses|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Neck:|r |cffa335eeNecklace of Fading Light|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Shoulders:|r |cffa335eeShoulderguards of the Ternion Glory|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Xing-Ho, Breath of Yu'lon|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeRaiment of the Ternion Glory|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeBracers of Sonic Projection|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r
• |cffffd100Hands:|r |cffa335eeGloves of the Ternion Glory|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeBelt of the Broken Pact|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Legs:|r |cffa335eeLeggings of the Ternion Glory|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Paragons)|r
• |cffffd100Feet:|r |cffa335eeBone-Inlaid Sandals|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Ring 1:|r |cffa335eeSignet of the Dinomancers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Thok)|r
• |cffffd100Ring 2:|r |cffa335eeLaser-Slice Signet|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Trinket 1:|r |cffa335eePurified Bindings of Immerseus|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Trinket 2:|r |cffa335eeKardris' Toxic Totem|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Main Hand:|r |cffa335eeHorned Mace of the Old Ones|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Off-Hand:|r |cffa335eeRevelations of Y'Shaarj|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Trinkets:|r

   |cff66ccff»|r |cffa335eePurified Bindings of Immerseus|r |cffff8000[572 -> 588]|r — #1 BiS trinket; get any version ASAP (Immerseus).
   |cff66ccff»|r |cffa335eeBlack Blood of Y'Shaarj|r |cffff8000[566 -> 582]|r — #2 high-skillcap DoT snapshotting trinket (Garrosh).
   |cff66ccff»|r |cffa335eeKardris' Toxic Totem|r |cffff8000[572 -> 588]|r — passive Multistrike alternative, easier to use than Black Blood (Dark Shamans).
   |cff66ccff»|r |cffa335eeFrenzied Crystal of Rage|r |cffff8000[572 -> 588]|r — strong situational Cleave trinket for multi-target/add fights (Malkorok).


• |cffffd100Weapons (Item Level First — 1H + Off-Hand vs. 2H Staff):|r

   |cff66ccff»|r |cffa335eeHellscream's Warmace|r |cffff8000[582 Heroic Heirloom]|r — #1 1H Heirloom Mace (Garrosh).
   |cff66ccff»|r |cffa335eeRik'kal's Bloody Scalpel|r |cffff8000[572 -> 588]|r — top Warforged 1H Dagger (Paragons).
   |cff66ccff»|r |cffa335eeKardris' Scepter|r |cffff8000[572 -> 588]|r — top Warforged 1H Mace (Dark Shamans).
   |cff66ccff»|r |cffa335eeJuggernaut's Power Core|r |cffff8000[572 -> 588]|r — top Warforged Off-Hand (Iron Juggernaut).
   |cff66ccff»|r |cffa335eeRevelations of Y'Shaarj|r |cffff8000[572 -> 588]|r — strong Warforged Off-Hand alternative (Garrosh).
   |cff66ccff»|r |cffa335eeGaze of Arrogance|r |cffff8000[572 -> 588]|r — top Warforged 2H Staff (Sha of Pride).
• |cffffd100Set Bonuses & Gearing:|r Tier 16 2P is a must-have ASAP (553 T16 2P > 543 T15 4P). Humans prefer Spirit over Hit on identical items due to The Human Spirit (+3% Spirit). Always prioritise Tier pieces over higher ilvl non-set items.]=],
}

TG.TwinStarGuides["ROGUE_Assassination"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff00ff96Agility|r > |cff00ff88Hit (7.50% / 2,550)|r = |cff00ff88Expertise (7.50% / 2,550)|r > |cffcc88ffMastery (Potent Poisons)|r > |cffff9933Haste|r > |cffccccccCritical Strike|r
• |cff66ccffWhy Mastery #1 Secondary Stat?|r Mastery: Potent Poisons directly amplifies ALL poison damage (|cff66ccffDeadly Poison|r, |cff66ccffEnvenom|r, and |cff66ccffVenomous Wounds|r) — which accounts for 55%+ of Assassination's total raid DPS in Siege of Orgrimmar!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Critical Strike (and excess Haste) into Hit (7.50% / 2,550 rating; 2,210 Draenei) and Expertise (7.50% / 2,550 rating; 2,210 Orc with Fist/Axe or Human with Sword/Mace), then dump everything into Mastery -> Haste!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Capacitive Primal Diamond (Legendary DPS) / Agile Primal Diamond
• |cffff4444Red:|r Adept Vermilion Onyx (+80 Agi / +160 Mastery) or Delicate Primordial Ruby (+160 Agi)
• |cffffd100Yellow:|r Fractured Sun's Radiance (+320 Mastery) or Adept Vermilion Onyx (+80 Agi / +160 Mastery)
• |cff4488ffBlue:|r Sensei's Wild Jade (+160 Mastery / +160 Hit) or Glinting Imperial Amethyst (+80 Agi / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Tiger Claw | Cloak: +180 Crit | Chest: +80 Stats | Bracers: +180 Agi | Gloves: +170 Mastery (or +170 Expertise) | Legs: Shadowleather Leg Armor | Boots: Blurred Speed (+140 Agi + Run Speed) | Weapons (DW): 2x Dancing Steel
• |cff00ff88Consumables:|r Flask of Spring Blossoms (+1,000 Agi) | Sea Mist Rice Noodles (+300 Agi) | Virmen's Bite (+4,000 Agi)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Agi every 1m — aligns with Vendetta & Shadow Blades!) + |cffffd100Blacksmithing|r (+2 sockets = +640 Mastery or +320 Agi) or |cffffd100Leatherworking|r (+500 Agi bracer enchant)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Troll|r (Berserking +20% Haste — #1 Assassination DPS!) / |cff00ff88Orc|r (Blood Fury +4,514 AP) / |cff00ff88Pandaren|r (2x Food = +300 Agi) | Alliance: |cff00ff88Night Elf|r (Shadowmeld -> Mutilate/Stealth opener!) / |cff00ff88Worgen|r (+1% Crit)]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffShadow Focus|r [-75% Energy cost in Stealth — gives a nearly-free Mutilate on pull & every Vanish — #1 choice!] | |cff66ccffNightstalker|r | |cff66ccffSubterfuge|r
• |cffffd100T30:|r |cff66ccffCombat Readiness|r [up to -50% melee DR — #1 default!] or |cff66ccffNerve Strike|r (-50% add damage after Kidney/Cheap Shot) | |cff66ccffDeadly Throw|r
• |cffffd100T45:|r |cff66ccffElusiveness|r [-30% all DR & -65% AoE DR during Feint — #1 for heavy raid damage!] or |cff66ccffCheat Death|r (cheating lethal mechanics, 90s ICD)
• |cffffd100T60:|r |cff66ccffShadowstep|r [20s CD teleport behind target +70% speed for 2s — #1 default!] or |cff66ccffBurst of Speed|r (15 Energy snare-break sprint)
• |cffffd100T75:|r |cff66ccffPrey on the Weak|r [+10% damage taken on stunned/blinded adds] | |cff66ccffParalytic Poison|r (4-stack stun + Shiv root) | |cff66ccffDirty Tricks|r
• |cffffd100T90:|r |cff66ccffAnticipation|r [banks up to 5 overflow Combo Points so Seal Fate & Shadow Blades never waste CP — #1 choice!] or |cff66ccffMarked for Death|r (add resets)

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Vendetta|r (Extends Vendetta to 30s for 25% damage bonus — mandatory on any target living >20s!)
• |cff66ccffGlyph of Feint|r (Extends Feint duration to 7s — saves massive Energy & GCDs on heavy Feint encounters!)
• |cff66ccffGlyph of Cloak of Shadows|r (+40% Physical DR during Cloak of Shadows — turns CoS into a hybrid physical/magic wall!)
• |cff66ccffGlyph of Redirect|r (10s CD Redirect for target swaps) / |cff66ccffGlyph of Sharpened Knives|r (AoE Weakened Armor) / |cff66ccffGlyph of Smoke Bomb|r / |cff66ccffGlyph of Poisons|r (Minor)]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (MoP 5.4.8 — Shadow Focus + Cut to the Chase)|r
1. |cff888888T-10s:|r Apply |cff66ccffDeadly Poison|r + |cff66ccffLeeching Poison|r (or utility poison) -> cast |cff66ccffTricks of the Trade|r on tank pre-pull (swap to top DPS after pull!).
2. |cff888888T-1s:|r Pop |cff00ff88Virmen's Bite|r (+4,000 Agi) & enter |cff66ccffStealth|r -> |cff66ccffMutilate|r -> |cff66ccffSlice and Dice|r immediately -> |cff66ccffMutilate|r / |cffcc88ffBlindside|r |cff66ccffDispatch|r to 5 CP -> |cff66ccffRupture|r -> 1-CP |cff66ccffEnvenom|r -> |cff66ccffVendetta|r + |cff66ccffShadow Blades|r!

|cffffd100SINGLE-TARGET PRIORITY (Never Garrote; Pool Energy for Envenom)|r
|cffffd1001.|r Keep |cff66ccffSlice and Dice|r at 100% uptime (automatically refreshed to 5-CP duration by |cff66ccffEnvenom|r via |cffcc88ffCut to the Chase|r).
|cffffd1002.|r Maintain 5-CP |cff66ccffRupture|r (your primary Energy engine via |cffcc88ffVenomous Wounds|r — never use Garrote!).
|cffffd1003.|r Cast |cff66ccffEnvenom|r at 5 Combo Points — pool Energy until your previous |cff66ccffEnvenom|r buff expires (unless Bloodlust / |cff66ccffShadow Blades|r would Energy-cap you!).
|cffffd1004.|r Cast |cff66ccffDispatch|r below 35% HP or immediately on |cffcc88ffBlindside|r procs (never cast Mutilate while Blindside is up!).
|cffffd1005.|r Cast |cff66ccffMutilate|r above 35% HP (never cast above 3 |cffcc88ffAnticipation|r stacks to avoid wasting |cffcc88ffSeal Fate|r CP).]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (Venomous Wounds Multi-Rupture vs. FoK)|r

|cffffd1001.|r |cff00ff882–3 Targets:|r Maintain |cff66ccffDeadly Poison|r & |cff66ccffRupture|r (3+ CP) on all targets (use |cff66ccffVanish|r + |cffcc88ffShadow Focus|r & |cff66ccffRedirect|r), then run ST rotation on your main target.
|cffffd1002.|r |cff00ff884–8 Targets:|r Spread |cff66ccffDeadly Poison|r with |cff66ccffFan of Knives|r, maintain |cff66ccffRupture|r (3+ CP) on every target for massive Energy regen, and dump 5 CP into |cff66ccffEnvenom|r.
|cffffd1003.|r |cff00ff889+ Targets:|r Spam |cff66ccffFan of Knives|r -> dump 5 Combo Points into |cff66ccffEnvenom|r.]=],
[5] = [=[|cffffd100COOLDOWNS, TRICKS OF THE TRADE & ROGUE SURVIVAL|r
• |cffffd100Vendetta (2m CD — 30s w/ Glyph):|r +25% damage on target — align with |cff66ccffShadow Blades|r (3m CD) on pull, at 6:00, and during burn phases!
• |cffffd100Vanish (2m CD) + Preparation (5m CD):|r Cast |cff66ccffVanish|r on cooldown -> immediately follow with |cff66ccffMutilate|r (75% cheaper via |cffcc88ffShadow Focus|r) + off-GCD |cff66ccffTricks of the Trade|r! Reset Vanish/Sprint/Evasion with |cff66ccffPreparation|r.
• |cffffd100Tricks of the Trade (30s CD — Off-GCD):|r Grants +15% damage for 6s to a non-pet, non-DoT DPS ally (e.g. another Rogue) — keep on cooldown!
• |cffffd100Rogue Survival & Raid CD:|r |cff66ccffFeint|r (-50% AoE DR / -65% AoE & -30% all DR w/ |cffcc88ffElusiveness|r), |cff66ccffCloak of Shadows|r (2s spell immunity + 3s resist + 40% Phys DR w/ Glyph), |cff66ccffEvasion|r (100% dodge for 10s), and |cff66ccffSmoke Bomb|r (-20% raid DR for 7s w/ Glyph).
• |cffffd100Raid Buffs & Debuffs:|r |cff66ccffSwiftblade's Cunning|r (+10% Attack Speed), |cff66ccffMaster Poisoner|r (+5% Spell Damage taken), |cff66ccffExpose Armor|r (-12% Armor), |cff66ccffKick|r (15s interrupt), |cff66ccffShiv|r (Enrage dispel), & |cff66ccffShroud of Concealment|r.
|cffffd100RECOMMENDED ASSASSINATION ROGUE MACROS|r

• |cffffd1001. Smart Tricks of the Trade:|r
|cff66ccff#showtooltip Tricks of the Trade|r
|cff66ccff/cast [@mouseover,help,nodead][@focus,help,nodead][@targettarget,help,nodead] Tricks of the Trade|r
|cffccccccCasts Tricks on your mouseover, focus tank, or the boss's current target automatically.|r

• |cffffd1002. Mutilate + Auto-Attack:|r
|cff66ccff#showtooltip Mutilate|r
|cff66ccff/startattack|r
|cff66ccff/cast Mutilate|r
|cffccccccStarts melee auto-attacks immediately when swapping targets even if low on Energy.|r

• |cffffd1003. Focus / Target Kick:|r
|cff66ccff#showtooltip Kick|r
|cff66ccff/cast [mod:ctrl,@focus,exists][@target] Kick|r
|cffccccccKicks your current target normally, or your focus target when holding Ctrl.|r

• |cffffd1004. Focus / Target Redirect:|r
|cff66ccff#showtooltip Redirect|r
|cff66ccff/cast [@focus,exists][@target] Redirect|r
|cffccccccTransfers combo points onto a priority add without dropping your main target.|r]=],
[6] = [=[|cffffd100BIS GEAR LIST — ASSASSINATION ROGUE (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHelmet of the Barbed Assassin|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeImmerseus' Crystalline Eye|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Shoulders:|r |cffa335eeSpaulders of the Barbed Assassin|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Fen-Yu, Fury of Xuen|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeTunic of the Barbed Assassin|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeBomber's Blackened Wristwatch|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Hands:|r |cffa335eeGloves of the Barbed Assassin|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeDamron's Belt of Darkness|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Legs:|r |cffa335eeRiou's Vigilant Leggings|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Feet:|r |cffa335eeUnrepentant Heels|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Ring 1:|r |cffa335eeKil'ruk's Band of Ascendancy|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r
• |cffffd100Ring 2:|r |cffa335eeRing of Restless Energy|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Trinket 1:|r |cffa335eeHaromm's Talisman|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Trinket 2:|r |cffa335eeAssurance of Consequence|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Main Hand:|r |cffa335eeNazgrim's Gutripper|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Off-Hand:|r |cffa335eeNazgrim's Gutripper|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Nazgrim)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Trinkets:|r

   |cff66ccff»|r |cffa335eeHaromm's Talisman|r |cffff8000[572 -> 588]|r — #1 theoretical BiS trinket (Dark Shamans).
   |cff66ccff»|r |cffa335eeTicking Ebon Detonator|r |cffff8000[566 -> 582]|r — #2 theoretical BiS trinket (Siegecrafter).
   |cff66ccff»|r |cffa335eeAssurance of Consequence|r |cffff8000[566 -> 582]|r — #3 theoretical, but top in practice due to predictable ICD procs and Cloak of Shadows CDR (mandatory on HC Blackfuse/Garrosh) (Sha of Pride).

• |cffffd100Weapons (Daggers in Both Hands):|r

   |cff66ccff»|r |cffa335eeHellscream's Razor|r |cffff8000[582 Heroic Heirloom]|r — #1 BiS Dagger for both Main-Hand & Off-Hand (Garrosh).

• |cffffd100Set Bonuses & Gearing:|r Tier 16 2P is a must-have ASAP (4P is good, lower priority). Always prioritise Tier pieces over higher ilvl non-set items.]=],
}

TG.TwinStarGuides["ROGUE_Combat"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff00ff96Agility|r > |cff00ff88Hit (7.50% / 2,550)|r = |cff00ff88Expertise (7.50% / 2,550)|r > |cffff9933Haste|r > |cffcc88ffMastery (Main Gauche)|r > |cffccccccCritical Strike|r
• |cff66ccffWhy Haste #1 Secondary Stat?|r Haste increases Energy regeneration via |cffcc88ffVitality|r (+25% base regen) AND triggers extra auto-attacks, which generate |cffcc88ffCombat Potency|r (+15 Energy procs) and |cffcc88ffRestless Blades|r (reduces Killing Spree, Adrenaline Rush & Shadow Blades cooldowns by 2s per Combo Point spent)!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Critical Strike (and excess Mastery) into Hit (7.50% / 2,550 rating; 2,210 Draenei) and Expertise (7.50% / 2,550 rating; 2,210 Orc with Fist/Axe or Human with Sword/Mace), then stack Haste -> Mastery!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Capacitive Primal Diamond (Legendary DPS) / Agile Primal Diamond
• |cffff4444Red:|r Deft Vermilion Onyx (+80 Agi / +160 Haste) or Delicate Primordial Ruby (+160 Agi)
• |cffffd100Yellow:|r Quick Sun's Radiance (+320 Haste) or Deft Vermilion Onyx (+80 Agi / +160 Haste)
• |cff4488ffBlue:|r Lightning Wild Jade (+160 Haste / +160 Hit) or Glinting Imperial Amethyst (+80 Agi / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Tiger Claw | Cloak: +180 Crit | Chest: +80 Stats | Bracers: +180 Agi | Gloves: +170 Haste (or +170 Expertise) | Legs: Shadowleather Leg Armor | Boots: Blurred Speed (+140 Agi + Run Speed) | Weapons (DW): 2x Dancing Steel
• |cff00ff88Consumables:|r Flask of Spring Blossoms (+1,000 Agi) | Sea Mist Rice Noodles (+300 Agi) | Virmen's Bite (+4,000 Agi)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Agi every 1m — aligns with Killing Spree & Shadow Blades!) + |cffffd100Blacksmithing|r (+2 sockets = +640 Haste) or |cffffd100Leatherworking|r (+500 Agi bracer enchant)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Troll|r (Berserking +20% Haste — #1 Combat DPS!) / |cff00ff88Orc|r (Blood Fury +4,514 AP + +1% Fist/Axe Exp) / |cff00ff88Pandaren|r (+300 Agi) | Alliance: |cff00ff88Human|r (+1% Sword/Mace Exp) / |cff00ff88Night Elf|r (Shadowmeld -> Ambush!)]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffShadow Focus|r [-75% Energy cost in Stealth — gives a nearly-free Ambush on pull & every Vanish — #1 choice!] | |cff66ccffNightstalker|r | |cff66ccffSubterfuge|r
• |cffffd100T30:|r |cff66ccffCombat Readiness|r [up to -50% melee DR — #1 default!] or |cff66ccffNerve Strike|r (-50% add damage after Kidney/Cheap Shot) | |cff66ccffDeadly Throw|r
• |cffffd100T45:|r |cff66ccffElusiveness|r [-30% all DR & -65% AoE DR during Feint — #1 for heavy raid damage!] or |cff66ccffCheat Death|r (cheating lethal mechanics, 90s ICD)
• |cffffd100T60:|r |cff66ccffShadowstep|r [20s CD teleport behind target +70% speed for 2s — #1 default!] or |cff66ccffBurst of Speed|r (15 Energy snare-break sprint)
• |cffffd100T75:|r |cff66ccffPrey on the Weak|r [+10% damage taken on stunned/blinded adds] | |cff66ccffParalytic Poison|r (4-stack stun + Shiv root) | |cff66ccffDirty Tricks|r
• |cffffd100T90:|r |cff66ccffAnticipation|r [banks up to 5 overflow Combo Points so Ruthlessness & Revealing Strike never waste CP — #1 choice!] or |cff66ccffMarked for Death|r (add resets)

|cffffd100MAJOR & MINOR GLYPHS (Note: Glyph of Adrenaline Rush is baseline in 5.4!)|r
• |cff66ccffGlyph of Feint|r (Extends Feint duration to 7s — saves massive Energy & GCDs on heavy Feint encounters!)
• |cff66ccffGlyph of Cloak of Shadows|r (+40% Physical DR during Cloak of Shadows — turns CoS into a hybrid physical/magic wall!)
• |cff66ccffGlyph of Redirect|r (10s CD Redirect for target swaps) / |cff66ccffGlyph of Sharpened Knives|r / |cff66ccffGlyph of Smoke Bomb|r
• |cff00ff88Minor Glyphs:|r |cff66ccffGlyph of Killing Spree|r (Returns you to your starting position when Killing Spree ends — huge for dangerous boss positioning!) & |cff66ccffGlyph of Poisons|r]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (MoP 5.4.8 — Killing Spree Before AR+SB!)|r
1. |cff888888T-10s:|r Apply |cff66ccffDeadly Poison|r + |cff66ccffLeeching Poison|r -> cast |cff66ccffTricks of the Trade|r on tank pre-pull (swap to top DPS after pull!).
2. |cff888888T-1s:|r Pop |cff00ff88Virmen's Bite|r (+4,000 Agi) & enter |cff66ccffStealth|r -> |cff66ccffAmbush|r -> |cff66ccffSlice and Dice|r -> |cff66ccffRevealing Strike|r -> |cff66ccffSinister Strike|r until trinkets proc -> dump Energy -> |cff66ccffKilling Spree|r -> |cff66ccffAdrenaline Rush|r + |cff66ccffShadow Blades|r!

|cffffd100SINGLE-TARGET PRIORITY (Restless Blades + Bandit's Guile)|r
|cffffd1001.|r Keep |cff66ccffSlice and Dice|r at 100% uptime (refresh at 5 CP for |cffcc88ffRuthlessness|r CP refund).
|cffffd1002.|r Maintain the 24s |cff66ccffRevealing Strike|r debuff (+35% Finisher damage & 20% extra CP on Sinister Strike — never clip early!).
|cffffd1003.|r Spam |cff66ccffSinister Strike|r to build CP (never cast above 4 |cffcc88ffAnticipation|r stacks, or 3 during |cff66ccffShadow Blades|r).
|cffffd1004.|r Apply 5-CP |cff66ccffRupture|r only after it falls off AND only during a trinket proc or |cffcc88ffDeep Insight|r (skip during Bloodlust or Blade Flurry!).
|cffffd1005.|r Dump 5 CP into |cff66ccffEviscerate|r (during Shallow/Moderate Insight, wait until 4–5 |cffcc88ffAnticipation|r stacks so you bank extra CP for |cffcc88ffDeep Insight|r!).]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (Blade Flurry vs. FoK + Crimson Tempest)|r

|cffffd1001.|r |cff00ff883–7 Targets:|r Toggle |cff66ccffBlade Flurry|r ON (-20% Energy regen) and execute your single-target rotation WITHOUT |cff66ccffRupture|r (in 5.4, |cff66ccffKilling Spree|r hits random targets while Blade Flurry is active!).
|cffffd1002.|r |cff00ff888+ Targets:|r Abandon ST rotation -> spam |cff66ccffFan of Knives|r -> spend 5 CP on |cff66ccffCrimson Tempest|r (if targets will live for its full bleed) or |cff66ccffEviscerate|r.]=],
[5] = [=[|cffffd100COOLDOWNS, RESTLESS BLADES & ROGUE UTILITY|r
• |cffffd100Killing Spree (2m CD — Reduced by Restless Blades):|r Always cast at LOW Energy (you cannot spend Energy during KS) and BEFORE |cff66ccffAdrenaline Rush|r + |cff66ccffShadow Blades|r so every 5-CP finisher shaves 10s off KS's cooldown! (Delay KS up to 3–4s if |cffcc88ffDeep Insight|r is next).
• |cffffd100Adrenaline Rush (3m CD) + Shadow Blades (3m CD):|r Macro together and use early & often (every 5-CP finisher cuts 10s off both CDs via |cffcc88ffRestless Blades|r!).
• |cffffd100Vanish (2m CD) + Preparation (5m CD):|r Cast |cff66ccffVanish|r on cooldown -> immediately follow with |cff66ccffAmbush|r (75% cheaper via |cffcc88ffShadow Focus|r) + off-GCD |cff66ccffTricks of the Trade|r!
• |cffffd100Raid Utility & Survival:|r |cff66ccffSwiftblade's Cunning|r (+10% Attack Speed), |cff66ccffExpose Armor|r (-12% Armor), |cff66ccffKick|r (15s interrupt), |cff66ccffShiv|r (Enrage dispel), |cff66ccffFeint|r (-65% AoE / -30% all DR w/ Elusiveness), |cff66ccffCloak of Shadows|r (+40% Phys DR w/ Glyph), & |cff66ccffSmoke Bomb|r.
|cffffd100RECOMMENDED COMBAT ROGUE MACROS|r

• |cffffd1001. Adrenaline Rush + Shadow Blades:|r
|cff66ccff#showtooltip Adrenaline Rush|r
|cff66ccff/startattack|r
|cff66ccff/cast Adrenaline Rush|r
|cff66ccff/cast Shadow Blades|r
|cffccccccPops both 3-minute cooldowns together so Restless Blades reduces both CDs simultaneously.|r

• |cffffd1002. Smart Tricks of the Trade:|r
|cff66ccff#showtooltip Tricks of the Trade|r
|cff66ccff/cast [@mouseover,help,nodead][@focus,help,nodead][@targettarget,help,nodead] Tricks of the Trade|r
|cffccccccTransfers threat to your mouseover or focus tank cleanly.|r

• |cffffd1003. Sinister Strike + Auto-Attack:|r
|cff66ccff#showtooltip Sinister Strike|r
|cff66ccff/startattack|r
|cff66ccff/cast Sinister Strike|r
|cffccccccEnsures instant melee swings on target swaps.|r

• |cffffd1004. Focus / Target Kick:|r
|cff66ccff#showtooltip Kick|r
|cff66ccff/cast [mod:ctrl,@focus,exists][@target] Kick|r
|cffccccccKicks your current target normally, or your focus target when holding Ctrl.|r
]=],
[6] = [=[|cffffd100BIS GEAR LIST — COMBAT ROGUE (5.4.8)|r
• |cffffd100Head:|r |cffa335eeKor'kron Elite Skullmask|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Neck:|r |cffa335eeImmerseus' Crystalline Eye|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Shoulders:|r |cffa335eeNine-Tailed Spaulders|r |cffff8000[535 Heroic T15]|r |cffaaaaaa(Throne of Thunder)|r
• |cffffd100Cloak:|r |cffff8000Fen-Yu, Fury of Xuen|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeNine-Tailed Tunic|r |cffff8000[535 Heroic T15]|r |cffaaaaaa(Throne of Thunder)|r
• |cffffd100Wrists:|r |cffa335eeBomber's Blackened Wristwatch|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Hands:|r |cffa335eeNine-Tailed Gloves|r |cffff8000[535 Heroic T15]|r |cffaaaaaa(Throne of Thunder)|r
• |cffffd100Waist:|r |cffa335eeDamron's Belt of Darkness|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Legs:|r |cffa335eeNine-Tailed Legguards|r |cffff8000[535 Heroic T15]|r |cffaaaaaa(Throne of Thunder)|r
• |cffffd100Feet:|r |cffa335eePandaren Roofsprinters|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Ring 1:|r |cffa335eeKil'ruk's Band of Ascendancy|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r
• |cffffd100Ring 2:|r |cffa335eeSwift Serpent Signet|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Trinket 1:|r |cffa335eeAssurance of Consequence|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Trinket 2:|r |cffa335eeHaromm's Talisman|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Main Hand:|r |cffa335eeEnchanted Shao-Tien Saber|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Off-Hand:|r |cffa335eeEnchanted Shao-Tien Saber|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Trinkets:|r

   |cff66ccff»|r |cffa335eeAssurance of Consequence|r |cffff8000[566 -> 582]|r — #1 BiS trinket by far; get any version ASAP (Sha of Pride).
   |cff66ccff»|r |cffa335eeHaromm's Talisman|r |cffff8000[572 -> 588]|r — #2 BiS trinket for single-target (Dark Shamans).
   |cff66ccff»|r |cffa335eeTicking Ebon Detonator|r |cffff8000[566 -> 582]|r — #3 alternative secondary trinket (Siegecrafter).
   |cff66ccff»|r |cffa335eeSigil of Rampage|r |cffff8000[566 -> 582]|r — best secondary trinket on constant-cleave fights like Galakras (Spoils).

• |cffffd100Weapons (2.6 Speed MH + Fast/2.6 OH):|r

   |cff66ccff»|r |cffa335eeHellscream's Cleaver|r |cffff8000[582 Heroic Heirloom]|r — #1 BiS 2.6 Speed Main-Hand (Garrosh).
   |cff66ccff»|r |cffa335eeSoftfoot's Last Resort|r |cffff8000[572 -> 588]|r — top Warforged 2.6 Fist Weapon (Fallen Protectors).
   |cff66ccff»|r |cffa335eeSeismic Bore|r |cffff8000[572 -> 588]|r — top Warforged 2.6 Fist Weapon (Iron Juggernaut).
   |cff66ccff»|r |cffa335eeHellscream's Razor|r |cffff8000[582 Heroic Heirloom]|r — top Off-Hand Dagger for Combat Potency (Garrosh).

• |cffffd100Set Bonuses & Gearing:|r Keep T15 4P until you get T16 2P + high ilvl off-sets or T16 4P. Always prioritise Tier pieces over higher ilvl non-set items.]=],
}

TG.TwinStarGuides["ROGUE_Subtlety"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff00ff96Agility|r > |cff00ff88Hit (7.50% / 2,550)|r = |cff00ff88Expertise (7.50% / 2,550)|r > |cffcc88ffMastery (Executioner)|r > |cffff9933Haste|r > |cffccccccCritical Strike|r
• |cff66ccffWhy Mastery #1 Secondary Stat?|r Mastery: Executioner directly increases ALL finishing move damage (|cff66ccffEviscerate|r, |cff66ccffRupture|r, |cff66ccffCrimson Tempest|r) AND increases the effectiveness of |cff66ccffSlice and Dice|r — synergizing with |cffcc88ffFind Weakness|r (100% Armor Ignore!) during Shadow Dance & Vanish!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Critical Strike (and excess Haste) into Hit (7.50% / 2,550 rating; 2,210 Draenei) and Expertise (7.50% / 2,550 rating; 2,210 Orc with Fist/Axe or Human with Sword/Mace), then dump all remaining stats into Mastery -> Haste!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Capacitive Primal Diamond (Legendary DPS) / Agile Primal Diamond
• |cffff4444Red:|r Adept Vermilion Onyx (+80 Agi / +160 Mastery) or Delicate Primordial Ruby (+160 Agi)
• |cffffd100Yellow:|r Fractured Sun's Radiance (+320 Mastery) or Adept Vermilion Onyx (+80 Agi / +160 Mastery)
• |cff4488ffBlue:|r Sensei's Wild Jade (+160 Mastery / +160 Hit) or Glinting Imperial Amethyst (+80 Agi / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Tiger Claw | Cloak: +180 Crit | Chest: +80 Stats | Bracers: +180 Agi | Gloves: +170 Mastery (or +170 Expertise) | Legs: Shadowleather Leg Armor | Boots: Blurred Speed (+140 Agi + Run Speed) | Weapons (DW): 2x Dancing Steel
• |cff00ff88Consumables:|r Flask of Spring Blossoms (+1,000 Agi) | Sea Mist Rice Noodles (+300 Agi) | Virmen's Bite (+4,000 Agi)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Agi every 1m — aligns perfectly with every 1m Shadow Dance!) + |cffffd100Blacksmithing|r (+2 sockets = +640 Mastery) or |cffffd100Leatherworking|r (+500 Agi bracer enchant)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Troll|r (Berserking +20% Haste) / |cff00ff88Orc|r (Blood Fury +4,514 AP) / |cff00ff88Pandaren|r (+300 Agi) | Alliance: |cff00ff88Night Elf|r (Shadowmeld -> Ambush = extra Find Weakness window! #1 Alliance Subtlety!)]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffSubterfuge|r [Stealth breaks 3s after dealing/taking damage — lets you cast 2+ |cff66ccffAmbush|r for max |cffcc88ffFind Weakness|r uptime — #1 DPS!]
• |cffffd100T30:|r |cff66ccffCombat Readiness|r [default melee DR] or |cff66ccffNerve Strike|r (reduces add damage by 50% for 6s after |cff66ccffKidney Shot|r / |cff66ccffCheap Shot|r).
• |cffffd100T45:|r |cff66ccffElusiveness|r [|cff66ccffFeint|r reduces all damage by 30% & AoE by 65% — #1 on most raid bosses!] or |cff66ccffCheat Death|r (default lethal save / mechanic soak).
• |cffffd100T60:|r |cff66ccffShadowstep|r [20s CD teleport behind target + 70% speed — #1 uptime!] or |cff66ccffBurst of Speed|r (15 Energy in 5.4 — removes snares).
• |cffffd100T75:|r |cff66ccffPrey on the Weak|r [+10% damage taken by targets stunned w/ Cheap/Kidney Shot] or |cff66ccffParalytic Poison|r (4-stack stun on adds).
• |cffffd100T90:|r |cff66ccffAnticipation|r [Stores up to 10 Combo Points so |cffcc88ffHonor Among Thieves|r procs never overcap — mandatory #1 DPS!]

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Feint|r (Extends Feint to 7s — saves Energy/GCDs and boosts DPS on heavy AoE fights!)
• |cff66ccffGlyph of Hemorrhaging Veins|r + |cff66ccffGlyph of Redirect|r (Mandatory for target-swapping: triggers |cffcc88ffSanguinary Vein|r via Hemorrhage & lowers Redirect CD to 10s!)
• |cff66ccffGlyph of Cloak of Shadows|r (+40% physical DR during CoS) / |cff66ccffGlyph of Smoke Bomb|r (+2s raid DR) / |cff66ccffGlyph of Sprint|r / |cff66ccffGlyph of Sharpened Knives|r
• |cff888888Avoid Glyph of Ambush:|r Unnecessary w/ Shadowstep and risks losing melee auto-attacks if out of range.
• |cff00ff88Minor Glyphs:|r |cff66ccffGlyph of Safe Fall|r, |cff66ccffGlyph of Poisons|r & |cff66ccffGlyph of Blurred Speed|r (water-walk during Sprint).]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (MoP 5.4.8 — Garrote Sanguinary Vein + Subterfuge)|r
1. |cff888888T-10s:|r Apply |cff66ccffDeadly Poison|r + |cff66ccffLeeching Poison|r -> cast |cff66ccffTricks of the Trade|r on tank pre-pull (swap to top DPS after pull!).
2. |cff888888T-1s:|r Pop |cff00ff88Virmen's Bite|r (+4,000 Agi) & enter |cff66ccffStealth|r -> |cff66ccffGarrote|r (instant 18s |cffcc88ffSanguinary Vein|r +35% damage!) -> 2x |cff66ccffAmbush|r (via |cffcc88ffSubterfuge|r) -> |cff66ccffSlice and Dice|r -> pop |cff66ccffShadow Dance|r (+ |cff66ccffShadow Blades|r ONLY if wearing 4T15) right before |cffcc88ffFind Weakness|r expires -> chain |cff66ccffVanish|r + 2x |cff66ccffAmbush|r at ~1s left on Find Weakness!

|cffffd100SINGLE-TARGET PRIORITY (Find Weakness + Sanguinary Vein + Honor Among Thieves)|r
|cffffd1001.|r Keep 5-CP |cff66ccffSlice and Dice|r at 100% uptime — refresh ONLY at 0–2s remaining (restores 8 Energy every 2s via |cffcc88ffEnergetic Recovery|r!).
|cffffd1002.|r Maintain 5-CP |cff66ccffRupture|r (+35% damage via |cffcc88ffSanguinary Vein|r — skip while |cff66ccffGarrote|r or |cff66ccffCrimson Tempest|r is active!).
|cffffd1003.|r Cast |cff66ccffAmbush|r whenever in Stealth / |cffcc88ffSubterfuge|r / |cff66ccffShadow Dance|r (applies |cffcc88ffFind Weakness|r — 100% armor bypass!).
|cffffd1004.|r Maintain the |cff66ccffHemorrhage|r bleed (reapply only after it falls off; if a boss cannot be attacked from behind, use |cff66ccffHemorrhage|r as your primary builder with a 2.6-speed MH!).
|cffffd1005.|r Cast |cff66ccffBackstab|r from behind to build CP (never cast at 4–5 |cffcc88ffAnticipation|r stacks so |cffcc88ffHonor Among Thieves|r never wastes CP!).
|cffffd1006.|r Dump 5 CP into |cff66ccffEviscerate|r (ensure Slice and Dice & Rupture have enough duration BEFORE popping Shadow Dance / Vanish so every finisher during Find Weakness is Eviscerate!).]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (Crimson Tempest Sanguinary Vein + FoK)|r

|cffffd1001.|r |cff00ff882–3 Targets:|r Execute your single-target rotation on one target (equip |cff66ccffGlyph of Hemorrhaging Veins|r on add/target-swap fights so |cff66ccffHemorrhage|r triggers |cffcc88ffSanguinary Vein|r instantly!).
|cffffd1002.|r |cff00ff884–6 Targets:|r Replace Eviscerate with |cff66ccffCrimson Tempest|r (open with a 1-CP Crimson Tempest to trigger |cffcc88ffSanguinary Vein|r immediately across the pack, then maintain the 12s bleed at 5 CP instead of Rupture!).
|cffffd1003.|r |cff00ff887+ Targets:|r Abandon ST rotation -> spam |cff66ccffFan of Knives|r -> spend 5 CP to maintain |cff66ccffSlice and Dice|r and cast |cff66ccffCrimson Tempest|r.]=],
[5] = [=[|cffffd100COOLDOWNS, FIND WEAKNESS CHAINING & ROGUE UTILITY|r
• |cffffd100Shadow Dance (1m CD — 8s Duration):|r Turns |cff66ccffAmbush|r (-20 Energy cost) into your builder — use |cff66ccffPremeditation|r first for 2 free CP, and refresh SnD/Rupture BEFORE popping Dance!
• |cffffd100Shadow Blades (3m CD — 12s Duration):|r Avoid overlapping with |cffcc88ffFind Weakness|r / Shadow Dance (since Find Weakness already bypasses 100% armor!), EXCEPT when wearing |cff00ff884-Set Tier 15|r (always stack them with 4T15!).
• |cffffd100Vanish (2m CD) + Preparation (5m CD):|r Cast |cff66ccffVanish|r + |cff66ccffPremeditation|r + 2x |cff66ccffAmbush|r (via |cffcc88ffSubterfuge|r) ~1s before |cffcc88ffFind Weakness|r expires to extend 100% armor bypass! Reset Vanish with |cff66ccffPreparation|r.
• |cffffd100Raid Utility & Survival:|r |cff66ccffSwiftblade's Cunning|r (+10% Attack Speed), |cff66ccffTricks of the Trade|r (+15% DPS off-GCD), |cff66ccffExpose Armor|r (-12% Armor), |cff66ccffKick|r (15s interrupt), |cff66ccffFeint|r (-65% AoE / -30% all DR w/ Elusiveness), |cff66ccffCloak of Shadows|r (+40% Phys DR w/ Glyph), |cff66ccffEvasion|r, & |cff66ccffSmoke Bomb|r.
|cffffd100RECOMMENDED SUBTLETY ROGUE MACROS|r

• |cffffd1001. Shadow Dance Burst:|r
|cff66ccff#showtooltip Shadow Dance|r
|cff66ccff/use 10|r
|cff66ccff/use 13|r
|cff66ccff/cast Shadow Dance|r
|cffccccccStacks Synapse Springs and on-use trinket directly into Shadow Dance.|r

• |cffffd1002. Premeditation + Ambush:|r
|cff66ccff#showtooltip Ambush|r
|cff66ccff/cast Premeditation|r
|cff66ccff/cast Ambush|r
|cffccccccGenerates 2 free combo points off-GCD right before Ambush lands.|r

• |cffffd1003. Smart Tricks of the Trade:|r
|cff66ccff#showtooltip Tricks of the Trade|r
|cff66ccff/cast [@mouseover,help,nodead][@focus,help,nodead][@targettarget,help,nodead] Tricks of the Trade|r
|cffccccccCasts Tricks on your mouseover or focus tank without losing your target.|r

• |cffffd1004. Focus / Target Kick:|r
|cff66ccff#showtooltip Kick|r
|cff66ccff/cast [mod:ctrl,@focus,exists][@target] Kick|r
|cffccccccInterrupts your current target normally, or your focus target when holding Ctrl.|r
]=],
[6] = [=[|cffffd100BIS GEAR LIST — SUBTLETY ROGUE (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHelmet of the Barbed Assassin|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeGleaming Eye of the Devilsaur|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Thok)|r
• |cffffd100Shoulders:|r |cffa335eeSpaulders of the Barbed Assassin|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Fen-Yu, Fury of Xuen|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeTunic of the Barbed Assassin|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeLaser Burn Bracers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Hands:|r |cffa335eeGloves of the Barbed Assassin|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeCord of Black Dreams|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Legs:|r |cffa335eeRiou's Vigilant Leggings|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Feet:|r |cffa335eePandaren Roofsprinters|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Ring 1:|r |cffa335eeReality Ripper Ring|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Norushen)|r
• |cffffd100Ring 2:|r |cffa335eeKil'ruk's Band of Ascendancy|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r
• |cffffd100Trinket 1:|r |cffa335eeHaromm's Talisman|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Trinket 2:|r |cffa335eeAssurance of Consequence|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Main Hand:|r |cffa335eeHvitserk's Formidable Shanker|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Thok)|r
• |cffffd100Off-Hand:|r |cffa335eeNazgrim's Gutripper|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Nazgrim)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Trinkets:|r

   |cff66ccff»|r |cffa335eeAssurance of Consequence|r |cffff8000[566 -> 582]|r — #1 BiS trinket by far; get any version ASAP (Sha of Pride).
   |cff66ccff»|r |cffa335eeHaromm's Talisman|r |cffff8000[572 -> 588]|r — #2 BiS trinket for single-target (Dark Shamans).
   |cff66ccff»|r |cffa335eeTicking Ebon Detonator|r |cffff8000[566 -> 582]|r — #3 alternative secondary trinket (Siegecrafter).
   |cff66ccff»|r |cffa335eeSigil of Rampage|r |cffff8000[566 -> 582]|r — best secondary trinket on constant-cleave fights like Galakras (Spoils).

• |cffffd100Weapons (Daggers in Both Hands):|r

   |cff66ccff»|r |cffa335eeHellscream's Razor|r |cffff8000[582 Heroic Heirloom]|r — #1 BiS Dagger for MH & OH (Garrosh).
   |cff66ccff»|r |cffa335eeSoftfoot's Last Resort|r |cffff8000[572 -> 588]|r — viable OH only if +20 ilvls above your OH Dagger (Fallen Protectors).

• |cffffd100Set Bonuses & Gearing:|r Replace T15 immediately for higher ilvl; aim for T16 2P (very good), only use T16 4P if you lack higher ilvl off-sets. Always prioritise Tier pieces over higher ilvl non-set items.]=],
}

TG.TwinStarGuides["SHAMAN_Elemental"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff66ccffIntellect|r > |cff00ff88Hit / Spirit (15.00% / 5,100)|r > |cffcc88ffMastery (Elemental Overload)|r > |cffff9933Haste|r > |cffccccccCritical Strike|r
• |cff66ccffElemental Precision Passive:|r Every point of Spirit on Mail healer gear converts 1:1 into Spell Hit rating (so Restoration Mail pieces with Spirit + Mastery/Haste are equally BiS!).
• |cff66ccffWhy Mastery #1 Secondary Stat?|r Mastery: Elemental Overload gives Lightning Bolt, Chain Lightning, Lava Burst, and Elemental Blast up to a 65%+ chance to trigger a second duplicate spell at 75% damage with zero extra cast time — and these Overloads generate extra |cffcc88ffLightning Shield|r charges for Fulmination!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Critical Strike into Hit/Spirit until 15.00% (5,100 rating; 4,760 for Draenei), then stack Mastery -> Haste!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Sinister Primal Diamond (Legendary DPS) / Burning Primal Diamond
• |cffff4444Red:|r Artful Vermilion Onyx (+80 Int / +160 Mastery) or Reckless Vermilion Onyx (+80 Int / +160 Haste) or Brilliant Primordial Ruby (+160 Int)
• |cffffd100Yellow:|r Fractured Sun's Radiance (+320 Mastery) or Artful Vermilion Onyx (+80 Int / +160 Mastery)
• |cff4488ffBlue:|r Zen Wild Jade (+160 Mastery / +160 Hit) or Purified Imperial Amethyst (+80 Int / +160 Spirit)

• |cff66ccffEnchants:|r Shoulders: Greater Crane Wing | Cloak: +180 Int | Chest: +80 Stats | Bracers: +180 Int | Gloves: +170 Mastery | Legs: Greater Cerulean Spellthread | Boots: Pandaren's Step | Weapon: Jade Spirit | Off-Hand / Shield: +165 Int
• |cff00ff88Consumables:|r Flask of the Warm Sun (+1,000 Int) | Mogu Fish Stew (+300 Int) | Potion of the Jade Serpent (+4,000 Int)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Int every 1m — aligns with Ascendance & Fire Elemental!) + |cffffd100Tailoring|r (Lightweave Embroidery +2,000 Int proc) or |cffffd100Blacksmithing|r (+2 sockets = +640 Mastery)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Troll|r (Berserking +20% Haste — #1 Elemental DPS!) / |cff00ff88Orc|r (Blood Fury +2,257 SP + +2% Fire Elemental pet damage!) | Alliance: |cff00ff88Pandaren|r (2x Food = +300 Int) / |cff00ff88Draenei|r (+1% Hit)]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffAstral Shift|r [90s CD — -40% all damage taken for 6s — #1 default!] or |cff66ccffStone Bulwark Totem|r (1m CD 30s shield) / |cff66ccffNature's Guardian|r
• |cffffd100T30:|r |cff66ccffWindwalk Totem|r [1m CD — 6s raid-wide snare immunity & dispel within 40 yds — #1 choice!] or |cff66ccffEarthgrab Totem|r / |cff66ccffFrozen Power|r
• |cffffd100T45:|r |cff66ccffCall of the Elements|r [Off-GCD reset of all totems <3m CD (e.g. double Healing Stream / Tremor / Grounding)!] or |cff66ccffTotemic Projection|r (off-GCD totem relocation)
• |cffffd100T60:|r |cff66ccffEcho of the Elements|r [duplicates direct damage & healing spells — #1 default & scales best with gear!] or |cff66ccffElemental Mastery|r (90s CD +30% haste for burst outside Lust)
• |cffffd100T75:|r |cff66ccffAncestral Guidance|r [2m CD — 40% of direct damage & 60% of direct healing heals 3 allies for 10s — #1 raid off-heal!] or |cff66ccffConductivity|r
• |cffffd100T90:|r |cff66ccffElemental Blast|r [12s CD — +3,500 Crit/Haste/Mastery — #1 low-movement ST!] | |cff66ccffPrimal Elementalist|r [#1 heavy movement, AoE & burst!] | |cff66ccffUnleashed Fury|r (#1 ST at Tier 16 Heroic gear!)

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Chain Lightning|r (Hits 2 additional targets for -10% initial damage — massive AoE DPS boost on 4–5 targets!)
• |cff66ccffGlyph of Spiritwalker's Grace|r (Extends duration by 5s to 20s total — huge on heavy movement encounters!)
• |cff66ccffGlyph of Lightning Shield|r (-10% damage taken for 6s whenever hit) / |cff66ccffGlyph of Healing Stream Totem|r (10% Fire/Frost/Nature raid DR) / |cff66ccffGlyph of Fire Elemental Totem|r / |cff66ccffGlyph of Grounding Totem|r
• |cff00ff88Minor Glyphs:|r |cff66ccffGlyph of Thunderstorm|r (Removes knock-back so you never scatter raid adds!) & |cff66ccffGlyph of the Lakestrider|r]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (MoP 5.4.8 — Unleash Flame Double-Dip!)|r
1. |cff888888T-10s:|r Ensure |cff66ccffLightning Shield|r & |cff66ccffFlametongue Weapon|r are active.
2. |cff888888T-2.5s:|r Pop |cff00ff88Potion of the Jade Serpent|r (+4,000 Int) & drop |cff66ccffFire Elemental Totem|r -> at |cff888888T-1.5s|r pre-cast |cff66ccffElemental Blast|r (or Lightning Bolt) -> on pull cast |cff66ccffUnleash Elements|r -> |cff66ccffLava Burst|r immediately followed by |cff66ccffFlame Shock|r (both benefit from |cffcc88ffUnleash Flame|r!) -> |cff66ccffStormlash Totem|r -> |cff66ccffAscendance|r!

|cffffd100SINGLE-TARGET PRIORITY (Fulmination 6–7 Stacks + Lava Surge)|r
|cffffd1001.|r Keep |cff66ccffFlame Shock|r active at 100% uptime — refresh at <=3s remaining so the final tick carries over.
|cffffd1002.|r Cast |cff66ccffLava Burst|r on cooldown (fire |cffcc88ffLava Surge|r instant procs immediately within 3s before the next tick overwrites them!).
|cffffd1003.|r Cast |cff66ccffElemental Blast|r on cooldown (or |cff66ccffUnleash Elements|r on cooldown if running |cffcc88ffUnleashed Fury|r in T16 Heroic gear).
|cffffd1004.|r Cast |cff66ccffEarth Shock|r (|cffcc88ffFulmination|r) at 6 or 7 stacks of |cff66ccffLightning Shield|r (if <=5 stacks & Flame Shock has <8s left, refresh Flame Shock first!).
|cffffd1005.|r Keep |cff66ccffSearing Totem|r down (when Fire/Earth Elemental is not active).
|cffffd1006.|r Cast |cff66ccffLightning Bolt|r as filler (castable while moving baseline in 5.4!).]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (Chain Lightning + Lava Beam Ascendance)|r

|cffffd1001.|r |cff00ff882 Targets:|r Keep |cff66ccffFlame Shock|r rolling on both targets -> run ST priority, replacing Lightning Bolt with |cff66ccffChain Lightning|r.
|cffffd1002.|r |cff00ff883 Targets:|r Keep |cff66ccffFlame Shock|r on all 3 targets -> replace Lightning Bolt with |cff66ccffChain Lightning|r -> dump |cff66ccffEarth Shock|r only at 7 stacks of Lightning Shield.
|cffffd1003.|r |cff00ff884–5 Targets:|r Spam |cff66ccffChain Lightning|r (w/ |cff66ccffGlyph of Chain Lightning|r) + |cff66ccffEarth Shock|r at 7 stacks.
|cffffd1004.|r |cff00ff886+ Targets:|r Spam |cff66ccffChain Lightning|r + |cff66ccffThunderstorm|r on cooldown (during |cff66ccffAscendance|r, spam |cff66ccffLava Beam|r!).]=],
[5] = [=[|cffffd100COOLDOWNS, TOTEMS & SHAMAN RAID UTILITY|r
• |cffffd100Ascendance (3m CD — 15s Duration):|r Removes |cff66ccffLava Burst|r CD (ST spam) and turns Chain Lightning into |cff66ccffLava Beam|r (AoE spam) — refresh |cff66ccffFlame Shock|r right before popping!
• |cffffd100Fire Elemental Totem (5m CD) & Earth Elemental Totem:|r Summon during Spell Power procs (|cffcc88ffJade Spirit|r / trinkets) — snapshots Spell Power for its full 1m duration! Use Earth Elemental while Fire Elemental is on CD.
• |cffffd100Stormlash Totem (5m CD — Raid DPS CD):|r Adds Nature damage to all raid members within 40 yds for 10s — coordinate with |cff66ccffBloodlust / Heroism|r!
• |cffffd100Defensive & Healing CDs:|r |cff66ccffShamanistic Rage|r (1m CD — -30% DR + 0 mana cost for 15s), |cff66ccffAstral Shift|r (-40% DR for 6s), |cff66ccffHealing Tide Totem|r (3m CD raid heal), and |cff66ccffAncestral Guidance|r (2m CD).
• |cffffd100Raid Utility:|r |cff66ccffElemental Oath|r (+5% Spell Haste), |cff66ccffGrace of Air|r (+3,000 Mastery), |cff66ccffWind Shear|r (12s ranged interrupt), |cff66ccffCleanse Spirit|r (Curse dispel), |cff66ccffPurge|r, |cff66ccffTremor Totem|r, & |cff66ccffGrounding Totem|r.

|cffffd100USEFUL MACROS (MoP 5.4.8)|r
|cffffd100RECOMMENDED ELEMENTAL SHAMAN MACROS|r

• |cffffd1001. Safe Searing Totem (Protects Fire Elemental):|r
|cff66ccff#showtooltip Searing Totem|r
|cff66ccff/cast [nopet:Primal Fire Elemental] Searing Totem|r
|cffccccccPrevents accidentally despawning your Primal Fire Elemental.|r

• |cffffd1002. Stopcasting Wind Shear:|r
|cff66ccff#showtooltip Wind Shear|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,exists][@target] Wind Shear|r
|cffccccccCancels current cast to interrupt your focus target or current target.|r

• |cffffd1003. Instant Ancestral Swiftness Cast:|r
|cff66ccff#showtooltip Ancestral Swiftness|r
|cff66ccff/cast Ancestral Swiftness|r
|cff66ccff/cast Lightning Bolt|r
|cffccccccFires an instant Lightning Bolt while moving.|r]=],
[6] = [=[|cffffd100BIS GEAR LIST — ELEMENTAL SHAMAN (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHeadpiece of Celestial Harmony|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeLost Necklace of the Mogu Empress|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Shoulders:|r |cffa335eeShoulderwraps of Celestial Harmony|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Xing-Ho, Breath of Yu'lon|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeHauberk of Celestial Harmony|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeCavemaker Wristguards|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Hands:|r |cffa335eeGrips of Tidal Force|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Waist:|r |cffa335eeChitin-Link Chain Belt|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Legs:|r |cffa335eeLeggings of Celestial Harmony|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Paragons)|r
• |cffffd100Feet:|r |cffa335eePowder-Stained Totemic Treads|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Ring 1:|r |cffa335eeSignet of the Dinomancers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Thok)|r
• |cffffd100Ring 2:|r |cffa335eeLaser-Slice Signet|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Trinket 1:|r |cffa335eePurified Bindings of Immerseus|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Trinket 2:|r |cffa335eeKardris' Toxic Totem|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Main Hand:|r |cffa335eeHorned Mace of the Old Ones|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Off-Hand:|r |cffa335eeRevelations of Y'Shaarj|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Trinkets:|r

   |cff66ccff»|r |cffa335eePurified Bindings of Immerseus|r |cffff8000[572 -> 588]|r — #1 BiS trinket for both single-target and AoE fights (Immerseus).
   |cff66ccff»|r |cffa335eeKardris' Toxic Totem|r |cffff8000[572 -> 588]|r — #2 BiS trinket for single-target fights (Dark Shamans).
   |cff66ccff»|r |cffa335eeFrenzied Crystal of Rage|r |cffff8000[572 -> 588]|r — #2 BiS trinket for AoE fights (Malkorok).


• |cffffd100Weapons & Shields (Item Level First):|r

   |cff66ccff»|r |cffa335eeHellscream's Warmace|r |cffff8000[582 Heroic Heirloom]|r — #1 1H Heirloom Mace (Garrosh).
   |cff66ccff»|r |cffa335eeKardris' Scepter|r |cffff8000[572 -> 588]|r — top Warforged 1H Mace (Dark Shamans).
   |cff66ccff»|r |cffa335eeHorned Mace of the Old Ones|r |cffff8000[566 -> 582]|r — strong Heroic 1H Mace (Garrosh).
   |cff66ccff»|r |cffa335eeShield of Mockery|r |cffff8000[572 -> 588]|r — top Warforged Intellect Shield (Thok).
• |cffffd100Set Bonuses & Gearing:|r For single-target fights, Tier 15 set bonuses are very strong — keep T15 until you get much higher ilvl T16 pieces (e.g. wait for 2P HC T16 before breaking 4P HC T15). For multi-target/AoE fights, T15 bonuses are worthless, so drop them immediately. Always prioritise Tier pieces over higher ilvl non-set items.]=],
}
TG.TwinStarGuides["SHAMAN_Enhancement"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff00ff96Agility|r > |cff00ff88Hit (7.50% / 2,550)|r = |cff00ff88Expertise (7.50% / 2,550)|r > |cffcc88ffMastery (Enhanced Elements)|r > |cffff9933Haste|r > |cffccccccCritical Strike|r
• |cff66ccffWhy Mastery #1 Secondary Stat?|r Mastery: Enhanced Elements amplifies ALL Nature, Fire, and Frost damage by up to 75%+ (|cff66ccffStormstrike|r's Nature damage, |cff66ccffLava Lash|r, |cff66ccffLightning Bolt|r, |cff66ccffFlame Shock|r, |cff66ccffFire Nova|r, |cff66ccffSearing Totem|r, and |cff66ccffWindfury / Flametongue|r imbues)!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Critical Strike (and excess Haste) into Hit (7.50% / 2,550 rating; 2,210 Draenei) and Expertise (7.50% / 2,550 rating; 2,210 Orc with Fist/Axe or Dwarf with Mace — also reaches 15.00% Spell Hit cap!), then stack Mastery -> Haste!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Capacitive Primal Diamond (Legendary DPS) / Agile Primal Diamond
• |cffff4444Red:|r Adept Vermilion Onyx (+80 Agi / +160 Mastery) or Delicate Primordial Ruby (+160 Agi)
• |cffffd100Yellow:|r Fractured Sun's Radiance (+320 Mastery) or Adept Vermilion Onyx (+80 Agi / +160 Mastery)
• |cff4488ffBlue:|r Sensei's Wild Jade (+160 Mastery / +160 Hit) or Glinting Imperial Amethyst (+80 Agi / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Tiger Claw | Cloak: +180 Crit | Chest: +80 Stats | Bracers: +180 Agi | Gloves: +170 Mastery (or +170 Expertise) | Legs: Shadowleather Leg Armor | Boots: Blurred Speed (+140 Agi + Run Speed) | Weapons (DW): 2x Dancing Steel
• |cff00ff88Consumables:|r Flask of Spring Blossoms (+1,000 Agi) | Sea Mist Rice Noodles (+300 Agi) | Virmen's Bite (+4,000 Agi)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Agi every 1m — aligns with Ascendance & Feral Spirit!) + |cffffd100Blacksmithing|r (+2 sockets = +640 Mastery) or |cffffd100Leatherworking|r (+500 Agi bracer enchant)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Orc|r (Blood Fury +4,514 AP + +2% Pet Damage + +1% Fist/Axe Exp — #1 Enhancement DPS!) / |cff00ff88Troll|r (Berserking +20% Haste) | Alliance: |cff00ff88Pandaren|r (+300 Agi) / |cff00ff88Draenei|r (+1% Hit)]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffAstral Shift|r [90s CD — -40% all damage taken for 6s — #1 default!] or |cff66ccffStone Bulwark Totem|r (1m CD 30s shield for frequent light hits) / |cff66ccffNature's Guardian|r
• |cffffd100T30:|r |cff66ccffWindwalk Totem|r [1m CD — 6s raid-wide snare immunity & dispel — #1 choice!] or |cff66ccffEarthgrab Totem|r / |cff66ccffFrozen Power|r
• |cffffd100T45:|r |cff66ccffCall of the Elements|r [Off-GCD reset of all totems <3m CD] or |cff66ccffTotemic Projection|r (relocate totems off-GCD on heavy movement).
• |cffffd100T60:|r |cff66ccffAncestral Swiftness|r [+10% melee haste & instant LB — #1 sustained ST!] | |cff66ccffElemental Mastery|r (90s CD +30% haste — #1 burst ST!) | |cff66ccffEcho of the Elements|r (#1 heavy AoE).
• |cffffd100T75:|r |cff66ccffAncestral Guidance|r [2m CD — 40% of direct damage heals 3 allies for 10s — mandatory #1!]
• |cffffd100T90:|r |cff66ccffPrimal Elementalist|r [#1 in BiS / w/ |cffcc88ffAssurance of Consequence|r — do NOT channel Empower!] or |cff66ccffUnleashed Fury|r (very close #2, strong w/ 2pc T16; |cff888888Elemental Blast|r only below T14H).

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Feral Spirit|r (+40% Spirit Hunt healing — #1 default when no situational glyph is needed)
• |cff66ccffGlyph of Chain Lightning|r (Hits +2 targets — big DPS boost on 4–5 targets) & |cff66ccffGlyph of Fire Nova|r (+5 yds radius to 15 yds on loosely stacked AoE)
• |cff66ccffGlyph of Flame Shock|r (30% damage self-heal) / |cff66ccffGlyph of Healing Storm|r (+100% Healing Surge at 5 MW) / |cff66ccffGlyph of Shamanistic Rage|r (self-dispel) / |cff66ccffGlyph of Spirit Walk|r (45s CD)
• |cff00ff88Minor Glyphs:|r |cff66ccffGlyph of the Lakestrider|r (water-walk in Ghost Wolf) & |cff66ccffGlyph of Lava Lash|r (stops Flame Shock spread near CC targets).]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (T-10s -> 0s — Windfury MH / Flametongue OH)|r
1. |cff888888T-10s:|r Ensure |cff66ccffLightning Shield|r, |cff66ccffWindfury Weapon|r (MH), and |cff66ccffFlametongue Weapon|r (OH) are active.
2. |cff888888T-2s:|r Pop |cff00ff88Virmen's Bite|r (+4,000 Agi) & drop |cff66ccffFire Elemental Totem|r -> on pull |cff66ccffUnleash Elements|r -> |cff66ccffStormstrike|r -> |cff66ccffFlame Shock|r (consumes |cffcc88ffUnleash Flame|r) -> |cff66ccffFeral Spirit|r + |cff66ccffStormlash Totem|r + |cff66ccffAscendance|r -> |cff66ccffStormblast|r -> |cff66ccffLava Lash|r!

|cffffd100SINGLE-TARGET PRIORITY (MoP 5.4.8 — Tier 16 Ready)|r
|cffffd1000.|r |cff00ff88Top Priority w/ 2pc T16 or Unleashed Fury:|r Cast |cff66ccffUnleash Elements|r on cooldown (or |cff66ccffElemental Blast|r on CD if talented).
|cffffd1001.|r Keep |cff66ccffSearing Totem|r active — refresh at <3s left on |cffcc88ffSearing Flames|r (Fire Elemental also builds stacks).
|cffffd1002.|r Cast |cff66ccffLightning Bolt|r at 5 stacks of |cffcc88ffMaelstrom Weapon|r (4 stacks w/ 2pc T15).
|cffffd1003.|r Cast |cff66ccffStormstrike|r (|cff66ccffStormblast|r during Ascendance — applies +25% Nature crit debuff).
|cffffd1004.|r Apply/refresh |cff66ccffFlame Shock|r whenever |cffcc88ffUnleash Flame|r is active (or if missing & UE CD >5s).
|cffffd1005.|r Cast |cff66ccffLava Lash|r (consumes 5 stacks of Searing Flames).
|cffffd1006.|r Cast |cff66ccffUnleash Elements|r (if not 2pc T16) -> |cff66ccffEarth Shock|r -> |cff66ccffLightning Bolt|r (1+ MW stack) as filler.]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (Flame Shock Spread + Fire Nova)|r

|cffffd1001.|r |cff00ff882 Targets:|r Run ST priority + cast |cff66ccffFire Nova|r on cooldown (|cff66ccffLava Lash|r spreads Flame Shock to the 2nd target; w/ 4pc T16 spread Flame Shock to maximize Lava Lash resets).
|cffffd1002.|r |cff00ff883–5 Targets:|r Replace Lightning Bolt with |cff66ccffChain Lightning|r + spam |cff66ccffFire Nova|r on cooldown (keep |cff66ccffSearing Totem|r down so you don't lose Searing Flames stacks!).
|cffffd1003.|r |cff00ff886+ Targets:|r Replace Searing Totem with |cff66ccffMagma Totem|r + |cff66ccffChain Lightning|r + |cff66ccffFire Nova|r on cooldown.]=],
[5] = [=[|cffffd100COOLDOWNS, ASCENDANCE & RAID UTILITY|r
• |cffffd100Ascendance (3m CD — 15s Duration):|r Auto-attacks & |cff66ccffStormblast|r deal pure Nature damage scaling with Mastery — pair w/ |cff66ccffElemental Mastery|r / procs!
• |cffffd100Fire Elemental (5m CD) & Feral Spirit (2m CD):|r Snapshot Attack Power (|cffcc88ffDancing Steel|r / trinkets) — do NOT channel Empower on Fire Elemental (loses Searing Flames stacks!); use |cff66ccffEarth Elemental Totem|r while Fire Elemental is on CD (channel |cffcc88ffReinforce|r for -20% DR).
• |cffffd100Stormlash Totem (5m CD):|r +Nature damage for raid within 40 yds for 10s — sync w/ |cff66ccffBloodlust / Heroism|r!
• |cffffd100Defensive & Utility:|r |cff66ccffShamanistic Rage|r (1m CD -30% DR), |cff66ccffAstral Shift|r (-40% DR), |cff66ccffHealing Tide Totem|r (3m CD), |cff66ccffAncestral Guidance|r (2m CD), |cff66ccffWind Shear|r (12s interrupt), |cff66ccffCleanse Spirit|r, |cff66ccffPurge|r, |cff66ccffTremor / Grounding Totem|r & Raid Buffs (|cffcc88ffBurning Wrath|r +10% SP, |cffcc88ffGrace of Air|r +3k Mastery, |cffcc88ffUnleashed Rage|r +10% Attack Speed, |cff66ccffEarth Shock|r -10% Phys Dmg).

|cffffd100USEFUL MACROS (MoP 5.4.8)|r
|cffffd100RECOMMENDED ENHANCEMENT SHAMAN MACROS|r

• |cffffd1001. Safe Searing Totem (Protects Fire Elemental):|r
|cff66ccff#showtooltip Searing Totem|r
|cff66ccff/cast [nopet:Primal Fire Elemental] Searing Totem|r
|cffccccccPrevents overwriting your Primal Fire Elemental (use the same for Magma Totem).|r

• |cffffd1002. Focus / Target Wind Shear:|r
|cff66ccff#showtooltip Wind Shear|r
|cff66ccff/cast [@focus,exists][@target] Wind Shear|r
|cffccccccOff-GCD interrupt on your focus target or current target.|r

• |cffffd1003. Instant Ancestral Swiftness Cast:|r
|cff66ccff#showtooltip Ancestral Swiftness|r
|cff66ccff/cast Ancestral Swiftness|r
|cff66ccff/cast Lightning Bolt|r
|cffccccccInstant Lightning Bolt or Chain Lightning when moving out of melee.|r]=],
[6] = [=[|cffffd100BIS GEAR LIST — ENHANCEMENT SHAMAN (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHelmet of Celestial Harmony|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeImmerseus' Crystalline Eye|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Shoulders:|r |cffa335eeSpaulders of Celestial Harmony|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Fen-Yu, Fury of Xuen|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeAncient Archer's Chestguard|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Wrists:|r |cffa335eeBracers of Infinite Pipes|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Hands:|r |cffa335eeGrips of Celestial Harmony|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeArrowflight Girdle|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Legs:|r |cffa335eeLegguards of Celestial Harmony|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Paragons)|r
• |cffffd100Feet:|r |cffa335eeMinelayer's Padded Boots|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Ring 1:|r |cffa335eeKil'ruk's Band of Ascendancy|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r
• |cffffd100Ring 2:|r |cffa335eeReality Ripper Ring|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Norushen)|r
• |cffffd100Trinket 1:|r |cffa335eeAssurance of Consequence|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Trinket 2:|r |cffa335eeHaromm's Talisman|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Main Hand:|r |cffa335eeKorven's Crimson Crescent|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r
• |cffffd100Off-Hand:|r |cffa335eeKorven's Crimson Crescent|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Trinkets:|r

   |cff66ccff»|r |cffa335eeHaromm's Talisman|r |cffff8000[572 -> 588]|r — #1 BiS trinket in all situations (Dark Shamans).
   |cff66ccff»|r |cffa335eeAssurance of Consequence|r |cffff8000[566 -> 582]|r — #2 BiS single-target trinket for most fight lengths (Sha of Pride).
   |cff66ccff»|r |cffa335eeTicking Ebon Detonator|r |cffff8000[566 -> 582]|r — strong situational swap for AoE and specific fight lengths (Siegecrafter).
   |cff66ccff»|r |cffa335eeSigil of Rampage|r |cffff8000[566 -> 582]|r — best AoE trinket if 3+ targets are up on average (Spoils).

• |cffffd100Weapons, Set Bonuses & Gearing:|r Always dual-wield slow 2.60 Fist Weapons, 1H Axes, or 1H Maces (higher damage weapon in MH). Seismic Bore [572 -> 588] and Korven's Crimson Crescent [566 -> 582] are top; Softfoot's Last Resort is weakest (Hit/Crit). Without WF weapons, Hellscream's Cleaver [582 Heroic Heirloom] is best. Drop T15 as soon as you get T16 bonuses. Always prioritise Tier pieces over higher ilvl non-set items.]=],
}

TG.TwinStarGuides["SHAMAN_Restoration"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff00ff88Spirit (to Comfort)|r > |cff66ccffIntellect|r > |cffff9933Haste (to Soft Cap)|r > |cffccccccCritical Strike|r > |cffcc88ffMastery (Deep Healing)|r
• |cff66ccffCrit vs Mastery (MoP 5.4.8):|r Critical Strike boosts both throughput & mana return via |cffcc88ffResurgence|r (and smart-heals via |cffcc88ffAncestral Awakening|r); Mastery: Deep Healing pulls ahead on heavy low-HP progression fights (Malkorok, Thok, Garrosh)!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge excess stats into Spirit until comfortable mana regen (~11,000–14,000 Spirit), reach your chosen Haste soft cap (|cffffffff8,882|r or |cffffffff15,316|r), then stack Critical Strike / Mastery!

|cffffd100SOFT HASTE CAPS (5% Raid Haste + Ancestral Swiftness)|r
• |cff00ff885,676 Haste (25.00%):|r +2 Riptide ticks (|cffffffff8,085|r w/o AS) | |cff00ff887,613 Haste (30.00%):|r +2 Healing Rain ticks (|cffffffff10,118|r w/o AS)
• |cff00ff888,882 Haste (33.29%):|r +3 Healing Stream Totem ticks (|cffffffff8,373|r Goblin; |cffffffff11,451|r w/o AS — main SoO cap!)
• |cff00ff8815,316 Haste (49.98%):|r +3 Healing Rain ticks (|cffffffff14,744|r Goblin; |cffffffff18,207|r w/o AS — high-gear SoO cap!)

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Courageous Primal Diamond (Legendary Healer) / Revitalizing Primal Diamond
• |cffff4444Red:|r Artful Vermilion Onyx (+80 Int / +160 Mastery) or Brilliant Primordial Ruby (+160 Int)
• |cffffd100Yellow:|r Fractured Sun's Radiance (+320 Mastery) or Quick Sun's Radiance (+320 Haste — until 8,882 / 15,316 cap)
• |cff4488ffBlue:|r Zen Wild Jade (+160 Mastery / +160 Spirit) or Purified Imperial Amethyst (+80 Int / +160 Spirit)

• |cff66ccffEnchants:|r Shoulders: Greater Crane Wing | Cloak: +180 Int | Chest: +80 Stats (or +300 Spirit) | Bracers: +180 Int | Gloves: +170 Mastery (or +170 Haste) | Legs: Greater Pearlescent Spellthread | Boots: Pandaren's Step | Weapon: Jade Spirit | Shield / Off-Hand: +165 Int
• |cff00ff88Consumables:|r Flask of the Warm Sun (+1,000 Int) or Falling Leaves (+1,000 Spirit) | Mogu Fish Stew (+300 Int) | Master Mana Potion / Potion of Focus

|cffffd100HEALER GEMMING & SPIRIT — WHY & WHEN TO SWAP|r
• |cff66ccffWhy Two Setups?|r Resto Shamans recover mana on crits via |cff66ccffResurgence|r (and Lightning Bolt via Telluric Currents) while scaling strongly with Mastery:
• |cffff993325HC Progression (Healer Mana):|r Hit the 8,882 or 15,316 Haste breakpoint + higher Spirit (~12k+) for heavy Healing Rain & Chain Heal sustain.
• |cff00ff8810HC / Farm (Healer Throughput):|r Lower Spirit (~9k) and stack Mastery/Crit for massive Deep Healing & Ancestral Guidance bursts.

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Tailoring|r (Darkglow Embroidery +3,000 Spirit proc — huge mana regen!) + |cffffd100Blacksmithing|r (+2 sockets = +640 Mastery/Haste) or |cffffd100Engineering|r (Synapse Springs +1,920 Int every 1m — aligns with Healing Tide Totem!)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Troll|r (Berserking +20% Haste — supercharges Healing Tide & Chain Heal!) / |cff00ff88Orc|r (Blood Fury +2,257 SP) | Alliance: |cff00ff88Pandaren|r (2x Food = +300 Int/Spirit) / |cff00ff88Draenei|r (Gift of the Naaru)
• |cffffd10025HC Progression vs 10HC Farm:|r |cffff993325HC Prog:|r 8,882 or 15,316 Haste breakpoint + higher Spirit (~12k+) for heavy Healing Rain & Chain Heal sustain. |cff00ff8810HC Farm:|r Lower Spirit (~9k via Resurgence/Telluric Currents) + Mastery/Crit for massive burst healing.
]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffAstral Shift|r [90s CD — -40% all damage taken for 6s — #1 default!] or |cff66ccffStone Bulwark Totem|r (1m CD 30s shield) / |cff66ccffNature's Guardian|r
• |cffffd100T30:|r |cff66ccffWindwalk Totem|r [1m CD — 6s raid-wide snare immunity & dispel — #1 choice!] or |cff66ccffEarthgrab Totem|r / |cff66ccffFrozen Power|r
• |cffffd100T45:|r |cff66ccffCall of the Elements|r [Off-GCD reset of |cff66ccffHealing Stream Totem|r, Tremor & Windwalk — #1 default!] | |cff66ccffTotemic Projection|r (relocate Spirit Link / Healing Tide) | |cff66ccffTotemic Persistence|r
• |cffffd100T60:|r |cff66ccffAncestral Swiftness|r [+5% spell haste & 1m CD instant GHW/CH/HR — #1 for Haste caps & emergencies!] or |cff66ccffElemental Mastery|r (90s CD +30% haste — macro w/ Healing Tide Totem; avoid |cff888888Echo of the Elements|r).
• |cffffd100T75:|r |cff66ccffRushing Streams|r [Healing Stream Totem heals 2 targets at once for +15% more — #1 default HPS!] or |cff66ccffAncestral Guidance|r (2m CD burst heal on fights like Malkorok) / |cff66ccffConductivity|r
• |cffffd100T90:|r |cff66ccffPrimal Elementalist|r [Channel |cffcc88ffEmpower|r (+10% healing & +5% dmg) or |cffcc88ffReinforce|r (-20% DR) — mandatory #1!]

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Healing Stream Totem|r (Targets healed take 10% less Fire, Frost & Nature damage — mandatory #1!)
• |cff66ccffGlyph of Chaining|r (2s CD on Chain Heal, doubles jump range — great in 10-man & spread 25-man!) / |cff66ccffGlyph of Riptide|r (removes CD for blanket HoTs in T16 gear)
• |cff66ccffGlyph of Fire Elemental Totem|r (2.5m CD / 30s duration for more frequent |cffcc88ffEmpower|r buffs!) / |cff66ccffGlyph of Spiritwalker's Grace|r (20s duration — pairs w/ 4pc T16)
• |cff66ccffSituational:|r |cff66ccffGlyph of Telluric Currents|r (+2% mana per Lightning Bolt — free hit cap via |cffcc88ffSpiritual Insight|r!), |cff66ccffGlyph of Totemic Recall|r (full mana refund), & |cff66ccffGlyph of Cleansing Waters|r
• |cff00ff88Minor Glyphs:|r |cff66ccffGlyph of the Lakestrider|r (water-walk in Ghost Wolf).]=],
[3] = [=[|cffffd100PRE-PULL & RAID SETUP (T-10s -> 0s)|r
1. |cff888888T-10s:|r Activate |cff66ccffWater Shield|r + |cff66ccffEarthliving Weapon|r -> place |cff66ccffEarth Shield|r on the Main Tank.
2. |cff888888T-3s:|r Cast |cff66ccffUnleash Elements|r (pre-loads +30% Healing Rain buff!) -> drop |cff66ccffHealing Rain|r under melee/raid stack at T-1s -> cast |cff66ccffRiptide|r on Main Tank.
3. |cff00ff88Pull (0s):|r Drop |cff66ccffHealing Stream Totem|r on cooldown -> maintain |cff66ccffHealing Rain|r + |cff66ccffRiptide|r!

|cffffd100TANK & SINGLE-TARGET HEALING (Tidal Waves Weaving)|r
|cffffd1001.|r Keep |cff66ccffEarth Shield|r at 100% uptime on the active Main Tank (+20% healing bonus from your spells!).
|cffffd1002.|r Drop |cff66ccffHealing Stream Totem|r immediately on cooldown (30s CD — heals 2 injured allies simultaneously with Rushing Streams + 10% elemental DR w/ Glyph!).
|cffffd1003.|r Cast |cff66ccffRiptide|r on cooldown (6s CD — grants 2 stacks of |cffcc88ffTidal Waves|r: -30% cast time on Greater Healing Wave & +30% Crit chance on Healing Surge!).
|cffffd1004.|r Spend |cffcc88ffTidal Waves|r stacks on |cff66ccffGreater Healing Wave|r (for heavy tank damage), |cff66ccffHealing Surge|r (emergency fast save), or |cff66ccffHealing Wave|r (cheap filler).
|cffffd1005.|r Cast |cff66ccffUnleash Elements|r before big tank hits or before refreshing |cff66ccffHealing Rain|r (+30% bonus!).]=],
[4] = [=[|cffffd100RAID & AOE HEALING ROTATION (Healing Rain + Chain Heal King!)|r

|cffffd1001.|r |cff00ff88Healing Rain at 100% Uptime:|r Pair |cff66ccffUnleash Elements|r (+30% Healing Rain bonus!) -> drop |cff66ccffHealing Rain|r under the largest cluster of raid members every 10s (accounts for 35–45% of total raid healing!).
|cffffd1002.|r |cff00ff88Healing Stream Totem on Cooldown:|r Drop |cff66ccffHealing Stream Totem|r every 30s (and reset with |cff66ccffCall of the Elements|r for back-to-back uptime!).
|cffffd1003.|r |cff00ff88Riptide -> Chain Heal Cleave:|r Keep |cff66ccffRiptide|r rolling on 2–3 raid members -> cast |cff66ccffChain Heal|r onto a Riptide target (+25% bonus Chain Heal throughput + triggers 4-Set T16 procs; if a Riptide target is at ~98% HP while another player is at 70% HP, heal the 70% player!).
|cffffd1004.|r |cff00ff88Low-Damage Mana Regen Weaving:|r Cast |cff66ccffLightning Bolt|r during quiet phases (with |cffcc88ffTelluric Currents|r glyph or |cff66ccffConductivity|r to extend Healing Rain for free!).]=],
[5] = [=[|cffffd100COOLDOWNS, SPIRIT LINK & RAID UTILITY|r
• |cffffd100Healing Tide Totem (3m CD):|r Massive raid-wide smart-healing totem — pulses every 2s to the lowest-HP raid members! Always pair with |cff66ccffBerserking|r / |cff66ccffSynapse Springs|r (scales dynamically with Haste!).
• |cffffd100Ascendance (3m CD):|r Duplicates 100% of ALL healing you do for 15s and splits it evenly across nearby raid members — combine with |cff66ccffUnleash Elements|r + |cff66ccffHealing Rain|r + |cff66ccffChain Heal|r for unstoppable raid stabilization!
• |cffffd100Spirit Link Totem (3m CD):|r Reduces all damage taken by 10% inside the ring AND equalizes everyone's health % every 1s for 6s — #1 life-saving raid cooldown on stacked mechanics (Malkorok, Thok, Garrosh)!
• |cffffd100Mana Tide Totem & Raid Utility:|r |cff66ccffMana Tide Totem|r (3m CD — boosts raid healers' Spirit by 200% of your Spirit excluding short procs), |cff66ccffStormlash Totem|r, |cff66ccffTremor Totem|r, |cff66ccffPurify Spirit|r (Magic/Curse dispel), |cff66ccffWind Shear|r, & |cff66ccffBloodlust / Heroism|r.
• |cffffd100Primal Elementalist & DPS Weaving:|r Channel |cffcc88ffEmpower|r (+10% healing) on Fire Elemental or |cffcc88ffReinforce|r (-20% DR) on Earth Elemental; weave |cff66ccffFlame Shock|r + |cff66ccffLava Burst|r during downtime (never misses via |cffcc88ffSpiritual Insight|r!).

|cffffd100USEFUL HEALER MACROS (MoP 5.4.8)|r
|cffffd100RECOMMENDED RESTORATION SHAMAN MACROS|r

• |cffffd1001. Mouseover Riptide / Chain Heal:|r
|cff66ccff#showtooltip Riptide|r
|cff66ccff/cast [@mouseover,help,nodead][@target,help,nodead][@player] Riptide|r
|cffccccccHeals mouseover raid frames (use the same template for Chain Heal, Healing Wave & Purify Spirit).|r

• |cffffd1002. Emergency Instant Greater Healing Wave:|r
|cff66ccff#showtooltip Greater Healing Wave|r
|cff66ccff/cast Ancestral Swiftness|r
|cff66ccff/cast [@mouseover,help,nodead][@target,help,nodead][@player] Greater Healing Wave|r
|cffccccccInstant massive single-target emergency heal.|r

• |cffffd1003. Elemental Mastery + Healing Tide Totem:|r
|cff66ccff#showtooltip Healing Tide Totem|r
|cff66ccff/cast Elemental Mastery|r
|cff66ccff/cast Healing Tide Totem|r
|cffccccccAdds +30% Haste for extra Healing Tide Totem ticks.|r]=],
[6] = [=[|cffffd100BIS GEAR LIST — RESTORATION SHAMAN (5.4.8)|r
• |cffffd100Head:|r |cffa335eeFaceguard of Celestial Harmony|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeNecklace of Fading Light|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Shoulders:|r |cffa335eeShoulderguards of Dark Meditations|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Fallen Protectors)|r
• |cffffd100Cloak:|r |cffff8000Jina-Kang, Kindness of Chi-Ji|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeTunic of Celestial Harmony|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeCavemaker Wristguards|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Hands:|r |cffa335eeGrips of Tidal Force|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Waist:|r |cffa335eeBelt of the Iron Prison|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Norushen)|r
• |cffffd100Legs:|r |cffa335eeShadow-Binder's Kilt|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Fallen Protectors)|r
• |cffffd100Feet:|r |cffa335eeSabatons of Defilement|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Ring 1:|r |cffa335eeSeal of Eternal Sorrow|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Ring 2:|r |cffa335eeLaser-Slice Signet|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Trinket 1:|r |cffa335eePrismatic Prison of Pride|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Trinket 2:|r |cffa335eeDysmorphic Samophlange of Discontinuity|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Main Hand:|r |cffa335eeKardris' Scepter|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Off-Hand:|r |cffa335eeJuggernaut's Power Core|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Trinkets:|r

   |cff66ccff»|r |cffa335eePrismatic Prison of Pride|r |cffff8000[566 -> 582]|r — #1 BiS healer trinket; higher ilvl is always better (Sha of Pride).
   |cff66ccff»|r |cffa335eeDysmorphic Samophlange of Discontinuity|r |cffff8000[566 -> 582]|r — #2 BiS healer trinket; higher ilvl is always better (Siegecrafter).


• |cffffd100Weapons & Shields (Item Level First):|r

   |cff66ccff»|r |cffa335eeHellscream's Warmace|r |cffff8000[582 Heroic Heirloom]|r — #1 1H Heirloom Mace (Garrosh).
   |cff66ccff»|r |cffa335eeKardris' Scepter|r |cffff8000[572 -> 588]|r — top Warforged 1H Mace (Dark Shamans).
   |cff66ccff»|r |cffa335eeHorned Mace of the Old Ones|r |cffff8000[566 -> 582]|r — strong Heroic 1H Mace (Garrosh).
   |cff66ccff»|r |cffa335eeShield of Mockery|r |cffff8000[572 -> 588]|r — top Warforged Intellect Shield (Thok).
• |cffffd100Set Bonuses, Haste Caps & Gearing:|r For progression, stick to Tier 15 2-piece (extra Healing Stream Totem target gives another player 10% DR via Glyph of Healing Stream Totem) and aim for the 49.98% Haste cap. After progression, switch to Tier 16 2-piece and drop to the 33.29% Haste cap (since T16 pieces have Mastery). Always prioritise Tier pieces over higher ilvl non-set items.]=],
}

TG.TwinStarGuides["WARLOCK_Affliction"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff66ccffIntellect|r > |cff00ff88Hit (15.00% / 5,100)|r > |cffff9933Haste (to Breakpoint)|r > |cffcc88ffMastery (Potent Afflictions)|r > |cffff9933Haste|r > |cffccccccCritical Strike|r
• |cff66ccffWhy Mastery + Haste Breakpoints?|r Mastery: Potent Afflictions amplifies |cff66ccffAgony|r, |cff66ccffCorruption|r, and |cff66ccffUnstable Affliction|r by up to 110%+ (which also amplifies every |cff66ccffMalefic Grasp|r & |cff66ccffDrain Soul|r bonus tick!), while Haste adds extra DoT ticks AND scales exponentially with |cffa335eePurified Bindings of Immerseus|r + |cffa335eeBlack Blood of Y'Shaarj|r!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Critical Strike into Hit until 15.00% (5,100 rating; 4,760 for Gnome/Human w/ Sword/Dagger — 1% Exp = 1% Hit), reach your target Haste breakpoint (9,778 or 13,737), then stack Mastery!

|cffffd100HASTE BREAKPOINTS (MoP 5.4.8 — With 5% Raid Haste)|r
• |cffcccccc6,637 Haste|r (Starter Cap — +3 Agony ticks, +2 Corruption ticks, +2 Unstable Affliction ticks)
• |cff00ff889,778 Haste|r (Standard SoO Cap — +4 Agony ticks, +3 Corruption ticks, +2 UA ticks -> then stack Mastery!)
• |cff00ff8813,737 Haste|r (Main 25HC WF BiS Cap — +5 Agony ticks, +4 Corruption ticks, +3 Unstable Affliction ticks -> then stack Mastery!)

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Sinister Primal Diamond (Legendary DPS) / Burning Primal Diamond
• |cffff4444Red:|r Artful Vermilion Onyx (+80 Int / +160 Mastery) or Reckless Vermilion Onyx (+80 Int / +160 Haste) or Brilliant Primordial Ruby (+160 Int)
• |cffffd100Yellow:|r Fractured Sun's Radiance (+320 Mastery) or Quick Sun's Radiance (+320 Haste — until 9,778 / 13,737 cap)
• |cff4488ffBlue:|r Sensei's Wild Jade (+160 Mastery / +160 Hit) or Lightning Wild Jade (+160 Haste / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Crane Wing | Cloak: +180 Int | Chest: +80 Stats | Bracers: +180 Int | Gloves: +170 Mastery (or +170 Haste) | Legs: Greater Cerulean Spellthread | Boots: Pandaren's Step | Weapon: Jade Spirit | Off-Hand: +165 Int
• |cff00ff88Consumables:|r Flask of the Warm Sun (+1,000 Int) | Mogu Fish Stew (+300 Int) | Potion of the Jade Serpent (+4,000 Int)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Int every 1m — snapshots Soulburn: Soul Swap DoTs!) + |cffffd100Tailoring|r (Lightweave Embroidery +2,000 Int proc) or |cffffd100Blacksmithing|r (+2 sockets = +640 Mastery/Haste)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Troll|r (Berserking +20% Haste — #1 Affliction DPS!) / |cff00ff88Orc|r (Blood Fury +2,257 SP + +2% Pet Damage) | Alliance: |cff00ff88Worgen|r (+1% Crit — #1 Alliance Warlock!) / |cff00ff88Human|r (+3% Spirit — no effect on DPS, Worgen wins)]],
]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffSoul Leech|r [Malefic Grasp & Drain Soul build a 15% max HP absorb shield — #1 passive survival!] or |cff66ccffDark Regeneration|r (2m CD burst self-heal).
• |cffffd100T30:|r |cff66ccffMortal Coil|r [45s CD instant 15% HP heal + 3s horror — #1 default!] or |cff66ccffShadowfury|r (3s AoE stun on 30s CD) / |cff66ccffDemonic Breath|r (AoE slow).
• |cffffd100T45:|r |cff66ccffSoul Link|r [20% damage split to demon + 3% leech — #1 w/ active pet!] | |cff66ccffSacrificial Pact|r (1m CD massive shield — must-have on Dark Shamans!) | |cff66ccffDark Bargain|r (8s immunity).
• |cffffd100T60:|r |cff66ccffBurning Rush|r [+50% movement speed at 4% HP/s — #1 raid mobility!] or |cff66ccffUnbound Will|r (1m CD magic/CC self-dispel for 20% HP).
• |cffffd100T75:|r |cff66ccffGrimoire of Supremacy|r [Observer / Fel Imp (+20% pet damage) — #1 overall DPS!] | |cff66ccffGrimoire of Service|r (2m CD 2nd Felhunter burst) | |cff66ccffGrimoire of Sacrifice|r (Voidwalker/Felhunter/Imp ability).
• |cffffd100T90:|r |cff66ccffArchimonde's Darkness|r [2 charges of Dark Soul: Misery — #1 low-movement ST!] | |cff66ccffKil'jaeden's Cunning|r (cast Malefic Grasp while moving) | |cff66ccffMannoroth's Fury|r (+500% Seed of Corruption area & +100% dmg).

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Unstable Affliction|r (Reduces Unstable Affliction cast time by 25% — huge QoL & DPS gain when manual casting!)
• |cff66ccffGlyph of Eternal Resolve|r (Turns Unending Resolve into a permanent passive 10% ALL damage reduction — unbeatable on constant damage fights like Thok!)
• |cff66ccffGlyph of Healthstone|r (Doubles Healthstone healing over 10s — extra defensive CD!) / |cff66ccffGlyph of Siphon Life|r (0.5% max HP heal per Corruption tick) / |cff66ccffGlyph of Soulstone|r (100% HP combat rez)
• |cff00ff88Minor Glyphs:|r |cff66ccffGlyph of Nightmares|r (water-walk on Felsteed/Dreadsteed) & |cff66ccffGlyph of Unending Breath|r (+20% swim speed).]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (T-5s -> 0s — Mega DoT Snapshot!)|r
1. |cff888888T-5s:|r Summon |cff66ccffObserver|r (with Grimoire of Supremacy) -> cast |cff66ccffDark Intent|r + |cff66ccffCurse of the Elements|r (if no Rogue/Guardian/Balance).
2. |cff888888T-2s:|r Pop |cff00ff88Potion of the Jade Serpent|r (+4,000 Int) -> pre-cast |cff66ccffHaunt|r.
3. |cff00ff88Pull (0s):|r Pop |cff66ccffDark Soul: Misery|r + |cff66ccffBerserking|r + |cff66ccffSynapse Springs|r -> |cff66ccffSoulburn|r -> |cff66ccffSoul Swap|r (applies all 3 DoTs instantly!) -> channel |cff66ccffMalefic Grasp|r until |cffa335eePurified Bindings|r + |cffa335eeBlack Blood of Y'Shaarj|r hit 10 stacks -> re-snapshot |cff66ccffSoulburn: Soul Swap|r at peak procs!

|cffffd100SINGLE-TARGET ROTATION (DoT Snapshotting & Haunt!)|r
|cffffd1001.|r Keep |cff66ccffAgony|r (10 stacks!), |cff66ccffCorruption|r, and |cff66ccffUnstable Affliction|r at 100% uptime — refresh inside Pandemic window (<50% duration remaining, e.g., <12s Agony, <9s Corruption, <7s UA) OR overwrite immediately via |cff66ccffSoulburn: Soul Swap|r during peak trinket + Dark Soul procs!
|cffffd1002.|r Maintain |cff66ccffHaunt|r (+35% DoT damage!) during |cff66ccffDark Soul: Misery|r, peak trinket procs, and whenever at 3–4 |cffcc88ffSoul Shards|r (always pool 2–3 Soul Shards for Dark Soul windows!).
|cffffd1003.|r |cff00ff88Execute Phase (<20% HP):|r Replace Malefic Grasp with |cff66ccffDrain Soul|r (deals 2x damage + causes all DoTs to tick at 100% power + regenerates 3 Soul Shards every time a target dies!).
|cffffd1004.|r Above 20% HP: channel |cff66ccffMalefic Grasp|r (causes all active DoTs on the target to deal 30% bonus ticks every 1s!).]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (Soul Swap Copying & Seed of Corruption!)|r

|cffffd1001.|r |cff00ff882–4 Targets (Soul Swap Multi-Dotting — #1 Cleave in MoP!):|r Stack super-buffed |cff66ccffAgony|r (10 stacks) + |cff66ccffCorruption|r + |cff66ccffUnstable Affliction|r on Target 1 -> cast |cff66ccffSoul Swap|r (inhale) -> exhale full-power 10-stack DoTs onto Target 2 -> repeat across Target 3 & 4 -> snipe dying adds with |cff66ccffDrain Soul|r for infinite Soul Shards!
|cffffd1002.|r |cff00ff885+ Stacked Targets (Heavy AoE):|r Cast |cff66ccffSoulburn|r -> |cff66ccffSeed of Corruption|r (explodes to apply Corruption to EVERY enemy in 15 yards!) -> spread |cff66ccffAgony|r on high-HP targets -> spam regular |cff66ccffSeed of Corruption|r!]=],
[5] = [=[|cffffd100COOLDOWNS, TRINKET SNAPSHOTTING & RAID UTILITY|r
• |cffffd100Dark Soul: Misery + Black Blood Snapshotting (2 Charges w/ Archimonde's Darkness):|r Watch |cffa335eeBlack Blood of Y'Shaarj|r stacks (1 -> 10 stacks over 10s)! At 9–10 stacks + |cffa335eePurified Bindings|r, pop |cff66ccffDark Soul: Misery|r + |cff66ccffSynapse Springs|r -> cast |cff66ccffSoulburn: Soul Swap|r to snapshot massive DoTs, then |cff66ccffSoul Swap|r copy them onto every boss/add!
• |cffffd100Doomguard / Terrorguard (10m CD):|r Summon at the start of the fight during peak opener procs + Bloodlust (snapshots your Intellect & Haste on cast!).
• |cffffd100Unmatched Raid Utility:|r |cff66ccffDemonic Gateway|r (instant raid-wide teleport across boss mechanics!), |cff66ccffCreate Soulwell|r (Healthstones for entire raid), |cff66ccffSoulstone|r (in-combat battle res!), |cff66ccffDemonic Circle: Teleport|r, and |cff66ccffUnending Resolve|r (40% DR + interrupt immunity), & |cff66ccffSoulshatter|r (-90% threat).

|cffffd100RECOMMENDED AFFLICTION WARLOCK MACROS (MoP 5.4.8)|r

• |cffffd1001. One-Button Soulburn: Soul Swap:|r

|cff66ccff#showtooltip Soul Swap|r
|cff66ccff/cast Soulburn|r
|cff66ccff/cast [@mouseover,harm,nodead][@target] Soul Swap|r
|cffccccccApplies all 3 DoTs (Agony, Corruption, Unstable Affliction) instantly on huge procs.|r

• |cffffd1002. Mouseover Soul Swap (Inhale / Exhale):|r

|cff66ccff#showtooltip Soul Swap|r
|cff66ccff/cast [@mouseover,harm,nodead][@target] Soul Swap|r
|cffccccccCopies and exhales snapshotted DoTs onto secondary targets without dropping your main target.|r

• |cffffd1003. Dark Soul: Misery + Engineering Gloves:|r

|cff66ccff#showtooltip Dark Soul: Misery|r
|cff66ccff/cast Dark Soul: Misery|r
|cff66ccff/use 10|r
|cffccccccAligns +30% Haste burst with Synapse Springs before Soulburn: Soul Swap snapshotting.|r

• |cffffd1004. Stopcasting Demonic Circle: Teleport:|r

|cff66ccff#showtooltip Demonic Circle: Teleport|r
|cff66ccff/stopcasting|r
|cff66ccff/cast Demonic Circle: Teleport|r
|cffccccccCancels current cast for instant emergency teleport.|r

• |cffffd1005. Focus / Target Command Demon Interrupt:|r

|cff66ccff#showtooltip Command Demon|r
|cff66ccff/cast [@focus,harm,nodead][@target] Command Demon|r
|cffccccccUses Optical Blast / Spell Lock interrupt on your focus or current target.|r

• |cffffd1006. Mouseover Soulstone (Battle Rez):|r

|cff66ccff#showtooltip Soulstone|r
|cff66ccff/cast [@mouseover,help,nodead][@target] Soulstone|r
|cffccccccFast combat rez on raid frames without losing your boss target.|r
]=],
[6] = [=[|cffffd100BIS GEAR LIST — AFFLICTION WARLOCK (5.4.8)|r
• |cffffd100Head:|r |cffa335eeEbon Ritual Hood|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Neck:|r |cffa335eeUntainted Guardian's Chain|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Norushen)|r
• |cffffd100Shoulders:|r |cffa335eeMantle of the Horned Nightmare|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Xing-Ho, Breath of Yu'lon|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeMantid Vizier's Robes|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Wrists:|r |cffa335eeAvool's Ancestral Bracers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Hands:|r |cffa335eeGloves of the Horned Nightmare|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeBelt of Ominous Trembles|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Legs:|r |cffa335eeLeggings of Furious Flame|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Feet:|r |cffa335eeBone-Inlaid Sandals|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Ring 1:|r |cffa335eeSignet of the Dinomancers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Thok)|r
• |cffffd100Ring 2:|r |cffa335eeIyyokuk's Hereditary Seal|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r
• |cffffd100Trinket 1:|r |cffa335eePurified Bindings of Immerseus|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Trinket 2:|r |cffa335eeBlack Blood of Y'Shaarj|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Main Hand:|r |cffa335eeImmaculately Preserved Wand|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Off-Hand:|r |cffa335eeRevelations of Y'Shaarj|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Trinkets:|r

   |cff66ccff»|r |cffa335eeBlack Blood of Y'Shaarj|r |cffff8000[566 -> 582]|r — #1 BiS trinket; get any version ASAP and refresh DoTs at 10 stacks (Garrosh).
   |cff66ccff»|r |cffa335eePurified Bindings of Immerseus|r |cffff8000[572 -> 588]|r — #2 BiS trinket once near full Heroic gear (Immerseus).
   |cff66ccff»|r |cffa335eeKardris' Toxic Totem|r |cffff8000[572 -> 588]|r — best #2 trinket before full Heroic gear (Dark Shamans).
   |cff66ccff»|r |cffa335eeWushoolay's Final Choice|r |cffff8000[535 -> 543]|r — strong early #2 option until Kardris' Toxic Totem (Council of Elders).
   |cff66ccff»|r |cffa335eeFrenzied Crystal of Rage|r |cffff8000[572 -> 588]|r — best #2 trinket on cleave encounters (Malkorok).


• |cffffd100Weapons (Item Level First — 1H + Off-Hand vs. 2H Staff):|r

   |cff66ccff»|r |cffa335eeRik'kal's Bloody Scalpel|r |cffff8000[572 -> 588]|r — #1 Warforged 1H Dagger (Paragons).
   |cff66ccff»|r |cffa335eeJuggernaut's Power Core|r |cffff8000[572 -> 588]|r — top Warforged Off-Hand (Iron Juggernaut).
   |cff66ccff»|r |cffa335eeRevelations of Y'Shaarj|r |cffff8000[572 -> 588]|r — strong Warforged Off-Hand alternative (Garrosh).
   |cff66ccff»|r |cffa335eeGaze of Arrogance|r |cffff8000[572 -> 588]|r — top Warforged 2H Staff (Sha of Pride).
   |cff66ccff»|r |cffa335eeHellscream's War Staff|r |cffff8000[582 Heroic Heirloom]|r — top 2H Heirloom Staff (Garrosh).
• |cffffd100Set Bonuses & Gearing:|r Grab Tier 16 2P/4P ASAP and drop Tier 15 whenever you get higher ilvl gear (always prioritise Tier pieces over non-sets). With all 5 T16 pieces at equal ilvl, swap the legs to:

   |cff66ccff»|r |cffa335eeLeggings of Furious Flame|r |cffff8000[572 -> 588]|r — best off-set piece of equal or higher ilvl (Iron Juggernaut).]=],
}

TG.TwinStarGuides["WARLOCK_Demonology"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff66ccffIntellect|r > |cff00ff88Hit (15.00% / 5,100)|r > |cffff9933Haste (to Breakpoint)|r > |cffcc88ffMastery (Master Demonologist)|r > |cffccccccCritical Strike|r > |cffff9933Haste|r
• |cff66ccffWhy Mastery #1 Throughput Stat After Haste Cap?|r Mastery: Master Demonologist amplifies ALL damage dealt by your Demons (Felguard/Wrathguard, Wild Imps, Doomguard) AND increases your Metamorphosis damage by up to 75%+ (amplifying |cff66ccffDoom|r, |cff66ccffTouch of Chaos|r, |cff66ccffSoul Fire|r, and |cff66ccffChaos Wave|r)!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Critical Strike into Hit until 15.00% (5,100 rating; 4,760 for Gnome/Human w/ Sword/Dagger — 1% Exp = 1% Hit), reach the 25% Haste cap (8,094; 7,593 Goblin), then stack Mastery -> Haste!

|cffffd100HASTE BREAKPOINTS (MoP 5.4.8 — With 5% Raid Haste)|r
• |cffcccccc3,036 Haste (12.5% Soft Cap):|r |cffffffff2,585|r for Goblin (w/ +5% Spell Haste raid buff).
• |cff00ff888,094 Haste (25.0% Main Soft Cap):|r |cffffffff7,593|r for Goblin (+2 Doom & +3 Corruption ticks -> then stack Mastery!).
• |cff00ff8814,873 Haste (25HC WF High Cap):|r +3 extra Doom ticks & +5 extra Corruption ticks in full WF gear.

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Sinister Primal Diamond (Legendary DPS) / Burning Primal Diamond
• |cffff4444Red:|r Artful Vermilion Onyx (+80 Int / +160 Mastery) or Reckless Vermilion Onyx (+80 Int / +160 Haste) or Brilliant Primordial Ruby (+160 Int)
• |cffffd100Yellow:|r Fractured Sun's Radiance (+320 Mastery) or Quick Sun's Radiance (+320 Haste — until 8,094 / 14,873 cap)
• |cff4488ffBlue:|r Sensei's Wild Jade (+160 Mastery / +160 Hit) or Lightning Wild Jade (+160 Haste / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Crane Wing | Cloak: +180 Int | Chest: +80 Stats | Bracers: +180 Int | Gloves: +170 Mastery (or +170 Haste) | Legs: Greater Cerulean Spellthread | Boots: Pandaren's Step | Weapon: Jade Spirit | Off-Hand: +165 Int
• |cff00ff88Consumables:|r Flask of the Warm Sun (+1,000 Int) | Mogu Fish Stew (+300 Int) | Potion of the Jade Serpent (+4,000 Int)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Int every 1m — aligns with Dark Soul & Doom snapshotting!) + |cffffd100Tailoring|r (Lightweave Embroidery +2,000 Int proc) or |cffffd100Blacksmithing|r (+2 sockets = +640 Mastery)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Orc|r (Blood Fury +2,257 SP + +2% Pet Damage — #1 Demonology DPS!) / |cff00ff88Troll|r (Berserking +20% Haste) | Alliance: |cff00ff88Worgen|r (+1% Crit — #1 Alliance Warlock!)]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffSoul Leech|r [Shadow Bolt, Soul Fire & Touch of Chaos build a 15% max HP absorb shield — #1 passive survival!] or |cff66ccffDark Regeneration|r (2m CD burst self-heal).
• |cffffd100T30:|r |cff66ccffMortal Coil|r [45s CD instant 15% HP heal + 3s horror — #1 default!] or |cff66ccffShadowfury|r (3s AoE stun on 30s CD) / |cff66ccffDemonic Breath|r (AoE slow).
• |cffffd100T45:|r |cff66ccffSoul Link|r [20% damage split to demon + 3% leech — #1 w/ active pet!] | |cff66ccffSacrificial Pact|r (1m CD massive shield — must-have on Dark Shamans!) | |cff66ccffDark Bargain|r (8s immunity).
• |cffffd100T60:|r |cff66ccffBurning Rush|r [+50% movement speed at 4% HP/s — #1 raid mobility!] or |cff66ccffUnbound Will|r (1m CD magic/CC self-dispel for 20% HP).
• |cffffd100T75:|r |cff66ccffGrimoire of Service|r [Summons a 2nd Felguard for 20s burst + double Felstorm AoE — #1 CD stacking!] or |cff66ccffGrimoire of Supremacy|r (Permanent Wrathguard +20% pet damage).
• |cffffd100T90:|r |cff66ccffArchimonde's Darkness|r [2 charges of Dark Soul: Knowledge (+30% Mastery) — #1 ST/cleave!] or |cff66ccffMannoroth's Fury|r (+500% Hellfire/Immolation Aura area & +100% dmg — #1 heavy AoE!).

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Imp Swarm|r (Summons 4 Wild Imps on 2m Haste-reduced CD — pair w/ Dark Soul: Knowledge for massive Demonic Fury & Molten Core burst!)
• |cff66ccffGlyph of Eternal Resolve|r (Turns Unending Resolve into a permanent passive 10% ALL damage reduction — unbeatable on constant damage fights like Thok!)
• |cff66ccffGlyph of Demon Training|r (+20% Felguard/Wrathguard HP — boosts Sacrificial Pact shield!) / |cff66ccffGlyph of Healthstone|r / |cff66ccffGlyph of Siphon Life|r / |cff66ccffGlyph of Soulstone|r
• |cff00ff88Combat Minor Glyphs:|r |cff66ccffGlyph of Carrion Swarm|r (removes knockback for safe AoE interrupts), |cff66ccffGlyph of Hand of Gul'dan|r (ground-targeted HoG), & |cff66ccffGlyph of Falling Meteor|r (Demonic Leap negates fall dmg).]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (T-5s -> 0s — Double Hand of Gul'dan + Meta Doom!)|r
1. |cff888888T-5s:|r Summon |cff66ccffFelguard|r (or Wrathguard — turn OFF |cff66ccffThreatening Presence|r!) -> cast |cff66ccffDark Intent|r + |cff66ccffCurse of the Elements|r.
2. |cff888888T-2s:|r Pop |cff00ff88Potion of the Jade Serpent|r (+4,000 Int) -> pre-cast |cff66ccffShadow Bolt|r.
3. |cff00ff88Pull (0s):|r |cff66ccffHand of Gul'dan|r -> |cff66ccffCorruption|r -> |cff66ccffGrimoire: Felguard|r -> |cff66ccffImp Swarm|r + |cff66ccffBerserking|r -> 2nd |cff66ccffHand of Gul'dan|r (stacks 2x Shadowflame!) -> shift into |cff66ccffMetamorphosis|r + |cff66ccffDark Soul: Knowledge|r + |cff66ccffSynapse Springs|r -> double-cast |cff66ccffDoom|r -> |cff66ccffTouch of Chaos|r & |cffcc88ffMolten Core|r |cff66ccffSoul Fire|r!

|cffffd100SINGLE-TARGET ROTATION (Demonic Fury & Shadowflame Stacking)|r
|cffffd1001.|r Keep |cff66ccffCorruption|r (Caster form) and |cff66ccffDoom|r (Metamorphosis form) at 100% uptime — refresh Doom inside Pandemic (<30s left) OR re-snapshot immediately during |cff66ccffDark Soul: Knowledge|r + peak trinket procs!
|cffffd1002.|r Stack |cff66ccffHand of Gul'dan|r (2 charges): cast 1st Hand of Gul'dan -> weave 4–5s of rotation -> cast 2nd Hand of Gul'dan ~3s before Shadowflame expires (shift into Meta right after 2nd HoG to snapshot 2-stack Shadowflame!).
|cffffd1003.|r Build |cffcc88ffDemonic Fury|r in Caster form using |cff66ccffShadow Bolt|r and |cff66ccffSoul Fire|r (spend |cffcc88ffMolten Core|r before hitting 10 stacks, or outside Meta if Fury is low).
|cffffd1004.|r Enter |cff66ccffMetamorphosis|r during |cff66ccffDark Soul: Knowledge|r / trinket procs or high Fury -> spend |cffcc88ffMolten Core|r |cff66ccffSoul Fire|r & |cff66ccffTouch of Chaos|r (below 25% HP |cffcc88ffDecimation|r gives 100% Molten Core procs — spam Soul Fire in Meta & Touch of Chaos to keep Corruption up!).]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (Sustained Hellfire vs Burst Chaos Wave)|r

|cffffd1001.|r |cff00ff882–3 Targets (Multi-Doom + Felstorm):|r Keep |cff66ccffCorruption|r and |cff66ccffDoom|r (each Doom crit spawns a Wild Imp!) active on all targets -> command |cff66ccffFelstorm / Wrathstorm|r on CD -> activate |cff66ccffImmolation Aura|r in Meta at 3+ targets (w/ |cff66ccffMannoroth's Fury|r, spam |cff66ccffHellfire|r in Caster form starting at 2+ targets!).
|cffffd1002.|r |cff00ff884+ Targets (Sustained AoE):|r Channel |cff66ccffHellfire|r instead of Shadow Bolt in Caster form -> stop casting Soul Fire at 6+ targets -> at 7+ targets spam |cff66ccffVoid Ray|r instead of Touch of Chaos in Metamorphosis!
|cffffd1003.|r |cff00ff88Short-Lived Add Waves (Burst AoE):|r Shift into |cff66ccffMetamorphosis|r -> activate |cff66ccffImmolation Aura|r -> double-cast |cff66ccffChaos Wave|r -> cast |cff66ccffCarrion Swarm|r -> spam |cff66ccffVoid Ray|r!]=],
[5] = [=[|cffffd100COOLDOWNS, DOOM SNAPSHOTTING & RAID UTILITY|r
• |cffffd100Dark Soul: Knowledge + Imp Swarm (2 Charges w/ Archimonde's Darkness):|r Always align |cff66ccffImp Swarm|r with |cff66ccffDark Soul: Knowledge|r (+30% Mastery) + Haste procs (Bloodlust/Berserking/Meta gem) — the 4 Wild Imps feed extra Demonic Fury to stay in |cff66ccffMetamorphosis|r for the full 20s Dark Soul!
• |cffffd100Doomguard / Terrorguard (10m CD):|r Summon at pull or Bloodlust for <=3 targets (|cff66ccffInfernal / Abyssal|r for 4+ targets — dynamically scales with your Spell Power & Crit).
• |cffffd100Raid Utility:|r |cff66ccffDemonic Gateway|r, |cff66ccffCreate Soulwell|r, |cff66ccffSoulstone|r (battle res), |cff66ccffDemonic Circle: Teleport|r, |cff66ccffUnending Resolve|r, & |cff66ccffSoulshatter|r.

|cffffd100USEFUL DEMONOLOGY MACROS (MoP 5.4.8)|r
|cffffd100RECOMMENDED DEMONOLOGY WARLOCK MACROS|r

• |cffffd1001. Dark Soul + Imp Swarm:|r
|cff66ccff#showtooltip Dark Soul: Knowledge|r
|cff66ccff/cast Dark Soul: Knowledge|r
|cff66ccff/cast Imp Swarm|r
|cffccccccAligns Imp Swarm with Dark Soul (+30% Mastery) for massive Demonic Fury generation.|r

• |cffffd1002. Felstorm / Wrathstorm on Cooldown:|r
|cff66ccff#showtooltip Command Demon|r
|cff66ccff/cast Command Demon|r
|cffccccccTriggers Felguard's Felstorm or Wrathguard's Wrathstorm without interrupting your casts.|r

• |cffffd1003. Stopcasting Demonic Circle: Teleport:|r
|cff66ccff#showtooltip Demonic Circle: Teleport|r
|cff66ccff/stopcasting|r
|cff66ccff/cast Demonic Circle: Teleport|r
|cffccccccInstant emergency teleport while mid-cast.|r

• |cffffd1004. Mouseover Soulstone (Battle Rez):|r
|cff66ccff#showtooltip Soulstone|r
|cff66ccff/cast [@mouseover,help][@target] Soulstone|r
|cffccccccInstant mouseover combat rez on raid frames.|r
]=],
[6] = [=[|cffffd100BIS GEAR LIST — DEMONOLOGY WARLOCK (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHood of the Horned Nightmare|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeUntainted Guardian's Chain|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Norushen)|r
• |cffffd100Shoulders:|r |cffa335eeMantle of the Horned Nightmare|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Xing-Ho, Breath of Yu'lon|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeRobes of the Horned Nightmare|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeAvool's Ancestral Bracers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Hands:|r |cffa335eeGloves of the Horned Nightmare|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeBelt of Ominous Trembles|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Legs:|r |cffa335eeLeggings of Furious Flame|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Feet:|r |cffa335eeBone-Inlaid Sandals|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Ring 1:|r |cffa335eeSignet of the Dinomancers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Thok)|r
• |cffffd100Ring 2:|r |cffa335eeIyyokuk's Hereditary Seal|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r
• |cffffd100Trinket 1:|r |cffa335eeUnerring Vision of Lei Shen|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Lei Shen)|r
• |cffffd100Trinket 2:|r |cffa335eePurified Bindings of Immerseus|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Main Hand:|r |cffa335eeArcweaver Spell Sword|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Off-Hand:|r |cffa335eeRevelations of Y'Shaarj|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Trinkets:|r

   |cff66ccff»|r |cffa335eePurified Bindings of Immerseus|r |cffff8000[572 -> 588]|r — #1 BiS trinket by far; grab any version ASAP and upgrade it (Immerseus).
   |cff66ccff»|r |cffa335eeBlack Blood of Y'Shaarj|r |cffff8000[566 -> 582]|r — #2 BiS on single-target fights; refresh DoTs at 10 stacks (Garrosh).
   |cff66ccff»|r |cffa335eeFrenzied Crystal of Rage|r |cffff8000[572 -> 588]|r — #2 BiS on cleave encounters (Malkorok).


• |cffffd100Weapons (Item Level First — 1H + Off-Hand vs. 2H Staff):|r

   |cff66ccff»|r |cffa335eeRik'kal's Bloody Scalpel|r |cffff8000[572 -> 588]|r — #1 Warforged 1H Dagger (Paragons).
   |cff66ccff»|r |cffa335eeJuggernaut's Power Core|r |cffff8000[572 -> 588]|r — top Warforged Off-Hand (Iron Juggernaut).
   |cff66ccff»|r |cffa335eeRevelations of Y'Shaarj|r |cffff8000[572 -> 588]|r — strong Warforged Off-Hand alternative (Garrosh).
   |cff66ccff»|r |cffa335eeGaze of Arrogance|r |cffff8000[572 -> 588]|r — top Warforged 2H Staff (Sha of Pride).
   |cff66ccff»|r |cffa335eeHellscream's War Staff|r |cffff8000[582 Heroic Heirloom]|r — top 2H Heirloom Staff (Garrosh).
• |cffffd100Set Bonuses & Gearing:|r Both Tier 16 bonuses are strong — get them ASAP and drop Tier 15 whenever you get higher ilvl gear (always prioritise Tier pieces over non-sets). With all 5 T16 pieces at equal ilvl, swap the legs to:

   |cff66ccff»|r |cffa335eeLeggings of Furious Flame|r |cffff8000[572 -> 588]|r — best off-set piece of equal or higher ilvl (Iron Juggernaut).]=],
}

TG.TwinStarGuides["WARLOCK_Destruction"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff66ccffIntellect|r > |cff00ff88Hit (15.00% / 5,100)|r > |cffcc88ffMastery (Emberstorm)|r > |cffccccccCritical Strike|r > |cffff9933Haste|r
• |cff66ccffWhy Mastery #1 Secondary Stat?|r Mastery: Emberstorm directly amplifies ALL Burning Ember consumers (|cff66ccffChaos Bolt|r, |cff66ccffShadowburn|r, and |cff66ccffFire and Brimstone|r AoE spells) by up to 115%+ — making Chaos Bolt & Havoc + Shadowburn execute hits scale astronomically in Siege of Orgrimmar!
• |cff66ccffCritical Strike Synergy:|r Chaos Bolt ALWAYS critically strikes, and every point of Critical Strike increases Chaos Bolt's guaranteed critical damage multiplier while generating extra Burning Embers from Incinerate & Immolate!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Haste into Hit until 15.00% (5,100 rating; 4,760 for Gnome/Human w/ Sword/Dagger — 1% Exp = 1% Hit), then stack Mastery -> Critical Strike!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Sinister Primal Diamond (Legendary DPS) / Burning Primal Diamond
• |cffff4444Red:|r Keen Vermilion Onyx (+160 Exp / +160 Mastery — #1 at 550+ ilvl if Hit can be reforged out!) or Artful Vermilion Onyx (+80 Int / +160 Mastery)
• |cffffd100Yellow:|r Fractured Sun's Radiance (+320 Mastery) or Artful Vermilion Onyx (+80 Int / +160 Mastery)
• |cff4488ffBlue:|r Sensei's Wild Jade (+160 Mastery / +160 Hit) or Piercing Wild Jade (+160 Crit / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Crane Wing | Cloak: +180 Int | Chest: +80 Stats | Bracers: +180 Int | Gloves: +170 Mastery | Legs: Greater Cerulean Spellthread | Boots: Pandaren's Step | Weapon: Jade Spirit | Off-Hand: +165 Int
• |cff00ff88Consumables:|r Flask of the Warm Sun (+1,000 Int) | Mogu Fish Stew (+300 Int) | Potion of the Jade Serpent (+4,000 Int)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Int every 1m — aligns with Dark Soul & 3-Ember Chaos Bolt dumps!) + |cffffd100Tailoring|r (Lightweave Embroidery +2,000 Int proc) or |cffffd100Blacksmithing|r (+2 sockets = +640 Mastery)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Troll|r (Berserking +20% Haste — #1 Destruction DPS!) / |cff00ff88Orc|r (Blood Fury +2,257 SP) | Alliance: |cff00ff88Worgen|r (+1% Crit — #1 Alliance Warlock!)]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffSoul Leech|r [Incinerate, Conflagrate & Chaos Bolt build a 15% max HP absorb shield — #1 passive survival!] or |cff66ccffDark Regeneration|r (2m CD burst self-heal).
• |cffffd100T30:|r |cff66ccffMortal Coil|r [45s CD instant 15% HP heal + 3s horror — #1 default!] or |cff66ccffShadowfury|r (3s AoE stun on 30s CD) / |cff66ccffDemonic Breath|r (AoE slow).
• |cffffd100T45:|r |cff66ccffSacrificial Pact|r [1m CD massive shield — #1 w/ Grimoire of Sacrifice!] | |cff66ccffSoul Link|r (20% damage split w/ active pet) | |cff66ccffDark Bargain|r (8s immunity).
• |cffffd100T60:|r |cff66ccffBurning Rush|r [+50% movement speed at 4% HP/s — #1 raid mobility!] or |cff66ccffUnbound Will|r (1m CD magic/CC self-dispel for 20% HP).
• |cffffd100T75:|r |cff66ccffGrimoire of Sacrifice|r [Sacrifice Voidwalker/Imp/Felhunter for +15% Chaos Bolt (3s DoT), Incinerate, Conflagrate & Shadowburn dmg — #1 cleave & Ember-farming fights!] or |cff66ccffGrimoire of Supremacy|r (Observer / Fel Imp).
• |cffffd100T90:|r |cff66ccffArchimonde's Darkness|r [2 charges of Dark Soul: Instability (+30% Crit) — #1 overall ST & Fire and Brimstone AoE!] | |cff66ccffKil'jaeden's Cunning|r (cast Incinerate while moving) | |cff66ccffMannoroth's Fury|r (+500% Rain of Fire area for multi-target Ember gen).

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Eternal Resolve|r (Turns Unending Resolve into a permanent passive 10% ALL damage reduction — unbeatable on constant damage fights like Thok!)
• |cff66ccffGlyph of Healthstone|r (Doubles Healthstone healing over 10s — huge extra defensive CD!) / |cff66ccffGlyph of Ember Tap|r (+33% Ember Tap healing over 10s)
• |cff66ccffGlyph of Conflagrate|r (Conflagrate slows targets even without Immolate) / |cff66ccffGlyph of Siphon Life|r (0.5% max HP heal per Immolate tick) / |cff66ccffGlyph of Soulstone|r (100% HP combat rez)
• |cff00ff88Minor Glyphs:|r |cff66ccffGlyph of Nightmares|r (water-walk on Felsteed/Dreadsteed) & |cff66ccffGlyph of Unending Breath|r (+20% swim speed).]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (T-5s -> 0s — Mega Chaos Bolt Burst!)|r
1. |cff888888T-5s:|r Summon Voidwalker/Imp and cast |cff66ccffGrimoire of Sacrifice|r -> cast |cff66ccffDark Intent|r + |cff66ccffCurse of the Elements|r (if no Rogue/Guardian/Balance).
2. |cff888888T-2.5s:|r Pop |cff00ff88Potion of the Jade Serpent|r (+4,000 Int) -> pre-cast |cff66ccffIncinerate|r.
3. |cff00ff88Pull (0s):|r Apply |cff66ccffImmolate|r -> cast 2x |cff66ccffConflagrate|r (grants 6 stacks of |cffcc88ffBackdraft|r!) -> pop |cff66ccffDark Soul: Instability|r + |cff66ccffSynapse Springs|r + |cff66ccffBerserking|r -> build to 3+ Burning Embers -> unleash back-to-back |cff66ccffChaos Bolt|r inside |cffa335eePurified Bindings|r + |cffa335eeKardris' Toxic Totem|r procs!

|cffffd100SINGLE-TARGET ROTATION (Burning Embers & Backdraft!)|r
|cffffd1001.|r |cff00ff88Execute Phase (<20% HP):|r Spend Burning Embers on instant |cff66ccffShadowburn|r instead of Chaos Bolt (costs 1 Ember, restores 15% mana, and refunds 2 Burning Embers if the target dies within 5s!).
|cffffd1002.|r Keep |cff66ccffImmolate|r at 100% uptime (refresh inside Pandemic <7.5s left, especially during |cff66ccffDark Soul: Instability|r +30% Crit for bonus Ember ticks!).
|cffffd1003.|r Cast |cff66ccffConflagrate|r at 2 charges (never cap charges; grants 3 |cffcc88ffBackdraft|r stacks — spend Backdraft on |cff66ccffChaos Bolt|r during rapid burst dumps, otherwise on |cff66ccffIncinerate|r!).
|cffffd1004.|r Cast |cff66ccffChaos Bolt|r at 3.5+ Burning Embers OR immediately during |cff66ccffDark Soul: Instability|r, |cff66ccffSkull Banner|r, 4-Set T16 (+15% Crit), or big Intellect/Crit trinket procs!
|cffffd1005.|r Filler: cast |cff66ccffIncinerate|r (or |cff66ccffFel Flame|r when moving without Kil'jaeden's Cunning).]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (Havoc Cleave & Fire and Brimstone!)|r

|cffffd1001.|r |cff00ff882–3 Targets (Havoc + Chaos Bolt / Shadowburn — #1 Two-Target Cleave!):|r Keep |cff66ccffRain of Fire|r + |cff66ccffImmolate|r up -> cast |cff66ccffHavoc|r on Boss -> cast |cff66ccffChaos Bolt|r (uses 3 charges) OR spam 3x |cff66ccffShadowburn|r on a <20% HP add (uses 1 charge per Shadowburn, cleaves 3x onto Boss & refunds 6 Embers on kill!).
|cffffd1002.|r |cff00ff884–5 Targets (Fire and Brimstone Priority):|r Keep |cff66ccffRain of Fire|r down -> toggle |cff66ccffFire and Brimstone|r ON -> cast |cff66ccffImmolate|r -> |cff66ccffConflagrate|r -> |cff66ccffIncinerate|r (if at 1 Ember, cast FnB + Conflagrate first to immediately refund an Ember for FnB + Immolate!).
|cffffd1003.|r |cff00ff886+ / 7+ Targets (Infinite Ember AoE):|r At 6+ targets stop Havoc + Chaos Bolt (keep Havoc + Shadowburn up to ~12 targets); at 7+ targets |cff66ccffFire and Brimstone + Incinerate|r generates 1 full Ember per cast for non-stop spam!]=],
[5] = [=[|cffffd100COOLDOWNS, TRINKET SYNC & RAID UTILITY|r
• |cffffd100Dark Soul: Instability + Purified Bindings (2 Charges w/ Archimonde's Darkness):|r Dark Soul grants +30% Crit for 20s (+30% Chaos Bolt & Shadowburn damage!) — align |cff66ccffDark Soul: Instability|r + |cff66ccffSynapse Springs|r with |cffa335eePurified Bindings of Immerseus|r (115s ICD) and dump 3.5+ pooled Burning Embers!
• |cffffd100Doomguard / Terrorguard (10m CD):|r Summon at pull or Bloodlust for <=3 targets (|cff66ccffInfernal / Abyssal|r for 4+ targets — 45s duration, dynamically scales with Spell Power & Crit).
• |cffffd100Raid Utility:|r |cff66ccffDemonic Gateway|r, |cff66ccffCreate Soulwell|r, |cff66ccffSoulstone|r (battle res), |cff66ccffDemonic Circle: Teleport|r, |cff66ccffUnending Resolve|r, & |cff66ccffSoulshatter|r.

|cffffd100USEFUL DESTRUCTION MACROS (MoP 5.4.8)|r
|cffffd100RECOMMENDED DESTRUCTION WARLOCK MACROS|r

• |cffffd1001. Stopcasting Mouseover Shadowburn:|r
|cff66ccff#showtooltip Shadowburn|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@mouseover,harm,nodead][@target] Shadowburn|r
|cffccccccCancels current Chaos Bolt/Incinerate to snipe dying adds under 20% HP for 2-Ember refunds.|r

• |cffffd1002. Mouseover Havoc:|r
|cff66ccff#showtooltip Havoc|r
|cff66ccff/cast [@mouseover,harm,nodead][@target] Havoc|r
|cffccccccApplies Havoc to the boss on mouseover so your Chaos Bolts or Shadowburns cleave onto it.|r

• |cffffd1003. Stopcasting Demonic Circle: Teleport:|r
|cff66ccff#showtooltip Demonic Circle: Teleport|r
|cff66ccff/stopcasting|r
|cff66ccff/cast Demonic Circle: Teleport|r
|cffccccccCancels cast for instant movement.|r

• |cffffd1004. Mouseover Soulstone (Battle Rez):|r
|cff66ccff#showtooltip Soulstone|r
|cff66ccff/cast [@mouseover,help][@target] Soulstone|r
|cffccccccFast combat rez on raid frames without dropping your boss target.|r
]=],
[6] = [=[|cffffd100BIS GEAR LIST — DESTRUCTION WARLOCK (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHood of the Horned Nightmare|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeUntainted Guardian's Chain|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Norushen)|r
• |cffffd100Shoulders:|r |cffa335eeMantle of the Horned Nightmare|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Cloak:|r |cffff8000Xing-Ho, Breath of Yu'lon|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeRobes of the Horned Nightmare|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Wrists:|r |cffa335eeAvool's Ancestral Bracers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Hands:|r |cffa335eeGloves of the Horned Nightmare|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeBelt of Ominous Trembles|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Legs:|r |cffa335eeLeggings of Furious Flame|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Feet:|r |cffa335eeBone-Inlaid Sandals|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Ring 1:|r |cffa335eeSignet of the Dinomancers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Thok)|r
• |cffffd100Ring 2:|r |cffa335eeIyyokuk's Hereditary Seal|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r
• |cffffd100Trinket 1:|r |cffa335eePurified Bindings of Immerseus|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Trinket 2:|r |cffa335eeBlack Blood of Y'Shaarj|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Main Hand:|r |cffa335eeArcweaver Spell Sword|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Off-Hand:|r |cffa335eeRevelations of Y'Shaarj|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Trinkets:|r

   |cff66ccff»|r |cffa335eePurified Bindings of Immerseus|r |cffff8000[572 -> 588]|r — #1 BiS trinket by far; grab any version ASAP and upgrade it (Immerseus).
   |cff66ccff»|r |cffa335eeKardris' Toxic Totem|r |cffff8000[572 -> 588]|r — #2 BiS trinket (Dark Shamans).


• |cffffd100Weapons (Item Level First — 1H + Off-Hand vs. 2H Staff):|r

   |cff66ccff»|r |cffa335eeRik'kal's Bloody Scalpel|r |cffff8000[572 -> 588]|r — #1 Warforged 1H Dagger (Paragons).
   |cff66ccff»|r |cffa335eeJuggernaut's Power Core|r |cffff8000[572 -> 588]|r — top Warforged Off-Hand (Iron Juggernaut).
   |cff66ccff»|r |cffa335eeRevelations of Y'Shaarj|r |cffff8000[572 -> 588]|r — strong Warforged Off-Hand alternative (Garrosh).
   |cff66ccff»|r |cffa335eeGaze of Arrogance|r |cffff8000[572 -> 588]|r — top Warforged 2H Staff (Sha of Pride).
   |cff66ccff»|r |cffa335eeHellscream's War Staff|r |cffff8000[582 Heroic Heirloom]|r — top 2H Heirloom Staff (Garrosh).
• |cffffd100Set Bonuses & Gearing:|r Tier 16 4P is very strong, while Tier 16 2P is weak — hold off equipping set pieces over stronger non-sets until you have all 4 pieces (drop T15 whenever you get higher ilvl gear). With all 5 T16 pieces at equal ilvl, swap the legs to:

   |cff66ccff»|r |cffa335eeLeggings of Furious Flame|r |cffff8000[572 -> 588]|r — best off-set piece of equal or higher ilvl (Iron Juggernaut).]=],
}

TG.TwinStarGuides["WARRIOR_Arms"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cffff4444Strength|r > |cff00ff88Hit (7.50% / 2,550)|r = |cff00ff88Expertise (7.50% / 2,550)|r > |cffccccccCritical Strike|r > |cffcc88ffMastery (Strikes of Opportunity)|r > |cffff9933Haste|r
• |cff66ccffWhy Critical Strike #1 Secondary Stat?|r Every Critical Strike with |cff66ccffMortal Strike|r or |cff66ccffColossus Smash|r triggers |cffcc88ffEnrage|r (+10% physical damage + +10 Rage!), and |cffa335eeThok's Tail Tip|r amplifies Critical Strike damage directly — making Crit king for both single-target and Sweeping Strikes cleave!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Haste (and excess Mastery) into Hit (7.50% / 2,550 rating; 2,210 Draenei) and Expertise (7.50% / 2,550 rating; 2,210 Orc with Axe or Human with Sword/Mace), then stack Critical Strike -> Mastery!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Capacitive Primal Diamond (Legendary DPS) / Reverberating Primal Diamond
• |cffff4444Red:|r Inscribed Vermilion Onyx (+80 Str / +160 Crit) or Bold Primordial Ruby (+160 Str)
• |cffffd100Yellow:|r Smooth Sun's Radiance (+320 Crit) or Inscribed Vermilion Onyx (+80 Str / +160 Crit)
• |cff4488ffBlue:|r Piercing Wild Jade (+160 Crit / +160 Hit) or Etched Imperial Amethyst (+80 Str / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Tiger Fang | Cloak: +180 Crit | Chest: +80 Stats | Bracers: +180 Str | Gloves: +170 Str | Legs: Angerhide Leg Armor | Boots: Pandaren's Step (+140 Mastery + Run Speed) | 2H Weapon: Dancing Steel
• |cff00ff88Consumables:|r Flask of Winter's Bite (+1,000 Str) | Black Pepper Ribs and Shrimp (+300 Str) | Potion of Mogu Power (+4,000 Str)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Str every 1m — aligns perfectly with every 1m Bloodbath + Recklessness / Colossus Smash window!) + |cffffd100Blacksmithing|r (+2 sockets = +640 Crit)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Orc|r (Blood Fury +4,514 AP + +1% Axe Expertise w/ Xal'atoh — #1 Arms DPS!) / |cff00ff88Troll|r (Berserking +20% Haste) | Alliance: |cff00ff88Worgen|r (+1% Crit) / |cff00ff88Human|r (+1% Sword/Mace Exp)]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffDouble Time|r [2 Charge charges — #1 raid mobility & Rage generation!] or |cff66ccffJuggernaut|r (12s Charge CD).
• |cffffd100T30:|r |cff66ccffEnraged Regeneration|r [Instant 10% HP + 10% over 5s (doubled while Enraged!) — #1 raid survival!] or |cff66ccffImpending Victory|r (30s CD 20% heal).
• |cffffd100T45:|r |cff66ccffDisrupting Shout|r [40s CD AoE interrupt — huge utility on SoO casters!] or |cff66ccffStaggering Shout|r / |cff66ccffPiercing Howl|r.
• |cffffd100T60:|r |cff66ccffDragon Roar|r [Ignores 100% of armor + guaranteed Crit on 1m CD — #1 single-target!] or |cff66ccffBladestorm|r [1m CD (~41s w/ Evil Eye!) — #1 on 2+ target AoE!].
• |cffffd100T75:|r |cff66ccffVigilance|r [30% DR on a tank/ally for 12s + resets Taunt CD — #1 raid utility!] or |cff66ccffSafeguard|r (20% DR + breaks roots).
• |cffffd100T90:|r |cff66ccffBloodbath|r [+30% bleed damage on all special attacks for 12s on 1m CD — aligns with Synapse Springs & Dragon Roar!] or |cff66ccffStorm Bolt|r (strong ST).

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Unending Rage|r (Increases maximum Rage from 100 to 120 — lets you pool extra Rage before Colossus Smash!)
• |cff66ccffGlyph of Death From Above|r (Reduces Heroic Leap cooldown by 15s to 30s — massive raid mobility & free off-GCD AoE damage!)
• |cff66ccffGlyph of Sweeping Strikes|r (Grants 1 Rage every time Sweeping Strikes hits a secondary target — infinite Rage on 2+ target cleave!)
• |cff66ccffGlyph of Rude Interruption|r (+6% damage for 20s after a successful Pummel interrupt — #1 DPS glyph on caster fights!)
• |cff00ff88Situational / Minor Glyphs:|r |cff66ccffGlyph of Colossus Smash|r (applies Sunder Armor) | Minor: |cff66ccffGlyph of Intimidating Shout|r & |cff66ccffGlyph of the Subtle Defender|r.]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (T-3s -> 0s — Shattering Throw + Bloodbath Burst)|r
1. |cff888888T-3s:|r |cff66ccffBattle Stance|r -> |cff66ccffBattle Shout|r (or Commanding Shout) + |cff00ff88Potion of Mogu Power|r (+4,000 Str) -> pre-cast |cff66ccffShattering Throw|r at T-1.5s!
2. |cff00ff88Pull (0s):|r |cff66ccffCharge|r -> |cff66ccffMortal Strike|r -> |cff66ccffDragon Roar|r + |cff66ccffBloodbath|r + |cff66ccffSkull Banner|r + |cff66ccffSynapse Springs|r + |cff66ccffBlood Fury|r -> |cff66ccffColossus Smash|r + |cff66ccffRecklessness|r -> spam |cff66ccffSlam|r & |cff66ccffMortal Strike|r!

|cffffd100SINGLE-TARGET ROTATION (Colossus Smash Pooling!)|r
|cffffd1001.|r Cast |cff66ccffColossus Smash|r whenever the 6.5s debuff is NOT up (resets on |cffcc88ffSudden Death|r procs — pool 70–80 Rage beforehand, and use |cff66ccffBerserker Rage|r only if neither MS nor CS procced Enrage!).
|cffffd1002.|r Cast |cff66ccffMortal Strike|r immediately on cooldown (6s CD — applies |cffcc88ffDeep Wounds|r + grants 2 stacks of |cffcc88ffTaste for Blood|r!).
|cffffd1003.|r |cff00ff88Execute Phase (<20% HP):|r Inside |cff66ccffColossus Smash|r, cast |cff66ccffMortal Strike|r -> spam |cff66ccffExecute|r; outside CS, cast MS -> |cff66ccffExecute|r (>80 Rage) -> free |cff66ccffOverpower|r (10s free buff after Execute!).
|cffffd1004.|r Above 20% HP: inside CS, cast MS -> spam |cff66ccffSlam|r (+ |cff66ccffHeroic Strike|r >80 Rage; w/ 2pc T16 prioritize Overpower at >3 TfB stacks unless Recklessness is up); outside CS, spend |cffcc88ffTaste for Blood|r on |cff66ccffOverpower|r and dump >80 Rage with |cff66ccffSlam|r!]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (Sweeping Strikes + Slam / Bladestorm King!)|r

|cffffd1001.|r |cff00ff882 Targets (Sweeping Strikes Cleave — Unbeatable in MoP!):|r Keep |cff66ccffSweeping Strikes|r at 100% uptime (10s CD, 10s duration — duplicates 50% of all single-target attacks onto a 2nd target + generates infinite Rage w/ Glyph!) -> alternate |cff66ccffMortal Strike|r on both targets (or |cff66ccffThunder Clap|r every 15s) to maintain |cffcc88ffDeep Wounds|r on both!
|cffffd1002.|r |cff00ff883+ Stacked Targets (Heavy AoE + Deep Wounds Snapshotting):|r Keep |cff66ccffSweeping Strikes|r up -> cast |cff66ccffThunder Clap|r every 15s (snapshots Attack Power & |cff66ccffSkull Banner|r / trinket procs into |cffcc88ffDeep Wounds|r on EVERY enemy!) -> pop |cff66ccffBloodbath|r + |cff66ccffBladestorm|r -> spam |cff66ccffSlam|r (cleaves 35% AoE to all targets within 2 yds during Sweeping Strikes!) & |cff66ccffWhirlwind|r!]=],
[5] = [=[|cffffd100COOLDOWNS, EVIL EYE SYNC & RAID UTILITY|r
• |cffffd100Recklessness + Skull Banner (Evil Eye of Galakras Sync):|r With |cffa335eeEvil Eye of Galakras|r (548+ 2/2), |cff66ccffRecklessness|r drops to ~2m CD — pop it on pull (0:00), solo at 2:00, and sync again with |cff66ccffSkull Banner|r (3m CD — +20% raid Crit damage!) at 4:00!
• |cffffd100Bloodbath + Dragon Roar / Bladestorm (1m CD — ~41s w/ Evil Eye!):|r Align |cff66ccffBloodbath|r + |cff66ccffSynapse Springs|r on every cycle (use Dragon Roar right before or after Colossus Smash, never inside it since Dragon Roar already ignores 100% armor!).
• |cffffd100Raid Utility & Survival:|r |cff66ccffRallying Cry|r (+20% raid max HP for 10s), |cff66ccffDemoralizing Banner|r (-10% boss damage), |cff66ccffVigilance|r (30% tank DR), |cff66ccffDie by the Sword|r (100% Parry + 20% DR for 8s), |cff66ccffShattering Throw|r (-20% boss armor), & |cff66ccffBerserker Stance|r (during heavy raid AoE damage).

|cffffd100USEFUL ARMS MACROS (MoP 5.4.8)|r
|cffffd100RECOMMENDED ARMS WARRIOR MACROS|r

• |cffffd1001. Bloodbath + Synapse Springs:|r
|cff66ccff#showtooltip Bloodbath|r
|cff66ccff/cast Bloodbath|r
|cff66ccff/use 10|r
|cffccccccLines up 1-minute Bloodbath and Engineering Synapse Springs together.|r

• |cffffd1002. Bladestorm Toggle:|r
|cff66ccff#showtooltip Bladestorm|r
|cff66ccff/cancelaura Bladestorm|r
|cff66ccff/cast Bladestorm|r
|cffccccccPress once to start Bladestorm, press again to cancel early when Colossus Smash comes off CD.|r

• |cffffd1003. Mouseover Vigilance / Safeguard:|r
|cff66ccff#showtooltip Vigilance|r
|cff66ccff/cast [@mouseover,help,nodead][@target,help,nodead] Vigilance|r
|cffccccccPlaces instant 30% damage reduction on a tank or ally on mouseover.|r

• |cffffd1004. Spammable Heroic Leap:|r
|cff66ccff#showtooltip Heroic Leap|r
|cff66ccff/cast !Heroic Leap|r
|cffccccccKeeps the targeting reticle active even if you spam the keybind.|r
]=],
[6] = [=[|cffffd100BIS GEAR LIST — ARMS WARRIOR (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHelmet of the Prehistoric Marauder|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeMalkorok's Tainted Dog Tags|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Shoulders:|r |cffa335eeTusks of Mannoroth|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Cloak:|r |cffff8000Gong-Lu, Strength of Xuen|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeBreastplate of Shamanic Mirrors|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Wrists:|r |cffa335eeBracers of Blind Hatred|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Norushen)|r
• |cffffd100Hands:|r |cffa335eeGauntlets of the Prehistoric Marauder|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeDemolisher's Reinforced Belt|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Legs:|r |cffa335eeLegplates of Willful Doom|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Feet:|r |cffa335eeGreaves of Sublime Superiority|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Ring 1:|r |cffa335eeBloodclaw Band|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Ring 2:|r |cffa335eeSeal of the Forgotten Kings|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Trinket 1:|r |cffa335eeThok's Tail Tip|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Thok)|r
• |cffffd100Trinket 2:|r |cffa335eeEvil Eye of Galakras|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Weapon:|r |cffa335eeXal'atoh, Desecrated Image of Gorehowl|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Trinkets & Weapon:|r

   |cff66ccff»|r |cffa335eeEvil Eye of Galakras|r |cffff8000[572 -> 588]|r — #1 BiS trinket (Galakras).
   |cff66ccff»|r |cffa335eeThok's Tail Tip|r |cffff8000[566 -> 582]|r — #2 BiS trinket (Thok).
   |cff66ccff»|r |cffa335eeXal'atoh, Desecrated Image of Gorehowl|r |cffff8000[566 -> 582]|r — #1 BiS 2H weapon for Arms Warrior (Garrosh).

• |cffffd100Set Bonuses & Gearing:|r Tier 16 2P vastly beats Tier 15 4P — break T15 4P immediately even for T16 Flex/LFR. Use T16 4P on single-target; stick to T16 2P on AoE. Prioritise Tier pieces over higher ilvl non-sets (best off-set: Legplates of Willful Doom).]=],
}

TG.TwinStarGuides["WARRIOR_Fury"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff00ff88Hit (7.50% / 2,550)|r = |cff00ff88Expertise (7.50% / 2,550)|r > |cffccccccCritical Strike|r > |cffcc88ffMastery|r > |cffff4444Strength|r |cffaaaaaa(w/ Thok's Tail Tip; Str > Crit before)|r > |cffff9933Haste|r
• |cff66ccffWhy Critical Strike #1 Secondary Stat?|r |cff66ccffBloodthirst|r has DOUBLE your normal Critical Strike chance — every Bloodthirst crit triggers |cffcc88ffEnrage|r (+10% physical damage + +10 Rage + activates Mastery: Unshackled Fury!) AND grants a charge of |cffcc88ffRaging Blow|r! High Crit (40%+ unbuffed in 572 WF gear!) gives near-100% Enrage uptime!
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge Haste (and excess Mastery) into Hit (7.50% / 2,550 rating; 2,210 Draenei) and Expertise (7.50% / 2,550 rating; 2,210 Orc with Axe or Human with Sword/Mace), then stack Critical Strike -> Mastery!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Capacitive Primal Diamond (Legendary DPS) / Reverberating Primal Diamond
• |cffff4444Red:|r Inscribed Vermilion Onyx (+80 Str / +160 Crit) or Bold Primordial Ruby (+160 Str)
• |cffffd100Yellow:|r Smooth Sun's Radiance (+320 Crit) or Inscribed Vermilion Onyx (+80 Str / +160 Crit)
• |cff4488ffBlue:|r Piercing Wild Jade (+160 Crit / +160 Hit) or Etched Imperial Amethyst (+80 Str / +160 Hit)

• |cff66ccffEnchants:|r Shoulders: Greater Tiger Fang | Cloak: +180 Crit | Chest: +80 Stats | Bracers: +180 Str | Gloves: +170 Str | Legs: Angerhide Leg Armor | Boots: Pandaren's Step (+140 Mastery + Run Speed) | Weapons (Titan's Grip 2x 2H): 2x Dancing Steel (or 2x Windsong at 570+ ilvl w/ Thok's Tail Tip!)
• |cff00ff88Consumables:|r Flask of Winter's Bite (+1,000 Str) | Black Pepper Ribs and Shrimp (+300 Str) | Potion of Mogu Power (+4,000 Str)

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Engineering|r (Synapse Springs +1,920 Str every 1m — aligns perfectly with every 1m Bloodbath + Recklessness / Colossus Smash burst!) + |cffffd100Blacksmithing|r (+2 sockets = +640 Crit)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Orc|r (Blood Fury +4,514 AP + +1% Axe Expertise w/ Xal'atoh — #1 Fury DPS!) / |cff00ff88Troll|r (Berserking +20% Haste) | Alliance: |cff00ff88Worgen|r (+1% Crit — #1 Alliance Fury!) / |cff00ff88Human|r (+1% Sword/Mace Exp)]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffDouble Time|r [2 Charge charges — #1 raid mobility & Rage generation!] or |cff66ccffJuggernaut|r (12s Charge CD).
• |cffffd100T30:|r |cff66ccffEnraged Regeneration|r [Instant 10% HP + 10% over 5s (doubled while Enraged!) — #1 raid survival!] or |cff66ccffImpending Victory|r (30s CD 20% heal).
• |cffffd100T45:|r |cff66ccffDisrupting Shout|r [40s CD AoE interrupt — huge utility on SoO casters!] or |cff66ccffStaggering Shout|r / |cff66ccffPiercing Howl|r.
• |cffffd100T60:|r |cff66ccffBladestorm|r [1m CD (~41s w/ Evil Eye!) — #1 BOTH single-target and AoE for Titan's Grip!] or |cff66ccffDragon Roar|r (#1 for Single-Minded Fury 2x 1H).
• |cffffd100T75:|r |cff66ccffVigilance|r [30% DR on a tank/ally for 12s + resets Taunt CD — #1 raid utility!] or |cff66ccffSafeguard|r (20% DR + breaks roots).
• |cffffd100T90:|r |cff66ccffStorm Bolt|r [500% weapon dmg inside every Colossus Smash (~21.5s CD w/ Evil Eye!) — #1 Titan's Grip boss DPS!] or |cff66ccffBloodbath|r (take if Storm Bolt hits stunnable adds or for SMF).

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Unending Rage|r (Increases maximum Rage from 100 to 120 — mandatory for pooling 90+ Rage before Colossus Smash!)
• |cff66ccffGlyph of Death From Above|r (Reduces Heroic Leap cooldown by 15s to 30s — massive raid mobility & free off-GCD AoE damage!)
• |cff66ccffGlyph of Raging Wind|r (+10% next Whirlwind damage after Raging Blow — small ST gain for TG + strong AoE!) or |cff66ccffGlyph of Whirlwind|r (+4 yd radius)
• |cff66ccffGlyph of Rude Interruption|r (+6% damage for 20s after Pummel) | Minor: |cff66ccffGlyph of Intimidating Shout|r & |cff66ccffGlyph of the Subtle Defender|r.]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (T-3s -> 0s — Shattering Throw + Storm Bolt CS!)|r
1. |cff888888T-3s:|r |cff66ccffBattle Stance|r -> |cff66ccffBattle Shout|r + |cff00ff88Potion of Mogu Power|r (+4,000 Str) -> pre-cast |cff66ccffShattering Throw|r at T-1.5s!
2. |cff00ff88Pull (0s):|r |cff66ccffCharge|r -> |cff66ccffBloodthirst|r (if 2pc T16; else 2x BT) -> |cff66ccffSkull Banner|r + |cff66ccffSynapse Springs|r + |cff66ccffBlood Fury|r (use |cff66ccffBerserker Rage|r if BT didn't crit!) -> |cff66ccffColossus Smash|r + |cff66ccffRecklessness|r + |cff66ccffHeroic Strike|r -> |cff66ccffStorm Bolt|r + |cff66ccffHeroic Strike|r -> |cff66ccffRaging Blow|r / |cff66ccffBloodthirst|r + |cff66ccffHeroic Strike|r!

|cffffd100SINGLE-TARGET ROTATION (Colossus Smash Pooling & Storm Bolt!)|r
|cffffd1001.|r Cast |cff66ccffBloodthirst|r on cooldown (4.5s CD — primary Rage + Enrage + Raging Blow generator!).
|cffffd1002.|r Pool 80+ Rage (60+ w/ 2pc T16!), 1–2 |cffcc88ffRaging Blow|r charges, & Enrage BEFORE casting |cff66ccffColossus Smash|r (20s CD — 6.5s of 100% Armor Ignore).
|cffffd1003.|r |cff00ff88Inside Colossus Smash:|r Cast |cff66ccffStorm Bolt|r as your 1st GCD (delay CS 1 GCD if needed to sync!) -> spam off-GCD |cff66ccffHeroic Strike|r + |cff66ccffRaging Blow|r (at 2 charges) -> |cff66ccffBloodthirst|r -> |cff66ccffRaging Blow|r (below 20% HP spam |cff66ccffExecute|r, only using BT if <30 Rage!).
|cffffd1004.|r |cff00ff88Outside CS:|r Spend |cffcc88ffBloodsurge|r (3x free 1s-GCD |cff66ccffWild Strike|r), |cff66ccffRaging Blow|r only at 2 charges, dump >105 Rage w/ |cff66ccffWild Strike|r / |cff66ccffHeroic Strike|r, & weave |cff66ccffBladestorm|r between BTs (cancel on 4th–5th tick via macro so BT isn't delayed!).]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE ROTATION (Meat Cleaver + Whirlwind Scaling!)|r

|cffffd1001.|r |cff00ff882–3 Targets (Two/Three-Target Cleave):|r Run single-target priority, replacing non-Bloodsurge |cff66ccffWild Strike|r with |cff66ccffWhirlwind|r (stacks |cffcc88ffMeat Cleaver|r so |cff66ccffRaging Blow|r hits 2–3 targets for full 100% damage!) and replacing |cff66ccffHeroic Strike|r with |cff66ccffCleave|r!
|cffffd1002.|r |cff00ff884–7 Stacked Targets (Heavy AoE):|r |cff66ccffHeroic Leap|r in -> pop |cff66ccffBladestorm|r -> cycle |cff66ccffBloodthirst|r -> 3x |cff66ccffWhirlwind|r -> |cff66ccffRaging Blow|r (with 2pc T16, weave |cff66ccffColossus Smash|r for +5 Rage per hit!).
|cffffd1003.|r |cff00ff888+ Stacked Targets (Massive AoE):|r Cast |cff66ccffBloodthirst|r only to maintain Enrage -> spam |cff66ccffWhirlwind|r + |cff66ccffColossus Smash|r -> spend 3 stacks of |cffcc88ffMeat Cleaver|r on |cff66ccffRaging Blow|r!]=],
[5] = [=[|cffffd100COOLDOWNS, EVIL EYE SYNC & RAID UTILITY|r
• |cffffd100Recklessness + Skull Banner (Evil Eye of Galakras Sync):|r With |cffa335eeEvil Eye of Galakras|r (548+ 2/2), |cff66ccffRecklessness|r drops to ~2m CD — pop it on pull (0:00), solo at 2:00, and sync again with |cff66ccffSkull Banner|r (3m CD — +20% raid Crit damage!) at 4:00!
• |cffffd100Berserker Rage (30s CD):|r Never waste Berserker Rage when already Enraged — save it specifically for |cff66ccffColossus Smash|r windows whenever |cff66ccffBloodthirst|r fails to crit so Mastery: Unshackled Fury (+40%+ Raging Blow/Execute damage) is ALWAYS active inside CS!
• |cffffd100Raid Utility & Stances:|r |cff66ccffRallying Cry|r (+20% raid max HP for 10s), |cff66ccffDemoralizing Banner|r (-10% boss damage), |cff66ccffVigilance|r (30% tank DR), |cff66ccffDie by the Sword|r (100% Parry + 20% DR), |cff66ccffShattering Throw|r (-20% boss armor), & |cff66ccffBerserker Stance|r (when taking >=3–4% HP/s raid damage).

|cffffd100USEFUL FURY MACROS (MoP 5.4.8)|r
|cffffd100RECOMMENDED FURY WARRIOR MACROS|r

• |cffffd1001. Bladestorm Toggle (Cancel for Bloodthirst):|r
|cff66ccff#showtooltip Bladestorm|r
|cff66ccff/cancelaura Bladestorm|r
|cff66ccff/cast Bladestorm|r
|cffccccccUsed as single-target filler between Bloodthirsts — press again on the 4th–5th tick to cancel without delaying BT.|r

• |cffffd1002. Emergency Defensive Stance + Die by the Sword:|r
|cff66ccff#showtooltip Die by the Sword|r
|cff66ccff/cast Defensive Stance|r
|cff66ccff/cast Die by the Sword|r
|cffccccccCombines 25% Defensive Stance DR with 100% parry to survive lethal mechanics.|r

• |cffffd1003. Mouseover Vigilance:|r
|cff66ccff#showtooltip Vigilance|r
|cff66ccff/cast [@mouseover,help,nodead][@target,help,nodead] Vigilance|r
|cffccccccInstant 30% external DR on mouseover.|r

• |cffffd1004. Spammable Heroic Leap:|r
|cff66ccff#showtooltip Heroic Leap|r
|cff66ccff/cast !Heroic Leap|r
|cffccccccKeeps the targeting reticle active even if you spam the keybind.|r
]=],
[6] = [=[|cffffd100BIS GEAR LIST — FURY WARRIOR (5.4.8)|r
• |cffffd100Head:|r |cffa335eeHelmet of the Prehistoric Marauder|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Thok)|r
• |cffffd100Neck:|r |cffa335eeMalkorok's Tainted Dog Tags|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Shoulders:|r |cffa335eeTusks of Mannoroth|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Cloak:|r |cffff8000Gong-Lu, Strength of Xuen|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeBreastplate of Shamanic Mirrors|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Wrists:|r |cffa335eeBracers of Blind Hatred|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Norushen)|r
• |cffffd100Hands:|r |cffa335eeGauntlets of the Prehistoric Marauder|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeAshen Wall Girdle|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Legs:|r |cffa335eeLegplates of Willful Doom|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Feet:|r |cffa335eeGreaves of Sublime Superiority|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Sha of Pride)|r
• |cffffd100Ring 1:|r |cffa335eeBloodclaw Band|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Ring 2:|r |cffa335eeDevilfang Band|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Thok)|r
• |cffffd100Trinket 1:|r |cffa335eeEvil Eye of Galakras|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Trinket 2:|r |cffa335eeThok's Tail Tip|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Thok)|r
• |cffffd100Main Hand:|r |cffa335eeXal'atoh, Desecrated Image of Gorehowl|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Off-Hand:|r |cffa335eeXal'atoh, Desecrated Image of Gorehowl|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Trinkets:|r

   |cff66ccff»|r |cffa335eeEvil Eye of Galakras|r |cffff8000[572 -> 588]|r — #1 BiS trinket (Galakras).
   |cff66ccff»|r |cffa335eeThok's Tail Tip|r |cffff8000[566 -> 582]|r — #2 BiS trinket (Thok).

• |cffffd100Top Weapons:|r

   |cff66ccff»|r |cffa335eeXal'atoh, Desecrated Image of Gorehowl|r |cffff8000[566 -> 582]|r — #1 BiS 2H weapon (2x for Titan's Grip) (Garrosh).
   |cff66ccff»|r |cffa335eeMalkorok's Skullcleaver|r |cffff8000[572 -> 588]|r — #1 BiS 1H weapon (2x for Single-Minded Fury) (Malkorok).

• |cffffd100Set Bonuses & Off-Set Pieces:|r Tier 16 2P (Head + Hands) vastly beats Tier 15 4P — break T15 4P ASAP even for Flex/LFR. Skip T16 4P once you get equal ilvl well-itemised off-sets:

   |cff66ccff»|r |cffa335eeLegplates of Willful Doom|r |cffff8000[572 -> 588]|r — best off-set Legs (Malkorok).
   |cff66ccff»|r |cffa335eeDarkfallen Shoulderplates|r |cffff8000[572 -> 588]|r — best off-set Shoulders (Fallen Protectors).
   |cff66ccff»|r |cffa335eeBreastplate of Shamanic Mirrors|r |cffff8000[572 -> 588]|r — best off-set Chest (Dark Shamans).]=],
}

TG.TwinStarGuides["WARRIOR_Protection"] = {
[1] = [=[|cffffd100STAT PRIORITY (MoP 5.4.8 — TwinStar Helios SoO)|r

|cff00ff88Hit (7.50% / 2,550)|r = |cff00ff88Expertise (15.00% / 5,100 Hard Cap)|r > |cffff4444Parry = Dodge (Avoidance Build)|r OR |cffccccccCrit (DPS/Rage Build)|r > |cffcc88ffMastery|r > |cff66ccffStamina|r
• |cff66ccffTwo Viable 5.4.8 Tank Builds:|r (1) |cff00ff88Avoidance Build:|r Keep Parry & Dodge RATING equal to balance diminishing returns while |cffcc88ffRiposte|r converts 75% of avoidance into Crit! (2) |cff66ccffCrit Build:|r Stack Crit directly after Hit/Exp caps for maximum Shield Block/Barrier Rage & DPS.
• |cff00ff88Reforging Rule (MoP 5.4.8):|r Reforge excess Mastery/Haste into Hit (7.50% / 2,550; 2,210 Draenei) and Expertise (15.00% / 5,100; 4,760 Orc w/ Axe, Human w/ Sword/Mace, Dwarf w/ Mace, Gnome w/ Sword), then balance Parry = Dodge -> Mastery!

|cffffd100GEMS, ENCHANTS & CONSUMABLES|r
• |cffcc88ffMeta:|r Indomitable Primal Diamond (Legendary Tank — 20% physical DR proc!) / Austere Primal Diamond
• |cffff4444Red:|r Stalwart Vermilion Onyx (+160 Parry / +160 Dodge) or Resolute Vermilion Onyx (+160 Exp / +160 Dodge) or Crafty Vermilion Onyx (+160 Exp / +160 Crit — Crit build)
• |cffffd100Yellow:|r Stalwart Vermilion Onyx (+160 Parry / +160 Dodge) or Smooth Sun's Radiance (+320 Crit — Crit build) or Fractured Sun's Radiance (+320 Mastery)
• |cff4488ffBlue:|r Defender's Imperial Amethyst (+160 Parry / +120 Stam) or Accurate Imperial Amethyst (+160 Exp / +160 Hit) or Solid River's Heart (+240 Stam)

• |cff66ccffEnchants:|r Shoulders: Greater Ox Horn | Cloak: Greater Protection (+200 Dodge) | Chest: Superior Stamina (+300 Stam) | Bracers: Major Dodge (+170 Dodge) | Gloves: Sha Armor Kit (+150 Stam) or Superior Expertise (+170 Exp) | Legs: Ironscale Leg Armor | Boots: Pandaren's Step | Weapon: River's Song (or Dancing Steel / Colossus) | Shield: +170 Parry
• |cff00ff88Consumables:|r Flask of the Earth (+1,500 Stam) or Winter's Bite (+1,000 Str) | Chun Tian Spring Rolls (+450 Stam) | Potion of the Mountains (+4,000 Armor) or Mogu Power (+4,000 Str)

|cffffd100TANK GEMMING STRATEGY — WHY & WHEN TO SWAP|r
• |cff66ccffWhy Two Setups?|r In MoP 5.4.8, |cff66ccffRiposte|r converts 75% of your Parry + Dodge into Crit, turning defensive avoidance into massive Revenge & Shield Slam crits:
• |cffff993325HC Progression (Tank Survival):|r Stack Mastery + Stamina/Parry gems for reliable Critical Block and Shield Barrier mitigation.
• |cff00ff8810HC / Farm (Tank DPS):|r Stack Parry/Dodge gems (maximizing |cff66ccffRiposte|r Crit) + Crit for top-tier Vengeance DPS.

|cffffd100BIS PROFESSIONS & RACIALS|r
• |cff66ccffTop Professions:|r |cffffd100Blacksmithing|r (+2 sockets = +640 Mastery or +480 Stam) + |cffffd100Engineering|r (Phase Fingers +2,880 Dodge every 1m + Synapse Springs +1,920 Str!) or |cffffd100Leatherworking|r (+750 Stamina bracer enchant)
• |cff66ccffBest Racials:|r Horde: |cff00ff88Tauren|r (+5% Base Health + War Stomp) / |cff00ff88Orc|r (+1% Axe Exp + Blood Fury) | Alliance: |cff00ff88Night Elf|r (+2% Dodge — #1 Alliance Tank!) / |cff00ff88Dwarf|r (Stoneform -10% damage + bleed dispel)
• |cffffd10025HC Progression vs 10HC Farm:|r |cffff993325HC Prog:|r Stack Mastery + Stamina/Parry gems for reliable Shield Block/Barrier mitigation. |cff00ff8810HC Farm:|r Stack Riposte Parry/Dodge gems + Crit for massive Revenge & Shield Slam DPS.
]=],
[2] = [=[|cffffd100RECOMMENDED TALENTS (MoP 5.4.8 — Tier 15 – Tier 90)|r
• |cffffd100T15:|r |cff66ccffDouble Time|r [2 Charge charges — #1 boss positioning & add pickup!] or |cff66ccffWarbringer|r (4s root + 50% slow).
• |cffffd100T30:|r |cff66ccffEnraged Regeneration|r [Instant 10% HP + 10% over 5s (doubled w/ Berserker Rage!) — #1 tank survival!] or |cff66ccffSecond Wind|r (passive <35% HP).
• |cffffd100T45:|r |cff66ccffDisrupting Shout|r [40s CD AoE interrupt — #1 utility on SoO casters!] or |cff66ccffPiercing Howl|r / |cff66ccffStaggering Shout|r (add kiting).
• |cffffd100T60:|r |cff66ccffDragon Roar|r [100% armor ignore + guaranteed Crit on 1m CD — #1 ST Vengeance DPS!] | |cff66ccffShockwave|r (20s CD AoE stun on 3+ adds) | |cff66ccffBladestorm|r.
• |cffffd100T75:|r |cff66ccffVigilance|r [30% DR on your co-tank for 12s + resets Taunt CD — #1 raid tank utility!] or |cff66ccffSafeguard|r (20% DR + Intercept).
• |cffffd100T90:|r |cff66ccffBloodbath|r [+30% bleed damage for 12s on 1m CD — #1 Vengeance DPS!] | |cff66ccffAvatar|r (+20% dmg + root break) | |cff66ccffStorm Bolt|r (30s CD stun).

|cffffd100MAJOR & MINOR GLYPHS|r
• |cff66ccffGlyph of Heavy Repercussions|r (+50% Shield Slam damage while Shield Block is active — mandatory DPS & threat boost!)
• |cff66ccffGlyph of Hold the Line|r (+50% next Revenge damage after a successful Parry — huge Riposte synergy!)
• |cff66ccffGlyph of Incite|r (Demoralizing Shout makes your next 3 Heroic Strike or Cleave casts FREE — #1 Rage-free DPS glyph!)
• |cff66ccffGlyph of Unending Rage|r (120 max Rage) | |cff66ccffGlyph of Death From Above|r (-15s Heroic Leap CD) | |cff66ccffGlyph of Shield Wall|r (60% DR, +2m CD) | Minor: |cff66ccffGlyph of Intimidating Shout|r.]=],
[3] = [=[|cffffd100PRE-PULL & OPENER (T-3s -> 0s — Instant Shield Block!)|r
1. |cff888888T-3s:|r Activate |cff66ccffDefensive Stance|r -> cast |cff66ccffCommanding Shout|r (or Battle Shout) + |cff00ff88Potion of the Mountains|r (+4,000 Armor) -> |cff66ccffBerserker Rage|r at T-2s!
2. |cff00ff88Pull (0s):|r |cff66ccffCharge|r -> immediately press |cff66ccffShield Block|r -> |cff66ccffShield Slam|r (+50% dmg w/ Heavy Repercussions!) -> |cff66ccffRevenge|r -> |cff66ccffDemoralizing Shout|r (-20% boss dmg + 3 free Heroic Strikes w/ Glyph of Incite!) -> 3x |cff66ccffDevastate|r (Weakened Armor)!

|cffffd100TANK ROTATION & ACTIVE MITIGATION (Shield Block vs. Shield Barrier)|r
|cffffd1001.|r |cff00ff88Shield Block (60 Rage — 2 Charges):|r Blocks 100% of melee attacks (30% or 60% Critical Block) for 6s; back-to-back uses ADD durations together (e.g. 3s + 6s = 9s) — never cap at 2 charges on melee bosses!
|cffffd1002.|r |cff00ff88Shield Barrier (20–60 Rage — Off-GCD):|r Absorbs ALL damage types (magic, bleeds, unblockable hits) scaling with Vengeance Attack Power — use on magic/bleed hits or when >80 Rage with Shield Block up.
|cffffd1003.|r Cast |cff66ccffShield Slam|r immediately on cooldown (generates 20 Rage — resets on |cffcc88ffSword and Board|r procs; crits trigger |cffcc88ffUltimatum|r for a FREE 100%-crit Heroic Strike/Cleave!).
|cffffd1004.|r Cast |cff66ccffRevenge|r on cooldown (20 Rage + 3-target cleave; delay 1 GCD if at 120 Rage cap).
|cffffd1005.|r Maintain |cff66ccffSunder Armor|r (3x Devastate) + |cff66ccffWeakened Blows|r (Thunder Clap every 30s) -> filler |cff66ccffDevastate|r (spend free |cffcc88ffUltimatum|r / |cffcc88ffIncite|r procs on |cff66ccffHeroic Strike|r).]=],
[4] = [=[|cffffd100MULTI-TARGET & AOE TANKING ROTATION (Blood and Thunder + Revenge Cleave)|r

|cffffd1001.|r |cff00ff882–3 Targets (Cleave Tanking):|r Cast |cff66ccffThunder Clap|r on cooldown (spreads |cffcc88ffDeep Wounds|r to all enemies via |cffcc88ffBlood and Thunder|r + applies Weakened Blows!) -> cast |cff66ccffRevenge|r on cooldown (hits 3 targets!) -> |cff66ccffShield Slam|r -> spend free |cffcc88ffUltimatum|r / |cffcc88ffIncite|r procs (or >95 Rage) on |cff66ccffCleave|r!
|cffffd1002.|r |cff00ff884+ Stacked Targets (Heavy Add Waves — Galakras / Spoils / Garrosh):|r |cff66ccffHeroic Leap|r in -> |cff66ccffThunder Clap|r -> pop |cff66ccffBloodbath|r + |cff66ccffDragon Roar|r (or |cff66ccffShockwave|r / |cff66ccffBladestorm|r) -> spam |cff66ccffThunder Clap|r + |cff66ccffRevenge|r + |cff66ccffCleave|r while keeping |cff66ccffShield Block|r active!]=],
[5] = [=[|cffffd100COOLDOWNS, RIPOSTE & RAID UTILITY|r
• |cffffd100Shield Wall (2m CD — ~80s w/ Vial of Living Corruption!):|r 40% ALL damage reduction for 12s (60% DR w/ Glyph) — rotate with |cff66ccffLast Stand|r (+30% max HP for 20s; boosts Enraged Regeneration heal!) on tank-busters.
• |cffffd100Demoralizing Shout (1m CD — ~41s w/ Vial of Living Corruption!):|r -20% boss damage for 10s + grants 3 FREE |cff66ccffHeroic Strike / Cleave|r casts via |cffcc88ffGlyph of Incite|r!
• |cffffd100Skull Banner + Recklessness + Riposte:|r |cff66ccffSkull Banner|r grants +20% raid Crit damage for 10s; when off-tanking (with no tank-swap mechanic), taunt every 20s for 1 parry/dodge to keep |cffcc88ffRiposte|r (+75% avoidance as Crit!) at 100% uptime!
• |cffffd100Raid Utility:|r |cff66ccffRallying Cry|r (+20% raid max HP), |cff66ccffVigilance|r (30% co-tank DR + zero-CD Taunt for 12s), |cff66ccffDemoralizing Banner|r (-10% raid dmg), |cff66ccffDisrupting Shout|r, & |cff66ccffShattering Throw|r.

|cffffd100USEFUL PROTECTION MACROS (MoP 5.4.8)|r
|cffffd100RECOMMENDED PROTECTION WARRIOR MACROS|r

• |cffffd1001. Cancel Hand of Protection & Salvation:|r
|cff66ccff/cancelaura Hand of Protection|r
|cff66ccff/cancelaura Hand of Salvation|r
|cffccccccRemoves Hand of Protection and Salvation immediately so the boss never drops threat onto the raid.|r

• |cffffd1002. Mouseover Taunt:|r
|cff66ccff#showtooltip Taunt|r
|cff66ccff/cast [@mouseover,harm,nodead][@target] Taunt|r
|cffccccccTaunts loose adds on mouseover without losing your primary boss target.|r

• |cffffd1003. Mouseover Vigilance / Safeguard:|r
|cff66ccff#showtooltip Vigilance|r
|cff66ccff/cast [@mouseover,help,nodead][@target,help,nodead] Vigilance|r
|cffccccccInstant 30% external damage reduction on your co-tank on mouseover.|r

• |cffffd1004. Double-Heal Enraged Regeneration:|r
|cff66ccff#showtooltip Enraged Regeneration|r
|cff66ccff/cast Berserker Rage|r
|cff66ccff/cast Enraged Regeneration|r
|cffccccccTriggers Enrage right before Enraged Regeneration to double the self-heal to 40% max HP.|r

• |cffffd1005. Spammable Heroic Leap:|r
|cff66ccff#showtooltip Heroic Leap|r
|cff66ccff/cast !Heroic Leap|r
|cffccccccKeeps the targeting reticle active even if you spam the keybind.|r]=],
[6] = [=[|cffffd100BIS GEAR LIST — PROTECTION WARRIOR (5.4.8)|r
• |cffffd100Head:|r |cffa335eeGreathelm of the Warchief|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Garrosh)|r
• |cffffd100Neck:|r |cffa335eeBlackfuse's Blasting Cord|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Siegecrafter)|r
• |cffffd100Shoulders:|r |cffa335eePauldrons of Violent Eruption|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Cloak:|r |cffff8000Qian-Ying, Fortitude of Niuzao|r |cffff8000[600 -> 616 4/4 Leg]|r |cffaaaaaa(Wrathion)|r
• |cffffd100Chest:|r |cffa335eeEarthbreaker's Steaming Chestplate|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Iron Juggernaut)|r
• |cffffd100Wrists:|r |cffa335eeBlood Rage Bracers|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Malkorok)|r
• |cffffd100Hands:|r |cffa335eeHandguards of the Prehistoric Marauder|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Nazgrim)|r
• |cffffd100Waist:|r |cffa335eeUntarnishable Greatbelt|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Spoils of Pandaria)|r
• |cffffd100Legs:|r |cffa335eeLegguards of the Prehistoric Marauder|r |cffff8000[566 -> 582 4/4 HC]|r |cffaaaaaa(Paragons)|r
• |cffffd100Feet:|r |cffa335eeTreads of Unchained Hate|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Immerseus)|r
• |cffffd100Ring 1:|r |cffa335eeRing of the Iron Tomb|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Ring 2:|r |cffa335eeGalakrond Control Band|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Galakras)|r
• |cffffd100Trinket 1:|r |cffa335eeThok's Tail Tip|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Thok)|r
• |cffffd100Trinket 2:|r |cffa335eeSkeer's Bloodsoaked Talisman|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Paragons)|r
• |cffffd100Main Hand:|r |cffa335eeHaromm's Frozen Crescent|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Dark Shamans)|r
• |cffffd100Off-Hand:|r |cffa335eeShield of Mockery|r |cffff8000[572 -> 588 4/4 WF]|r |cffaaaaaa(Sha of Pride)|r

|cffffd1001. BEST IN SLOT ADVICE|r
• |cffffd100Top Shields (Higher ilvl Always Wins):|r

   |cff66ccff»|r |cffa335eeShield of Mockery|r |cffff8000[566 -> 582]|r — best Avoidance shield (Sha of Pride).
   |cff66ccff»|r |cffa335eeBulwark of the Fallen General|r |cffff8000[572 -> 588]|r — best Critical Strike shield (General Nazgrim).

• |cffffd100Top Main-Hand Weapons:|r

   |cff66ccff»|r |cffa335eeHaromm's Frozen Crescent|r |cffff8000[572 -> 588]|r — best Avoidance weapon for Orcs (Dark Shamans).
   |cff66ccff»|r |cffa335eeEncapsulated Essence of Immerseus|r |cffff8000[572 -> 588]|r — best Avoidance weapon for Humans & other races (Immerseus).
   |cff66ccff»|r |cffa335eeMalkorok's Skullcleaver|r |cffff8000[572 -> 588]|r — best Critical Strike weapon for Orcs (Malkorok).
   |cff66ccff»|r |cffa335eeKil'ruk's Furious Blade|r |cffff8000[566 -> 582]|r — best Critical Strike weapon for Humans (Paragons).

• |cffffd100Top Trinkets:|r

   |cff66ccff»|r |cffa335eeVial of Living Corruption|r |cffff8000[572 -> 588]|r — #1 BiS tank trinket; up to 25% CDR on 6 major CDs (Malkorok).
   |cff66ccff»|r |cffa335eeCurse of Hubris|r |cffff8000[566 -> 582]|r — #2 general choice; on-use Crit for Rage & DPS (Garrosh).
   |cff66ccff»|r |cffa335eeRook's Unlucky Talisman|r |cffff8000[572 -> 588]|r — strong alternative for heavy AoE damage (Fallen Protectors).
   |cff66ccff»|r |cffa335eeThok's Tail Tip|r |cffff8000[566 -> 582]|r — pure DPS option once Stamina is sufficient (Thok).

• |cffffd100Set Bonuses & Off-Set Pieces:|r Drop T15 immediately. T16 2P healing is minor and T16 4P Rage is random — for full BiS drop set bonuses for Warforged pieces (prioritise Tier pieces over non-sets while gearing up):

   |cff66ccff»|r |cffa335eeLegplates of Willful Doom|r |cffff8000[572 -> 588]|r — best off-set piece for Critical Strike build (Malkorok).
   |cff66ccff»|r |cffa335eeEarthbreaker's Steaming Chestplate|r |cffff8000[572 -> 588]|r — best Avoidance off-set Chest (Iron Juggernaut).
   |cff66ccff»|r |cffa335eeShockstriker Gauntlets|r |cffff8000[572 -> 588]|r — best Avoidance off-set Hands (Fallen Protectors).
   |cff66ccff»|r |cffa335eePauldrons of Violent Eruption|r |cffff8000[572 -> 588]|r — best Avoidance off-set Shoulders (Immerseus).

• |cffffd100Offensive / Crit-DPS Tank Setup (WowSims P5):|r

   |cff66ccff»|r |cffa335eeHelm of the Night Watchman|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeTusks of Mannoroth|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeGong-Lu, Strength of Xuen|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeWall-Borer Bracers|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeShockstriker Gauntlets|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeLegplates of Willful Doom|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeGreaves of Sublime Superiority|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.
   |cff66ccff»|r |cffa335eeMalkorok's Skullcleaver|r |cffff8000[572 -> 588 4/4 WF]|r — WowSims P5 alternative swap.]=],
}
local VERIFIED_BASE_IDS = {
    ["xing-ho, breath of yu'lon"] = 102246,
    ["fen-yu, fury of xuen"] = 102248,
    ["gong-lu, strength of xuen"] = 102249,
    ["jina-kang, kindness of chi-ji"] = 102247,
    ["qian-le, courage of niuzao"] = 102245,
    ["qian-ying, fortitude of niuzao"] = 102250,
}

local HEIRLOOM_ID_CANDIDATES = {
    ["hellscream's warbow"] = { 105670 },
    ["hellscream's razor"] = { 105671 },
    ["hellscream's doomblade"] = { 105672 },
    ["hellscream's warmace"] = { 105673 },
    ["hellscream's pig sticker"] = { 105674 },
    ["hellscream's cleaver"] = { 105675 },
    ["hellscream's decapitator"] = { 105676 },
    ["hellscream's war staff"] = { 105677 },
    ["hellscream's shield wall"] = { 105678 },
    ["hellscream's tome of destruction"] = { 105679 },
    ["hellscream's barrier"] = { 105680 },
}

local HEIRLOOM_STATIC_STATS = {
    ["hellscream's warbow"] = { "Heirloom", "Heroic", "Item Level 582", "Binds to Battle.net account", { "Ranged", "Bow" }, { "20,909 - 38,833 Damage", "Speed 3.00" }, "(9,956 damage per second)", "+2,566 Agility", "+4,089 Stamina", "+1,992 Mastery", "+1,301 Haste", " ", "|TInterface\\ItemSocketingFrame\\UI-EmptySocket-Red:14:14|t Red Socket", "|TInterface\\ItemSocketingFrame\\UI-EmptySocket-Red:14:14|t Red Socket", "Socket Bonus: +120 Agility", " ", "Requires level 90 to 100 (90)", "Sell Price:   42g 8s 71c" },
    ["hellscream's razor"] = { "Heirloom", "Heroic", "Item Level 582", "Binds to Battle.net account", { "One-Hand", "Dagger" }, { "9,304 - 17,281 Damage", "Speed 1.80" }, "(7,384 damage per second)", "+1,008 Agility", "+1,752 Stamina", "+641 Haste", "+733 Critical Strike", " ", "|TInterface\\ItemSocketingFrame\\UI-EmptySocket-Red:14:14|t Red Socket", "|TInterface\\ItemSocketingFrame\\UI-EmptySocket-Red:14:14|t Red Socket", "Socket Bonus: +120 Agility", " ", "Requires level 90 to 100 (90)", "Sell Price:   56g 31s 97c" },
    ["hellscream's doomblade"] = { "Heirloom", "Heroic", "Item Level 582", "Binds to Battle.net account", { "One-Hand", "Sword" }, { "13,440 - 24,961 Damage", "Speed 2.60" }, "(7,384 damage per second)", "+1,008 Strength", "+1,752 Stamina", "+755 Expertise", "+603 Mastery", " ", "|TInterface\\ItemSocketingFrame\\UI-EmptySocket-Red:14:14|t Red Socket", "|TInterface\\ItemSocketingFrame\\UI-EmptySocket-Red:14:14|t Red Socket", "Socket Bonus: +120 Strength", " ", "Requires level 90 to 100 (90)", "Sell Price:   56g 51s 77c" },
    ["hellscream's warmace"] = { "Heirloom", "Heroic", "Item Level 582", "Binds to Battle.net account", { "One-Hand", "Mace" }, { "6,203 - 11,521 Damage", "Speed 2.40" }, "(3,692 damage per second)", "+1,752 Stamina", "+1,008 Intellect", "+530 Spirit", "+798 Mastery", "+15,610 Spell Power", " ", "|TInterface\\ItemSocketingFrame\\UI-EmptySocket-Red:14:14|t Red Socket", "|TInterface\\ItemSocketingFrame\\UI-EmptySocket-Red:14:14|t Red Socket", "Socket Bonus: +120 Intellect", " ", "Requires level 90 to 100 (90)", "Sell Price:   56g 72s 13c" },
    ["hellscream's pig sticker"] = { "Heirloom", "Heroic", "Item Level 582", "Binds to Battle.net account", { "Two-Hand", "Polearm" }, { "28,676 - 43,015 Damage", "Speed 3.60" }, "(9,956 damage per second)", "+2,566 Agility", "+4,089 Stamina", "+1,785 Mastery", "+1,689 Haste", " ", "|TInterface\\ItemSocketingFrame\\UI-EmptySocket-Red:14:14|t Red Socket", "|TInterface\\ItemSocketingFrame\\UI-EmptySocket-Red:14:14|t Red Socket", "Socket Bonus: +120 Agility", " ", "Requires level 90 to 100 (90)", "Sell Price:   71g 15s 61c" },
    ["hellscream's cleaver"] = { "Heirloom", "Heroic", "Item Level 582", "Binds to Battle.net account", { "One-Hand", "Axe" }, { "13,440 - 24,961 Damage", "Speed 2.60" }, "(7,384 damage per second)", "+1,008 Agility", "+1,752 Stamina", "+699 Critical Strike", "+699 Mastery", " ", "|TInterface\\ItemSocketingFrame\\UI-EmptySocket-Red:14:14|t Red Socket", "|TInterface\\ItemSocketingFrame\\UI-EmptySocket-Red:14:14|t Red Socket", "Socket Bonus: +120 Agility", " ", "Requires level 90 to 100 (90)", "Sell Price:   57g 12s 84c" },
    ["hellscream's decapitator"] = { "Heirloom", "Heroic", "Item Level 582", "Binds to Battle.net account", { "Two-Hand", "Axe" }, { "28,676 - 43,015 Damage", "Speed 3.60" }, "(9,956 damage per second)", "+2,566 Strength", "+4,089 Stamina", "+1,562 Critical Strike", "+1,821 Haste", " ", "|TInterface\\ItemSocketingFrame\\UI-EmptySocket-Red:14:14|t Red Socket", "|TInterface\\ItemSocketingFrame\\UI-EmptySocket-Red:14:14|t Red Socket", "Socket Bonus: +120 Strength", " ", "Requires level 90 to 100 (90)", "Sell Price:   71g 65s 81c" },
    ["hellscream's war staff"] = { "Heirloom", "Heroic", "Item Level 582", "Binds to Battle.net account", { "Two-Hand", "Staff" }, { "13,143 - 19,716 Damage", "Speed 3.30" }, "(4,978 damage per second)", "+4,089 Stamina", "+2,566 Intellect", "+1,813 Mastery", "+1,644 Critical Strike", "+15,612 Spell Power", " ", "|TInterface\\ItemSocketingFrame\\UI-EmptySocket-Red:14:14|t Red Socket", "|TInterface\\ItemSocketingFrame\\UI-EmptySocket-Red:14:14|t Red Socket", "Socket Bonus: +120 Intellect", " ", "Requires level 90 to 100 (90)", "Sell Price:   71g 91s 25c" },
    ["hellscream's shield wall"] = { "Heirloom", "Heroic", "Item Level 582", "Binds to Battle.net account", { "Off Hand", "Shield" }, "22,634 Armor", "+1,359 Strength", "+2,278 Stamina", "+885 Mastery", "+981 Dodge", " ", "|TInterface\\ItemSocketingFrame\\UI-EmptySocket-Red:14:14|t Red Socket", "|TInterface\\ItemSocketingFrame\\UI-EmptySocket-Red:14:14|t Red Socket", "Socket Bonus: +120 Strength", " ", "Requires level 90 to 100 (90)", "Sell Price:   36g 94s 94c" },
    ["hellscream's tome of destruction"] = { "Heirloom", "Heroic", "Item Level 582", "Binds to Battle.net account", "Held In Off-hand", "+2,278 Stamina", "+1,519 Intellect", "+1,013 Critical Strike", "+883 Haste", "Requires level 90 to 100 (90)", "Sell Price:   46g 30s 60c" },
    ["hellscream's barrier"] = { "Heirloom", "Heroic", "Item Level 582", "Binds to Battle.net account", { "Off Hand", "Shield" }, "22,634 Armor", "+2,278 Stamina", "+1,519 Intellect", "+1,013 Spirit", "+1,013 Haste", "Requires level 90 to 100 (90)", "Sell Price:   34g 61s 50c" },
}

local bookScanTip = CreateFrame("GameTooltip", "TwinGearBookScanTip", UIParent, "GameTooltipTemplate")
bookScanTip:SetOwner(UIParent, "ANCHOR_NONE")

local function GetSoOCache()
    TwinGearDB = TwinGearDB or {}
    TwinGearDB.SoOItemCache = TwinGearDB.SoOItemCache or {}
    TwinGearDB.SoOItemIlvl = TwinGearDB.SoOItemIlvl or {}
    for k, v in pairs(VERIFIED_BASE_IDS) do
        TwinGearDB.SoOItemCache[k] = v
        TwinGearDB.SoOItemIlvl[k] = 600
    end
    for k, list in pairs(HEIRLOOM_ID_CANDIDATES) do
        TwinGearDB.SoOItemCache[k] = list[1]
        TwinGearDB.SoOItemIlvl[k] = 569
    end
    return TwinGearDB.SoOItemCache, TwinGearDB.SoOItemIlvl
end

local function RecordSoOItem(id)
    if not id then return false end
    local name, _, _, ilvl = GetItemInfo(id)
    if name and ilvl then
        local cache, ilvlMap = GetSoOCache()
        local key = name:lower()
        if not ilvlMap[key] or ilvl > ilvlMap[key] then
            ilvlMap[key] = ilvl
            cache[key] = id
        end
        return true
    end
    return false
end

local SoO_ScanQueue = { 102245, 102246, 102247, 102248, 102249, 102250, 96741, 96933, 96781, 96879, 96918, 94532, 96864, 96492, 96120, 94522, 96785, 96413, 96041, 94513 }
for id = 105390, 105669 do SoO_ScanQueue[#SoO_ScanQueue + 1] = id end
for id = 105670, 105680 do SoO_ScanQueue[#SoO_ScanQueue + 1] = id end
for id = 99335, 99525 do SoO_ScanQueue[#SoO_ScanQueue + 1] = id end
if TG.TIER_SETS and TG.TIER_SETS.T16 then
    for _, id in ipairs(TG.TIER_SETS.T16) do
        SoO_ScanQueue[#SoO_ScanQueue + 1] = id
    end
end

local scanCursor = 1
local scanElapsed = 0
local cacheLoader = CreateFrame("Frame")
local function StartSoOCacheWarmup()
    if scanCursor > #SoO_ScanQueue or cacheLoader.__running then return end
    cacheLoader.__running = true
    cacheLoader:SetScript("OnUpdate", function(self, elapsed)
        if not (TG.TwinStarBookFrame and TG.TwinStarBookFrame:IsShown()) then
            self:SetScript("OnUpdate", nil)
            self.__running = false
            return
        end
        scanElapsed = scanElapsed + (elapsed or 0)
        if scanElapsed < 0.25 then return end
        scanElapsed = 0
        if scanCursor > #SoO_ScanQueue then
            self:SetScript("OnUpdate", nil)
            self.__running = false
            return
        end
        local limit = math.min(#SoO_ScanQueue, scanCursor + 2)
        for i = scanCursor, limit do
            local qid = SoO_ScanQueue[i]
            if not RecordSoOItem(qid) then
                bookScanTip:ClearLines()
                bookScanTip:SetHyperlink("item:" .. qid)
            end
        end
        scanCursor = limit + 1
    end)
end

local EXTRA_SOO_CANDIDATES = {
    ["rune of re-origination"] = { 96918, 94532 },
    ["talisman of bloodlust"] = { 96864, 96492, 96120, 94522, 96785, 96413, 96041, 94513 },
    ["wushoolay's final choice"] = { 96785, 96413, 96041, 94513 },
    ["signet of bloodied fury"] = { 105579, 105482, 105396, 104896 },
    ["drakebinder greatstaff"] = { 105440, 105341, 104799 },
    ["ancient archer's chestguard"] = { 105585 },
    ["arcweaver spell sword"] = { 105550 },
    ["arrowflight girdle"] = { 105584 },
    ["asgorathian blood seal"] = { 104624, 105620 },
    ["ashen wall girdle"] = { 105533 },
    ["assurance of consequence"] = { 105472 },
    ["avool's ancestral bracers"] = { 105591 },
    ["battleplate of winged triumph"] = { 99387 },
    ["belt of ominous trembles"] = { 105515 },
    ["belt of the broken pact"] = { 105646 },
    ["belt of the iron prison"] = { 105543 },
    ["black blood of y'shaarj"] = { 105648 },
    ["blackfuse's blasting cord"] = { 105622 },
    ["blood rage bracers"] = { 105564 },
    ["bloodclaw band"] = { 105534 },
    ["bomber's blackened wristwatch"] = { 105616 },
    ["bone-inlaid sandals"] = { 105493 },
    ["boots of perilous infusion"] = { 105576 },
    ["bracers of blind hatred"] = { 105456 },
    ["bracers of infinite pipes"] = { 105617 },
    ["bracers of purified spirit"] = { 105425 },
    ["bracers of sonic projection"] = { 105626 },
    ["bracers of the broken fault"] = { 105517 },
    ["breastplate of shamanic mirrors"] = { 105532 },
    ["breastplate of winged triumph"] = { 99626 },
    ["breeches of the shattered vale"] = { 99422 },
    ["bubble-burst bracers"] = { 105411 },
    ["cavemaker wristguards"] = { 105524 },
    ["chestplate of congealed corrosion"] = { 105412 },
    ["chitin-link chain belt"] = { 105597 },
    ["choker of the final word"] = { 105480 },
    ["chronomancer gloves"] = { 99397 },
    ["chronomancer leggings"] = { 99399 },
    ["chronomancer mantle"] = { 99401 },
    ["chronomancer robes"] = { 99400 },
    ["cord of black dreams"] = { 105635 },
    ["cowl of the ternion glory"] = { 99591 },
    ["curse of hubris"] = { 105645 },
    ["dagryn's fuselight bracers"] = { 105487 },
    ["damron's belt of darkness"] = { 105528 },
    ["darkfang mask"] = { 105542 },
    ["demolisher's reinforced belt"] = { 105509 },
    ["devilfang band"] = { 105611 },
    ["dragonmaw emergency strap"] = { 105500 },
    ["dysmorphic samophlange of discontinuity"] = { 105615 },
    ["earthbreaker's steaming chestplate"] = { 105512 },
    ["ebon ritual hood"] = { 105647 },
    ["enchanted shao-tien saber"] = { 105581 },
    ["evil eye of galakras"] = { 105491 },
    ["extinguished ember of galakras"] = { 105498 },
    ["faceguard of celestial harmony"] = { 99612 },
    ["faceguard of cyclopean dread"] = { 99323 },
    ["galakrond control band"] = { 105492 },
    ["gauntlets of cyclopean dread"] = { 99336 },
    ["gauntlets of the prehistoric marauder"] = { 99412 },
    ["gauntlets of winged triumph"] = { 99380 },
    ["gleaming eye of the devilsaur"] = { 105602 },
    ["gloves of the barbed assassin"] = { 99355 },
    ["gloves of the golden protector"] = { 105453 },
    ["gloves of the horned nightmare"] = { 99424 },
    ["gloves of the shattered vale"] = { 99432 },
    ["gloves of the ternion glory"] = { 99359 },
    ["gloves of the unblinking vigil"] = { 99406 },
    ["gloves of winged triumph"] = { 99648 },
    ["greatbelt of living waters"] = { 105427 },
    ["greathelm of the warchief"] = { 105643 },
    ["greatsword of pride's fall"] = { 104483, 105479 },
    ["greaves of cyclopean dread"] = { 99338 },
    ["greaves of sublime superiority"] = { 105478 },
    ["grips of celestial harmony"] = { 99340 },
    ["grips of seven sacred seals"] = { 99392 },
    ["grips of the shattered vale"] = { 99327 },
    ["grips of tidal force"] = { 105501 },
    ["halberd of inner shadows"] = { 105560 },
    ["handguards of cyclopean dread"] = { 99331 },
    ["handguards of the prehistoric marauder"] = { 99408 },
    ["handguards of the shattered vale"] = { 99420 },
    ["handguards of winged triumph"] = { 99369 },
    ["handwraps of seven sacred seals"] = { 99552 },
    ["handwraps of the shattered vale"] = { 99637 },
    ["handwraps of the ternion glory"] = { 99590 },
    ["haromm's frozen crescent"] = { 105535 },
    ["haromm's talisman"] = { 105527 },
    ["hauberk of celestial harmony"] = { 99344 },
    ["headguard of the shattered vale"] = { 99421 },
    ["headguard of the unblinking vigil"] = { 99402 },
    ["headguard of winged triumph"] = { 99665 },
    ["headpiece of celestial harmony"] = { 99332 },
    ["headpiece of seven sacred seals"] = { 99393 },
    ["headpiece of the shattered vale"] = { 99328 },
    ["hellscream's barrier"] = { 105687 },
    ["hellscream's decapitator"] = { 105692 },
    ["hellscream's warmace"] = { 105688 },
    ["helm of seven sacred seals"] = { 99553 },
    ["helm of the night watchman"] = { 104590, 105586 },
    ["helm of the shattered vale"] = { 99638 },
    ["helmet of celestial harmony"] = { 99341 },
    ["helmet of cyclopean dread"] = { 99337 },
    ["helmet of the barbed assassin"] = { 99348 },
    ["helmet of the prehistoric marauder"] = { 99418 },
    ["helmet of winged triumph"] = { 99379 },
    ["hisek's reserve longbow"] = { 105623 },
    ["hood of blackened tears"] = { 105409 },
    ["hood of swirling senses"] = { 105420 },
    ["hood of the horned nightmare"] = { 99425 },
    ["horned mace of the old ones"] = { 105649 },
    ["hvitserk's formidable shanker"] = { 105601 },
    ["immaculately preserved wand"] = { 105594 },
    ["immerseus' crystalline eye"] = { 105407 },
    ["iyyokuk's hereditary seal"] = { 105628 },
    ["juggernaut's ignition keys"] = { 105513 },
    ["juggernaut's power core"] = { 105521 },
    ["kardris' scepter"] = { 105541 },
    ["kardris' toxic totem"] = { 105540 },
    ["kil'ruk's band of ascendancy"] = { 105624 },
    ["kor'kron elite skullmask"] = { 105636 },
    ["kor'kron hand cannon"] = { 105559 },
    ["korven's crimson crescent"] = { 105625 },
    ["laser burn bracers"] = { 105505 },
    ["laser-slice signet"] = { 105520 },
    ["leggings of celestial harmony"] = { 99333 },
    ["leggings of furious flame"] = { 105516 },
    ["leggings of the shattered vale"] = { 99434 },
    ["leggings of the ternion glory"] = { 99361 },
    ["leggings of unabashed anger"] = { 105454 },
    ["legguards of celestial harmony"] = { 99342 },
    ["legguards of cyclopean dread"] = { 99324 },
    ["legguards of seven sacred seals"] = { 99385 },
    ["legguards of the prehistoric marauder"] = { 99410 },
    ["legguards of the unblinking vigil"] = { 99403 },
    ["legplates of unthinking strife"] = { 105640 },
    ["legplates of willful doom"] = { 105565 },
    ["legplates of winged triumph"] = { 99372 },
    ["legwraps of seven sacred seals"] = { 99554 },
    ["legwraps of the shattered vale"] = { 99581 },
    ["lost necklace of the mogu empress"] = { 105593 },
    ["malkorok's giant stompers"] = { 105563 },
    ["malkorok's skullcleaver"] = { 105567 },
    ["malkorok's tainted dog tags"] = { 105566 },
    ["mantid vizier's robes"] = { 105592 },
    ["mantle of seven sacred seals"] = { 99642 },
    ["mantle of the horned nightmare"] = { 99417 },
    ["mantle of the shattered vale"] = { 99583 },
    ["mantle of the ternion glory"] = { 99585 },
    ["mantle of winged triumph"] = { 99656 },
    ["miasmic skullbelt"] = { 105569 },
    ["minelayer's padded boots"] = { 105507 },
    ["nazgrim's gutripper"] = { 105547 },
    ["necklace of fading light"] = { 105473 },
    ["nine-tailed gloves"] = { 96680 },
    ["nine-tailed legguards"] = { 96682 },
    ["nine-tailed spaulders"] = { 96683 },
    ["nine-tailed tunic"] = { 96679 },
    ["pandaren roofsprinters"] = { 105582 },
    ["pauldrons of cyclopean dread"] = { 99339 },
    ["pauldrons of violent eruption"] = { 105416 },
    ["pauldrons of winged triumph"] = { 99373 },
    ["petrified pennyroyal ring"] = { 105443 },
    ["poisonbinder girth"] = { 104437, 105433 },
    ["powder-stained totemic treads"] = { 105618 },
    ["prismatic prison of pride"] = { 105474 },
    ["purehearted cricket cage"] = { 105444 },
    ["purified bindings of immerseus"] = { 105422 },
    ["raiment of the shattered vale"] = { 99326 },
    ["raiment of the ternion glory"] = { 99362 },
    ["ravager's pathwalkers"] = { 105553 },
    ["reality ripper ring"] = { 105451 },
    ["revelations of y'shaarj"] = { 105650 },
    ["ricocheting shoulderguards"] = { 105506 },
    ["rik'kal's bloody scalpel"] = { 105627 },
    ["ring of restless energy"] = { 104562, 105558 },
    ["ring of the iron tomb"] = { 105536 },
    ["riou's vigilant leggings"] = { 105529 },
    ["robes of the blackened watcher"] = { 105452 },
    ["robes of the horned nightmare"] = { 99416 },
    ["robes of the shattered vale"] = { 99582 },
    ["robes of the ternion glory"] = { 99584 },
    ["sabatons of defilement"] = { 105446 },
    ["salt water sandals"] = { 105424 },
    ["sandals of two little bees"] = { 105548 },
    ["sash of the last guardian"] = { 105463 },
    ["seal of eternal sorrow"] = { 105423 },
    ["seal of karmic return"] = { 105651 },
    ["seal of the forgotten kings"] = { 104593, 105589 },
    ["shadow-binder's kilt"] = { 105470 },
    ["shield of mockery"] = { 105481 },
    ["shockstriker gauntlets"] = { 105435 },
    ["shoulderguards of cyclopean dread"] = { 99325 },
    ["shoulderguards of dark meditations"] = { 105447 },
    ["shoulderguards of seven sacred seals"] = { 99386 },
    ["shoulderguards of the shattered vale"] = { 99423 },
    ["shoulderguards of the ternion glory"] = { 99363 },
    ["shoulderguards of winged triumph"] = { 99364 },
    ["shoulderwraps of celestial harmony"] = { 99334 },
    ["shoulderwraps of the shattered vale"] = { 99428 },
    ["siegecrafter's forge hammer"] = { 105621 },
    ["signet of the dinomancers"] = { 105606 },
    ["skeer's bloodsoaked talisman"] = { 105632 },
    ["smoldering drakescale bracers"] = { 105502 },
    ["softfoot's last resort"] = { 105430 },
    ["sorrowpath signet"] = { 105436 },
    ["spaulders of celestial harmony"] = { 99343 },
    ["spaulders of seven sacred seals"] = { 99395 },
    ["spaulders of the barbed assassin"] = { 99350 },
    ["spaulders of the shattered vale"] = { 99322 },
    ["spaulders of the unblinking vigil"] = { 99404 },
    ["swift serpent signet"] = { 105483 },
    ["tar-coated gauntlets"] = { 105511 },
    ["thok's acid-grooved tooth"] = { 105607 },
    ["thok's tail tip"] = { 104613, 105609 },
    ["ticking ebon detonator"] = { 105612 },
    ["toxic tornado treads"] = { 105537 },
    ["treads of unchained hate"] = { 105414 },
    ["trident of corrupted waters"] = { 105408 },
    ["tunic of celestial harmony"] = { 99636 },
    ["tunic of seven sacred seals"] = { 99396 },
    ["tunic of the barbed assassin"] = { 99356 },
    ["tunic of the shattered vale"] = { 99419 },
    ["tunic of the unblinking vigil"] = { 99405 },
    ["tusks of mannoroth"] = { 105642 },
    ["unerring vision of lei shen"] = { 96930 },
    ["unrepentant heels"] = { 105484 },
    ["untainted guardian's chain"] = { 105465 },
    ["untarnishable greatbelt"] = { 105587 },
    ["vest of seven sacred seals"] = { 99641 },
    ["vestment of the shattered vale"] = { 99427 },
    ["vial of living corruption"] = { 105568 },
    ["visage of the monstrous"] = { 105575 },
    ["wall-borer bracers"] = { 104514, 105510 },
    ["waterwalker greatboots"] = { 105428 },
    ["windfire legplates"] = { 105503 },
    ["wolf-rider spurs"] = { 104535, 105531 },
    ["wristguards of ruination"] = { 105562 },
    ["xal'atoh, desecrated image of gorehowl"] = { 105644 },
    ["breastplate of cyclopean dread"] = { 99608, 99335, 99192, 99066 },
    ["britomart's jagged pike"] = { 105610, 105361, 105112, 104863 },
    ["bulwark of the fallen general"] = { 105556, 105307, 105058, 104809 },
    ["darkfallen shoulderplates"] = { 105434, 105185, 104936, 104687 },
    ["encapsulated essence of immerseus"] = { 105417, 105168, 104919, 104670 },
    ["fen-yu, fury of xuen"] = { 102248 },
    ["frenzied crystal of rage"] = { 105572, 105323, 105074, 104825 },
    ["fusion-fire core"] = { 105459, 105210, 104961, 104712 },
    ["gar'tok, strength of the faithful"] = { 105555, 105306, 105057, 104808 },
    ["gaze of arrogance"] = { 105475, 105226, 104977, 104728 },
    ["gong-lu, strength of xuen"] = { 102249 },
    ["hellscream's cleaver"] = { 105685, 105672, 104404 },
    ["hellscream's doomblade"] = { 105691, 105678, 104401 },
    ["hellscream's pig sticker"] = { 105686, 105673, 104403 },
    ["hellscream's razor"] = { 105684, 105671, 104400 },
    ["jina-kang, kindness of chi-ji"] = { 102247 },
    ["kil'ruk's furious blade"] = { 105633, 105384, 105135, 104886 },
    ["kor'kron spire of supremacy"] = { 105634, 105385, 105136, 104887 },
    ["nazgrim's burnished insignia"] = { 105549, 105300, 105051, 104802 },
    ["qian-le, courage of niuzao"] = { 102245 },
    ["qian-ying, fortitude of niuzao"] = { 102250 },
    ["rook's unlucky talisman"] = { 105438, 105189, 104940, 104691 },
    ["seismic bore"] = { 105504, 105255, 105006, 104757 },
    ["shoulderguards of the righteous stand"] = { 105551, 105302, 105053, 104804 },
    ["sigil of rampage"] = { 105580, 105331, 105082, 104833 },
    ["siid's silent stranglers"] = { 105845, 105831, 105817, 103832 },
    ["xing-ho, breath of yu'lon"] = { 102246 },
    ["hellscream's war staff"] = { 105690, 105677, 104406 },
    ["visage of the doomed"] = { 96994, 96622, 96250, 95878 },
}

local function ResolveSoOItemID(itemName)
    if not itemName then return nil end
    local cache = GetSoOCache()
    local key = itemName:lower()
    local extra = EXTRA_SOO_CANDIDATES[key]
    if extra then
        for _, eid in ipairs(extra) do
            if GetItemInfo(eid) then
                RecordSoOItem(eid)
                return eid
            end
        end
        for _, eid in ipairs(extra) do
            bookScanTip:ClearLines()
            bookScanTip:SetHyperlink("item:" .. eid)
        end
        if cache[key] then return cache[key] end
        return extra[1]
    end
    local hList = HEIRLOOM_ID_CANDIDATES[key]
    if hList then
        for _, hid in ipairs(hList) do
            if GetItemInfo(hid) then
                RecordSoOItem(hid)
                return hid
            end
        end
        for _, hid in ipairs(hList) do
            bookScanTip:ClearLines()
            bookScanTip:SetHyperlink("item:" .. hid)
        end
        if cache[key] then return cache[key] end
        return hList[2] or hList[1]
    end
    if cache[key] then return cache[key] end
    for _, id in ipairs(SoO_ScanQueue) do
        RecordSoOItem(id)
    end
    return cache[key]
end

local function GetOrCreateTwinStarBook()
    if TG.TwinStarBookFrame then return TG.TwinStarBookFrame end
    local bf = CreateFrame("Frame", "TwinGearTwinStarBookFrame", UIParent)
    bf:SetSize(760, 540)
    bf:SetPoint("CENTER", UIParent, "CENTER", 0, 10)
    bf:SetFrameStrata("HIGH")
    bf:SetToplevel(true)
    bf:SetFrameLevel(2)
    bf:SetClampedToScreen(true)
    bf:EnableMouse(true)
    bf:SetMovable(true)
    bf:RegisterForDrag("LeftButton")
    bf:SetScript("OnDragStart", bf.StartMoving)
    bf:SetScript("OnDragStop", bf.StopMovingOrSizing)
    bf:SetBackdrop({
        bgFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8",
        edgeFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8",
        tile = false, edgeSize = 1,
        insets = { left = 1, right = 1, top = 1, bottom = 1 }
    })
    bf:SetBackdropColor(0.04, 0.05, 0.09, 0.98)
    bf:SetBackdropBorderColor(0.88, 0.70, 0.28, 1.0)
    if TG.AddCorners then TG:AddCorners(bf, 44, 4) end

    local savedScale = (TwinGearDB and TwinGearDB.bookScale) or 1.0
    bf:SetScale(math.max(0.38, math.min(1.45, savedScale)))

    local headerBg = bf:CreateTexture(nil, "ARTWORK")
    headerBg:SetPoint("TOPLEFT", 1, -1)
    headerBg:SetPoint("TOPRIGHT", -1, -1)
    headerBg:SetHeight(38)
    headerBg:SetTexture(0.08, 0.10, 0.17, 1.0)

    local topLine = bf:CreateTexture(nil, "ARTWORK")
    topLine:SetPoint("TOPLEFT", 14, -39)
    topLine:SetPoint("TOPRIGHT", -14, -39)
    topLine:SetHeight(1)
    topLine:SetTexture(0.88, 0.70, 0.28, 0.45)

    local title = bf:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("CENTER", headerBg, "CENTER", -10, 0)
    title:SetTextHeight(17)
    title:SetText("|cffffd100How to Play|r  |cff8899aa•|r  |cff66ccffClass, Spec & BiS Guide|r")
    bf.Title = title

    local scaleTag = bf:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    scaleTag:SetPoint("RIGHT", headerBg, "RIGHT", -132, 0)
    local backBookBtn = TG:CreateBtn(bf, "< Guides", 84, 22)
    backBookBtn:SetPoint("LEFT", headerBg, "LEFT", 10, 1)

    local mySpecBtn = TG:CreateBtn(bf, "My Spec", 82, 22)
    mySpecBtn:SetPoint("RIGHT", headerBg, "RIGHT", -38, 1)
    mySpecBtn:SetFrameLevel(bf:GetFrameLevel() + 30)
    mySpecBtn:RegisterForClicks("AnyUp")
    mySpecBtn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOMRIGHT")
        GameTooltip:ClearLines()
        GameTooltip:AddLine("My Character & Spec", 1, 0.82, 0)
        GameTooltip:AddLine("Left-Click: Close guide & show your character in TwinGear", 0, 1, 0)
        GameTooltip:AddLine("Right-Click: Switch guide to your active class & spec", 0.4, 0.8, 1)
        GameTooltip:Show()
    end)
    mySpecBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
    mySpecBtn:SetScript("OnClick", function(_, button)
        if button == "RightButton" then
            local _, cls = UnitClass("player")
            local spc
            if GetSpecialization and GetSpecializationInfo then
                local idx = GetSpecialization()
                if idx then _, spc = GetSpecializationInfo(idx) end
            end
            if cls and TG.GuideClassOrder then
                local uCls = tostring(cls):upper():gsub("%s+", "")
                for i, entry in ipairs(TG.GuideClassOrder) do
                    if entry.cls == uCls then
                        bf.__clsIdx = i; bf.__spcIdx = 1
                        if spc then
                            local targetSpc = tostring(spc):lower():gsub("%s+", "")
                            for j, sp in ipairs(entry.specs) do
                                if sp:lower():gsub("%s+", "") == targetSpc then bf.__spcIdx = j; break end
                            end
                        end
                        break
                    end
                end
                if bf.RefreshContent then bf:RefreshContent() end
            end
        else
            bf:Hide()
            if TG.BookHubFrame then TG.BookHubFrame:Hide() end
            if TG.ScanUnit then TG:ScanUnit("player") end
            if TG.SetMiniMode then TG.SetMiniMode(false) end
        end
    end)

    backBookBtn:SetFrameLevel(bf:GetFrameLevel() + 30)
    backBookBtn:SetScript("OnClick", function()
        bf:Hide()
        if TG.OpenBookHub then TG:OpenBookHub() end
    end)
    bf.ScaleTag = scaleTag

    local closeBtn = TG:CreateBtn(bf, "X", 24, 22)
    closeBtn:SetPoint("TOPRIGHT", -8, -8)
    closeBtn:SetFrameLevel(bf:GetFrameLevel() + 10)
    closeBtn:SetScript("OnClick", function() bf:Hide() end)

    local selBar = CreateFrame("Frame", nil, bf)
    selBar:SetPoint("TOPLEFT", 16, -47)
    selBar:SetPoint("TOPRIGHT", -16, -47)
    selBar:SetHeight(28)
    selBar:SetFrameLevel(bf:GetFrameLevel() + 5)

    local function MakeMiniArrow(parent, label, w)
        local b = TG.CreateBtn and TG:CreateBtn(parent, label, w, 24) or CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
        b:SetSize(w, 24)
        b:SetFrameLevel(parent:GetFrameLevel() + 5)
        if b.SetText then b:SetText(label) end
        return b
    end

    local dropMenu = CreateFrame("Frame", "TwinGearBookDropMenu", UIParent)
    dropMenu:SetFrameStrata("TOOLTIP")
    dropMenu:SetFrameLevel(250)
    dropMenu:SetBackdrop({
        bgFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8",
        edgeFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8",
        tile = false, edgeSize = 1
    })
    dropMenu:SetBackdropColor(0.05, 0.06, 0.11, 0.99)
    dropMenu:SetBackdropBorderColor(0.90, 0.72, 0.28, 1.0)
    dropMenu:Hide()
    dropMenu.Rows = {}

    local function ShowDropMenu(anchorBtn, items, onPick)
        if dropMenu:IsShown() and dropMenu.__anchor == anchorBtn then dropMenu:Hide(); return end
        dropMenu.__anchor = anchorBtn
        for _, r in ipairs(dropMenu.Rows) do r:Hide() end
        local w = math.max(165, anchorBtn:GetWidth() + 20)
        for idx, it in ipairs(items) do
            local r = dropMenu.Rows[idx]
            if not r then
                r = CreateFrame("Button", nil, dropMenu)
                r:SetFrameStrata("TOOLTIP")
                r:SetFrameLevel(dropMenu:GetFrameLevel() + 10)
                r:SetHeight(22)
                local hl = r:CreateTexture(nil, "HIGHLIGHT")
                hl:SetAllPoints(); hl:SetTexture(0.95, 0.78, 0.28, 0.22)
                local fs = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                fs:SetPoint("LEFT", 10, 0); fs:SetPoint("RIGHT", -10, 0); fs:SetJustifyH("LEFT")
                r.Text = fs; dropMenu.Rows[idx] = r
            end
            r:SetWidth(w - 6); r:SetPoint("TOPLEFT", 3, -4 - (idx - 1) * 22); r.Text:SetText(it.label)
            r:SetScript("OnClick", function() dropMenu:Hide(); onPick(it.value) end)
            r:Show()
        end
        dropMenu:SetScale(bf:GetScale()); dropMenu:SetSize(w, 8 + #items * 22)
        dropMenu:ClearAllPoints(); dropMenu:SetPoint("TOP", anchorBtn, "BOTTOM", 0, -2)
        dropMenu:Show(); dropMenu:Raise()
    end

    local function GetSpecRoleColor(specName)
        if specName == "Blood" or specName == "Guardian" or specName == "Brewmaster" or specName == "Protection" then
            return "|cffff4d4d"
        elseif specName == "Restoration" or specName == "Holy" or specName == "Discipline" or specName == "Mistweaver" then
            return "|cff00ff00"
        end
        return "|cff33aaff"
    end

    local clsTag = selBar:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    clsTag:SetPoint("LEFT", selBar, "CENTER", -268, 0)
    clsTag:SetText("|cffffd100Class:|r")
    local prevCls = MakeMiniArrow(selBar, "<", 24); prevCls:SetPoint("LEFT", clsTag, "RIGHT", 7, 0)
    local clsBtn = MakeMiniArrow(selBar, "Death Knight", 164); clsBtn:SetPoint("LEFT", prevCls, "RIGHT", 4, 0)
    bf.ClsLabel = clsBtn
    local nextCls = MakeMiniArrow(selBar, ">", 24); nextCls:SetPoint("LEFT", clsBtn, "RIGHT", 4, 0)

    local spcTag = selBar:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    spcTag:SetPoint("LEFT", nextCls, "RIGHT", 26, 0)
    spcTag:SetText("|cffffd100Spec:|r")
    local prevSpc = MakeMiniArrow(selBar, "<", 24); prevSpc:SetPoint("LEFT", spcTag, "RIGHT", 7, 0)
    local spcBtn = MakeMiniArrow(selBar, "Blood", 164); spcBtn:SetPoint("LEFT", prevSpc, "RIGHT", 4, 0)
    bf.SpcLabel = spcBtn
    local nextSpc = MakeMiniArrow(selBar, ">", 24); nextSpc:SetPoint("LEFT", spcBtn, "RIGHT", 4, 0)



    clsBtn:SetScript("OnClick", function(self)
        local items = {}
        for i, entry in ipairs(TG.GuideClassOrder) do
            local cCol = RAID_CLASS_COLORS and RAID_CLASS_COLORS[entry.cls]
            local hex = cCol and string.format("|cff%02x%02x%02x", cCol.r*255, cCol.g*255, cCol.b*255) or "|cffffd100"
            table.insert(items, { label = hex .. entry.name .. "|r", value = i })
        end
        ShowDropMenu(self, items, function(pickedIdx) bf.__clsIdx = pickedIdx; bf.__spcIdx = 1; bf:RefreshContent() end)
    end)

    spcBtn:SetScript("OnClick", function(self)
        local cEntry = TG.GuideClassOrder[bf.__clsIdx] or TG.GuideClassOrder[1]
        local items = {}
        for j, sName in ipairs(cEntry.specs) do
            table.insert(items, { label = GetSpecRoleColor(sName) .. sName .. "|r", value = j })
        end
        ShowDropMenu(self, items, function(pickedSpec) bf.__spcIdx = pickedSpec; bf:RefreshContent() end)
    end)

    bf.__clsIdx, bf.__spcIdx, bf.__tabIdx = 1, 1, 1
    bf.__raidMode = "25HC"
    local modeBtn = MakeMiniArrow(selBar, "|cffff993325HC Prog|r", 92)
    modeBtn:SetPoint("RIGHT", selBar, "RIGHT", -2, 0)
    modeBtn:SetScript("OnClick", function()
        bf.__raidMode = (bf.__raidMode == "25HC") and "10HC" or "25HC"
        bf:RefreshContent()
    end)
    modeBtn:Hide()
    bf.ModeBtn = nil
    bf.__prevCls, bf.__nextCls, bf.__prevSpc, bf.__nextSpc = prevCls, nextCls, prevSpc, nextSpc

    local tabNames = { "1. Stats, Gems, Profs", "2. Talents, Glyphs", "3. Opener, Rotation", "4. AoE, Cleave", "5. CDs, Procs, Macros", "6. BiS Gear" }
    bf.Tabs = {}
    local tabW = 117
    for i, tName in ipairs(tabNames) do
        local tb = CreateFrame("Button", nil, bf)
        tb:SetSize(tabW, 26)
        tb:SetPoint("TOPLEFT", 16 + (i - 1) * (tabW + 5), -82)
        tb:SetFrameLevel(bf:GetFrameLevel() + 5)
        tb:SetBackdrop({
            bgFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8",
            edgeFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8",
            tile = false, edgeSize = 1
        })
        local fs = tb:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        fs:SetPoint("CENTER"); fs:SetText(tName); tb.Text = fs
        tb:SetScript("OnClick", function() bf.__tabIdx = i; bf:RefreshContent() end)
        bf.Tabs[i] = tb
    end

    local midLine = bf:CreateTexture(nil, "ARTWORK")
    midLine:SetPoint("TOPLEFT", 16, -113)
    midLine:SetPoint("TOPRIGHT", -16, -113)
    midLine:SetHeight(1)
    midLine:SetTexture(0.88, 0.70, 0.28, 0.35)

    local sf = CreateFrame("ScrollFrame", "TwinGearTwinStarBookScroll", bf, "UIPanelScrollFrameTemplate")
    sf:SetPoint("TOPLEFT", 20, -122); sf:SetPoint("BOTTOMRIGHT", -36, 20)
    sf:SetFrameLevel(bf:GetFrameLevel() + 4)
    bf.Scroll = sf

    local content = CreateFrame("Frame", nil, sf)
    content:SetSize(700, 1000); sf:SetScrollChild(content); bf.Content = content

    local body = content:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    body:SetPoint("TOPLEFT", 0, -2); body:SetWidth(694); body:SetJustifyH("LEFT")
    body:SetSpacing(5.0); body:SetJustifyV("TOP"); body:SetSpacing(5.0)
    body:SetSpacing(5.0)
    bf.Body = body

    bf.BisRows = {}
    local function GetBisRow(idx)
        local r = bf.BisRows[idx]
        if not r then
            r = CreateFrame("Button", nil, content)
            r:SetHeight(23)
            r:SetWidth(694)
            r:EnableMouse(true)
            r:RegisterForClicks("LeftButtonUp")
            r:SetFrameLevel(content:GetFrameLevel() + 10)
            local bg = r:CreateTexture(nil, "BACKGROUND")
            bg:SetAllPoints()
            r.Bg = bg
            local hl = r:CreateTexture(nil, "HIGHLIGHT")
            hl:SetAllPoints()
            hl:SetTexture(0.95, 0.78, 0.28, 0.16)
            local fs = r:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
            fs:SetPoint("LEFT", 8, 0); fs:SetPoint("RIGHT", -8, 0); fs:SetJustifyH("LEFT")
            r.Text = fs
            r:SetScript("OnEnter", function(self)
                if not self.__itemName then return end
                bf.__hoverRow = self
                local key = self.__itemName:lower()
                local iid = ResolveSoOItemID(self.__itemName)
                self.__itemId = iid
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                GameTooltip:SetScale(1.0)
                GameTooltip:SetFrameStrata("TOOLTIP")
                GameTooltip:SetFrameLevel(300)
                GameTooltip:ClearLines()
                local srvName, srvLink = nil, nil
                if iid then srvName, srvLink = GetItemInfo(iid) end
                if not self.__isHeirloom and iid and srvName and srvName:lower() == key then
                    GameTooltip:SetHyperlink(srvLink or ("item:" .. iid))
                else
                    local qCol = self.__isLeg and {1, 0.5, 0} or (self.__isHeirloom and {0.90, 0.80, 0.50} or {0.64, 0.21, 0.93})
                    GameTooltip:SetText(self.__itemName, qCol[1], qCol[2], qCol[3])
                    local hLines = HEIRLOOM_STATIC_STATS[key]
                    if hLines then
                        for _, hl in ipairs(hLines) do
                            if hl == " " then
                                GameTooltip:AddLine(" ")
                            elseif type(hl) == "table" then
                                GameTooltip:AddDoubleLine(hl[1], hl[2], 1, 1, 1, 1, 1, 1)
                            elseif hl == "Heroic" then
                                GameTooltip:AddLine(hl, 0.12, 1, 0)
                            elseif hl:find("Red Socket") then
                                GameTooltip:AddLine(hl, 0.62, 0.62, 0.62)
                            elseif hl:find("Socket Bonus") then
                                GameTooltip:AddLine(hl, 0.55, 0.55, 0.55)
                            elseif hl:find("Item Level") or hl:find("Heirloom") then
                                GameTooltip:AddLine(hl, 1, 0.82, 0)
                            elseif hl:find("^%+") then
                                GameTooltip:AddLine(hl, 0.12, 1, 0)
                            elseif hl:find("Requires level") then
                                local rCol = ((UnitLevel("player") or 0) >= 90) and {1, 1, 1} or {1, 0.12, 0.12}
                                GameTooltip:AddLine(hl, rCol[1], rCol[2], rCol[3])
                            else
                                GameTooltip:AddLine(hl, 1, 1, 1)
                            end
                        end

                    else
                        if iid then
                            bookScanTip:ClearLines()
                            bookScanTip:SetHyperlink("item:" .. iid)
                        end
                        if self.__ilvlTag then GameTooltip:AddLine(self.__ilvlTag, 1, 0.82, 0) end
                        if self.__source then GameTooltip:AddLine("Source: " .. self.__source, 0.8, 0.8, 0.8) end
                        GameTooltip:AddLine("|cff00ff88Syncing exact TwinStar item ID (wait ~10s)...|r", 0.5, 1, 0.5)
                    end
                end
                if not GameTooltip.__tgSolidBg then
                    local bg = GameTooltip:CreateTexture(nil, "BACKGROUND", nil, -8)
                    bg:SetAllPoints(GameTooltip)
                    bg:SetTexture(0.02, 0.03, 0.06, 0.98)
                    GameTooltip.__tgSolidBg = bg
                end
                GameTooltip:Show()
            end)
            r:SetScript("OnLeave", function() GameTooltip:Hide() end)
            r:SetScript("OnClick", function(self)
                local key = self.__itemName and self.__itemName:lower()
                local link = key and TwinGearDB and TwinGearDB.SoOHeirloomLinks and TwinGearDB.SoOHeirloomLinks[key]
                if not link then
                    local iid = self.__itemId or ResolveSoOItemID(self.__itemName)
                    if iid then _, link = GetItemInfo(iid) end
                end
                if link then
                    if IsModifiedClick("DRESSUP") then DressUpItemLink(link)
                    elseif IsModifiedClick("CHATLINK") then ChatEdit_InsertLink(link) end
                end
            end)
            bf.BisRows[idx] = r
        end
        return r
    end

    local sizer = CreateFrame("Button", nil, bf)
    sizer:SetSize(20, 20)
    sizer:SetPoint("BOTTOMRIGHT", -3, 3)
    sizer:SetFrameLevel(bf:GetFrameLevel() + 12)
    sizer:EnableMouse(true)

    local sTex = sizer:CreateTexture(nil, "OVERLAY")
    sTex:SetAllPoints()
    sTex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
    sTex:SetVertexColor(0.95, 0.78, 0.30, 1.0)
    sizer:SetNormalTexture(sTex)
    sizer:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
    sizer:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
    if sizer:GetHighlightTexture() then sizer:GetHighlightTexture():SetVertexColor(1.0, 0.88, 0.35, 1.0) end
    if sizer:GetPushedTexture() then sizer:GetPushedTexture():SetVertexColor(1.0, 0.85, 0.25, 1.0) end

    sizer:RegisterForClicks("LeftButtonDown", "RightButtonUp")
    local function ShowBookSizerTip(self)
        local pct = math.floor(bf:GetScale() * 100 + 0.5)
        GameTooltip:SetOwner(self, "ANCHOR_TOPLEFT")
        GameTooltip:ClearLines()
        GameTooltip:AddLine("Resize Window", 1, 0.82, 0)
        GameTooltip:AddDoubleLine("Left-Drag:", "Resize window", 1, 1, 1, 0.8, 0.8, 0.8)
        if pct >= 145 then
            GameTooltip:AddDoubleLine("Right-Click:", "Reset to 100%", 1, 1, 1, 0.8, 0.8, 0.8)
        else
            GameTooltip:AddDoubleLine("Right-Click:", "Maximize to 145%", 1, 1, 1, 0.8, 0.8, 0.8)
        end
        GameTooltip:AddDoubleLine("Current Scale:", pct .. "%", 1, 1, 1, 0, 1, 0)
        if not GameTooltip.__tgSolidBg then
                    local bg = GameTooltip:CreateTexture(nil, "BACKGROUND", nil, -8)
                    bg:SetAllPoints(GameTooltip)
                    bg:SetTexture(0.02, 0.03, 0.06, 0.98)
                    GameTooltip.__tgSolidBg = bg
                end
                GameTooltip:Show()
    end
    sizer:SetScript("OnEnter", function(self) ShowBookSizerTip(self) end)
    sizer:SetScript("OnLeave", function() GameTooltip:Hide() end)
    sizer:SetScript("OnMouseDown", function(_, btn)
        if btn ~= "LeftButton" then return end
        local startX, startY = GetCursorPosition()
        local startScale = bf:GetScale()
        sizer:SetScript("OnUpdate", function()
            local curX, curY = GetCursorPosition()
            local delta = ((curX - startX) + (startY - curY)) / 420
            local newScale = math.max(0.38, math.min(1.45, startScale + delta))
            bf:SetScale(newScale)
            if TwinGearDB then TwinGearDB.bookScale = newScale end
            bf.ScaleTag:SetText("")
            if GameTooltip:IsOwned(sizer) then ShowBookSizerTip(sizer) end
        end)
    end)
    sizer:SetScript("OnMouseUp", function(_, btn)
        sizer:SetScript("OnUpdate", nil)
        if btn == "RightButton" then
            local pct = math.floor(bf:GetScale() * 100 + 0.5)
            local newScale = (pct >= 145) and 1.0 or 1.45
            bf:SetScale(newScale)
            if TwinGearDB then TwinGearDB.bookScale = newScale end
            bf.ScaleTag:SetText("")
            ShowBookSizerTip(sizer)
        end
    end)

    bf:EnableMouseWheel(true)
    bf:SetScript("OnMouseWheel", function(_, delta)
        local cur = sf:GetVerticalScroll()
        local maxS = sf:GetVerticalScrollRange()
        sf:SetVerticalScroll(math.max(0, math.min(maxS, cur - (delta * 42))))
    end)

    function bf:RefreshContent()
        local cEntry = TG.GuideClassOrder[self.__clsIdx] or TG.GuideClassOrder[1]
        local sName = cEntry.specs[self.__spcIdx] or cEntry.specs[1]
        local cCol = RAID_CLASS_COLORS and RAID_CLASS_COLORS[cEntry.cls]
        local hex = cCol and string.format("|cff%02x%02x%02x", cCol.r*255, cCol.g*255, cCol.b*255) or "|cffffd100"
        self.ClsLabel:SetText(hex .. cEntry.name .. "|r")
        self.SpcLabel:SetText(GetSpecRoleColor(sName) .. sName .. "|r")

        local isHealer = (sName == "Restoration" or sName == "Holy" or sName == "Discipline" or sName == "Mistweaver")
        local isTank = (sName == "Blood" or sName == "Guardian" or sName == "Brewmaster" or sName == "Protection")
        self.Tabs[3].Text:SetText(isHealer and "3. Tank Heal" or "3. Opener, Rotation")
        self.Tabs[4].Text:SetText(isHealer and "4. Raid Heal" or "4. AoE, Cleave")
        if self.ModeBtn then
            if isTank or isHealer then
                self.ModeBtn:Show()
                self.ModeBtn:SetText(self.__raidMode == "10HC" and "|cff00ff8810HC Farm|r" or "|cffff993325HC Prog|r")
            else
                self.ModeBtn:Hide()
            end
        end

        for i, tb in ipairs(self.Tabs) do
            if i == self.__tabIdx then
                tb:SetBackdropColor(0.22, 0.18, 0.08, 1.0); tb:SetBackdropBorderColor(0.95, 0.78, 0.30, 1.0); tb.Text:SetTextColor(1, 0.85, 0.25)
            else
                tb:SetBackdropColor(0.08, 0.10, 0.16, 1.0); tb:SetBackdropBorderColor(0.30, 0.34, 0.45, 0.8); tb.Text:SetTextColor(0.80, 0.82, 0.88)
            end
        end

        for _, r in ipairs(self.BisRows) do r:Hide() end
        if self.BisBar then self.BisBar:Hide() end
        if self.MacroBoxes then
            for _, mb in ipairs(self.MacroBoxes) do mb:Hide() end
        end
        if self.MacroSecHeader then self.MacroSecHeader:Hide() end

        local key = cEntry.cls .. "_" .. sName:gsub("%s+", "")
        local data = TG.TwinStarGuides and TG.TwinStarGuides[key]
        local txt = (data and data[self.__tabIdx]) or ("|cffaaaaaaNo guide entry found for " .. key .. "|r")

        if self.__tabIdx == 6 and data and data[6] then
            self.Body:Hide()
            local ownedState = {}
            local ownedLowLabel = {}
            local function EvalItemLink(link, loc)
                if not link then return nil, nil, nil end
                local name, _, quality, ilvl = GetItemInfo(link)
                name = link:match("%[([^%]]+)%]") or name
                if not name then return nil, nil, nil end

                local effIlvl = ilvl or 0
                local diffWord = nil
                if not TG.__BisScanTip then
                    local st = CreateFrame("GameTooltip", "TwinGearBisScanTip", nil, "GameTooltipTemplate")
                    st:SetOwner(WorldFrame, "ANCHOR_NONE")
                    TG.__BisScanTip = st
                end
                TG.__BisScanTip:ClearLines()
                TG.__BisScanTip:SetHyperlink(link)
                for ti = 2, 6 do
                    local fs = _G["TwinGearBisScanTipTextLeft" .. ti]
                    local tStr = fs and fs:GetText()
                    if tStr then
                        if tStr:find("Raid Finder", 1, true) then
                            diffWord = "LFR"
                        elseif tStr:find("Flexible", 1, true) then
                            diffWord = "FLEX"
                        elseif tStr:find("Heroic", 1, true) then
                            diffWord = "HC"
                        end
                        local num = tStr:match("Item Level (%d+)") or tStr:match("Úroveň předmětu (%d+)")
                        if num then effIlvl = tonumber(num) or effIlvl end
                    end
                end

                local isHcBiS = (quality == 5 or quality == 7 or diffWord == "HC" or (not diffWord and effIlvl >= 566))
                if isHcBiS then
                    return name:lower(), loc, nil
                else
                    local tierName = diffWord or ((effIlvl >= 553) and "NORM" or "LFR")
                    local tierTag = (effIlvl > 0) and (tierName .. " " .. effIlvl) or tierName
                    return name:lower(), "LOW", tierTag
                end
            end
            for bag = 0, 4 do
                local slots = GetContainerNumSlots and GetContainerNumSlots(bag) or 0
                for sl = 1, slots do
                    local bLink = GetContainerItemLink and GetContainerItemLink(bag, sl)
                    local k, st, tTag = EvalItemLink(bLink, "BAG")
                    if k and ownedState[k] ~= "EQ" then
                        if st == "BAG" or not ownedState[k] then
                            ownedState[k] = st
                            if tTag then ownedLowLabel[k] = tTag end
                        end
                    end
                end
            end
            for inv = 1, 19 do
                local eLink = GetInventoryItemLink and GetInventoryItemLink("player", inv)
                local k, st, tTag = EvalItemLink(eLink, "EQ")
                if k then
                    if st == "EQ" or not ownedState[k] then
                        ownedState[k] = st
                        if tTag then ownedLowLabel[k] = tTag end
                    end
                end
            end

            -- Count main BiS slots owned vs total
            local totalSlots, ownedSlots = 0, 0
            local inAltCheck = false
            local hdrSeen = 0
            for line in txt:gmatch("[^\r\n]+") do
                local isHdr = line:match("^|cffffd100") ~= nil
                if isHdr then
                    hdrSeen = hdrSeen + 1
                    if hdrSeen > 1 then inAltCheck = true end
                elseif (not inAltCheck) and line:match("^• |cffffd100") then
                    totalSlots = totalSlots + 1
                    local cand = line:match("|cffa335ee([^|]+)|r") or line:match("|cffe6cc80([^|]+)|r") or line:match("|cffff8000([^|]+)|r")
                    local cst = cand and ownedState[cand:lower()]
                    if cst == "EQ" or cst == "BAG" then
                        ownedSlots = ownedSlots + 1
                    end
                end
            end

            if not self.BisBar then
                local bar = CreateFrame("Frame", nil, self.Content)
                bar:SetHeight(24)
                bar:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", tile = false, edgeSize = 1 })
                bar:SetBackdropColor(0.07, 0.11, 0.18, 0.96)
                bar:SetBackdropBorderColor(0.88, 0.70, 0.28, 0.60)

                local pTxt = bar:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                pTxt:SetPoint("LEFT", 10, 0)
                bar.ProgText = pTxt

                local rTxt = bar:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                rTxt:SetPoint("RIGHT", -10, 0)
                bar.RightText = rTxt

                self.BisBar = bar
            end

            local innerW = (self.Content:GetWidth() or 700) - 24
            self.BisBar:ClearAllPoints()
            self.BisBar:SetPoint("TOPLEFT", 0, -2)
            self.BisBar:SetWidth(innerW)
            local missingSlots = math.max(0, totalSlots - ownedSlots)
            local pct = (totalSlots > 0) and math.floor((ownedSlots / totalSlots) * 100 + 0.5) or 0
            local pCol = (ownedSlots >= totalSlots and totalSlots > 0) and "|cff00ff88" or "|cffffd100"
            self.BisBar.ProgText:SetText("|cffffd100HC BiS Progress:|r " .. pCol .. ownedSlots .. " / " .. totalSlots .. " (" .. pct .. "%)|r")
            self.BisBar.RightText:SetText("|cffaaaaaaMissing HC:|r |cffff9933" .. missingSlots .. "|r")
            self.BisBar:Show()

            local expandedLines = {}
            for rawL in txt:gmatch("[^\r\n]+") do
                table.insert(expandedLines, rawL)
            end

                        local rowIdx = 0
            local yOff = -30
            local inAltSec = false
            local headerCount = 0
            for _, line in ipairs(expandedLines) do
                local isHeader = line:match("^|cffffd100") ~= nil
                if isHeader then
                    headerCount = headerCount + 1
                    if headerCount > 1 then yOff = yOff - 14; inAltSec = true end
                end
                local cand = nil
                if not isHeader then
                    for _, pat in ipairs({ "|cffa335ee([^|]+)|r", "|cffe6cc80([^|]+)|r", "|cffff8000([^|]+)|r" }) do
                        local m = line:match(pat)
                        if m and not m:find("%[") and not m:find("%]") then
                            cand = m:gsub("^%s+", ""):gsub("%s+$", "")
                            break
                        end
                    end
                end
                local st = cand and ownedState[cand:lower()] or nil
                local isSlotLine = (not inAltSec) and (line:match("^• |cffffd100") ~= nil)
                local isAltSubItem = inAltSec and (line:match("^   |cff66ccff»|r") ~= nil)
                local isAltBullet = inAltSec and (not isHeader) and (not isAltSubItem)

                if isAltBullet and rowIdx > 0 then
                    yOff = yOff - 6
                end

                rowIdx = rowIdx + 1
                local r = GetBisRow(rowIdx)
                r:ClearAllPoints()
                r:SetPoint("TOPLEFT", 0, yOff)
                r.Text:SetWidth(innerW - 12)
                local cleanLine = line:gsub("%s*%{id:%d+%}", "")
                if isHeader then
                    r.Text:SetWordWrap(false)
                    r.Text:SetText(cleanLine)
                    r:SetHeight(26)
                    r.Bg:SetTexture(0.14, 0.17, 0.28, 0.85)
                    r.__itemId, r.__itemName = nil, nil
                    r:Show()
                    yOff = yOff - 29
                else
                    local displayLine = cleanLine
                    if isSlotLine or isAltSubItem then
                        if st == "EQ" then
                            displayLine = displayLine .. "  |cff00ff88[HC BIS EQUIPPED]|r"
                        elseif st == "BAG" then
                            displayLine = displayLine .. "  |cff66ccff[HC BIS IN BAG]|r"
                        elseif st == "LOW" then
                            local lTag = (cand and ownedLowLabel[cand:lower()]) or "LFR/NORM"
                            displayLine = displayLine .. "  |cffffaa33[HAVE " .. lTag .. " • NEED HC]|r"
                        end
                    end
                    local singleLine = isSlotLine
                    r.Text:SetWordWrap(not singleLine)
                    r.Text:SetSpacing(3.0)
                    r.Text:SetText(displayLine)
                    r:Show()
                    local strH = r.Text:GetStringHeight() or 22
                    local rowH = singleLine and 22 or math.max(24, strH + 8)
                    r:SetHeight(rowH)
                    if (isSlotLine or isAltSubItem) and st == "EQ" then
                        r.Bg:SetTexture(0.05, 0.26, 0.12, 0.34)
                    elseif (isSlotLine or isAltSubItem) and st == "BAG" then
                        r.Bg:SetTexture(0.06, 0.18, 0.30, 0.30)
                    elseif isAltSubItem then
                        r.Bg:SetTexture(0.06, 0.10, 0.18, 0.45)
                    elseif isAltBullet then
                        r.Bg:SetTexture(0.10, 0.12, 0.20, 0.55)
                    elseif rowIdx % 2 == 0 then
                        r.Bg:SetTexture(1, 1, 1, 0.025)
                    else
                        r.Bg:SetTexture(0, 0, 0, 0)
                    end
                    r.__itemId = nil
                    r.__isLeg = line:find("|cffff8000", 1, true) ~= nil
                    r.__isHeirloom = line:find("|cffe6cc80", 1, true) ~= nil
                    r.__itemName = (isSlotLine or isAltSubItem) and cand or nil
                    r.__ilvlTag = line:match("(%[[%d]+[^%]]*%])")
                    r.__source = line:match("%(([^%(%)]+)%)%s*|r%s*$") or line:match("%(([^%(%)]+)%)%s*$")
                    r:Show()
                    yOff = yOff - rowH
                end
            end
            local hint = GetBisRow(rowIdx + 1)
            hint:ClearAllPoints()
            hint:SetPoint("TOPLEFT", 0, yOff - 6)
            hint:SetHeight(20)
            hint.Bg:SetTexture(0, 0, 0, 0)
            hint.__itemId, hint.__itemName = nil, nil
            hint.Text:SetText("|cff888888Hover item to inspect live stats  •  Shift-Click to link in chat  •  Ctrl-Click to preview|r")
            hint:Show()
            self.Content:SetHeight(math.max(400, math.abs(yOff) + 34))
        else
            self.Body:Show()
            local fmt = txt
            fmt = fmt:gsub("\r\n", "\n")
            if self.__tabIdx == 2 then
                fmt = fmt:gsub("(• |cffffd100T%d+[^:]*:|r )", "%1\n   • ")
                fmt = fmt:gsub("%] | ", "]\n   • ")
            elseif self.__tabIdx == 3 or self.__tabIdx == 4 then
                fmt = fmt:gsub("<%->", "##BIARROW##")
                fmt = fmt:gsub("(• |cffffd100[^:]+:|r )", "%1\n   ")
                fmt = fmt:gsub("%s*%->%s*", "\n   |cffffd100->|r ")
                fmt = fmt:gsub("; ", "\n   • ")
                fmt = fmt:gsub("##BIARROW##", "|cffffd100<->|r")
                fmt = fmt:gsub("\n\n+   |cffffd100%->|r", "\n   |cffffd100->|r")
                fmt = fmt:gsub("\n(|cffffd100%d+%. )", "\n\n%1")
                fmt = fmt:gsub("\n(%d+%. )", "\n\n|cffffd100%1|r")
            else
                fmt = fmt:gsub(" %-> ", " |cffffd100->|r ")
            end
            fmt = fmt:gsub("\n(|cffffd100[^\n]+|r)\n", "\n\n%1\n\n")
            fmt = fmt:gsub("\n\n+   |cffffd100%->|r", "\n   |cffffd100->|r")
            fmt = fmt:gsub("\n• ", "\n\n• ")
            fmt = fmt:gsub("\n\n\n+", "\n\n")
            if self.__tabIdx == 5 then
                fmt = fmt:gsub("\n\n|cffffd100RECOMMENDED[^\n]*|r.*", "")
                fmt = fmt:gsub("\n• |cffffd1001%..*", "")
            end
            self.Body:SetSpacing(5.0)
            self.Body:SetText(fmt)
            local totalH = (self.Body:GetStringHeight() or 420) + 28

            if self.__tabIdx == 5 then
                self.MacroBoxes = self.MacroBoxes or {}
                local parsedMacros = {}
                local curTitle, curLines = nil, {}
                for rawLine in txt:gmatch("[^\r\n]+") do
                    local clean = rawLine:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
                    local mTitle = clean:match("^•%s*(%d+%.%s*.+):%s*$")
                    if mTitle then
                        if curTitle and #curLines > 0 then
                            table.insert(parsedMacros, { title = curTitle, code = table.concat(curLines, "\n") })
                        end
                        curTitle = mTitle
                        curLines = {}
                    elseif curTitle then
                        if clean:match("^#showtooltip") or clean:match("^/") then
                            table.insert(curLines, clean)
                        end
                    end
                end
                if curTitle and #curLines > 0 then
                    table.insert(parsedMacros, { title = curTitle, code = table.concat(curLines, "\n") })
                end

                if #parsedMacros > 0 then
                    local secTitle = txt:match("|cffffd100(RECOMMENDED[^|]+)|r") or "RECOMMENDED MACROS"
                    if not self.MacroSecHeader then
                        self.MacroSecHeader = self.Content:CreateFontString(nil, "OVERLAY", "GameFontNormal")
                        self.MacroSecHeader:SetJustifyH("LEFT")
                    end
                    self.MacroSecHeader:ClearAllPoints()
                    self.MacroSecHeader:SetPoint("TOPLEFT", 4, -(totalH - 6))
                    self.MacroSecHeader:SetText("|cffffd100" .. secTitle .. "|r")
                    self.MacroSecHeader:Show()
                    local yOff = -(totalH + 24)
                    local innerW = (self.Content:GetWidth() or 700) - 28
                    for idx, mData in ipairs(parsedMacros) do
                        local mb = self.MacroBoxes[idx]
                        if not mb then
                            mb = CreateFrame("Button", nil, self.Content)
                            mb:EnableMouse(true)
                            mb:SetScript("OnClick", function(box)
                                box.Edit:SetFocus()
                                box.Edit:HighlightText()
                            end)
                            mb:SetBackdrop({
                                bgFile = "Interface\\Buttons\\WHITE8X8",
                                edgeFile = "Interface\\Buttons\\WHITE8X8",
                                tile = false, edgeSize = 1,
                                insets = { left = 1, right = 1, top = 1, bottom = 1 }
                            })
                            mb:SetBackdropColor(0.06, 0.08, 0.14, 0.96)
                            mb:SetBackdropBorderColor(0.32, 0.45, 0.68, 0.85)

                            mb.Header = mb:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                            mb.Header:SetPoint("TOPLEFT", 10, -7)
                            mb.Header:SetJustifyH("LEFT")

                            mb.SaveBtn = CreateFrame("Button", nil, mb)
                            mb.SaveBtn:SetSize(96, 17)
                            mb.SaveBtn:SetPoint("TOPRIGHT", -8, -5)
                            mb.SaveBtn:SetFrameLevel(mb:GetFrameLevel() + 6)
                            mb.SaveBtn:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", tile = false, edgeSize = 1 })
                            mb.SaveBtn:SetBackdropColor(0.08, 0.22, 0.12, 1.0)
                            mb.SaveBtn:SetBackdropBorderColor(0.25, 0.85, 0.45, 0.90)
                            local sFs = mb.SaveBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                            sFs:SetPoint("CENTER"); sFs:SetText("|cff00ff88Save to /macro|r")
                            mb.SaveBtn:SetScript("OnEnter", function(s) s:SetBackdropBorderColor(0.6, 1.0, 0.7, 1.0) end)
                            mb.SaveBtn:SetScript("OnLeave", function(s) s:SetBackdropBorderColor(0.25, 0.85, 0.45, 0.90) end)
                            mb.SaveBtn:SetScript("OnClick", function()
                                if InCombatLockdown and InCombatLockdown() then
                                    DEFAULT_CHAT_FRAME:AddMessage("|cffff4444[TwinGear]|r Cannot create macros during combat!")
                                    return
                                end
                                local rawName = (mb.__mTitle or "TG_Macro"):gsub("^%d+%.%s*", ""):gsub("[^%w_]+", "_")
                                local mName = ("TG_" .. rawName):sub(1, 16)
                                local body = (mb.__rawCode or ""):sub(1, 255)
                                if MacroFrame_LoadUI then
                                    pcall(MacroFrame_LoadUI)
                                elseif IsAddOnLoaded and LoadAddOn and not IsAddOnLoaded("Blizzard_MacroUI") then
                                    pcall(LoadAddOn, "Blizzard_MacroUI")
                                end
                                local SPELL_ICON_MAP = {
                                    ["blood tap"] = "spell_deathknight_bloodtap",
                                    ["death pact"] = "spell_shadow_deathpact",
                                    ["raise dead"] = "spell_shadow_animatedead",
                                    ["anti-magic shell"] = "spell_shadow_antimagicshell",
                                    ["vampiric blood"] = "spell_shadow_lifedrain",
                                    ["icebound fortitude"] = "spell_deathknight_iceboundfortitude",
                                    ["pillar of frost"] = "ability_deathknight_pillaroffrost",
                                    ["unholy frenzy"] = "spell_shadow_unholyfrenzy",
                                    ["barkskin"] = "spell_nature_stoneclawtotem",
                                    ["survival instincts"] = "ability_druid_tigersroar",
                                    ["incarnation"] = "spell_druid_incarnation",
                                    ["berserk"] = "ability_druid_berserk",
                                    ["heart of the wild"] = "spell_holy_blessingofagility",
                                    ["tranquility"] = "spell_nature_tranquility",
                                    ["innervate"] = "spell_nature_lightning",
                                    ["bestial wrath"] = "ability_druid_ferociousbite",
                                    ["rapid fire"] = "ability_hunter_runningshot",
                                    ["deterrence"] = "ability_whirlwind",
                                    ["alter time"] = "spell_mage_altertime",
                                    ["icy veins"] = "spell_frost_coldhearted",
                                    ["combustion"] = "spell_fire_sealoffire",
                                    ["arcane power"] = "spell_nature_lightning",
                                    ["ice block"] = "spell_frost_frost",
                                    ["fortifying brew"] = "ability_monk_fortifyingalebrew",
                                    ["zen meditation"] = "ability_monk_zenmeditation",
                                    ["tigereye brew"] = "ability_monk_tigereyebrew",
                                    ["revival"] = "spell_monk_revival",
                                    ["avenging wrath"] = "spell_holy_avenginewrath",
                                    ["guardian of ancient kings"] = "spell_holy_heroism",
                                    ["divine shield"] = "spell_holy_divineshield",
                                    ["lay on hands"] = "spell_holy_layonhands",
                                    ["hand of protection"] = "spell_holy_sealofprotection",
                                    ["hand of sacrifice"] = "spell_holy_sealofsacrifice",
                                    ["spirit shell"] = "ability_priest_spiritshell",
                                    ["pain suppression"] = "spell_holy_painsupression",
                                    ["guardian spirit"] = "spell_holy_guardianspirit",
                                    ["dispersion"] = "spell_shadow_dispersion",
                                    ["shadow dance"] = "ability_rogue_shadowdance",
                                    ["vendetta"] = "ability_rogue_deadliness",
                                    ["adrenaline rush"] = "spell_shadow_shadowworddominate",
                                    ["cloak of shadows"] = "spell_shadow_nethercloak",
                                    ["ascendance"] = "spell_fire_elementaldevastation",
                                    ["spiritwalker's grace"] = "spell_shaman_spiritwalkersgrace",
                                    ["healing tide totem"] = "ability_shaman_healingtide",
                                    ["dark soul: misery"] = "spell_warlock_demonsoul",
                                    ["dark soul: instability"] = "spell_warlock_demonsoul",
                                    ["dark soul: knowledge"] = "spell_warlock_demonsoul",
                                    ["unending resolve"] = "spell_shadow_demonictactics",
                                    ["recklessness"] = "ability_criticalstrike",
                                    ["shield wall"] = "ability_warrior_shieldwall",
                                    ["last stand"] = "spell_holy_ashestoashes",
                                    ["die by the sword"] = "ability_warrior_challange",
                                }
                                local iconParam = "INV_MISC_QUESTIONMARK"
                                local wantedBase = nil
                                for mLine in body:gmatch("[^\r\n]+") do
                                    local target = mLine:match("^#showtooltip%s+(.+)$") or mLine:match("^/cast%s+(.+)$") or mLine:match("^/use%s+(.+)$")
                                    if target then
                                        target = target:gsub("%b[]", ""):gsub("^%s+", ""):gsub("%s+$", "")
                                        target = target:match("^([^;]+)") or target
                                        target = target:gsub("^!", ""):gsub("^%s+", ""):gsub("%s+$", "")
                                        if target ~= "" and not tonumber(target) then
                                            local lowT = target:lower()
                                            if SPELL_ICON_MAP[lowT] then
                                                wantedBase = SPELL_ICON_MAP[lowT]
                                                break
                                            end
                                            local tex = (GetSpellTexture and GetSpellTexture(target)) or (GetSpellInfo and select(3, GetSpellInfo(target))) or (GetItemIcon and GetItemIcon(target))
                                            if type(tex) == "string" and tex ~= "" then
                                                wantedBase = tex:match("([^\\/]+)$")
                                                if wantedBase then wantedBase = wantedBase:lower(); break end
                                            end
                                        end
                                    end
                                end
                                if wantedBase and GetMacroIcons then
                                    local icons = {}
                                    GetMacroIcons(icons)
                                    for idx, ic in ipairs(icons) do
                                        if type(ic) == "string" then
                                            local b = ic:match("([^\\/]+)$")
                                            if b and b:lower() == wantedBase then
                                                iconParam = ic:gsub("^[Ii][Nn][Tt][Ee][Rr][Ff][Aa][Cc][Ee]\\[Ii][Cc][Oo][Nn][Ss]\\", "")
                                                break
                                            end
                                        end
                                    end
                                end
                                local idxExisting = GetMacroIndexByName and GetMacroIndexByName(mName) or 0
                                if idxExisting and idxExisting > 0 then
                                    EditMacro(idxExisting, mName, iconParam, body)
                                    DEFAULT_CHAT_FRAME:AddMessage("|cffffd100[TwinGear]|r Updated macro |cff00ff88" .. mName .. "|r in /macro!")
                                else
                                    local numGlobal = GetNumMacros and GetNumMacros() or 0
                                    if numGlobal >= 36 then
                                        DEFAULT_CHAT_FRAME:AddMessage("|cffff4444[TwinGear]|r General /macro tab is full (36/36) — free 1 slot first!")
                                        return
                                    end
                                    CreateMacro(mName, iconParam, body, nil)
                                    DEFAULT_CHAT_FRAME:AddMessage("|cffffd100[TwinGear]|r Saved macro |cff00ff88" .. mName .. "|r to /macro!")
                                end
                            end)

                            mb.Hint = mb:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
                            mb.Hint:SetPoint("RIGHT", mb.SaveBtn, "LEFT", -8, 0)
                            mb.Hint:SetText("|cff88aaccCtrl+C or ->|r")

                            mb.Edit = CreateFrame("EditBox", nil, mb)
                            mb.Edit:SetFrameLevel(mb:GetFrameLevel() + 5)
                            mb.Edit:EnableMouse(true)
                            mb.Edit:SetPoint("TOPLEFT", 10, -24)
                            mb.Edit:SetPoint("BOTTOMRIGHT", -10, 6)
                            mb.Edit:SetMultiLine(true)
                            mb.Edit:SetAutoFocus(false)
                            mb.Edit:SetFontObject("ChatFontNormal")
                            mb.Edit:SetTextColor(0.45, 0.88, 1.0)
                            mb.Edit:SetScript("OnEscapePressed", function(ed) ed:ClearFocus() end)
                            mb.Edit:SetScript("OnEditFocusGained", function(ed)
                                ed:HighlightText()
                                mb:SetBackdropBorderColor(0.95, 0.78, 0.28, 1.0)
                                mb.Hint:SetText("|cff00ff00Selected! Press Ctrl+C now|r")
                            end)
                            mb.Edit:SetScript("OnEditFocusLost", function(ed)
                                ed:HighlightText(0, 0)
                                mb:SetBackdropBorderColor(0.32, 0.45, 0.68, 0.85)
                                mb.Hint:SetText("|cff88aaccClick box -> Ctrl+C to copy|r")
                            end)
                            mb.Edit:SetScript("OnTextChanged", function(ed, userInput)
                                if userInput and mb.__rawCode then
                                    ed:SetText(mb.__rawCode)
                                    ed:HighlightText()
                                end
                            end)
                            self.MacroBoxes[idx] = mb
                        end

                        local lineCount = 1
                        for _ in mData.code:gmatch("\n") do lineCount = lineCount + 1 end
                        local boxH = 32 + (lineCount * 15)

                        mb:ClearAllPoints()
                        mb:SetPoint("TOPLEFT", 4, yOff)
                        mb:SetWidth(innerW)
                        mb:SetHeight(boxH)
                        mb.Header:SetText("|cffffd100Macro " .. mData.title .. "|r")
                        mb.__mTitle = mData.title
                        mb.__rawCode = mData.code
                        mb.Edit:SetText(mData.code)
                        mb.Hint:SetText("|cff88aaccCtrl+C or ->|r")
                        mb:Show()

                        yOff = yOff - boxH - 8
                    end
                    totalH = math.abs(yOff) + 24
                end
            end

            self.Content:SetHeight(math.max(400, totalH))
        end
        self.Scroll:SetVerticalScroll(0)
    end

    bf.__prevCls:SetScript("OnClick", function() bf.__clsIdx = (bf.__clsIdx - 2) % #TG.GuideClassOrder + 1; bf.__spcIdx = 1; bf:RefreshContent() end)
    bf.__nextCls:SetScript("OnClick", function() bf.__clsIdx = bf.__clsIdx % #TG.GuideClassOrder + 1; bf.__spcIdx = 1; bf:RefreshContent() end)
    bf.__prevSpc:SetScript("OnClick", function() local s = TG.GuideClassOrder[bf.__clsIdx].specs; bf.__spcIdx = (bf.__spcIdx - 2) % #s + 1; bf:RefreshContent() end)
    bf.__nextSpc:SetScript("OnClick", function() local s = TG.GuideClassOrder[bf.__clsIdx].specs; bf.__spcIdx = bf.__spcIdx % #s + 1; bf:RefreshContent() end)

    bf:RegisterEvent("GET_ITEM_INFO_RECEIVED")
    bf:SetScript("OnEvent", function(self, ev, id)
        if ev == "GET_ITEM_INFO_RECEIVED" and id then
            local name = GetItemInfo(id)
            RecordSoOItem(id)
            if self.__hoverRow and MouseIsOver(self.__hoverRow) then
                self.__hoverRow:GetScript("OnEnter")(self.__hoverRow)
            end
        end
    end)
    bf:SetScript("OnHide", function() bf.__hoverRow = nil; if dropMenu then dropMenu:Hide() end end)
    bf:Hide()
    TG.TwinStarBookFrame = bf
    return bf
end

function TG:OpenTwinStarBook(classToken, specName)
    local bf = GetOrCreateTwinStarBook()
    if classToken then
        local uCls = tostring(classToken):upper():gsub("%s+", "")
        for i, entry in ipairs(TG.GuideClassOrder) do
            if entry.cls == uCls then
                bf.__clsIdx = i; bf.__spcIdx = 1
                if specName then
                    for j, sp in ipairs(entry.specs) do
                        if sp:lower():gsub("%s+", "") == tostring(specName):lower():gsub("%s+", "") then bf.__spcIdx = j; break end
                    end
                end
                break
            end
        end
    end
    bf:RefreshContent()
    bf:Show()
    StartSoOCacheWarmup()
end

function TG:ToggleTwinStarBook(classToken, specName)
    if TG.TwinStarBookFrame and TG.TwinStarBookFrame:IsShown() then
        TG.TwinStarBookFrame:Hide()
    else
        TG:OpenTwinStarBook(classToken, specName)
    end
end
TG.ToggleVeinsBook = TG.ToggleTwinStarBook
TG.OpenVeinsBook = TG.OpenTwinStarBook

TG.TwinStarGuides = TG.TwinStarGuides

TG.VeinsGuides = TG.TwinStarGuides

if hooksecurefunc and EJ_GetLootInfoByIndex then
    hooksecurefunc("EJ_GetLootInfoByIndex", function(idx)
        local _, _, _, _, _, itemID, link = EJ_GetLootInfoByIndex(idx)
        if link then
            local nm = link:match("%[(.-)%]")
            if nm and nm:lower():find("hellscream's", 1, true) then
                TwinGearDB = TwinGearDB or {}
                TwinGearDB.SoOHeirloomLinks = TwinGearDB.SoOHeirloomLinks or {}
                TwinGearDB.SoOHeirloomLinks[nm:lower()] = link
            end
        end
    end)
end

local function FetchGarroshHeirloomLinks()
    if not IsAddOnLoaded("Blizzard_EncounterJournal") then
        pcall(LoadAddOn, "Blizzard_EncounterJournal")
    end
    if not (EJ_SelectInstance and EJ_SelectEncounter and EJ_SetDifficulty and EJ_GetNumLoot and EJ_GetLootInfoByIndex) then
        return
    end
    local prevInst = EJ_GetCurrentInstance and EJ_GetCurrentInstance()
    local prevDiff = EJ_GetDifficulty and EJ_GetDifficulty()
    pcall(function()
        if EJ_ResetLootFilter then EJ_ResetLootFilter() end
        TwinGearDB = TwinGearDB or {}
        TwinGearDB.SoOHeirloomLinks = TwinGearDB.SoOHeirloomLinks or {}
        for _, diff in ipairs({6, 5, 4}) do
            EJ_SelectInstance(369)
            EJ_SelectEncounter(869)
            EJ_SetDifficulty(diff)
            local n = EJ_GetNumLoot() or 0
            for i = 1, n do
                local _, _, name, _, _, _, link = EJ_GetLootInfoByIndex(i)
                if name and link and name:lower():find("hellscream's", 1, true) then
                    if not TwinGearDB.SoOHeirloomLinks[name:lower()] or diff == 6 then
                        TwinGearDB.SoOHeirloomLinks[name:lower()] = link
                    end
                end
            end
        end
        if prevInst and prevInst > 0 then EJ_SelectInstance(prevInst) end
        if prevDiff and prevDiff > 0 then EJ_SetDifficulty(prevDiff) end
    end)
end

local ejInit = CreateFrame("Frame")
ejInit:RegisterEvent("PLAYER_ENTERING_WORLD")
ejInit:SetScript("OnEvent", function(self)
    self:UnregisterEvent("PLAYER_ENTERING_WORLD")
    if not (TwinGearDB and TwinGearDB.SoOHeirloomLinks and next(TwinGearDB.SoOHeirloomLinks)) then
        if TG and TG.After then
            TG:After(6.0, FetchGarroshHeirloomLinks)
        end
    end
end)



TG.BookTools = {}

function TG:RegisterBookTool(id, title, badge, subtitle, iconPath, isReady, onClickFn)
    for i, item in ipairs(TG.BookTools) do
        if item.id == id then
            TG.BookTools[i] = { id = id, title = title, badge = badge, subtitle = subtitle, icon = iconPath, isReady = isReady, onClick = onClickFn }
            return
        end
    end
    table.insert(TG.BookTools, { id = id, title = title, badge = badge, subtitle = subtitle, icon = iconPath, isReady = isReady, onClick = onClickFn })
end

local function EnsureDefaultBookTools()
    if #TG.BookTools > 0 then return end
    TG:RegisterBookTool(
        "howtoplay_pve",
        "How to Play (PvE)",
        "|cff00ff8834 SPECS READY|r",
        "Complete SoO 5.4.8 Class Atlas: Stat Caps, Gems, Talents, Opener, AoE, Macros & BiS Gear.",
        "Interface\\Icons\\INV_Misc_Book_09",
        true,
        function()
            local d = TG.CurrentData
            local cls = d and (d.classToken or d.class) or select(2, UnitClass("player"))
            local spc = d and d.spec or nil
            if TG.BookHubFrame then TG.BookHubFrame:Hide() end
            if TG.OpenTwinStarBook then TG:OpenTwinStarBook(cls, spc) end
        end
    )
    TG:RegisterBookTool(
        "howtoplay_pvp",
        "How to Play (PvP)",
        "|cff00ff8834 SPECS READY|r",
        "Season 15 Prideful PvP Atlas: 3%/6% Caps, Comps, Burst, DR Chains, Macros & S15 BiS.",
        "Interface\Icons\Achievement_Arena_2v2_7",
        true,
        function()
            local d = TG.CurrentData
            local cls = d and (d.classToken or d.class) or select(2, UnitClass("player"))
            local spc = d and d.spec or nil
            if TG.BookHubFrame then TG.BookHubFrame:Hide() end
            if TG.OpenTwinStarPvPBook then TG:OpenTwinStarPvPBook(cls, spc) end
        end
    )
    TG:RegisterBookTool(
        "soo_cheatsheet",
        "SoO 14/14 Raid Tactics",
        "|cffff9933LFR • FLEX • 10/25 N & HC|r",
        "Complete SoO Tactics for LFR, Flex, 10N/25N & 10HC/25HC with 1-Click Raid Callouts.",
        "Interface\\Icons\\Achievement_Boss_Garrosh",
        true,
        function()
            if TG.BookHubFrame then TG.BookHubFrame:Hide() end
            if TG.OpenSoOCheatSheet then TG:OpenSoOCheatSheet() end
        end
    )
    TG:RegisterBookTool(
        "pvp_tactics",
        "PvP Arena & RBG Tactics",
        "|cff66ccff3v3 Comps • Counters • RBG • DR|r",
        "Best 3v3/2v2 Comps for all 11 classes, Counter Kill Targets, RBG Maps & DR Categories.",
        "Interface\\Icons\\Achievement_Arena_3v3_7",
        true,
        function()
            if TG.BookHubFrame then TG.BookHubFrame:Hide() end
            if TG.OpenPvPTactics then TG:OpenPvPTactics() end
        end
    )
end

local SOO_WINGS = {
    {
        name = "1. Vale of Sorrows (1-4)",
        bosses = {
            {
                title = "1. IMMERSEUS (10HC / 25HC Professional Raid Tactics)",
                announce = "[Immerseus HC] BL on Pull! Stop boss DPS at 3-4 Swelling Corruption stacks (use AMS/Cloak/Bubble). Tank swap on Corrosive Blast. Split: Slow Black puddles, heal Blue puddles!",
                text = [=[|cffffd1001. IMMERSEUS (10HC / 25HC Professional Raid Tactics)|r
• |cff00ff88Bloodlust & Raid CDs:|r Pop BL (Bloodlust/Heroism) on Pull to burn Phase 1 before corruption stacks escalate. Rotate raid healing CDs when |cff66ccffSwirl|r or multiple Sha adds detonate.
• |cff66ccffPositioning & 10HC/25HC Setup:|r Spread evenly around the outer ring of the pool (10HC: 1–2 players per pie slice; 25HC: 3–4 players per pie slice) so |cff66ccffSha Bolt|r splashes never overlap. Rotate clockwise together during |cff66ccffSwirl|r.
• |cffcc88ffTank & Healer Execution:|r Off-tank taunts immediately after every |cff66ccffCorrosive Blast|r (100% shadow damage debuff). During Split Phase, assign dedicated healers to top |cff66ccffContaminated Puddles|r (Blue) before they reach the center.
• |cffff9933DPS Priority & Interrupts:|r Hard-switch to spawned |cff66ccffCongealed Sha|r adds immediately; in Split Phase, root/slow |cff66ccffSha Puddles|r (Black) and NEVER let two Black puddles merge (causes raid-wide explosion!).
• |cffff4444Heroic Wipe Mechanic (Swelling Corruption):|r Each stack of |cff66ccffSwelling Corruption|r on the boss causes every direct hit to spawn a Sha add and apply a stacking DoT. Stop attacking at 3–4 stacks unless you have an immunity (Anti-Magic Shell, Cloak of Shadows, Divine Shield, Deterrence)!]=]
            },
            {
                title = "2. THE FALLEN PROTECTORS (10HC / 25HC Professional Raid Tactics)",
                announce = "[Fallen Protectors HC] Push ONE boss at a time into Desperate Measures (Rook -> He -> Sun). Kill Embodied Gloom first & soak Corruption Shock! Pass Mark of Anguish ONLY to Tanks/Immunities!",
                text = [=[|cffffd1002. THE FALLEN PROTECTORS (10HC / 25HC Professional Raid Tactics)|r
• |cff00ff88Bloodlust & Raid CDs:|r Pop BL during |cff66ccffRook Stonetoe's 2nd Desperate Measures|r (33% HP) or the final 20% burn when all three bosses are brought down together. Use Barrier/Spirit Link/Devo Aura during |cff66ccffCalamity|r + |cff66ccffInferno Strike|r overlaps.
• |cff66ccffPositioning & 10HC/25HC Setup:|r Tank Rook and He together in the center for melee cleave; tank Sun Softfoot 15+ yds away so |cff66ccffNoxious Poison|r & |cff66ccffShadow Word: Bane|r don't clutter melee. 10HC: 3–4 ranged soak |cff66ccffInferno Strike|r; 25HC: 6–8 ranged soak.
• |cffcc88ffTank & Healer Execution:|r Tank 1 holds Rook (face away for |cff66ccffVengeful Strikes|r) + He (face away for |cff66ccffGouge|r). Healers dispel |cff66ccffShadow Word: Bane|r immediately when it jumps (max 2 jumps) and spot-heal |cff66ccffMark of Anguish|r targets.
• |cffff9933DPS Priority & Interrupts:|r Push ONLY ONE boss at a time to 66% / 33% (Rook -> He -> Sun)! During Rook's split, burst |cff66ccffEmbodied Gloom|r first while melee soaks |cff66ccffCorruption Shock|r. Assign strict kick rotations on |cff66ccffInstant Poison|r (He) and |cff66ccffSha Sear|r (Sun).
• |cffff4444Heroic Wipe Mechanic (Mark of Anguish & 15s Timer):|r During He's split, pass |cff66ccffMark of Anguish|r ONLY between the two Tanks (taunt-swapping to reset armor debuff) or immunities (BoP / Ice Block). Kill all 3 bosses within 15 seconds of each other or they resurrect!]=]
            },
            {
                title = "3. NORUSHEN (10HC / 25HC Professional Raid Tactics)",
                announce = "[Norushen HC] Orb Order: Top DPS first -> Tanks/Healers. Stack behind boss & rotate ahead of Blind Hatred beam! Soak purple Residual Corruption pools at 0% Corruption. BL at 45-50% HP!",
                text = [=[|cffffd1003. NORUSHEN (10HC / 25HC Professional Raid Tactics)|r
• |cff00ff88Bloodlust & Raid CDs:|r Pop BL at ~45–50% boss HP once big Amalgamations stop spawning and your full DPS roster is purified (0% Corruption = +25% bonus damage!). Rotate raid CDs below 40% HP as |cff66ccffUnleashed Anger|r raid pulses accelerate.
• |cff66ccffPositioning & 10HC/25HC Setup:|r Stack tightly behind the boss and move as a single group around the room ahead of the sweeping |cff66ccffBlind Hatred|r beam (never cross the beam — instant death!). 10HC Orb Order: 2 top DPS on pull -> 2 DPS -> 1 Tank + 1 Healer. 25HC Orb Order: 4–5 top DPS on pull -> 5 DPS -> Tanks/Healers.
• |cffcc88ffTank & Healer Execution:|r Tanks swap at 3–4 stacks of |cff66ccffSelf Doubt|r; whoever holds the |cff66ccffUnleashed Amalgamation|r faces it away from the raid for |cff66ccffFrayed|r / |cff66ccffBurst of Anger|r. Healers enter orbs ONLY after DPS waves finish.
• |cffff9933DPS Priority & Interrupts:|r Kill spawned |cff66ccffEssence of Corruption|r & |cff66ccffManifestation of Corruption|r adds immediately before they reach Norushen (each add reaching the boss triggers a heavy raid AoE pulse!).
• |cffff4444Heroic Wipe Mechanic (Look Within & Residual Pools):|r When a player exits the realm at 0% Corruption, they spawn a purple |cff66ccffResidual Corruption|r orb — a purified player MUST soak it immediately, or it pulses heavy raid-wide shadow damage!]=]
            },
            {
                title = "4. SHA OF PRIDE (10HC / 25HC Professional Raid Tactics)",
                announce = "[Sha of Pride HC] Stack 5+ yds apart! Close Rifts on CD (if no Weakened Resolve). Dispel Mark of Arrogance ONLY with Gift of the Titans! Free Prisons fast! BL at 30% Unleashed!",
                text = [=[|cffffd1004. SHA OF PRIDE (10HC / 25HC Professional Raid Tactics)|r
• |cff00ff88Bloodlust & Raid CDs:|r Pop BL at 30% HP right as |cff66ccffUnleashed|r begins (Pride resets to 0, zero new Prisons/Rifts, pure burn!). Rotate Tranquility / Healing Tide / Barrier on every |cff66ccffSwelling Pride|r cast.
• |cff66ccffPositioning & 10HC/25HC Setup:|r Spread 5+ yds apart behind the boss (prevents |cff66ccffBursting Pride|r splash!). Every player WITHOUT |cff66ccffWeakened Resolve|r must close |cff66ccffRifts of Corruption|r on cooldown so Rifts don't shoot bolts at the raid.
• |cffcc88ffTank & Healer Execution:|r Tanks swap immediately after every |cff66ccffWounded Pride|r (never take a melee swing with Wounded Pride debuff or you gain +5 Pride!). Healers dispel |cff66ccffMark of Arrogance|r ONLY while buffed with |cff00ff88Gift of the Titans|r (dispelling without it gives +5 Pride!).
• |cffff9933DPS Priority & Interrupts:|r Kill |cff66ccffManifestation of Pride|r adds immediately (interrupt |cff66ccffMocking Blast|r — every cast gives +5 Pride to the raid!) and cleave |cff66ccffReflections|r on spawn.
• |cffff4444Heroic Wipe Mechanic (Corrupted Prisons & 100 Pride):|r Step onto the glowing pads immediately to free trapped players from |cff66ccffCorrupted Prison|r (2 pads on 10HC, 4 pads on 25HC). NEVER reach 100 Pride or you become permanently mind-controlled!]=]
            },
        }
    },
        {
        name = "2. Gates of Orgrimmar (5-8)",
        bosses = {
            {
                title = "5. GALAKRAS (10HC / 25HC Professional Raid Tactics)",
                announce = "[Galakras HC] Tower Team: South -> North! Ground: Kill Tidal Shamans & Healing Tide Totems first! Shoot Galakras down with BOTH cannons at once. P2: Line up behind Flames of Galakrond + BL!",
                text = [=[|cffffd1005. GALAKRAS (10HC / 25HC Professional Raid Tactics)|r
• |cff00ff88Bloodlust & Raid CDs:|r Pop BL in Phase 2 as soon as Galakras is shot down and lands on the ground. Rotate Devo Aura / Barrier / Healing Tide during P2 |cff66ccffPulsing Flames|r stacks.
• |cff66ccffPositioning & 10HC/25HC Setup:|r 10HC Tower Team: 1 Tank + 1 Healer + 2–3 DPS clear South Tower first, then North Tower. 25HC Tower Team: 1 Tank + 2 Healers + 5–6 DPS. Ground team holds the courtyard choke and protects the Demolition Crew.
• |cffcc88ffTank & Healer Execution:|r Ground tank picks up |cff66ccffKor'kron Demolishers|r & |cff66ccffBonecrushers|r (face |cff66ccffFracture|r away from melee!). In Phase 2, tanks swap at 3–4 stacks of |cff66ccffFlames of Galakrond|r DoT.
• |cffff9933DPS Priority & Interrupts:|r ALWAYS focus |cff66ccffDragonmaw Tidal Shamans|r first — interrupt |cff66ccffChain Heal|r & destroy |cff66ccffHealing Tide Totems|r immediately! Once both towers fall, two players fire BOTH anti-air cannons simultaneously to ground Galakras.
• |cffff4444Heroic Wipe Mechanic (P2 Pulverizing Flames Line):|r In Phase 2, the targeted player runs back while the entire raid forms a straight single-file line between Galakras and the target so the fireball passes through everyone and splits the lethal damage!]=]
            },
            {
                title = "6. IRON JUGGERNAUT (10HC / 25HC Professional Raid Tactics)",
                announce = "[Iron Juggernaut HC] BL on Pull! Swap at 2 Ignite Armor stacks; Tanks/Immunities soak Crawler Mines! Siege Mode: Stack tightly against the wall/hill behind boss for Shock Pulse knockbacks!",
                text = [=[|cffffd1006. IRON JUGGERNAUT (10HC / 25HC Professional Raid Tactics)|r
• |cff00ff88Bloodlust & Raid CDs:|r Pop BL on Pull during Assault Mode while the raid is stationary and has full CDs. Assign 1 major raid healing CD (Tranquility, Healing Tide, Barrier, Spirit Link) to each of the 3 |cff66ccffShock Pulse|r knocks in Siege Mode.
• |cff66ccffPositioning & 10HC/25HC Setup:|r In Phase 1 (Assault Mode), spread 6+ yds apart to avoid overlapping |cff66ccffMortar Barrage|r & |cff66ccffRicochet|r sawblades. In Phase 2 (Siege Mode), stack the entire raid right against the back wall/hillside behind the boss so |cff66ccffShock Pulse|r knockbacks pin you against the wall instead of throwing you out of range!
• |cffcc88ffTank & Healer Execution:|r Tanks swap at 2 stacks of |cff66ccffIgnite Armor|r. Off-tank (or Rogues with Feint/Cloak, Paladins with Bubble/DP) must soak every |cff66ccffCrawler Mine|r before its 15s timer expires (unsoaked mines wipe the raid!).
• |cffff9933DPS Priority & Interrupts:|r Pure single-target tunnel on Iron Juggernaut; dodge |cff66ccffCutter Laser|r beams in Phase 2 (kiting the laser away from the raid stack and tar pools, which ignite on contact!).
• |cffff4444Heroic Wipe Mechanic (Crawler Mines + Tar Explosion):|r Never drag |cff66ccffCutter Laser|r through |cff66ccffExplosive Tar|r pools in Siege Mode, and never miss a Crawler Mine soak during transitions!]=]
            },
            {
                title = "7. KOR'KRON DARK SHAMAN (10HC / 25HC Professional Raid Tactics)",
                announce = "[Dark Shaman HC] BL on Pull! At 75% HP, Tank 2 kites Kardris up the hill (with 1-2 healers) while main raid burns Haromm! Use 40%+ personal DR CD at 2s left on Iron Prison!",
                text = [=[|cffffd1007. KOR'KRON DARK SHAMAN (10HC / 25HC Professional Raid Tactics)|r
• |cff00ff88Bloodlust & Raid CDs:|r Pop BL on Pull while Haromm and Kardris are stacked together for maximum cleave. Save raid CDs for overlapping |cff66ccffFalling Ash|r + |cff66ccffIron Prison|r expirations below 50% HP.
• |cff66ccffPositioning & 10HC/25HC Setup:|r Split-Tank Heroic Strategy: Tank both bosses together on Pull -> at ~75% HP, Tank 2 takes |cff66ccffWavebinder Kardris|r up the hill toward Nazgrim's gate (with 1 healer on 10HC, 2 healers on 25HC), while the main group stays below with |cff66ccffEarthbreaker Haromm|r!
• |cffcc88ffTank & Healer Execution:|r Haromm's tank taunts/kites cleanly around |cff66ccffAshen Wall|r lines (4 stacks |cff66ccffFroststorm Strike|r). Kardris' healers watch |cff66ccffIron Prison|r timers on raid frames and pre-shield/Pain Suppress targets at 3 seconds left.
• |cffff9933DPS Priority & Interrupts:|r Kill the two |cff66ccffBloodclaw|r wolves on pull, then cleave both bosses until split; avoid standing in |cff66ccffFoul Stream|r lines and kite |cff66ccffToxic Mist / Foul Geyser|r slimes cleanly along edges.
• |cffff4444Heroic Wipe Mechanic (Iron Prison 60s Debuff):|r Heroic applies a 60s |cff66ccffIron Prison|r debuff that deals 100% of your max HP as physical damage when it expires — ALWAYS press a 40%+ DR defensive CD (or ask for Hand of Sacrifice / Ironbark) at 2 seconds remaining!]=]
            },
            {
                title = "8. GENERAL NAZGRIM (10HC / 25HC Professional Raid Tactics)",
                announce = "[Nazgrim HC] GOLDEN RULE: STOP ALL DPS in Defensive Stance! Kill Order: 1. Warshaman (grip/kick) -> 2. Arcweaver (kick) -> 3. Assassin -> 4. Ironblade. BL at 10% HP!",
                text = [=[|cffffd1008. GENERAL NAZGRIM (10HC / 25HC Professional Raid Tactics)|r
• |cff00ff88Bloodlust & Raid CDs:|r Pop BL at 10% boss HP (when the final extra add wave spawns — off-tank holds adds while DPS burns Nazgrim). Use Healing Tide / Tranquility during |cff66ccffWar Song|r (50% max HP raid hit).
• |cff66ccffPositioning & 10HC/25HC Setup:|r Tank Nazgrim near the center-back so ranged have full room to dodge |cff66ccffHeroic Shockwave|r aftershocks and |cff66ccffRavager|r spinning axes. Assign a dedicated Death Knight / Monk / Rogue to grip and control |cff66ccffKor'kron Warshamans|r away from the boss.
• |cffcc88ffTank & Healer Execution:|r Tanks swap at 3–4 stacks of |cff66ccffSundering Blow|r; active tank MUST use major mitigation for |cff66ccffExecute|r (or off-tank taunts right before Execute hits!). Healers spot-heal |cff66ccffKor'kron Assassin|r fixate targets.
• |cffff9933DPS Priority & Interrupts:|r Kill Order: 1. |cff66ccffKor'kron Warshaman|r (interrupt |cff66ccffEarth Shield|r / |cff66ccffEmpowered Chain Heal|r & kill |cff66ccffHealing Tide Totem|r!) -> 2. |cff66ccffArcweaver|r (interrupt |cff66ccffArcane Shock|r & |cff66ccffMagistrike|r) -> 3. |cff66ccffAssassin|r -> 4. |cff66ccffIronblade|r.
• |cffff4444Heroic Wipe Mechanic (Defensive Stance Rage):|r NEVER hit Nazgrim with direct attacks during |cffff4444Defensive Stance|r — every hit generates 3 Rage, causing Nazgrim to spam lethal |cff66ccffRavagers|r and |cff66ccffWar Songs|r!]=]
            },
        }
    },
        {
        name = "3. The Underhold (9-11)",
        bosses = {
            {
                title = "9. MALKOROK (10HC / 25HC Professional Raid Tactics)",
                announce = "[Malkorok HC] BL on Pull! Split into pie slices (3 in 10HC, 6 in 25HC) and soak EVERY purple Imploding Energy swirl! Run out BEFORE Displaced Energy dispel! Stack in front for Blood Rage!",
                text = [=[|cffffd1009. MALKOROK (10HC / 25HC Professional Raid Tactics)|r
• |cff00ff88Bloodlust & Raid CDs:|r Pop BL on Pull while everyone has full |cff66ccffAncient Miasma|r absorption shields. Rotate major raid healing CDs right after |cff66ccffBreath of Y'Shaarj|r to rebuild full green shields before the next swirl wave!
• |cff66ccffPositioning & 10HC/25HC Setup:|r Divide the circular room into pie slices (10HC: 3 slices with 1 tank + 2–3 players each; 25HC: 6 slices with 3–4 players each). Every player covers their assigned slice so NO purple |cff66ccffImploding Energy|r swirl goes unsoaked!
• |cffcc88ffTank & Healer Execution:|r Tanks swap at 12–15 stacks of |cff66ccffFatal Strike|r (use active mitigation on every |cff66ccffSeismic Slam|r). Healers NEVER dispel |cff66ccffDisplaced Energy|r until the targeted player runs out of the raid (dispelling knocks back & damages nearby allies!).
• |cffff9933DPS Priority & Interrupts:|r Pure single-target burn; root/slow spawned |cff66ccffLiving Corruption|r oozes (Heroic) and cleave them down cleanly without stepping into void zones.
• |cffff4444Heroic Wipe Mechanic (Unsoaked Swirls & Blood Rage):|r Even ONE unsoaked purple swirl detonates for massive raid-wide damage + knockup! During |cff66ccffBlood Rage|r (Phase 2), stack tightly in front of Malkorok to split his cleaves while Tanks rotate Shield Wall / Fortitude / Guardian Spirit!]=]
            },
            {
                title = "10. SPOILS OF PANDARIA (10HC / 25HC Professional Raid Tactics)",
                announce = "[Spoils HC] Split 50/50! Open 1 Massive/Stout + 1-2 Small crates at a time — never flood! Interrupt Ritualist & Amber-Weaver! Drop Set to Blow bombs at the back wall!",
                text = [=[|cffffd10010. SPOILS OF PANDARIA (10HC / 25HC Professional Raid Tactics)|r
• |cff00ff88Bloodlust & Raid CDs:|r Pop BL in Room 2 (Mogu + Mantid second quadrant) right as you open the first Massive Pandaren Crate. Use raid healing CDs when multiple |cff66ccffUnstable Sparks|r or |cff66ccffCrimson Reconstitution|r pulses overlap.
• |cff66ccffPositioning & 10HC/25HC Setup:|r Split evenly into two balanced teams (10HC: 1 Tank + 1 Healer + 3 DPS per quadrant; 25HC: 1 Tank + 2–3 Healers + 8–9 DPS per quadrant). Never open more than 1 Massive/Stout crate + 1–2 Small crates at the same time!
• |cffcc88ffTank & Healer Execution:|r Tank faces |cff66ccffModified Anima Golems|r & |cff66ccffStone Statues|r away from melee; healers stand inside green |cff66ccffJade Spirit|r zones (from Pandaren crates) for massive mana regen + haste!
• |cffff9933DPS Priority & Interrupts:|r Kill Order: 1. |cff66ccffUnstable Sparks|r (Heroic — spawn across the gate when the other team kills big mobs; instant-cast |cff66ccffSupernova|r wipes the room if not killed in 12s!) -> 2. |cff66ccffMogu Shadow Ritualist|r (interrupt |cff66ccffTorment|r) -> 3. |cff66ccffMantid Amber-Weaver|r (interrupt |cff66ccffResidue|r heal).
• |cffff4444Heroic Wipe Mechanic (Set to Blow Bombs & Lever):|r Run |cff66ccffSet to Blow|r bombs to the back corner away from melee before they detonate! As soon as your side reaches 50 Energy, click the lever immediately!]=]
            },
            {
                title = "11. THOK THE BLOODTHIRSTY (10HC / 25HC Professional Raid Tactics)",
                announce = "[Thok HC] BL on Pull! Stack behind boss & push P1 to 22-28 stacks using Paladin Devo Aura + BoP on healers! Kite fixate along long corridor -> open cages (Scorpion -> Yeti -> Bats)!",
                text = [=[|cffffd10011. THOK THE BLOODTHIRSTY (10HC / 25HC Professional Raid Tactics)|r
• |cff00ff88Bloodlust & Raid CDs:|r Pop BL on Pull! Chain Paladin |cff66ccffDevotion Aura|r + |cff66ccffHand of Protection|r (BoP) on healers above 10 stacks so |cff66ccffDeafening Screech|r cannot interrupt casts — push Phase 1 to 22–28 stacks before splitting!
• |cff66ccffPositioning & 10HC/25HC Setup:|r Stack tightly behind Thok in Phase 1 (10HC: 10+ players grouped; 25HC: 20+ players grouped) so Thok stays in Phase 1 instead of triggering early Frenzy! In Phase 2, spread along the sides while the fixated player kites Thok down the long center aisle.
• |cffcc88ffTank & Healer Execution:|r Tanks swap at 3 stacks of |cff66ccffPanic|r (P1) and 3 stacks of |cff66ccffAcid Breath / Frost Breath / Scorching Breath|r after opening cages. Healers use instant casts (Rejuv, Renew, Holy Shock, Riptide, Uplift) between Screeches.
• |cffff9933DPS Priority & Interrupts:|r Kill the |cff66ccffKor'kron Jailer|r immediately in Phase 2, loot the key, and open cages in order: 1. |cff66ccffAkolik (Scorpion)|r -> 2. |cff66ccffWaterspeaker Gorai (Yeti)|r -> 3. |cff66ccffMontak (Fire)|r.
• |cffff4444Heroic Wipe Mechanic (Cave Bats & Yeti Charge):|r On Heroic, opening the 3rd cage spawns a pack of |cff66ccffCave Bats|r — off-tank picks them up and DPS AoE-stuns/cleaves them down immediately before healers get overwhelmed!]=]
            },
        }
    },
    {
        name = "4. Downfall (12-14)",
        bosses = {
            {
                title = "12. SIEGECRAFTER BLACKFUSE (10HC / 25HC Professional Raid Tactics)",
                announce = "[Blackfuse HC] BL on Pull! Belt Team (2 in 10HC, 4-5 in 25HC): Always kill Missile Turret or Crawler Mines (never leave Mines + Laser together!). Tank swap at 3-4 Electrostatic Charge stacks!",
                text = [=[|cffffd10012. SIEGECRAFTER BLACKFUSE (10HC / 25HC Professional Raid Tactics)|r
• |cff00ff88Bloodlust & Raid CDs:|r Pop BL on Pull to push heavy boss damage before the first Conveyor Belt wave lands. Rotate raid healing CDs during |cff66ccffOvercharged Electromagnet|r + |cff66ccffShockwave Missile|r overlaps.
• |cff66ccffConveyor Belt Setup (10HC vs 25HC):|r 10HC: Assign 2 high-burst DPS (Hunter / Mage / Warrior / Rogue) to jump into the pipe on every belt wave. 25HC: Assign 4–5 DPS (or two rotating groups of 4). Belt Kill Priority: Always destroy |cff66ccffDeactivated Missile Turret|r or |cff66ccffCrawler Mines|r (NEVER allow Overcharged Mines + Laser Turret at the same time!).
• |cffcc88ffTank & Healer Execution:|r Tanks swap at 3–4 stacks of |cff66ccffElectrostatic Charge|r; active tank uses heavy mitigation during |cff66ccffAutomatic Repair Beam|r (boss gains +100% damage for 15s, tank deals +200% damage to boss & Shredders!).
• |cffff9933DPS Priority & Interrupts:|r Stun, root, and knock back |cff66ccffCrawler Mines|r on the main platform before they reach their fixated targets; kill |cff66ccffAutomated Shredders|r fast (tank brings Shredder into boss cleave!).
• |cffff4444Heroic Wipe Mechanic (Superheated Laser Maze & Electromagnet):|r Dodge |cff66ccffSuperheated|r fire lines cleanly while moving as a group during |cff66ccffMagnetic Crush|r push/pull!]=]
            },
            {
                title = "13. PARAGONS OF THE KLAXXI (10HC / 25HC Professional Raid Tactics)",
                announce = "[Paragons HC] Kill Order: 1. Rik'kal -> 2. Skeer -> 3. Korven -> 4. Hisek (LUST & soak Aim line!) -> 5. Xaril -> 6. Iyyokuk -> 7. Kaz'tik -> 8. Kil'ruk -> 9. Ka'roz!",
                text = [=[|cffffd10013. PARAGONS OF THE KLAXXI (10HC / 25HC Professional Raid Tactics)|r
• |cff00ff88Bloodlust & Raid CDs:|r Pop BL when |cff66ccffKorven the Prime|r (50% Amber shield!) or |cff66ccffHisek the Swarmkeeper|r drops down. Rotate raid CDs during |cff66ccffToxic Injection|r catalysts and |cff66ccffAim|r soaks.
• |cff66ccffHeroic Kill Order (10HC & 25HC):|r Focus ONE Paragon at a time (they heal to full when one dies!): 1. |cff66ccffRik'kal|r (Parasites) -> 2. |cff66ccffSkeer|r (Bloods) -> 3. |cff66ccffKorven|r (Amber) -> 4. |cff66ccffHisek|r (Aim) -> 5. |cff66ccffXaril|r (Catalysts) -> 6. |cff66ccffIyyokuk|r -> 7. |cff66ccffKaz'tik|r -> 8. |cff66ccffKil'ruk|r -> 9. |cff66ccffKa'roz|r.
• |cffcc88ffTank & Healer Execution:|r Tank 1 holds Rik'kal + Korven (use major CD on |cff66ccffShield Bash / Vicious Assault|r); Tank 2 holds Skeer + Kil'ruk. When Rik'kal dies, one Tank/DPS takes the |cff66ccffScorpion buff|r to eat |cff66ccffAmber Parasites|r!
• |cffff9933DPS Priority & Interrupts:|r Hard-switch to |cff66ccffBloods|r (Skeer) before they reach a Paragon; break |cff66ccffAmber|r encasement on Korven/targets immediately; free players charmed by |cff66ccffMesmerize|r (Kaz'tik).
• |cffff4444Heroic Wipe Mechanic (Hisek Aim Line & Fiery Edge):|r When Hisek casts |cff66ccffAim|r, form a straight single-file line between Hisek and the marked player (10HC: 3–4 players soak; 25HC: 7–8 players soak) so the shot doesn't one-shot the target!]=]
            },
            {
                title = "14. GARROSH HELLSCREAM (10HC / 25HC Professional Raid Tactics)",
                announce = "[Garrosh HC] P1: Cleave Warbringers into Iron Star, kick Farseer! P2/P3: Stack tight on boss -> kick Touch of Y'Shaarj MC immediately! Spread 8+ yds for Empowered Whirling! P4: BL + 5-man Malice soak!",
                text = [=[|cffffd10014. GARROSH HELLSCREAM (10HC / 25HC Professional Raid Tactics)|r
• |cff00ff88Bloodlust & Raid CDs:|r Pop BL in Phase 3 (around 35% HP before Empowered Whirling Corruption) OR at the start of Phase 4 (Heroic Stormwind Realm) to burn Garrosh before the 2nd Manifestation!
• |cff66ccffPositioning & 10HC/25HC Setup:|r P1: Stack tightly in melee so |cff66ccffKor'kron Warbringers|r get cleaved down and knocked into the rolling |cff66ccffIron Star|r (assign 2 ranged DPS to kill one Siege Engineer each wave). Jade Temple Intermission: Split into 5 groups of 2 (10HC) or 5 groups of 5 (25HC) to grab all golden damage-reduction orbs!
• |cffcc88ffTank & Healer Execution:|r Tanks swap at 3–4 stacks of |cff66ccffGripping Despair / Empowered Gripping Despair|r (watch out for the exploding shadow burst when stacks expire!). In P2/P3, stack tightly behind Garrosh so |cff66ccffDesecrated Weapons|r drop cleanly along the outer rim.
• |cffff9933DPS Priority & Interrupts:|r P1: Interrupt |cff66ccffFarseer Wolf Rider|r |cff66ccffAncestral Chain Heal|r immediately! P2/P3: When Garrosh casts |cff66ccffTouch of Y'Shaarj|r (Mind Control), AoE-stun and interrupt EVERY MC within 1 second before they spread!
• |cffff4444Heroic Wipe Mechanic (Empowered Whirling & P4 Malice 4):|r During |cff66ccffEmpowered Whirling Corruption|r (P3), spread 8+ yds apart and solo-kill your spawned Sha add (never let two Sha adds die next to each other!). In Phase 4 (Heroic), assign a 5-player soak group for |cff66ccffMalice|r (rotate out at 2 stacks of |cff66ccffMalicious Blast|r) and kite |cff66ccffBombardment|r fire together into the Iron Star to stun Garrosh!]=]
            },
        }
    },
}

function TG:OpenSoOCheatSheet()
    if TG.SoOCheatFrame then TG.SoOCheatFrame:Show(); return end
    local f = CreateFrame("Frame", "TwinGearSoOCheatFrame", UIParent)
    f:SetSize(770, 560)
    f:SetPoint("CENTER", UIParent, "CENTER", 0, 15)
    f:SetFrameStrata("HIGH")
    f:SetToplevel(true)
    f:SetFrameLevel(2)
    f:SetClampedToScreen(true)
    f:EnableMouse(true)
    f:SetMovable(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    f:SetBackdrop({ bgFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", edgeFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", tile = false, edgeSize = 1, insets = { left = 1, right = 1, top = 1, bottom = 1 } })
    f:SetBackdropColor(0.03, 0.04, 0.08, 0.99)
    f:SetBackdropBorderColor(0.88, 0.70, 0.28, 1.0)
    if TG.AddCorners then TG:AddCorners(f, 52, 4) end

    local DIFFS = {
        { key = "LFR",  tag = "LFR",  label = "|cff66ccffLFR (25)|r",      desc = "|cff66ccff[LFR 25-MAN]|r Forgiving mechanics, no Heroic abilities. Focus on basic kill order, BL timing & avoiding big swirls/beams." },
        { key = "FLEX", tag = "Flex", label = "|cff00ff88Flex (10-25)|r", desc = "|cff00ff88[FLEX 10–25 MAN]|r Scales HP & damage per player (bring 14+ or 18+ for smooth breakpoints). Same mechanics as Normal — NO Heroic-only mechanics!" },
        { key = "10N",  tag = "10N",  label = "|cffffd10010 Normal|r",    desc = "|cffffd100[10-MAN NORMAL]|r Tight 10-man groups (2 DPS on Norushen orbs, 1 Tank + 1 Heal + 2-3 DPS on Galakras towers). NO Heroic-only mechanics!" },
        { key = "25N",  tag = "25N",  label = "|cffffd10025 Normal|r",    desc = "|cffffd100[25-MAN NORMAL]|r Larger 25-man groups (4-5 DPS on Norushen orbs, 5-6 DPS on Galakras towers). NO Heroic-only mechanics!" },
        { key = "10HC", tag = "10HC", label = "|cffff663310 Heroic|r",    desc = "|cffff6633[10-MAN HEROIC]|r Full Heroic mechanics active! Tighter personal responsibility (2 Sha prison pads, 3 pie slices on Malkorok, 2 belt DPS on Blackfuse)." },
        { key = "25HC", tag = "25HC", label = "|cffff444425 Heroic|r",    desc = "|cffff4444[25-MAN HEROIC]|r Full Heroic mechanics active! Higher raid CD coordination (4 Sha prison pads, 6 pie slices on Malkorok, 4-5 belt DPS on Blackfuse)." },
    }
    f.__diffIdx = 6
    f.__wingIdx = 1

    local function MakeFlatBtn(parent, label, w, h)
        local b = CreateFrame("Button", nil, parent)
        b:SetSize(w, h)
        b:SetFrameLevel(parent:GetFrameLevel() + 8)
        b:SetBackdrop({ bgFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", edgeFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", tile = false, edgeSize = 1 })
        b:SetBackdropColor(0.09, 0.11, 0.18, 1.0)
        b:SetBackdropBorderColor(0.88, 0.70, 0.28, 0.85)
        local fs = b:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        fs:SetPoint("CENTER"); fs:SetText(label); b.Text = fs
        b:SetScript("OnEnter", function(self) self:SetBackdropBorderColor(1, 0.88, 0.35, 1) end)
        b:SetScript("OnLeave", function(self) self:SetBackdropBorderColor(0.88, 0.70, 0.28, 0.85) end)
        return b
    end

    local function GetFlexTier()
        local n = (GetNumGroupMembers and GetNumGroupMembers()) or 0
        if n >= 18 then
            return 3, n .. "m", "25-Man scale"
        elseif n >= 14 then
            return 2, n .. "m", "14+ scale"
        elseif n >= 10 then
            return 1, n .. "m", "10-Man scale"
        else
            return 2, "10-25m", "scales by raid size"
        end
    end

    local lastAnnounceTime = 0
    local function PostBossAnnounce(announceMsg)
        local now = GetTime and GetTime() or 0
        if (now - lastAnnounceTime) < 3.0 then return end
        lastAnnounceTime = now
        local d = DIFFS[f.__diffIdx] or DIFFS[6]
        local dTag = d.tag
        local sliceTxt, orbTxt, towerTxt, padTxt, beltTxt, jtTxt, maliceTxt = "3-4/slice", "4-5 DPS on orbs", "1T+1-2H+5-6DPS towers", "4 prison pads", "4-5 belt DPS", "5x5 Jade orbs", "5-man Malice soak"
        if d.key == "10HC" or d.key == "10N" then
            sliceTxt, orbTxt, towerTxt, padTxt, beltTxt, jtTxt, maliceTxt = "1-2/slice", "2 DPS on orbs", "1T+1H+2-3DPS towers", "2 prison pads", "2 belt DPS", "5x2 Jade orbs", "3-man Malice soak"
        elseif d.key == "FLEX" then
            local tier, fTag = GetFlexTier()
            dTag = "Flex " .. fTag
            if tier == 3 then
                sliceTxt, orbTxt, towerTxt, beltTxt, jtTxt = "3-4/slice", "4 DPS on orbs", "1T+2H+4-5DPS towers", "3-4 belt DPS", "5x4 Jade orbs"
            elseif tier == 2 then
                sliceTxt, orbTxt, towerTxt, beltTxt, jtTxt = "2-3/slice", "3 DPS on orbs", "1T+1H+3-4DPS towers", "2-3 belt DPS", "5x3 Jade orbs"
            else
                sliceTxt, orbTxt, towerTxt, beltTxt, jtTxt = "1-4/slice", "2-4 DPS on orbs", "1T+1-2H+3-5DPS towers", "2-4 belt DPS", "5x2-5 Jade orbs"
            end
        elseif d.key == "LFR" then
            sliceTxt, orbTxt, towerTxt, beltTxt, jtTxt = "spread loose", "3-4 DPS on orbs", "1T+2H+5DPS towers", "3-4 belt DPS", "5x5 Jade orbs"
        end

        local out = tostring(announceMsg or ""):gsub(" HC%]", " " .. dTag .. "]")
        -- Adapt player counts per difficulty
        out = out:gsub("BL on Pull!", "BL on Pull (" .. sliceTxt .. ")!")
        out = out:gsub("Send 2 DPS into orbs", "Send " .. orbTxt)
        out = out:gsub("2%/4 prison pads", padTxt)
        out = out:gsub("Tower team:", "Towers (" .. towerTxt .. "):")
        out = out:gsub("3%/6 pie slices", sliceTxt)
        out = out:gsub("pie slices %(3 in 10HC, 6 in 25HC%)", "pie slices (" .. sliceTxt .. ")")
        out = out:gsub("%(3 in 10HC, 6 in 25HC%)", "(" .. sliceTxt .. ")")
        out = out:gsub("Belt DPS:", "Belt (" .. beltTxt .. "):")
        out = out:gsub("5x2%/5x5", jtTxt)
        out = out:gsub("5%-man Malice soak", maliceTxt)

        -- Strip Heroic-only mechanics when LFR / Flex / 10N / 25N is selected
        if d.key ~= "10HC" and d.key ~= "25HC" then
            out = out:gsub("Stop boss DPS at 3%-4 Swelling Corruption stacks %(use AMS/Cloak/Bubble%)%. ", "")
            out = out:gsub("Use 40%%+ personal DR CD at 2s left on Iron Prison!", "Dodge Falling Ash & drop Foul Stream on edges!")
            out = out:gsub("Stack in pairs for Mark of Arrogance!", "Dispel Mark of Arrogance when Pride is low!")
            out = out:gsub("Kill Siege Engineer before Iron Star!", "Cleave Warbringers & kick Farseer!")
            out = out:gsub(" + " .. maliceTxt .. "!", "!")
        end

        if #out > 245 then
            out = out:sub(1, 242) .. "..."
        end
        local chan = "SAY"
        if IsInRaid and IsInRaid() then
            chan = (UnitIsGroupLeader("player") or UnitIsGroupAssistant("player")) and "RAID_WARNING" or "RAID"
        elseif IsInGroup and IsInGroup() then
            chan = "PARTY"
        end
        SendChatMessage(out, chan)
    end

    local title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("TOP", 0, -14)
    title:SetText("|cffffd100Siege of Orgrimmar • Raid Tactics (LFR / Flex / 10 & 25 N & HC)|r")

    local backBtn = MakeFlatBtn(f, "< Guides", 76, 22)
    backBtn:SetPoint("TOPLEFT", 12, -10)
    backBtn:SetScript("OnClick", function() f:Hide(); if TG.OpenBookHub then TG:OpenBookHub() end end)

    local closeBtn = MakeFlatBtn(f, "X", 24, 22)
    closeBtn:SetPoint("TOPRIGHT", -10, -10)
    closeBtn:SetScript("OnClick", function() f:Hide() end)

    f.__shaded = false
    local shadeBtn = MakeFlatBtn(f, "-", 24, 22)
    shadeBtn:SetPoint("RIGHT", closeBtn, "LEFT", -4, 0)

    local miniBar = CreateFrame("Button", nil, UIParent)
    miniBar:SetSize(201, 20)
    miniBar:SetFrameStrata("HIGH")
    miniBar:SetToplevel(true)
    miniBar:SetClampedToScreen(true)
    miniBar:EnableMouse(true)
    miniBar:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    miniBar:SetMovable(true)
    miniBar:RegisterForDrag("LeftButton")
    miniBar:SetScript("OnDragStart", function(self)
        if TwinGearDB and TwinGearDB.sooMiniLocked then return end
        self:StartMoving()
    end)
    miniBar:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        TwinGearDB = TwinGearDB or {}
        local l, t = self:GetLeft(), self:GetTop()
        if l and t then
            TwinGearDB.sooMiniPos = { left = l, top = t }
        end
    end)
    miniBar:SetBackdrop({ bgFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", edgeFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", tile = false, edgeSize = 1, insets = { left = 1, right = 1, top = 1, bottom = 1 } })
    miniBar:SetBackdropColor(0.04, 0.05, 0.09, 0.96)
    miniBar:SetBackdropBorderColor(0.88, 0.70, 0.28, 1.0)
    miniBar:Hide()

    local mTxt = miniBar:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    mTxt:SetPoint("CENTER", miniBar, "CENTER", 9, 0)
    mTxt:SetJustifyH("CENTER")

    local mIcon = miniBar:CreateTexture(nil, "ARTWORK")
    mIcon:SetSize(14, 14); mIcon:SetPoint("RIGHT", mTxt, "LEFT", -6, 0)
    mIcon:SetTexture("Interface\\Icons\\INV_Misc_Book_11")
    mIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    mTxt:SetText("|cffffd100SoO Tactics|r |cff88aacc(Open)|r")

    local function ShowMiniTip(self)
        local locked = TwinGearDB and TwinGearDB.sooMiniLocked
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOM", 0, -4)
        GameTooltip:ClearLines()
        GameTooltip:AddLine("|cffffd100SoO 14/14 Raid Tactics|r")
        GameTooltip:AddDoubleLine("Left-Click:", "Expand Full Window", 1, 1, 1, 0, 1, 0.53)
        if locked then
            GameTooltip:AddDoubleLine("Left-Click & Hold:", "Locked (cannot move)", 1, 1, 1, 0.65, 0.65, 0.65)
            GameTooltip:AddDoubleLine("Right-Click:", "Locked (Click to Unlock Mini Bar)", 1, 1, 1, 1, 0.3, 0.3)
        else
            GameTooltip:AddDoubleLine("Left-Click & Hold:", "Move Mini Bar", 1, 1, 1, 0.85, 0.85, 0.85)
            GameTooltip:AddDoubleLine("Right-Click:", "Unlocked (Click to Lock Mini Bar)", 1, 1, 1, 0, 1, 0)
        end
        if not GameTooltip.__tgSolidBg then
            local bg = GameTooltip:CreateTexture(nil, "BACKGROUND", nil, -8); bg:SetAllPoints(GameTooltip); bg:SetTexture(0.02, 0.03, 0.06, 0.98); GameTooltip.__tgSolidBg = bg
        end
        GameTooltip:Show()
    end

    local function ApplySavedMiniPos()
        miniBar:ClearAllPoints()
        local saved = TwinGearDB and TwinGearDB.sooMiniPos
        if saved and saved.left and saved.top then
            miniBar:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", saved.left, saved.top)
        else
            local eff = f:GetEffectiveScale()
            local left = (f:GetLeft() or 20) * eff
            local top = (f:GetTop() or 600) * eff
            miniBar:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", left, top)
        end
    end

    local function CollapseToMini()
        f:Hide()
        ApplySavedMiniPos()
        miniBar:Show()
    end

    local function ExpandFromMini()
        GameTooltip:Hide()
        miniBar:Hide()
        local targetScale = (TwinGearDB and TwinGearDB.bookScale) or 1.45
        if targetScale < 0.85 then targetScale = 1.45 end
        f:SetScale(targetScale)
        f:SetSize(770, 560)
        f:ClearAllPoints()
        f:SetPoint("CENTER", UIParent, "CENTER", 0, 20)
        f:Show()
    end

    shadeBtn:SetScript("OnClick", CollapseToMini)
    miniBar:SetScript("OnClick", function(self, btn)
        if btn == "RightButton" then
            TwinGearDB = TwinGearDB or {}
            TwinGearDB.sooMiniLocked = not TwinGearDB.sooMiniLocked
            if GameTooltip:IsOwned(self) then ShowMiniTip(self) end
            return
        end
        ExpandFromMini()
    end)
    miniBar:SetScript("OnEnter", function(s)
        s:SetBackdropBorderColor(1, 0.88, 0.35, 1)
        ShowMiniTip(s)
    end)
    miniBar:SetScript("OnLeave", function(s)
        s:SetBackdropBorderColor(0.88, 0.70, 0.28, 1.0)
        GameTooltip:Hide()
    end)

    f.DiffBtns = {}
    local diffLabel = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    diffLabel:SetPoint("TOPLEFT", 18, -44)
    diffLabel:SetText("|cffffd100Difficulty:|r")

    local diffBanner = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    diffBanner:SetPoint("TOPLEFT", 18, -68)
    diffBanner:SetPoint("TOPRIGHT", -18, -68)
    diffBanner:SetJustifyH("LEFT")

    local midLine = f:CreateTexture(nil, "ARTWORK")
    midLine:SetPoint("TOPLEFT", 16, -118); midLine:SetPoint("TOPRIGHT", -16, -118); midLine:SetHeight(1)
    midLine:SetTexture(0.88, 0.70, 0.28, 0.35)

    local sf = CreateFrame("ScrollFrame", "TwinGearSoOCheatScroll", f, "UIPanelScrollFrameTemplate")
    sf:SetPoint("TOPLEFT", 18, -124); sf:SetPoint("BOTTOMRIGHT", -34, 18)
    sf:SetFrameLevel(f:GetFrameLevel() + 5)
    local content = CreateFrame("Frame", nil, sf)
    content:SetSize(710, 1200); content:SetFrameLevel(sf:GetFrameLevel() + 1); sf:SetScrollChild(content)

    f:EnableMouseWheel(true)
    f:SetScript("OnMouseWheel", function(_, delta)
        local cur = sf:GetVerticalScroll()
        local maxS = sf:GetVerticalScrollRange()
        sf:SetVerticalScroll(math.max(0, math.min(maxS, cur - (delta * 42))))
    end)

    f.BossBlocks = {}
    f.Tabs = {}
    local function RefreshView()
        local d = DIFFS[f.__diffIdx] or DIFFS[6]
        local isHC = (d.key == "10HC" or d.key == "25HC")
        for i, db in ipairs(f.DiffBtns) do
            if i == f.__diffIdx then
                db:SetBackdropColor(0.22, 0.18, 0.08, 1.0); db:SetBackdropBorderColor(0.95, 0.78, 0.30, 1.0)
            else
                db:SetBackdropColor(0.08, 0.10, 0.16, 1.0); db:SetBackdropBorderColor(0.30, 0.34, 0.45, 0.8)
            end
        end
        diffBanner:SetText(d.desc)

        local idx = f.__wingIdx
        for i, tb in ipairs(f.Tabs) do
            if i == idx then
                tb:SetBackdropColor(0.22, 0.18, 0.08, 1.0); tb:SetBackdropBorderColor(0.95, 0.78, 0.30, 1.0); tb.Text:SetTextColor(1, 0.85, 0.25)
            else
                tb:SetBackdropColor(0.08, 0.10, 0.16, 1.0); tb:SetBackdropBorderColor(0.30, 0.34, 0.45, 0.8); tb.Text:SetTextColor(0.80, 0.82, 0.88)
            end
        end
        for _, blk in ipairs(f.BossBlocks) do blk:Hide() end
        local wing = SOO_WINGS[idx]
        local yOff = -4
        for bIdx, bData in ipairs(wing.bosses) do
            local blk = f.BossBlocks[bIdx]
            if not blk then
                blk = CreateFrame("Frame", nil, content)
                blk:SetWidth(702)
                blk:SetFrameLevel(content:GetFrameLevel() + 2)
                blk:SetBackdrop({ bgFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", edgeFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", tile = false, edgeSize = 1 })
                blk:SetBackdropColor(0.05, 0.07, 0.13, 0.92)
                blk:SetBackdropBorderColor(0.88, 0.70, 0.28, 0.40)

                local postBtn = MakeFlatBtn(blk, "|cff00ff88Post to /raid|r", 104, 20)
                postBtn:SetPoint("TOPRIGHT", -8, -5)
                blk.PostBtn = postBtn

                local hdr = blk:CreateFontString(nil, "OVERLAY", "GameFontNormal")
                hdr:SetPoint("TOPLEFT", 12, -9)
                hdr:SetWidth(555)
                hdr:SetJustifyH("LEFT")
                blk.Header = hdr

                local sep = blk:CreateTexture(nil, "ARTWORK")
                sep:SetPoint("TOPLEFT", 10, -29)
                sep:SetPoint("TOPRIGHT", -10, -29)
                sep:SetHeight(1)
                sep:SetTexture(0.88, 0.70, 0.28, 0.28)

                local fs = blk:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
                fs:SetPoint("TOPLEFT", 12, -36)
                fs:SetWidth(678)
                fs:SetJustifyH("LEFT")
                fs:SetSpacing(5.0)
                blk.Text = fs
                f.BossBlocks[bIdx] = blk
            end
            blk:ClearAllPoints()
            blk:SetPoint("TOPLEFT", 2, yOff)
            local displayTxt = bData.text:gsub("%(10HC / 25HC Professional Raid Tactics%)", "(" .. d.tag .. " Raid Tactics)")
            local is10 = (d.key == "10N" or d.key == "10HC")
            local is25 = (d.key == "25N" or d.key == "25HC")
            if is10 then
                displayTxt = displayTxt:gsub("10HC: ([^;\)]+); 25HC: [^\)]+", "10-Man: %1")
                displayTxt = displayTxt:gsub("10HC Orb Order: ([^\.]+)\. 25HC Orb Order: [^\.]+\.", "10-Man Orb Order: %1.")
                displayTxt = displayTxt:gsub("10HC Tower Team: ([^\.]+)\. 25HC Tower Team: [^\.]+\.", "10-Man Tower Team: %1.")
                displayTxt = displayTxt:gsub("10HC: ([^,]+), 25HC: [^\)]+", "10-Man: %1")
                displayTxt = displayTxt:gsub("10HC: ([^\)]+) or 25HC: [^\)]+", "10-Man: %1")
            elseif is25 then
                displayTxt = displayTxt:gsub("10HC: [^;\)]+; 25HC: ([^\)]+)", "25-Man: %1")
                displayTxt = displayTxt:gsub("10HC Orb Order: [^\.]+\. 25HC Orb Order: ([^\.]+)\.", "25-Man Orb Order: %1.")
                displayTxt = displayTxt:gsub("10HC Tower Team: [^\.]+\. 25HC Tower Team: ([^\.]+)\.", "25-Man Tower Team: %1.")
                displayTxt = displayTxt:gsub("10HC: [^,]+, 25HC: ([^\)]+)", "25-Man: %1")
                displayTxt = displayTxt:gsub("10HC: [^\)]+ or 25HC: ([^\)]+)", "25-Man: %1")
            elseif d.key == "FLEX" then
                local fTag = select(2, GetFlexTier())
                displayTxt = displayTxt:gsub("10HC: ([^;\)]+); 25HC: ([^\)]+)", "Flex (" .. fTag .. "): 10m: %1 | 25m: %2")
                displayTxt = displayTxt:gsub("10HC: ([^,]+), 25HC: ([^\)]+)", "Flex (" .. fTag .. "): 10m: %1 | 25m: %2")
                displayTxt = displayTxt:gsub("10HC: ([^\)]+) or 25HC: ([^\)]+)", "Flex (" .. fTag .. "): 10m: %1 | 25m: %2")
            elseif d.key == "LFR" then
                displayTxt = displayTxt:gsub("10HC: [^;\)]+; 25HC: [^\)]+", "LFR (25): relaxed spacing, forgiving damage")
                displayTxt = displayTxt:gsub("10HC: [^,]+, 25HC: [^\)]+", "LFR (25): relaxed spacing, forgiving damage")
                displayTxt = displayTxt:gsub("10HC: [^\)]+ or 25HC: [^\)]+", "LFR (25): relaxed spacing, forgiving damage")
            end
            if not isHC then
                local note = (d.key == "LFR")
                    and "• |cff66ccffLFR Difficulty Note:|r Heroic-only mechanics are disabled and damage is heavily reduced — focus on basic add priority, BL timing & avoiding beams/swirls!"
                    or "• |cff00ff88" .. d.tag .. " Difficulty Note:|r Heroic-only mechanics are disabled on " .. d.tag .. " — execute the positioning, tank swaps & interrupts above!"
                displayTxt = displayTxt:gsub("• |cffff4444Heroic Wipe Mechanic[^\n]+", note)
            end
            local firstLine, restBody = displayTxt:match("^([^\n]+)\n(.*)$")
            blk.Header:SetText(firstLine or "")
            blk.Text:SetText(restBody or displayTxt)
            blk.PostBtn:SetScript("OnClick", function() PostBossAnnounce(bData.announce) end)
            local h = math.max(104, (blk.Text:GetStringHeight() or 80) + 46)
            blk:SetHeight(h)
            blk:Show()
            yOff = yOff - (h + 12)
        end
        content:SetHeight(math.max(420, math.abs(yOff) + 16))
        sf:SetVerticalScroll(0)
    end

    for i, d in ipairs(DIFFS) do
        local db = MakeFlatBtn(f, d.label, 106, 20)
        db:SetPoint("TOPLEFT", 86 + (i - 1) * 111, -40)
        db:SetScript("OnClick", function() f.__diffIdx = i; RefreshView() end)
        f.DiffBtns[i] = db
    end

    for i, w in ipairs(SOO_WINGS) do
        local tb = CreateFrame("Button", nil, f)
        tb:SetSize(180, 24)
        tb:SetPoint("TOPLEFT", 16 + (i - 1) * 185, -88)
        tb:SetFrameLevel(f:GetFrameLevel() + 8)
        tb:SetBackdrop({ bgFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", edgeFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", tile = false, edgeSize = 1 })
        local fs = tb:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        fs:SetPoint("CENTER"); fs:SetText(w.name); tb.Text = fs
        tb:SetScript("OnClick", function() f.__wingIdx = i; RefreshView() end)
        f.Tabs[i] = tb
    end

    local initScale = (TwinGearDB and TwinGearDB.sooScale) or 1.45
    f:SetScale(initScale)

    local sizer = CreateFrame("Button", nil, f)
    sizer:SetSize(20, 20); sizer:SetPoint("BOTTOMRIGHT", -3, 3); sizer:SetFrameLevel(f:GetFrameLevel() + 12); sizer:EnableMouse(true)
    local sTex = sizer:CreateTexture(nil, "OVERLAY"); sTex:SetAllPoints(); sTex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up"); sTex:SetVertexColor(0.95, 0.78, 0.30, 1.0)
    sizer:SetNormalTexture(sTex); sizer:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight"); sizer:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
    if sizer:GetHighlightTexture() then sizer:GetHighlightTexture():SetVertexColor(1.0, 0.88, 0.35, 1.0) end
    if sizer:GetPushedTexture() then sizer:GetPushedTexture():SetVertexColor(1.0, 0.85, 0.25, 1.0) end

    local function ShowSoOSizerTip(self)
        local pct = math.floor(f:GetScale() * 100 + 0.5)
        GameTooltip:SetOwner(self, "ANCHOR_TOPLEFT")
        GameTooltip:ClearLines()
        GameTooltip:AddLine("Resize Window", 1, 0.82, 0)
        GameTooltip:AddDoubleLine("Left-Drag:", "Resize window", 1, 1, 1, 0.8, 0.8, 0.8)
        if pct >= 145 then
            GameTooltip:AddDoubleLine("Right-Click:", "Reset to 100%", 1, 1, 1, 0.8, 0.8, 0.8)
        else
            GameTooltip:AddDoubleLine("Right-Click:", "Maximize to 145%", 1, 1, 1, 0.8, 0.8, 0.8)
        end
        GameTooltip:AddDoubleLine("Current Scale:", pct .. "%", 1, 1, 1, 0, 1, 0)
        if not GameTooltip.__tgSolidBg then
            local bg = GameTooltip:CreateTexture(nil, "BACKGROUND", nil, -8)
            bg:SetAllPoints(GameTooltip)
            bg:SetTexture(0.02, 0.03, 0.06, 0.98)
            GameTooltip.__tgSolidBg = bg
        end
        GameTooltip:Show()
    end
    sizer:SetScript("OnEnter", function(self) ShowSoOSizerTip(self) end)
    sizer:SetScript("OnLeave", function() GameTooltip:Hide() end)
    sizer:RegisterForClicks("LeftButtonDown", "RightButtonUp")
    sizer:SetScript("OnMouseDown", function(_, btn)
        if btn ~= "LeftButton" then return end
        local sx, sy = GetCursorPosition(); local ss = f:GetScale()
        sizer:SetScript("OnUpdate", function()
            local cx, cy = GetCursorPosition()
            local ns = math.max(0.38, math.min(1.45, ss + ((cx - sx) + (sy - cy)) / 420))
            f:SetScale(ns)
            if TwinGearDB then TwinGearDB.sooScale = ns end
            if GameTooltip:IsOwned(sizer) then ShowSoOSizerTip(sizer) end
        end)
    end)
    sizer:SetScript("OnMouseUp", function(_, btn)
        sizer:SetScript("OnUpdate", nil)
        if btn == "RightButton" then
            local pct = math.floor(f:GetScale() * 100 + 0.5)
            local ns = (pct >= 145) and 1.0 or 1.45
            f:SetScale(ns)
            if TwinGearDB then TwinGearDB.sooScale = ns end
            ShowSoOSizerTip(sizer)
        end
    end)

    if UISpecialFrames then
        local found = false
        for _, fn in ipairs(UISpecialFrames) do if fn == "TwinGearSoOCheatFrame" then found = true; break end end
        if not found then table.insert(UISpecialFrames, "TwinGearSoOCheatFrame") end
    end
    RefreshView()
    TG.SoOCheatFrame = f
end

local function GetOrCreateBookHub()
    if TG.BookHubFrame then return TG.BookHubFrame end
    EnsureDefaultBookTools()

    local hub = CreateFrame("Frame", "TwinGearBookHubFrame", UIParent)
    hub:SetSize(660, 460)
    hub:SetPoint("CENTER", UIParent, "CENTER", 0, 20)
    hub:SetFrameStrata("HIGH")
    hub:SetToplevel(true)
    hub:SetFrameLevel(2)
    hub:SetClampedToScreen(true)
    hub:EnableMouse(true)
    hub:SetMovable(true)
    hub:RegisterForDrag("LeftButton")
    hub:SetScript("OnDragStart", hub.StartMoving)
    hub:SetScript("OnDragStop", hub.StopMovingOrSizing)
    hub:SetBackdrop({ bgFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", edgeFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", tile = false, edgeSize = 1, insets = { left = 1, right = 1, top = 1, bottom = 1 } })
    hub:SetBackdropColor(0.03, 0.04, 0.08, 0.99)
    hub:SetBackdropBorderColor(0.88, 0.70, 0.28, 1.0)
    if TG.AddCorners then TG:AddCorners(hub, 52, 4) end

    local bgTex = hub:CreateTexture(nil, "BACKGROUND")
    bgTex:SetPoint("TOPLEFT", 2, -2); bgTex:SetPoint("BOTTOMRIGHT", -2, 2)
    bgTex:SetTexture((TG.TEX or "Interface\\AddOns\\TwinGear\\Textures\\") .. "TG_Panel.tga")
    bgTex:SetAlpha(0.32)

    local hdr = CreateFrame("Frame", nil, hub)
    hdr:SetPoint("TOPLEFT", 14, -14); hdr:SetPoint("TOPRIGHT", -48, -14); hdr:SetHeight(32)
    hdr:SetFrameLevel(hub:GetFrameLevel() + 5)
    hdr:SetBackdrop({ bgFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", edgeFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", tile = false, edgeSize = 1, insets = { left = 1, right = 1, top = 1, bottom = 1 } })
    hdr:SetBackdropColor(0.08, 0.11, 0.20, 0.98)
    hdr:SetBackdropBorderColor(0.75, 0.58, 0.22, 0.95)

    local title = hdr:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("CENTER", hub, "TOP", 5, -30)
    title:SetText("|cffffd100Guides & Tools|r")

    local hdrIcon = hdr:CreateTexture(nil, "ARTWORK")
    hdrIcon:SetSize(22, 22); hdrIcon:SetPoint("RIGHT", title, "LEFT", -8, 0)
    hdrIcon:SetTexture("Interface\\Icons\\INV_Misc_Book_11")
    hdrIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    local closeBtn = TG:CreateBtn(hub, "X", 28, 32)
    closeBtn:SetPoint("TOPRIGHT", -14, -14); closeBtn:SetFrameLevel(hub:GetFrameLevel() + 10)
    closeBtn:SetScript("OnClick", function() hub:Hide() end)

    local sub = hub:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    sub:SetPoint("TOP", hub, "TOP", 0, -56); sub:SetWidth(600); sub:SetJustifyH("CENTER")
    sub:SetText("|cffd8e2f0Choose what interests you below:|r")

    local topDiv = TG:CreateLine(hub, 624, 0.40); topDiv:SetPoint("TOP", hub, "TOP", 0, -78)
    local botDiv = TG:CreateLine(hub, 624, 0.35); botDiv:SetPoint("BOTTOM", hub, "BOTTOM", 0, 38)

    local footer = hub:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    footer:SetPoint("BOTTOMLEFT", 18, 15)
    footer:SetText("|cff8899aaTwinGear v2.5.1  •  TwinStar MoP 5.4.8 (Siege of Orgrimmar)|r")

    local escHint = hub:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    escHint:SetPoint("BOTTOMRIGHT", -18, 15)
    escHint:SetText("|cffffd100ESC|r |cff8899aato close|r")

    hub.ToolCards = {}
    function hub:RebuildMenu()
        for i, item in ipairs(TG.BookTools) do
            local card = self.ToolCards[i]
            if not card then
                card = CreateFrame("Button", nil, hub)
                card:SetSize(304, 134); card:SetFrameLevel(hub:GetFrameLevel() + 6)
                local col, row = (i - 1) % 2, math.floor((i - 1) / 2)
                card:SetPoint("TOPLEFT", 18 + col * 320, -92 - row * 146)
                card:SetBackdrop({ bgFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", edgeFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", tile = false, edgeSize = 1, insets = { left = 1, right = 1, top = 1, bottom = 1 } })

                local innerBorder = CreateFrame("Frame", nil, card)
                innerBorder:SetPoint("TOPLEFT", 4, -4); innerBorder:SetPoint("BOTTOMRIGHT", -4, 4)
                innerBorder:SetBackdrop({ edgeFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
                card.InnerBorder = innerBorder

                local rowTex = card:CreateTexture(nil, "BACKGROUND")
                rowTex:SetPoint("TOPLEFT", 4, -4); rowTex:SetPoint("BOTTOMRIGHT", -4, 4)
                rowTex:SetTexture((TG.TEX or "Interface\\AddOns\\TwinGear\\Textures\\") .. "TG_Row.tga")
                card.RowTex = rowTex

                local iconFrame = CreateFrame("Frame", nil, card)
                iconFrame:SetSize(38, 38); iconFrame:SetPoint("TOP", card, "TOP", 0, -12)
                iconFrame:SetBackdrop({ bgFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", edgeFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", tile = false, edgeSize = 1, insets = { left = 1, right = 1, top = 1, bottom = 1 } })
                iconFrame:SetBackdropColor(0.02, 0.03, 0.05, 1.0)
                iconFrame:Hide(); card.IconFrame = iconFrame

                local tex = iconFrame:CreateTexture(nil, "ARTWORK")
                tex:SetPoint("TOPLEFT", 2, -2); tex:SetPoint("BOTTOMRIGHT", -2, 2); tex:SetTexCoord(0.08, 0.92, 0.08, 0.92)
                card.Icon = tex

                card.Title = card:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
                card.Title:SetPoint("TOP", card, "TOP", 0, -37); card.Title:SetWidth(276); card.Title:SetJustifyH("CENTER")

                card.Badge = card:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                card.Badge:SetPoint("TOP", card.Title, "BOTTOM", 0, -3); card.Badge:SetWidth(276); card.Badge:SetJustifyH("CENTER")

                card.Sub = card:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                card.Sub:SetPoint("TOP", card.Badge, "BOTTOM", 0, -5); card.Sub:SetWidth(272); card.Sub:SetJustifyH("CENTER"); card.Sub:SetSpacing(2); card.Sub:SetWordWrap(true)

                self.ToolCards[i] = card
            end
            card.Icon:SetTexture(item.icon or "Interface\\Icons\\INV_Misc_Book_09")
            card.Badge:SetText(item.badge or "")
            if item.isReady then
                card.RowTex:SetAlpha(0.80); card.IconFrame:SetBackdropBorderColor(0.95, 0.76, 0.30, 1.0)
                card:SetBackdropColor(0.08, 0.12, 0.21, 0.98); card:SetBackdropBorderColor(0.92, 0.74, 0.28, 1.0)
                card.InnerBorder:SetBackdropBorderColor(0.55, 0.42, 0.16, 0.75)
                card.Title:SetText("|cffffd100" .. item.title .. "|r"); card.Sub:SetText("|cffe2eaf4" .. (item.subtitle or "") .. "|r")
                card:SetScript("OnEnter", function(s) s:SetBackdropColor(0.14, 0.20, 0.32, 1.0); s:SetBackdropBorderColor(1.0, 0.88, 0.42, 1.0); s.InnerBorder:SetBackdropBorderColor(0.95, 0.78, 0.32, 0.95) end)
                card:SetScript("OnLeave", function(s) s:SetBackdropColor(0.08, 0.12, 0.21, 0.98); s:SetBackdropBorderColor(0.92, 0.74, 0.28, 1.0); s.InnerBorder:SetBackdropBorderColor(0.55, 0.42, 0.16, 0.75) end)
            else
                card.RowTex:SetAlpha(0.40); card.IconFrame:SetBackdropBorderColor(0.45, 0.62, 0.85, 0.90)
                card:SetBackdropColor(0.06, 0.09, 0.16, 0.95); card:SetBackdropBorderColor(0.42, 0.58, 0.80, 0.90)
                card.InnerBorder:SetBackdropBorderColor(0.24, 0.34, 0.48, 0.65)
                card.Title:SetText("|cffb8cde6" .. item.title .. "|r"); card.Sub:SetText("|cff96abc4" .. (item.subtitle or "") .. "|r")
                card:SetScript("OnEnter", function(s) s:SetBackdropColor(0.10, 0.15, 0.25, 0.98); s:SetBackdropBorderColor(0.60, 0.80, 1.0, 1.0); s.InnerBorder:SetBackdropBorderColor(0.45, 0.65, 0.88, 0.85) end)
                card:SetScript("OnLeave", function(s) s:SetBackdropColor(0.06, 0.09, 0.16, 0.95); s:SetBackdropBorderColor(0.42, 0.58, 0.80, 0.90); s.InnerBorder:SetBackdropBorderColor(0.24, 0.34, 0.48, 0.65) end)
            end
            card:SetScript("OnClick", function() if item.onClick then item.onClick() end end)
            card:Show()
        end
    end

    hub:RebuildMenu()
    if UISpecialFrames then
        local found = false
        for _, fn in ipairs(UISpecialFrames) do if fn == "TwinGearBookHubFrame" then found = true; break end end
        if not found then table.insert(UISpecialFrames, "TwinGearBookHubFrame") end
    end
    hub:Hide()
    TG.BookHubFrame = hub
    return hub
end

function TG:OpenBookHub() local hub = GetOrCreateBookHub(); hub:RebuildMenu(); hub:Show() end
function TG:ToggleBookHub()
    if TG.BookHubFrame and TG.BookHubFrame:IsShown() then TG.BookHubFrame:Hide()
    elseif TG.TwinStarBookFrame and TG.TwinStarBookFrame:IsShown() then TG.TwinStarBookFrame:Hide()
    else TG:OpenBookHub() end
end
