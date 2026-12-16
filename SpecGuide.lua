-- TwinGear 2.3.2 - 100% Verified MoP Veins (5.4.8) Caps & Breakpoints
local _, TG = ...
if not TG then return end

local SPEC_CAPS = {
    -- Death Knight
    [250] = { name = "Blood DK", hit = 7.5, exp = 15.0 },
    [251] = { name = "Frost DK", hit = 7.5, exp = 7.5 },
    [252] = { name = "Unholy DK", hit = 7.5, exp = 7.5 },

    -- Druid
    [102] = { name = "Balance Druid", hit = 15.0, bps = { 3706, 5273, 10289 } },
    [103] = { name = "Feral Druid", hit = 7.5, exp = 7.5 },
    [104] = { name = "Guardian Druid", hit = 7.5, exp = 15.0 },
    [105] = { name = "Resto Druid", bps = { 3043, 6652, 13163 } },

    -- Hunter
    [253] = { name = "BM Hunter", hit = 7.5, exp = 7.5 },
    [254] = { name = "MM Hunter", hit = 7.5, exp = 7.5 },
    [255] = { name = "Survival Hunter", hit = 7.5, exp = 7.5 },

    -- Mage
    [62]  = { name = "Arcane Mage", hit = 15.0, bps = { 9762 } },
    [63]  = { name = "Fire Mage", hit = 15.0, bps = { 3056, 8096, 13163 } },
    [64]  = { name = "Frost Mage", hit = 15.0, bps = { 12490, 14242 } },

    -- Monk
    [268] = { name = "Brewmaster", hit = 7.5, exp = 15.0 },
    [270] = { name = "Mistweaver", bps = { 3145, 6141, 9158 } },
    [269] = { name = "Windwalker", hit = 7.5, exp = 7.5 },

    -- Paladin
    [65]  = { name = "Holy Paladin", bps = { 3506, 7170 } },
    [66]  = { name = "Prot Paladin", hit = 7.5, exp = 15.0, bps = { 21250 } },
    [70]  = { name = "Retribution", hit = 7.5, exp = 7.5 },

    -- Priest
    [256] = { name = "Disc Priest", bps = {} },
    [257] = { name = "Holy Priest", bps = { 4721, 13163 } },
    [258] = { name = "Shadow Priest", hit = 15.0, bps = { 8085, 10124, 14873 } },

    -- Rogue
    [259] = { name = "Assassination", hit = 7.5, exp = 7.5 },
    [260] = { name = "Combat Rogue", hit = 7.5, exp = 7.5 },
    [261] = { name = "Subtlety Rogue", hit = 7.5, exp = 7.5 },

    -- Shaman
    [262] = { name = "Elemental", hit = 15.0, bps = { 8882, 13163 } },
    [263] = { name = "Enhancement", hit = 7.5, exp = 7.5 },
    [264] = { name = "Resto Shaman", bps = { 3764, 7613, 8882 } },

    -- Warlock
    [265] = { name = "Affliction", hit = 15.0, bps = { 9778, 13737 } },
    [266] = { name = "Demonology", hit = 15.0, bps = { 8064, 14873 } },
    [267] = { name = "Destruction", hit = 15.0, bps = {} },

    -- Warrior
    [71]  = { name = "Arms Warrior", hit = 7.5, exp = 7.5 },
    [72]  = { name = "Fury Warrior", hit = 7.5, exp = 7.5 },
    [73]  = { name = "Prot Warrior", hit = 7.5, exp = 15.0 },
}

local function ParsePct(val)
    return tonumber(string.match(tostring(val or "0"), "([%d%.]+)")) or 0
end

local function GetAccurateHasteRating(d, s)
    local unit = (d and d.unit) or "player"
    if UnitExists(unit) and UnitIsUnit(unit, "player") then
        return GetCombatRating(20) or 0
    end
    if s and s.rawHaste and tonumber(s.rawHaste) and tonumber(s.rawHaste) > 0 then
        return tonumber(s.rawHaste)
    end
    local hPct = ParsePct(s and s.haste)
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
    if div > 1.0 then
        hPct = (((1 + hPct / 100) / div) - 1) * 100
    end
    return math.max(0, math.floor(hPct * 425))
end

local function FormatCapDiff(cur, req, ratingMult)
    ratingMult = ratingMult or 340
    local diff = cur - req
    if math.abs(diff) <= 0.15 then
        return string.format("|cff00ff00OK (%.2f%% / %.1f%%)|r", cur, req)
    elseif diff > 0.15 then
        return string.format("|cffffaa00+%.2f%% |cffd080ffOver|r|cffffaa00 (-%d)|r", diff, math.floor(diff * ratingMult))
    else
        return string.format("|cffff4444-%.2f%% (+%d)|r", math.abs(diff), math.ceil(math.abs(diff) * ratingMult))
    end
end

local function UpdateSpecBreakpoints()
    local f = TG.Frame or _G["TwinGearFrame"]
    if not f or not f.Page1 then return end

    if f.AuditRows then
        for _, r in ipairs(f.AuditRows) do
            if r:IsShown() and r.L and r.R then
                local lCheck = (r.L:GetText() or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
                if string.find(lCheck, "Equipped iLvl") then
                    local rClean = (r.R:GetText() or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", ""); local iv = tonumber(rClean:match("(%d+)")) or 0
                    if iv > 0 then
                        local iCol = TG.GetIlvlColor(iv)
                        r.R:SetText(iCol .. iv .. "|r")
                    end
                end
            end
            if r:IsShown() and r.R then
                local txt = r.R:GetText() or ""
                local ltxt = (r.L and r.L:GetText()) or ""
                if string.find(ltxt, "Lege%. Cloak") then
                    local cleanC = txt:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
                    local cloakPart, metaPart = string.match(cleanC, "^(.-)%s*(%+?[%a%s]*Meta.*)$")
                    if not cloakPart then
                        local dCur = TG.CurrentData or {}
                        local u = dCur.unit or "target"
                        local bLink = (UnitExists(u) and GetInventoryItemLink(u, 15)) or (dCur.items and (type(dCur.items[15]) == "table" and dCur.items[15].link or tostring(dCur.items[15] or ""))) or ""
                        local bQual = (dCur.items and type(dCur.items[15]) == "table" and dCur.items[15].qual) or nil
                        if not bQual and bLink ~= "" and GetItemInfo then
                            local _, _, q = GetItemInfo(bLink)
                            bQual = q
                        end
                        local qColors = { [0]="|cff9d9d9d", [1]="|cffffffff", [2]="|cff1eff00", [3]="|cff0070dd", [4]="|cffa335ee", [5]="|cffff8000" }
                        local cCol = (bQual and qColors[bQual]) or "|cff9d9d9d"

                        local hLink = (UnitExists(u) and GetInventoryItemLink(u, 1)) or (dCur.items and (type(dCur.items[1]) == "table" and dCur.items[1].link or tostring(dCur.items[1] or ""))) or ""
                        local g1 = string.match(hLink, "item:%d+:%d+:(%d+):") or ""
                        local hasLegeMeta = (g1 == "5030" or g1 == "5031" or g1 == "5032" or g1 == "5033")
                            or string.find(hLink, "95344") or string.find(hLink, "95345") or string.find(hLink, "95346") or string.find(hLink, "95347")
                        local mStr = ""
                        if hLink ~= "" then
                            if hasLegeMeta then
                                mStr = " |cffff8000+Meta|r"
                            elseif g1 ~= "" and g1 ~= "0" then
                                mStr = " |cff0070dd+Meta|r"
                            else
                                mStr = " |cffff4444No Meta|r"
                            end
                        end
                        r.R:SetText(cCol .. cleanC .. "|r" .. mStr)
                    elseif cloakPart then
                        cloakPart = cloakPart:gsub("^%s+", ""):gsub("%s+$", "")
                        local dCur = TG.CurrentData or {}
                        local u = dCur.unit or "player"
                        local isLegeCloak = string.find(cloakPart, "Xing%-Ho") or string.find(cloakPart, "Jina%-Kang") or string.find(cloakPart, "Fen%-Yu") or string.find(cloakPart, "Gong%-Lu") or string.find(cloakPart, "Qian%-") or string.find(cloakPart, "Legendary")
                        local cCol = "|cff9d9d9d"
                        if isLegeCloak then
                            cCol = "|cffff8000"
                        else
                            local bLink = (UnitExists(u) and GetInventoryItemLink(u, 15)) or (dCur.items and (type(dCur.items[15]) == "table" and dCur.items[15].link or tostring(dCur.items[15] or ""))) or ""
                            local bQual = (dCur.items and type(dCur.items[15]) == "table" and dCur.items[15].qual) or nil
                            if not bQual and bLink ~= "" and GetItemInfo then
                                local _, _, q = GetItemInfo(bLink)
                                bQual = q
                            end
                            local qColors = { [0]="|cff9d9d9d", [1]="|cffffffff", [2]="|cff1eff00", [3]="|cff0070dd", [4]="|cffa335ee", [5]="|cffff8000" }
                            if bQual and qColors[bQual] then cCol = qColors[bQual] end
                        end

                        local hLink = (UnitExists(u) and GetInventoryItemLink(u, 1)) or (dCur.items and (type(dCur.items[1]) == "table" and dCur.items[1].link or tostring(dCur.items[1] or ""))) or ""
                        local g1 = string.match(hLink, "item:%d+:%d+:(%d+):") or ""
                        local hasLegeMeta = (g1 == "5030" or g1 == "5031" or g1 == "5032" or g1 == "5033")
                            or string.find(hLink, "95344") or string.find(hLink, "95345") or string.find(hLink, "95346") or string.find(hLink, "95347")

                        local mStr = ""
                        if metaPart and string.find(metaPart, "No") then
                            mStr = " |cffff4444No Meta|r"
                        elseif hasLegeMeta then
                            mStr = " |cffff8000+Meta|r"
                        elseif metaPart and metaPart ~= "" then
                            mStr = " |cff0070dd+Meta|r"
                        end
                        r.R:SetText(cCol .. cloakPart .. "|r" .. mStr)
                    end
                elseif string.find(txt, "T1[456]:") then
                    txt = txt:gsub("(T1[456])(:)", "|cff33ddff%1|r|cffffaa00%2")
                    r.R:SetText(txt)
                elseif string.find(txt, "OK %(") or string.find(txt, "Pure PvE") then
                    local clean = txt:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
                    clean = clean:gsub("^([^%(]+)%s*(%b())", "|cff00ff00%1|r |cffdcdcdc%2|r")
                    r.R:SetText(clean)
                elseif string.find(txt, "%(%d+%)") then
                    local clean = txt:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
                    clean = clean:gsub("([%a%.]+)%s*(%(%d+%))", "|cffffd100%1|r |cff00ff00%2|r")
                    r.R:SetText(clean)
                end
            end
        end
    end

    if f.RaidRows then
        for _, r in ipairs(f.RaidRows) do
            if r:IsShown() and r.R then
                local txt = r.R:GetText() or ""
                local clean = txt:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
                local prog, hcNum = string.match(clean, "^(%d+/%d+)%s*%(HC:(%d+)%)")
                if prog and hcNum then
                    local hcCol = (tonumber(hcNum) or 0) > 0 and "|cffff8000" or "|cff999999"
                    r.R:SetText(string.format("|cff00ff00%s|r %s(HC:%s)|r", prog, hcCol, hcNum))
                end
            end
        end
    end

    if f.StatRows then
        for _, r in ipairs(f.StatRows) do
            if r:IsShown() and r.L then
                local lbl = r.L:GetText() or ""
                local lClean = lbl:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
                if string.find(lbl, "Hit Advisor") or string.find(lbl, "Haste BP") then
                    r:Hide()
                elseif string.find(lClean, "Equipped iLvl") and r.R then
                    local rClean = (r.R:GetText() or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
                    local iv = tonumber(rClean:match("(%d+)")) or 0
                    if iv > 0 then
                        local iCol = TG.GetIlvlColor(iv)
                        r.R:SetText(iCol .. iv .. "|r")
                    end
                end
            end
        end
    end

    if not f.SpecGuideFrame then
        local gf = CreateFrame("Frame", nil, f.Page1)
        gf:SetSize(204, 102)
        gf:SetPoint("TOPLEFT", f.Page1, "TOPLEFT", 508, -222)

        local sep = gf:CreateTexture(nil, "ARTWORK")
        sep:SetTexture("Interface\\ChatFrame\\ChatFrameBackground")
        sep:SetPoint("TOPLEFT", gf, "TOPLEFT", 0, 0)
        sep:SetPoint("TOPRIGHT", gf, "TOPRIGHT", 0, 0)
        sep:SetHeight(1)
        sep:SetVertexColor(0.82, 0.65, 0.28, 0.30)

        gf.Header = gf:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        gf.Header:SetPoint("TOPLEFT", gf, "TOPLEFT", 0, -7)
        gf.Header:SetJustifyH("LEFT")

        gf.SubHeader = gf:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        gf.SubHeader:SetPoint("TOPLEFT", gf.Header, "BOTTOMLEFT", 0, -4)
        gf.SubHeader:SetJustifyH("LEFT")
        gf.SubHeader:SetText("|cffffd100Caps & Breakpoints|r")

        gf.Rows = {}
        for i = 1, 3 do
            local r = CreateFrame("Frame", nil, gf)
            r:SetSize(204, 15)
            r:SetPoint("TOPLEFT", gf, "TOPLEFT", 0, -29 - (i * 17))
            r.L = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            r.L:SetPoint("LEFT", r, "LEFT", 0, 0)
            r.R = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            r.R:SetPoint("RIGHT", r, "RIGHT", 0, 0)
            gf.Rows[i] = r
        end
        f.SpecGuideFrame = gf
    end

    if f.SyncNote then
        if not f.SyncSep then
            local ssep = f.Page1:CreateTexture(nil, "ARTWORK")
            ssep:SetTexture("Interface\\ChatFrame\\ChatFrameBackground")
            ssep:SetPoint("TOPLEFT", f.Page1, "TOPLEFT", 508, -346)
            ssep:SetSize(204, 1)
            ssep:SetVertexColor(0.82, 0.65, 0.28, 0.35)
            f.SyncSep = ssep
        end
        f.SyncNote:SetParent(f.Page1)
        f.SyncNote:SetFrameLevel(f.Page1:GetFrameLevel() + 10)
        f.SyncNote:SetSize(204, 36)
        f.SyncNote:ClearAllPoints()
        f.SyncNote:SetPoint("TOPLEFT", f.Page1, "TOPLEFT", 508, -352)
        if f.SyncNote.Txt then
            f.SyncNote.Txt:SetFontObject("GameFontHighlightSmall")
            f.SyncNote.Txt:SetWordWrap(true)
        end
        f.SyncNote:Show()
    end

    if f.Title then
        local t = f.Title:GetText() or ""
        t = t:gsub("DEATHKNIGHT", "Death Knight"):gsub("(%u)(%u%u+)", function(a, b) return a .. string.lower(b) end)
        f.Title:SetText(t)
    end
    if f.Page2 and not f.Page2.__TG_Boxed then
        f.Page2.__TG_Boxed = true
        local eqBox = CreateFrame("Frame", nil, f.Page2)
        eqBox:SetPoint("TOPLEFT", f.Page2, "TOPLEFT", 12, -46)
        eqBox:SetSize(716, 342)
        eqBox:SetFrameLevel(f.Page2:GetFrameLevel())
        eqBox:SetBackdrop({
            bgFile = "Interface\\ChatFrame\\ChatFrameBackground",
            edgeFile = "Interface\\ChatFrame\\ChatFrameBackground",
            tile = false, edgeSize = 1, insets = { left = 1, right = 1, top = 1, bottom = 1 }
        })
        eqBox:SetBackdropColor(0.04, 0.05, 0.08, 0.65)
        eqBox:SetBackdropBorderColor(0.82, 0.65, 0.28, 0.25)

    end
    if f.GearRows then
        for i, row in ipairs(f.GearRows) do
            row:ClearAllPoints()
            row:SetSize(684, 17)
            row:SetPoint("TOPLEFT", f.Page2, "TOPLEFT", 28, -42 - (i * 18))
            for _, reg in ipairs({ row:GetRegions() }) do
                if reg:GetObjectType() == "FontString" then
                    local txt = reg:GetText() or ""
                    local clean = txt:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
                    local ilvlStr, curU, maxU = string.match(clean, "^(%d+)%s*%((%d+)/(%d+)%)$")
                    local plainIlvl = not ilvlStr and string.match(clean, "^(%d+)$")
                    if ilvlStr and curU and maxU then
                        local ilvl = tonumber(ilvlStr) or 0
                        local cU, mU = tonumber(curU) or 0, tonumber(maxU) or 0
                        local iCol = TG.GetIlvlColor(ilvl)
                        local uCol = (cU >= mU and mU > 0) and "|cffffd100" or (cU > 0 and "|cff33ddff" or "|cff9d9d9d")
                        reg:SetText(string.format("%s%d|r %s(%d/%d)|r", iCol, ilvl, uCol, cU, mU))
                    elseif plainIlvl then
                        local ilvl = tonumber(plainIlvl) or 0
                        if ilvl >= 60 and ilvl <= 650 then
                            local iCol = TG.GetIlvlColor(ilvl)
                            reg:SetText(string.format("%s%d|r", iCol, ilvl))
                        end
                    end
                end
            end
        end

    end
    if f.Page4 then
        for _, child in ipairs({ f.Page4:GetChildren() }) do
            if child:GetObjectType() == "Button" then
                local fs = child:GetFontString()
                if fs and fs:GetText() and string.find(fs:GetText(), "Clear") then
                    child:ClearAllPoints()
                    child:SetPoint("BOTTOMRIGHT", f.Page4, "BOTTOMRIGHT", -18, 48)
                end
            end
        end
    end

    local d = TG.CurrentData or {}
    local s = d.stats or {}
    local sid = d.specID or s.specID or 0
    local info = SPEC_CAPS[sid]
    local gf = f.SpecGuideFrame

    if not info then
        gf:Hide()
        return
    end

    local unit = d.unit or "player"
    local _, race = UnitRace(unit)
    race = race or d.race or ""

    local _, classToken = UnitClass(unit)
    classToken = classToken or (d and d.class) or ""
    local cObj = RAID_CLASS_COLORS and RAID_CLASS_COLORS[string.upper(classToken)]
    local hex = cObj and string.format("|cff%02x%02x%02x", cObj.r * 255, cObj.g * 255, cObj.b * 255) or "|cffffd100"
    gf.Header:SetText(hex .. info.name .. "|r")
    if gf.SubHeader then gf.SubHeader:SetText("|cffffd100Caps & Breakpoints|r") end
    local lines = {}

    if info.hit then
        local reqHit = (race == "Draenei") and (info.hit - 1.0) or info.hit
        table.insert(lines, { string.format("Hit (%.1f%%):", reqHit), FormatCapDiff(ParsePct(s.hit), reqHit, 340) })
    end

    if info.exp then
        local racialExp = (race == "Human" or race == "Dwarf" or race == "Orc" or race == "Gnome")
        local reqExp = racialExp and (info.exp - 1.0) or info.exp
        table.insert(lines, { string.format("Exp (%.1f%%):", reqExp), FormatCapDiff(ParsePct(s.exp), reqExp, 340) })
    end

    if info.bps and #info.bps > 0 then
        local hr = GetAccurateHasteRating(d, s)
        local adjBps = {}
        local highestIdx = 0
        for idx, bp in ipairs(info.bps) do
            local target = (race == "Goblin") and math.floor((bp + 42500) / 1.01 - 42500) or bp
            table.insert(adjBps, tostring(target))
            if hr >= target then highestIdx = idx end
        end
        local bpListStr = table.concat(adjBps, "/")
        local bpLabel = (sid == 64) and "Haste (NT BP):" or ((sid == 63) and "Haste (LB BP):" or ((sid == 66) and "Haste (50% Cap):" or "Haste BP:"))
        if highestIdx > 0 then
            table.insert(lines, { bpLabel, string.format("|cff00ff00%d|r |cffdcdcdc(%s)|r", hr, bpListStr) })
        else
            table.insert(lines, { bpLabel, string.format("|cffffaa00%d|r |cffdcdcdc(%s)|r", hr, bpListStr) })
        end
    end

    -- Specificke treti capy jen tam, kde skutece existuji
    if sid == 63 then
        local hr = GetAccurateHasteRating(d, s)
        local pyroBps = { 4046, 5177, 9541 }
        local adjPyro = {}
        local hitPyro = false
        for _, bp in ipairs(pyroBps) do
            local target = (race == "Goblin") and math.floor((bp + 42500) / 1.01 - 42500) or bp
            table.insert(adjPyro, tostring(target))
            if hr >= target then hitPyro = true end
        end
        local col = hitPyro and "|cff00ff00" or "|cffffaa00"
        table.insert(lines, { "Pyro/NT BP:", string.format("%s%d|r |cffdcdcdc(%s)|r", col, hr, table.concat(adjPyro, "/")) })
    elseif sid == 64 then
        table.insert(lines, { "Shatter (24%):", FormatCapDiff(ParsePct(s.crit), 24.0, 600) })
    elseif sid == 250 or sid == 73 then
        table.insert(lines, { "Parry / Dodge:", string.format("|cff00ff00%.1f%%|r / |cffdcdcdc%.1f%%|r", ParsePct(s.parry), ParsePct(s.dodge)) })
    elseif sid == 268 or sid == 269 then
        local hr = GetAccurateHasteRating(d, s)
        table.insert(lines, { "Haste Soft:", string.format("|cff00ff00%d|r |cffdcdcdc(4k-8k)|r", hr) })
    elseif sid == 70 then
        table.insert(lines, { "Haste (GCD):", string.format("|cff00ff00%s|r |cffdcdcdc(50%% Cap)|r", tostring(s.haste or "0%")) })
    elseif sid == 256 then
        table.insert(lines, { "Caps:", "|cffdcdcdcNone (Spirit > Crit)|r" })
    end

    for i = 1, 3 do
        local row = gf.Rows[i]
        if lines[i] then
            row.L:SetText("|cffffd100" .. lines[i][1] .. "|r")
            row.R:SetText(lines[i][2])
            row:Show()
        else
            row:Hide()
        end
    end
    gf:Show()
end

hooksecurefunc(TG, "InitUI", UpdateSpecBreakpoints)
if TG.UpdateUI then hooksecurefunc(TG, "UpdateUI", UpdateSpecBreakpoints) end
UpdateSpecBreakpoints()
