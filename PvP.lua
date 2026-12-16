local _, TG = ...
if not TG then return end

local FLAT = "Interface\\ChatFrame\\ChatFrameBackground"

local PVP_SPEC_DATA = {
    [250] = { name = "Blood DK", role = "TANK", arena = "Str > PvP > Mast > Crit", bg = "Sta > Mast > PvP > Dodge", bp = "None (No fixed BP)", gems = "Meta: Austere Primal | Red: Str/PvP | Yellow: Mastery/PvP | Blue: PvP Power", ench = "Swordshattering / Crusader", food = "Black Pepper Ribs (+300 Str) or Spring Rolls (+450 Sta)", flask = "Flask of Winter's Bite (+1000 Str) or Earth (+1500 Sta)" },
    [251] = { name = "Frost DK", role = "MELEE", arena = "Str > PvP > Mast > Haste", bg = "Str > PvP > Mast > Crit", bp = "None (2H Obliterate)", gems = "Meta: Tyrannical Primal | Red: Str/PvP | Yellow: Mastery/PvP | Blue: PvP Power", ench = "Razorice + Crusader", food = "Black Pepper Ribs and Shrimp (+300 Str)", flask = "Flask of Winter's Bite (+1000 Str)" },
    [252] = { name = "Unholy DK", role = "MELEE", arena = "Str > PvP > Mast > Crit", bg = "Str > PvP > Mast > Haste", bp = "None (Necrotic Strike)", gems = "Meta: Tyrannical Primal | Red: Str/PvP | Yellow: Mastery/PvP | Blue: PvP Power", ench = "Fallen Crusader", food = "Black Pepper Ribs and Shrimp (+300 Str)", flask = "Flask of Winter's Bite (+1000 Str)" },
    [102] = { name = "Balance Druid", role = "CASTER", arena = "Int > PvP > Crit > Haste", bg = "Int > PvP > Haste > Crit", bp = "5273 Haste (4828 Gob)", gems = "Meta: Tyrannical Primal | Red: Int/PvP | Yellow: Crit/PvP | Blue: PvP Power", ench = "Jade Spirit + Major Int", food = "Mogu Fish Stew (+300 Int)", flask = "Flask of the Warm Sun (+1000 Int)" },
    [103] = { name = "Feral Druid", role = "MELEE", arena = "Agi > PvP > Mast > Crit", bg = "Agi > PvP > Mast > Crit", bp = "None (Bleed Burst)", gems = "Meta: Tyrannical Primal | Red: Agi/PvP | Yellow: Mastery/PvP | Blue: PvP Power", ench = "Dancing Steel", food = "Sea Mist Rice Noodles (+300 Agi)", flask = "Flask of Spring Blossoms (+1000 Agi)" },
    [104] = { name = "Guardian Druid", role = "TANK", arena = "Agi > PvP > Crit > Mast", bg = "Sta > Agi > Mast > Dodge", bp = "None (Flag Carrier)", gems = "Meta: Austere Primal | Red: Agi/Sta | Yellow: Mastery/Sta | Blue: Stamina", ench = "Dancing Steel / River's Song", food = "Sea Mist Rice Noodles (+300 Agi) or Spring Rolls (+450 Sta)", flask = "Flask of Spring Blossoms (+1000 Agi) or Earth (+1500 Sta)" },
    [105] = { name = "Resto Druid", role = "HEALER", arena = "Int > Spi > Haste > Mast", bg = "Int > Spi > Haste > Mast", bp = "3043 Rejuv / 6652 Efflo", gems = "Meta: Revitalizing Primal | Red: Int/PvP | Yellow: Haste/Mast | Blue: Spirit/PvP", ench = "Jade Spirit + Major Int", food = "Mogu Fish Stew (+300 Int) or Steamed Crab (+300 Spi)", flask = "Flask of the Warm Sun (+1000 Int) or Falling Leaves (+1000 Spi)" },
    [253] = { name = "BM Hunter", role = "RANGED", arena = "Agi > PvP > Crit > Mast", bg = "Agi > PvP > Crit > Mast", bp = "None (No fixed BP)", gems = "Meta: Tyrannical Primal | Red: Agi/PvP | Yellow: Crit/PvP | Blue: PvP Power", ench = "Blastington's Scope", food = "Sea Mist Rice Noodles (+300 Agi)", flask = "Flask of Spring Blossoms (+1000 Agi)" },
    [254] = { name = "MM Hunter", role = "RANGED", arena = "Agi > PvP > Crit > Haste", bg = "Agi > PvP > Crit > Haste", bp = "None (No fixed BP)", gems = "Meta: Tyrannical Primal | Red: Agi/PvP | Yellow: Crit/PvP | Blue: PvP Power", ench = "Blastington's Scope", food = "Sea Mist Rice Noodles (+300 Agi)", flask = "Flask of Spring Blossoms (+1000 Agi)" },
    [255] = { name = "Survival Hunter", role = "RANGED", arena = "Agi > PvP > Crit > Mast", bg = "Agi > PvP > Crit > Mast", bp = "None (No fixed BP)", gems = "Meta: Tyrannical Primal | Red: Agi/PvP | Yellow: Crit/PvP | Blue: PvP Power", ench = "Blastington's Scope", food = "Sea Mist Rice Noodles (+300 Agi)", flask = "Flask of Spring Blossoms (+1000 Agi)" },
    [62]  = { name = "Arcane Mage", role = "CASTER", arena = "Int > PvP > Mast > Haste", bg = "Int > PvP > Mast > Haste", bp = "None (No fixed BP)", gems = "Meta: Tyrannical Primal | Red: Int/PvP | Yellow: Mastery/PvP | Blue: PvP Power", ench = "Jade Spirit + Major Int", food = "Mogu Fish Stew (+300 Int)", flask = "Flask of the Warm Sun (+1000 Int)" },
    [63]  = { name = "Fire Mage", role = "CASTER", arena = "Int > Crit > PvP > Mast", bg = "Int > Crit > PvP > Haste", bp = "3056 Haste (Combustion)", gems = "Meta: Tyrannical Primal | Red: Int/Crit | Yellow: Crit | Blue: Crit/PvP", ench = "Jade Spirit + Major Int", food = "Mogu Fish Stew (+300 Int)", flask = "Flask of the Warm Sun (+1000 Int)" },
    [64]  = { name = "Frost Mage", role = "CASTER", arena = "Int > PvP > Haste > Crit", bg = "Int > PvP > Haste > Mast", bp = "25% Shatter Crit Cap", gems = "Meta: Tyrannical Primal | Red: Int/PvP | Yellow: Haste/PvP | Blue: PvP Power", ench = "Jade Spirit + Major Int", food = "Mogu Fish Stew (+300 Int)", flask = "Flask of the Warm Sun (+1000 Int)" },
    [268] = { name = "Brewmaster Monk", role = "TANK", arena = "Agi > PvP > Crit > Haste", bg = "Sta > Agi > Mast > Crit", bp = "None (Flag Carrier)", gems = "Meta: Austere Primal | Red: Agi/Sta | Yellow: Mastery/Crit | Blue: Stamina", ench = "Dancing Steel", food = "Sea Mist Rice Noodles (+300 Agi) or Spring Rolls (+450 Sta)", flask = "Flask of Spring Blossoms (+1000 Agi) or Earth (+1500 Sta)" },
    [269] = { name = "Windwalker Monk", role = "MELEE", arena = "Agi > PvP > Crit > Mast", bg = "Agi > PvP > Crit > Haste", bp = "None (No fixed BP)", gems = "Meta: Tyrannical Primal | Red: Agi/PvP | Yellow: Crit/PvP | Blue: PvP Power", ench = "Dancing Steel", food = "Sea Mist Rice Noodles (+300 Agi)", flask = "Flask of Spring Blossoms (+1000 Agi)" },
    [270] = { name = "Mistweaver Monk", role = "HEALER", arena = "Int > Spi > Crit > Haste", bg = "Int > Spi > Crit > Haste", bp = "3145 ReM / 6141 (+2)", gems = "Meta: Revitalizing Primal | Red: Int/Crit | Yellow: Crit | Blue: Spirit/PvP", ench = "Jade Spirit + Major Int", food = "Mogu Fish Stew (+300 Int) or Steamed Crab (+300 Spi)", flask = "Flask of the Warm Sun (+1000 Int) or Falling Leaves (+1000 Spi)" },
    [65]  = { name = "Holy Paladin", role = "HEALER", arena = "Int > Spi > Mast > Crit", bg = "Int > Spi > Mast > Haste", bp = "3506 Haste (EF +1 tick)", gems = "Meta: Revitalizing Primal | Red: Int/Mastery | Yellow: Mastery | Blue: Spirit/PvP", ench = "Jade Spirit + Greater Int", food = "Mogu Fish Stew (+300 Int) or Steamed Crab (+300 Spi)", flask = "Flask of the Warm Sun (+1000 Int) or Falling Leaves (+1000 Spi)" },
    [66]  = { name = "Prot Paladin", role = "TANK", arena = "Str > PvP > Haste > Mast", bg = "Sta > Mast > Haste > PvP", bp = "None (Flag Carrier)", gems = "Meta: Austere Primal | Red: Str/Sta | Yellow: Mastery/Haste | Blue: Stamina", ench = "Dancing Steel / Windsong", food = "Black Pepper Ribs (+300 Str) or Spring Rolls (+450 Sta)", flask = "Flask of Winter's Bite (+1000 Str) or Earth (+1500 Sta)" },
    [70]  = { name = "Retribution Paladin", role = "MELEE", arena = "Str > PvP > Mast > Crit", bg = "Str > PvP > Mast > Crit", bp = "None (No fixed BP)", gems = "Meta: Tyrannical Primal | Red: Str/PvP | Yellow: Mastery/PvP | Blue: PvP Power", ench = "Dancing Steel", food = "Black Pepper Ribs and Shrimp (+300 Str)", flask = "Flask of Winter's Bite (+1000 Str)" },
    [256] = { name = "Disc Priest", role = "HEALER", arena = "Int > Spi > Crit > Mast", bg = "Int > Spi > Mast > Crit", bp = "None (Divine Aegis)", gems = "Meta: Revitalizing Primal | Red: Int/Crit | Yellow: Crit/Mast | Blue: Spirit/PvP", ench = "Jade Spirit + Major Int", food = "Mogu Fish Stew (+300 Int) or Steamed Crab (+300 Spi)", flask = "Flask of the Warm Sun (+1000 Int) or Falling Leaves (+1000 Spi)" },
    [257] = { name = "Holy Priest", role = "HEALER", arena = "Int > Spi > Mast > Haste", bg = "Int > Spi > Mast > Haste", bp = "4721 Haste (Renew +2)", gems = "Meta: Revitalizing Primal | Red: Int/Mastery | Yellow: Mastery | Blue: Spirit/PvP", ench = "Jade Spirit + Major Int", food = "Mogu Fish Stew (+300 Int) or Steamed Crab (+300 Spi)", flask = "Flask of the Warm Sun (+1000 Int) or Falling Leaves (+1000 Spi)" },
    [258] = { name = "Shadow Priest", role = "CASTER", arena = "Int > PvP > Haste > Mast", bg = "Int > PvP > Haste > Mast", bp = "8085 VT / 10124 DP", gems = "Meta: Tyrannical Primal | Red: Int/PvP | Yellow: Haste/PvP | Blue: PvP Power", ench = "Jade Spirit + Major Int", food = "Mogu Fish Stew (+300 Int)", flask = "Flask of the Warm Sun (+1000 Int)" },
    [259] = { name = "Assassination Rogue", role = "MELEE", arena = "Agi > PvP > Mast > Crit", bg = "Agi > PvP > Mast > Crit", bp = "None (No fixed BP)", gems = "Meta: Tyrannical Primal | Red: Agi/PvP | Yellow: Mastery/PvP | Blue: PvP Power", ench = "Dancing Steel (MH + OH)", food = "Sea Mist Rice Noodles (+300 Agi)", flask = "Flask of Spring Blossoms (+1000 Agi)" },
    [260] = { name = "Combat Rogue", role = "MELEE", arena = "Agi > PvP > Haste > Mast", bg = "Agi > PvP > Haste > Mast", bp = "None (Killing Spree)", gems = "Meta: Tyrannical Primal | Red: Agi/PvP | Yellow: Haste/PvP | Blue: PvP Power", ench = "Dancing Steel (MH + OH)", food = "Sea Mist Rice Noodles (+300 Agi)", flask = "Flask of Spring Blossoms (+1000 Agi)" },
    [261] = { name = "Subtlety Rogue", role = "MELEE", arena = "Agi > PvP > Mast > Crit", bg = "Agi > PvP > Mast > Crit", bp = "None (Shadow Dance)", gems = "Meta: Tyrannical Primal | Red: Agi/PvP | Yellow: Mastery/PvP | Blue: PvP Power", ench = "Dancing Steel (MH + OH)", food = "Sea Mist Rice Noodles (+300 Agi)", flask = "Flask of Spring Blossoms (+1000 Agi)" },
    [262] = { name = "Elemental Shaman", role = "CASTER", arena = "Int > PvP > Mast > Haste", bg = "Int > PvP > Mast > Haste", bp = "None (Echo + Mastery)", gems = "Meta: Tyrannical Primal | Red: Int/PvP | Yellow: Mastery/PvP | Blue: PvP Power", ench = "Jade Spirit + Greater Int", food = "Mogu Fish Stew (+300 Int)", flask = "Flask of the Warm Sun (+1000 Int)" },
    [263] = { name = "Enhancement Shaman", role = "MELEE", arena = "Agi > PvP > Mast > Crit", bg = "Agi > PvP > Mast > Haste", bp = "None (Ascendance Burst)", gems = "Meta: Tyrannical Primal | Red: Agi/PvP | Yellow: Mastery/PvP | Blue: PvP Power", ench = "Dancing Steel (MH + OH)", food = "Sea Mist Rice Noodles (+300 Agi)", flask = "Flask of Spring Blossoms (+1000 Agi)" },
    [264] = { name = "Resto Shaman", role = "HEALER", arena = "Int > Spi > Mast > Haste", bg = "Int > Spi > Mast > Haste", bp = "3764 Riptide / 7613 HR", gems = "Meta: Revitalizing Primal | Red: Int/Mastery | Yellow: Mastery | Blue: Spirit/PvP", ench = "Jade Spirit + Greater Int", food = "Mogu Fish Stew (+300 Int) or Steamed Crab (+300 Spi)", flask = "Flask of the Warm Sun (+1000 Int) or Falling Leaves (+1000 Spi)" },
    [265] = { name = "Affliction Warlock", role = "CASTER", arena = "Int > PvP > Mast > Haste", bg = "Int > PvP > Mast > Haste", bp = "9778 Haste (Agony/UA)", gems = "Meta: Tyrannical Primal | Red: Int/PvP | Yellow: Mastery/PvP | Blue: PvP Power", ench = "Jade Spirit + Major Int", food = "Mogu Fish Stew (+300 Int)", flask = "Flask of the Warm Sun (+1000 Int)" },
    [266] = { name = "Demonology Warlock", role = "CASTER", arena = "Int > PvP > Mast > Haste", bg = "Int > PvP > Mast > Haste", bp = "8064 Haste (Doom +2)", gems = "Meta: Tyrannical Primal | Red: Int/PvP | Yellow: Mastery/PvP | Blue: PvP Power", ench = "Jade Spirit + Major Int", food = "Mogu Fish Stew (+300 Int)", flask = "Flask of the Warm Sun (+1000 Int)" },
    [267] = { name = "Destruction Warlock", role = "CASTER", arena = "Int > PvP > Mast > Crit", bg = "Int > PvP > Mast > Crit", bp = "None (Chaos Bolt Mast)", gems = "Meta: Tyrannical Primal | Red: Int/PvP | Yellow: Mastery/PvP | Blue: PvP Power", ench = "Jade Spirit + Major Int", food = "Mogu Fish Stew (+300 Int)", flask = "Flask of the Warm Sun (+1000 Int)" },
    [71]  = { name = "Arms Warrior", role = "MELEE", arena = "Str > PvP > Crit > Mast", bg = "Str > PvP > Crit > Mast", bp = "None (Colossus Burst)", gems = "Meta: Tyrannical Primal | Red: Str/PvP | Yellow: Crit/PvP | Blue: PvP Power", ench = "Dancing Steel / Chain", food = "Black Pepper Ribs and Shrimp (+300 Str)", flask = "Flask of Winter's Bite (+1000 Str)" },
    [72]  = { name = "Fury Warrior", role = "MELEE", arena = "Str > PvP > Crit > Mast", bg = "Str > PvP > Crit > Mast", bp = "None (No fixed BP)", gems = "Meta: Tyrannical Primal | Red: Str/PvP | Yellow: Crit/PvP | Blue: PvP Power", ench = "Dancing Steel (MH + OH)", food = "Black Pepper Ribs and Shrimp (+300 Str)", flask = "Flask of Winter's Bite (+1000 Str)" },
    [73]  = { name = "Prot Warrior", role = "TANK", arena = "Str > PvP > Crit > Mast", bg = "Sta > Mast > Dodge > PvP", bp = "None (Flag Carrier)", gems = "Meta: Austere Primal | Red: Str/Sta | Yellow: Mastery/Crit | Blue: Stamina", ench = "Dancing Steel / River's Song", food = "Black Pepper Ribs (+300 Str) or Spring Rolls (+450 Sta)", flask = "Flask of Winter's Bite (+1000 Str) or Earth (+1500 Sta)" },
}

local PVP_FOODS = {
    [104272] = "Ribs (+300 Str)", [104275] = "Noodles (+300 Agi)", [104277] = "Fish Stew (+300 Int)",
    [104280] = "Crab (+300 Spi)", [104283] = "Spring Rolls (+450 Sta)", [104267] = "Tiger Steak (+275 Str)",
    [104271] = "Stir Fry (+275 Agi)", [104274] = "Mist Soup (+275 Int)", [104276] = "Dumplings (+275 Spi)",
    [104273] = "Ribs (+600 Str)", [104278] = "Noodles (+600 Agi)", [104281] = "Fish Stew (+600 Int)", [104282] = "Crab (+600 Spi)", [104284] = "Spring Rolls (+900 Sta)",
}

local PVP_FLASKS = {
    [105696] = "Winter's Bite (+1000)", [105689] = "Spring Blossoms (+1000)", [105691] = "Warm Sun (+1000)",
    [105693] = "Falling Leaves (+1000)", [105694] = "Earth (+1500 Sta)", [127230] = "Crystal (+500 All)",
}

function TG:AttachModelZoom(model)
    if not model or model.__TG_ZoomReady then return end
    model.__TG_ZoomReady = true
    local function ApplyCenter(self)
        local isCat = (GetShapeshiftFormID and GetShapeshiftFormID() == 1)
        local catY = (TwinGearDB and TwinGearDB.catOffsetY) or -0.2
        self:SetPosition(isCat and -0.22 or -0.18, isCat and catY or 0, -0.04)
        if self.SetPortraitZoom then self:SetPortraitZoom(0) end
    end
    model:EnableMouse(true)
    ApplyCenter(model)

    local dragRot = false
    model:HookScript("OnMouseDown", function(self, btn)
        if btn == "LeftButton" then
            dragRot = true
        elseif btn == "RightButton" then
            ApplyCenter(self)
            self:SetFacing(0)
        end
    end)
    model:HookScript("OnMouseUp", function() dragRot = false end)
    model:HookScript("OnUpdate", function(self)
        if dragRot then
            local x = GetCursorPosition()
            if self.__prevX then
                self:SetFacing((self:GetFacing() or 0) + (x - self.__prevX) * 0.015)
            end
            self.__prevX = x
        else
            self.__prevX = nil
        end
    end)
end

local function CreateSummaryBox(parent, x, y, w, h)
    local box = CreateFrame("Frame", nil, parent)
    box:SetPoint("TOPLEFT", parent, "TOPLEFT", x, y)
    box:SetSize(w, h)
    box:SetBackdrop({
        bgFile = FLAT, edgeFile = FLAT, tile = false, edgeSize = 1,
        insets = { left = 1, right = 1, top = 1, bottom = 1 }
    })
    box:SetBackdropColor(0.04, 0.05, 0.08, 0.65)
    box:SetBackdropBorderColor(0.82, 0.65, 0.28, 0.25)
    return box
end

local function CreateSummaryHeader(parent, text, x, y, w)
    local h = parent:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    h:SetPoint("TOPLEFT", parent, "TOPLEFT", x, y)
    h:SetText("|cffffd100" .. text .. "|r")
    local line = parent:CreateTexture(nil, "ARTWORK")
    line:SetTexture(FLAT)
    line:SetVertexColor(0.82, 0.65, 0.28, 0.32)
    line:SetSize(w, 1)
    line:SetPoint("TOPLEFT", parent, "TOPLEFT", x, y - 16)
    return h
end

local function CreateSummaryRow(parent, x, y, w, tipTitle)
    local r = CreateFrame("Button", nil, parent)
    r:SetSize(w, 16)
    r:SetPoint("TOPLEFT", parent, "TOPLEFT", x, y)

    r.L = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    r.L:SetPoint("LEFT", r, "LEFT", 0, 0)
    r.L:SetJustifyH("LEFT")
    r.L:SetWordWrap(false)

    r.R = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    r.R:SetPoint("RIGHT", r, "RIGHT", 0, 0)
    r.R:SetJustifyH("RIGHT")
    r.R:SetWordWrap(false)

    local hl = r:CreateTexture(nil, "HIGHLIGHT")
    hl:SetTexture(FLAT); hl:SetAllPoints(r); hl:SetVertexColor(0.85, 0.68, 0.28, 0.12)

    r:SetScript("OnEnter", function(self)
        if not self.tipLines then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetFrameStrata("TOOLTIP")
        GameTooltip:AddLine("|cffffd100" .. (self.dynTitle or tipTitle or "PvP Details") .. "|r")
        for _, entry in ipairs(self.tipLines) do
            if entry[2] then
                GameTooltip:AddDoubleLine(entry[1], entry[2], 0.85, 0.85, 0.85, 1, 1, 1)
            else
                GameTooltip:AddLine(entry[1], 0.90, 0.90, 0.90, true)
            end
        end
        GameTooltip:Show()
    end)
    r:SetScript("OnLeave", function() GameTooltip:Hide() end)
    return r
end

local function GetIlvlColor(ilvl)
    ilvl = tonumber(ilvl) or 0
    if ilvl >= 566 then return "|cffff8000"
    elseif ilvl >= 522 then return "|cffa335ee"
    elseif ilvl >= 463 then return "|cff0070dd"
    elseif ilvl >= 410 then return "|cff1eff00"
    else return "|cff9d9d9d" end
end

local function FormatPvPCap(cur, req, mult, lvl)
    if (lvl or 90) < 90 then
        return string.format("|cff00ff00%.2f%% (Lvl %d)|r", cur, lvl)
    end
    local diff = cur - req
    if math.abs(diff) <= 0.15 then
        return string.format("|cff00ff00OK (%.2f%%)|r", cur)
    elseif diff > 0.15 then
        return string.format("|cffffaa00+%.2f%% (-%d)|r", diff, math.floor(diff * mult))
    else
        return string.format("|cffff4444-%.2f%% (+%d)|r", math.abs(diff), math.ceil(math.abs(diff) * mult))
    end
end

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
                tip:ClearLines()
                tip:SetInventoryItem(unit, slot)
                local isPvP = false
                for l = 1, tip:NumLines() do
                    local txt = _G["TwinGearPvPScanTipTextLeft" .. l] and _G["TwinGearPvPScanTipTextLeft" .. l]:GetText() or ""
                    if string.find(txt, "PvP Power", 1, true) or string.find(txt, "PvP Resilience", 1, true)
                       or string.find(txt, "Tyrannical Gladiator", 1, true) or string.find(txt, "Grievous Gladiator", 1, true)
                       or string.find(txt, "Prideful Gladiator", 1, true) or string.find(txt, "Malevolent Gladiator", 1, true) then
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
    local p5 = CreateFrame("Frame", nil, f)
    p5:SetAllPoints()
    p5:Hide()
    f.Page5 = p5

    local leftBox = CreateSummaryBox(p5, 12, -46, 236, 342)
    CreateSummaryHeader(leftBox, "PvP Equipment Audit", 16, -10, 204)

    p5.AuditRows = {}
    local auditLabels = { "PvP Gear Pieces:", "Average Item Level:", "Weapon:", "CC Break Trinket:", "PvP Proc Trinket:", "PvP Food (BG):", "PvP Flask (BG):" }
    for i, lbl in ipairs(auditLabels) do
        local r = CreateSummaryRow(leftBox, 16, -15 - (i * 15), 204, lbl)
        r.L:SetText(lbl)
        table.insert(p5.AuditRows, r)
    end

    p5.RateHeader = CreateSummaryHeader(leftBox, "Arena & Rated BG", 16, -162, 204)
    p5.RateRows = {}
    local rateLabels = { "Arena 2v2 Rating:", "Arena 3v3 Rating:", "Arena 5v5 Rating:", "Rated BG (RBG):", "Honor / Conquest:", "Honorable Kills:" }
    for i, lbl in ipairs(rateLabels) do
        local r = CreateSummaryRow(leftBox, 16, -166 - (i * 17), 204, lbl)
        r.L:SetText(lbl)
        table.insert(p5.RateRows, r)
    end


    local model = CreateFrame("PlayerModel", nil, p5)
    model:SetSize(236, 342)
    model:SetPoint("TOPLEFT", p5, "TOPLEFT", 252, -46)
    if TG.AttachModelZoom then TG:AttachModelZoom(model) end
    p5.Model = model

    local rightBox = CreateSummaryBox(p5, 492, -46, 236, 342)

    p5.StatsHeader = CreateSummaryHeader(rightBox, "PvP Stats |cff00ccff(Exact)|r", 16, -10, 204)
    p5.StatRows = {}
    for i = 1, 8 do
        local r = CreateSummaryRow(rightBox, 16, -14 - (i * 16), 204, "PvP Stat")
        table.insert(p5.StatRows, r)
    end

    p5.SpecTitle = rightBox:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    p5.SpecTitle:SetPoint("TOPLEFT", rightBox, "TOPLEFT", 16, -162)
    p5.SpecTitle:SetText("|cff69ccf0Spec|r")

    p5.SpecSub = rightBox:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    p5.SpecSub:SetPoint("TOPLEFT", rightBox, "TOPLEFT", 16, -176)
    p5.SpecSub:SetText("|cffffffffPvP Caps & Priorities|r")

    local specLine = rightBox:CreateTexture(nil, "ARTWORK")
    specLine:SetTexture(FLAT)
    specLine:SetVertexColor(0.82, 0.65, 0.28, 0.32)
    specLine:SetSize(204, 1)
    specLine:SetPoint("TOPLEFT", rightBox, "TOPLEFT", 16, -190)

    p5.CapRows = {}
    for i = 1, 6 do
        local r = CreateSummaryRow(rightBox, 16, -180 - (i * 16), 204, "PvP Guide")
        table.insert(p5.CapRows, r)
    end

    local sn = CreateFrame("Frame", nil, rightBox)
    sn:SetSize(204, 24)
    sn:SetPoint("BOTTOMLEFT", rightBox, "BOTTOMLEFT", 16, 8)
    sn:EnableMouse(true)
    sn.Txt = sn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    sn.Txt:SetAllPoints()
    sn.Txt:SetJustifyH("LEFT")
    sn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT", 8, 0)
        GameTooltip:SetText("TwinGear P2P Sync", 1, 0.82, 0)
        GameTooltip:AddLine("|cff00ccff• With TwinGear:|r Shares 100% exact PvP Power, Resilience, Hit/Expertise caps, and active buffs.", 0.9, 0.9, 0.9, true)
        GameTooltip:AddLine("|cff888888• Without TwinGear:|r Shows verified PvP gear audit, set bonuses & trinket checks only (WoW API hides remote player stats).", 0.9, 0.9, 0.9, true)
        GameTooltip:Show()
    end)
    sn:SetScript("OnLeave", function() GameTooltip:Hide() end)
    p5.SyncNote = sn
    p5.SyncText = sn.Txt
end

function TG:RefreshPage5(unitOverride)
    local f = TG.Frame or _G["TwinGearFrame"]
    if not f then return end
    TG:BuildPage5(f)
    local p5 = f.Page5

    local unit = unitOverride or TG.InspectUnit or "player"
    if not UnitExists(unit) or not UnitIsPlayer(unit) then
        unit = "player"
    end
    local isSelf = UnitIsUnit(unit, "player")
    local d = (TG.CurrentData and TG.CurrentData.unit == unit) and TG.CurrentData or nil
    local hasExact = isSelf or (d and d.isSynced)
    if p5.StatsHeader then
        p5.StatsHeader:SetText(hasExact and "PvP Stats |cff00ccff(Exact)|r" or "PvP Stats |cff00ccff(Gear Audit)|r")
    end
    if p5.SyncText then
        if hasExact then
            p5.SyncText:SetText("|cff00ccff[Sync Active]|r |cffffffff100% exact PvP stats.|r")
        else
            p5.SyncText:SetText("|cff888888Exact PvP stats require TwinGear.\nHover here for P2P Sync details.|r")
        end
    end

    if p5.Model and UnitExists(unit) then
        if TG.ApplyUnitModel then
            TG:ApplyUnitModel(p5.Model, unit)
        else
            p5.Model:ClearModel()
            p5.Model:SetUnit(unit)
            if p5.Model.RefreshUnit then p5.Model:RefreshUnit() end
            if p5.Model.SetPortraitZoom then p5.Model:SetPortraitZoom(0) end
            p5.Model:SetPosition(p5.Model.__tgZoom or -0.18, 0, p5.Model.__tgZ or -0.04)
            p5.Model:SetFacing(0)
        end
    end

    local lvl = UnitLevel(unit) or 90
    local _, class = UnitClass(unit)
    local specID = 0
    local role = "DAMAGER"
    if isSelf then
        local specIdx = GetSpecialization() or 0
        specID = specIdx > 0 and (GetSpecializationInfo(specIdx) or 0) or 0
        role = specIdx > 0 and GetSpecializationRole(specIdx) or "DAMAGER"
    else
        specID = (d and d.specID) or (GetInspectSpecialization and GetInspectSpecialization(unit) or 0)
        role = (d and d.role) or (specID > 0 and GetSpecializationRoleByID and GetSpecializationRoleByID(specID) or "DAMAGER")
    end
    local info = PVP_SPEC_DATA[specID]

    local specRole = info and info.role or role
    local isCaster = (specRole == "CASTER" or specRole == "HEALER" or class == "MAGE" or class == "WARLOCK" or class == "PRIEST" or specID == 102 or specID == 262 or role == "HEALER")

    local pvpPieces, totalItems, avgIlvl, hasMed, hasProc, trinketNames, setsFound = ScanPvPFull(unit)
    if d and d.ilvl and d.ilvl > 0 then
        avgIlvl = d.ilvl
    end

    -- LEFT PANEL: Equipment Audit (Self i Target)
    local setLines = { { "Equipped PvP Pieces:", string.format("|cff00ff00%d|r / |cffffffff%d|r", pvpPieces, totalItems) } }
    local hasSet = false
    for sName, cnt in pairs(setsFound) do
        hasSet = true
        table.insert(setLines, { sName .. ":", string.format("|cffa335ee%d / 5 pcs|r", cnt) })
    end
    if not hasSet then table.insert(setLines, { "Active PvP Set Bonus:", "|cffffaa00None (0/2 / 0/4)|r" }) end
    p5.AuditRows[1].R:SetText(string.format("%s%d / %d|r", pvpPieces >= 12 and "|cff00ff00" or "|cffffffff", pvpPieces, totalItems))
    p5.AuditRows[1].tipLines = setLines

    p5.AuditRows[2].R:SetText(GetIlvlColor(avgIlvl) .. tostring(avgIlvl) .. "|r")
    p5.AuditRows[2].tipLines = {
        { "Current Average iLvl:", GetIlvlColor(avgIlvl) .. tostring(avgIlvl) .. "|r" },
        { "Prideful Gladiator (S15):", "|cffa335eeiLvl 550|r" },
        { "Grievous Gladiator (S14):", "|cffa335eeiLvl 522|r" },
        { "Tyrannical Gladiator (S13):", "|cff0070ddiLvl 496|r" },
    }

    local mhL5, ohL5 = GetInventoryItemLink(unit, 16), GetInventoryItemLink(unit, 17)
    local mhI5, ohI5 = 0, 0
    if d and d.items then
        for _, it in pairs(d.items) do
            if (it.slot == 16 or it.slotID == 16 or it.slotName == "Main Hand") then mhL5 = mhL5 or it.link; mhI5 = it.ilvl or mhI5 end
            if (it.slot == 17 or it.slotID == 17 or it.slotName == "Off Hand") then ohL5 = ohL5 or it.link; ohI5 = it.ilvl or ohI5 end
        end
    end
    local wTxt, mhT, ohT = "|cffff3333None|r", "|cffff3333Empty|r", "|cff888888None|r"
    if mhL5 or (mhI5 or 0) > 0 then
        local _, _, _, il1, _, _, sub1, _, loc1 = GetItemInfo(mhL5 or "")
        il1 = il1 or mhI5 or 0
        mhT = mhL5 and (mhL5 .. " |cffffffff(" .. il1 .. ")|r") or ("iLvl " .. il1)
        if ohL5 or (ohI5 or 0) > 0 then
            local _, _, _, il2 = GetItemInfo(ohL5 or "")
            il2 = il2 or ohI5 or 0
            ohT = ohL5 and (ohL5 .. " |cffffffff(" .. il2 .. ")|r") or ("iLvl " .. il2)
            wTxt = string.format("%s%d / %d|r", GetIlvlColor(math.max(il1, il2)), il1, il2)
        else
            local tg = (loc1 == "INVTYPE_RANGED" or loc1 == "INVTYPE_RANGEDRIGHT") and (sub1 == "Bows" and "Bow" or sub1 == "Crossbows" and "Crossbow" or sub1 == "Guns" and "Gun" or "Ranged") or (loc1 == "INVTYPE_2HWEAPON" and "2H" or "MH")
            wTxt = string.format("%s%s %d|r", GetIlvlColor(il1), tg, il1)
        end
    end
    p5.AuditRows[3].R:SetText(wTxt)
    p5.AuditRows[3].tipLines = { { "Main Hand:", mhT }, { "Off Hand:", ohT } }
    p5.AuditRows[4].R:SetText(hasMed and "|cff00ff00OK|r" or "|cffff4444Missing|r")
    p5.AuditRows[7].tipLines = {
        { "CC Break Status:", hasMed and "|cff00ff00Active (Medallion / Human)|r" or "|cffff4444Missing CC Break!|r" },
        { "Trinket Slot 1:", "|cffffffff" .. (trinketNames[1] or "Empty") .. "|r" },
        { "Trinket Slot 2:", "|cffffffff" .. (trinketNames[2] or "Empty") .. "|r" },
    }

    local hasTrkSet = hasMed and hasProc
    p5.AuditRows[5].R:SetText(hasProc and "|cff00ff00OK|r" or "|cffff4444Missing|r")
    p5.AuditRows[7].tipLines = {
        { "Secondary PvP Trinket:", hasProc and "|cff00ff00Equipped|r" or "|cffffaa00Not Equipped|r" },
        { "2-Set Trinket Bonus:", hasTrkSet and "|cff00ff00Active (+2600 PvP Power)|r" or "|cffff4444Inactive (Requires 2 PvP Trinkets)|r" },
        { "Recommended:", "|cffffd100Badge of Conquest / Insignia|r" },
    }

    local activeFood, activeFlask = nil, nil
    for i = 1, 40 do
        local bName, _, _, _, _, _, _, _, _, _, sId = UnitBuff(unit, i)
        if not bName then break end
        if PVP_FOODS[sId] then activeFood = PVP_FOODS[sId] end
        if PVP_FLASKS[sId] then activeFlask = PVP_FLASKS[sId] end
        if bName == "Well Fed" and not activeFood then activeFood = "Well Fed" end
    end
    p5.AuditRows[6].R:SetText(activeFood and ("|cff00ff00" .. activeFood .. "|r") or "|cffffffffNone|r")
    p5.AuditRows[7].tipLines = {
        { "Active Buff:", activeFood and ("|cff00ff00" .. activeFood .. "|r") or "|cffffffffNone|r" },
        { "Best for Spec:", "|cffffd100" .. (info and info.food or "+300 Primary Stat Food") .. "|r" },
        { "Arena Rule (5.4.8):", "|cffaaaaaaDisabled inside Rated Arenas|r" },
    }

    p5.AuditRows[7].R:SetText(activeFlask and ("|cff00ff00" .. activeFlask .. "|r") or "|cffffffffNone|r")
    p5.AuditRows[7].tipLines = {
        { "Active Flask:", activeFlask and ("|cff00ff00" .. activeFlask .. "|r") or "|cffffffffNone|r" },
        { "Best for Spec:", "|cffffd100" .. (info and info.flask or "+1000 Primary Stat Flask") .. "|r" },
        { "Arena Rule (5.4.8):", "|cffaaaaaaDisabled inside Rated Arenas|r" },
    }

    -- LEFT PANEL: Ratings (Self) OR Target PvP Audit & Buffs (Inspect bez Inspect N/A)
    if isSelf then
        if p5.RateHeader then p5.RateHeader:SetText("|cffffd100Arena & Rated BG|r") end
        local defaultLabels = { "Arena 2v2 Rating:", "Arena 3v3 Rating:", "Arena 5v5 Rating:", "Rated BG (RBG):", "Honor / Conquest:", "Honorable Kills:" }
        local bracketNames = { "Arena 2v2", "Arena 3v3", "Arena 5v5", "Rated BG (RBG)" }
        for idx = 1, 4 do
            p5.RateRows[idx].L:SetText(defaultLabels[idx])
            local rating, seasonBest, weeklyPlayed, weeklyWon, seasonPlayed, seasonWon = 0, 0, 0, 0, 0, 0
            if GetPersonalRatedInfo then
                rating, seasonBest, weeklyPlayed, weeklyWon, seasonPlayed, seasonWon = GetPersonalRatedInfo(idx)
                rating = rating or 0
            end
            local col = rating >= 2200 and "|cffff8000" or (rating >= 1800 and "|cffa335ee" or (rating > 0 and "|cff00ff00" or "|cff888888"))
            p5.RateRows[idx].R:SetText(col .. tostring(rating) .. "|r")
            p5.RateRows[idx].dynTitle = bracketNames[idx]
            p5.RateRows[idx].tipLines = {
                { "Current Rating:", col .. tostring(rating) .. "|r" },
                { "Season Best:", "|cffffd100" .. tostring(seasonBest or 0) .. "|r" },
                { "Weekly (Won / Played):", string.format("|cff00ff00%d|r / |cffffffff%d|r", weeklyWon or 0, weeklyPlayed or 0) },
                { "Season (Won / Played):", string.format("|cff00ff00%d|r / |cffffffff%d|r", seasonWon or 0, seasonPlayed or 0) },
            }
        end
        p5.RateRows[5].L:SetText(defaultLabels[5])
        local _, honorCur = GetCurrencyInfo(392)
        local _, conqCur, _, conqEarned, conqMax = GetCurrencyInfo(390)
        p5.RateRows[5].R:SetText(string.format("|cffffd100%d|r / |cffffffff%d|r", honorCur or 0, conqCur or 0))
        p5.RateRows[5].tipLines = {
            { "Honor Points:", string.format("|cffffd100%d|r / |cffffffff4000|r", honorCur or 0) },
            { "Conquest Points:", "|cffa335ee" .. tostring(conqCur or 0) .. "|r" },
            { "Weekly Conquest Cap:", string.format("|cff00ff00%d|r / |cffffffff%d|r", conqEarned or 0, conqMax or 0) },
        }
        p5.RateRows[6].L:SetText(defaultLabels[6])
        local hk = GetPVPLifetimeStats and (GetPVPLifetimeStats() or 0) or 0
        p5.RateRows[6].R:SetText("|cffffffff" .. tostring(hk) .. "|r")
        p5.RateRows[6].tipLines = { { "Lifetime Honorable Kills:", "|cff00ff00" .. tostring(hk) .. "|r" } }
    else
        if p5.RateHeader then p5.RateHeader:SetText("|cffffd100Target PvP Audit & Buffs|r") end

        -- 1. PvP Set Bonus
        local bestSet, bestCnt = nil, 0
        for sName, cnt in pairs(setsFound) do
            if cnt > bestCnt then bestSet = sName; bestCnt = cnt end
        end
        p5.RateRows[1].L:SetText("PvP Set Bonus:")
        if bestCnt >= 4 then
            p5.RateRows[1].R:SetText(string.format("|cff00ff00%d / 5 (4pc)|r", bestCnt))
        elseif bestCnt >= 2 then
            p5.RateRows[1].R:SetText(string.format("|cff00ccff%d / 5 (2pc)|r", bestCnt))
        else
            p5.RateRows[1].R:SetText("|cffffffffNone|r")
        end
        p5.RateRows[1].tipLines = {
            { "Detected PvP Set:", bestSet and ("|cffa335ee" .. bestSet .. "|r") or "|cffffffffNone|r" },
            { "Equipped Pieces:", string.format("|cff00ff00%d / 5|r", bestCnt) },
        }

        -- 2. PvP Professions (detekce Tailor Lightweave, Engi Synapse Springs, BS sockety atd.)
        p5.RateRows[2].L:SetText("Professions:")
        local pFound = {}
        if d and d.profs then
            for _, k in ipairs({"Eng", "Tailor", "Insc", "LW", "BS", "JC", "Ench", "Alch"}) do
                if d.profs[k] then table.insert(pFound, "[" .. k .. "]") end
            end
        end
        p5.RateRows[2].R:SetText(#pFound > 0 and ("|cff00ccff" .. table.concat(pFound, " ") .. "|r") or "|cff888888None detected|r")
        p5.RateRows[2].tipLines = {
            { "Detected PvP Professions:", #pFound > 0 and ("|cff00ccff" .. table.concat(pFound, ", ") .. "|r") or "|cff888888None via enchants/tinkers|r" },
            { "PvP Perks:", "|cffaaaaaaTailor Cloak, Engi Gloves, BS Sockets|r" },
        }

        -- 3. Reforged Gear
        p5.RateRows[3].L:SetText("Reforged Items:")
        local refCnt = (d and d.reforged) or 0
        p5.RateRows[3].R:SetText(string.format("|cff00ccff%d items|r", refCnt))
        p5.RateRows[3].tipLines = { { "Reforged Gear Pieces:", "|cff00ccff" .. tostring(refCnt) .. "|r" } }

        -- 4-6. Live PvP / Raid Buffs na cili (5% Stats, 10% Stamina, 5% Crit)
        local hasStats, hasStam, hasCrit = false, false, false
        local statsSpells = { [1126]=1, [20217]=1, [115921]=1, [90363]=1 }
        local stamSpells  = { [21562]=1, [469]=1, [109773]=1, [90364]=1 }
        local critSpells  = { [1459]=1, [61316]=1, [24932]=1, [116781]=1, [24604]=1, [90309]=1, [126309]=1 }
        for i = 1, 40 do
            local bName, _, _, _, _, _, _, _, _, _, sId = UnitBuff(unit, i)
            if not bName then break end
            if statsSpells[sId] then hasStats = true end
            if stamSpells[sId] then hasStam = true end
            if critSpells[sId] then hasCrit = true end
        end

        p5.RateRows[4].L:SetText("5% Stats Buff:")
        p5.RateRows[4].R:SetText(hasStats and "|cff00ff00Yes|r" or "|cffffffffNo|r")
        p5.RateRows[4].tipLines = { { "5% Primary Stats:", hasStats and "|cff00ff00Active|r" or "|cffffffffMissing|r" } }

        p5.RateRows[5].L:SetText("10% Stamina:")
        p5.RateRows[5].R:SetText(hasStam and "|cff00ff00Yes|r" or "|cffffffffNo|r")
        p5.RateRows[5].tipLines = { { "10% Stamina Buff:", hasStam and "|cff00ff00Active|r" or "|cffffffffMissing|r" } }

        p5.RateRows[6].L:SetText("5% Crit Buff:")
        p5.RateRows[6].R:SetText(hasCrit and "|cff00ff00Yes|r" or "|cffffffffNo|r")
        p5.RateRows[6].tipLines = { { "5% Critical Strike:", hasCrit and "|cff00ff00Active|r" or "|cffffffffMissing|r" } }
    end

    -- RIGHT PANEL: Exact Stats (Self OR Synced Target OR Estimated Target)
    local st = (d and d.stats) or nil
    local function parsePct(val)
        if type(val) == "number" then return val end
        if type(val) == "string" then return tonumber(string.match(val, "([%d%.%-]+)")) or 0 end
        return 0
    end

    local pvpDmg, pvpHeal, pvpRating, resilRating, resilBonus, totalResil
    local mainStat, mainLabel, maxHp, ap, sp, critPct, hastePct, mastPct, effArmor, dodgePct, parryPct, hitPct, expPct

    if isSelf then
        pvpDmg = GetPvpPowerDamage and (GetPvpPowerDamage() or 0) or 0
        pvpHeal = GetPvpPowerHealing and (GetPvpPowerHealing() or 0) or 0
        pvpRating = GetCombatRating and (GetCombatRating(27) or 0) or 0
        resilRating = GetCombatRating and (GetCombatRating(16) or 0) or 0
        resilBonus = GetCombatRatingBonus and (GetCombatRatingBonus(16) or 0) or 0
        local baseResil = (lvl >= 90) and 72.0 or 0.0
        totalResil = baseResil + resilBonus

        if isCaster then
            hitPct = (GetCombatRatingBonus(8) or 0) + (GetSpellHitModifier and (GetSpellHitModifier() or 0) or 0)
        elseif class == "HUNTER" then
            hitPct = (GetCombatRatingBonus(7) or 0) + (GetHitModifier and (GetHitModifier() or 0) or 0)
        else
            hitPct = (GetCombatRatingBonus(6) or 0) + (GetHitModifier and (GetHitModifier() or 0) or 0)
        end
        expPct = ((class == "HUNTER") and select(2, GetExpertise()) or GetExpertise()) or 0

        local _, str = UnitStat("player", 1)
        local _, agi = UnitStat("player", 2)
        local _, sta = UnitStat("player", 3)
        local _, intel = UnitStat("player", 4)
        mainStat = str or 0; mainLabel = "Strength:"
        if (agi or 0) > mainStat then mainStat = agi; mainLabel = "Agility:" end
        if (intel or 0) > mainStat then mainStat = intel; mainLabel = "Intellect:" end
        maxHp = UnitHealthMax("player") or 0

        local baseAP, posAP, negAP = UnitAttackPower("player")
        ap = (baseAP or 0) + (posAP or 0) + (negAP or 0)
        if class == "HUNTER" then
            local rBase, rPos, rNeg = UnitRangedAttackPower("player")
            ap = (rBase or 0) + (rPos or 0) + (rNeg or 0)
        end
        sp = GetSpellBonusHealing and (GetSpellBonusHealing() or 0) or 0
        if GetSpellBonusDamage then
            for sch = 2, 7 do sp = math.max(sp, GetSpellBonusDamage(sch) or 0) end
        end

        critPct = GetCritChance and (GetCritChance() or 0) or 0
        if isCaster and GetSpellCritChance then critPct = GetSpellCritChance(2) or critPct
        elseif class == "HUNTER" and GetRangedCritChance then critPct = GetRangedCritChance() or critPct end
        hastePct = isCaster and (UnitSpellHaste and (UnitSpellHaste("player") or 0) or 0) or (GetMeleeHaste and (GetMeleeHaste() or 0) or 0)
        mastPct = GetMasteryEffect and (GetMasteryEffect() or 0) or 0
        local _, arm = UnitArmor("player")
        effArmor = arm or 0
        dodgePct = GetDodgeChance and (GetDodgeChance() or 0) or 0
        parryPct = GetParryChance and (GetParryChance() or 0) or 0
    else
        -- Target: pouzije Sync data, nebo dopocita pres TG:EstimateTargetStats z gearu 1:1 jako PvE Summary
        local est = (not st and TG.EstimateTargetStats) and TG:EstimateTargetStats(unit, specID) or nil
        local src = st or est
        pvpDmg = src and parsePct(src.pvp) or 0
        local isPureDPS = (class == "HUNTER" or class == "ROGUE" or class == "MAGE" or class == "WARLOCK" or class == "WARRIOR" or class == "DEATHKNIGHT")
        pvpHeal = isPureDPS and 0 or ((role == "HEALER") and pvpDmg or (pvpDmg * 0.70))
        pvpRating = math.floor(pvpDmg * 400 + 0.5)
        totalResil = src and parsePct(src.resil) or ((lvl >= 90) and 72.0 or 0.0)
        resilBonus = math.max(0, totalResil - ((lvl >= 90) and 72.0 or 0.0))
        resilRating = math.floor(resilBonus * 400 + 0.5)

        maxHp = UnitHealthMax(unit) or (st and tonumber(st.hp) or 0)
        mainLabel = isCaster and "Intellect:" or ((class == "ROGUE" or class == "HUNTER" or class == "MONK" or specID == 103 or specID == 104 or specID == 263) and "Agility:" or "Strength:")
        mainStat = (st and tonumber(st.main or (isCaster and st.int or ((class == "ROGUE" or class == "HUNTER" or class == "MONK" or specID == 103 or specID == 104 or specID == 263) and st.agi or st.str)))) or 0
        ap = (st and tonumber(st.ap)) or 0
        sp = (st and tonumber(st.sp)) or 0
        critPct = src and parsePct(src.crit) or 0
        hastePct = src and parsePct(src.haste) or 0
        mastPct = src and parsePct(src.mast) or 0
        hitPct = src and parsePct(src.hit) or 0
        expPct = src and parsePct(src.exp) or 0
        effArmor = (st and tonumber(st.armor)) or 0
        dodgePct = st and parsePct(st.dodge) or 0
        parryPct = st and parsePct(st.parry) or 0
    end

    local reqHit = isCaster and 6.0 or 3.0
    local isPureDPS = (class == "HUNTER" or class == "ROGUE" or class == "MAGE" or class == "WARLOCK" or class == "WARRIOR" or class == "DEATHKNIGHT")
    local isHealer = (specRole == "HEALER" or role == "HEALER")
    local isTank = (specRole == "TANK" or role == "TANK")
    local eqIlvl = (d and d.ilvl and d.ilvl > 0) and d.ilvl or avgIlvl
    local ilvlCol = GetIlvlColor(eqIlvl)

    local dynStats = {}
    local dCur = (d and d.items) and d or TG.CurrentData

    if isHealer then
        table.insert(dynStats, { "PvP Power (Heal):", string.format("|cff00ff00%.2f%%|r", pvpHeal), { { "PvP Power Rating:", "|cffffd100" .. tostring(pvpRating) .. "|r" }, { "PvP Healing Bonus:", string.format("|cff00ff00+%.2f%%|r", pvpHeal) } } })
    elseif isTank then
        table.insert(dynStats, { "PvP Power (Dmg):", string.format("|cff00ff00%.2f%%|r", pvpDmg), { { "PvP Power Rating:", "|cffffd100" .. tostring(pvpRating) .. "|r" }, { "PvP Damage Bonus:", string.format("|cff00ff00+%.2f%%|r", pvpDmg) } } })
        table.insert(dynStats, { "Dodge / Parry:", string.format("|cff00ff00%.2f%% / %.2f%%|r", dodgePct, parryPct), { { "Dodge Chance:", string.format("|cff00ff00%.2f%%|r", dodgePct) }, { "Parry Chance:", string.format("|cff00ff00%.2f%%|r", parryPct) } } })
    elseif isPureDPS then
        table.insert(dynStats, { "PvP Power (Dmg):", string.format("|cff00ff00%.2f%%|r", pvpDmg), { { "PvP Power Rating:", "|cffffd100" .. tostring(pvpRating) .. "|r" }, { "PvP Damage Bonus:", string.format("|cff00ff00+%.2f%%|r", pvpDmg) } } })
    else
        table.insert(dynStats, { "PvP Power (Dmg/Heal):", string.format("|cff00ff00%.1f%% / %.1f%%|r", pvpDmg, pvpHeal), { { "PvP Power Rating:", "|cffffd100" .. tostring(pvpRating) .. "|r" }, { "Damage / Heal:", string.format("|cff00ff00+%.2f%% / +%.2f%%|r", pvpDmg, pvpHeal) } } })
    end

    table.insert(dynStats, { "PvP Resilience:", string.format("|cff00ff00%.2f%%|r", totalResil), { { "Base Resilience (Lvl 90):", string.format("|cffffffff%.2f%%|r", (lvl >= 90) and 72.0 or 0.0) }, { "Gear Bonus:", string.format("|cff00ff00+%.2f%%|r (%d rating)", resilBonus, resilRating) } } })

    if isSelf or (dCur and dCur.isSynced and dCur.unit == unit) then
        local staVal = isSelf and select(2, UnitStat("player", 3)) or (st and tonumber(st.sta) or 0)
        table.insert(dynStats, { "Health / Stam:", string.format("|cff00ff00%dk|r / |cffffffff%d|r", math.floor(maxHp / 1000 + 0.5), staVal or 0), { { "Max Health:", "|cff00ff00" .. tostring(maxHp) .. "|r" }, { "Stamina:", "|cffffffff" .. tostring(staVal or 0) .. "|r" } } })
        table.insert(dynStats, { mainLabel, "|cff00ff00" .. tostring(mainStat) .. "|r", { { mainLabel, "|cff00ff00" .. tostring(mainStat) .. "|r" } } })
        local pwrLabel = isCaster and "Spell Power:" or ((class == "HUNTER") and "Ranged AP:" or "Attack Power:")
        table.insert(dynStats, { pwrLabel, "|cff00ff00" .. tostring(isCaster and sp or ap) .. "|r", { { pwrLabel, "|cff00ff00" .. tostring(isCaster and sp or ap) .. "|r" } } })
        local prioStr = (info and info.arena) or "Crit > Haste > Mast"
        local secMap = {
            Crit = { "Critical Strike:", string.format("|cff00ff00%.2f%%|r", critPct), { { "Critical Strike:", string.format("|cff00ff00%.2f%%|r (600 = 1%%)", critPct) } } },
            Haste = { "Haste:", string.format("|cff00ff00%.2f%%|r", hastePct), { { "Haste:", string.format("|cff00ff00%.2f%%|r (425 = 1%%)", hastePct) } } },
            Mast = { "Mastery:", string.format("|cff00ff00%.2f%%|r", mastPct), { { "Mastery:", string.format("|cff00ff00%.2f%%|r (600 = 1 pt)", mastPct) } } },
        }
        local added = {}
        for word in string.gmatch(prioStr, "[A-Za-z]+") do
            if secMap[word] and not added[word] and #dynStats < 8 then table.insert(dynStats, secMap[word]); added[word] = true end
        end
        for _, key in ipairs({ "Crit", "Haste", "Mast" }) do
            if not added[key] and #dynStats < 8 then table.insert(dynStats, secMap[key]); added[key] = true end
        end
    else
        table.insert(dynStats, { "Health:", "|cff00ff00" .. tostring(maxHp) .. "|r", { { "Max Health:", "|cff00ff00" .. tostring(maxHp) .. "|r" } } })
        local wpnTxt, mhTip, ohTip = "|cffff4444None|r", "|cffff4444Empty|r", "|cff888888None|r"
        local mhLink, ohLink = GetInventoryItemLink(unit, 16), GetInventoryItemLink(unit, 17)
        if dCur and dCur.items then
            for _, it in pairs(dCur.items) do
                if not mhLink and (it.slot == 16 or it.slotID == 16 or it.slotName == "Main Hand") and it.link then mhLink = it.link end
                if not ohLink and (it.slot == 17 or it.slotID == 17 or it.slotName == "Off Hand") and it.link then ohLink = it.link end
                if #trinketNames < 2 and (it.slotName == "Trinket 1" or it.slotName == "Trinket 2") and it.link then
                    local tName = GetItemInfo(it.link) or string.match(it.link, "%[(.-)%]")
                    if tName then table.insert(trinketNames, tName) end
                end
            end
        end
        if mhLink then
            local _, _, _, mhIlvl, _, _, mhSub, _, mhLoc = GetItemInfo(mhLink)
            mhIlvl = mhIlvl or 0; mhTip = mhLink .. " |cffffffff(" .. mhIlvl .. ")|r"
            if ohLink then
                local _, _, _, ohIlvl = GetItemInfo(ohLink)
                ohIlvl = ohIlvl or 0; ohTip = ohLink .. " |cffffffff(" .. ohIlvl .. ")|r"
                wpnTxt = string.format("%s%d / %d|r", GetIlvlColor(math.max(mhIlvl, ohIlvl)), mhIlvl, ohIlvl)
            else
                local tag = (mhLoc == "INVTYPE_RANGED" or mhLoc == "INVTYPE_RANGEDRIGHT") and (mhSub == "Bows" and "Bow" or mhSub == "Crossbows" and "Crossbow" or mhSub == "Guns" and "Gun" or "Ranged") or (mhLoc == "INVTYPE_2HWEAPON" and "2H" or "MH")
                wpnTxt = string.format("%s%s %d|r", GetIlvlColor(mhIlvl), tag, mhIlvl)
            end
        end
        table.insert(dynStats, { "Weapons (MH/OH):", wpnTxt, { { "Main Hand:", mhTip }, { "Off Hand:", ohTip } }, "Equipped Weapons" })
        local pveT5 = (hasMed and 1 or 0) + (hasProc and 1 or 0)
        local pvpCnt5 = math.min(#trinketNames, pveT5)
        local pveCnt5 = math.max(0, #trinketNames - pvpCnt5)
        local tTag5 = (#trinketNames == 0) and "" or ((pvpCnt5 == 0) and " |cff00ff00(PvE)|r" or ((pveCnt5 == 0) and " |cff00ccff(PvP)|r" or string.format(" |cffffaa00(%d PvE / %d PvP)|r", pveCnt5, pvpCnt5)))
        table.insert(dynStats, { "Trinkets:", string.format("%s%d / 2|r%s", (#trinketNames == 2) and "|cff00ff00" or "|cffff3333", #trinketNames, tTag5), { { "Trinket 1:", trinketNames[1] or "|cff888888Empty|r" }, { "Trinket 2:", trinketNames[2] or "|cff888888Empty|r" } }, "Equipped Trinkets" })
        table.insert(dynStats, { "", "", nil })
        table.insert(dynStats, { "|cff888888Target:|r", "|cff666666No TwinGear|r", nil })
        table.insert(dynStats, { "|cff888888Sync:|r", "|cff666666Unavailable|r", nil })
    end
    for i = 1, 8 do
        local row = p5.StatRows[i]
        local item = dynStats[i]
        if row and item then
            row:Show()
            row.L:SetText(item[1])
            row.R:SetText(item[2])
            row.tipLines = item[3]
            row.dynTitle = item[4]
        elseif row then
            row:Hide()
        end
    end

    local cc = RAID_CLASS_COLORS and RAID_CLASS_COLORS[class] or { r = 1, g = 0.82, b = 0 }
    local classHex = string.format("|cff%02x%02x%02x", (cc.r or 1) * 255, (cc.g or 0.82) * 255, (cc.b or 0) * 255)
    local specTitle = info and info.name or (class or "PvP Spec")
    p5.SpecTitle:SetText(classHex .. specTitle .. "|r")

    local function FormatSummaryStyleCap(curPct, targetPct, ratingPerPct)
        local diff = curPct - targetPct
        if math.abs(diff) < 0.05 then
            return "|cff00ff00OK|r"
        elseif diff > 0 then
            local overRating = math.floor(diff * ratingPerPct + 0.5)
            return string.format("|cffffaa00+%.2f%%|r |cffa335eeOver|r |cffffaa00(-%d)|r", diff, overRating)
        else
            local needRating = math.ceil(math.abs(diff) * ratingPerPct)
            return string.format("|cffff4444%.2f%% (+%d)|r", diff, needRating)
        end
    end

    local bpInfo = (info and (info.bp or info.breakpoint)) or "5273 Haste (4828 Gob)"
    local arenaPrio = (info and (info.arena or info.arenaPrio)) or "Int / Agi / Str > PvP Power > Crit > Haste"
    local bgPrio = (info and (info.bg or info.bgPrio)) or "Int / Agi / Str > PvP Power > Haste > Mastery"
    local enchStr = (info and (info.ench or info.enchant)) or "Jade Spirit / Dancing Steel"
    local gemStr = (info and (info.gems or info.gemStr)) or "Meta: Tyrannical Primal | Red: Primary / PvP Power | Yellow: Secondary / PvP Power | Blue: PvP Power"

    local dynCaps = {}
    local hitCapVal = isCaster and 6.0 or 3.0
    local hitCapRat = isCaster and 2040 or 1020
    table.insert(dynCaps, {
        string.format("PvP Hit (%.1f%%):", hitCapVal),
        FormatSummaryStyleCap(hitPct, hitCapVal, 340),
        {
            { isCaster and "Current Spell Hit:" or "Current Melee / Ranged Hit:", string.format("|cff00ff00%.2f%%|r", hitPct) },
            { "MoP 5.4.8 PvP Hit Cap:", string.format("|cffffd100%.2f%% (%d Rating)|r", hitCapVal, hitCapRat) },
            { "Note:", "|cffccccccPrevents misses against level 90 players.|r" },
        }
    })

    if not isCaster then
        table.insert(dynCaps, {
            "PvP Exp (3.0%):",
            FormatSummaryStyleCap(expPct, 3.0, 340),
            {
                { "Current Expertise:", string.format("|cff00ff00%.2f%%|r", expPct) },
                { "Standard PvP Cap:", "|cffffd1003.00% (1020 Rating)|r" },
                { "Vs Agi / Tank Specs:", "|cffffaa006.00%+ Recommended|r" },
            }
        })
    elseif isHealer and isSelf then
        local _, combatRegen = GetManaRegen()
        local mp5 = math.floor((combatRegen or 0) * 5 + 0.5)
        table.insert(dynCaps, {
            "Combat MP5:",
            "|cff00ccff" .. tostring(mp5) .. "|r",
            { { "Combat Mana Regen (MP5):", "|cff00ccff" .. tostring(mp5) .. "|r" } }
        })
    end

    if specID == 64 then
        local sDiff = critPct - 24.0
        local sCol = (sDiff >= 0) and "|cff00ff00OK|r" or string.format("|cffff4444%.2f%% (+%d)|r", sDiff, math.ceil(math.abs(sDiff) * 600))
        table.insert(dynCaps, {
            "Shatter (24%):",
            string.format("|cff00ff00%.2f%%|r (%s)", critPct, sCol),
            { { "Frost Shatter Soft-Cap:", "|cffffd10024.00% Unbuffed Crit (100% vs Frozen)|r" } }
        })
    else
        local coloredBp = bpInfo:gsub("(%d+)", "|cff00ff00%1|r|cffffffff")
        table.insert(dynCaps, {
            "Breakpoint:",
            "|cffffffff" .. coloredBp .. "|r",
            { { "MoP 5.4.8 PvP Breakpoint:", "|cffffffff" .. coloredBp .. "|r" } }
        })
    end

    table.insert(dynCaps, { "Arena Prio:", "|cff66d9ff" .. arenaPrio .. "|r", { { "Arena 2v2 / 3v3 Priority:", "|cff00ccff" .. arenaPrio .. "|r" } } })
    table.insert(dynCaps, { "BG / RBG:", "|cffffae42" .. bgPrio .. "|r", { { "Battleground / RBG Priority:", "|cffff8000" .. bgPrio .. "|r" } } })
    table.insert(dynCaps, {
        "Gems / Ench:", "|cffffffff" .. enchStr:gsub("River's Song", "River's") .. "|r",
        {
            { "Meta Gem:", "|cffffd100" .. (string.match(gemStr, "Meta: ([^|]+)") or "Tyrannical Primal") .. "|r" },
            { "Red Socket:", "|cffff5555" .. (string.match(gemStr, "Red: ([^|]+)") or "Primary / PvP Power") .. "|r" },
            { "Yellow Socket:", "|cffffff55" .. (string.match(gemStr, "Yellow: ([^|]+)") or "Secondary / PvP Power") .. "|r" },
            { "Blue Socket:", "|cff5599ff" .. (string.match(gemStr, "Blue: ([^|]+)") or "PvP Power / Spirit") .. "|r" },
            { "Weapon Enchant:", "|cff00ff00" .. enchStr .. "|r" },
        }
    })

    for i = 1, 6 do
        local row = p5.CapRows[i]
        local item = dynCaps[i]
        if row and item then
            row:Show()
            row.L:SetText(item[1])
            row.R:SetText(item[2])
            row.tipLines = item[3]
        elseif row then
            row:Hide()
        end
    end
end

local function HookPvPTab()
    local f = TG.Frame or _G["TwinGearFrame"]
    if not f or f.Tab5 then return end

    if f.Tab1 then f.Tab1:SetText("PvE") end
    if f.Tab4 then f.Tab4:SetText("Alts & Currencies") end

    f.Tab5 = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    f.Tab5:SetSize(64, 22)
    f.Tab5:SetPoint("LEFT", f.Tab1, "RIGHT", 6, 0)
    f.Tab5:SetText("PvP")

    if f.Tab2 then
        f.Tab2:ClearAllPoints()
        f.Tab2:SetPoint("LEFT", f.Tab5, "RIGHT", 6, 0)
    end

    if f.Model and TG.AttachModelZoom then TG:AttachModelZoom(f.Model) end
    local function EnforceCleanPvELines()
        if not f.Page1 then return end
        if f.StatsHeader then f.StatsHeader:ClearAllPoints(); f.StatsHeader:SetPoint("TOPLEFT", f.Page1, "TOPLEFT", 508, -52) end
        -- Skryti vsech zelenych/starych car vytvorenych UI.lua nebo Theme.lua
        for _, reg in ipairs({ f.Page1:GetRegions() }) do
            if reg:GetObjectType() == "Texture" and not reg.__isGoldHeaderLine then
                if reg:GetHeight() <= 4 and reg:GetWidth() >= 100 then
                    reg:Hide()
                    reg:SetAlpha(0)
                end
            end
        end
        for _, child in ipairs({ f.Page1:GetChildren() }) do
            for _, reg in ipairs({ child:GetRegions() }) do
                if reg:GetObjectType() == "Texture" and not reg.__isGoldHeaderLine then
                    if reg:GetHeight() <= 4 and reg:GetWidth() >= 100 then
                        reg:Hide()
                        reg:SetAlpha(0)
                    end
                end
            end
        end
        -- 4 ciste zlate linky (sirka 204px, x=28 vlevo, x=508 vpravo) 1:1 podle PvP panelu
        local coords = {
            { "l1", 28, -68 },
            { "l2", 28, -220 },
            { "l3", 508, -68 },
            { "l4", 508, -242 },
        }
        for _, c in ipairs(coords) do
            local key, lx, ly = c[1], c[2], c[3]
            if not f.Page1[key] then
                local ln = f.Page1:CreateTexture(nil, "OVERLAY")
                ln:SetTexture(FLAT)
                ln:SetSize(204, 1)
                ln:SetPoint("TOPLEFT", f.Page1, "TOPLEFT", lx, ly)
                ln.__isGoldHeaderLine = true
                f.Page1[key] = ln
            end
            f.Page1[key]:SetVertexColor(0.82, 0.65, 0.28, 0.32)
            f.Page1[key]:Show()
        end
    end
    EnforceCleanPvELines()
    f.EnforceCleanPvELines = EnforceCleanPvELines

    if f.AuditRows and f.AuditRows[6] then
        f.AuditRows[6]:Hide()
        if f.AuditRows[7] then
            f.AuditRows[7]:ClearAllPoints()
            f.AuditRows[7]:SetPoint("TOPLEFT", f.AuditRows[5], "BOTTOMLEFT", 0, -2)
            for _, reg in ipairs({ f.Page1:GetRegions() }) do
                if reg:GetObjectType() == "Texture" then
                    local _, _, _, _, ry = reg:GetPoint()
                    if ry and ry < -130 and ry > -175 and reg:GetHeight() <= 2 then
                        reg:ClearAllPoints()
                        reg:SetPoint("TOPLEFT", f.AuditRows[5], "BOTTOMLEFT", 0, -4)
                    end
                end
            end
        end
    end
    if f.GearRows and f.GearRows[8] then
        f.GearRows[8]:Hide()
    end

    f.Tab5:SetScript("OnClick", function()
        TG:SwitchTab(5)
    end)

    local origSwitch = TG.SwitchTab
    TG.SwitchTab = function(self, id)
        if f.Page5 then f.Page5:Hide() end
        origSwitch(self, id)
        if id == 5 then
            TG:RefreshPage5()
            if f.Page5 then f.Page5:Show() end
        end
        if TG.UpdateTabHighlight then TG.UpdateTabHighlight() end
    end

    -- Skryti stare oddelovaci linky u Professions a pridani zlate linky pod Caps & Breakpoints na PvE
    for _, reg in ipairs({ f.Page1:GetRegions() }) do
        if reg:GetObjectType() == "Texture" and reg ~= f.AuditHeader.__tgLine and reg ~= f.RaidHeader.__tgLine then
            local _, _, _, _, ry = reg:GetPoint()
            if ry and ry < -130 and ry > -180 and reg:GetHeight() <= 2 then
                reg:Hide()
            end
        end
    end
    if f.SpecGuideFrame and not f.SpecGuideFrame.__tgLine then
        local l3 = f.Page1:CreateTexture(nil, "OVERLAY")
        l3:SetTexture(FLAT); l3:SetVertexColor(0.82, 0.65, 0.28, 0.32); l3:SetSize(204, 1)
        l3:SetPoint("TOPLEFT", f.SpecGuideFrame, "TOPLEFT", 0, -35)
        f.SpecGuideFrame.__tgLine = l3
    end

    if TG.UpdateUI then
        local origUpdateUI = TG.UpdateUI
        TG.UpdateUI = function(self, data)
            origUpdateUI(self, data)
            if f.EnforceCleanPvELines then f.EnforceCleanPvELines() end
            if data and data.items and f.GearRows then
                local has2H = false
                local ohItem = data.items[16]
                local hasOH = (ohItem and not ohItem.empty and ohItem.ilvl) and true or false
                for i, r in ipairs(f.GearRows) do
                    r:Show()
                    local it = data.items[i]
                    if it and not it.empty and it.ilvl then
                        local iv = tonumber(it.ilvl) or 0
                        r.ILvl:SetText(GetIlvlColor(iv) .. tostring(iv) .. "|r" .. (it.upg and it.upg ~= "" and (" |cffffd100(" .. it.upg .. ")|r") or ""))
                        local st = r.Status:GetText() or ""
                        if it.profTag and it.profTag ~= "" then
                            st = st:gsub("|cff00ccff" .. it.profTag .. "|r", "|cffd896ff[" .. it.profTag .. "]|r")
                        end
                        if it.isReforged then
                            st = st:gsub("|cffaaaaaa%[Ref%]|r", "|cff00ccff[Ref]|r")
                        end
                        if it.slot == 16 or i == 15 then
                            local _,_,_,_,_,_,_,_,loc = GetItemInfo(it.link or "")
                            if loc == "INVTYPE_RANGED" or loc == "INVTYPE_RANGEDRIGHT" then
                                has2H = true
                                r.Slot:SetText("Ranged")
                                st = (st == "|cff00ff00OK|r") and "|cffffd100[Ranged]|r |cff00ff00OK|r" or ("|cffffd100[Ranged]|r " .. st)
                            elseif loc == "INVTYPE_2HWEAPON" and not hasOH then
                                has2H = true
                                r.Slot:SetText("2H Weapon")
                                st = (st == "|cff00ff00OK|r") and "|cffffd100[2H]|r |cff00ff00OK|r" or ("|cffffd100[2H]|r " .. st)
                            else
                                r.Slot:SetText("Main Hand")
                                st = (st == "|cff00ff00OK|r") and "|cffffd100[MH]|r |cff00ff00OK|r" or ("|cffffd100[MH]|r " .. st)
                            end
                        elseif it.slot == 17 or i == 16 then
                            r.Slot:SetText("Off Hand")
                            st = (st == "|cff00ff00OK|r") and "|cff40e0d0[OH]|r |cff00ff00OK|r" or ("|cff40e0d0[OH]|r " .. st)
                        end
                        if it.link and (string.find(it.link, "Gladiator", 1, true) or string.find(it.link, "Combatant", 1, true)) then
                            if st == "|cff00ff00OK|r" then
                                st = "|cffffae42[PvP]|r"
                            elseif not string.find(st, "%[PvP%]") then
                                st = "|cffffae42[PvP]|r " .. st
                            end
                        end
                        r.Status:SetText(st)
                    elseif it and it.empty then
                        if it.slot == 16 or i == 15 then
                            r.Slot:SetText((data.class == "HUNTER") and "Ranged" or "Main Hand")
                            r.Name:SetText("|cffff4444Missing|r")
                        elseif it.slot == 17 or i == 16 then
                            if has2H or data.class == "HUNTER" then
                                r:Hide()
                            else
                                r.Slot:SetText("Off Hand")
                                r.Name:SetText("|cffff4444Missing|r")
                            end
                        end
                    end
                end
            end
            if f.Page5 and f.Page5:IsShown() then
                TG:RefreshPage5(data and data.unit or TG.InspectUnit)
            end
        end
    end
    if TG.UpdateTabHighlight then TG.UpdateTabHighlight() end
end

local pvpInit = CreateFrame("Frame")
pvpInit:RegisterEvent("PLAYER_ENTERING_WORLD")
pvpInit:RegisterEvent("ACTIVE_TALENT_GROUP_CHANGED")
pvpInit:RegisterEvent("UNIT_AURA")
pvpInit:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
pvpInit:RegisterEvent("CURRENCY_DISPLAY_UPDATE")
pvpInit:SetScript("OnEvent", function(_, event, unit)
    if event == "PLAYER_ENTERING_WORLD" then
        if TG.After then TG:After(0.5, HookPvPTab) else HookPvPTab() end
    elseif (event ~= "UNIT_AURA" or unit == "player") and TG.Frame and TG.Frame.Page5 and TG.Frame.Page5:IsShown() then
        TG:RefreshPage5()
    end
end)
