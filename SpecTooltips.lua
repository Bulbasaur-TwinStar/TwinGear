local _, TG = ...

TG.SpecGuides = {
    ["DRUID_Balance"] = {
        cap = "Caster Spell Hit cap is 15.00% (5100 rating). Expertise counts 1:1 as Spell Hit in MoP 5.4.8.",
        haste = "3706: +1 Moonfire/Sunfire tick | 5273: +2 ticks (5% Haste buff) | 10289: +3 ticks (SoO BiS)",
        prio = "Haste (to 5273 / 10289 BP) > Crit > Mastery. Crit triggers Shooting Stars (instant Starsurge).",
        meta = "Sinister Primal Diamond (+30% Spell Haste proc)",
        reforge = "Reforge excess Hit/Exp (>15%) and Mastery into Haste BP, then Crit."
    },
    ["DRUID_Feral"] = {
        cap = "Melee Hit & Expertise soft cap is 7.50% (2550 rating each) from behind the boss.",
        haste = "Increases energy regen and melee speed. No rigid DoT breakpoints due to dynamic Rip/Rake.",
        prio = "Mastery > Crit > Haste (after 7.5% Hit/Exp). Mastery boosts Rip, Rake & Thrash bleeds.",
        meta = "Capacitive Primal Diamond (Lightning Strike proc)",
        reforge = "Cap 7.5% Hit & 7.5% Expertise first, then reforge Haste into Mastery."
    },
    ["DRUID_Guardian"] = {
        cap = "Hit 7.50% (2550) + Expertise 15.00% (5100) hard cap prevents parries and secures Rage.",
        haste = "Increases melee swings, Rage generation, and RPPM trinket procs.",
        prio = "Hit (7.5%) & Exp (15%) > Crit > Haste > Mastery. Crit fuels Primal Fury (+15 Rage).",
        meta = "Indomitable Primal Diamond (20% physical damage reduction proc)",
        reforge = "Reach 7.5% Hit and 15% Expertise first, then reforge Mastery/Dodge into Crit."
    },
    ["DRUID_Restoration"] = {
        cap = "Healers do not need Hit or Expertise. Spirit scales combat mana regen via Meditation.",
        haste = "3043: +1 Rejuvenation tick (5% buff) | 6652: +1 Wild Growth tick | 13163: +2 Rejuv ticks",
        prio = "Spirit (to comfort) > Haste (to 3043 / 13163 BP) > Mastery > Crit.",
        meta = "Revitalizing Primal Diamond (Free spellcast proc)",
        reforge = "Hit your Haste breakpoint first, tune Spirit for fight length, then stack Mastery."
    },
    ["MAGE_Frost"] = {
        cap = "Caster Spell Hit cap is 15.00% (5100 rating). Expertise counts 1:1 as Spell Hit.",
        haste = "3056: +1 Nether Tempest / Living Bomb tick | 12684: +4 Nether Tempest ticks (5% buff)",
        prio = "Haste > Crit (to 28% Shatter cap) > Mastery. Faster Frostbolts mean more FoF & Brain Freeze.",
        meta = "Sinister Primal Diamond (+30% Spell Haste proc)",
        reforge = "Cap 15% Hit first, then reforge Mastery/excess Crit into Haste."
    },
    ["MAGE_Fire"] = {
        cap = "Caster Spell Hit cap is 15.00% (5100 rating). Expertise counts 1:1 as Spell Hit.",
        haste = "3056: +1 Living Bomb & Combustion tick | 5050: +2 Combustion ticks (5% Haste buff)",
        prio = "Crit > Haste (to 3056 / 5050 BP) > Mastery. Critical Mass multiplies Crit by 1.3x.",
        meta = "Sinister Primal Diamond (+30% Spell Haste proc)",
        reforge = "Cap 15% Hit, hit 3056/5050 Haste BP, then put everything into Crit."
    },
    ["MAGE_Arcane"] = {
        cap = "Caster Spell Hit cap is 15.00% (5100 rating). Expertise counts 1:1 as Spell Hit.",
        haste = "3056: +1 Nether Tempest tick | 9762: +3 Nether Tempest ticks (with 5% Haste buff)",
        prio = "Mastery > Haste > Crit. Mastery (Mana Adept) scales damage with unspent Mana %.",
        meta = "Sinister Primal Diamond (+30% Spell Haste proc)",
        reforge = "Cap 15% Hit first, then reforge Crit into Mastery and Haste."
    },
    ["WARLOCK_Affliction"] = {
        cap = "Caster Spell Hit cap is 15.00% (5100 rating). Expertise counts 1:1 as Spell Hit.",
        haste = "6637: +2 Agony/Corr ticks | 9778: +3 Agony & +2 UA ticks | 13737: +4 Agony ticks (BiS)",
        prio = "Mastery > Haste (to 9778 / 13737 BP) > Crit. Mastery amplifies all DoT damage.",
        meta = "Sinister Primal Diamond (+30% Spell Haste proc)",
        reforge = "Cap 15% Hit, reach your target Haste BP, then stack Mastery."
    },
    ["WARLOCK_Destruction"] = {
        cap = "Caster Spell Hit cap is 15.00% (5100 rating). Expertise counts 1:1 as Spell Hit.",
        haste = "Reduces Incinerate/Chaos Bolt cast time and boosts Burning Ember generation.",
        prio = "Mastery > Crit > Haste (or Haste > Crit on heavy AoE). Mastery boosts Chaos Bolt.",
        meta = "Sinister Primal Diamond (+30% Spell Haste proc)",
        reforge = "Cap 15% Hit first, then reforge Haste/Crit into Mastery."
    },
    ["WARLOCK_Demonology"] = {
        cap = "Caster Spell Hit cap is 15.00% (5100 rating). Expertise counts 1:1 as Spell Hit.",
        haste = "8097: +2 Doom (Meta) & +2 Corruption ticks | 14873: +3 Doom ticks (SoO BiS)",
        prio = "Haste (to 8097 / 14873 BP) > Mastery > Crit. Haste boosts Demonic Fury & Wild Imps.",
        meta = "Sinister Primal Diamond (+30% Spell Haste proc)",
        reforge = "Cap 15% Hit, push Haste to 8097 or 14873 BP, then stack Mastery."
    },
    ["PRIEST_Shadow"] = {
        cap = "Caster Spell Hit cap is 15.00% (5100 rating). Expertise counts 1:1 as Spell Hit.",
        haste = "8085: +2 SW:Pain & VT ticks | 10124: +3 Devouring Plague ticks | 14873: +3 SW:P/VT ticks",
        prio = "Haste (to 10124 / 14873 BP) > Crit > Mastery. Crit spawns Shadowy Apparitions.",
        meta = "Sinister Primal Diamond (+30% Spell Haste proc)",
        reforge = "Cap 15% Hit, reach 10124 or 14873 Haste BP, then stack Crit."
    },
    ["PRIEST_Discipline"] = {
        cap = "Healers do not need Hit/Expertise (Atonement gets built-in Hit from Spirit).",
        haste = "Reduces Penance, Smite, and Prayer of Healing cast times (no rigid HoT BP).",
        prio = "Spirit (to comfort) > Crit > Mastery > Haste. Crit triggers Divine Aegis shields.",
        meta = "Revitalizing Primal Diamond (Free spellcast proc)",
        reforge = "Reforge excess Spirit/Haste into Crit first, then Mastery."
    },
    ["PRIEST_Holy"] = {
        cap = "Healers do not need Hit or Expertise. Spirit scales combat mana regeneration.",
        haste = "3039: +1 Renew tick (5% Haste buff) | 13163: +2 Renew ticks (SoO BiS)",
        prio = "Spirit (to comfort) > Mastery > Haste (to 3039 BP) > Crit. Echo of Light adds HoT.",
        meta = "Revitalizing Primal Diamond (Free spellcast proc)",
        reforge = "Hit 3039 Haste BP, adjust Spirit for fight duration, then stack Mastery."
    },
    ["PALADIN_Retribution"] = {
        cap = "Melee Hit & Expertise cap is 7.50% (2550 rating each; Humans get +1% Sword/Mace Exp).",
        haste = "17000 (40% Haste): Soft cap lowering Crusader Strike, Judgment & GCD to 1.0s.",
        prio = "Haste (to 40% / 17000) > Mastery > Crit. Sanctity of Battle lowers rotational CDs.",
        meta = "Capacitive Primal Diamond (Lightning Strike proc)",
        reforge = "Cap 7.5% Hit & 7.5% Expertise, then reforge Crit/Mastery into Haste."
    },
    ["PALADIN_Protection"] = {
        cap = "Hit 7.50% (2550) + Expertise 15.00% (5100) hard cap prevents parries on Holy Power builders.",
        haste = "21250 (50% Haste): Hard cap reducing rotational CDs & GCD to 1.0s for SotR uptime.",
        prio = "Hit (7.5%) & Exp (15%) > Haste > Mastery > Dodge/Parry.",
        meta = "Indomitable Primal Diamond (20% physical damage reduction proc)",
        reforge = "Reach 7.5% Hit & 15% Expertise first, then put everything into Haste."
    },
    ["PALADIN_Holy"] = {
        cap = "Healers do not need Hit or Expertise. Spirit drives mana regeneration.",
        haste = "3506: +1 Eternal Flame tick (5% Haste buff) | 7170: +2 Eternal Flame ticks (SoO BiS)",
        prio = "Spirit (to comfort) > Mastery > Haste (to 3506 / 7170 BP) > Crit.",
        meta = "Revitalizing Primal Diamond (Free spellcast proc)",
        reforge = "Reach 3506 or 7170 Haste BP, tune Spirit, then stack Mastery."
    },
    ["DEATHKNIGHT_Blood"] = {
        cap = "Hit 7.50% (2550) + Expertise 7.50% (2550) prevents missed/dodged Death Strikes (15% Exp optional).",
        haste = "Speeds up Rune regeneration for faster Death Strike and Blood Shield generation.",
        prio = "Hit & Exp (7.5%) > Mastery > Haste > Parry/Dodge. Mastery creates physical Blood Shields.",
        meta = "Indomitable Primal Diamond (20% physical damage reduction proc)",
        reforge = "Cap 7.5% Hit & Expertise, then reforge Dodge/Parry into Mastery."
    },
    ["DEATHKNIGHT_Frost"] = {
        cap = "Melee Hit & Expertise cap is 7.50% (2550 rating each; Orcs/Humans/Dwarves get +1% Exp).",
        haste = "Speeds up Rune regeneration and Killing Machine procs (vital for 2H Frost).",
        prio = "2H: Haste > Crit > Mastery | Dual-Wield: Mastery > Haste > Crit.",
        meta = "Capacitive Primal Diamond (Lightning Strike proc)",
        reforge = "Cap 7.5% Hit & Expertise first, then stack Haste (2H) or Mastery (DW)."
    },
    ["DEATHKNIGHT_Unholy"] = {
        cap = "Melee Hit & Expertise cap is 7.50% (2550 rating each).",
        haste = "Increases Rune regeneration, Dark Transformation uptime, and Ghoul attack speed.",
        prio = "Crit > Haste > Mastery (with SoO Festerblight / trinket scaling).",
        meta = "Capacitive Primal Diamond (Lightning Strike proc)",
        reforge = "Cap 7.5% Hit & Expertise first, then reforge Mastery into Crit and Haste."
    },
    ["WARRIOR_Fury"] = {
        cap = "Melee Hit & Expertise cap is 7.50% (2550 rating each) so Bloodthirst & Colossus Smash never miss.",
        haste = "Low priority compared to Crit/Mastery; Enrage & Raging Blow scale directly with Crit.",
        prio = "Crit > Mastery > Haste (after 7.5% Hit & Expertise). Bloodthirst has 2x Crit chance.",
        meta = "Capacitive Primal Diamond (Lightning Strike proc)",
        reforge = "Cap 7.5% Hit & Expertise, then reforge Haste into Crit and Mastery."
    },
    ["WARRIOR_Arms"] = {
        cap = "Melee Hit & Expertise cap is 7.50% (2550 rating each).",
        haste = "Low priority; Mortal Strike and Slam scale primarily with Crit and Mastery.",
        prio = "Crit > Mastery > Haste (after 7.5% Hit & Expertise). Crit triggers Enrage & Deep Wounds.",
        meta = "Capacitive Primal Diamond (Lightning Strike proc)",
        reforge = "Cap 7.5% Hit & Expertise, then reforge Haste into Crit and Mastery."
    },
    ["WARRIOR_Protection"] = {
        cap = "Hit 7.50% (2550) + Expertise 15.00% (5100) hard cap prevents Shield Slam & Revenge parries.",
        haste = "Low priority; Riposte converts 75% of Parry/Dodge rating into Crit.",
        prio = "Hit (7.5%) & Exp (15%) > Parry > Dodge > Mastery. Parry/Dodge grant Riposte Crit.",
        meta = "Indomitable Primal Diamond (20% physical damage reduction proc)",
        reforge = "Cap 7.5% Hit & 15% Expertise, then stack Parry and Dodge."
    },
    ["HUNTER_Beast Mastery"] = {
        cap = "Ranged Hit & Expertise cap is 7.50% (2550 rating each; Draenei +1% Hit, Dwarf/Troll +1% Exp).",
        haste = "Increases Focus regeneration and pet attack speed.",
        prio = "Crit > Haste > Mastery (after 7.5% Hit & Expertise). Crit triggers Go for the Throat.",
        meta = "Capacitive Primal Diamond (Lightning Strike proc)",
        reforge = "Cap 7.5% Hit & Expertise, then reforge Mastery into Crit and Haste."
    },
    ["HUNTER_Survival"] = {
        cap = "Ranged Hit & Expertise cap is 7.50% (2550 rating each).",
        haste = "Speeds up Cobra Shot casts and Focus regen for Explosive Shot / Arcane Shot.",
        prio = "Crit > Haste > Mastery (after 7.5% Hit & Expertise).",
        meta = "Capacitive Primal Diamond (Lightning Strike proc)",
        reforge = "Cap 7.5% Hit & Expertise, then reforge Mastery into Crit and Haste."
    },
    ["HUNTER_Marksmanship"] = {
        cap = "Ranged Hit & Expertise cap is 7.50% (2550 rating each).",
        haste = "Reduces Aimed Shot and Steady Shot cast times.",
        prio = "Crit > Haste > Mastery (after 7.5% Hit & Expertise). Piercing Shots adds 30% bleed.",
        meta = "Capacitive Primal Diamond (Lightning Strike proc)",
        reforge = "Cap 7.5% Hit & Expertise, then reforge Mastery into Crit and Haste."
    },
    ["ROGUE_Assassination"] = {
        cap = "Melee Hit & Expertise cap is 7.50% (2550 rating each) so Mutilate & Envenom never miss.",
        haste = "Increases Energy regeneration and Deadly Poison application speed.",
        prio = "Mastery > Haste > Crit (after 7.5% Hit & Expertise). Mastery boosts Deadly Poison & Envenom.",
        meta = "Capacitive Primal Diamond (Lightning Strike proc)",
        reforge = "Cap 7.5% Hit & Expertise, then reforge Crit into Mastery and Haste."
    },
    ["ROGUE_Combat"] = {
        cap = "Melee Hit & Expertise cap is 7.50% (2550 rating each).",
        haste = "Top secondary stat: boosts Energy regen, Combat Potency procs, and Blade Flurry cleave.",
        prio = "Haste > Mastery > Crit (after 7.5% Hit & Expertise).",
        meta = "Capacitive Primal Diamond (Lightning Strike proc)",
        reforge = "Cap 7.5% Hit & Expertise, then reforge Crit into Haste and Mastery."
    },
    ["ROGUE_Subtlety"] = {
        cap = "Melee Hit & Expertise cap is 7.50% (2550 rating each).",
        haste = "Increases Energy regeneration and Slice and Dice attack speed.",
        prio = "Haste > Crit > Mastery (after 7.5% Hit & Expertise).",
        meta = "Capacitive Primal Diamond (Lightning Strike proc)",
        reforge = "Cap 7.5% Hit & Expertise, then reforge Mastery into Haste and Crit."
    },
    ["SHAMAN_Elemental"] = {
        cap = "Caster Spell Hit cap is 15.00% (5100 rating). Spirit converts 1:1 into Hit via Elemental Precision.",
        haste = "Boosts Lava Burst, Lightning Bolt, and Flame Shock tick frequency.",
        prio = "Mastery > Haste > Crit (after 15% Hit). Mastery triggers 75%-damage Elemental Overloads.",
        meta = "Sinister Primal Diamond (+30% Spell Haste proc)",
        reforge = "Cap 15% Hit, then reforge Crit into Mastery and Haste."
    },
    ["SHAMAN_Enhancement"] = {
        cap = "Melee Hit & Expertise cap is 7.50% (2550 rating each) for Stormstrike, Lava Lash & Spell Hit.",
        haste = "Increases Maelstrom Weapon stacks, Windfury procs, and RPPM trinket uptime.",
        prio = "Mastery > Haste > Crit (after 7.5% Hit & Expertise). Mastery boosts Fire/Frost/Nature damage.",
        meta = "Capacitive Primal Diamond (Lightning Strike proc)",
        reforge = "Cap 7.5% Hit & Expertise, then reforge Crit into Mastery and Haste."
    },
    ["SHAMAN_Restoration"] = {
        cap = "Healers do not need Hit or Expertise. Spirit scales mana regeneration.",
        haste = "3764: +1 Riptide tick (5% buff) | 8712: +2 Riptide ticks | 12770: +3 Riptide ticks (SoO BiS)",
        prio = "Spirit (to comfort) > Crit > Haste (to 3764 / 8712 BP) > Mastery. Crit triggers Resurgence.",
        meta = "Revitalizing Primal Diamond (Free spellcast proc)",
        reforge = "Reach 3764 or 8712 Haste BP, tune Spirit, then stack Crit."
    },
    ["MONK_Brewmaster"] = {
        cap = "Hit 7.50% (2550) + Expertise 15.00% (5100) hard cap prevents parried Keg Smash & Jab.",
        haste = "4500–7500 Haste: Comfortable Energy regen for Shuffle and Purifying Brew.",
        prio = "Hit (7.5%) & Exp (15%) > Crit > Haste > Mastery. Crit generates Elusive Brew (+30% Dodge).",
        meta = "Indomitable Primal Diamond (20% physical damage reduction proc)",
        reforge = "Cap 7.5% Hit & 15% Expertise, tune Haste for Energy, then stack Crit."
    },
    ["MONK_Windwalker"] = {
        cap = "Melee Hit & Expertise cap is 7.50% (2550 rating each).",
        haste = "6000–9000 Haste: Smooth Energy regen for Tigereye Brew stacks and Rising Sun Kick.",
        prio = "Crit > Haste (to comfort) > Mastery (after 7.5% Hit & Expertise).",
        meta = "Capacitive Primal Diamond (Lightning Strike proc)",
        reforge = "Cap 7.5% Hit & Expertise, tune Haste, then reforge Mastery into Crit."
    },
    ["MONK_Mistweaver"] = {
        cap = "Healers do not need Hit or Expertise. Spirit scales Mana Tea and regeneration.",
        haste = "3145: +1 Renewing Mist tick (5% buff) | 6141: +2 Renewing Mist ticks | 9158: +3 ticks (BiS)",
        prio = "Spirit (to comfort) > Haste (to 6141 / 9158 BP) > Crit > Mastery. Crit gives 2x Mana Tea.",
        meta = "Revitalizing Primal Diamond (Free spellcast proc)",
        reforge = "Hit 6141 or 9158 Haste BP, tune Spirit, then stack Crit."
    }
}

function TG:GetSpecGuide(classToken, specName)
    if not classToken or not specName then return nil end
    return TG.SpecGuides[tostring(classToken) .. "_" .. tostring(specName)]
end
