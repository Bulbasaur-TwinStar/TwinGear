-- TwinGear 2.5.1 - Symmetrical 880x510 PvP Analyzer (Sync & No-Sync Ready)
local _, TG = ...
if not TG then return end

local PVP_FOODS = {
    [104272] = "Ribs (+300 Str)", [104275] = "Noodles (+300 Agi)", [104277] = "Fish Stew (+300 Int)",
    [104280] = "Crab (+300 Spi)", [104283] = "Spring Rolls (+450 Sta)", [104267] = "Tiger Steak (+275 Str)",
    [104271] = "Stir Fry (+275 Agi)", [104274] = "Mist Soup (+275 Int)", [104276] = "Dumplings (+275 Spi)",
    [104273] = "Ribs (+600 Str)", [104278] = "Noodles (+600 Agi)", [104281] = "Fish Stew (+600 Int)",
    [104282] = "Crab (+600 Spi)", [104284] = "Spring Rolls (+900 Sta)",
}

local PVP_FLASKS = {
    [105696] = "Winter's Bite (+1000)", [105689] = "Spring Blossoms (+1000)", [105691] = "Warm Sun (+1000)",
    [105693] = "Falling Leaves (+1000)", [105694] = "Earth (+1500 Sta)", [127230] = "Crystal (+500 All)",
}

local function ScanPvPFull(unit)
    unit = unit or "player"
    local pvpPieces, totalItems, sumIlvl = 0, 0, 0
    local hasMedallion, hasProcTrinket = false, false
    local trinketNames, setsFound = {}, {}
    local tip = _G["TwinGearPvPScanTip"] or CreateFrame("GameTooltip", "TwinGearPvPScanTip", nil, "GameTooltipTemplate")
    tip:SetOwner(UIParent, "ANCHOR_NONE")
    for slot = 1, 17 do
        if slot ~= 4 then
            local link = GetInventoryItemLink(unit, slot)
            if link then
                totalItems = totalItems + 1
                local itemName, _, _, ilvl = GetItemInfo(link)
                sumIlvl = sumIlvl + (ilvl or 0)
                local isPvP = false
                local st = GetItemStats and GetItemStats(link) or {}
                if (st["ITEM_MOD_PVP_POWER_RATING_SHORT"] or 0) > 0 or (st["ITEM_MOD_PVP_RESILIENCE_RATING_SHORT"] or 0) > 0 then
                    isPvP = true
                end
                tip:ClearLines()
                tip:SetInventoryItem(unit, slot)
                for l = 1, tip:NumLines() do
                    local txt = _G["TwinGearPvPScanTipTextLeft" .. l] and _G["TwinGearPvPScanTipTextLeft" .. l]:GetText() or ""
                    if not string.find(txt, "Transmogrified", 1, true) and string.find(txt, "Gladiator's", 1, true) then
                        isPvP = true
                    end
                    local setMatch = string.match(txt, "^([A-Za-z'%- ]+Gladiator's [A-Za-z ]+) %(")
                    if setMatch then setsFound[setMatch] = (setsFound[setMatch] or 0) + 1 end
                    if slot == 13 or slot == 14 then
                        if string.find(txt, "loss of control", 1, true) or string.find(txt, "movement impairing", 1, true) or string.find(txt, "Medallion", 1, true) then
                            hasMedallion = true
                        elseif isPvP then
                            hasProcTrinket = true
                        end
                    end
                end
                if (slot == 13 or slot == 14) and (link or itemName) then table.insert(trinketNames, link or itemName) end
                if isPvP then pvpPieces = pvpPieces + 1 end
            end
        end
    end
    local _, race = UnitRace(unit)
    if race == "Human" then hasMedallion = true end
    local avgIlvl = totalItems > 0 and math.floor((sumIlvl / totalItems) + 0.5) or 0
    return pvpPieces, totalItems, avgIlvl, hasMedallion, hasProcTrinket, trinketNames, setsFound
end

function TG:BuildPage5(f)
    if f.Page5 then return end
    local p5 = CreateFrame("Frame", nil, f); p5:SetAllPoints(); p5:Hide(); f.Page5 = p5

    local leftBox = TG:CreateBox(p5, 312, 404); leftBox:SetPoint("TOPLEFT", 16, -52)
    local rightBox = TG:CreateBox(p5, 312, 404); rightBox:SetPoint("TOPRIGHT", -16, -52)

    TG:CreateHeader(leftBox, "PvP Equipment Audit", 14, -10, 284)
    p5.AuditRows = {}
    local auditLabels = { "PvP Gear Pieces:", "Average Item Level:", "Weapon:", "CC Break Trinket:", "PvP Proc Trinket:", "PvP Food (BG):", "PvP Flask (BG):" }
    for i, lbl in ipairs(auditLabels) do
        local r = TG:CreateStatRow(leftBox, 14, -15 - (i * 18), 284)
        r.L:SetText(lbl); r.tipTitle = lbl
        table.insert(p5.AuditRows, r)
    end

    p5.RateHeader = TG:CreateHeader(leftBox, "Arena & Rated BG", 14, -182, 284)
    p5.RateRows = {}
    local rateLabels = { "Arena 2v2 Rating:", "Arena 3v3 Rating:", "Arena 5v5 Rating:", "Rated BG (RBG):", "Honor / Conquest:", "Honorable Kills:" }
    for i, lbl in ipairs(rateLabels) do
        local r = TG:CreateStatRow(leftBox, 14, -187 - (i * 19), 284)
        r.L:SetText(lbl); r.tipTitle = lbl
        table.insert(p5.RateRows, r)
    end

    local model = CreateFrame("PlayerModel", nil, p5)
    model:SetSize(224, 404); model:SetPoint("TOP", 0, -52); model:SetFrameLevel(p5:GetFrameLevel() + 1)
    leftBox:SetFrameLevel(p5:GetFrameLevel() + 5); rightBox:SetFrameLevel(p5:GetFrameLevel() + 5)
    if TG.AttachModelZoom then TG:AttachModelZoom(model) end
    p5.Model = model

    p5.StatsHeader = TG:CreateHeader(rightBox, "PvP Stats |cff00ccff(Exact)|r", 14, -10, 284)
    p5.StatRows = {}
    for i = 1, 8 do
        local r = TG:CreateStatRow(rightBox, 14, -15 - (i * 18), 284)
        table.insert(p5.StatRows, r)
    end

    local gLine = TG:CreateLine(rightBox, 284, 0.36); gLine:SetPoint("TOPLEFT", 14, -182)
    p5.SpecTitle = rightBox:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    p5.SpecTitle:SetPoint("TOPLEFT", 14, -189)
    p5.SpecSub = rightBox:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    p5.SpecSub:SetPoint("TOPLEFT", p5.SpecTitle, "BOTTOMLEFT", 0, -2)
    p5.SpecSub:SetText("|cffffd100Caps, Breakpoints & Priority|r")

    p5.CapRows = {}
    for i = 1, 6 do
        local r = TG:CreateStatRow(rightBox, 14, -208 - (i * 16), 284)
        table.insert(p5.CapRows, r)
    end

    local sn = CreateFrame("Button", nil, rightBox)
    sn:SetSize(284, 30); sn:SetPoint("BOTTOMLEFT", rightBox, "BOTTOMLEFT", 14, 10)
    sn.Txt = sn:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    sn.Txt:SetAllPoints(); sn.Txt:SetJustifyH("LEFT"); sn.Txt:SetWordWrap(true)
    sn.tipTitle = "TwinGear P2P Sync"
    sn.tipLines = {
        { "With TwinGear:", "|cff00ccffShares 100% exact PvP Power, Resilience & caps.|r" },
        { "Without TwinGear:", "|cffffae42Shows 100% verified PvP gear audit & target caps only.|r" },
    }
    TG:BindTooltip(sn, "ANCHOR_RIGHT")
    p5.SyncText = sn.Txt
end

function TG:RefreshPage5(unitOverride)
    local f = TG.Frame or _G["TwinGearFrame"]
    if not f then return end
    TG:BuildPage5(f)
    local p5 = f.Page5
    local unit = unitOverride or TG.InspectUnit or "player"
    if not UnitExists(unit) or not UnitIsPlayer(unit) then unit = "player" end
    local isSelf = UnitIsUnit(unit, "player")
    local d = (TG.CurrentData and TG.CurrentData.unit == unit) and TG.CurrentData or nil
    local hasExact = isSelf or (d and d.isSynced)

    p5.StatsHeader:SetText(hasExact and "|cffffd100PvP Stats|r |cff00ccff(Exact)|r" or "|cffffd100PvP Inspection Summary|r |cffffae42(Verified Only)|r")
    p5.SyncText:SetText(isSelf and "|cff00ff00[Local Character]|r |cff00ccff100% exact stats & progression.|r" or (hasExact and "|cff00ccff[Sync Active] 100% exact stats & progression.|r" or "|cffffae42[No TwinGear]|r |cffaaaaaa100% sync unavailable — showing verified data only.|r"))
    if p5.Model and UnitExists(unit) then TG:ApplyUnitModel(p5.Model, unit) end

    local lvl = UnitLevel(unit) or 90
    local _, class = UnitClass(unit)
    local specID, role = 0, "DAMAGER"
    if isSelf then
        local specIdx = GetSpecialization() or 0
        specID = specIdx > 0 and (GetSpecializationInfo(specIdx) or 0) or 0
        role = specIdx > 0 and GetSpecializationRole(specIdx) or "DAMAGER"
    else
        specID = (d and d.specID) or (GetInspectSpecialization and GetInspectSpecialization(unit) or 0)
        role = (d and d.role) or (specID > 0 and GetSpecializationRoleByID and GetSpecializationRoleByID(specID) or "DAMAGER")
    end

    local info = TG.SPEC_DB and TG.SPEC_DB[specID]
    local specRole = info and info.role or role
    local isCaster = (specRole == "CASTER" or specRole == "HEALER" or class == "MAGE" or class == "WARLOCK" or class == "PRIEST" or specID == 102 or specID == 262 or role == "HEALER")
    local pvpPieces, totalItems, avgIlvl, hasMed, hasProc, trinketNames = ScanPvPFull(unit)
    if totalItems == 0 and d and d.items then
        for _, it in ipairs(d.items) do
            if not it.empty and it.slotName ~= "Shirt" and it.slotName ~= "Tabard" then
                totalItems = totalItems + 1
                if it.link and (string.find(it.link, "Gladiator", 1, true) or string.find(it.link, "Tyrannical", 1, true) or string.find(it.link, "Grievous", 1, true) or string.find(it.link, "Prideful", 1, true)) then
                    pvpPieces = pvpPieces + 1
                end
            end
        end
    end
    if d and d.ilvl and d.ilvl > 0 then avgIlvl = d.ilvl end

    p5.AuditRows[1].R:SetText(string.format("%s%d / %d|r", pvpPieces >= 12 and "|cff00ff00" or "|cffffffff", pvpPieces, totalItems))
    p5.AuditRows[1].tipLines = { { "Equipped PvP Pieces:", string.format("%d / %d", pvpPieces, totalItems) }, { "Audit Tip:", "|cff00ccffPrideful S15 PvP gear provides PvP Power & Resilience.|r" } }
    p5.AuditRows[2].R:SetText(TG.GetIlvlColor(avgIlvl) .. tostring(avgIlvl) .. "|r")
    p5.AuditRows[2].tipLines = { { "Average iLvl:", TG.GetIlvlColor(avgIlvl) .. tostring(avgIlvl) .. "|r" }, { "PvP Scaling:", "|cff00ccffPrideful S15: 550 iLvl | PvE Scaling Cap: 540 iLvl.|r" } }

    local mhL, ohL = GetInventoryItemLink(unit, 16), GetInventoryItemLink(unit, 17)
    local mhUpg, ohUpg = 0, 0
    for _, it in ipairs((d and d.items) or {}) do
        if not it.empty and it.slotName == "Main Hand" then mhUpg = it.ilvl or 0 end
        if not it.empty and it.slotName == "Off Hand" then ohUpg = it.ilvl or 0 end
    end
    local wTxt = "|cffff3333None|r"
    if mhL or mhUpg > 0 then
        local _, _, _, il1, _, _, sub1, _, loc1 = GetItemInfo(mhL or "")
        il1 = math.max(il1 or 0, mhUpg)
        if ohL or ohUpg > 0 then
            local _, _, _, il2 = GetItemInfo(ohL or "")
            il2 = math.max(il2 or 0, ohUpg)
            wTxt = string.format("%s%d / %d|r", TG.GetIlvlColor(math.max(il1, il2)), il1, il2)
        else
            local subMap = { Bows="Bow", Crossbows="Crossbow", Guns="Gun" }
            local tg = (loc1 == "INVTYPE_RANGED" or loc1 == "INVTYPE_RANGEDRIGHT") and (subMap[sub1] or sub1 or "Ranged") or ((loc1 == "INVTYPE_2HWEAPON" or (not loc1 and ohUpg == 0 and (sub1 == "Staves" or sub1 == "Polearms" or sub1 == "Two-Handed Axes" or sub1 == "Two-Handed Maces" or sub1 == "Two-Handed Swords"))) and "2H" or "MH")
            wTxt = string.format("%s%s %d|r", TG.GetIlvlColor(il1), tg, il1)
        end
    end
    if d and d.wepTxt and d.wepTxt ~= "" then wTxt = d.wepTxt end
    p5.AuditRows[3].R:SetText(wTxt)
    p5.AuditRows[4].R:SetText(hasMed and "|cff00ff00OK|r" or "|cffff4444Missing|r")
    p5.AuditRows[4].tipLines = { { "CC Break:", hasMed and "|cff00ff00Active|r" or "|cffff4444Missing!|r" }, { "Trinket 1:", trinketNames[1] or "Empty" }, { "Trinket 2:", trinketNames[2] or "Empty" } }
    p5.AuditRows[5].R:SetText(hasProc and "|cff00ff00OK|r" or "|cffffaa00Missing|r")
    p5.AuditRows[5].tipLines = { { "2-Set Trinket Bonus:", (hasMed and hasProc) and "|cff00ff00Active (+2600 PvP Power)|r" or "|cffff4444Inactive|r" } }

    local activeFood, activeFlask = nil, nil
    for i = 1, 40 do
        local bName, _, _, _, _, _, _, _, _, _, sId = UnitBuff(unit, i)
        if not bName then break end
        if PVP_FOODS[sId] then activeFood = PVP_FOODS[sId] end
        if PVP_FLASKS[sId] then activeFlask = PVP_FLASKS[sId] end
        if bName == "Well Fed" and not activeFood then activeFood = "Well Fed" end
    end
    p5.AuditRows[6].R:SetText(activeFood and ("|cff00ff00" .. activeFood .. "|r") or "|cff888888None|r")
    p5.AuditRows[6].tipLines = { { "Best for Spec:", "|cffffd100" .. (info and info.food or "+300 Primary Stat") .. "|r" } }
    p5.AuditRows[7].R:SetText(activeFlask and ("|cff00ff00" .. activeFlask .. "|r") or "|cff888888None|r")
    p5.AuditRows[7].tipLines = { { "Best for Spec:", "|cffffd100" .. (info and info.flask or "+1000 Primary Stat") .. "|r" } }

    if hasExact then
        p5.RateHeader:SetText("|cffffd100Arena & Rated BG|r" .. (not isSelf and " |cff00ccff(Sync)|r" or ""))
        local labels = { "Arena 2v2 Rating:", "Arena 3v3 Rating:", "Arena 5v5 Rating:", "Rated BG (RBG):", isSelf and "Honor / Conquest:" or "Season Best Rating:", "Honorable Kills:" }
        local sp = (d and d.syncedPvP) or {}
        local sVals = { sp.r2 or 0, sp.r3 or 0, sp.r5 or 0, sp.rbg or 0 }
        local maxSb = 0
        for idx = 1, 4 do
            p5.RateRows[idx].L:SetText(labels[idx])
            local r, sb, wp, ww = 0, 0, 0, 0
            if isSelf then
                if GetPersonalRatedInfo then r, sb, wp, ww = GetPersonalRatedInfo(idx); r = r or 0 end
                maxSb = math.max(maxSb, sb or 0)
            else
                r = sVals[idx] or 0
            end
            local col = r >= 2200 and "|cffff8000" or (r >= 1800 and "|cffa335ee" or (r > 0 and "|cff00ff00" or "|cff888888"))
            p5.RateRows[idx].R:SetText(col .. tostring(r) .. "|r")
            p5.RateRows[idx].tipLines = isSelf and {
                { "Current Rating:", col .. tostring(r) .. "|r" },
                { "Season Best:", "|cffffd100" .. tostring(sb or 0) .. "|r" },
                { "Weekly Won / Played:", string.format("|cff00ccff%d / %d|r", ww or 0, wp or 0) }
            } or {
                { "Current Rating:", col .. tostring(r) .. "|r" },
                { "Source:", "|cff00ccffTwinGear P2P Sync|r" }
            }
        end
        p5.RateRows[5].L:SetText(labels[5])
        if isSelf then
            local _, hon = GetCurrencyInfo(392); local _, conq, _, cw, cm = GetCurrencyInfo(390)
            p5.RateRows[5].R:SetText(string.format("|cffffd100%d|r / |cffffffff%d|r", hon or 0, conq or 0))
            p5.RateRows[5].tipLines = {
                { "Honor Points:", "|cffffd100" .. tostring(hon or 0) .. "|r" },
                { "Conquest Points:", "|cffffffff" .. tostring(conq or 0) .. "|r" },
                { "Weekly Conquest Cap:", string.format("|cff00ccff%d / %d|r", cw or 0, cm or 0) }
            }
        else
            local sbVal = sp.best or 0
            local sbCol = sbVal >= 2200 and "|cffff8000" or (sbVal >= 1800 and "|cffa335ee" or (sbVal > 0 and "|cff00ff00" or "|cff888888"))
            p5.RateRows[5].R:SetText(sbCol .. tostring(sbVal) .. "|r")
            p5.RateRows[5].tipLines = { { "Highest Season Rating:", sbCol .. tostring(sbVal) .. "|r" } }
        end
        p5.RateRows[6].L:SetText(labels[6])
        local hkVal = isSelf and (GetPVPLifetimeStats and (GetPVPLifetimeStats() or 0) or 0) or (sp.hks or 0)
        p5.RateRows[6].R:SetText("|cffffffff" .. tostring(hkVal) .. "|r")
        p5.RateRows[6].tipLines = { { "Lifetime HKs:", "|cffffffff" .. tostring(hkVal) .. "|r" }, { "Audit Tip:", "|cff00ccffTotal Honorable Kills earned on this character.|r" } }
    else
        p5.RateHeader:SetText("|cffffd100Target Gear Audit|r")
        local mVal = (d and d.hasMeta) and ("|cffff8000" .. (d.metaName or "Legendary Meta") .. "|r") or ((d and d.metaName) and ("|cff0070dd" .. d.metaName .. "|r") or "|cffff4444Missing|r")
        p5.RateRows[1].L:SetText("Meta Gem:"); p5.RateRows[1].R:SetText(mVal); p5.RateRows[1].tipTitle = "Meta Gem Audit"; p5.RateRows[1].tipLines = { { "Equipped:", mVal }, { "Audit Tip:", "|cff00ccffPrimal Diamond Meta Gem grants major PvP combat stats.|r" } }

        local backLink = GetInventoryItemLink(unit, 15)
        local backQual = backLink and select(3, GetItemInfo(backLink)) or nil
        local cDisp = (d and (d.cloakName or d.cloak)) or "None"
        local cCheck = (d and (d.cloakName or d.cloak)) or ""; local isLeg = (backQual == 5) or (string.find(cCheck, "Xing-Ho", 1, true) or string.find(cCheck, "Jina-Kang", 1, true) or string.find(cCheck, "Fen-Yu", 1, true) or string.find(cCheck, "Gong-Lu", 1, true) or string.find(cCheck, "Qian-Le", 1, true) or string.find(cCheck, "Qian-Ying", 1, true)) or (d and d.cloak and (string.find(d.cloak, "Xing-Ho", 1, true) or string.find(d.cloak, "Jina-Kang", 1, true) or string.find(d.cloak, "Fen-Yu", 1, true) or string.find(d.cloak, "Gong-Lu", 1, true) or string.find(d.cloak, "Qian-Le", 1, true) or string.find(d.cloak, "Qian-Ying", 1, true) or d.cloak == "Legendary Cloak"))
        local clkCol = isLeg and "|cffff8000" or (backQual == 4 and "|cffa335ee" or "|cffffffff")
        local cValTxt = (not cDisp or cDisp == "None") and "|cff888888None|r" or (clkCol .. cDisp .. "|r"); p5.RateRows[2].L:SetText("Cloak:"); p5.RateRows[2].R:SetText(cValTxt); p5.RateRows[2].tipTitle = "Equipped Cloak"; p5.RateRows[2].tipLines = { { "Item:", cValTxt }, { "PvP Note:", "|cff00ccffItems above iLvl 540 scale down to 540 inside Rated Arenas & RBGs.|r" } }

        local tParts = {}
        local tiers = (d and d.tiers) or { T16 = (d and d.t16) or 0 }
        local tCols = { T16 = "|cffff8000", T15 = "|cffa335ee", T14 = "|cff0070dd" }
        for _, tk in ipairs({"T16", "T15", "T14"}) do
            local cnt = tiers[tk] or 0
            if cnt > 0 then
                local col = cnt >= 4 and "|cff00ff00" or (cnt >= 2 and "|cffffd100" or "|cffcccccc")
                table.insert(tParts, tCols[tk] .. tk .. ":|r" .. col .. cnt .. "/5|r")
            end
        end
        local tValTxt = #tParts > 0 and table.concat(tParts, " ") or "|cff8888880 / 5 pcs|r"; p5.RateRows[3].L:SetText("Tier Sets:"); p5.RateRows[3].R:SetText(tValTxt); p5.RateRows[3].tipTitle = "Tier Set Bonuses"; p5.RateRows[3].tipLines = { { "Detected Sets:", tValTxt }, { "Audit Tip:", "|cff00ccffSome specs use 2-piece PvE/PvP set bonuses in Arenas & RBGs.|r" } }

        p5.RateRows[4].L:SetText("Reforged:"); p5.RateRows[4].R:SetText(string.format("|cff00ccff%d items|r", (d and d.reforged) or 0)); p5.RateRows[4].tipTitle = "Reforging Audit"; p5.RateRows[4].tipLines = { { "Reforged Pieces:", tostring((d and d.reforged) or 0) }, { "Audit Tip:", "|cff00ccffReforge excess Hit/Exp (above 3%/6%) into your top PvP secondary stat.|r" } }
        p5.RateRows[5].L:SetText("Gems / Ench:"); p5.RateRows[5].R:SetText(d and string.format("|cff00ff00%d/%dG  %d/%dE|r", d.socFilled or 0, d.socTotal or 0, d.enchCur or 0, d.enchMax or 0) or "-"); p5.RateRows[5].tipTitle = "Gems & Enchants Audit"; p5.RateRows[5].tipLines = { { "Status:", p5.RateRows[5].R:GetText() or "-" }, { "Audit Tip:", "|cff00ccffEnsure all PvP sockets and enchants are filled.|r" } }

        local shortMap = { Engineering="Eng", Tailoring="Tailor", Inscription="Insc", Leatherworking="LW", Blacksmithing="BS", Jewelcrafting="JC", Enchanting="Ench", Alchemy="Alch", Herbalism="Herb", Mining="Mine", Skinning="Skin" }
        local pStr = "|cff888888None detected|r"
        if d and d.syncedProfs and #d.syncedProfs > 0 then
            local pp = {}
            for _, pr in ipairs(d.syncedProfs) do
                local rNum = tonumber(string.match(pr.skill, "^(%d+)")) or 0
                local rCol = rNum >= 600 and "|cff00ff00" or "|cffffd100"
                table.insert(pp, "|cff00ccff" .. (shortMap[pr.name] or pr.name) .. "|r " .. rCol .. "(" .. rNum .. ")|r")
            end
            pStr = table.concat(pp, " ")
        end
        p5.RateRows[6].L:SetText("Professions:"); p5.RateRows[6].R:SetText(pStr); p5.RateRows[6].tipTitle = "Professions Audit"; p5.RateRows[6].tipLines = { { "Detected:", pStr }, { "Audit Tip:", "|cff00ccffCrafting professions grant +320 primary stat in PvP.|r" } }
    end

    local st = (d and d.stats) or {}
    local dynStats = {}
    if hasExact then
        local pPower = isSelf and string.format("%.2f%%", GetCombatRatingBonus(24) or 0) or (st.pvp or "0.00%")
        local pResil = isSelf and string.format("%.2f%%", 72.0 + (GetCombatRatingBonus(16) or 0)) or (st.resil or "72.00%")
        local hp = isSelf and UnitHealthMax("player") or (st.hp or UnitHealthMax(unit) or 0)

        table.insert(dynStats, { specRole == "HEALER" and "PvP Power (Heal):" or "PvP Power (Dmg):", "|cff00ff00" .. pPower .. "|r" })
        table.insert(dynStats, { "PvP Resilience:", "|cff00ff00" .. pResil .. "|r" })
        table.insert(dynStats, { "Health:", "|cff00ff00" .. tostring(hp) .. "|r" })

        if specRole == "HEALER" then
            local _, spi = UnitStat("player", 5)
            local _, combatRegen = GetManaRegen()
            local mp5Val = isSelf and math.floor((combatRegen or 0) * 5 + 0.5) or (st.mp5 or 0)
            table.insert(dynStats, { "Spirit:", "|cff00ff00" .. tostring(isSelf and (spi or 0) or (st.spi or 0)) .. "|r" })
            table.insert(dynStats, { "Combat Regen (MP5):", "|cff00ff00" .. tostring(mp5Val) .. "|r" })
        else
            local _, sta = UnitStat("player", 3)
            table.insert(dynStats, { "Stamina:", "|cff00ff00" .. tostring(isSelf and (sta or 0) or (st.sta or 0)) .. "|r" })
            local _, str = UnitStat("player", 1); local _, agi = UnitStat("player", 2); local _, intel = UnitStat("player", 4)
            local isStrCls = (class == "WARRIOR" or class == "PALADIN" or class == "DEATHKNIGHT")
            local mVal = isSelf and (isCaster and (intel or 0) or (isStrCls and (str or 0) or (agi or 0))) or (isCaster and (st.int or 0) or (isStrCls and (st.str or 0) or (st.agi or 0)))
            local pLbl = isCaster and "Intellect:" or (isStrCls and "Strength:" or "Agility:")
            table.insert(dynStats, { pLbl, "|cff00ff00" .. tostring(mVal) .. "|r" })
        end

        local prioStr = (info and info.pvpArena) or ""
        local secPool = {
            { key = "Crit", row = { "Critical Strike:", "|cff00ff00" .. tostring(isSelf and string.format("%.2f%%", GetCritChance() or 0) or (st.crit or "0%")) .. "|r" } },
            { key = "Haste", row = { "Haste:", "|cff00ff00" .. tostring(isSelf and string.format("%.2f%%", isCaster and (UnitSpellHaste("player") or 0) or (GetMeleeHaste() or 0)) or (st.haste or "0%")) .. "|r" } },
            { key = "Mastery", row = { "Mastery:", "|cff00ff00" .. tostring(isSelf and string.format("%.2f%%", GetMasteryEffect() or 0) or (st.mast or "0%")) .. "|r" } },
        }
        table.sort(secPool, function(a, b)
            local pa = string.find(prioStr, a.key, 1, true) or 99
            local pb = string.find(prioStr, b.key, 1, true) or 99
            return pa < pb
        end)
        for _, item in ipairs(secPool) do table.insert(dynStats, item.row) end
    else
        local hp = UnitHealthMax(unit) or 0
        local isPvPReady = (pvpPieces >= 10 and hasMed)
        table.insert(dynStats, { "Health (Live):", "|cff00ff00" .. tostring(hp) .. "|r" })
        table.insert(dynStats, { "PvP Gear Pieces:", string.format("%s%d / %d|r", pvpPieces >= 12 and "|cff00ff00" or "|cffffffff", pvpPieces, totalItems) })
        table.insert(dynStats, { "PvP Readiness:", isPvPReady and "|cff00ff00READY|r" or "|cffff4444INCOMPLETE|r" })
        table.insert(dynStats, { "|cffffae42[No TwinGear Detected]|r", "|cff888888Limited Inspect|r" })
        table.insert(dynStats, { "|cffccccccPlayer has no TwinGear addon.|r", "" })
        table.insert(dynStats, { "|cffaaaaaa100% live sync is unavailable:|r", "" })
        table.insert(dynStats, { "|cff888888exact PvP Power, Resilience,|r", "" })
        table.insert(dynStats, { "|cff888888arena ratings & HKs need addon.|r", "" })
    end

    for i = 1, 8 do
        local row = p5.StatRows[i]
        if row and dynStats[i] then
            row.L:SetWidth(dynStats[i][2] == "" and 284 or 165)
            row.L:SetText(dynStats[i][1]); row.R:SetText(dynStats[i][2]); row:Show()
        elseif row then
            row:Hide()
        end
    end

    local rcc = class and RAID_CLASS_COLORS[class]; local hex = "|c" .. (rcc and rcc.colorStr or "ffffffff")
    p5.SpecTitle:SetText(hex .. (info and info.name or (class or "Spec")) .. "|r")
    p5.SpecSub:SetText("|cffffd100Caps, Breakpoints & Priority|r")

    local caps = {}
    local _, race = UnitRace(unit)
    local reqH = isCaster and 6.0 or 3.0
    if race == "Draenei" then reqH = reqH - 1.0 end
    local hitVal = hasExact and TG:FormatCapDiff(TG:ParsePct(st.hit), reqH, 340) or string.format("|cff00ccff%.1f%% Target Cap|r", reqH)
    table.insert(caps, { string.format("PvP Hit (%.1f%%):", reqH), hitVal, { { "PvP Hit Cap:", reqH .. "%" } } })

    if not isCaster then
        local reqE = (race == "Human" or race == "Dwarf" or race == "Orc" or race == "Gnome") and 2.0 or 3.0
        local expVal = hasExact and TG:FormatCapDiff(TG:ParsePct(st.exp), reqE, 340) or string.format("|cff00ccff%.1f%% Target Cap|r", reqE)
        table.insert(caps, { string.format("PvP Exp (%.1f%%):", reqE), expVal, { { "PvP Expertise Cap:", reqE .. "%" } } })
    end

    local PVP_SPEC_BPS = {
        [62]  = { unbuffed = {8855, 12396}, buffed = {6409, 9782},   spell = "Nether Tempest / Living Bomb" },
        [63]  = { unbuffed = {8855, 12396}, buffed = {6409, 9782},   spell = "Living Bomb / Combustion" },
        [64]  = { unbuffed = {8855, 12396}, buffed = {6409, 9782},   spell = "Nether Tempest" },
        [265] = { unbuffed = {6637, 9778},  buffed = {4717, 6637, 9778}, spell = "Agony / Unstable Affliction" },
        [267] = { unbuffed = {6637, 9778},  buffed = {4717, 6637},   spell = "Immolate" },
        [258] = { unbuffed = {8085, 10124}, buffed = {6002, 8085, 10124}, spell = "Vampiric Touch / SW:P" },
        [256] = { unbuffed = {4721, 8085},  buffed = {3039, 6343},   spell = "Renew / Divine Star" },
        [257] = { unbuffed = {4721, 8085},  buffed = {3039, 6343},   spell = "Renew / Sanctuary" },
        [102] = { unbuffed = {5273, 10289}, buffed = {5273, 10289},  spell = "Moonfire / Sunfire" },
        [105] = { unbuffed = {3043, 6652, 13163}, buffed = {3043, 6652, 13163}, spell = "Rejuvenation / Wild Growth" },
        [264] = { unbuffed = {3764, 7613},  buffed = {3764, 7613},   spell = "Riptide / Healing Rain" },
        [262] = { unbuffed = {5481, 9289},  buffed = {5481, 9289},   spell = "Flame Shock" },
        [270] = { unbuffed = {6141, 9158},  buffed = {3145, 6141, 9158}, spell = "Renewing Mist" },
        [65]  = { unbuffed = {3506, 7170},  buffed = {1326, 3506, 7170}, spell = "Eternal Flame" },
    }
    local bpSpec = PVP_SPEC_BPS[specID]
    if bpSpec and TG.GetAccurateHasteRating then
        local hRat = TG:GetAccurateHasteRating(d or { isSelf = isSelf, unit = unit }, st)
        local has5Haste = false
        for b = 1, 40 do
            local _, _, _, _, _, _, _, _, _, _, sId = UnitBuff(unit, b)
            if not sId then break end
            if sId == 24907 or sId == 49868 or sId == 51470 or sId == 135678 then has5Haste = true break end
        end
        local rawList = has5Haste and bpSpec.buffed or bpSpec.unbuffed
        local adj, nxt = {}, nil
        for _, bp in ipairs(rawList) do
            local v = (race == "Goblin") and math.floor((bp + 42500) / 1.01 - 42500) or bp
            table.insert(adj, v)
            if not nxt and hRat < v then nxt = v end
        end
        local bpTxt = not hasExact and string.format("|cff00ccff%s|r", table.concat(adj, " / ")) or (nxt and string.format("|cffffae42%d|r |cffdcdcdc(%s)|r", hRat, table.concat(adj, "/")) or string.format("|cff00ff00%d|r |cffdcdcdc(%s)|r", hRat, table.concat(adj, "/")))
        table.insert(caps, { "Haste BP:", bpTxt, {
            { "Current Haste:", hasExact and ("|cffffffff" .. hRat .. " Rating|r") or "|cffffae42Requires TwinGear|r" },
            { "Key Spell(s):", "|cffffd100" .. bpSpec.spell .. "|r" },
            { has5Haste and "5% Buff Active:" or "Unbuffed PvP BPs:", "|cff00ccff" .. table.concat(adj, " / ") .. "|r" },
            { "With 5% Haste Buff:", "|cff888888" .. table.concat(bpSpec.buffed, " / ") .. "|r" },
        } })
    end
    local function ShortP(s) return (s or "-"):gsub("^Intellect > ",""):gsub("^Agility > ",""):gsub("^Strength > ",""):gsub("^Stamina > ",""):gsub("PvP Power","PvP") end
    table.insert(caps, { "Arena Prio:", "|cff66d9ff" .. ShortP(info and info.pvpArena) .. "|r", { { "Arena (2v2/3v3):", info and info.pvpArena or "-" }, { "Rated BG (RBG):", info and info.pvpBg or "-" } } })
    table.insert(caps, { "RBG Prio:", "|cffffae42" .. ShortP(info and info.pvpBg) .. "|r", { { "Arena (2v2/3v3):", info and info.pvpArena or "-" }, { "Rated BG (RBG):", info and info.pvpBg or "-" } } })
    -- table.insert(caps, { "PvP Gems:", "|cffffd100" .. shortGems .. "|r", { { "Full PvP Gem Setup:", info and info.pvpGems or "-" } } })
    -- table.insert(caps, { "PvP Ench:", "|cff00ff00" .. ((info and info.pvpEnch or "-"):gsub(" %(Weapon%)", ""):gsub(" %(Main Hand %+ Off Hand%)", ""):gsub("Rune of the ", ""):gsub("Rune of ", "")) .. "|r", { { "Recommended Enchant:", info and info.pvpEnch or "-" } } })

    p5.AuditRows[3].tipLines = { { "Equipped Weapons:", wTxt }, { "Audit Tip:", "|cff00ccffPrideful S15 PvP Weapons (iLvl 550) grant massive PvP Power.|r" } }
    if TG.SetTip then
        for idx = 1, 7 do
            local ar = p5.AuditRows[idx]
            if ar and ar.tipLines then TG:SetTip(ar, ar.tipTitle or "PvP Audit", ar.tipLines, "ANCHOR_RIGHT") end
        end
        for idx = 1, 6 do
            local rr = p5.RateRows[idx]
            if rr and rr.tipLines then TG:SetTip(rr, rr.tipTitle or (hasExact and "Arena & Rated BG" or "Target Gear Audit"), rr.tipLines, "ANCHOR_RIGHT") end
        end
    end

    for i = 1, 5 do
        local r = p5.CapRows[i]
        if caps[i] then
            if string.find(caps[i][1], "Prio", 1, true) or string.find(caps[i][1], "Haste BP", 1, true) then
                r.L:SetWidth(72); r.R:SetWidth(210)
            else
                r.L:SetWidth(115); r.R:SetWidth(167)
            end
            r.L:SetText("|cffffd100" .. caps[i][1] .. "|r"); r.R:SetText(caps[i][2])
            local cTitle = (info and info.name or (class or "Spec")) .. " — " .. caps[i][1]:gsub(":", "")
            local cLines = {}
            for _, ln in ipairs(caps[i][3] or {}) do table.insert(cLines, ln) end
            table.insert(cLines, { "PvP Scaling:", "|cff00ccffItems above iLvl 540 scale down to 540 inside Rated Arenas & RBGs.|r" })
            if TG.SetTip then TG:SetTip(r, cTitle, cLines, "ANCHOR_RIGHT") end
            r:Show()
        else
            r:Hide()
        end
    end
end
