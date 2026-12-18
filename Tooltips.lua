-- TwinGear 2.3.4 - Unified Color-Coded Tooltip & Advice System
local _, TG = ...
if not TG then return end

function TG:SetTip(frame, title, lines, anchor)
    if not frame then return end
    frame.tipTitle = title
    frame.tipLines = lines
    TG:BindTooltip(frame, anchor or "ANCHOR_RIGHT")
end

local function ApplyButtonTooltips()
    local f = TG.Frame or _G["TwinGearFrame"]
    if not f or f.__tgBtnTipsReady then return end
    f.__tgBtnTipsReady = true

    for _, ch in ipairs({ f:GetChildren() }) do
        if ch.GetText then
            local t = (ch:GetText() or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
            if t == TG:L("BTN_LINK") or t == "Link" then
                TG:SetTip(ch, "Link Character Summary", {
                    "Inserts a formatted summary of the currently viewed character into your active chat box.",
                    { "Includes:", "|cff00ff00Name, Equipped iLvl, Spec & Class|r" }
                }, "ANCHOR_BOTTOM")
            elseif t == TG:L("BTN_RESCAN") or t == "Re-Scan" then
                TG:SetTip(ch, "Force Character Re-Scan", {
                    "Re-scans your current target (or yourself if no player is targeted).",
                    { "Action:", "|cff00ccffRefreshes gear, gems, enchants, stats & P2P Sync|r" }
                }, "ANCHOR_BOTTOM")
            elseif t == TG:L("BTN_HISTORY") or t == "History" then
                TG:SetTip(ch, "Recent Inspection History", {
                    "Opens a list of the last 12 scanned players.",
                    { "Tip:", "|cffffd100Click any player to reload their cached gear & stats|r" }
                }, "ANCHOR_BOTTOM")
            end
        end
    end

    TG:SetTip(f.Tab1, "PvE Overview", {
        "Displays PvE Equipment Audit, 100% Personal Raid Progression, Challenge Modes and Exact Character Stats.",
        { "Spec Advisor:", "|cff00ccffShows 34-spec Hit/Expertise caps, Haste breakpoints & SoO BiS guides|r" }
    }, "ANCHOR_TOP")

    TG:SetTip(f.Tab5, "PvP Overview", {
        "Displays PvP Gear Audit, CC Break & Proc Trinket checks, Arena/RBG ratings and Exact PvP Stats.",
        { "Spec Advisor:", "|cff00ccffShows PvP Hit/Exp caps, PvP Haste breakpoints & Arena/RBG priorities|r" }
    }, "ANCHOR_TOP")

    TG:SetTip(f.Tab2, "Detailed Equipment List", {
        "Lists all 17 equipment slots with item levels, upgrade levels, reforges, missing gems and missing enchants.",
        { "Tip:", "|cffffd100Hover any item to see BiS Enchants & Gems for your current spec|r" }
    }, "ANCHOR_TOP")

    TG:SetTip(f.Tab3, "Party & Raid Group Scanner", {
        "Scans all members of your current party, raid or battleground.",
        { "Modes:", "|cff00ccffSwitch between PvE (Flask/Food) and PvP (PvP Gear count) checks|r" }
    }, "ANCHOR_TOP")

    TG:SetTip(f.Tab4, "Account Alts & Weekly Currencies", {
        "Tracks Valor, Justice, Warforged Seals, Lesser Charms, Timeless Coins, Honor, Conquest and Secondary Professions.",
        { "Account Roster:", "|cffffd100Saves up to 50 characters with World Boss & raid lockouts|r" }
    }, "ANCHOR_TOP")
end

local STAT_EXPLANATIONS = {
    ["Health:"]          = { "Maximum Health", "Total hit points including Stamina, raid buffs and Stance/Form modifiers." },
    ["Stamina:"]         = { "Stamina", "Increases maximum Health (14 HP per point at level 90). Primary survivability stat for Tanks." },
    ["Strength:"]        = { "Strength", "Increases Attack Power (2 AP per point) and Parry chance for Plate classes." },
    ["Agility:"]         = { "Agility", "Increases Attack Power (2 AP per point) and Critical Strike chance for Leather & Mail classes." },
    ["Intellect:"]       = { "Intellect", "Increases Spell Power (1 SP per point) and Spell Critical Strike chance for Casters & Healers." },
    ["Attack Power:"]    = { "Attack Power", "Directly scales physical melee and ranged weapon damage and abilities." },
    ["Spell Power:"]     = { "Spell Power", "Directly scales spell damage and healing output across all schools." },
    ["Hit:"]             = { "Hit Chance (MoP 5.4.8)", "Reduces chance to miss against level 93 Raid Bosses. PvE Cap: 7.50% (Melee/Ranged) / 15.00% (Casters)." },
    ["Expertise:"]       = { "Expertise (MoP 5.4.8)", "Reduces chance for Bosses to Dodge (7.50% cap) or Parry (15.00% Tank front-cap)." },
    ["Spirit:"]          = { "Spirit", "Increases in-combat and out-of-combat mana regeneration for Healers." },
    ["Combat Regen (MP5):"] = { "In-Combat Mana Regen (MP5)", "Mana regenerated every 5 seconds while actively casting in combat." },
    ["Critical Strike:"] = { "Critical Strike Chance", "Chance for attacks and heals to deal 200% effect (600 Rating = 1% Crit at level 90)." },
    ["Haste:"]           = { "Attack & Casting Haste", "Increases attack speed, cast speed, resource regeneration and extra DoT/HoT ticks (425 Rating = 1% Haste)." },
    ["Mastery:"]         = { "Specialization Mastery", "Scales your class-specific passive Mastery bonus (600 Rating = 1 Mastery point at level 90)." },
    ["Parry:"]           = { "Parry Chance", "Chance to completely deflect incoming frontal melee attacks." },
    ["Dodge:"]           = { "Dodge Chance", "Chance to completely evade incoming physical attacks." },
    ["Armor:"]           = { "Total Armor", "Reduces physical damage taken from melee attacks and physical boss abilities." },
    ["Block:"]           = { "Shield Block Chance", "Chance to block melee attacks with your shield, reducing physical damage taken by 30% (60% on Critical Block for Warriors)." },
    ["Parry / Block:"]   = { "Parry & Shield Block", "Combined frontal avoidance (Parry) and Shield Block mitigation (30% physical damage reduction per block)." },
    ["PvP Power (Dmg):"] = { "PvP Power (Damage)", "Increases damage dealt to enemy players in PvP combat (400 Rating = 1% PvP Power). Does not affect PvE mobs." },
    ["PvP Power (Heal):"]= { "PvP Power (Healing)", "Increases healing done to friendly players in PvP combat based on specialization role." },
    ["PvP Resilience:"]  = { "PvP Resilience", "Reduces all damage taken from enemy players. Base resilience at level 90 is 72.00% plus gear/gem bonuses." },
}

local function EnrichStatRows(rows, d, isPvP)
    if not rows then return end
    local sid = (d and d.specID) or 0
    local info = TG.SPEC_DB and TG.SPEC_DB[sid]
    local isExact = d and (d.isSelf or d.isSynced)
    if isExact then
        local syncTag = d.isSelf and "|cff00ff00100% Exact Local Character Stat|r" or "|cff00ccff100% Exact Value (TwinGear P2P Sync)|r"
        for _, r in ipairs(rows) do
            if r:IsShown() and r.L and r.R then
                local rawL = (r.L:GetText() or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
                local exp = STAT_EXPLANATIONS[rawL]
                if exp then
                    local lines = {
                        { "Current Value:", r.R:GetText() or "-" },
                        { "Source:", syncTag },
                        { "Details:", "|cffcccccc" .. exp[2] .. "|r" }
                    }
                    if info then
                        table.insert(lines, { "Spec Priority:", "|cffffd100" .. (isPvP and info.pvpArena or info.pvePrio) .. "|r" })
                    end
                    TG:SetTip(r, exp[1], lines, "ANCHOR_RIGHT")
                end
            end
        end
    else
        for idx, r in ipairs(rows) do
            if r and r:IsShown() then
                if idx == 1 then
                    TG:SetTip(r, "Live Health Pool", { { "Current Max HP:", r.R:GetText() or "-" }, { "Source:", "|cff00ff00100% Verified Live Unit Health|r" } }, "ANCHOR_RIGHT")
                elseif idx == 2 then
                    TG:SetTip(r, isPvP and "Equipped PvP Pieces" or "Equipped Item Level", { { "Verified Value:", r.R:GetText() or "-" }, { "Source:", "|cff00ff00100% Verified from Inspected Gear|r" } }, "ANCHOR_RIGHT")
                elseif idx == 3 then
                    TG:SetTip(r, isPvP and "PvP Readiness Audit" or "PvE Readiness Audit", { { "Status:", r.R:GetText() or "-" }, { "Audit Tip:", isPvP and "|cff00ccffChecks PvP gear pieces & CC Break Medallion.|r" or "|cff00ccffChecks weapon, all sockets, enchants & valid armor type.|r" } }, "ANCHOR_RIGHT")
                elseif idx >= 4 and idx <= 8 then
                    TG:SetTip(r, "No TwinGear Addon Detected", { { "Why is data limited?", "|cffffae42Target player does not have TwinGear installed.|r" }, { "Requires TwinGear:", "|cff00ccffExact character stats, raid boss kills, Challenge Modes & arena ratings.|r" } }, "ANCHOR_RIGHT")
                else
                    r:SetScript("OnEnter", nil); r:SetScript("OnLeave", nil)
                end
            end
        end
    end
end

local function EnrichAllTooltips(data)
    local f = TG.Frame or _G["TwinGearFrame"]
    if not f then return end
    ApplyButtonTooltips()

    local d = data or TG.CurrentData or {}
    local sid = d.specID or 0
    local info = TG.SPEC_DB and TG.SPEC_DB[sid]

    EnrichStatRows(f.StatRows, d, false)

    if f.AuditRows then
        local ar = f.AuditRows
        if ar[1] then
            TG:SetTip(ar[1], "Equipped Item Level", {
                { "Current Average:", ar[1].R:GetText() or "-" },
                { "SoO Normal Tier:", "|cffa335ee553 - 565 iLvl|r" },
                { "SoO Heroic / BiS:", "|cffff8000566 - 588 iLvl|r" },
                { "Audit Tip:", "|cff00ccffHigher average iLvl increases overall primary and secondary stat budget.|r" }
            }, "ANCHOR_RIGHT")
        end
        if ar[2] then
            local wLines = {}
            for _, ln in ipairs(ar[2].tipLines or {}) do
                if type(ln) ~= "table" or ln[1] ~= "Audit Tip:" then table.insert(wLines, ln) end
            end
            table.insert(wLines, { "Audit Tip:", "|cff00ccffWeapons provide the largest DPS/HPS boost — prioritize upgrading them first.|r" })
            TG:SetTip(ar[2], "Equipped Weapons", wLines, "ANCHOR_RIGHT")
        end
        if ar[3] then
            TG:SetTip(ar[3], "Meta Gem Audit", {
                { "Equipped Gem:", ar[3].R:GetText() or "|cffff4444Missing|r" },
                { "Legendary Status:", d.hasMeta and "|cff00ff00Legendary Primal Diamond Active|r" or "|cffffae42Standard Meta (Legendary Missing)|r" },
                { "Audit Tip:", "|cff00ccffComplete Wrathion's 5.2 questline in Townlong Steppes to unlock the Legendary Meta Gem.|r" }
            }, "ANCHOR_RIGHT")
        end
        if ar[4] then
            local cLines = {}
            for _, ln in ipairs(ar[4].tipLines or {}) do if type(ln) ~= "table" or ln[1] ~= "Audit Tip:" then table.insert(cLines, ln) end end
            table.insert(cLines, { "Audit Tip:", "|cff00ccffLegendary Cloaks (iLvl 600-616) grant massive stats and a unique combat proc.|r" })
            TG:SetTip(ar[4], "Equipped Cloak Audit", cLines, "ANCHOR_RIGHT")
        end
        if ar[5] then
            TG:SetTip(ar[5], "Tier Set Bonuses (MoP)", {
                { "Detected Sets:", ar[5].R:GetText() or "|cff8888880 / 5 pcs|r" },
                { "Set Thresholds:", "|cff00ff002-Piece|r & |cffff80004-Piece|r Bonuses" },
                { "Audit Tip:", "|cff00ccffEquipping 2 or 4 pieces from T16 (SoO), T15 (ToT) or T14 unlocks major spec bonuses.|r" }
            }, "ANCHOR_RIGHT")
        end
        if ar[6] then
            TG:SetTip(ar[6], "Item Upgrades & Reforging", {
                { "Current Status:", ar[6].R:GetText() or "-" },
                { "Upgrade Tip:", "|cff00ff00Upgrade Weapons & Trinkets first using Valor Points (2/2 = +8 iLvl, 4/4 = +16 iLvl).|r" },
                { "Reforge Tip:", "|cff00ccffReforge excess Hit/Expertise into your top secondary stat first.|r" }
            }, "ANCHOR_RIGHT")
        end
        if ar[7] then
            local gLines = {}
            for _, ln in ipairs(ar[7].tipLines or {}) do if type(ln) ~= "table" or ln[1] ~= "Audit Tip:" then table.insert(gLines, ln) end end
            table.insert(gLines, { "Audit Tip:", "|cff00ccffEnsure every socket is gemmed, every slot enchanted, and a Belt Buckle is applied.|r" })
            TG:SetTip(ar[7], "Gems & Enchants Audit", gLines, "ANCHOR_RIGHT")
        end
        if ar[8] then
            local pLines = {}
            for _, ln in ipairs(ar[8].tipLines or {}) do if type(ln) ~= "table" or ln[1] ~= "Audit Tip:" then table.insert(pLines, ln) end end
            table.insert(pLines, { "Audit Tip:", "|cff00ccffMaxing two crafting professions (600) provides +320 primary stat (or +480 Stamina).|r" })
            TG:SetTip(ar[8], "Professions Audit", pLines, "ANCHOR_RIGHT")
        end
    end

    if info and f.SpecGuideFrame and f.SpecGuideFrame.Rows then
        for _, r in ipairs(f.SpecGuideFrame.Rows) do
            if r:IsShown() and r.L then
                local lbl = (r.L:GetText() or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
                if string.find(lbl, "Hit", 1, true) then
                    TG:SetTip(r, info.name .. " — PvE Hit Cap", {
                        { "Target / Status:", r.R:GetText() or "-" },
                        { "Conversion:", "|cff00ccff340 Hit Rating = 1.00% Hit (at Level 90)|r" },
                        { "Audit Tip:", "|cff00ff00Use Reforging to reach the exact Hit cap without wasting extra rating.|r" }
                    }, "ANCHOR_RIGHT")
                elseif string.find(lbl, "Exp", 1, true) then
                    TG:SetTip(r, info.name .. " — PvE Expertise Cap", {
                        { "Target / Status:", r.R:GetText() or "-" },
                        { "Conversion:", "|cff00ccff340 Expertise Rating = 1.00% Expertise (at Level 90)|r" },
                        { "Role Note:", info.role == "TANK" and "|cffffaa00Tanks benefit up to 15.0% Hard Cap to prevent Boss Parries & boost active mitigation.|r" or "|cff00ff00Melee & Hunters need 7.5% Soft Cap (attacking from behind).|r" }
                    }, "ANCHOR_RIGHT")
                elseif string.find(lbl, "Haste", 1, true) then
                    TG:SetTip(r, info.name .. " — PvE Haste Breakpoints", {
                        { "Breakpoints:", r.R:GetText() or "-" },
                        { "Mechanic:", "|cffccccccAdds an extra tick to primary DoTs or HoTs (with 5% Raid Haste buff & Goblin racial).|r" },
                        { "Stat Priority:", "|cffffd100" .. info.pvePrio .. "|r" }
                    }, "ANCHOR_RIGHT")
                elseif string.find(lbl, "Priority", 1, true) then
                    local pLines = {
                        "|cffffd100[ Gear, Enchants & Gems ]|r",
                        { "Standard BiS:", "|cffffd100" .. info.pvePrio .. "|r" }
                    }
                    if info.altBuild then
                        table.insert(pLines, { "Heroic / Alt BiS:", "|cffffae42" .. info.altBuild .. "|r" })
                    end
                    table.insert(pLines, { "Weapon / Enchants:", "|cff00ff00" .. info.pveEnch .. "|r" })
                    table.insert(pLines, { "SoO BiS Gems:", "|cff66d9ff" .. info.pveGems .. "|r" })
                    table.insert(pLines, { "Consumables:", "|cffffffff" .. info.food .. " + " .. info.flask .. "|r" })
                    local rot = TG.GetSpecRotation and TG:GetSpecRotation(d and d.class, d and d.spec, info and info.name)
                    if rot then
                        table.insert(pLines, " ")
                        table.insert(pLines, "|cffffd100[ How to Play — MoP 5.4.8 ]|r")
                        table.insert(pLines, { "Opener:", "|cff00ccff" .. rot.opener .. "|r" })
                        table.insert(pLines, { "Single-Target:", "|cffffffff" .. rot.single .. "|r" })
                        table.insert(pLines, { "AoE / Cleave:", "|cff66d9ff" .. rot.aoe .. "|r" })
                        table.insert(pLines, { "Key Mechanic:", "|cff00ff00" .. rot.mech .. "|r" })
                    end
                    TG:SetTip(r, info.name .. " — SoO 5.4.8 Guide", pLines, "ANCHOR_RIGHT")
                end
            end
        end
    end

    if f.Page5 then
        local u = TG.InspectUnit or "player"
        local pData = (UnitIsUnit(u, "player") and TG.Cache[GetUnitName("player", true)]) or d
        EnrichStatRows(f.Page5.StatRows, pData, true)
    end

    if TwinGearMinimapButton and not TwinGearMinimapButton.__tgTip then
        TG:SetTip(TwinGearMinimapButton, "TwinGear 2.3.4", {
            { "Left-Click:", "|cff00ff00Open / Close TwinGear Analyzer|r" },
            { "Right-Click:", "|cff00ccffOpen Group Scan & Scan Raid/Party|r" },
            { "Drag:", "|cffffd100Move button around minimap|r" }
        }, "ANCHOR_LEFT")
    end
end

hooksecurefunc(TG, "InitUI", function() EnrichAllTooltips() end)
if TG.UpdateUI then hooksecurefunc(TG, "UpdateUI", function(_, data) EnrichAllTooltips(data); local f = TG.Frame; if f and f.Page5 and f.Page5:IsShown() and TG.RefreshPage5 then TG:RefreshPage5(data and data.unit) end end) end
if TG.RefreshPage5 then hooksecurefunc(TG, "RefreshPage5", function() EnrichAllTooltips() end) end
EnrichAllTooltips()
