-- TwinGear 2.5.0 - Complete MoP 5.4.8 (Season 15 Prideful) PvP Class, Spec & BiS Guide
local _, TG = ...
if not TG then return end

TG.TwinStarPvPGuides = TG.TwinStarPvPGuides or {}

TG.PvPClassOrder = {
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


local function GetPvPSpecRoleColor(specName)
    if specName == "Blood" or specName == "Guardian" or specName == "Brewmaster" or specName == "Protection" then
        return "|cff4da6ff"
    elseif specName == "Restoration" or specName == "Holy" or specName == "Discipline" or specName == "Mistweaver" then
        return "|cff33ff66"
    else
        return "|cffff5555"
    end
end

local pvpScanTip = _G["TwinGearPvPBookScanTip"] or CreateFrame("GameTooltip", "TwinGearPvPBookScanTip", nil, "GameTooltipTemplate")
pvpScanTip:SetOwner(UIParent, "ANCHOR_NONE")

local function GetPvPCache()
    if not TwinGearDB then return {}, {} end
    TwinGearDB.PvPItemCache = TwinGearDB.PvPItemCache or {}
    TwinGearDB.PvPItemIlvl = TwinGearDB.PvPItemIlvl or {}
    return TwinGearDB.PvPItemCache, TwinGearDB.PvPItemIlvl
end

local function RecordPvPItem(id)
    if not id then return false end
    local name, _, _, ilvl = GetItemInfo(id)
    if name and ilvl then
        local cache, ilvlMap = GetPvPCache()
        local key = name:lower()
        if not ilvlMap[key] or ilvl >= ilvlMap[key] then
            ilvlMap[key] = ilvl
            cache[key] = id
        end
        return true
    end
    return false
end

local PvP_ScanQueue = {}
for id = 102600, 102960 do PvP_ScanQueue[#PvP_ScanQueue + 1] = id end
for id = 103150, 103560 do PvP_ScanQueue[#PvP_ScanQueue + 1] = id end

local pvpScanCursor, pvpScanElapsed = 1, 0
local pvpCacheLoader = CreateFrame("Frame")
local function StartPvPCacheWarmup()
    if pvpScanCursor > #PvP_ScanQueue or pvpCacheLoader.__running then return end
    pvpCacheLoader.__running = true
    pvpCacheLoader:SetScript("OnUpdate", function(self, elapsed)
        if not (TG.TwinStarPvPBookFrame and TG.TwinStarPvPBookFrame:IsShown()) then
            self:SetScript("OnUpdate", nil); self.__running = false; return
        end
        pvpScanElapsed = pvpScanElapsed + (elapsed or 0)
        if pvpScanElapsed < 0.08 then return end
        pvpScanElapsed = 0
        if pvpScanCursor > #PvP_ScanQueue then
            self:SetScript("OnUpdate", nil); self.__running = false; return
        end
        local limit = math.min(#PvP_ScanQueue, pvpScanCursor + 12)
        for i = pvpScanCursor, limit do
            local qid = PvP_ScanQueue[i]
            if not RecordPvPItem(qid) then
                pvpScanTip:ClearLines(); pvpScanTip:SetHyperlink("item:" .. qid)
            end
        end
        pvpScanCursor = limit + 1
    end)
end

local function ResolvePvPItemID(itemName)
    if not itemName then return nil end
    local cache = GetPvPCache()
    local key = itemName:lower()
    if cache[key] then return cache[key] end
    for _, id in ipairs(PvP_ScanQueue) do
        if RecordPvPItem(id) and cache[key] then return cache[key] end
    end
    return cache[key]
end

local function GetOrCreateTwinStarPvPBook()
    if TG.TwinStarPvPBookFrame then return TG.TwinStarPvPBookFrame end
    local bf = CreateFrame("Frame", "TwinGearTwinStarPvPBookFrame", UIParent)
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
            if cls and TG.PvPClassOrder then
                local uCls = tostring(cls):upper():gsub("%s+", "")
                for i, entry in ipairs(TG.PvPClassOrder) do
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

    local function GetPvPSpecRoleColor(specName)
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
        for i, entry in ipairs(TG.PvPClassOrder) do
            local cCol = RAID_CLASS_COLORS and RAID_CLASS_COLORS[entry.cls]
            local hex = cCol and string.format("|cff%02x%02x%02x", cCol.r*255, cCol.g*255, cCol.b*255) or "|cffffd100"
            table.insert(items, { label = hex .. entry.name .. "|r", value = i })
        end
        ShowDropMenu(self, items, function(pickedIdx) bf.__clsIdx = pickedIdx; bf.__spcIdx = 1; bf:RefreshContent() end)
    end)

    spcBtn:SetScript("OnClick", function(self)
        local cEntry = TG.PvPClassOrder[bf.__clsIdx] or TG.PvPClassOrder[1]
        local items = {}
        for j, sName in ipairs(cEntry.specs) do
            table.insert(items, { label = GetPvPSpecRoleColor(sName) .. sName .. "|r", value = j })
        end
        ShowDropMenu(self, items, function(pickedSpec) bf.__spcIdx = pickedSpec; bf:RefreshContent() end)
    end)

    bf.__clsIdx, bf.__spcIdx, bf.__tabIdx = 1, 1, 1
    bf.__prevCls, bf.__nextCls, bf.__prevSpc, bf.__nextSpc = prevCls, nextCls, prevSpc, nextSpc

    local tabNames = { "1. Stats & Gems", "2. Talents & Comps", "3. Opener & Burst", "4. CC, DR & Defense", "5. PvP Macros", "6. Prideful S15 BiS" }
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

    local sf = CreateFrame("ScrollFrame", "TwinGearTwinStarPvPBookScroll", bf, "UIPanelScrollFrameTemplate")
    sf:SetPoint("TOPLEFT", 20, -122); sf:SetPoint("BOTTOMRIGHT", -36, 20)
    sf:SetFrameLevel(bf:GetFrameLevel() + 4)
    bf.Scroll = sf

    local content = CreateFrame("Frame", nil, sf)
    content:SetSize(700, 1000); sf:SetScrollChild(content); bf.Content = content

    local body = content:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    body:SetPoint("TOPLEFT", 10, -4); body:SetWidth(674); body:SetJustifyH("LEFT")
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
                local iid = ResolvePvPItemID(self.__itemName)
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
                            pvpScanTip:ClearLines()
                            pvpScanTip:SetHyperlink("item:" .. iid)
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
                    local iid = self.__itemId or ResolvePvPItemID(self.__itemName)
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
        local cEntry = TG.PvPClassOrder[self.__clsIdx] or TG.PvPClassOrder[1]
        local sName = cEntry.specs[self.__spcIdx] or cEntry.specs[1]
        local cCol = RAID_CLASS_COLORS and RAID_CLASS_COLORS[cEntry.cls]
        local hex = cCol and string.format("|cff%02x%02x%02x", cCol.r*255, cCol.g*255, cCol.b*255) or "|cffffd100"
        self.ClsLabel:SetText(hex .. cEntry.name .. "|r")
        self.SpcLabel:SetText(GetPvPSpecRoleColor(sName) .. sName .. "|r")

        local isHealer = (sName == "Restoration" or sName == "Holy" or sName == "Discipline" or sName == "Mistweaver")
        self.Tabs[3].Text:SetText(isHealer and "3. Healing & Saves" or "3. Opener & Burst")
        self.Tabs[4].Text:SetText(isHealer and "4. Kiting, DR & Def" or "4. CC, DR & Defense")

        for i, tb in ipairs(self.Tabs) do
            if i == self.__tabIdx then
                tb:SetBackdropColor(0.22, 0.18, 0.08, 1.0); tb:SetBackdropBorderColor(0.95, 0.78, 0.30, 1.0); tb.Text:SetTextColor(1, 0.85, 0.25)
            else
                tb:SetBackdropColor(0.08, 0.10, 0.16, 1.0); tb:SetBackdropBorderColor(0.30, 0.34, 0.45, 0.8); tb.Text:SetTextColor(0.80, 0.82, 0.88)
            end
        end

        for _, r in ipairs(self.BisRows) do r:Hide() end
        if self.MacroBoxes then
            for _, mb in ipairs(self.MacroBoxes) do mb:Hide() end
        end
        if self.MacroSecHeader then self.MacroSecHeader:Hide() end

        local key = cEntry.cls .. "_" .. sName:gsub("%s+", "")
        local data = TG.TwinStarPvPGuides and TG.TwinStarPvPGuides[key]
        local txt = (data and data[self.__tabIdx]) or ("|cffaaaaaaNo guide entry found for " .. key .. "|r")

        if self.__tabIdx == 6 and data and data[6] then
            self.Body:Hide()
            local rowIdx = 0
            local yOff = -2
            local inAltSec = false
            local innerW = (self.Content:GetWidth() or 700) - 24
            for line in txt:gmatch("[^\r\n]+") do
                local isHeader = line:match("^|cffffd100") ~= nil
                if isHeader and rowIdx > 1 then yOff = yOff - 10; inAltSec = true end
                rowIdx = rowIdx + 1
                local r = GetBisRow(rowIdx)
                r:ClearAllPoints()
                r:SetPoint("TOPLEFT", 0, yOff)
                r.Text:SetWidth(innerW)
                local cleanLine = line:gsub("%s*%{id:%d+%}", "")
                if rowIdx == 1 or isHeader then
                    r.Text:SetWordWrap(false)
                    r.Text:SetText(cleanLine)
                    r:SetHeight(25)
                    r.Bg:SetTexture(0.12, 0.14, 0.22, 0.7)
                    r.__itemId, r.__itemName = nil, nil
                    r:Show()
                    yOff = yOff - 27
                else
                    local isSlotLine = (not inAltSec) and (line:match("^• |cffffd100") ~= nil)
                    r.Text:SetWordWrap(not isSlotLine)
                    r.Text:SetText(cleanLine)
                    local rowH = isSlotLine and 23 or math.max(25, (r.Text:GetStringHeight() or 22) + 8)
                    r:SetHeight(rowH)
                    if rowIdx % 2 == 0 then r.Bg:SetTexture(1, 1, 1, 0.025) else r.Bg:SetTexture(0, 0, 0, 0) end
                    r.__itemId = nil
                    r.__isLeg = line:find("|cffff8000", 1, true) ~= nil
                    r.__isHeirloom = line:find("|cffe6cc80", 1, true) ~= nil
                    local cand = line:match("|cffa335ee([^|]+)|r") or line:match("|cffe6cc80([^|]+)|r") or line:match("|cffff8000([^|]+)|r")
                    r.__itemName = cand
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
                fmt = fmt:gsub("(• |cffffd100[^:]+:|r )", "\n%1\n   ")
                fmt = fmt:gsub("%s*%->%s*", " |cffffd100->|r ")
                fmt = fmt:gsub("##BIARROW##", "|cffffd100<->|r")
                fmt = fmt:gsub("\n(%s*%d+%. )", "\n   |cffffd100%1|r")
            else
                fmt = fmt:gsub(" %-> ", " |cffffd100->|r ")
            fmt = fmt:gsub("%[(2V2|3V3|RBG|ARENA|BG|CAP|DR|BURST|DEFENSE|OPENER|GLYPHS)([^%]]*)%]", "|cff00ccff[%1%2]|r")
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
                        mb.Hint:SetText("|cff88aaccClick box -> Ctrl+C to copy|r")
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

    bf.__prevCls:SetScript("OnClick", function() bf.__clsIdx = (bf.__clsIdx - 2) % #TG.PvPClassOrder + 1; bf.__spcIdx = 1; bf:RefreshContent() end)
    bf.__nextCls:SetScript("OnClick", function() bf.__clsIdx = bf.__clsIdx % #TG.PvPClassOrder + 1; bf.__spcIdx = 1; bf:RefreshContent() end)
    bf.__prevSpc:SetScript("OnClick", function() local s = TG.PvPClassOrder[bf.__clsIdx].specs; bf.__spcIdx = (bf.__spcIdx - 2) % #s + 1; bf:RefreshContent() end)
    bf.__nextSpc:SetScript("OnClick", function() local s = TG.PvPClassOrder[bf.__clsIdx].specs; bf.__spcIdx = bf.__spcIdx % #s + 1; bf:RefreshContent() end)

    bf:RegisterEvent("GET_ITEM_INFO_RECEIVED")
    bf:SetScript("OnEvent", function(self, ev, id)
        if ev == "GET_ITEM_INFO_RECEIVED" and id then
            local name = GetItemInfo(id)
            RecordPvPItem(id)
            if self.__hoverRow and MouseIsOver(self.__hoverRow) then
                self.__hoverRow:GetScript("OnEnter")(self.__hoverRow)
            end
        end
    end)
    bf:SetScript("OnHide", function() bf.__hoverRow = nil; if dropMenu then dropMenu:Hide() end end)
    bf:Hide()
    TG.TwinStarPvPBookFrame = bf
    return bf
end

function TG:OpenTwinStarPvPBook(classToken, specName)
    local bf = GetOrCreateTwinStarPvPBook()
    if classToken then
        local uCls = tostring(classToken):upper():gsub("%s+", "")
        for i, entry in ipairs(TG.PvPClassOrder) do
            if entry.cls == uCls then
                bf.__clsIdx = i; bf.__spcIdx = 1
                if specName then
                    local tSpc = tostring(specName):lower():gsub("%s+", "")
                    for j, sp in ipairs(entry.specs) do
                        if sp:lower():gsub("%s+", "") == tSpc then bf.__spcIdx = j; break end
                    end
                end
                break
            end
        end
    end
    bf:RefreshContent()
    bf:Show()
    StartPvPCacheWarmup()
end

TG.TwinStarPvPGuides["DEATHKNIGHT_Blood"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (BLOOD RBG / ARENA TANK)|r

• |cff00ff88Stat Priority [RBG Flag Carrier & Base Defender]:|r Stamina > Mastery > PvP Resilience > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > Dodge / Parry > PvP Power.
• |cff66ccffWhy These Stats Win Games:|r |cff00ccffMastery (Blood Shield)|r turns every Death Strike heal into a massive physical absorb shield (up to 100% of your max HP with Vengeance!). |cff00ccff3.00% Hit & Expertise|r ensures Death Strike, Asphyxiate, and Death Grip never miss or get dodged from behind.
• |cffcc88ffRacial & Gear Notes:|r Draenei needs only |cff00ccff680 Hit|r (2.00%); Dwarf/Orc/Human with matching weapon racial needs only |cff00ccff680 Expertise|r (2.00%). Always equip the 2-piece PvP Trinket set bonus (|cff33ff66+2,600 PvP Power|r).

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeAustere Primal Diamond|r (+324 Stamina +2% Armor) or |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeDefender's Imperial Amethyst|r (+80 Parry / +120 Stam) or |cffa335eeBold Primordial Ruby|r (+160 Str)
• |cffffd100Yellow:|r |cffa335eeMystic Sun's Radiance|r (+320 PvP Resilience) or |cffa335eeFractured Sun's Radiance|r (+320 Mastery)
• |cff4488ffBlue:|r |cffa335eeSolid River's Heart|r (+240 Stamina)

• |cff66ccffEnchants & Runeforging:|r 2H Weapon: |cff00ccffRune of the Stoneskin Gargoyle|r (+4% Stamina +2% Armor — best for RBG Flag Carrying) or |cff00ccffRune of Swordshattering|r (-60% Disarm duration vs. Warriors/Rogues). Shoulders: |cffa335eeGreater Ox Horn Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeSuperior Stamina|r. Bracers: |cffa335eeMajor Dodge|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeIronscale Leg Armor|r. Boots: |cffa335eePandaren's Step|r (Movement Speed + Mastery).
• |cff00ff88Professions:|r |cff00ccffBlacksmithing|r (2 extra sockets = +480 Stamina or +640 Resilience) + |cff00ccffEngineering|r (Nitro Boosts belt sprint in BGs + Synapse Springs) or |cff00ccffJewelcrafting|r (2x +320 Stamina Serpent's Eyes).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Roiling Blood|r (Blood Boil spreads Frost Fever & Blood Plague instantly to all nearby enemies — best for stopping base caps in RBGs) or |cffffd100Unholy Blight|r (10s anti-stealth AoE aura to pull Rogues/Druids out of stealth).
• |cffffd100T2 (Lv.30):|r |cffffd100Anti-Magic Zone|r (drops a 3s team-wide magic barrier — essential in RBG teamfights & vs. caster cleaves) or |cffffd100Lichborne|r (breaks Fear/Charm/Sleep + self-heal via Death Coil).
• |cffffd100T3 (Lv.45):|r |cffffd100Chilblains|r (50% AoE snare on Frost Fever — mandatory for kiting melee trains in WSG / Twin Peaks!) or |cffffd100Asphyxiate|r (5s ranged stun for 2v2 / base cap lockdown).
• |cffffd100T4 (Lv.60):|r |cffffd100Death Pact|r (instant 50% max HP emergency heal with Raise Dead — best anti-burst save!) or |cffffd100Conversion|r (sustained Runic Power self-heal in 1v1 / dampeners).
• |cffffd100T5 (Lv.75):|r |cffffd100Runic Corruption|r (smooth passive rune regeneration for continuous Death Strikes while kiting) or |cffffd100Blood Tap|r (stored manual Death Runes on demand).
• |cffffd100T6 (Lv.90):|r |cffffd100Desecrated Ground|r (second PvP Trinket + 10s total immunity to Stuns, Fears, Roots & Snares — mandatory for Flag Carriers!) or |cffffd100Remorseless Winter|r (AoE stun peel in RBG flag room).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Vampiric Blood|r (+40% healing received during VB instead of bonus HP — massive with healer support!), |cffa335eeGlyph of Anti-Magic Shell|r (absorbs 100% magic damage up to cap), |cffa335eeGlyph of Icebound Fortitude|r (cuts CD from 3m to 1.5m for frequent stun breaks).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cffcc88ff[Rated BG]|r Primary Role (Warsong Gulch / Twin Peaks):|r Premier Flag Carrier & Teamfight Peel Tank. Coordinate with your Mistweaver / Resto Druid healer and use |cffffd100Death Grip|r to yank enemy Rogues/Warriors off your healers.
• |cffffd100|cffcc88ff[Rated BG]|r Base Defender (Arathi Basin / Battle for Gilneas / Deepwind Gorge):|r Sit 25 yards from the flag in |cffffd100Blood Presence|r — spam |cffffd100Blood Boil|r / |cffffd100Death and Decay|r to interrupt flag caps while surviving 1v2/1v3 until reinforcements arrive.
• |cffffd100|cff00ff88[2v2 / 3v3 Arena]|r Viable Comps:|r |cffffd100Blood DK + Resto Druid / Holy Paladin|r (dampener attrition & Necrotic Strike pressure) or |cffffd100Vengeance Cleave|r (Blood DK / Arms Warrior / Healer).]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, FLAG CARRYING & KILL SETUP|r

• |cffffd100[OPENER] First 10 Seconds (RBG Flag Room / Base Fight):|r
  1. Activate |cffffd100Blood Presence|r (+25% Stamina, +10% damage reduction, +55% Armor) and |cffffd100Horn of Winter|r (+10% Attack Power & +10 Runic Power).
  2. Apply |cffffd100Frost Fever|r & |cffffd100Blood Plague|r instantly with |cffffd100Outbreak|r -> spread to all nearby enemies with |cffffd100Blood Boil|r (applies Weakened Blows -10% physical damage and 50% Chilblains snare!).
  3. Immediately land |cffffd100Death Strike|r (uses 1 Frost + 1 Unholy rune) to build your initial |cffffd100Blood Shield|r physical absorb before enemy burst connects.
• |cffffd100[SUSTAINED PRESSURE] Core Blood PvP Priority:|r
  1. Never cap both Frost and Unholy runes — weave |cffffd100Death Strike|r right after taking big hits so your Blood Shield scales with recent damage taken!
  2. Spend Blood Runes on |cffffd100Heart Strike|r (cleaves 3 targets + generates Runic Power) or |cffffd100Blood Boil|r (refreshes diseases + interrupts stealth/caps).
  3. Dump Runic Power into |cffffd100Rune Strike|r (procs Runic Corruption for faster Death Strikes) or |cffffd100Death Coil|r (when kiting out of melee range).
• |cffffd100[BURST & KILL WINDOW] Vengeance + Necrotic Strike Execute:|r
  1. When 2+ enemies tunnel you in RBG/2v2, your |cffffd100Vengeance|r Attack Power spikes to 50k+!
  2. Convert Death Runes into |cffffd100Necrotic Strike|r (stacks massive 150k+ healing absorption shields so the enemy healer cannot heal them) -> grip target behind a pillar with |cffffd100Death Grip|r -> stun with |cffffd100Asphyxiate|r (5s) -> finish below 35% HP with |cffffd100Soul Reaper|r!]=],
[4] = [=[|cffffd100CC CHAINS, DIMINISHING RETURNS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[DR] Diminishing Returns Rules (Never Waste CC!):|r In MoP 5.4.8, repeated CC of the same category within 18 seconds drops from **100% -> 50% -> 25% -> Immune**:
  1. |cff00ccffStun DR:|r |cffffd100Asphyxiate|r (5s) & |cffffd100Remorseless Winter|r (6s) share DR with Kidney Shot, Storm Bolt, Fist of Justice, and Deep Freeze.
  2. |cff00ccffSilence DR:|r |cffffd100Strangulate|r (5s) shares DR with Solar Beam, Garrote, and Priest Silence.
  3. |cff00ccffRoot DR:|r |cffffd100Chains of Ice|r (with Chilblains root) shares DR with Frost Nova and Entangling Roots.
• |cffffd100[DEFENSE] Cooldown Trading Rule (Rotate One by One — Never Overlap!):|r
  1. |cff33ff66Wave 1 — Magic Burst (Chaos Bolt / Deep Freeze / Combustion):|r Pop |cffffd100Anti-Magic Shell|r (45s CD — blocks 100% magic damage & prevents CC landing!) + drop |cffffd100Anti-Magic Zone|r for your healers.
  2. |cff33ff66Wave 2 — Physical Melee Burst (Recklessness / Shadow Blades / Wings):|r Pop |cffffd100Dancing Rune Weapon|r (+20% Parry for 12s) + |cffffd100Rune Tap|r (10% instant self-heal) + chain |cffffd100Death Strike|r.
  3. |cff33ff66Wave 3 — High Flag Carrier Debuff Stacks (5+ Stacks):|r Combine |cffffd100Vampiric Blood|r (glyphed +40% healing received) + |cffffd100Battlemaster Trinket|r -> summon |cffffd100Raise Dead|r + |cffffd100Death Pact|r (50% max HP instant heal) for a full health bar reset!
  4. |cff33ff66Stun Lock Escape:|r Break full stuns with |cffffd100Icebound Fortitude|r (glyphed 1.5m CD, -20% damage taken) or drop |cffffd100Desecrated Ground|r (10s CC immunity) — save your |cffffd100PvP Medallion|r for Smoke Bomb or lethal healer lockouts.
• |cffffd100[RBG] Roof & Ledge Kiting Trick (Warsong Gulch / Twin Peaks):|r Keep |cffffd100Chilblains|r 50% snare on melee trains, activate |cffffd100Death's Advance|r (+30% sprint + cannot be slowed below 100%!), jump off the balcony/tunnel ramp, and use |cffffd100Death Grip|r to pull the enemy healer or top DPS backward as you run away!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (BLOOD DK)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. Focus / Mouseover Death Grip + Chains of Ice Peel:
|cff66ccff#showtooltip Death Grip|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Death Grip|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Chains of Ice|r

• 2. Emergency Vampiric Blood + Battlemaster Trinket + Rune Tap:
|cff66ccff#showtooltip Vampiric Blood|r
|cff66ccff/cast Vampiric Blood|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/cast Rune Tap|r

• 3. Emergency Death Pact Heal (Auto-Summons Ghoul):
|cff66ccff#showtooltip Death Pact|r
|cff66ccff/castsequence reset=30 Raise Dead, Death Pact|r

• 4. Emergency Lichborne + Self Death Coil Heal (Breaks Fear):
|cff66ccff#showtooltip Lichborne|r
|cff66ccff/cast !Lichborne|r
|cff66ccff/cast [@player] Death Coil|r

• 5. Focus Asphyxiate / Strangulate Healer Lockdown:
|cff66ccff#showtooltip Asphyxiate|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Asphyxiate|r

• 6. Focus Mind Freeze Interrupt (Stops Cast):
|cff66ccff#showtooltip Mind Freeze|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Mind Freeze|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (BLOOD PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Dreadplate Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Choker of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Dreadplate Shoulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cloak of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Dreadplate Chestpiece|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armplates of Proficiency|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Dreadplate Gauntlets|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Girdle of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Dreadplate Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Warboots of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Signet of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Signet of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (All Races):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(CC Break — Human uses Badge of Victory)|r
• |cffffd100Trinket 2 (Flag Carrier):|r |cffa335eePrideful Gladiator's Emblem of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Battlemaster HP Use — +2600 PvP Power 2-Set)|r
• |cffffd100Weapon (2H):|r |cffa335eePrideful Gladiator's Decapitator|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Stoneskin Gargoyle)|r]=]
}

TG.TwinStarPvPGuides["DEATHKNIGHT_Frost"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (FROST 2H / DW PVP)|r

• |cff00ff88Stat Priority [2H Arena Burst]:|r Strength > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > PvP Power > Mastery > Crit > Haste.
• |cff00ff88Stat Priority [Dual-Wield Howling Blast Cleave]:|r Strength > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > Mastery > PvP Power > Crit > Haste.
• |cff66ccffWhy These Stats Win Games:|r |cff00ccff3.00% Hit & Expertise|r guarantees Obliterate, Necrotic Strike, Asphyxiate, and Death Grip never miss or get dodged from behind. In 2H, Strength + PvP Power turns Killing Machine Obliterates into massive single-target crits; in DW, Mastery boosts Frost Strike, Howling Blast, and Soul Reaper.
• |cffcc88ffRacial & Gear Notes:|r Human/Orc/Dwarf with matching weapon racial needs only |cff00ccff680 Expertise|r (2.00%); Draenei needs only |cff00ccff680 Hit|r (2.00%). Human equips 2x Prideful DPS trinkets (Badge + Insignia); other races pair Medallion + Insignia/Badge for the |cff33ff66+2,600 PvP Power|r 2-set bonus.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeBold Primordial Ruby|r (+160 Str)
• |cffffd100Yellow:|r |cffa335eeInscribed Vermilion Onyx|r (+80 Str / +160 Crit for 2H) or |cffa335eeKeen Vermilion Onyx|r (+80 Str / +160 Mastery for DW)
• |cff4488ffBlue:|r |cffa335eeEtched Imperial Amethyst|r (+80 Str / +160 Hit) or |cffa335eeRadiant Wild Jade|r (+160 PvP Power / +160 Mastery)

• |cff66ccffEnchants & Runeforging:|r 2H Weapon: |cff00ccffRune of the Fallen Crusader|r (+15% Str proc + 3% max HP heal). Dual-Wield: MH |cff00ccffRune of Razorice|r (+10% Frost vuln), OH |cff00ccffRune of the Fallen Crusader|r. Shoulders: |cffa335eeGreater Tiger Fang Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeExceptional Strength|r. Gloves: |cffa335eeSuper Strength|r. Legs: |cffa335eeAngerhide Leg Armor|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffBlacksmithing|r (2 extra sockets = +320 Str) + |cff00ccffEngineering|r (Synapse Springs +1,920 Str on-use every 1 min + Nitro Boosts in BGs) or |cff00ccffTailoring|r (Swordguard Embroidery +4,000 AP cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Plague Leech|r (consumes Blood Plague + Frost Fever to grant 2 instant Death Runes — mandatory for extra Necrotic Strikes or Obliterates when Outbreak is ready!).
• |cffffd100T2 (Lv.30):|r |cffffd100Lichborne|r (breaks Priest Fear/Charm/Sleep + self-heal via Death Coil) or |cffffd100Anti-Magic Zone|r (3s team magic barrier — essential vs. LSD / Godcomp / Shadowplay).
• |cffffd100T3 (Lv.45):|r |cffffd100Asphyxiate|r (5s ranged stun on 30s CD — core healer CC setup in 2v2/3v3!) or |cffffd100Chilblains|r (50% AoE root/snare vs. double melee cleaves & RBGs).
• |cffffd100T4 (Lv.60):|r |cffffd100Death Pact|r (instant 50% max HP burst heal with Raise Dead — best vs. 3v3 swaps) or |cffffd100Conversion|r (sustained Runic Power self-heal — king of 2v2 & long dampeners).
• |cffffd100T5 (Lv.75):|r |cffffd100Blood Tap|r (manual stored Death Runes on demand for 4x Necrotic Strike or Obliterate burst windows).
• |cffffd100T6 (Lv.90):|r |cffffd100Desecrated Ground|r (mandatory 2nd PvP Trinket + 10s CC immunity) or |cffffd100Remorseless Winter|r (AoE stun peel in RBG teamfights / TSG).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Icebound Fortitude|r (cuts CD to 1.5m for frequent stun breaks), |cffa335eeGlyph of Anti-Magic Shell|r (100% magic absorb), |cffa335eeGlyph of Shifting Presences|r (retains 70% Runic Power when swapping to Blood Presence — mandatory!).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Frost DK + Holy Paladin / Resto Druid / Disc Priest|r (unstoppable Necrotic Strike + Pillar burst pressure).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100TSG|r (Arms Warrior / Frost DK / Holy Paladin or Mistweaver), |cffffd100Walking Dead|r (Windwalker Monk / Frost DK / Healer), |cffffd100Liberty Cleave|r (Frost Mage / Frost DK / Holy Paladin).
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight Role:|r Target-caller & cleave death grip — yank enemy healers/casters into team AoE with |cffffd100Death Grip|r -> |cffffd100Remorseless Winter|r stun + |cffffd100Howling Blast|r cleave.]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, BURST KILL WINDOW & ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Arena & RBG):|r
  1. Start in |cffffd100Frost Presence|r (+20% Runic Power generation & 20% shorter CC duration!) -> apply |cffffd100Frost Fever|r & |cffffd100Blood Plague|r instantly via |cffffd100Outbreak|r.
  2. Immediately spend 1 Death/Unholy rune on |cffffd100Necrotic Strike|r (places healing absorb + 30% cast-time slow on target) and snare with |cffffd100Chains of Ice|r.
  3. Build 80+ Runic Power and 10–12 stacks of |cffffd100Blood Charge|r (Blood Tap) before committing offensive cooldowns.
• |cffffd100[BURST & KILL WINDOW] 2H Gladiator Kill Sequence:|r
  1. Pull kill target behind a pillar (breaking enemy healer LOS!) with |cffffd100Death Grip|r -> root with |cffffd100Chains of Ice|r.
  2. Lock enemy healer with |cffffd100Asphyxiate|r (5s stun) -> chain |cffffd100Strangulate|r (5s silence) or partner CC (HoJ / Paralysis / Deep Freeze).
  3. Pop |cffffd100Pillar of Frost|r (+20% Str + knockback immunity) + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  4. Unload |cffffd100Killing Machine|r procs into massive 2H |cffffd100Obliterate|r crits -> convert runes via |cffffd100Blood Tap|r & |cffffd100Plague Leech|r into 3–4 |cffffd100Necrotic Strikes|r -> dump Runic Power into |cffffd100Frost Strike|r -> execute below 35% HP with |cffffd100Soul Reaper|r!
• |cffffd100[DUAL-WIELD] RBG & Cleave Pressure:|r Spam |cffffd100Howling Blast|r on Frost/Death runes to melt stacked teams and dump Runic Power into high-Mastery |cffffd100Frost Strike|r crits.]=],
[4] = [=[|cffffd100CC CHAINS, PRESENCE SWAPPING & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[DEFENSE] Blood Presence Swapping (#1 Gladiator DK Skill):|r Frost DK has zero passive armor/DR in Frost Presence. The moment enemy melee pop cooldowns on you (Warrior Recklessness, Rogue Shadow Blades, Monk Tigereye Brew), immediately press your macro to swap into |cffffd100Blood Presence|r (+25% Stamina, +10% ALL damage reduction, +55% Armor) and heal with |cffffd100Death Strike|r / |cffffd100Conversion|r until their burst ends!
• |cffffd100[DR] Diminishing Returns & Healer Lockdown:|r
  1. |cff00ccffStun DR:|r |cffffd100Asphyxiate|r (5s) shares DR with Storm Bolt, Fist of Justice, Kidney Shot, and Deep Freeze.
  2. |cff00ccffSilence DR:|r |cffffd100Strangulate|r (5s) shares DR with Solar Beam, Garrote, and Priest Silence — chain Asphyxiate (5s) -> Strangulate (5s) for a **10-second unbroken healer lockout**!
  3. |cff00ccffDark Simulacrum Steals:|r Cast |cffffd100Dark Simulacrum|r right before a Mage casts Polymorph/Ice Block/Blink, a Paladin casts Divine Shield/HoJ, or a Druid casts Cyclone — you steal and cast their own spell!
• |cffffd100[DEFENSE] Cooldown Rotation (Never Overlap!):|r
  1. |cff33ff66Magic Burst (Mage Deep Freeze / Lock Chaos Bolt):|r Pre-pop |cffffd100Anti-Magic Shell|r (45s CD) so CC and magic damage are 100% absorbed.
  2. |cff33ff66Stun Kill Attempt:|r Break with |cffffd100Icebound Fortitude|r (glyphed 1.5m CD, -20% damage taken) -> if caught in a second stun/root chain, drop |cffffd100Desecrated Ground|r (10s CC immunity).
  3. |cff33ff66Low HP Emergency:|r Hit |cffffd100Death Pact|r (50% instant heal) or spam |cffffd100Death Siphon|r / |cffffd100Death Strike|r in Blood Presence!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (FROST DK)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Pillar of Frost + On-Use Trinket + Gloves:
|cff66ccff#showtooltip Pillar of Frost|r
|cff66ccff/cast Pillar of Frost|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r

• 2. Focus / Mouseover Death Grip + Chains of Ice Peel:
|cff66ccff#showtooltip Death Grip|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Death Grip|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Chains of Ice|r

• 3. Focus Asphyxiate / Strangulate Healer CC:
|cff66ccff#showtooltip Asphyxiate|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Asphyxiate|r

• 4. Focus Mind Freeze Interrupt (Stops Cast):
|cff66ccff#showtooltip Mind Freeze|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Mind Freeze|r

• 5. Focus Dark Simulacrum Spell Steal:
|cff66ccff#showtooltip Dark Simulacrum|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Dark Simulacrum|r

• 6. Blood / Frost Presence Toggle (With Glyph of Shifting Presences):
|cff66ccff#showtooltip|r
|cff66ccff/cast [stance:1] Frost Presence; Blood Presence|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (FROST PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Dreadplate Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Choker of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Dreadplate Shoulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cloak of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Dreadplate Chestpiece|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armplates of Proficiency|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Dreadplate Gauntlets|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Girdle of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Dreadplate Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Warboots of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Signet of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Signet of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Victory)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Victory|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Str — Human pairs with Badge of Victory)|r
• |cffffd100Weapon (2H Burst):|r |cffa335eePrideful Gladiator's Decapitator|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Fallen Crusader)|r
• |cffffd100Weapon (DW Cleave):|r |cffa335eePrideful Gladiator's Slicer|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(2x 1H Swords — Razorice + Fallen Crusader)|r]=]
}

TG.TwinStarPvPGuides["DEATHKNIGHT_Unholy"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (UNHOLY PVP — TIER 1 ARENA & RBG)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Strength > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > PvP Power > Mastery > Crit > Haste.
• |cff66ccffWhy Mastery Dominates S15 Unholy:|r Mastery (Dreadblade) increases ALL Shadow damage — directly boosting |cffffd100Necrotic Strike|r healing absorbs, |cffffd100Soul Reaper|r executes, |cffffd100Scourge Strike|r Shadow hit, |cffffd100Death Coil|r, and |cffffd100Blood Plague|r ticks!
• |cffcc88ffRacial & Gear Notes:|r Orc/Human/Dwarf with matching weapon racial needs only |cff00ccff680 Expertise|r (2.00%); Draenei needs only |cff00ccff680 Hit|r (2.00%). Human equips 2x Prideful DPS trinkets (Badge + Insignia); other races pair Medallion + Insignia/Badge for the |cff33ff66+2,600 PvP Power|r 2-set bonus.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeBold Primordial Ruby|r (+160 Str)
• |cffffd100Yellow:|r |cffa335eeKeen Vermilion Onyx|r (+80 Str / +160 Mastery)
• |cff4488ffBlue:|r |cffa335eeEtched Imperial Amethyst|r (+80 Str / +160 Hit) or |cffa335eeRadiant Wild Jade|r (+160 PvP Power / +160 Mastery)

• |cff66ccffEnchants & Runeforging:|r 2H Weapon: |cff00ccffRune of the Fallen Crusader|r (+15% Str proc + 3% max HP heal — essential for Gargoyle snapshotting!). Shoulders: |cffa335eeGreater Tiger Fang Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeExceptional Strength|r. Gloves: |cffa335eeSuper Strength|r. Legs: |cffa335eeAngerhide Leg Armor|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffBlacksmithing|r (2 extra sockets = +320 Str) + |cff00ccffEngineering|r (Synapse Springs +1,920 Str on-use for Gargoyle snapshotting + Nitro Boosts in BGs) or |cff00ccffTailoring|r (+4,000 AP cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Plague Leech|r (consumes Blood Plague + Frost Fever to grant 2 instant Death Runes for extra Necrotic Strikes — best in 2v2/3v3) or |cffffd100Unholy Blight|r (instant AoE disease spread + anti-stealth shroud in RBGs).
• |cffffd100T2 (Lv.30):|r |cffffd100Lichborne|r (breaks Fear/Charm/Sleep + self-heal via Death Coil) or |cffffd100Anti-Magic Zone|r (3s team magic barrier — mandatory vs. LSD / Shadowplay / Godcomp).
• |cffffd100T3 (Lv.45):|r |cffffd100Asphyxiate|r (5s ranged stun — pairs with Pet Gnaw for double-target stun setups!) or |cffffd100Chilblains|r (50% AoE root/snare in RBG teamfights).
• |cffffd100T4 (Lv.60):|r |cffffd100Death Pact|r (instant 50% max HP burst heal with Raise Dead — best in 3v3 & RBG) or |cffffd100Conversion|r (sustained Runic Power self-heal — king of 2v2 & dampeners).
• |cffffd100T5 (Lv.75):|r |cffffd100Blood Tap|r (on-demand Death Runes for Necrotic Strike chains and Soul Reaper executes).
• |cffffd100T6 (Lv.90):|r |cffffd100Desecrated Ground|r (mandatory 2nd PvP Trinket + 10s CC immunity) or |cffffd100Gorefiend's Grasp|r (RBG AoE grip pulling entire enemy team into Solar Beam / Ring of Frost!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Icebound Fortitude|r (cuts CD to 1.5m for frequent stun breaks), |cffa335eeGlyph of Anti-Magic Shell|r (100% magic absorb), |cffa335eeGlyph of Shifting Presences|r (keeps 70% Runic Power when swapping to Blood Presence — mandatory!).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Unholy DK + Resto Druid / Holy Paladin / Mistweaver|r (unstoppable Necrotic Strike + Gargoyle dampening pressure).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Shadowcleave|r (Affliction Lock / Unholy DK / Resto Druid or Shaman), |cffffd100TSG|r (Arms Warrior / Unholy DK / Holy Paladin), |cffffd100PHDK|r (MM Hunter / Unholy DK / Holy Paladin).
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight Role:|r Primary Target-Caller & AoE Grip Coordinator — pull enemy healers into |cffffd100Gorefiend's Grasp|r + |cffffd100Remorseless Winter|r / Solar Beam combos while blanketing Necrotic Strikes!]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, GARGOYLE SNAPSHOT & KILL ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Arena & RBG):|r
  1. Start in |cffffd100Unholy Presence|r (+20% movement speed + 0.5s shorter GCD!) -> apply |cffffd100Frost Fever|r & |cffffd100Blood Plague|r via |cffffd100Outbreak|r -> spread to nearby targets with |cffffd100Blood Boil|r (Roiling Blood) or |cffffd100Pestilence|r.
  2. Use |cffffd100Festering Strike|r (converts Blood + Frost runes into Death Runes and extends diseases!) -> dump Runic Power into |cffffd100Death Coil|r to stack 5 |cffffd100Shadow Infusion|r -> activate |cffffd100Dark Transformation|r on your Ghoul!
• |cffffd100[BURST & KILL WINDOW] Gargoyle Snapshot + Necrotic Lock:|r
  1. |cff00ccffGargoyle Snapshotting (Patch 5.4.8):|r |cffffd100Summon Gargoyle|r locks in your Attack Power & Haste at cast time! Wait for |cffffd100Fallen Crusader|r + |cffffd100Prideful Insignia Proc|r -> pop |cffffd100Unholy Frenzy|r (+20% Haste) + |cffffd100Synapse Springs|r -> summon |cffffd100Summon Gargoyle|r!
  2. |cffffd100Death Grip|r kill target out of healer LOS -> root with |cffffd100Chains of Ice|r.
  3. Lock enemy healer with |cffffd100Asphyxiate|r (5s stun) -> chain |cffffd100Transformed Pet Leap + Gnaw|r (30-yard pet charge + stun!) or |cffffd100Strangulate|r (5s silence).
  4. Spam |cffffd100Necrotic Strike|r (converting runes via Blood Tap & Plague Leech) until the target holds 150k+ healing absorb -> weave |cffffd100Scourge Strike|r + |cffffd100Death Coil|r -> execute below 35% HP with |cffffd100Soul Reaper|r!]=],
[4] = [=[|cffffd100PET MICRO, DIMINISHING RETURNS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[PET MICRO] Controlling Your Ghoul (#1 Gladiator Unholy Skill):|r Always keep your Ghoul on |cffffd100Passive|r stance with dedicated keybinds:
  1. |cff00ccff@focus Leap + Gnaw:|r When your Ghoul is transformed (|cffffd100Dark Transformation|r), |cffffd100Leap|r becomes a 30-yard charge + interrupt, followed instantly by |cffffd100Gnaw|r (3s stun) — stopping enemy healers from across the arena while you stay on your kill target!
  2. |cff00ccffPet Follow Pullback:|r Tap |cffffd100Pet Follow|r whenever a Mage drops Ring of Frost or casts Polymorph on your pet, or when your pet drops low HP (or heal it with |cffffd100Death Coil|r!).
• |cffffd100[DR] Diminishing Returns & CC Chains:|r
  1. |cff00ccffStun DR:|r |cffffd100Asphyxiate|r (5s) and |cffffd100Ghoul Gnaw|r (3s) share Stun DR — use Asphyxiate on the enemy healer while using Pet Gnaw on the kill target (or vice-versa) so neither stun gets halved!
  2. |cff00ccffSilence DR:|r Chain |cffffd100Asphyxiate|r (5s stun) -> |cffffd100Strangulate|r (5s silence) -> |cffffd100Mind Freeze|r (4s kick) for **14 seconds of solo healer shutdown**.
• |cffffd100[DEFENSE] Presence Swapping & Cooldown Trading:|r
  1. |cff33ff66Melee Burst (Recklessness / Shadow Blades):|r Swap to |cffffd100Blood Presence|r (+25% Stamina, +10% DR, +55% Armor) + kite around pillars with |cffffd100Chains of Ice|r + |cffffd100Desecrated Ground|r.
  2. |cff33ff66Caster Burst (LSD / Godcomp):|r Pre-pop |cffffd100Anti-Magic Shell|r before Deep Freeze or Chaos Bolt, and drop |cffffd100Anti-Magic Zone|r over your healer.
  3. |cff33ff66Stun / Emergency Save:|r Break stuns with |cffffd100Icebound Fortitude|r (glyphed 1.5m CD), and use |cffffd100Death Pact|r (50% instant heal) or |cffffd100Death Siphon|r in Blood Presence!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (UNHOLY DK)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. Gargoyle Burst Snapshot (Unholy Frenzy + Gloves + Trinket):
|cff66ccff#showtooltip Summon Gargoyle|r
|cff66ccff/cast Unholy Frenzy|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Summon Gargoyle|r

• 2. Focus Transformed Pet Charge + Stun (Leap + Gnaw):
|cff66ccff#showtooltip Gnaw|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Leap|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Gnaw|r

• 3. Focus / Mouseover Death Grip + Chains of Ice Peel:
|cff66ccff#showtooltip Death Grip|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Death Grip|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Chains of Ice|r

• 4. Focus Asphyxiate / Strangulate Healer CC:
|cff66ccff#showtooltip Asphyxiate|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Asphyxiate|r

• 5. Focus Mind Freeze Interrupt (Stops Cast):
|cff66ccff#showtooltip Mind Freeze|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Mind Freeze|r

• 6. Pet Passive Follow / Attack Toggle (Shift = Retreat Pet):
|cff66ccff/petattack [@mouseover,harm,nodead][]|r
|cff66ccff/petfollow [mod:shift]|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (UNHOLY PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Dreadplate Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Choker of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Dreadplate Shoulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cloak of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Dreadplate Chestpiece|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armplates of Proficiency|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Dreadplate Gauntlets|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Girdle of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Dreadplate Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Warboots of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Signet of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Signet of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Victory)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Victory|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Str — Human pairs with Badge of Victory)|r
• |cffffd100Weapon (2H):|r |cffa335eePrideful Gladiator's Decapitator|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Rune of the Fallen Crusader)|r]=]
}

TG.TwinStarPvPGuides["DRUID_Balance"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (BALANCE PVP — ARENA & RBG)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > |cff00ccff6.00% Spell Hit (2,040)|r > PvP Power > Crit > |cff00ccffHaste (5,273 Breakpoint)|r > Mastery > Spirit.
• |cff66ccffWhy These Stats Win Games:|r |cff00ccff6.00% Spell Hit (2,040)|r guarantees zero misses on Cyclone, Entangling Roots, and Solar Beam (Draenei needs 1,700 Hit). |cff00ccff5,273 Haste|r adds an extra tick to Moonfire & Sunfire, generating rapid |cff00ccffShooting Stars|r instant Starsurge procs!

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeBrilliant Primordial Ruby|r (+160 Int)
• |cffffd100Yellow:|r |cffa335eePotent Vermilion Onyx|r (+80 Int / +160 Crit) or |cffa335eeReckless Vermilion Onyx|r (+80 Int / +160 Haste)
• |cff4488ffBlue:|r |cffa335eeVeiled Imperial Amethyst|r (+80 Int / +160 Hit) or |cffa335eeMysterious Imperial Amethyst|r (+80 Int / +160 PvP Power)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int proc). Off-Hand: |cffa335eeMajor Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Intellect|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeGreater Cerulean Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffTailoring|r (Lightweave Embroidery +2,000 Int cloak proc for Starsurge burst) + |cff00ccffEngineering|r (Synapse Springs +1,920 Int on-use + Nitro Boosts in BGs) or |cff00ccffBlacksmithing|r (2 extra sockets = +320 Int).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Displacer Beast|r (20-yard Blink + 50% Cat sprint — mandatory for dodging melee trains, Smoke Bombs & resetting around pillars!).
• |cffffd100T2 (Lv.30):|r |cffffd100Renewal|r (instant 30% max HP self-heal off GCD — best vs. 3v3 swaps) or |cffffd100Cenarion Ward|r (strong 30s CD pre-HoT on swap targets).
• |cffffd100T3 (Lv.45):|r |cffffd100Faerie Swarm|r (50% snare + keeps Rogues/Ferals out of stealth — best in 2v2/3v3) or |cffffd100Typhoon|r (cone knockback interrupt + RBG cliff knockoffs on Lumber Mill / Eye of the Storm!).
• |cffffd100T4 (Lv.60):|r |cffffd100Incarnation: Chosen of Elune|r (+25% Arcane/Nature damage during Eclipse — huge burst in 3v3) or |cffffd100Force of Nature|r (3 instant root/damage Treants — triggers instant Solar Beam combos without casting!).
• |cffffd100T5 (Lv.75):|r |cffffd100Mighty Bash|r (5s melee stun into Cyclone — best for 2v2/3v3) or |cffffd100Disorienting Roar|r (AoE incap into Solar Beam in RBGs).
• |cffffd100T6 (Lv.90):|r |cffffd100Nature's Vigil|r (+12% damage & healing + converts single-target damage into smart team healing — mandatory in 3v3 & RBG!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Barkskin|r (-25% crit chance taken while active), |cffa335eeGlyph of Cyclone|r (+5 yard range on Cyclone — massive for pillar CC!), |cffa335eeGlyph of Solar Beam|r (+5s silence duration) or |cffa335eeGlyph of Entangling Roots|r (0.2s near-instant Roots!).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Balance Druid + Sub Rogue / Frost Mage / Resto Shaman|r (double CC + Root-Beam bursts).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100LSD2|r (Affliction Lock / Balance Druid / Resto Shaman — #1 S15 Rot Comp!), |cffffd100Spicy Chicken|r (Fire Mage / Balance Druid / Holy Paladin), |cffffd100Dancing with the Stars|r (Sub Rogue / Balance Druid / Resto Shaman).
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight Role:|r Premier Multi-DoT Rot DPS & |cffffd100Solar Beam|r Silencer (drop Solar Beam inside DK Gorefiend's Grasp / Warrior Shockwave!).]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, ROOT-BEAM & CELESTIAL BURST|r

• |cffffd100[OPENER] First 10 Seconds (Arena & RBG):|r
  1. Start in |cffffd100Prowl (Stealth)|r -> position near a pillar -> apply |cffffd100Moonfire|r and |cffffd100Sunfire|r on ALL 3 enemy targets (or entire RBG clash) to farm |cffffd100Shooting Stars|r instant Starsurge procs!
  2. Cast |cffffd100Starfire / Wrath|r to push your Eclipse bar toward |cffffd100Solar Eclipse|r while keeping |cffffd100Faerie Swarm|r 50% snare on enemy melee.
• |cffffd100[BURST & KILL WINDOW] Gladiator Root -> Beam -> Starsurge Dump:|r
  1. Bank 1–2 instant |cffffd100Starsurge|r procs and enter |cffffd100Solar Eclipse|r (or have |cffffd100Celestial Alignment|r ready).
  2. Lock enemy healer with |cffffd100Entangling Roots|r (or instant |cffffd100Force of Nature|r Treant root) -> immediately drop |cffffd100Solar Beam|r directly on top of them (traps the healer silenced inside the beam for 8–10 seconds!).
  3. Pop |cffffd100Incarnation: Chosen of Elune|r + |cffffd100Celestial Alignment|r + |cffffd100Nature's Vigil|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  4. Apply both DoTs in 1 GCD -> chain instant |cffffd100Starsurge|r procs -> |cffffd100Starfall|r -> cast |cffffd100Starsurge|r / |cffffd100Starfire|r while your team finishes the kill!]=],
[4] = [=[|cffffd100CYCLONE CHAINS, DIMINISHING RETURNS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[DR] Cyclone Mastery & Diminishing Returns (Best CC in MoP 5.4.8):|r |cffffd100Cyclone|r makes the target immune to BOTH healing and damage (6s -> 3s -> 1.5s -> Immune for 18s):
  1. |cff00ccffCyclone DR:|r Shares DR ONLY with itself and Fear/Blind/Polymorph effects? No — Cyclone is on its own unique |cff00ccffCyclone DR|r! That means you can chain |cffffd100Mighty Bash|r (5s Stun) -> |cffffd100Cyclone|r (6s) -> |cffffd100Cyclone|r (3s) -> |cffffd100Solar Beam|r (8s Silence) for **22 seconds of unbroken healer lockdown**!
  2. |cff00ccffOffensive Peel & Freeze:|r Cyclone enemy DPS during their offensive CDs (Warrior Recklessness, Warlock Dark Soul), OR Cyclone a low-HP kill target at 20% HP while your team swaps to the healer, then swap back the instant Cyclone ends!
• |cffffd100[FAKE-CAST] School Baiting & Root Powershifting:|r
  1. Balance shares Nature school on |cffffd100Cyclone|r, |cffffd100Entangling Roots|r, and |cffffd100Healing Touch|r — fake-cast Cyclone at 40% cast bar against Warriors/DKs/Mages to bait their interrupt, then free-cast!
  2. Tapping your |cffffd100!Moonkin Form|r or |cffffd100!Cat Form|r macro breaks ALL roots and snares instantly (Frost Nova, Chains of Ice, Entangling Roots) AND makes you 100% immune to Polymorph & Hex!
• |cffffd100[DEFENSE] Cooldown Rotation Against Swaps:|r
  1. |cff33ff66Melee Trains (TSG / Turbo / Kitty):|r Shift into |cffffd100Bear Form|r + pop |cffffd100Barkskin|r (glyphed -25% crit taken, usable while stunned!) + |cffffd100Might of Ursoc|r (+30% max HP) -> |cffffd100Renewal|r (heals 30% of that huge HP pool!) -> |cffffd100Displacer Beast|r behind a pillar.
  2. |cff33ff66Team Off-Healing:|r Pop |cffffd100Heart of the Wild|r (if talented) or |cffffd100Nature's Vigil|r and roll |cffffd100Rejuvenation|r + |cffffd100Cenarion Ward|r on your healer during enemy burst!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (BALANCE DRUID)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Incarnation + Celestial Alignment + Vigil + Trinket:
|cff66ccff#showtooltip Celestial Alignment|r
|cff66ccff/cast Incarnation: Chosen of Elune|r
|cff66ccff/cast Celestial Alignment|r
|cff66ccff/cast Nature's Vigil|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r

• 2. Focus / Mouseover Cyclone (Stops Current Cast):
|cff66ccff#showtooltip Cyclone|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Cyclone|r

• 3. Focus Root + Solar Beam Lockout Combo:
|cff66ccff#showtooltip Solar Beam|r
|cff66ccff/cast [@focus,harm,nodead][] Entangling Roots|r
|cff66ccff/cast [@focus,harm,nodead][] Solar Beam|r

• 4. Focus Mighty Bash Stun:
|cff66ccff#showtooltip Mighty Bash|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Mighty Bash|r

• 5. Root-Break & Polymorph-Immune Moonkin Powershift:
|cff66ccff#showtooltip Moonkin Form|r
|cff66ccff/cast !Moonkin Form|r

• 6. Emergency Bear Form + Might of Ursoc + Barkskin + Renewal:
|cff66ccff#showtooltip Might of Ursoc|r
|cff66ccff/cast [nostance:1] Bear Form|r
|cff66ccff/cast Might of Ursoc|r
|cff66ccff/cast Barkskin|r
|cff66ccff/cast Renewal|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (BALANCE PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Wyrmhide Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Pendant of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Wyrmhide Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Wyrmhide Robes|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Cuffs of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Wyrmhide Gloves|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Belt of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Wyrmhide Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Footguards of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Band of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Band of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (All Races):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(CC Break Trinket)|r
• |cffffd100Trinket 2 (Burst / Proc):|r |cffa335eePrideful Gladiator's Insignia of Dominance|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Int — or Badge of Dominance On-Use)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Gavel|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Jade Spirit)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Endgame|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Major Intellect)|r]=]
}

TG.TwinStarPvPGuides["DRUID_Feral"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (FERAL PVP — ARENA & RBG)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Agility > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > PvP Power > Mastery > Crit > Haste.
• |cff66ccffWhy Mastery Dominates S15 Feral:|r |cff00ccffMastery (Razor Claws)|r increases all bleed damage (|cffffd100Rip|r, |cffffd100Rake|r, |cffffd100Thrash|r) — snapshotted bleeds during Tiger's Fury + Incarnation + Trinket procs melt targets behind pillars while ignoring 100% of armor! |cff00ccff3.00% Hit & Expertise|r guarantees Maim, Mighty Bash, and Skull Bash never miss or get dodged.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeDelicate Primordial Ruby|r (+160 Agi)
• |cffffd100Yellow:|r |cffa335eeAdept Vermilion Onyx|r (+80 Agi / +160 Mastery)
• |cff4488ffBlue:|r |cffa335eeGlinting Imperial Amethyst|r (+80 Agi / +160 Hit) or |cffa335eeAssassination Imperial Amethyst|r (+80 Agi / +160 PvP Power)

• |cff66ccffEnchants:|r 2H Weapon: |cffa335eeDancing Steel|r (+1,650 Agi proc — essential for bleed snapshotting!). Shoulders: |cffa335eeGreater Tiger Claw Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeGreater Agility|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeShadowleather Leg Armor|r. Boots: |cffa335eeBlurred Speed|r (+140 Agi + Movement Speed).
• |cff00ff88Professions:|r |cff00ccffEngineering|r (Synapse Springs +1,920 Agi on-use for bleed snapshotting + Nitro Boosts in BGs) + |cff00ccffBlacksmithing|r (2 extra sockets = +320 Agi) or |cff00ccffTailoring|r (Swordguard Embroidery +4,000 AP cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Feline Swiftness|r (+15% passive speed in all forms — best for pillar kiting & sticking to healers) or |cffffd100Displacer Beast|r (20-yard Blink vs. Frost Mage / Warlock cleaves).
• |cffffd100T2 (Lv.30):|r |cffffd100Ysera's Gift|r (passive 5% max HP heal every 5s to you or lowest-HP teammate — huge sustained value!) or |cffffd100Renewal|r (instant 30% emergency self-heal).
• |cffffd100T3 (Lv.45):|r |cffffd100Faerie Swarm|r (50% snare + stops Rogues/Ferals from restealthing — best in 2v2/3v3) or |cffffd100Typhoon|r (cone knockback interrupt + RBG cliff knockoffs).
• |cffffd100T4 (Lv.60):|r |cffffd100Incarnation: King of the Jungle|r (allows |cffffd100Prowl|r in combat + massive Ravage spam burst — mandatory in S15 PvP!).
• |cffffd100T5 (Lv.75):|r |cffffd100Mighty Bash|r (5s melee stun on 50s CD — chains directly into instant Predatory Swiftness Cyclone!).
• |cffffd100T6 (Lv.90):|r |cffffd100Heart of the Wild|r (+6% passive Agi/Int/Stam + 45s burst of massive Rejuvenation off-healing & Cyclone survivability — mandatory in 3v3!) or |cffffd100Nature's Vigil|r (in 2v2 / RBG).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Savagery|r (allows Savage Roar with 0 Combo Points — mandatory opener!), |cffa335eeGlyph of Barkskin|r (-25% crit chance taken), |cffa335eeGlyph of Cat Form|r (+20% healing received in Cat Form).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Feral Druid + Disc Priest / Holy Paladin / Sub Rogue|r (unbeatable instant Cyclone + bleed pressure).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Jungle Cleave|r (MM Hunter / Feral Druid / Disc Priest — #1 S15 Feral Comp!), |cffffd100Kitty Cleave|r (Arms Warrior / Feral Druid / Healer), |cffffd100FMP|r (Frost Mage / Feral Druid / Disc Priest).
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight & Base Role:|r Premier Base Ninja / Node Assaulter (Stealth + Pounce + Incarnation burst solo-kills base defenders) and backup Flag Carrier.]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, BLEED SNAPSHOTTING & INCARNATION BURST|r

• |cffffd100[OPENER] First 10 Seconds (Stealth Gate Opener):|r
  1. In |cffffd100Prowl (Stealth)|r, activate 0-CP |cffffd100Savage Roar|r (+40% physical damage — enabled by Glyph of Savagery!).
  2. Open from behind on your kill target with |cffffd100Pounce|r (4s stun) -> apply |cffffd100Rake|r -> |cffffd100Faerie Fire|r (12% armor reduction) -> build 5 Combo Points with |cffffd100Mangle / Shred|r -> apply 5-CP |cffffd100Rip|r!
• |cffffd100[BURST & KILL WINDOW] Gladiator Bleed Snapshotting + Incarnation:|r
  1. |cff00ccffBleed Snapshotting Rule (Patch 5.4.8):|r |cffffd100Rip|r and |cffffd100Rake|r lock in your Agility, Attack Power, Mastery, and Tiger's Fury (+15%) at cast time! Never overwrite a buffed 5-CP Rip with a weak unbuffed Rip!
  2. Pop |cffffd100Incarnation: King of the Jungle|r + |cffffd100Berserk|r + |cffffd100Tiger's Fury|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  3. Spam |cffffd100Ravage|r (usable from anywhere in front or behind during Incarnation!) to reach 5 Combo Points -> apply a massive snapshotted 5-CP |cffffd100Rip|r + |cffffd100Rake|r!
  4. Use the resulting |cffffd100Predatory Swiftness|r proc for an instant, uninterruptible |cffffd100Cyclone|r on the enemy healer -> chain |cffffd100Mighty Bash|r (5s stun) -> finish target with 5-CP |cffffd100Ferocious Bite|r!]=],
[4] = [=[|cffffd100PREDATORY SWIFTNESS CC, DIMINISHING RETURNS & SURVIVAL|r

• |cffffd100[DR] Instant Cyclone Mastery & Diminishing Returns (#1 Gladiator Feral Skill):|r Every 5-CP finisher (|cffffd100Rip|r, |cffffd100Ferocious Bite|r, |cffffd100Maim|r) grants |cffffd100Predatory Swiftness|r — making your next |cffffd100Cyclone|r, |cffffd100Entangling Roots|r, or |cffffd100Healing Touch|r completely instant and uninterruptible!
  1. |cff00ccffStun DR:|r |cffffd100Pounce|r (4s), |cffffd100Maim|r (5s at 5 CP), and |cffffd100Mighty Bash|r (5s) share Stun DR — NEVER overlap them on the same target!
  2. |cff00ccffCyclone DR (Separate from Stuns!):|r Chain |cffffd100Mighty Bash|r (5s Stun) -> instant |cffffd100Cyclone|r (6s) -> instant |cffffd100Cyclone|r (3s) -> |cffffd100Skull Bash|r (4s kick) for **18 seconds of solo healer shutdown**!
• |cffffd100[MOBILITY] Root-Break Powershifting:|r Casting |cffffd100!Cat Form|r or |cffffd100!Bear Form|r macro breaks ALL roots and snares instantly (Frost Nova, Entangling Roots, Chains of Ice) and makes you 100% immune to Polymorph & Hex!
• |cffffd100[DEFENSE] Cooldown Rotation & Heart of the Wild Off-Healing:|r
  1. |cff33ff66First Burst Swap:|r Pop |cffffd100Barkskin|r (1m CD, glyphed -25% crit taken — usable while stunned!).
  2. |cff33ff66Heavy Melee / Caster Burst:|r Shift into |cffffd100Bear Form|r + |cffffd100Might of Ursoc|r (+30% max HP) + |cffffd100Survival Instincts|r (-50% ALL damage taken for 12s) and kite behind a pillar!
  3. |cff33ff66Healer Locked in Full CC:|r Pop |cffffd100Heart of the Wild|r (grants +320% healing Intellect for 45s!) and blanket your entire team in massive |cffffd100Rejuvenation|r + instant |cffffd100Healing Touch|r heals!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (FERAL DRUID)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Incarnation + Berserk + Tiger's Fury + Trinket + Gloves:
|cff66ccff#showtooltip Incarnation: King of the Jungle|r
|cff66ccff/cast Incarnation: King of the Jungle|r
|cff66ccff/cast Berserk|r
|cff66ccff/cast Tiger's Fury|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r

• 2. Instant Predatory Swiftness Focus / Mouseover Cyclone:
|cff66ccff#showtooltip Cyclone|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Cyclone|r

• 3. Focus Skull Bash Interrupt + Charge (Stops Cast):
|cff66ccff#showtooltip Skull Bash|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Skull Bash|r

• 4. Focus Mighty Bash Stun:
|cff66ccff#showtooltip Mighty Bash|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Mighty Bash|r

• 5. Root-Break & Polymorph-Immune Cat Powershift:
|cff66ccff#showtooltip Cat Form|r
|cff66ccff/cast !Cat Form|r

• 6. Emergency Bear Form + Survival Instincts + Might of Ursoc:
|cff66ccff#showtooltip Survival Instincts|r
|cff66ccff/cast [nostance:1] Bear Form|r
|cff66ccff/cast Survival Instincts|r
|cff66ccff/cast Might of Ursoc|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (FERAL PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Dragonhide Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Necklace of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Dragonhide Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Dragonhide Robes|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armwraps of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Dragonhide Gloves|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Waistband of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Dragonhide Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Footguards of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Ring of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Ring of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (All Races):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(CC Break Trinket)|r
• |cffffd100Trinket 2 (Bleed Snapshot):|r |cffa335eePrideful Gladiator's Badge of Conquest|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(On-Use Agi — or Insignia of Conquest Proc Agi)|r
• |cffffd100Weapon (2H):|r |cffa335eePrideful Gladiator's Pike|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Dancing Steel)|r]=]
}

TG.TwinStarPvPGuides["DRUID_Guardian"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (GUARDIAN RBG FLAG CARRIER)|r

• |cff00ff88Stat Priority [RBG Flag Carrier & Base Defender]:|r Stamina > Mastery > PvP Resilience > Crit (Rage gen) > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > Dodge > PvP Power.
• |cff66ccffWhy These Stats Win Games:|r |cff00ccffStamina & Mastery (Nature's Guardian)|r scale your Bear Form armor and huge Vengeance-powered |cffffd100Frenzied Regeneration|r heals, while |cff00ccff3.00% Hit & Expertise|r guarantees Mangle, Skull Bash, and Mighty Bash never miss.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeAustere Primal Diamond|r (+324 Stamina +2% Armor) or |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeShifting Imperial Amethyst|r (+80 Agi / +120 Stam) or |cffa335eeDelicate Primordial Ruby|r (+160 Agi)
• |cffffd100Yellow:|r |cffa335eeMystic Sun's Radiance|r (+320 PvP Resilience) or |cffa335eeFractured Sun's Radiance|r (+320 Mastery)
• |cff4488ffBlue:|r |cffa335eeSolid River's Heart|r (+240 Stamina)

• |cff66ccffEnchants:|r 2H Weapon: |cffa335eeDancing Steel|r (+1,650 Agi proc for Savage Defense dodge & Frenzied Regeneration AP scaling). Shoulders: |cffa335eeGreater Ox Horn Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeSuperior Stamina|r. Bracers: |cffa335eeMajor Dodge|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeIronscale Leg Armor|r. Boots: |cffa335eeBlurred Speed|r (+140 Agi + Movement Speed).
• |cff00ff88Professions:|r |cff00ccffEngineering|r (Nitro Boosts belt sprint + Goblin Glider parachute for WSG / Twin Peaks roof leaps!) + |cff00ccffBlacksmithing|r (2 extra sockets = +480 Stam / +640 Resilience) or |cff00ccffJewelcrafting|r (2x +320 Stam Serpent's Eyes).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & RBG / ARENA COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Displacer Beast|r (20-yard Blink + 50% Cat sprint to escape flag room Smoke Bombs & roots) or |cffffd100Wild Charge|r (Bear leap intercept + Travel Form leap).
• |cffffd100T2 (Lv.30):|r |cffffd100Renewal|r (instant 30% max HP emergency heal usable in Bear Form!) or |cffffd100Cenarion Ward|r (strong 30s CD pre-HoT).
• |cffffd100T3 (Lv.45):|r |cffffd100Typhoon|r (cone knockback to blast melee trains off WSG roof / Lumber Mill cliffs!) or |cffffd100Mass Entanglement|r (8s AoE root peel).
• |cffffd100T4 (Lv.60):|r |cffffd100Incarnation: Son of Ursoc|r (1.5s Mangle CD for massive Rage -> Frenzied Regeneration spam!) or |cffffd100Soul of the Forest|r.
• |cffffd100T5 (Lv.75):|r |cffffd100Ursol's Vortex|r (pulls enemy melee back into a vortex as you sprint away!) or |cffffd100Mighty Bash|r (5s stun for base cap stalling).
• |cffffd100T6 (Lv.90):|r |cffffd100Heart of the Wild|r (+6% passive Stamina + massive off-healing & Cyclone survivability) or |cffffd100Nature's Vigil|r.

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Barkskin|r (-25% crit chance taken), |cffa335eeGlyph of Frenzied Regeneration|r (+40% healing received for 6s instead of converting Rage — huge with healer support!), |cffa335eeGlyph of Might of Ursoc|r (+20% extra max HP during Might of Ursoc).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cffcc88ff[Rated BG]|r Primary Role (Warsong Gulch / Twin Peaks):|r #1 Flag Carrier in MoP 5.4.8 (Travel Form + Stampeding Roar + Displacer Beast + root powershifting).
• |cffffd100|cffcc88ff[Rated BG]|r Base Defender (Arathi Basin / Battle for Gilneas / Deepwind Gorge):|r Unkillable node anchor — spam |cffffd100Thrash / Swipe / Faerie Fire|r to stop flag caps and chain |cffffd100Mighty Bash -> Cyclone|r on cappers.]=],
[3] = [=[|cffffd100HOW TO PLAY: FLAG CARRYING, RAGE & VENGEANCE ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Flag Pick / Base Clash):|r
  1. Pre-HoT yourself with |cffffd100Rejuvenation|r + |cffffd100Cenarion Ward|r -> pick the flag in |cffffd100Travel Form|r (+40% movement speed) -> pop |cffffd100Stampeding Roar|r (+60% team sprint) + |cffffd100Dash / Displacer Beast|r across mid-field!
  2. The moment enemies catch you, shift into |cffffd100Bear Form|r -> apply |cffffd100Thrash|r + |cffffd100Faerie Fire|r (Weakened Blows -10% physical damage & 12% armor shred) -> hit |cffffd100Mangle|r on cooldown for Rage.
• |cffffd100[SUSTAINED SURVIVAL] Active Mitigation (Rage Spending):|r
  1. |cff00ccffVs. Melee Trains (Warriors/Rogues/DKs):|r Keep |cffffd100Savage Defense|r (+45% Dodge for 6s) active continuously.
  2. |cff00ccffVs. Magic Bursts or High Flag Stacks:|r Dump 60 Rage into |cffffd100Frenzied Regeneration|r (scales with Vengeance AP + Mastery to heal 150k+ HP!) and strafe through your golden |cffffd100Healing Spheres|r on the floor!
• |cffffd100[RBG] Roof & Balcony Split Trick (WSG / Twin Peaks):|r Drop |cffffd100Ursol's Vortex|r at the ramp choke -> jump off the balcony -> wait 2 seconds for melee to follow -> |cffffd100Wild Charge|r (or Displacer Beast) back onto the roof!]=],
[4] = [=[|cffffd100CC IMMUNITY, POWERSHIFTING & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[MOBILITY] Root-Break Powershifting (#1 Guardian Flag Skill):|r Never sit stuck in Frost Nova, Chains of Ice, or Entangling Roots while carrying the flag! Tap your |cffffd100!Bear Form|r macro to break ALL roots/snares instantly without dropping your Bear Form armor (save |cffffd100!Travel Form|r / |cffffd100!Cat Form|r for open gaps when no Rogue/Warrior is directly on you).
• |cffffd100[DR] Diminishing Returns & Base Stall Chains:|r
  1. |cff00ccffStun DR:|r |cffffd100Mighty Bash|r (5s) shares DR with Kidney Shot, Storm Bolt, and Fist of Justice.
  2. |cff00ccffCyclone DR (Separate from Stuns!):|r When defending a node 1v2, chain |cffffd100Mighty Bash|r (5s Stun) -> |cffffd100Cyclone|r (6s) -> |cffffd100Cyclone|r (3s) -> |cffffd100Typhoon|r knockback to stall caps for **18+ seconds** while your team rotates!
• |cffffd100[DEFENSE] Cooldown Rotation (High Flag Carrier Debuff Stacks):|r
  1. |cff33ff66Wave 1 — Initial Push:|r Pop |cffffd100Barkskin|r (1m CD, glyphed -25% crit chance taken — usable while stunned!) + |cffffd100Savage Defense|r.
  2. |cff33ff66Wave 2 — Heavy Burst (Shadow Blades / Recklessness / Chaos Bolt):|r Pop |cffffd100Survival Instincts|r (-50% ALL damage taken for 12s).
  3. |cff33ff66Wave 3 — 5+ Flag Carrier Debuff Stacks:|r Combine |cffffd100Might of Ursoc|r (+50% max HP with glyph!) + |cffffd100Battlemaster Trinket|r -> hit |cffffd100Renewal|r (heals 30% of that massive boosted HP pool!) + |cffffd100Frenzied Regeneration|r!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (GUARDIAN DRUID)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. Root-Break Powershift Bear Form (Keeps Full Armor):
|cff66ccff#showtooltip Bear Form|r
|cff66ccff/cast !Bear Form|r

• 2. Emergency Might of Ursoc + Battlemaster Trinket + Renewal:
|cff66ccff#showtooltip Might of Ursoc|r
|cff66ccff/cast [nostance:1] Bear Form|r
|cff66ccff/cast Might of Ursoc|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/cast Renewal|r

• 3. Focus Skull Bash Interrupt (Stops Cast):
|cff66ccff#showtooltip Skull Bash|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Skull Bash|r

• 4. Focus Mighty Bash -> Cyclone Capper Stall:
|cff66ccff#showtooltip Mighty Bash|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Mighty Bash|r

• 5. Smart Travel / Cat Form Flag Sprint Toggle:
|cff66ccff#showtooltip|r
|cff66ccff/cast [indoors] !Cat Form; !Travel Form|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (GUARDIAN PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Dragonhide Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Necklace of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Dragonhide Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Dragonhide Robes|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armwraps of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Dragonhide Gloves|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Waistband of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Dragonhide Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Footguards of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Ring of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Ring of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (All Races):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(CC Break Trinket)|r
• |cffffd100Trinket 2 (Flag Carrier):|r |cffa335eePrideful Gladiator's Emblem of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Battlemaster HP Use — +2600 PvP Power 2-Set)|r
• |cffffd100Weapon (2H):|r |cffa335eePrideful Gladiator's Pike|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Dancing Steel)|r]=]
}

TG.TwinStarPvPGuides["DRUID_Restoration"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (RESTO DRUID PVP — TIER 1 HEALER)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > Spirit (until ~8,500–10,500 mana regen) > |cff00ccffHaste (3,043 or 6,652 Breakpoint)|r > PvP Power > Mastery > Crit.
• |cff66ccffWhy These Stats Win Games:|r |cff00ccff3,043 Haste|r (+1 Rejuvenation & Lifebloom tick) or |cff00ccff6,652 Haste|r (+2 Rejuv ticks & faster Cyclone casts) maximizes instant healing on the move, while |cff00ccffMastery (Harmony)|r amplifies all HoTs by +20–30%! Note: Balance of Power converts Spirit into 100% Spell Hit passively — zero Hit rating is needed!

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience) or |cffa335eeRevitalizing Primal Diamond|r (Int +3% Crit heal)
• |cffff4444Red:|r |cffa335eeBrilliant Primordial Ruby|r (+160 Int)
• |cffffd100Yellow:|r |cffa335eeReckless Vermilion Onyx|r (+80 Int / +160 Haste) or |cffa335eeMystic Sun's Radiance|r (+320 Resilience vs. double melee)
• |cff4488ffBlue:|r |cffa335eePurified Imperial Amethyst|r (+80 Int / +160 Spirit) or |cffa335eeMysterious Imperial Amethyst|r (+80 Int / +160 PvP Power)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int + Spirit proc). Off-Hand: |cffa335eeMajor Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Intellect|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeGreater Haste|r. Legs: |cffa335eeGreater Pearlescent Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffBlacksmithing|r (2 extra sockets = +320 Int / +640 Resilience) + |cff00ccffTailoring|r (Darkglow Embroidery +3,000 Spirit proc) or |cff00ccffEngineering|r (Synapse Springs +1,920 Int burst healing + Nitro Boosts in BGs).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Displacer Beast|r (20-yard Blink + 50% Cat sprint — mandatory for escaping swaps, Smoke Bombs, Ring of Frost & traps!).
• |cffffd100T2 (Lv.30):|r |cffffd100Ysera's Gift|r (passive 5% max HP smart heal every 5s — massive free throughput in 2v2/3v3!) or |cffffd100Cenarion Ward|r (huge 30s CD pre-HoT on swap targets).
• |cffffd100T3 (Lv.45):|r |cffffd100Faerie Swarm|r (50% snare + stops Rogues/Ferals from restealthing — best in 2v2/3v3) or |cffffd100Typhoon|r (cone knockback interrupt + RBG cliff knockoffs).
• |cffffd100T4 (Lv.60):|r |cffffd100Incarnation: Tree of Life|r (instant Regrowths, 3-target Lifebloom, +15% healing & Polymorph immunity — God-tier 3v3 cooldown!) or |cffffd100Soul of the Forest|r (for RBG Wild Growth blanket healing).
• |cffffd100T5 (Lv.75):|r |cffffd100Mighty Bash|r (5s melee stun into Cyclone — best for 2v2/3v3 playmaking!) or |cffffd100Disorienting Roar|r (AoE incap in RBGs).
• |cffffd100T6 (Lv.90):|r |cffffd100Heart of the Wild|r (+6% passive Int + 45s burst of massive Wrath/Cyclone pressure & survival — best in 2v2/3v3) or |cffffd100Nature's Vigil|r (in RBGs).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Barkskin|r (-25% crit chance taken while active), |cffa335eeGlyph of Regrowth|r (100% crit chance without HoT — huge burst healing!), |cffa335eeGlyph of Blooming|r (+20% Lifebloom bloom heal when refreshed/dispelled — massive dispel protection against Shamans/Priests!).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Resto Druid + Survival Hunter / Sub Rogue / Arms Warrior / Unholy DK|r (#1 2v2 healer in MoP 5.4.8!).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Godcomp|r (Frost Mage / Shadow Priest / Resto Druid — #1 S15 Comp!), |cffffd100RMD|r (Sub Rogue / Frost Mage / Resto Druid), |cffffd100WLD / LSD / Shadowcleave|r.
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight & Flag Role:|r Primary Flag Carrier Escort Healer on WSG / Twin Peaks (unmatched mobile HoTs + Ironbark + Stampeding Roar) & teamfight Wild Growth blanket healer.]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, HOT BLANKETING & TREE BURST HEALING|r

• |cffffd100[OPENER] First 10 Seconds (Stealth Gate Opener):|r
  1. Start in |cffffd100Prowl (Stealth)|r -> pre-HoT your primary target (or yourself vs. Rogue/Mage!) with 3 stacks of |cffffd100Lifebloom|r + |cffffd100Rejuvenation|r right before combat starts so you keep Stealth!
  2. Drop |cffffd100Wild Mushroom: Efflorescence|r behind your pillar -> cast |cffffd100Swiftmend|r (or Regrowth) every 20s to maintain |cffffd100Harmony|r (+25% Mastery HoT bonus!).
• |cffffd100[BURST HEALING] Emergency Save (When Teammate Drops Below 45%):|r
  1. Hit |cffffd100Swiftmend|r (instant heal + triggers Efflorescence) -> pop |cffffd100Nature's Swiftness|r + |cffffd100Healing Touch|r (instant massive heal!).
  2. Cast |cffffd100Genesis|r (accelerates all active Rejuvenations by 400% for rapid burst ticking!) -> follow with |cffffd100Regrowth|r (100% Crit with Glyph of Regrowth!).
  3. |cff33ff66Against Heavy Enemy CDs (Recklessness / Shadow Blades / Dark Soul):|r Pop |cffffd100Incarnation: Tree of Life|r -> roll 3-stack |cffffd100Lifebloom|r on ALL 3 teammates + spam instant |cffffd100Regrowth|r procs + |cffffd100Ironbark|r (-20% damage taken on target)!]=],
[4] = [=[|cffffd100PILLAR POSITIONING, CYCLONE CHAINS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[POSITIONING] Pillar Hugging & Polymorph Immunity (#1 Gladiator Skill):|r Always stand 35–40 yards from enemy casters right next to a pillar so you can step out of LOS in 0.2 seconds. Shifting into |cffffd100Cat Form|r, |cffffd100Bear Form|r, or |cffffd100Tree of Life|r makes you **100% immune to Polymorph & Hex** — watch OmniBar/castbars and tap |cffffd100!Cat Form|r right before Polymorph/Hex finishes!
• |cffffd100[DR] Offensive Cyclone Chains & Diminishing Returns:|r
  1. |cff00ccffStun DR:|r |cffffd100Mighty Bash|r (5s) shares Stun DR with Kidney Shot, Storm Bolt, and Deep Freeze.
  2. |cff00ccffCyclone DR (Separate from Stuns!):|r Once your team has full HoTs rolling, stealth with |cffffd100Prowl|r -> stun the enemy healer with |cffffd100Mighty Bash|r (5s) -> chain |cffffd100Cyclone|r (6s) -> |cffffd100Cyclone|r (3s) -> |cffffd100Disorienting Roar|r (3s) for **17 seconds of solo healer lockdown**!
• |cffffd100[DEFENSE] Surviving Melee Swaps & Stun Locks:|r
  1. |cff33ff66Pre-HoT Yourself:|r Whenever enemy melee look at you (or before a Rogue opens), keep 3-stack |cffffd100Lifebloom|r + |cffffd100Rejuvenation|r rolling on yourself!
  2. |cff33ff66Caught in Full Stun (Kidney Shot / Deep Freeze):|r Immediately pop |cffffd100Barkskin|r (glyphed -25% crit taken — usable while stunned!) -> the moment the stun ends, break roots with |cffffd100!Cat Form|r and blink behind a pillar with |cffffd100Displacer Beast|r!
  3. |cff33ff66Trinket Discipline:|r Never trinket a root or half-stun — save |cffffd100PvP Medallion|r for full Kidney Shot / Smoke Bomb or full Fear when your partner has no defensives left!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (RESTO DRUID)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. Emergency Nature's Swiftness + Instant Healing Touch (Mouseover):
|cff66ccff#showtooltip Nature's Swiftness|r
|cff66ccff/cast Nature's Swiftness|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Healing Touch|r

• 2. Focus / Mouseover Cyclone (Stops Current Cast):
|cff66ccff#showtooltip Cyclone|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Cyclone|r

• 3. Focus Mighty Bash Stun:
|cff66ccff#showtooltip Mighty Bash|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Mighty Bash|r

• 4. Polymorph-Immune & Root-Break Cat Powershift:
|cff66ccff#showtooltip Cat Form|r
|cff66ccff/cast !Cat Form|r

• 5. Emergency Bear Form + Might of Ursoc + Barkskin:
|cff66ccff#showtooltip Might of Ursoc|r
|cff66ccff/cast [nostance:1] Bear Form|r
|cff66ccff/cast Might of Ursoc|r
|cff66ccff/cast Barkskin|r

• 6. Mouseover Nature's Cure Dispel:
|cff66ccff#showtooltip Nature's Cure|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Nature's Cure|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (RESTO DRUID PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Kodohide Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Pendant of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Kodohide Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Drape of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Kodohide Robes|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Cuffs of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Kodohide Gloves|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Belt of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Kodohide Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Footguards of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Band of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Band of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (All Races):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(CC Break Trinket)|r
• |cffffd100Trinket 2 (Healer Proc):|r |cffa335eePrideful Gladiator's Insignia of Dominance|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Int — or Emblem of Tenacity Battlemaster)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Gavel|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Jade Spirit)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Reprieve|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Major Intellect)|r]=]
}

TG.TwinStarPvPGuides["HUNTER_BeastMastery"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (BEAST MASTERY PVP)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Agility > |cff00ccff3.00% Ranged Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > PvP Power > Crit > Mastery > Haste.
• |cff66ccffWhy These Stats Win Games:|r |cff00ccff3.00% Hit & Expertise|r guarantees Scatter Shot, Freezing Trap, Silencing Shot, and Kill Command never miss or get dodged. Agility + PvP Power + Crit scales BOTH your shots and your pet's Bestial Wrath + Stampede burst!
• |cffcc88ffRacial & Gear Notes:|r Draenei needs only |cff00ccff680 Hit|r (2.00%); Dwarf/Troll with matching weapon racial needs only |cff00ccff680 Expertise|r (2.00%). Human equips 2x Prideful DPS trinkets (Badge + Insignia); other races pair Medallion + Insignia/Badge for the |cff33ff66+2,600 PvP Power|r 2-set bonus.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeDelicate Primordial Ruby|r (+160 Agi)
• |cffffd100Yellow:|r |cffa335eeDeadly Vermilion Onyx|r (+80 Agi / +160 Crit)
• |cff4488ffBlue:|r |cffa335eeGlinting Imperial Amethyst|r (+80 Agi / +160 Hit) or |cffa335eeAssassination Imperial Amethyst|r (+80 Agi / +160 PvP Power)

• |cff66ccffEnchants & Scope:|r Ranged Weapon: |cffa335eeLord Blastington's Scope of Doom|r (+1,800 Agi proc). Shoulders: |cffa335eeGreater Tiger Claw Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeGreater Agility|r. Gloves: |cffa335eeSuperior Expertise|r (or Greater Haste). Legs: |cffa335eeShadowleather Leg Armor|r. Boots: |cffa335eeBlurred Speed|r (+140 Agi + Movement Speed).
• |cff00ff88Professions:|r |cff00ccffEngineering|r (Synapse Springs +1,920 Agi on-use burst + Nitro Boosts in BGs) + |cff00ccffBlacksmithing|r (2 extra sockets = +320 Agi) or |cff00ccffTailoring|r (Swordguard Embroidery +4,000 AP cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Posthaste|r (Disengage breaks all roots/snares + 60% sprint for 8s — mandatory for kiting melee & landing traps!).
• |cffffd100T2 (Lv.30):|r |cffffd100Binding Shot|r (3s/5s AoE tether stun — pairs with Explosive Trap knockback for instant stun!) or |cffffd100Intimidation|r (3s pet stun on kill target).
• |cffffd100T3 (Lv.45):|r |cffffd100Exhilaration|r (30% self-heal + 100% pet heal — critical in BM since pet survival is everything!) or |cffffd100Iron Hawk|r (10% passive damage reduction).
• |cffffd100T4 (Lv.60):|r |cffffd100Fervor|r (instant +50 Focus for Hunter + Pet during Bestial Wrath burst!) or |cffffd100Thrill of the Hunt|r (cheap Arcane Shot spam).
• |cffffd100T5 (Lv.75):|r |cffffd100Blink Strikes|r (pet teleports 30 yards behind target +50% basic attack damage — stops pillars from LOSing your pet!).
• |cffffd100T6 (Lv.90):|r |cffffd100Glaive Toss|r (low-Focus instant burst + 30% slow — best in 2v2/3v3) or |cffffd100Powershot|r (knockback + huge burst setup).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Animal Bond|r (+10% healing received to you & pet), |cffa335eeGlyph of Deterrence|r (+20% damage reduction while Deterrence is active), |cffa335eeGlyph of Liberation|r (Disengage heals 5% max HP) or |cffa335eeGlyph of Explosive Trap|r (knockback for RBG cliffs & Binding Shot stuns!).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100BM Hunter + Disc Priest / Resto Druid / Holy Paladin|r (unstoppable CC-immune Bestial Wrath pressure).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100KFC|r (Arms Warrior / BM Hunter / Resto Shaman or Holy Paladin), |cffffd100Jungle Cleave|r (Feral Druid / BM Hunter / Disc Priest), |cffffd100PHDK|r (Unholy DK / BM Hunter / Healer).
• |cffffd100|cffcc88ff[Rated BG]|r Base Defender & Teamfight Role:|r #1 Node Defender (Camouflage + Flare + pet keeps bases safe from Rogue/Druid stealth caps!) & single-target healer-killer.]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, BESTIAL WRATH BURST & ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Camouflage Gate Opener):|r
  1. Start in |cffffd100Camouflage|r (stealth) -> drop |cffffd100Flare|r on your healer vs. Rogues/Druids -> apply |cffffd100Hunter's Mark|r + |cffffd100Serpent Sting|r + |cffffd100Concussive Shot|r (50% snare).
  2. Hit |cffffd100Kill Command|r on cooldown (your pet teleports behind the target via Blink Strikes!) -> build 5 Frenzy stacks on your pet and pool 80+ Focus.
• |cffffd100[BURST & KILL WINDOW] Gladiator Trap -> Bestial Wrath Sequence:|r
  1. CC enemy healer with |cffffd100Scatter Shot|r (4s disorient) -> drop |cffffd100Freezing Trap|r (8s trap) directly under them -> chain |cffffd100Silencing Shot|r (3s) + |cffffd100Web Wrap|r (Shale Spider 3s ranged pet stun).
  2. Pop |cffffd100Bestial Wrath|r (breaks CC on you & pet + 10s CC immunity + +20% damage!) + |cffffd100Stampede|r + |cffffd100Rapid Fire|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  3. Unload |cffffd100Kill Command|r -> |cffffd100Glaive Toss|r -> |cffffd100Focus Fire|r (at 5 Frenzy stacks) -> |cffffd100Fervor|r (+50 Focus) -> spam |cffffd100Arcane Shot|r -> execute below 20% HP with double |cffffd100Kill Shot|r!]=],
[4] = [=[|cffffd100PET MICRO, TRAP CHAINS, DR & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[PET MICRO] Bestial Wrath CC Break & Pet Choice (#1 Gladiator BM Skill):|r
  1. |cff00ccffBestial Wrath CC Break:|r |cffffd100Bestial Wrath|r instantly breaks Fear, Stuns, Roots, and Polymorph on BOTH you and your pet! Save it to break a full Fear/Deep Freeze while counter-pressuring without wasting your PvP Medallion!
  2. |cff00ccffBest Arena Pets:|r Bring a |cffffd100Spirit Beast|r (grants |cffffd100Spirit Mend|r HoT on you or your healer + Mastery buff) or a |cffffd100Shale Spider|r (3s ranged |cffffd100Web Wrap|r stun + 5% stats!). Keep your pet on |cffffd100Passive|r and pull it back with |cffffd100Mend Pet|r when cleaved.
• |cffffd100[DR] Guaranteed Freezing Trap & Diminishing Returns:|r
  1. |cff00ccffDisorient / Trap DR:|r |cffffd100Scatter Shot|r (4s) and |cffffd100Freezing Trap|r (8s) share Disorient DR, so Scatter (4s) -> Trap (4s) -> |cffffd100Silencing Shot|r (3s, Silence DR) -> |cffffd100Web Wrap|r (3s, Stun DR) = **14+ seconds of guaranteed healer lockdown** (or raw-trap after Concussive Shot / Binding Shot for a full 8-second trap!).
• |cffffd100[DEFENSE] Cooldown Trading & Spell Dodging:|r
  1. |cff33ff66Root / Melee Escape:|r Hit |cffffd100Master's Call|r (pet removes all roots/snares + 4s immunity) or |cffffd100Disengage|r (Posthaste 60% sprint + 5% heal) behind a pillar.
  2. |cff33ff66Enemy Offensive CDs (Shadow Blades / Recklessness / Chaos Bolt):|r Pop |cffffd100Roar of Sacrifice|r (pet makes you or your healer **100% immune to critical strikes for 12s** — usable while stunned!) + |cffffd100Deterrence|r (2 charges in 5.4.8! Deflects all spells & attacks).
  3. |cff33ff66Feign Death Spell Cancel:|r Tap |cffffd100Feign Death|r at the end of enemy Polymorph, Fear, or Chaos Bolt casts to break their target and cancel the spell!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (BM HUNTER)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Bestial Wrath + Rapid Fire + Trinket + Gloves + Kill Command:
|cff66ccff#showtooltip Bestial Wrath|r
|cff66ccff/cast Bestial Wrath|r
|cff66ccff/cast Rapid Fire|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Kill Command|r

• 2. Focus / Mouseover Scatter Shot (Stops Current Cast):
|cff66ccff#showtooltip Scatter Shot|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Scatter Shot|r

• 3. Focus / Mouseover Silencing Shot Interrupt / CC:
|cff66ccff#showtooltip Silencing Shot|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Silencing Shot|r

• 4. Roar of Sacrifice Crit Immunity (Self / Mouseover):
|cff66ccff#showtooltip Roar of Sacrifice|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Roar of Sacrifice|r

• 5. Master's Call Freedom (Self / Mouseover):
|cff66ccff#showtooltip Master's Call|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Master's Call|r

• 6. Spirit Mend Self / Healer Off-Heal:
|cff66ccff#showtooltip Spirit Mend|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Spirit Mend|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (BEAST MASTERY PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Chain Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Necklace of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Chain Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Chain Armor|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Wristguards of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Chain Gauntlets|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Links of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Chain Leggings|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Sabatons of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Ring of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Ring of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Conquest)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Conquest|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Agi — Human pairs with Badge of Conquest)|r
• |cffffd100Ranged Weapon:|r |cffa335eePrideful Gladiator's Longbow|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Blastington's Scope)|r]=]
}

TG.TwinStarPvPGuides["HUNTER_Marksmanship"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (MARKSMANSHIP PVP — TIER 1 ARENA)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Agility > |cff00ccff3.00% Ranged Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > Crit > PvP Power > Haste > Mastery.
• |cff66ccffWhy Crit Dominates S15 Marksmanship:|r |cffffd100Chimera Shot|r, instant |cffffd100Aimed Shot|r (Master Marksman), and |cffffd100Kill Shot|r scale massively with Crit (+ Piercing Shots 30% bleed on crits) for lethal 2-GCD burst windows! |cff00ccff3.00% Hit & Expertise|r guarantees Scatter Shot, Freezing Trap, and Silencing Shot never miss or get dodged.
• |cffcc88ffRacial & Gear Notes:|r Draenei needs only |cff00ccff680 Hit|r (2.00%); Dwarf/Troll with matching weapon racial needs only |cff00ccff680 Expertise|r (2.00%). Human equips 2x Prideful DPS trinkets (Badge + Insignia); other races pair Medallion + Insignia/Badge for the |cff33ff66+2,600 PvP Power|r 2-set bonus.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeDelicate Primordial Ruby|r (+160 Agi)
• |cffffd100Yellow:|r |cffa335eeDeadly Vermilion Onyx|r (+80 Agi / +160 Crit)
• |cff4488ffBlue:|r |cffa335eeGlinting Imperial Amethyst|r (+80 Agi / +160 Hit) or |cffa335eeAssassination Imperial Amethyst|r (+80 Agi / +160 PvP Power)

• |cff66ccffEnchants & Scope:|r Ranged Weapon: |cffa335eeLord Blastington's Scope of Doom|r (+1,800 Agi proc). Shoulders: |cffa335eeGreater Tiger Claw Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeGreater Agility|r. Gloves: |cffa335eeSuperior Expertise|r. Legs: |cffa335eeShadowleather Leg Armor|r. Boots: |cffa335eeBlurred Speed|r (+140 Agi + Movement Speed).
• |cff00ff88Professions:|r |cff00ccffEngineering|r (Synapse Springs +1,920 Agi on-use burst + Nitro Boosts in BGs) + |cff00ccffBlacksmithing|r (2 extra sockets = +320 Agi) or |cff00ccffTailoring|r (Swordguard Embroidery +4,000 AP cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Posthaste|r (Disengage breaks all roots/snares + 60% sprint for 8s — mandatory for kiting melee & landing traps!).
• |cffffd100T2 (Lv.30):|r |cffffd100Binding Shot|r (3s/5s AoE tether stun — core setup tool in 3v3 & RBG!) or |cffffd100Wyvern Sting|r (6s ranged sleep in 2v2 / double CC chains).
• |cffffd100T3 (Lv.45):|r |cffffd100Iron Hawk|r (10% passive damage reduction — best for 3v3 & RBG!) or |cffffd100Exhilaration|r (30% self-heal in 2v2 / double DPS).
• |cffffd100T4 (Lv.60):|r |cffffd100Thrill of the Hunt|r (reduced Focus cost on Arcane Shot — fuels rapid Master Marksman instant Aimed Shot procs!).
• |cffffd100T5 (Lv.75):|r |cffffd100Blink Strikes|r (pet teleports 30 yards for instant Roar of Sacrifice / Master's Call / Web Wrap!) or |cffffd100Lynx Rush|r (heavy single-target bleed burst).
• |cffffd100T6 (Lv.90):|r |cffffd100Glaive Toss|r (low-Focus instant burst + 30% slow — best in 2v2/3v3) or |cffffd100Powershot|r (massive knockback + burst in RBG / Thug Cleave).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Chimera Shot|r (+2% max HP heal every 9s — huge sustain!), |cffa335eeGlyph of Deterrence|r (+20% damage reduction), |cffa335eeGlyph of Scatter Shot|r (+3 yard range) or |cffa335eeGlyph of Explosive Trap|r (knockback for RBG cliffs & Binding Shot stuns!).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100MM Hunter + Disc Priest / Resto Druid / Sub Rogue|r (lethal Scatter-Trap + instant Aimed Shot burst).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Jungle Cleave|r (Feral Druid / MM Hunter / Disc Priest — #1 S15 Hunter Comp!), |cffffd100PHP / Cupid Cleave|r (Ret Paladin / MM Hunter / Disc Priest), |cffffd100Thug Cleave|r (Sub Rogue / MM Hunter / Disc Priest or Resto Druid).
• |cffffd100|cffcc88ff[Rated BG]|r Base Defender & Teamfight Role:|r #1 Node Defender (Camouflage + Flare + pet prevents stealth caps) & long-range target-caller burst.]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, CHIMERA + AIMED SHOT BURST & ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Camouflage Gate Opener):|r
  1. Start in |cffffd100Camouflage|r (stealth) -> drop |cffffd100Flare|r on your healer vs. Rogues/Druids -> open with |cffffd100Aimed Shot|r (Careful Aim gives +75% Crit on targets above 80% HP!) -> |cffffd100Chimera Shot|r -> |cffffd100Serpent Sting|r.
  2. Weave pairs of |cffffd100Steady Shot|r (+15% Haste buff) and |cffffd100Arcane Shot|r (Thrill of the Hunt procs) until you hold **5 stacks of Ready, Set, Aim...** (makes your next |cffffd100Aimed Shot|r instant & free!) + 80+ Focus!
• |cffffd100[BURST & KILL WINDOW] Gladiator Double-Global Kill Sequence:|r
  1. CC enemy healer: |cffffd100Scatter Shot|r (4s disorient) -> drop |cffffd100Freezing Trap|r (8s trap) -> chain |cffffd100Silencing Shot|r (3s) + |cffffd100Web Wrap|r (Shale Spider 3s ranged pet stun).
  2. Pop |cffffd100Rapid Fire|r + |cffffd100Stampede|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  3. Unload |cffffd100Chimera Shot|r -> instant |cffffd100Aimed Shot (Fire!)|r -> |cffffd100Glaive Toss|r -> |cffffd100Arcane Shot|r dump -> execute below 20% HP with double |cffffd100Kill Shot|r!]=],
[4] = [=[|cffffd100TRAP CHAINS, DIMINISHING RETURNS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[DR] Long CC Chains & Diminishing Returns (#1 Gladiator MM Skill):|r
  1. |cff00ccffDisorient / Trap DR:|r |cffffd100Scatter Shot|r (4s) and |cffffd100Freezing Trap|r (8s) share Disorient DR, so chain Scatter (4s) -> Trap (4s) -> |cffffd100Silencing Shot|r (3s, Silence DR) -> |cffffd100Web Wrap|r (3s, Stun DR) -> partner CC (Cyclone / Fear) for **18+ seconds of unbroken healer lockdown**!
  2. |cff00ccffExplosive Trap + Binding Shot Stun Combo:|r Drop |cffffd100Binding Shot|r on enemy melee -> knock them out of the tether with |cffffd100Explosive Trap|r (glyphed) for an instant 3s AoE stun to peel your healer or set up kills!
• |cffffd100[PURGE] Tranquilizing Shot & Feign Death Tricks:|r
  1. Spam |cffffd100Tranquilizing Shot|r to strip enemy |cffffd100Hand of Freedom|r, |cffffd100Power Word: Shield|r, |cffffd100Nature's Swiftness|r, and |cffffd100Ice Barrier|r right before bursting!
  2. Tap |cffffd100Feign Death|r at the end of enemy Polymorph, Fear, or Chaos Bolt casts to break their target and cancel the spell!
• |cffffd100[DEFENSE] Cooldown Rotation Against Swaps:|r
  1. |cff33ff66Enemy Offensive CDs (Shadow Blades / Recklessness / Deep Freeze):|r Pop |cffffd100Roar of Sacrifice|r (pet makes you or your healer **100% immune to critical strikes for 12s** — usable while stunned!) + |cffffd100Deterrence|r (2 charges in 5.4.8! Deflects all spells & attacks).
  2. |cff33ff66Melee Train Escape:|r Hit |cffffd100Master's Call|r (freedom) + |cffffd100Disengage|r (Posthaste 60% sprint) -> drop |cffffd100Ice Trap|r + |cffffd100Snake Trap|r at pillar corners!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (MM HUNTER)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Rapid Fire + Trinket + Gloves + Chimera Shot:
|cff66ccff#showtooltip Rapid Fire|r
|cff66ccff/cast Rapid Fire|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Chimera Shot|r

• 2. Focus / Mouseover Scatter Shot (Stops Current Cast):
|cff66ccff#showtooltip Scatter Shot|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Scatter Shot|r

• 3. Focus / Mouseover Silencing Shot Interrupt / CC:
|cff66ccff#showtooltip Silencing Shot|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Silencing Shot|r

• 4. Roar of Sacrifice Crit Immunity (Self / Mouseover):
|cff66ccff#showtooltip Roar of Sacrifice|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Roar of Sacrifice|r

• 5. Master's Call Freedom (Self / Mouseover):
|cff66ccff#showtooltip Master's Call|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Master's Call|r

• 6. Feign Death Spell-Cancel:
|cff66ccff#showtooltip Feign Death|r
|cff66ccff/stopcasting|r
|cff66ccff/cast Feign Death|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (MARKSMANSHIP PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Chain Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Necklace of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Chain Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Chain Armor|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Wristguards of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Chain Gauntlets|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Links of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Chain Leggings|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Sabatons of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Ring of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Ring of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Conquest)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Conquest|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Agi — Human pairs with Badge of Conquest)|r
• |cffffd100Ranged Weapon:|r |cffa335eePrideful Gladiator's Longbow|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Blastington's Scope)|r]=]
}

TG.TwinStarPvPGuides["HUNTER_Survival"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (SURVIVAL PVP — 2V2 & RBG KING)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Agility > |cff00ccff3.00% Ranged Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > Crit > PvP Power > Mastery > Haste.
• |cff66ccffWhy Crit + Mastery Dominate S15 Survival:|r |cffffd100Explosive Shot|r (triple Lock and Load procs), |cffffd100Black Arrow|r, and |cffffd100Serpent Spread|r deal pure Elemental/Shadow damage (ignoring 100% of enemy plate armor!) and scale massively with Crit + Mastery! |cff00ccff3.00% Hit & Expertise|r guarantees Scatter Shot, Freezing Trap, and Wyvern Sting never miss.
• |cffcc88ffRacial & Gear Notes:|r Draenei needs only |cff00ccff680 Hit|r (2.00%); Dwarf/Troll with matching weapon racial needs only |cff00ccff680 Expertise|r (2.00%). Human equips 2x Prideful DPS trinkets (Badge + Insignia); other races pair Medallion + Insignia/Badge for the |cff33ff66+2,600 PvP Power|r 2-set bonus.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeDelicate Primordial Ruby|r (+160 Agi)
• |cffffd100Yellow:|r |cffa335eeDeadly Vermilion Onyx|r (+80 Agi / +160 Crit)
• |cff4488ffBlue:|r |cffa335eeGlinting Imperial Amethyst|r (+80 Agi / +160 Hit) or |cffa335eeAssassination Imperial Amethyst|r (+80 Agi / +160 PvP Power)

• |cff66ccffEnchants & Scope:|r Ranged Weapon: |cffa335eeLord Blastington's Scope of Doom|r (+1,800 Agi proc). Shoulders: |cffa335eeGreater Tiger Claw Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeGreater Agility|r. Gloves: |cffa335eeSuperior Expertise|r. Legs: |cffa335eeShadowleather Leg Armor|r. Boots: |cffa335eeBlurred Speed|r (+140 Agi + Movement Speed).
• |cff00ff88Professions:|r |cff00ccffEngineering|r (Synapse Springs +1,920 Agi on-use burst + Nitro Boosts in BGs) + |cff00ccffBlacksmithing|r (2 extra sockets = +320 Agi) or |cff00ccffTailoring|r (Swordguard Embroidery +4,000 AP cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Posthaste|r (Disengage breaks all roots/snares + 60% sprint for 8s — mandatory for kiting melee & landing traps!).
• |cffffd100T2 (Lv.30):|r |cffffd100Wyvern Sting|r (6s ranged sleep on 45s CD — gives Survival a second instant CC on top of 24s traps!) or |cffffd100Binding Shot|r (AoE tether stun in RBGs).
• |cffffd100T3 (Lv.45):|r |cffffd100Iron Hawk|r (10% passive damage reduction — best for 3v3 & RBG!) or |cffffd100Exhilaration|r (30% self-heal in 2v2 / double DPS).
• |cffffd100T4 (Lv.60):|r |cffffd100Thrill of the Hunt|r (cheap Arcane Shot / Multi-Shot spam — spreads Serpent Sting across entire RBG teams!).
• |cffffd100T5 (Lv.75):|r |cffffd100Blink Strikes|r (pet teleports 30 yards for instant Roar of Sacrifice / Master's Call / Web Wrap!).
• |cffffd100T6 (Lv.90):|r |cffffd100Glaive Toss|r (low-Focus instant burst + 30% slow — triggers Lock and Load on AoE!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Deterrence|r (+20% damage reduction), |cffa335eeGlyph of Liberation|r (Disengage heals 5% max HP — huge sustain in 2v2!), |cffa335eeGlyph of Explosive Trap|r (knockback for RBG cliffs & Binding Shot stuns!) or |cffa335eeGlyph of Solace|r (Freezing Trap removes DoTs on target!).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r King of 2v2:|r |cffffd100Survival Hunter + Resto Druid / Disc Priest|r (#1 2v2 comp in MoP 5.4.8 thanks to 24-second Trap CDR + Entrapment!).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Thug Cleave|r (Sub Rogue / Survival Hunter / Disc Priest), |cffffd100Jungle Cleave|r (Feral Druid / Survival Hunter / Disc Priest), |cffffd100Shadowcleave / PHP|r.
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight & Base Role:|r Premier AoE Rot DPS (|cffffd100Multi-Shot + Serpent Spread|r) & #1 Node Defender (Camouflage + Flare + 24s Trap Mastery!).]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, LOCK AND LOAD BURST & ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Camouflage Gate Opener):|r
  1. Start in |cffffd100Camouflage|r (stealth) -> drop |cffffd100Flare|r on your healer vs. Rogues/Druids -> apply |cffffd100Hunter's Mark|r + |cffffd100Explosive Shot|r + |cffffd100Serpent Sting|r + |cffffd100Black Arrow|r!
  2. |cff00ccffShared Cooldown Rule:|r |cffffd100Black Arrow|r shares its 24s cooldown with |cffffd100Explosive Trap|r — use Black Arrow on your kill target whenever the enemy healer is already trapped or you don't need an Explosive Trap knockback!
• |cffffd100[BURST & KILL WINDOW] Gladiator Lock & Load Sequence:|r
  1. CC enemy healer: |cffffd100Scatter Shot|r (4s disorient) -> drop |cffffd100Freezing Trap|r (8s trap) -> chain |cffffd100Wyvern Sting|r (6s sleep) -> |cffffd100Silencing Shot|r (3s)!
  2. Pop |cffffd100Rapid Fire|r + |cffffd100Stampede|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  3. Unload triple |cffffd100Explosive Shot|r (Lock and Load procs — weave 1 |cffffd100Arcane Shot|r or |cffffd100Glaive Toss|r between Explosive Shots so you NEVER clip the 2s Explosive Shot ticks!) -> execute below 20% HP with double |cffffd100Kill Shot|r!
• |cffffd100[RBG] Teamfight AoE Pressure:|r Spam |cffffd100Multi-Shot|r (applies Serpent Sting to every enemy via Serpent Spread) + drop |cffffd100Ice Trap|r into stacked melee to trigger non-stop Lock and Load procs!]=],
[4] = [=[|cffffd100ENTRAPMENT PEELS, DIMINISHING RETURNS & SURVIVAL|r

• |cffffd100[DR] 24-Second Trap + Wyvern Sting Lockout (#1 Gladiator Survival Skill):|r Resourcefulness lowers ALL Trap cooldowns to **24 seconds**, allowing you to trap the enemy healer on every Diminishing Return reset:
  1. |cff00ccffDisorient / Trap DR:|r |cffffd100Scatter Shot|r (4s) -> |cffffd100Freezing Trap|r (4s after Scatter, or full 8s if raw-trapped!) -> |cffffd100Wyvern Sting|r (6s sleep — separate Sleep/Incap DR!) -> |cffffd100Silencing Shot|r (3s, Silence DR) = **17–21 seconds of solo healer lockdown**!
• |cffffd100[CONTROL] Entrapment Melee Shutdown:|r Dropping |cffffd100Ice Trap|r or |cffffd100Snake Trap|r at a pillar choke roots ALL nearby melee for **4 seconds** (through Hand of Freedom if timed right!) — completely shutting down TSG / Kitty Cleave trains!
• |cffffd100[DEFENSE] Cooldown Trading & Spell Dodging:|r
  1. |cff33ff66Enemy Offensive CDs (Shadow Blades / Recklessness / Deep Freeze):|r Pop |cffffd100Roar of Sacrifice|r (pet makes you or your healer **100% immune to critical strikes for 12s** — usable while stunned!) + |cffffd100Deterrence|r (2 charges in 5.4.8! Deflects all spells & attacks).
  2. |cff33ff66Melee Train Escape:|r Hit |cffffd100Master's Call|r (freedom) + |cffffd100Disengage|r (Posthaste 60% sprint + 5% HP heal via Glyph of Liberation!).
  3. |cff33ff66Feign Death & Purge:|r Tap |cffffd100Feign Death|r mid-cast to cancel incoming Polymorph, Fear, or Chaos Bolt, and spam |cffffd100Tranquilizing Shot|r to strip enemy Hand of Freedom & shields!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (SURVIVAL HUNTER)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Rapid Fire + Trinket + Gloves + Explosive Shot:
|cff66ccff#showtooltip Rapid Fire|r
|cff66ccff/cast Rapid Fire|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Explosive Shot|r

• 2. Focus / Mouseover Scatter Shot (Stops Current Cast):
|cff66ccff#showtooltip Scatter Shot|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Scatter Shot|r

• 3. Focus / Mouseover Wyvern Sting Sleep (Second Healer CC):
|cff66ccff#showtooltip Wyvern Sting|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Wyvern Sting|r

• 4. Focus / Mouseover Silencing Shot Interrupt / CC:
|cff66ccff#showtooltip Silencing Shot|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Silencing Shot|r

• 5. Roar of Sacrifice Crit Immunity (Self / Mouseover):
|cff66ccff#showtooltip Roar of Sacrifice|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Roar of Sacrifice|r

• 6. Master's Call Freedom (Self / Mouseover):
|cff66ccff#showtooltip Master's Call|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Master's Call|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (SURVIVAL PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Chain Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Necklace of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Chain Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Chain Armor|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Wristguards of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Chain Gauntlets|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Links of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Chain Leggings|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Sabatons of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Ring of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Ring of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Conquest)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Conquest|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Agi — Human pairs with Badge of Conquest)|r
• |cffffd100Ranged Weapon:|r |cffa335eePrideful Gladiator's Longbow|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Blastington's Scope)|r]=]
}

TG.TwinStarPvPGuides["MAGE_Arcane"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (ARCANE PVP — ARENA & RBG)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > |cff00ccff6.00% Spell Hit (2,040)|r > PvP Power > Mastery > Haste > Crit.
• |cff66ccffWhy Mastery Dominates S15 Arcane:|r |cff00ccffMastery (Mana Adept)|r increases all spell damage by up to +45% based on your current unspent Mana — pairing with 4-stack Arcane Charges and |cffffd100Alter Time|r for devastating 2-GCD Arcane Missiles + Arcane Barrage bursts! |cff00ccff6.00% Spell Hit (2,040)|r guarantees zero misses on Polymorph, Counterspell, Deep Freeze, and Ring of Frost (Draenei needs 1,700 Hit).

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeBrilliant Primordial Ruby|r (+160 Int)
• |cffffd100Yellow:|r |cffa335eeArtful Vermilion Onyx|r (+80 Int / +160 Mastery)
• |cff4488ffBlue:|r |cffa335eeVeiled Imperial Amethyst|r (+80 Int / +160 Hit) or |cffa335eeMysterious Imperial Amethyst|r (+80 Int / +160 PvP Power)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int proc — snapshot with Alter Time!). Off-Hand: |cffa335eeMajor Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Intellect|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeGreater Cerulean Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffTailoring|r (Lightweave Embroidery +2,000 Int cloak proc for Alter Time snapshotting) + |cff00ccffEngineering|r (Synapse Springs +1,920 Int on-use + Nitro Boosts in BGs) or |cff00ccffBlacksmithing|r (2 extra sockets = +320 Int).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Presence of Mind|r (instant Polymorph CC setup or instant 4-stack Arcane Blast during Deep Freeze — mandatory!).
• |cffffd100T2 (Lv.30):|r |cffffd100Temporal Shield|r (4s 15% damage reduction + heals back 100% of damage taken over 6s — usable while stunned! Best defensive talent in MoP 5.4.8).
• |cffffd100T3 (Lv.45):|r |cffffd100Ring of Frost|r (10s AoE freeze after Deep Freeze / partner stun) or |cffffd100Frostjaw|r (4s root + silence on enemy healer).
• |cffffd100T4 (Lv.60):|r |cffffd100Greater Invisibility|r (90% damage reduction for 3s + removes 2 DoTs + drops combat — mandatory vs. caster cleaves & swaps) or |cffffd100Cold Snap|r (resets Ice Block & Frost Nova).
• |cffffd100T5 (Lv.75):|r |cffffd100Nether Tempest|r (multi-DoT cleave pressure across all 3 targets — procs non-stop Arcane Missiles!) or |cffffd100Living Bomb|r.
• |cffffd100T6 (Lv.90):|r |cffffd100Incanter's Ward|r (+30% Spell Power when shield breaks + instant Mana restore — huge synergy with Arcane Mastery!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Polymorph|r (removes all DoTs from Polymorph target — mandatory!), |cffa335eeGlyph of Spellsteal|r (heals 5% max HP per dispelled buff — huge sustain!), |cffa335eeGlyph of Armors|r (cuts Frost Armor cast time to 1.5s for fast swaps vs. melee).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Arcane Mage + Sub Rogue / Disc Priest / Resto Druid|r (instant PoM Sheep + Alter Time 100-to-0 bursts).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Godcomp|r (Arcane Mage / Shadow Priest / Resto Druid), |cffffd100RMD|r (Sub Rogue / Arcane Mage / Resto Druid), |cffffd100MLD|r (Arcane Mage / Affliction Lock / Resto Druid).
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight & Base Role:|r High-burst single-target turret (hidden behind teamfights with 4 Arcane Charges) & elite 1v1 Base Defender.]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, ALTER TIME SNAPSHOT & KILL ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (4-Charge & Proc Prep):|r
  1. Start in |cffffd100Invisibility|r -> apply |cffffd100Nether Tempest|r on all 3 targets (generates rapid |cffffd100Arcane Missiles!|r procs!) -> cast |cffffd100Arcane Blast|r x4 to reach **4 Arcane Charges** + **2 stacks of Arcane Missiles!** while keeping Mana at 90–100%.
  2. Use |cffffd100Slow|r (50% snare + 25% cast-time slow) on enemy melee and |cffffd100Spellsteal|r enemy Freedom/Shields.
• |cffffd100[BURST & KILL WINDOW] Gladiator Alter Time Double-Dump:|r
  1. Lock enemy healer with |cffffd100Presence of Mind + Polymorph|r (instant!) -> chain |cffffd100Ring of Frost|r or |cffffd100Counterspell|r (4s silence).
  2. Stun kill target with |cffffd100Deep Freeze|r (5s stun — requires target to be frozen by Frost Nova / Cone of Cold!).
  3. Pop |cffffd100Arcane Power|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r -> immediately hit |cffffd100Alter Time|r (snapshots 100% Mana, 4 Arcane Charges, 2 Arcane Missiles procs & all trinket buffs!).
  4. Fire |cffffd100Arcane Missiles|r -> |cffffd100Arcane Missiles|r -> |cffffd100Arcane Barrage|r -> press |cffffd100Alter Time|r back -> repeat |cffffd100Arcane Missiles|r x2 -> |cffffd100Arcane Barrage|r for massive unhealable burst!]=],
[4] = [=[|cffffd100POLYMORPH CHAINS, DIMINISHING RETURNS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[DR] Two-School Fake-Casting & Diminishing Returns (#1 Gladiator Mage Skill):|r Arcane Mage splits damage/CC (|cff00ccffArcane|r) and freezes/walls (|cff00ccffFrost|r) — getting interrupted on |cffffd100Polymorph|r or |cffffd100Arcane Blast|r still leaves |cffffd100Deep Freeze|r, |cffffd100Ring of Frost|r, |cffffd100Frost Nova|r, and |cffffd100Ice Block|r 100% open!
  1. |cff00ccffIncap / Polymorph DR:|r Land |cffffd100Polymorph|r (8s -> 4s -> 2s -> Immune for 18s) -> drop |cffffd100Ring of Frost|r (10s, separate Freeze/Root DR!) under the healer at 1.5s remaining -> follow with |cffffd100Counterspell|r (4s, Silence DR) = **22+ seconds of solo healer shutdown**!
  2. |cff00ccffSpellsteal Purge Mastery:|r Spam |cffffd100Spellsteal|r to strip enemy |cffffd100Hand of Freedom|r, |cffffd100Power Word: Shield|r, |cffffd100Nature's Swiftness|r, and |cffffd100Dark Soul|r (heals you for 5% max HP per buff stolen with Glyph of Spellsteal!).
• |cffffd100[DEFENSE] Cooldown Rotation Against Swaps & Melee Trains:|r
  1. |cff33ff66Vs. Melee Trains (TSG / Turbo / Kitty):|r Swap to |cffffd100Frost Armor|r (passive 30% slow on attackers + extra Haste), kite with |cffffd100Frost Nova|r + |cffffd100Cone of Cold|r + |cffffd100Slow|r, and save |cffffd100Blink|r strictly to break stuns (Storm Bolt / Kidney Shot) or escape Smoke Bomb!
  2. |cff33ff66Incoming Burst Swap:|r Pre-pop |cffffd100Temporal Shield|r + |cffffd100Incanter's Ward|r (absorbs damage, boosts Spell Power by +30%, and heals back 100% of damage taken!).
  3. |cff33ff66Emergency Escape:|r Use |cffffd100Greater Invisibility|r (90% DR for 3s + strips 2 DoTs) or |cffffd100Ice Block|r when your healer is locked in full CC!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (ARCANE MAGE)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Arcane Power + On-Use Trinket + Gloves:
|cff66ccff#showtooltip Arcane Power|r
|cff66ccff/cast Arcane Power|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r

• 2. Instant Presence of Mind + Focus / Mouseover Polymorph:
|cff66ccff#showtooltip Polymorph|r
|cff66ccff/stopcasting|r
|cff66ccff/cast Presence of Mind|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Polymorph|r

• 3. Focus / Mouseover Counterspell Interrupt / Silence (Stops Cast):
|cff66ccff#showtooltip Counterspell|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Counterspell|r

• 4. Focus / Mouseover Deep Freeze Stun:
|cff66ccff#showtooltip Deep Freeze|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Deep Freeze|r

• 5. Emergency Ice Block + Cancelaura Toggle:
|cff66ccff#showtooltip Ice Block|r
|cff66ccff/stopcasting|r
|cff66ccff/cancelaura Ice Block|r
|cff66ccff/cast Ice Block|r

• 6. Focus / Mouseover Spellsteal Purge:
|cff66ccff#showtooltip Spellsteal|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Spellsteal|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (ARCANE PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Silk Cowl|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Pendant of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Silk Amice|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Silk Robe|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Cuffs of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Silk Handguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Cord of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Silk Trousers|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Treads of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Band of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Band of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Dominance)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Dominance|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Int — Human pairs with Badge of Dominance)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Spellblade|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Jade Spirit)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Endgame|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Major Intellect)|r]=]
}

TG.TwinStarPvPGuides["MAGE_Fire"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (FIRE PVP — ARENA & RBG)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > |cff00ccff6.00% Spell Hit (2,040)|r > Crit > PvP Power > |cff00ccffHaste (3,056 Breakpoint)|r > Mastery.
• |cff66ccffWhy Crit Dominates S15 Fire:|r Critical Mass multiplies your Crit chance by 1.3x — high Crit generates rapid |cffffd100Heating Up|r -> |cffffd100Pyroblast!|r instant procs and massive |cffffd100Ignite|r ticks for lethal |cffffd100Combustion|r bursts! |cff00ccff6.00% Spell Hit (2,040)|r guarantees zero misses on Polymorph, Dragon's Breath, Deep Freeze, and Counterspell (Draenei needs 1,700 Hit), while |cff00ccff3,056 Haste|r adds an extra tick to Combustion & Living Bomb.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eePotent Vermilion Onyx|r (+80 Int / +160 Crit)
• |cffffd100Yellow:|r |cffa335eeSmooth Sun's Radiance|r (+320 Crit)
• |cff4488ffBlue:|r |cffa335eeVeiled Imperial Amethyst|r (+80 Int / +160 Hit) or |cffa335eePiercing Wild Jade|r (+160 Crit / +160 Hit) or |cffa335eeRadiant Wild Jade|r (+160 PvP Power / +160 Crit)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int proc — snapshot with Alter Time!). Off-Hand: |cffa335eeMajor Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeGreater Cerulean Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffTailoring|r (Lightweave Embroidery +2,000 Int cloak proc for Combustion snapshotting) + |cff00ccffEngineering|r (Synapse Springs +1,920 Int on-use + Nitro Boosts in BGs) or |cff00ccffBlacksmithing|r (2 extra sockets = +320 Crit / Int).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Presence of Mind|r (instant Pyroblast during burst or instant Polymorph CC setup — mandatory!).
• |cffffd100T2 (Lv.30):|r |cffffd100Temporal Shield|r (4s 15% damage reduction + heals back 100% of damage taken over 6s — usable while stunned!).
• |cffffd100T3 (Lv.45):|r |cffffd100Ring of Frost|r (10s AoE freeze after Dragon's Breath / Deep Freeze) or |cffffd100Frostjaw|r (4s root + silence on enemy healer).
• |cffffd100T4 (Lv.60):|r |cffffd100Greater Invisibility|r (90% damage reduction for 3s + removes 2 DoTs + drops combat — best vs. caster cleaves) or |cffffd100Cauterize|r (cheat-death passive vs. double melee / RBG zergs).
• |cffffd100T5 (Lv.75):|r |cffffd100Living Bomb|r (single-target/3-target DoT pressure + explosion — best for 2v2/3v3) or |cffffd100Nether Tempest|r (RBG AoE rot).
• |cffffd100T6 (Lv.90):|r |cffffd100Incanter's Ward|r (+30% Spell Power when shield breaks — massive Ignite + Combustion multiplier!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Polymorph|r (removes all DoTs from Polymorph target — mandatory so Ignite doesn't break Sheep!), |cffa335eeGlyph of Combustion|r (+100% Combustion duration & damage on 1.5m CD), |cffa335eeGlyph of Spellsteal|r (heals 5% max HP per dispelled buff).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Fire Mage + Sub Rogue / Disc Priest / Resto Druid|r (Dragon's Breath + Deep Freeze 4x Pyroblast 100-to-0 bursts!).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Spicy Chicken|r (Fire Mage / Balance Druid / Holy Paladin — #1 S15 Fire Comp!), |cffffd100RMD|r (Sub Rogue / Fire Mage / Resto Druid), |cffffd100FMP|r (Fire Mage / Feral Druid / Disc Priest).
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight Role:|r Mobile AoE Ignite Spreader (|cffffd100Inferno Blast|r spreads massive Pyroblast + Combustion Ignites across entire enemy clumps!).]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, 4X PYROBLAST ALTER TIME & COMBUSTION|r

• |cffffd100[OPENER] First 10 Seconds (Double-Pyro Banking):|r
  1. Start in |cffffd100Invisibility|r -> apply |cffffd100Living Bomb|r on 3 targets -> cast |cffffd100Scorch|r (castable while moving!) until you hold BOTH |cffffd100Pyroblast! (Hot Streak)|r AND |cffffd100Heating Up|r at the same time!
  2. Never waste your double-proc on a healer with trinket/cooldowns up — wait for your Deep Freeze kill window!
• |cffffd100[BURST & KILL WINDOW] Gladiator 4x Pyroblast + Combustion Sequence:|r
  1. CC enemy healer: Blink -> |cffffd100Dragon's Breath|r (4s disorient) -> free-cast |cffffd100Polymorph|r -> chain |cffffd100Ring of Frost|r or |cffffd100Counterspell|r.
  2. Freeze kill target with |cffffd100Frost Nova|r -> stun with |cffffd100Deep Freeze|r (5s stun — guarantees 100% Crit via Shatter!).
  3. Pop |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r -> hit |cffffd100Alter Time|r (locks in Hot Streak + Heating Up + trinket buffs!).
  4. Fire instant |cffffd100Pyroblast!|r -> |cffffd100Inferno Blast|r (guaranteed crit -> instant 2nd Pyroblast!) -> |cffffd100Pyroblast!|r -> press |cffffd100Alter Time|r back -> fire 3rd |cffffd100Pyroblast!|r -> |cffffd100Presence of Mind + Pyroblast|r (4th Pyro!) -> slam |cffffd100Combustion|r (stuns target for 3s + spreads massive Ignite via Inferno Blast!).]=],
[4] = [=[|cffffd100DRAGON'S BREATH CC, DIMINISHING RETURNS & SURVIVAL|r

• |cffffd100[DR] Three-School Fake-Casting & Diminishing Returns (#1 Gladiator Fire Skill):|r Fire Mage splits **three separate spell schools**: |cff00ccffFire|r (Scorch/Pyroblast/Dragon's Breath), |cff00ccffArcane|r (Polymorph/Spellsteal), and |cff00ccffFrost|r (Deep Freeze/Ring of Frost/Ice Block). Getting kicked on Scorch leaves BOTH Polymorph AND Deep Freeze 100% open!
  1. |cff00ccffDisorient / Incap DR:|r |cffffd100Dragon's Breath|r (4s disorient) is on its own Disorient DR — separate from |cffffd100Polymorph|r (8s -> 4s -> 2s, Incap DR) and |cffffd100Ring of Frost|r (10s, Root/Freeze DR)! Chain Dragon's Breath (4s) -> Polymorph (8s) -> Ring of Frost (10s) -> Counterspell (4s) for **26 seconds of solo healer shutdown**!
• |cffffd100[DEFENSE] Cooldown Rotation & Mobile Scorch Kiting:|r
  1. |cff33ff66Melee Trains (TSG / Turbo / Kitty):|r Swap to |cffffd100Frost Armor|r (30% attacker slow), kite endlessly using mobile |cffffd100Scorch|r + |cffffd100Blazing Speed|r (+150% sprint breaking all snares!) + |cffffd100Frost Nova|r, and save |cffffd100Blink|r strictly to break stuns (Storm Bolt / Kidney Shot)!
  2. |cff33ff66Incoming Burst Swap:|r Pre-pop |cffffd100Temporal Shield|r + |cffffd100Incanter's Ward|r (absorbs damage, boosts Spell Power by +30% for counter-Combustion, and heals back 100% of damage taken!).
  3. |cff33ff66Emergency Escape:|r Use |cffffd100Greater Invisibility|r (90% DR + drops 2 DoTs) or |cffffd100Ice Block|r, and spam |cffffd100Spellsteal|r on enemy Freedom/Shields to heal 5% max HP per steal!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (FIRE MAGE)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Trinket + Gloves + Alter Time Burst Prep:
|cff66ccff#showtooltip Alter Time|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Alter Time|r

• 2. Instant Presence of Mind + Pyroblast (4th Pyro Finisher):
|cff66ccff#showtooltip Presence of Mind|r
|cff66ccff/cast Presence of Mind|r
|cff66ccff/cast Pyroblast|r

• 3. Focus / Mouseover Polymorph (Stops Current Cast):
|cff66ccff#showtooltip Polymorph|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Polymorph|r

• 4. Focus / Mouseover Counterspell Interrupt / Silence:
|cff66ccff#showtooltip Counterspell|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Counterspell|r

• 5. Focus / Mouseover Deep Freeze Stun:
|cff66ccff#showtooltip Deep Freeze|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Deep Freeze|r

• 6. Emergency Ice Block + Cancelaura Toggle:
|cff66ccff#showtooltip Ice Block|r
|cff66ccff/stopcasting|r
|cff66ccff/cancelaura Ice Block|r
|cff66ccff/cast Ice Block|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (FIRE PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Silk Cowl|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Pendant of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Silk Amice|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Silk Robe|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Cuffs of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Silk Handguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Cord of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Silk Trousers|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Treads of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Band of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Band of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Dominance)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Dominance|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Int — Human pairs with Badge of Dominance)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Spellblade|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Jade Spirit)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Endgame|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Major Intellect)|r]=]
}

TG.TwinStarPvPGuides["MAGE_Frost"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (FROST PVP — S15 TIER 1 KING)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > |cff00ccff6.00% Spell Hit (2,040)|r > PvP Power > Haste > Mastery > Crit (up to 24% Shatter Soft Cap).
• |cff66ccffWhy Haste + Mastery Dominate S15 Frost:|r |cff00ccffShatter|r multiplies Crit chance by 2x + 50% on frozen targets — so ~24% unbuffed Crit already gives **98–100% Crit** inside Deep Freeze / Frost Nova! Stack |cff00ccffHaste|r for rapid Polymorphs & Frostbolts, and |cff00ccffMastery (Icicles)|r for lethal 5-Icicle + Frostbolt + Ice Lance bursts! |cff00ccff6.00% Spell Hit (2,040)|r guarantees zero misses on Polymorph, Deep Freeze, and Ring of Frost (Draenei needs 1,700 Hit).

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeBrilliant Primordial Ruby|r (+160 Int)
• |cffffd100Yellow:|r |cffa335eeReckless Vermilion Onyx|r (+80 Int / +160 Haste) or |cffa335eeArtful Vermilion Onyx|r (+80 Int / +160 Mastery)
• |cff4488ffBlue:|r |cffa335eeVeiled Imperial Amethyst|r (+80 Int / +160 Hit) or |cffa335eeMysterious Imperial Amethyst|r (+80 Int / +160 PvP Power)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int proc — snapshot with Alter Time!). Off-Hand: |cffa335eeMajor Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Intellect|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeGreater Haste|r. Legs: |cffa335eeGreater Cerulean Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffTailoring|r (Lightweave Embroidery +2,000 Int cloak proc for Alter Time snapshotting) + |cff00ccffEngineering|r (Synapse Springs +1,920 Int on-use + Nitro Boosts in BGs) or |cff00ccffBlacksmithing|r (2 extra sockets = +320 Int).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Presence of Mind|r (instant Polymorph CC setup or instant Frostbolt during Deep Freeze — mandatory!).
• |cffffd100T2 (Lv.30):|r |cffffd100Temporal Shield|r (4s 15% damage reduction + heals back 100% of damage taken over 6s — usable while stunned! Best defensive talent in MoP 5.4.8).
• |cffffd100T3 (Lv.45):|r |cffffd100Ring of Frost|r (10s AoE freeze after Deep Freeze / Kidney Shot) or |cffffd100Frostjaw|r (4s root + silence on enemy healer).
• |cffffd100T4 (Lv.60):|r |cffffd100Cold Snap|r (resets Ice Block + Frost Nova + heals 30% HP — best vs. melee cleaves!) or |cffffd100Greater Invisibility|r (90% DR + removes 2 DoTs vs. caster cleaves).
• |cffffd100T5 (Lv.75):|r |cffffd100Nether Tempest|r (multi-DoT Brain Freeze proc generator across all 3 targets) or |cffffd100Living Bomb|r (single-target burst).
• |cffffd100T6 (Lv.90):|r |cffffd100Incanter's Ward|r (+30% Spell Power when shield breaks — massive Shatter multiplier!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Polymorph|r (removes all DoTs from Polymorph target — mandatory!), |cffa335eeGlyph of Spellsteal|r (heals 5% max HP per dispelled buff — huge sustain!), |cffa335eeGlyph of Ice Lance|r (splits Ice Lance onto 2nd target for cleave) or |cffa335eeGlyph of Armors|r (fast Frost Armor swap).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Frost Mage + Sub Rogue / Disc Priest / Resto Druid|r (unstoppable Shatter + Polymorph control).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Godcomp|r (Frost Mage / Shadow Priest / Resto Druid — #1 S15 Comp!), |cffffd100RMD|r (Sub Rogue / Frost Mage / Resto Druid), |cffffd100WMD|r (Arms Warrior / Frost Mage / Resto Druid).
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight & Base Role:|r Premier Teamfight Controller (Ring of Frost + Frozen Orb + Deep Freeze healer swaps) & elite 1v1 Base Defender.]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, 5-ICICLE ALTER TIME SHATTER & ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Icicle & Proc Farming):|r
  1. Start in |cffffd100Invisibility|r -> apply |cffffd100Nether Tempest|r on all 3 targets -> cast |cffffd100Frostbolt|r until you store **5 Icicles** + hold BOTH |cffffd100Brain Freeze|r (instant Frostfire Bolt) AND |cffffd100Fingers of Frost|r (2 charges)!
  2. Never waste your double-procs into enemy defensives — wait for Deep Freeze + healer CC!
• |cffffd100[BURST & KILL WINDOW] Gladiator Deep Freeze + Alter Time Shatter:|r
  1. Lock enemy healer with |cffffd100Presence of Mind + Polymorph|r (instant!) -> chain |cffffd100Ring of Frost|r -> |cffffd100Counterspell|r (4s silence).
  2. Freeze kill target with |cffffd100Water Elemental Freeze|r -> stun with |cffffd100Deep Freeze|r (5s stun — 100% Crit Shatter window!).
  3. Pop |cffffd100Icy Veins|r + |cffffd100Frozen Orb|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r -> hit |cffffd100Alter Time|r (snapshots 5 Icicles + Brain Freeze + FoF charges + Icy Veins!).
  4. Unload |cffffd100Frostbolt + instant Frostfire Bolt + Ice Lance|r (fires all 5 Icicles!) -> press |cffffd100Alter Time|r back -> repeat |cffffd100Frostbolt + instant Frostfire Bolt + Ice Lance x2|r for devastating 100-to-0 burst!]=],
[4] = [=[|cffffd100PET FREEZE, DIMINISHING RETURNS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[PET MICRO] Water Elemental Freeze (#1 Gladiator Frost Skill):|r Bind |cffffd100Water Elemental Freeze|r to an easy hotkey! Use it to:
  1. Trigger instant |cffffd100Deep Freeze|r on your kill target without spending a GCD on Frost Nova.
  2. Root enemy melee behind pillars while you free-cast Polymorph, OR freeze enemy healers inside your |cffffd100Ring of Frost|r!
• |cffffd100[DR] Two-School Fake-Casting & Diminishing Returns:|r Frost Mage splits damage/walls (|cff00ccffFrost|r) and Polymorph/Spellsteal (|cff00ccffArcane|r) — getting kicked on Polymorph leaves Deep Freeze, Ring of Frost, and Ice Block 100% open!
  1. |cff00ccffIncap / Polymorph DR:|r Land |cffffd100Polymorph|r (8s -> 4s -> 2s -> Immune for 18s) -> drop |cffffd100Ring of Frost|r (10s, separate Freeze/Root DR!) under the healer at 1.5s remaining -> follow with |cffffd100Counterspell|r (4s, Silence DR) = **22+ seconds of solo healer shutdown**!
• |cffffd100[DEFENSE] Cooldown Rotation Against Swaps & Melee Trains:|r
  1. |cff33ff66Vs. Melee Trains (TSG / Turbo / Kitty):|r Swap to |cffffd100Frost Armor|r (30% attacker slow), rotate |cffffd100Cone of Cold|r + |cffffd100Frost Nova|r, and save |cffffd100Blink|r strictly to break stuns (Storm Bolt / Kidney Shot) or escape Smoke Bomb!
  2. |cff33ff66Incoming Burst Swap:|r Pre-pop |cffffd100Temporal Shield|r + |cffffd100Incanter's Ward|r (absorbs damage, boosts Spell Power by +30%, and heals back 100% of damage taken!).
  3. |cff33ff66Double Ice Block Wall:|r Use |cffffd100Ice Block|r -> |cffffd100Cold Snap|r -> 2nd |cffffd100Ice Block|r only when your healer is locked in full CC and Temporal Shield is on CD!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (FROST MAGE)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Icy Veins + Frozen Orb + Trinket + Gloves:
|cff66ccff#showtooltip Icy Veins|r
|cff66ccff/cast Icy Veins|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Frozen Orb|r

• 2. Instant Presence of Mind + Focus / Mouseover Polymorph:
|cff66ccff#showtooltip Polymorph|r
|cff66ccff/stopcasting|r
|cff66ccff/cast Presence of Mind|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Polymorph|r

• 3. Focus / Mouseover Counterspell Interrupt / Silence:
|cff66ccff#showtooltip Counterspell|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Counterspell|r

• 4. Focus / Mouseover Deep Freeze Stun:
|cff66ccff#showtooltip Deep Freeze|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Deep Freeze|r

• 5. Water Elemental Ranged Freeze (Reticule):
|cff66ccff#showtooltip Freeze|r
|cff66ccff/cast Freeze|r

• 6. Emergency Ice Block + Cancelaura Toggle:
|cff66ccff#showtooltip Ice Block|r
|cff66ccff/stopcasting|r
|cff66ccff/cancelaura Ice Block|r
|cff66ccff/cast Ice Block|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (FROST PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Dreadplate Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Choker of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Dreadplate Shoulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cloak of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Dreadplate Chestpiece|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armplates of Proficiency|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Dreadplate Gauntlets|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Girdle of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Dreadplate Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Warboots of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Signet of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Signet of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Victory)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Victory|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Str — Human pairs with Badge of Victory)|r
• |cffffd100Weapon (2H Burst):|r |cffa335eePrideful Gladiator's Decapitator|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Fallen Crusader)|r
• |cffffd100Weapon (DW Cleave):|r |cffa335eePrideful Gladiator's Slicer|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(2x 1H Swords — Razorice + Fallen Crusader)|r]=]
}

TG.TwinStarPvPGuides["DEATHKNIGHT_Unholy"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (UNHOLY PVP — TIER 1 ARENA & RBG)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Strength > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > PvP Power > Mastery > Crit > Haste.
• |cff66ccffWhy Mastery Dominates S15 Unholy:|r Mastery (Dreadblade) increases ALL Shadow damage — directly boosting |cffffd100Necrotic Strike|r healing absorbs, |cffffd100Soul Reaper|r executes, |cffffd100Scourge Strike|r Shadow hit, |cffffd100Death Coil|r, and |cffffd100Blood Plague|r ticks!
• |cffcc88ffRacial & Gear Notes:|r Orc/Human/Dwarf with matching weapon racial needs only |cff00ccff680 Expertise|r (2.00%); Draenei needs only |cff00ccff680 Hit|r (2.00%). Human equips 2x Prideful DPS trinkets (Badge + Insignia); other races pair Medallion + Insignia/Badge for the |cff33ff66+2,600 PvP Power|r 2-set bonus.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeBold Primordial Ruby|r (+160 Str)
• |cffffd100Yellow:|r |cffa335eeKeen Vermilion Onyx|r (+80 Str / +160 Mastery)
• |cff4488ffBlue:|r |cffa335eeEtched Imperial Amethyst|r (+80 Str / +160 Hit) or |cffa335eeRadiant Wild Jade|r (+160 PvP Power / +160 Mastery)

• |cff66ccffEnchants & Runeforging:|r 2H Weapon: |cff00ccffRune of the Fallen Crusader|r (+15% Str proc + 3% max HP heal — essential for Gargoyle snapshotting!). Shoulders: |cffa335eeGreater Tiger Fang Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeExceptional Strength|r. Gloves: |cffa335eeSuper Strength|r. Legs: |cffa335eeAngerhide Leg Armor|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffBlacksmithing|r (2 extra sockets = +320 Str) + |cff00ccffEngineering|r (Synapse Springs +1,920 Str on-use for Gargoyle snapshotting + Nitro Boosts in BGs) or |cff00ccffTailoring|r (+4,000 AP cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Plague Leech|r (consumes Blood Plague + Frost Fever to grant 2 instant Death Runes for extra Necrotic Strikes — best in 2v2/3v3) or |cffffd100Unholy Blight|r (instant AoE disease spread + anti-stealth shroud in RBGs).
• |cffffd100T2 (Lv.30):|r |cffffd100Lichborne|r (breaks Fear/Charm/Sleep + self-heal via Death Coil) or |cffffd100Anti-Magic Zone|r (3s team magic barrier — mandatory vs. LSD / Shadowplay / Godcomp).
• |cffffd100T3 (Lv.45):|r |cffffd100Asphyxiate|r (5s ranged stun — pairs with Pet Gnaw for double-target stun setups!) or |cffffd100Chilblains|r (50% AoE root/snare in RBG teamfights).
• |cffffd100T4 (Lv.60):|r |cffffd100Death Pact|r (instant 50% max HP burst heal with Raise Dead — best in 3v3 & RBG) or |cffffd100Conversion|r (sustained Runic Power self-heal — king of 2v2 & dampeners).
• |cffffd100T5 (Lv.75):|r |cffffd100Blood Tap|r (on-demand Death Runes for Necrotic Strike chains and Soul Reaper executes).
• |cffffd100T6 (Lv.90):|r |cffffd100Desecrated Ground|r (mandatory 2nd PvP Trinket + 10s CC immunity) or |cffffd100Gorefiend's Grasp|r (RBG AoE grip pulling entire enemy team into Solar Beam / Ring of Frost!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Icebound Fortitude|r (cuts CD to 1.5m for frequent stun breaks), |cffa335eeGlyph of Anti-Magic Shell|r (100% magic absorb), |cffa335eeGlyph of Shifting Presences|r (keeps 70% Runic Power when swapping to Blood Presence — mandatory!).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Unholy DK + Resto Druid / Holy Paladin / Mistweaver|r (unstoppable Necrotic Strike + Gargoyle dampening pressure).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Shadowcleave|r (Affliction Lock / Unholy DK / Resto Druid or Shaman), |cffffd100TSG|r (Arms Warrior / Unholy DK / Holy Paladin), |cffffd100PHDK|r (MM Hunter / Unholy DK / Holy Paladin).
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight Role:|r Primary Target-Caller & AoE Grip Coordinator — pull enemy healers into |cffffd100Gorefiend's Grasp|r + |cffffd100Remorseless Winter|r / Solar Beam combos while blanketing Necrotic Strikes!]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, GARGOYLE SNAPSHOT & KILL ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Arena & RBG):|r
  1. Start in |cffffd100Unholy Presence|r (+20% movement speed + 0.5s shorter GCD!) -> apply |cffffd100Frost Fever|r & |cffffd100Blood Plague|r via |cffffd100Outbreak|r -> spread to nearby targets with |cffffd100Blood Boil|r (Roiling Blood) or |cffffd100Pestilence|r.
  2. Use |cffffd100Festering Strike|r (converts Blood + Frost runes into Death Runes and extends diseases!) -> dump Runic Power into |cffffd100Death Coil|r to stack 5 |cffffd100Shadow Infusion|r -> activate |cffffd100Dark Transformation|r on your Ghoul!
• |cffffd100[BURST & KILL WINDOW] Gargoyle Snapshot + Necrotic Lock:|r
  1. |cff00ccffGargoyle Snapshotting (Patch 5.4.8):|r |cffffd100Summon Gargoyle|r locks in your Attack Power & Haste at cast time! Wait for |cffffd100Fallen Crusader|r + |cffffd100Prideful Insignia Proc|r -> pop |cffffd100Unholy Frenzy|r (+20% Haste) + |cffffd100Synapse Springs|r -> summon |cffffd100Summon Gargoyle|r!
  2. |cffffd100Death Grip|r kill target out of healer LOS -> root with |cffffd100Chains of Ice|r.
  3. Lock enemy healer with |cffffd100Asphyxiate|r (5s stun) -> chain |cffffd100Transformed Pet Leap + Gnaw|r (30-yard pet charge + stun!) or |cffffd100Strangulate|r (5s silence).
  4. Spam |cffffd100Necrotic Strike|r (converting runes via Blood Tap & Plague Leech) until the target holds 150k+ healing absorb -> weave |cffffd100Scourge Strike|r + |cffffd100Death Coil|r -> execute below 35% HP with |cffffd100Soul Reaper|r!]=],
[4] = [=[|cffffd100PET MICRO, DIMINISHING RETURNS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[PET MICRO] Controlling Your Ghoul (#1 Gladiator Unholy Skill):|r Always keep your Ghoul on |cffffd100Passive|r stance with dedicated keybinds:
  1. |cff00ccff@focus Leap + Gnaw:|r When your Ghoul is transformed (|cffffd100Dark Transformation|r), |cffffd100Leap|r becomes a 30-yard charge + interrupt, followed instantly by |cffffd100Gnaw|r (3s stun) — stopping enemy healers from across the arena while you stay on your kill target!
  2. |cff00ccffPet Follow Pullback:|r Tap |cffffd100Pet Follow|r whenever a Mage drops Ring of Frost or casts Polymorph on your pet, or when your pet drops low HP (or heal it with |cffffd100Death Coil|r!).
• |cffffd100[DR] Diminishing Returns & CC Chains:|r
  1. |cff00ccffStun DR:|r |cffffd100Asphyxiate|r (5s) and |cffffd100Ghoul Gnaw|r (3s) share Stun DR — use Asphyxiate on the enemy healer while using Pet Gnaw on the kill target (or vice-versa) so neither stun gets halved!
  2. |cff00ccffSilence DR:|r Chain |cffffd100Asphyxiate|r (5s stun) -> |cffffd100Strangulate|r (5s silence) -> |cffffd100Mind Freeze|r (4s kick) for **14 seconds of solo healer shutdown**.
• |cffffd100[DEFENSE] Presence Swapping & Cooldown Trading:|r
  1. |cff33ff66Melee Burst (Recklessness / Shadow Blades):|r Swap to |cffffd100Blood Presence|r (+25% Stamina, +10% DR, +55% Armor) + kite around pillars with |cffffd100Chains of Ice|r + |cffffd100Desecrated Ground|r.
  2. |cff33ff66Caster Burst (LSD / Godcomp):|r Pre-pop |cffffd100Anti-Magic Shell|r before Deep Freeze or Chaos Bolt, and drop |cffffd100Anti-Magic Zone|r over your healer.
  3. |cff33ff66Stun / Emergency Save:|r Break stuns with |cffffd100Icebound Fortitude|r (glyphed 1.5m CD), and use |cffffd100Death Pact|r (50% instant heal) or |cffffd100Death Siphon|r in Blood Presence!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (UNHOLY DK)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. Gargoyle Burst Snapshot (Unholy Frenzy + Gloves + Trinket):
|cff66ccff#showtooltip Summon Gargoyle|r
|cff66ccff/cast Unholy Frenzy|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Summon Gargoyle|r

• 2. Focus Transformed Pet Charge + Stun (Leap + Gnaw):
|cff66ccff#showtooltip Gnaw|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Leap|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Gnaw|r

• 3. Focus / Mouseover Death Grip + Chains of Ice Peel:
|cff66ccff#showtooltip Death Grip|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Death Grip|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Chains of Ice|r

• 4. Focus Asphyxiate / Strangulate Healer CC:
|cff66ccff#showtooltip Asphyxiate|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Asphyxiate|r

• 5. Focus Mind Freeze Interrupt (Stops Cast):
|cff66ccff#showtooltip Mind Freeze|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Mind Freeze|r

• 6. Pet Passive Follow / Attack Toggle (Shift = Retreat Pet):
|cff66ccff/petattack [@mouseover,harm,nodead][]|r
|cff66ccff/petfollow [mod:shift]|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (UNHOLY PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Dreadplate Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Choker of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Dreadplate Shoulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cloak of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Dreadplate Chestpiece|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armplates of Proficiency|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Dreadplate Gauntlets|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Girdle of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Dreadplate Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Warboots of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Signet of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Signet of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Victory)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Victory|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Str — Human pairs with Badge of Victory)|r
• |cffffd100Weapon (2H):|r |cffa335eePrideful Gladiator's Decapitator|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Rune of the Fallen Crusader)|r]=]
}

TG.TwinStarPvPGuides["DRUID_Balance"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (BALANCE PVP — ARENA & RBG)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > |cff00ccff6.00% Spell Hit (2,040)|r > PvP Power > Crit > |cff00ccffHaste (5,273 Breakpoint)|r > Mastery > Spirit.
• |cff66ccffWhy These Stats Win Games:|r |cff00ccff6.00% Spell Hit (2,040)|r guarantees zero misses on Cyclone, Entangling Roots, and Solar Beam (Draenei needs 1,700 Hit). |cff00ccff5,273 Haste|r adds an extra tick to Moonfire & Sunfire, generating rapid |cff00ccffShooting Stars|r instant Starsurge procs!

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeBrilliant Primordial Ruby|r (+160 Int)
• |cffffd100Yellow:|r |cffa335eePotent Vermilion Onyx|r (+80 Int / +160 Crit) or |cffa335eeReckless Vermilion Onyx|r (+80 Int / +160 Haste)
• |cff4488ffBlue:|r |cffa335eeVeiled Imperial Amethyst|r (+80 Int / +160 Hit) or |cffa335eeMysterious Imperial Amethyst|r (+80 Int / +160 PvP Power)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int proc). Off-Hand: |cffa335eeMajor Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Intellect|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeGreater Cerulean Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffTailoring|r (Lightweave Embroidery +2,000 Int cloak proc for Starsurge burst) + |cff00ccffEngineering|r (Synapse Springs +1,920 Int on-use + Nitro Boosts in BGs) or |cff00ccffBlacksmithing|r (2 extra sockets = +320 Int).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Displacer Beast|r (20-yard Blink + 50% Cat sprint — mandatory for dodging melee trains, Smoke Bombs & resetting around pillars!).
• |cffffd100T2 (Lv.30):|r |cffffd100Renewal|r (instant 30% max HP self-heal off GCD — best vs. 3v3 swaps) or |cffffd100Cenarion Ward|r (strong 30s CD pre-HoT on swap targets).
• |cffffd100T3 (Lv.45):|r |cffffd100Faerie Swarm|r (50% snare + keeps Rogues/Ferals out of stealth — best in 2v2/3v3) or |cffffd100Typhoon|r (cone knockback interrupt + RBG cliff knockoffs on Lumber Mill / Eye of the Storm!).
• |cffffd100T4 (Lv.60):|r |cffffd100Incarnation: Chosen of Elune|r (+25% Arcane/Nature damage during Eclipse — huge burst in 3v3) or |cffffd100Force of Nature|r (3 instant root/damage Treants — triggers instant Solar Beam combos without casting!).
• |cffffd100T5 (Lv.75):|r |cffffd100Mighty Bash|r (5s melee stun into Cyclone — best for 2v2/3v3) or |cffffd100Disorienting Roar|r (AoE incap into Solar Beam in RBGs).
• |cffffd100T6 (Lv.90):|r |cffffd100Nature's Vigil|r (+12% damage & healing + converts single-target damage into smart team healing — mandatory in 3v3 & RBG!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Barkskin|r (-25% crit chance taken while active), |cffa335eeGlyph of Cyclone|r (+5 yard range on Cyclone — massive for pillar CC!), |cffa335eeGlyph of Solar Beam|r (+5s silence duration) or |cffa335eeGlyph of Entangling Roots|r (0.2s near-instant Roots!).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Balance Druid + Sub Rogue / Frost Mage / Resto Shaman|r (double CC + Root-Beam bursts).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100LSD2|r (Affliction Lock / Balance Druid / Resto Shaman — #1 S15 Rot Comp!), |cffffd100Spicy Chicken|r (Fire Mage / Balance Druid / Holy Paladin), |cffffd100Dancing with the Stars|r (Sub Rogue / Balance Druid / Resto Shaman).
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight Role:|r Premier Multi-DoT Rot DPS & |cffffd100Solar Beam|r Silencer (drop Solar Beam inside DK Gorefiend's Grasp / Warrior Shockwave!).]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, ROOT-BEAM & CELESTIAL BURST|r

• |cffffd100[OPENER] First 10 Seconds (Arena & RBG):|r
  1. Start in |cffffd100Prowl (Stealth)|r -> position near a pillar -> apply |cffffd100Moonfire|r and |cffffd100Sunfire|r on ALL 3 enemy targets (or entire RBG clash) to farm |cffffd100Shooting Stars|r instant Starsurge procs!
  2. Cast |cffffd100Starfire / Wrath|r to push your Eclipse bar toward |cffffd100Solar Eclipse|r while keeping |cffffd100Faerie Swarm|r 50% snare on enemy melee.
• |cffffd100[BURST & KILL WINDOW] Gladiator Root -> Beam -> Starsurge Dump:|r
  1. Bank 1–2 instant |cffffd100Starsurge|r procs and enter |cffffd100Solar Eclipse|r (or have |cffffd100Celestial Alignment|r ready).
  2. Lock enemy healer with |cffffd100Entangling Roots|r (or instant |cffffd100Force of Nature|r Treant root) -> immediately drop |cffffd100Solar Beam|r directly on top of them (traps the healer silenced inside the beam for 8–10 seconds!).
  3. Pop |cffffd100Incarnation: Chosen of Elune|r + |cffffd100Celestial Alignment|r + |cffffd100Nature's Vigil|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  4. Apply both DoTs in 1 GCD -> chain instant |cffffd100Starsurge|r procs -> |cffffd100Starfall|r -> cast |cffffd100Starsurge|r / |cffffd100Starfire|r while your team finishes the kill!]=],
[4] = [=[|cffffd100CYCLONE CHAINS, DIMINISHING RETURNS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[DR] Cyclone Mastery & Diminishing Returns (Best CC in MoP 5.4.8):|r |cffffd100Cyclone|r makes the target immune to BOTH healing and damage (6s -> 3s -> 1.5s -> Immune for 18s):
  1. |cff00ccffCyclone DR:|r Shares DR ONLY with itself and Fear/Blind/Polymorph effects? No — Cyclone is on its own unique |cff00ccffCyclone DR|r! That means you can chain |cffffd100Mighty Bash|r (5s Stun) -> |cffffd100Cyclone|r (6s) -> |cffffd100Cyclone|r (3s) -> |cffffd100Solar Beam|r (8s Silence) for **22 seconds of unbroken healer lockdown**!
  2. |cff00ccffOffensive Peel & Freeze:|r Cyclone enemy DPS during their offensive CDs (Warrior Recklessness, Warlock Dark Soul), OR Cyclone a low-HP kill target at 20% HP while your team swaps to the healer, then swap back the instant Cyclone ends!
• |cffffd100[FAKE-CAST] School Baiting & Root Powershifting:|r
  1. Balance shares Nature school on |cffffd100Cyclone|r, |cffffd100Entangling Roots|r, and |cffffd100Healing Touch|r — fake-cast Cyclone at 40% cast bar against Warriors/DKs/Mages to bait their interrupt, then free-cast!
  2. Tapping your |cffffd100!Moonkin Form|r or |cffffd100!Cat Form|r macro breaks ALL roots and snares instantly (Frost Nova, Chains of Ice, Entangling Roots) AND makes you 100% immune to Polymorph & Hex!
• |cffffd100[DEFENSE] Cooldown Rotation Against Swaps:|r
  1. |cff33ff66Melee Trains (TSG / Turbo / Kitty):|r Shift into |cffffd100Bear Form|r + pop |cffffd100Barkskin|r (glyphed -25% crit taken, usable while stunned!) + |cffffd100Might of Ursoc|r (+30% max HP) -> |cffffd100Renewal|r (heals 30% of that huge HP pool!) -> |cffffd100Displacer Beast|r behind a pillar.
  2. |cff33ff66Team Off-Healing:|r Pop |cffffd100Heart of the Wild|r (if talented) or |cffffd100Nature's Vigil|r and roll |cffffd100Rejuvenation|r + |cffffd100Cenarion Ward|r on your healer during enemy burst!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (BALANCE DRUID)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Incarnation + Celestial Alignment + Vigil + Trinket:
|cff66ccff#showtooltip Celestial Alignment|r
|cff66ccff/cast Incarnation: Chosen of Elune|r
|cff66ccff/cast Celestial Alignment|r
|cff66ccff/cast Nature's Vigil|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r

• 2. Focus / Mouseover Cyclone (Stops Current Cast):
|cff66ccff#showtooltip Cyclone|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Cyclone|r

• 3. Focus Root + Solar Beam Lockout Combo:
|cff66ccff#showtooltip Solar Beam|r
|cff66ccff/cast [@focus,harm,nodead][] Entangling Roots|r
|cff66ccff/cast [@focus,harm,nodead][] Solar Beam|r

• 4. Focus Mighty Bash Stun:
|cff66ccff#showtooltip Mighty Bash|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Mighty Bash|r

• 5. Root-Break & Polymorph-Immune Moonkin Powershift:
|cff66ccff#showtooltip Moonkin Form|r
|cff66ccff/cast !Moonkin Form|r

• 6. Emergency Bear Form + Might of Ursoc + Barkskin + Renewal:
|cff66ccff#showtooltip Might of Ursoc|r
|cff66ccff/cast [nostance:1] Bear Form|r
|cff66ccff/cast Might of Ursoc|r
|cff66ccff/cast Barkskin|r
|cff66ccff/cast Renewal|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (BALANCE PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Wyrmhide Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Pendant of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Wyrmhide Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Wyrmhide Robes|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Cuffs of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Wyrmhide Gloves|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Belt of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Wyrmhide Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Footguards of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Band of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Band of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (All Races):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(CC Break Trinket)|r
• |cffffd100Trinket 2 (Burst / Proc):|r |cffa335eePrideful Gladiator's Insignia of Dominance|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Int — or Badge of Dominance On-Use)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Gavel|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Jade Spirit)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Endgame|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Major Intellect)|r]=]
}

TG.TwinStarPvPGuides["DRUID_Feral"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (FERAL PVP — ARENA & RBG)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Agility > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > PvP Power > Mastery > Crit > Haste.
• |cff66ccffWhy Mastery Dominates S15 Feral:|r |cff00ccffMastery (Razor Claws)|r increases all bleed damage (|cffffd100Rip|r, |cffffd100Rake|r, |cffffd100Thrash|r) — snapshotted bleeds during Tiger's Fury + Incarnation + Trinket procs melt targets behind pillars while ignoring 100% of armor! |cff00ccff3.00% Hit & Expertise|r guarantees Maim, Mighty Bash, and Skull Bash never miss or get dodged.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeDelicate Primordial Ruby|r (+160 Agi)
• |cffffd100Yellow:|r |cffa335eeAdept Vermilion Onyx|r (+80 Agi / +160 Mastery)
• |cff4488ffBlue:|r |cffa335eeGlinting Imperial Amethyst|r (+80 Agi / +160 Hit) or |cffa335eeAssassination Imperial Amethyst|r (+80 Agi / +160 PvP Power)

• |cff66ccffEnchants:|r 2H Weapon: |cffa335eeDancing Steel|r (+1,650 Agi proc — essential for bleed snapshotting!). Shoulders: |cffa335eeGreater Tiger Claw Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeGreater Agility|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeShadowleather Leg Armor|r. Boots: |cffa335eeBlurred Speed|r (+140 Agi + Movement Speed).
• |cff00ff88Professions:|r |cff00ccffEngineering|r (Synapse Springs +1,920 Agi on-use for bleed snapshotting + Nitro Boosts in BGs) + |cff00ccffBlacksmithing|r (2 extra sockets = +320 Agi) or |cff00ccffTailoring|r (Swordguard Embroidery +4,000 AP cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Feline Swiftness|r (+15% passive speed in all forms — best for pillar kiting & sticking to healers) or |cffffd100Displacer Beast|r (20-yard Blink vs. Frost Mage / Warlock cleaves).
• |cffffd100T2 (Lv.30):|r |cffffd100Ysera's Gift|r (passive 5% max HP heal every 5s to you or lowest-HP teammate — huge sustained value!) or |cffffd100Renewal|r (instant 30% emergency self-heal).
• |cffffd100T3 (Lv.45):|r |cffffd100Faerie Swarm|r (50% snare + stops Rogues/Ferals from restealthing — best in 2v2/3v3) or |cffffd100Typhoon|r (cone knockback interrupt + RBG cliff knockoffs).
• |cffffd100T4 (Lv.60):|r |cffffd100Incarnation: King of the Jungle|r (allows |cffffd100Prowl|r in combat + massive Ravage spam burst — mandatory in S15 PvP!).
• |cffffd100T5 (Lv.75):|r |cffffd100Mighty Bash|r (5s melee stun on 50s CD — chains directly into instant Predatory Swiftness Cyclone!).
• |cffffd100T6 (Lv.90):|r |cffffd100Heart of the Wild|r (+6% passive Agi/Int/Stam + 45s burst of massive Rejuvenation off-healing & Cyclone survivability — mandatory in 3v3!) or |cffffd100Nature's Vigil|r (in 2v2 / RBG).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Savagery|r (allows Savage Roar with 0 Combo Points — mandatory opener!), |cffa335eeGlyph of Barkskin|r (-25% crit chance taken), |cffa335eeGlyph of Cat Form|r (+20% healing received in Cat Form).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Feral Druid + Disc Priest / Holy Paladin / Sub Rogue|r (unbeatable instant Cyclone + bleed pressure).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Jungle Cleave|r (MM Hunter / Feral Druid / Disc Priest — #1 S15 Feral Comp!), |cffffd100Kitty Cleave|r (Arms Warrior / Feral Druid / Healer), |cffffd100FMP|r (Frost Mage / Feral Druid / Disc Priest).
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight & Base Role:|r Premier Base Ninja / Node Assaulter (Stealth + Pounce + Incarnation burst solo-kills base defenders) and backup Flag Carrier.]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, BLEED SNAPSHOTTING & INCARNATION BURST|r

• |cffffd100[OPENER] First 10 Seconds (Stealth Gate Opener):|r
  1. In |cffffd100Prowl (Stealth)|r, activate 0-CP |cffffd100Savage Roar|r (+40% physical damage — enabled by Glyph of Savagery!).
  2. Open from behind on your kill target with |cffffd100Pounce|r (4s stun) -> apply |cffffd100Rake|r -> |cffffd100Faerie Fire|r (12% armor reduction) -> build 5 Combo Points with |cffffd100Mangle / Shred|r -> apply 5-CP |cffffd100Rip|r!
• |cffffd100[BURST & KILL WINDOW] Gladiator Bleed Snapshotting + Incarnation:|r
  1. |cff00ccffBleed Snapshotting Rule (Patch 5.4.8):|r |cffffd100Rip|r and |cffffd100Rake|r lock in your Agility, Attack Power, Mastery, and Tiger's Fury (+15%) at cast time! Never overwrite a buffed 5-CP Rip with a weak unbuffed Rip!
  2. Pop |cffffd100Incarnation: King of the Jungle|r + |cffffd100Berserk|r + |cffffd100Tiger's Fury|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  3. Spam |cffffd100Ravage|r (usable from anywhere in front or behind during Incarnation!) to reach 5 Combo Points -> apply a massive snapshotted 5-CP |cffffd100Rip|r + |cffffd100Rake|r!
  4. Use the resulting |cffffd100Predatory Swiftness|r proc for an instant, uninterruptible |cffffd100Cyclone|r on the enemy healer -> chain |cffffd100Mighty Bash|r (5s stun) -> finish target with 5-CP |cffffd100Ferocious Bite|r!]=],
[4] = [=[|cffffd100PREDATORY SWIFTNESS CC, DIMINISHING RETURNS & SURVIVAL|r

• |cffffd100[DR] Instant Cyclone Mastery & Diminishing Returns (#1 Gladiator Feral Skill):|r Every 5-CP finisher (|cffffd100Rip|r, |cffffd100Ferocious Bite|r, |cffffd100Maim|r) grants |cffffd100Predatory Swiftness|r — making your next |cffffd100Cyclone|r, |cffffd100Entangling Roots|r, or |cffffd100Healing Touch|r completely instant and uninterruptible!
  1. |cff00ccffStun DR:|r |cffffd100Pounce|r (4s), |cffffd100Maim|r (5s at 5 CP), and |cffffd100Mighty Bash|r (5s) share Stun DR — NEVER overlap them on the same target!
  2. |cff00ccffCyclone DR (Separate from Stuns!):|r Chain |cffffd100Mighty Bash|r (5s Stun) -> instant |cffffd100Cyclone|r (6s) -> instant |cffffd100Cyclone|r (3s) -> |cffffd100Skull Bash|r (4s kick) for **18 seconds of solo healer shutdown**!
• |cffffd100[MOBILITY] Root-Break Powershifting:|r Casting |cffffd100!Cat Form|r or |cffffd100!Bear Form|r macro breaks ALL roots and snares instantly (Frost Nova, Entangling Roots, Chains of Ice) and makes you 100% immune to Polymorph & Hex!
• |cffffd100[DEFENSE] Cooldown Rotation & Heart of the Wild Off-Healing:|r
  1. |cff33ff66First Burst Swap:|r Pop |cffffd100Barkskin|r (1m CD, glyphed -25% crit taken — usable while stunned!).
  2. |cff33ff66Heavy Melee / Caster Burst:|r Shift into |cffffd100Bear Form|r + |cffffd100Might of Ursoc|r (+30% max HP) + |cffffd100Survival Instincts|r (-50% ALL damage taken for 12s) and kite behind a pillar!
  3. |cff33ff66Healer Locked in Full CC:|r Pop |cffffd100Heart of the Wild|r (grants +320% healing Intellect for 45s!) and blanket your entire team in massive |cffffd100Rejuvenation|r + instant |cffffd100Healing Touch|r heals!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (FERAL DRUID)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Incarnation + Berserk + Tiger's Fury + Trinket + Gloves:
|cff66ccff#showtooltip Incarnation: King of the Jungle|r
|cff66ccff/cast Incarnation: King of the Jungle|r
|cff66ccff/cast Berserk|r
|cff66ccff/cast Tiger's Fury|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r

• 2. Instant Predatory Swiftness Focus / Mouseover Cyclone:
|cff66ccff#showtooltip Cyclone|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Cyclone|r

• 3. Focus Skull Bash Interrupt + Charge (Stops Cast):
|cff66ccff#showtooltip Skull Bash|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Skull Bash|r

• 4. Focus Mighty Bash Stun:
|cff66ccff#showtooltip Mighty Bash|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Mighty Bash|r

• 5. Root-Break & Polymorph-Immune Cat Powershift:
|cff66ccff#showtooltip Cat Form|r
|cff66ccff/cast !Cat Form|r

• 6. Emergency Bear Form + Survival Instincts + Might of Ursoc:
|cff66ccff#showtooltip Survival Instincts|r
|cff66ccff/cast [nostance:1] Bear Form|r
|cff66ccff/cast Survival Instincts|r
|cff66ccff/cast Might of Ursoc|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (FERAL PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Dragonhide Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Necklace of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Dragonhide Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Dragonhide Robes|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armwraps of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Dragonhide Gloves|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Waistband of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Dragonhide Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Footguards of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Ring of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Ring of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (All Races):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(CC Break Trinket)|r
• |cffffd100Trinket 2 (Bleed Snapshot):|r |cffa335eePrideful Gladiator's Badge of Conquest|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(On-Use Agi — or Insignia of Conquest Proc Agi)|r
• |cffffd100Weapon (2H):|r |cffa335eePrideful Gladiator's Pike|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Dancing Steel)|r]=]
}

TG.TwinStarPvPGuides["DRUID_Guardian"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (GUARDIAN RBG FLAG CARRIER)|r

• |cff00ff88Stat Priority [RBG Flag Carrier & Base Defender]:|r Stamina > Mastery > PvP Resilience > Crit (Rage gen) > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > Dodge > PvP Power.
• |cff66ccffWhy These Stats Win Games:|r |cff00ccffStamina & Mastery (Nature's Guardian)|r scale your Bear Form armor and huge Vengeance-powered |cffffd100Frenzied Regeneration|r heals, while |cff00ccff3.00% Hit & Expertise|r guarantees Mangle, Skull Bash, and Mighty Bash never miss.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeAustere Primal Diamond|r (+324 Stamina +2% Armor) or |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeShifting Imperial Amethyst|r (+80 Agi / +120 Stam) or |cffa335eeDelicate Primordial Ruby|r (+160 Agi)
• |cffffd100Yellow:|r |cffa335eeMystic Sun's Radiance|r (+320 PvP Resilience) or |cffa335eeFractured Sun's Radiance|r (+320 Mastery)
• |cff4488ffBlue:|r |cffa335eeSolid River's Heart|r (+240 Stamina)

• |cff66ccffEnchants:|r 2H Weapon: |cffa335eeDancing Steel|r (+1,650 Agi proc for Savage Defense dodge & Frenzied Regeneration AP scaling). Shoulders: |cffa335eeGreater Ox Horn Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeSuperior Stamina|r. Bracers: |cffa335eeMajor Dodge|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeIronscale Leg Armor|r. Boots: |cffa335eeBlurred Speed|r (+140 Agi + Movement Speed).
• |cff00ff88Professions:|r |cff00ccffEngineering|r (Nitro Boosts belt sprint + Goblin Glider parachute for WSG / Twin Peaks roof leaps!) + |cff00ccffBlacksmithing|r (2 extra sockets = +480 Stam / +640 Resilience) or |cff00ccffJewelcrafting|r (2x +320 Stam Serpent's Eyes).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & RBG / ARENA COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Displacer Beast|r (20-yard Blink + 50% Cat sprint to escape flag room Smoke Bombs & roots) or |cffffd100Wild Charge|r (Bear leap intercept + Travel Form leap).
• |cffffd100T2 (Lv.30):|r |cffffd100Renewal|r (instant 30% max HP emergency heal usable in Bear Form!) or |cffffd100Cenarion Ward|r (strong 30s CD pre-HoT).
• |cffffd100T3 (Lv.45):|r |cffffd100Typhoon|r (cone knockback to blast melee trains off WSG roof / Lumber Mill cliffs!) or |cffffd100Mass Entanglement|r (8s AoE root peel).
• |cffffd100T4 (Lv.60):|r |cffffd100Incarnation: Son of Ursoc|r (1.5s Mangle CD for massive Rage -> Frenzied Regeneration spam!) or |cffffd100Soul of the Forest|r.
• |cffffd100T5 (Lv.75):|r |cffffd100Ursol's Vortex|r (pulls enemy melee back into a vortex as you sprint away!) or |cffffd100Mighty Bash|r (5s stun for base cap stalling).
• |cffffd100T6 (Lv.90):|r |cffffd100Heart of the Wild|r (+6% passive Stamina + massive off-healing & Cyclone survivability) or |cffffd100Nature's Vigil|r.

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Barkskin|r (-25% crit chance taken), |cffa335eeGlyph of Frenzied Regeneration|r (+40% healing received for 6s instead of converting Rage — huge with healer support!), |cffa335eeGlyph of Might of Ursoc|r (+20% extra max HP during Might of Ursoc).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cffcc88ff[Rated BG]|r Primary Role (Warsong Gulch / Twin Peaks):|r #1 Flag Carrier in MoP 5.4.8 (Travel Form + Stampeding Roar + Displacer Beast + root powershifting).
• |cffffd100|cffcc88ff[Rated BG]|r Base Defender (Arathi Basin / Battle for Gilneas / Deepwind Gorge):|r Unkillable node anchor — spam |cffffd100Thrash / Swipe / Faerie Fire|r to stop flag caps and chain |cffffd100Mighty Bash -> Cyclone|r on cappers.]=],
[3] = [=[|cffffd100HOW TO PLAY: FLAG CARRYING, RAGE & VENGEANCE ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Flag Pick / Base Clash):|r
  1. Pre-HoT yourself with |cffffd100Rejuvenation|r + |cffffd100Cenarion Ward|r -> pick the flag in |cffffd100Travel Form|r (+40% movement speed) -> pop |cffffd100Stampeding Roar|r (+60% team sprint) + |cffffd100Dash / Displacer Beast|r across mid-field!
  2. The moment enemies catch you, shift into |cffffd100Bear Form|r -> apply |cffffd100Thrash|r + |cffffd100Faerie Fire|r (Weakened Blows -10% physical damage & 12% armor shred) -> hit |cffffd100Mangle|r on cooldown for Rage.
• |cffffd100[SUSTAINED SURVIVAL] Active Mitigation (Rage Spending):|r
  1. |cff00ccffVs. Melee Trains (Warriors/Rogues/DKs):|r Keep |cffffd100Savage Defense|r (+45% Dodge for 6s) active continuously.
  2. |cff00ccffVs. Magic Bursts or High Flag Stacks:|r Dump 60 Rage into |cffffd100Frenzied Regeneration|r (scales with Vengeance AP + Mastery to heal 150k+ HP!) and strafe through your golden |cffffd100Healing Spheres|r on the floor!
• |cffffd100[RBG] Roof & Balcony Split Trick (WSG / Twin Peaks):|r Drop |cffffd100Ursol's Vortex|r at the ramp choke -> jump off the balcony -> wait 2 seconds for melee to follow -> |cffffd100Wild Charge|r (or Displacer Beast) back onto the roof!]=],
[4] = [=[|cffffd100CC IMMUNITY, POWERSHIFTING & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[MOBILITY] Root-Break Powershifting (#1 Guardian Flag Skill):|r Never sit stuck in Frost Nova, Chains of Ice, or Entangling Roots while carrying the flag! Tap your |cffffd100!Bear Form|r macro to break ALL roots/snares instantly without dropping your Bear Form armor (save |cffffd100!Travel Form|r / |cffffd100!Cat Form|r for open gaps when no Rogue/Warrior is directly on you).
• |cffffd100[DR] Diminishing Returns & Base Stall Chains:|r
  1. |cff00ccffStun DR:|r |cffffd100Mighty Bash|r (5s) shares DR with Kidney Shot, Storm Bolt, and Fist of Justice.
  2. |cff00ccffCyclone DR (Separate from Stuns!):|r When defending a node 1v2, chain |cffffd100Mighty Bash|r (5s Stun) -> |cffffd100Cyclone|r (6s) -> |cffffd100Cyclone|r (3s) -> |cffffd100Typhoon|r knockback to stall caps for **18+ seconds** while your team rotates!
• |cffffd100[DEFENSE] Cooldown Rotation (High Flag Carrier Debuff Stacks):|r
  1. |cff33ff66Wave 1 — Initial Push:|r Pop |cffffd100Barkskin|r (1m CD, glyphed -25% crit chance taken — usable while stunned!) + |cffffd100Savage Defense|r.
  2. |cff33ff66Wave 2 — Heavy Burst (Shadow Blades / Recklessness / Chaos Bolt):|r Pop |cffffd100Survival Instincts|r (-50% ALL damage taken for 12s).
  3. |cff33ff66Wave 3 — 5+ Flag Carrier Debuff Stacks:|r Combine |cffffd100Might of Ursoc|r (+50% max HP with glyph!) + |cffffd100Battlemaster Trinket|r -> hit |cffffd100Renewal|r (heals 30% of that massive boosted HP pool!) + |cffffd100Frenzied Regeneration|r!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (GUARDIAN DRUID)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. Root-Break Powershift Bear Form (Keeps Full Armor):
|cff66ccff#showtooltip Bear Form|r
|cff66ccff/cast !Bear Form|r

• 2. Emergency Might of Ursoc + Battlemaster Trinket + Renewal:
|cff66ccff#showtooltip Might of Ursoc|r
|cff66ccff/cast [nostance:1] Bear Form|r
|cff66ccff/cast Might of Ursoc|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/cast Renewal|r

• 3. Focus Skull Bash Interrupt (Stops Cast):
|cff66ccff#showtooltip Skull Bash|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Skull Bash|r

• 4. Focus Mighty Bash -> Cyclone Capper Stall:
|cff66ccff#showtooltip Mighty Bash|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Mighty Bash|r

• 5. Smart Travel / Cat Form Flag Sprint Toggle:
|cff66ccff#showtooltip|r
|cff66ccff/cast [indoors] !Cat Form; !Travel Form|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (GUARDIAN PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Dragonhide Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Necklace of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Dragonhide Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Dragonhide Robes|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armwraps of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Dragonhide Gloves|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Waistband of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Dragonhide Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Footguards of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Ring of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Ring of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (All Races):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(CC Break Trinket)|r
• |cffffd100Trinket 2 (Flag Carrier):|r |cffa335eePrideful Gladiator's Emblem of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Battlemaster HP Use — +2600 PvP Power 2-Set)|r
• |cffffd100Weapon (2H):|r |cffa335eePrideful Gladiator's Pike|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Dancing Steel)|r]=]
}

TG.TwinStarPvPGuides["DRUID_Restoration"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (RESTO DRUID PVP — TIER 1 HEALER)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > Spirit (until ~8,500–10,500 mana regen) > |cff00ccffHaste (3,043 or 6,652 Breakpoint)|r > PvP Power > Mastery > Crit.
• |cff66ccffWhy These Stats Win Games:|r |cff00ccff3,043 Haste|r (+1 Rejuvenation & Lifebloom tick) or |cff00ccff6,652 Haste|r (+2 Rejuv ticks & faster Cyclone casts) maximizes instant healing on the move, while |cff00ccffMastery (Harmony)|r amplifies all HoTs by +20–30%! Note: Balance of Power converts Spirit into 100% Spell Hit passively — zero Hit rating is needed!

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience) or |cffa335eeRevitalizing Primal Diamond|r (Int +3% Crit heal)
• |cffff4444Red:|r |cffa335eeBrilliant Primordial Ruby|r (+160 Int)
• |cffffd100Yellow:|r |cffa335eeReckless Vermilion Onyx|r (+80 Int / +160 Haste) or |cffa335eeMystic Sun's Radiance|r (+320 Resilience vs. double melee)
• |cff4488ffBlue:|r |cffa335eePurified Imperial Amethyst|r (+80 Int / +160 Spirit) or |cffa335eeMysterious Imperial Amethyst|r (+80 Int / +160 PvP Power)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int + Spirit proc). Off-Hand: |cffa335eeMajor Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Intellect|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeGreater Haste|r. Legs: |cffa335eeGreater Pearlescent Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffBlacksmithing|r (2 extra sockets = +320 Int / +640 Resilience) + |cff00ccffTailoring|r (Darkglow Embroidery +3,000 Spirit proc) or |cff00ccffEngineering|r (Synapse Springs +1,920 Int burst healing + Nitro Boosts in BGs).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Displacer Beast|r (20-yard Blink + 50% Cat sprint — mandatory for escaping swaps, Smoke Bombs, Ring of Frost & traps!).
• |cffffd100T2 (Lv.30):|r |cffffd100Ysera's Gift|r (passive 5% max HP smart heal every 5s — massive free throughput in 2v2/3v3!) or |cffffd100Cenarion Ward|r (huge 30s CD pre-HoT on swap targets).
• |cffffd100T3 (Lv.45):|r |cffffd100Faerie Swarm|r (50% snare + stops Rogues/Ferals from restealthing — best in 2v2/3v3) or |cffffd100Typhoon|r (cone knockback interrupt + RBG cliff knockoffs).
• |cffffd100T4 (Lv.60):|r |cffffd100Incarnation: Tree of Life|r (instant Regrowths, 3-target Lifebloom, +15% healing & Polymorph immunity — God-tier 3v3 cooldown!) or |cffffd100Soul of the Forest|r (for RBG Wild Growth blanket healing).
• |cffffd100T5 (Lv.75):|r |cffffd100Mighty Bash|r (5s melee stun into Cyclone — best for 2v2/3v3 playmaking!) or |cffffd100Disorienting Roar|r (AoE incap in RBGs).
• |cffffd100T6 (Lv.90):|r |cffffd100Heart of the Wild|r (+6% passive Int + 45s burst of massive Wrath/Cyclone pressure & survival — best in 2v2/3v3) or |cffffd100Nature's Vigil|r (in RBGs).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Barkskin|r (-25% crit chance taken while active), |cffa335eeGlyph of Regrowth|r (100% crit chance without HoT — huge burst healing!), |cffa335eeGlyph of Blooming|r (+20% Lifebloom bloom heal when refreshed/dispelled — massive dispel protection against Shamans/Priests!).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Resto Druid + Survival Hunter / Sub Rogue / Arms Warrior / Unholy DK|r (#1 2v2 healer in MoP 5.4.8!).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Godcomp|r (Frost Mage / Shadow Priest / Resto Druid — #1 S15 Comp!), |cffffd100RMD|r (Sub Rogue / Frost Mage / Resto Druid), |cffffd100WLD / LSD / Shadowcleave|r.
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight & Flag Role:|r Primary Flag Carrier Escort Healer on WSG / Twin Peaks (unmatched mobile HoTs + Ironbark + Stampeding Roar) & teamfight Wild Growth blanket healer.]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, HOT BLANKETING & TREE BURST HEALING|r

• |cffffd100[OPENER] First 10 Seconds (Stealth Gate Opener):|r
  1. Start in |cffffd100Prowl (Stealth)|r -> pre-HoT your primary target (or yourself vs. Rogue/Mage!) with 3 stacks of |cffffd100Lifebloom|r + |cffffd100Rejuvenation|r right before combat starts so you keep Stealth!
  2. Drop |cffffd100Wild Mushroom: Efflorescence|r behind your pillar -> cast |cffffd100Swiftmend|r (or Regrowth) every 20s to maintain |cffffd100Harmony|r (+25% Mastery HoT bonus!).
• |cffffd100[BURST HEALING] Emergency Save (When Teammate Drops Below 45%):|r
  1. Hit |cffffd100Swiftmend|r (instant heal + triggers Efflorescence) -> pop |cffffd100Nature's Swiftness|r + |cffffd100Healing Touch|r (instant massive heal!).
  2. Cast |cffffd100Genesis|r (accelerates all active Rejuvenations by 400% for rapid burst ticking!) -> follow with |cffffd100Regrowth|r (100% Crit with Glyph of Regrowth!).
  3. |cff33ff66Against Heavy Enemy CDs (Recklessness / Shadow Blades / Dark Soul):|r Pop |cffffd100Incarnation: Tree of Life|r -> roll 3-stack |cffffd100Lifebloom|r on ALL 3 teammates + spam instant |cffffd100Regrowth|r procs + |cffffd100Ironbark|r (-20% damage taken on target)!]=],
[4] = [=[|cffffd100PILLAR POSITIONING, CYCLONE CHAINS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[POSITIONING] Pillar Hugging & Polymorph Immunity (#1 Gladiator Skill):|r Always stand 35–40 yards from enemy casters right next to a pillar so you can step out of LOS in 0.2 seconds. Shifting into |cffffd100Cat Form|r, |cffffd100Bear Form|r, or |cffffd100Tree of Life|r makes you **100% immune to Polymorph & Hex** — watch OmniBar/castbars and tap |cffffd100!Cat Form|r right before Polymorph/Hex finishes!
• |cffffd100[DR] Offensive Cyclone Chains & Diminishing Returns:|r
  1. |cff00ccffStun DR:|r |cffffd100Mighty Bash|r (5s) shares Stun DR with Kidney Shot, Storm Bolt, and Deep Freeze.
  2. |cff00ccffCyclone DR (Separate from Stuns!):|r Once your team has full HoTs rolling, stealth with |cffffd100Prowl|r -> stun the enemy healer with |cffffd100Mighty Bash|r (5s) -> chain |cffffd100Cyclone|r (6s) -> |cffffd100Cyclone|r (3s) -> |cffffd100Disorienting Roar|r (3s) for **17 seconds of solo healer lockdown**!
• |cffffd100[DEFENSE] Surviving Melee Swaps & Stun Locks:|r
  1. |cff33ff66Pre-HoT Yourself:|r Whenever enemy melee look at you (or before a Rogue opens), keep 3-stack |cffffd100Lifebloom|r + |cffffd100Rejuvenation|r rolling on yourself!
  2. |cff33ff66Caught in Full Stun (Kidney Shot / Deep Freeze):|r Immediately pop |cffffd100Barkskin|r (glyphed -25% crit taken — usable while stunned!) -> the moment the stun ends, break roots with |cffffd100!Cat Form|r and blink behind a pillar with |cffffd100Displacer Beast|r!
  3. |cff33ff66Trinket Discipline:|r Never trinket a root or half-stun — save |cffffd100PvP Medallion|r for full Kidney Shot / Smoke Bomb or full Fear when your partner has no defensives left!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (RESTO DRUID)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. Emergency Nature's Swiftness + Instant Healing Touch (Mouseover):
|cff66ccff#showtooltip Nature's Swiftness|r
|cff66ccff/cast Nature's Swiftness|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Healing Touch|r

• 2. Focus / Mouseover Cyclone (Stops Current Cast):
|cff66ccff#showtooltip Cyclone|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Cyclone|r

• 3. Focus Mighty Bash Stun:
|cff66ccff#showtooltip Mighty Bash|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Mighty Bash|r

• 4. Polymorph-Immune & Root-Break Cat Powershift:
|cff66ccff#showtooltip Cat Form|r
|cff66ccff/cast !Cat Form|r

• 5. Emergency Bear Form + Might of Ursoc + Barkskin:
|cff66ccff#showtooltip Might of Ursoc|r
|cff66ccff/cast [nostance:1] Bear Form|r
|cff66ccff/cast Might of Ursoc|r
|cff66ccff/cast Barkskin|r

• 6. Mouseover Nature's Cure Dispel:
|cff66ccff#showtooltip Nature's Cure|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Nature's Cure|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (RESTO DRUID PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Kodohide Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Pendant of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Kodohide Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Drape of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Kodohide Robes|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Cuffs of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Kodohide Gloves|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Belt of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Kodohide Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Footguards of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Band of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Band of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (All Races):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(CC Break Trinket)|r
• |cffffd100Trinket 2 (Healer Proc):|r |cffa335eePrideful Gladiator's Insignia of Dominance|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Int — or Emblem of Tenacity Battlemaster)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Gavel|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Jade Spirit)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Reprieve|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Major Intellect)|r]=]
}

TG.TwinStarPvPGuides["HUNTER_BeastMastery"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (BEAST MASTERY PVP)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Agility > |cff00ccff3.00% Ranged Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > PvP Power > Crit > Mastery > Haste.
• |cff66ccffWhy These Stats Win Games:|r |cff00ccff3.00% Hit & Expertise|r guarantees Scatter Shot, Freezing Trap, Silencing Shot, and Kill Command never miss or get dodged. Agility + PvP Power + Crit scales BOTH your shots and your pet's Bestial Wrath + Stampede burst!
• |cffcc88ffRacial & Gear Notes:|r Draenei needs only |cff00ccff680 Hit|r (2.00%); Dwarf/Troll with matching weapon racial needs only |cff00ccff680 Expertise|r (2.00%). Human equips 2x Prideful DPS trinkets (Badge + Insignia); other races pair Medallion + Insignia/Badge for the |cff33ff66+2,600 PvP Power|r 2-set bonus.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeDelicate Primordial Ruby|r (+160 Agi)
• |cffffd100Yellow:|r |cffa335eeDeadly Vermilion Onyx|r (+80 Agi / +160 Crit)
• |cff4488ffBlue:|r |cffa335eeGlinting Imperial Amethyst|r (+80 Agi / +160 Hit) or |cffa335eeAssassination Imperial Amethyst|r (+80 Agi / +160 PvP Power)

• |cff66ccffEnchants & Scope:|r Ranged Weapon: |cffa335eeLord Blastington's Scope of Doom|r (+1,800 Agi proc). Shoulders: |cffa335eeGreater Tiger Claw Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeGreater Agility|r. Gloves: |cffa335eeSuperior Expertise|r (or Greater Haste). Legs: |cffa335eeShadowleather Leg Armor|r. Boots: |cffa335eeBlurred Speed|r (+140 Agi + Movement Speed).
• |cff00ff88Professions:|r |cff00ccffEngineering|r (Synapse Springs +1,920 Agi on-use burst + Nitro Boosts in BGs) + |cff00ccffBlacksmithing|r (2 extra sockets = +320 Agi) or |cff00ccffTailoring|r (Swordguard Embroidery +4,000 AP cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Posthaste|r (Disengage breaks all roots/snares + 60% sprint for 8s — mandatory for kiting melee & landing traps!).
• |cffffd100T2 (Lv.30):|r |cffffd100Binding Shot|r (3s/5s AoE tether stun — pairs with Explosive Trap knockback for instant stun!) or |cffffd100Intimidation|r (3s pet stun on kill target).
• |cffffd100T3 (Lv.45):|r |cffffd100Exhilaration|r (30% self-heal + 100% pet heal — critical in BM since pet survival is everything!) or |cffffd100Iron Hawk|r (10% passive damage reduction).
• |cffffd100T4 (Lv.60):|r |cffffd100Fervor|r (instant +50 Focus for Hunter + Pet during Bestial Wrath burst!) or |cffffd100Thrill of the Hunt|r (cheap Arcane Shot spam).
• |cffffd100T5 (Lv.75):|r |cffffd100Blink Strikes|r (pet teleports 30 yards behind target +50% basic attack damage — stops pillars from LOSing your pet!).
• |cffffd100T6 (Lv.90):|r |cffffd100Glaive Toss|r (low-Focus instant burst + 30% slow — best in 2v2/3v3) or |cffffd100Powershot|r (knockback + huge burst setup).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Animal Bond|r (+10% healing received to you & pet), |cffa335eeGlyph of Deterrence|r (+20% damage reduction while Deterrence is active), |cffa335eeGlyph of Liberation|r (Disengage heals 5% max HP) or |cffa335eeGlyph of Explosive Trap|r (knockback for RBG cliffs & Binding Shot stuns!).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100BM Hunter + Disc Priest / Resto Druid / Holy Paladin|r (unstoppable CC-immune Bestial Wrath pressure).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100KFC|r (Arms Warrior / BM Hunter / Resto Shaman or Holy Paladin), |cffffd100Jungle Cleave|r (Feral Druid / BM Hunter / Disc Priest), |cffffd100PHDK|r (Unholy DK / BM Hunter / Healer).
• |cffffd100|cffcc88ff[Rated BG]|r Base Defender & Teamfight Role:|r #1 Node Defender (Camouflage + Flare + pet keeps bases safe from Rogue/Druid stealth caps!) & single-target healer-killer.]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, BESTIAL WRATH BURST & ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Camouflage Gate Opener):|r
  1. Start in |cffffd100Camouflage|r (stealth) -> drop |cffffd100Flare|r on your healer vs. Rogues/Druids -> apply |cffffd100Hunter's Mark|r + |cffffd100Serpent Sting|r + |cffffd100Concussive Shot|r (50% snare).
  2. Hit |cffffd100Kill Command|r on cooldown (your pet teleports behind the target via Blink Strikes!) -> build 5 Frenzy stacks on your pet and pool 80+ Focus.
• |cffffd100[BURST & KILL WINDOW] Gladiator Trap -> Bestial Wrath Sequence:|r
  1. CC enemy healer with |cffffd100Scatter Shot|r (4s disorient) -> drop |cffffd100Freezing Trap|r (8s trap) directly under them -> chain |cffffd100Silencing Shot|r (3s) + |cffffd100Web Wrap|r (Shale Spider 3s ranged pet stun).
  2. Pop |cffffd100Bestial Wrath|r (breaks CC on you & pet + 10s CC immunity + +20% damage!) + |cffffd100Stampede|r + |cffffd100Rapid Fire|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  3. Unload |cffffd100Kill Command|r -> |cffffd100Glaive Toss|r -> |cffffd100Focus Fire|r (at 5 Frenzy stacks) -> |cffffd100Fervor|r (+50 Focus) -> spam |cffffd100Arcane Shot|r -> execute below 20% HP with double |cffffd100Kill Shot|r!]=],
[4] = [=[|cffffd100PET MICRO, TRAP CHAINS, DR & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[PET MICRO] Bestial Wrath CC Break & Pet Choice (#1 Gladiator BM Skill):|r
  1. |cff00ccffBestial Wrath CC Break:|r |cffffd100Bestial Wrath|r instantly breaks Fear, Stuns, Roots, and Polymorph on BOTH you and your pet! Save it to break a full Fear/Deep Freeze while counter-pressuring without wasting your PvP Medallion!
  2. |cff00ccffBest Arena Pets:|r Bring a |cffffd100Spirit Beast|r (grants |cffffd100Spirit Mend|r HoT on you or your healer + Mastery buff) or a |cffffd100Shale Spider|r (3s ranged |cffffd100Web Wrap|r stun + 5% stats!). Keep your pet on |cffffd100Passive|r and pull it back with |cffffd100Mend Pet|r when cleaved.
• |cffffd100[DR] Guaranteed Freezing Trap & Diminishing Returns:|r
  1. |cff00ccffDisorient / Trap DR:|r |cffffd100Scatter Shot|r (4s) and |cffffd100Freezing Trap|r (8s) share Disorient DR, so Scatter (4s) -> Trap (4s) -> |cffffd100Silencing Shot|r (3s, Silence DR) -> |cffffd100Web Wrap|r (3s, Stun DR) = **14+ seconds of guaranteed healer lockdown** (or raw-trap after Concussive Shot / Binding Shot for a full 8-second trap!).
• |cffffd100[DEFENSE] Cooldown Trading & Spell Dodging:|r
  1. |cff33ff66Root / Melee Escape:|r Hit |cffffd100Master's Call|r (pet removes all roots/snares + 4s immunity) or |cffffd100Disengage|r (Posthaste 60% sprint + 5% heal) behind a pillar.
  2. |cff33ff66Enemy Offensive CDs (Shadow Blades / Recklessness / Chaos Bolt):|r Pop |cffffd100Roar of Sacrifice|r (pet makes you or your healer **100% immune to critical strikes for 12s** — usable while stunned!) + |cffffd100Deterrence|r (2 charges in 5.4.8! Deflects all spells & attacks).
  3. |cff33ff66Feign Death Spell Cancel:|r Tap |cffffd100Feign Death|r at the end of enemy Polymorph, Fear, or Chaos Bolt casts to break their target and cancel the spell!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (BM HUNTER)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Bestial Wrath + Rapid Fire + Trinket + Gloves + Kill Command:
|cff66ccff#showtooltip Bestial Wrath|r
|cff66ccff/cast Bestial Wrath|r
|cff66ccff/cast Rapid Fire|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Kill Command|r

• 2. Focus / Mouseover Scatter Shot (Stops Current Cast):
|cff66ccff#showtooltip Scatter Shot|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Scatter Shot|r

• 3. Focus / Mouseover Silencing Shot Interrupt / CC:
|cff66ccff#showtooltip Silencing Shot|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Silencing Shot|r

• 4. Roar of Sacrifice Crit Immunity (Self / Mouseover):
|cff66ccff#showtooltip Roar of Sacrifice|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Roar of Sacrifice|r

• 5. Master's Call Freedom (Self / Mouseover):
|cff66ccff#showtooltip Master's Call|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Master's Call|r

• 6. Spirit Mend Self / Healer Off-Heal:
|cff66ccff#showtooltip Spirit Mend|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Spirit Mend|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (BEAST MASTERY PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Chain Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Necklace of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Chain Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Chain Armor|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Wristguards of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Chain Gauntlets|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Links of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Chain Leggings|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Sabatons of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Ring of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Ring of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Conquest)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Conquest|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Agi — Human pairs with Badge of Conquest)|r
• |cffffd100Ranged Weapon:|r |cffa335eePrideful Gladiator's Longbow|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Blastington's Scope)|r]=]
}

TG.TwinStarPvPGuides["HUNTER_Marksmanship"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (MARKSMANSHIP PVP — TIER 1 ARENA)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Agility > |cff00ccff3.00% Ranged Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > Crit > PvP Power > Haste > Mastery.
• |cff66ccffWhy Crit Dominates S15 Marksmanship:|r |cffffd100Chimera Shot|r, instant |cffffd100Aimed Shot|r (Master Marksman), and |cffffd100Kill Shot|r scale massively with Crit (+ Piercing Shots 30% bleed on crits) for lethal 2-GCD burst windows! |cff00ccff3.00% Hit & Expertise|r guarantees Scatter Shot, Freezing Trap, and Silencing Shot never miss or get dodged.
• |cffcc88ffRacial & Gear Notes:|r Draenei needs only |cff00ccff680 Hit|r (2.00%); Dwarf/Troll with matching weapon racial needs only |cff00ccff680 Expertise|r (2.00%). Human equips 2x Prideful DPS trinkets (Badge + Insignia); other races pair Medallion + Insignia/Badge for the |cff33ff66+2,600 PvP Power|r 2-set bonus.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeDelicate Primordial Ruby|r (+160 Agi)
• |cffffd100Yellow:|r |cffa335eeDeadly Vermilion Onyx|r (+80 Agi / +160 Crit)
• |cff4488ffBlue:|r |cffa335eeGlinting Imperial Amethyst|r (+80 Agi / +160 Hit) or |cffa335eeAssassination Imperial Amethyst|r (+80 Agi / +160 PvP Power)

• |cff66ccffEnchants & Scope:|r Ranged Weapon: |cffa335eeLord Blastington's Scope of Doom|r (+1,800 Agi proc). Shoulders: |cffa335eeGreater Tiger Claw Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeGreater Agility|r. Gloves: |cffa335eeSuperior Expertise|r. Legs: |cffa335eeShadowleather Leg Armor|r. Boots: |cffa335eeBlurred Speed|r (+140 Agi + Movement Speed).
• |cff00ff88Professions:|r |cff00ccffEngineering|r (Synapse Springs +1,920 Agi on-use burst + Nitro Boosts in BGs) + |cff00ccffBlacksmithing|r (2 extra sockets = +320 Agi) or |cff00ccffTailoring|r (Swordguard Embroidery +4,000 AP cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Posthaste|r (Disengage breaks all roots/snares + 60% sprint for 8s — mandatory for kiting melee & landing traps!).
• |cffffd100T2 (Lv.30):|r |cffffd100Binding Shot|r (3s/5s AoE tether stun — core setup tool in 3v3 & RBG!) or |cffffd100Wyvern Sting|r (6s ranged sleep in 2v2 / double CC chains).
• |cffffd100T3 (Lv.45):|r |cffffd100Iron Hawk|r (10% passive damage reduction — best for 3v3 & RBG!) or |cffffd100Exhilaration|r (30% self-heal in 2v2 / double DPS).
• |cffffd100T4 (Lv.60):|r |cffffd100Thrill of the Hunt|r (reduced Focus cost on Arcane Shot — fuels rapid Master Marksman instant Aimed Shot procs!).
• |cffffd100T5 (Lv.75):|r |cffffd100Blink Strikes|r (pet teleports 30 yards for instant Roar of Sacrifice / Master's Call / Web Wrap!) or |cffffd100Lynx Rush|r (heavy single-target bleed burst).
• |cffffd100T6 (Lv.90):|r |cffffd100Glaive Toss|r (low-Focus instant burst + 30% slow — best in 2v2/3v3) or |cffffd100Powershot|r (massive knockback + burst in RBG / Thug Cleave).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Chimera Shot|r (+2% max HP heal every 9s — huge sustain!), |cffa335eeGlyph of Deterrence|r (+20% damage reduction), |cffa335eeGlyph of Scatter Shot|r (+3 yard range) or |cffa335eeGlyph of Explosive Trap|r (knockback for RBG cliffs & Binding Shot stuns!).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100MM Hunter + Disc Priest / Resto Druid / Sub Rogue|r (lethal Scatter-Trap + instant Aimed Shot burst).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Jungle Cleave|r (Feral Druid / MM Hunter / Disc Priest — #1 S15 Hunter Comp!), |cffffd100PHP / Cupid Cleave|r (Ret Paladin / MM Hunter / Disc Priest), |cffffd100Thug Cleave|r (Sub Rogue / MM Hunter / Disc Priest or Resto Druid).
• |cffffd100|cffcc88ff[Rated BG]|r Base Defender & Teamfight Role:|r #1 Node Defender (Camouflage + Flare + pet prevents stealth caps) & long-range target-caller burst.]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, CHIMERA + AIMED SHOT BURST & ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Camouflage Gate Opener):|r
  1. Start in |cffffd100Camouflage|r (stealth) -> drop |cffffd100Flare|r on your healer vs. Rogues/Druids -> open with |cffffd100Aimed Shot|r (Careful Aim gives +75% Crit on targets above 80% HP!) -> |cffffd100Chimera Shot|r -> |cffffd100Serpent Sting|r.
  2. Weave pairs of |cffffd100Steady Shot|r (+15% Haste buff) and |cffffd100Arcane Shot|r (Thrill of the Hunt procs) until you hold **5 stacks of Ready, Set, Aim...** (makes your next |cffffd100Aimed Shot|r instant & free!) + 80+ Focus!
• |cffffd100[BURST & KILL WINDOW] Gladiator Double-Global Kill Sequence:|r
  1. CC enemy healer: |cffffd100Scatter Shot|r (4s disorient) -> drop |cffffd100Freezing Trap|r (8s trap) -> chain |cffffd100Silencing Shot|r (3s) + |cffffd100Web Wrap|r (Shale Spider 3s ranged pet stun).
  2. Pop |cffffd100Rapid Fire|r + |cffffd100Stampede|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  3. Unload |cffffd100Chimera Shot|r -> instant |cffffd100Aimed Shot (Fire!)|r -> |cffffd100Glaive Toss|r -> |cffffd100Arcane Shot|r dump -> execute below 20% HP with double |cffffd100Kill Shot|r!]=],
[4] = [=[|cffffd100TRAP CHAINS, DIMINISHING RETURNS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[DR] Long CC Chains & Diminishing Returns (#1 Gladiator MM Skill):|r
  1. |cff00ccffDisorient / Trap DR:|r |cffffd100Scatter Shot|r (4s) and |cffffd100Freezing Trap|r (8s) share Disorient DR, so chain Scatter (4s) -> Trap (4s) -> |cffffd100Silencing Shot|r (3s, Silence DR) -> |cffffd100Web Wrap|r (3s, Stun DR) -> partner CC (Cyclone / Fear) for **18+ seconds of unbroken healer lockdown**!
  2. |cff00ccffExplosive Trap + Binding Shot Stun Combo:|r Drop |cffffd100Binding Shot|r on enemy melee -> knock them out of the tether with |cffffd100Explosive Trap|r (glyphed) for an instant 3s AoE stun to peel your healer or set up kills!
• |cffffd100[PURGE] Tranquilizing Shot & Feign Death Tricks:|r
  1. Spam |cffffd100Tranquilizing Shot|r to strip enemy |cffffd100Hand of Freedom|r, |cffffd100Power Word: Shield|r, |cffffd100Nature's Swiftness|r, and |cffffd100Ice Barrier|r right before bursting!
  2. Tap |cffffd100Feign Death|r at the end of enemy Polymorph, Fear, or Chaos Bolt casts to break their target and cancel the spell!
• |cffffd100[DEFENSE] Cooldown Rotation Against Swaps:|r
  1. |cff33ff66Enemy Offensive CDs (Shadow Blades / Recklessness / Deep Freeze):|r Pop |cffffd100Roar of Sacrifice|r (pet makes you or your healer **100% immune to critical strikes for 12s** — usable while stunned!) + |cffffd100Deterrence|r (2 charges in 5.4.8! Deflects all spells & attacks).
  2. |cff33ff66Melee Train Escape:|r Hit |cffffd100Master's Call|r (freedom) + |cffffd100Disengage|r (Posthaste 60% sprint) -> drop |cffffd100Ice Trap|r + |cffffd100Snake Trap|r at pillar corners!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (MM HUNTER)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Rapid Fire + Trinket + Gloves + Chimera Shot:
|cff66ccff#showtooltip Rapid Fire|r
|cff66ccff/cast Rapid Fire|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Chimera Shot|r

• 2. Focus / Mouseover Scatter Shot (Stops Current Cast):
|cff66ccff#showtooltip Scatter Shot|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Scatter Shot|r

• 3. Focus / Mouseover Silencing Shot Interrupt / CC:
|cff66ccff#showtooltip Silencing Shot|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Silencing Shot|r

• 4. Roar of Sacrifice Crit Immunity (Self / Mouseover):
|cff66ccff#showtooltip Roar of Sacrifice|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Roar of Sacrifice|r

• 5. Master's Call Freedom (Self / Mouseover):
|cff66ccff#showtooltip Master's Call|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Master's Call|r

• 6. Feign Death Spell-Cancel:
|cff66ccff#showtooltip Feign Death|r
|cff66ccff/stopcasting|r
|cff66ccff/cast Feign Death|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (MARKSMANSHIP PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Chain Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Necklace of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Chain Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Chain Armor|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Wristguards of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Chain Gauntlets|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Links of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Chain Leggings|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Sabatons of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Ring of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Ring of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Conquest)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Conquest|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Agi — Human pairs with Badge of Conquest)|r
• |cffffd100Ranged Weapon:|r |cffa335eePrideful Gladiator's Longbow|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Blastington's Scope)|r]=]
}

TG.TwinStarPvPGuides["HUNTER_Survival"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (SURVIVAL PVP — 2V2 & RBG KING)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Agility > |cff00ccff3.00% Ranged Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > Crit > PvP Power > Mastery > Haste.
• |cff66ccffWhy Crit + Mastery Dominate S15 Survival:|r |cffffd100Explosive Shot|r (triple Lock and Load procs), |cffffd100Black Arrow|r, and |cffffd100Serpent Spread|r deal pure Elemental/Shadow damage (ignoring 100% of enemy plate armor!) and scale massively with Crit + Mastery! |cff00ccff3.00% Hit & Expertise|r guarantees Scatter Shot, Freezing Trap, and Wyvern Sting never miss.
• |cffcc88ffRacial & Gear Notes:|r Draenei needs only |cff00ccff680 Hit|r (2.00%); Dwarf/Troll with matching weapon racial needs only |cff00ccff680 Expertise|r (2.00%). Human equips 2x Prideful DPS trinkets (Badge + Insignia); other races pair Medallion + Insignia/Badge for the |cff33ff66+2,600 PvP Power|r 2-set bonus.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeDelicate Primordial Ruby|r (+160 Agi)
• |cffffd100Yellow:|r |cffa335eeDeadly Vermilion Onyx|r (+80 Agi / +160 Crit)
• |cff4488ffBlue:|r |cffa335eeGlinting Imperial Amethyst|r (+80 Agi / +160 Hit) or |cffa335eeAssassination Imperial Amethyst|r (+80 Agi / +160 PvP Power)

• |cff66ccffEnchants & Scope:|r Ranged Weapon: |cffa335eeLord Blastington's Scope of Doom|r (+1,800 Agi proc). Shoulders: |cffa335eeGreater Tiger Claw Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeGreater Agility|r. Gloves: |cffa335eeSuperior Expertise|r. Legs: |cffa335eeShadowleather Leg Armor|r. Boots: |cffa335eeBlurred Speed|r (+140 Agi + Movement Speed).
• |cff00ff88Professions:|r |cff00ccffEngineering|r (Synapse Springs +1,920 Agi on-use burst + Nitro Boosts in BGs) + |cff00ccffBlacksmithing|r (2 extra sockets = +320 Agi) or |cff00ccffTailoring|r (Swordguard Embroidery +4,000 AP cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Posthaste|r (Disengage breaks all roots/snares + 60% sprint for 8s — mandatory for kiting melee & landing traps!).
• |cffffd100T2 (Lv.30):|r |cffffd100Wyvern Sting|r (6s ranged sleep on 45s CD — gives Survival a second instant CC on top of 24s traps!) or |cffffd100Binding Shot|r (AoE tether stun in RBGs).
• |cffffd100T3 (Lv.45):|r |cffffd100Iron Hawk|r (10% passive damage reduction — best for 3v3 & RBG!) or |cffffd100Exhilaration|r (30% self-heal in 2v2 / double DPS).
• |cffffd100T4 (Lv.60):|r |cffffd100Thrill of the Hunt|r (cheap Arcane Shot / Multi-Shot spam — spreads Serpent Sting across entire RBG teams!).
• |cffffd100T5 (Lv.75):|r |cffffd100Blink Strikes|r (pet teleports 30 yards for instant Roar of Sacrifice / Master's Call / Web Wrap!).
• |cffffd100T6 (Lv.90):|r |cffffd100Glaive Toss|r (low-Focus instant burst + 30% slow — triggers Lock and Load on AoE!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Deterrence|r (+20% damage reduction), |cffa335eeGlyph of Liberation|r (Disengage heals 5% max HP — huge sustain in 2v2!), |cffa335eeGlyph of Explosive Trap|r (knockback for RBG cliffs & Binding Shot stuns!) or |cffa335eeGlyph of Solace|r (Freezing Trap removes DoTs on target!).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r King of 2v2:|r |cffffd100Survival Hunter + Resto Druid / Disc Priest|r (#1 2v2 comp in MoP 5.4.8 thanks to 24-second Trap CDR + Entrapment!).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Thug Cleave|r (Sub Rogue / Survival Hunter / Disc Priest), |cffffd100Jungle Cleave|r (Feral Druid / Survival Hunter / Disc Priest), |cffffd100Shadowcleave / PHP|r.
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight & Base Role:|r Premier AoE Rot DPS (|cffffd100Multi-Shot + Serpent Spread|r) & #1 Node Defender (Camouflage + Flare + 24s Trap Mastery!).]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, LOCK AND LOAD BURST & ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Camouflage Gate Opener):|r
  1. Start in |cffffd100Camouflage|r (stealth) -> drop |cffffd100Flare|r on your healer vs. Rogues/Druids -> apply |cffffd100Hunter's Mark|r + |cffffd100Explosive Shot|r + |cffffd100Serpent Sting|r + |cffffd100Black Arrow|r!
  2. |cff00ccffShared Cooldown Rule:|r |cffffd100Black Arrow|r shares its 24s cooldown with |cffffd100Explosive Trap|r — use Black Arrow on your kill target whenever the enemy healer is already trapped or you don't need an Explosive Trap knockback!
• |cffffd100[BURST & KILL WINDOW] Gladiator Lock & Load Sequence:|r
  1. CC enemy healer: |cffffd100Scatter Shot|r (4s disorient) -> drop |cffffd100Freezing Trap|r (8s trap) -> chain |cffffd100Wyvern Sting|r (6s sleep) -> |cffffd100Silencing Shot|r (3s)!
  2. Pop |cffffd100Rapid Fire|r + |cffffd100Stampede|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  3. Unload triple |cffffd100Explosive Shot|r (Lock and Load procs — weave 1 |cffffd100Arcane Shot|r or |cffffd100Glaive Toss|r between Explosive Shots so you NEVER clip the 2s Explosive Shot ticks!) -> execute below 20% HP with double |cffffd100Kill Shot|r!
• |cffffd100[RBG] Teamfight AoE Pressure:|r Spam |cffffd100Multi-Shot|r (applies Serpent Sting to every enemy via Serpent Spread) + drop |cffffd100Ice Trap|r into stacked melee to trigger non-stop Lock and Load procs!]=],
[4] = [=[|cffffd100ENTRAPMENT PEELS, DIMINISHING RETURNS & SURVIVAL|r

• |cffffd100[DR] 24-Second Trap + Wyvern Sting Lockout (#1 Gladiator Survival Skill):|r Resourcefulness lowers ALL Trap cooldowns to **24 seconds**, allowing you to trap the enemy healer on every Diminishing Return reset:
  1. |cff00ccffDisorient / Trap DR:|r |cffffd100Scatter Shot|r (4s) -> |cffffd100Freezing Trap|r (4s after Scatter, or full 8s if raw-trapped!) -> |cffffd100Wyvern Sting|r (6s sleep — separate Sleep/Incap DR!) -> |cffffd100Silencing Shot|r (3s, Silence DR) = **17–21 seconds of solo healer lockdown**!
• |cffffd100[CONTROL] Entrapment Melee Shutdown:|r Dropping |cffffd100Ice Trap|r or |cffffd100Snake Trap|r at a pillar choke roots ALL nearby melee for **4 seconds** (through Hand of Freedom if timed right!) — completely shutting down TSG / Kitty Cleave trains!
• |cffffd100[DEFENSE] Cooldown Trading & Spell Dodging:|r
  1. |cff33ff66Enemy Offensive CDs (Shadow Blades / Recklessness / Deep Freeze):|r Pop |cffffd100Roar of Sacrifice|r (pet makes you or your healer **100% immune to critical strikes for 12s** — usable while stunned!) + |cffffd100Deterrence|r (2 charges in 5.4.8! Deflects all spells & attacks).
  2. |cff33ff66Melee Train Escape:|r Hit |cffffd100Master's Call|r (freedom) + |cffffd100Disengage|r (Posthaste 60% sprint + 5% HP heal via Glyph of Liberation!).
  3. |cff33ff66Feign Death & Purge:|r Tap |cffffd100Feign Death|r mid-cast to cancel incoming Polymorph, Fear, or Chaos Bolt, and spam |cffffd100Tranquilizing Shot|r to strip enemy Hand of Freedom & shields!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (SURVIVAL HUNTER)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Rapid Fire + Trinket + Gloves + Explosive Shot:
|cff66ccff#showtooltip Rapid Fire|r
|cff66ccff/cast Rapid Fire|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Explosive Shot|r

• 2. Focus / Mouseover Scatter Shot (Stops Current Cast):
|cff66ccff#showtooltip Scatter Shot|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Scatter Shot|r

• 3. Focus / Mouseover Wyvern Sting Sleep (Second Healer CC):
|cff66ccff#showtooltip Wyvern Sting|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Wyvern Sting|r

• 4. Focus / Mouseover Silencing Shot Interrupt / CC:
|cff66ccff#showtooltip Silencing Shot|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Silencing Shot|r

• 5. Roar of Sacrifice Crit Immunity (Self / Mouseover):
|cff66ccff#showtooltip Roar of Sacrifice|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Roar of Sacrifice|r

• 6. Master's Call Freedom (Self / Mouseover):
|cff66ccff#showtooltip Master's Call|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Master's Call|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (SURVIVAL PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Chain Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Necklace of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Chain Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Chain Armor|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Wristguards of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Chain Gauntlets|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Links of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Chain Leggings|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Sabatons of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Ring of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Ring of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Conquest)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Conquest|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Agi — Human pairs with Badge of Conquest)|r
• |cffffd100Ranged Weapon:|r |cffa335eePrideful Gladiator's Longbow|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Blastington's Scope)|r]=]
}

TG.TwinStarPvPGuides["MAGE_Arcane"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (ARCANE PVP — ARENA & RBG)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > |cff00ccff6.00% Spell Hit (2,040)|r > PvP Power > Mastery > Haste > Crit.
• |cff66ccffWhy Mastery Dominates S15 Arcane:|r |cff00ccffMastery (Mana Adept)|r increases all spell damage by up to +45% based on your current unspent Mana — pairing with 4-stack Arcane Charges and |cffffd100Alter Time|r for devastating 2-GCD Arcane Missiles + Arcane Barrage bursts! |cff00ccff6.00% Spell Hit (2,040)|r guarantees zero misses on Polymorph, Counterspell, Deep Freeze, and Ring of Frost (Draenei needs 1,700 Hit).

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeBrilliant Primordial Ruby|r (+160 Int)
• |cffffd100Yellow:|r |cffa335eeArtful Vermilion Onyx|r (+80 Int / +160 Mastery)
• |cff4488ffBlue:|r |cffa335eeVeiled Imperial Amethyst|r (+80 Int / +160 Hit) or |cffa335eeMysterious Imperial Amethyst|r (+80 Int / +160 PvP Power)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int proc — snapshot with Alter Time!). Off-Hand: |cffa335eeMajor Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Intellect|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeGreater Cerulean Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffTailoring|r (Lightweave Embroidery +2,000 Int cloak proc for Alter Time snapshotting) + |cff00ccffEngineering|r (Synapse Springs +1,920 Int on-use + Nitro Boosts in BGs) or |cff00ccffBlacksmithing|r (2 extra sockets = +320 Int).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Presence of Mind|r (instant Polymorph CC setup or instant 4-stack Arcane Blast during Deep Freeze — mandatory!).
• |cffffd100T2 (Lv.30):|r |cffffd100Temporal Shield|r (4s 15% damage reduction + heals back 100% of damage taken over 6s — usable while stunned! Best defensive talent in MoP 5.4.8).
• |cffffd100T3 (Lv.45):|r |cffffd100Ring of Frost|r (10s AoE freeze after Deep Freeze / partner stun) or |cffffd100Frostjaw|r (4s root + silence on enemy healer).
• |cffffd100T4 (Lv.60):|r |cffffd100Greater Invisibility|r (90% damage reduction for 3s + removes 2 DoTs + drops combat — mandatory vs. caster cleaves & swaps) or |cffffd100Cold Snap|r (resets Ice Block & Frost Nova).
• |cffffd100T5 (Lv.75):|r |cffffd100Nether Tempest|r (multi-DoT cleave pressure across all 3 targets — procs non-stop Arcane Missiles!) or |cffffd100Living Bomb|r.
• |cffffd100T6 (Lv.90):|r |cffffd100Incanter's Ward|r (+30% Spell Power when shield breaks + instant Mana restore — huge synergy with Arcane Mastery!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Polymorph|r (removes all DoTs from Polymorph target — mandatory!), |cffa335eeGlyph of Spellsteal|r (heals 5% max HP per dispelled buff — huge sustain!), |cffa335eeGlyph of Armors|r (cuts Frost Armor cast time to 1.5s for fast swaps vs. melee).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Arcane Mage + Sub Rogue / Disc Priest / Resto Druid|r (instant PoM Sheep + Alter Time 100-to-0 bursts).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Godcomp|r (Arcane Mage / Shadow Priest / Resto Druid), |cffffd100RMD|r (Sub Rogue / Arcane Mage / Resto Druid), |cffffd100MLD|r (Arcane Mage / Affliction Lock / Resto Druid).
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight & Base Role:|r High-burst single-target turret (hidden behind teamfights with 4 Arcane Charges) & elite 1v1 Base Defender.]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, ALTER TIME SNAPSHOT & KILL ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (4-Charge & Proc Prep):|r
  1. Start in |cffffd100Invisibility|r -> apply |cffffd100Nether Tempest|r on all 3 targets (generates rapid |cffffd100Arcane Missiles!|r procs!) -> cast |cffffd100Arcane Blast|r x4 to reach **4 Arcane Charges** + **2 stacks of Arcane Missiles!** while keeping Mana at 90–100%.
  2. Use |cffffd100Slow|r (50% snare + 25% cast-time slow) on enemy melee and |cffffd100Spellsteal|r enemy Freedom/Shields.
• |cffffd100[BURST & KILL WINDOW] Gladiator Alter Time Double-Dump:|r
  1. Lock enemy healer with |cffffd100Presence of Mind + Polymorph|r (instant!) -> chain |cffffd100Ring of Frost|r or |cffffd100Counterspell|r (4s silence).
  2. Stun kill target with |cffffd100Deep Freeze|r (5s stun — requires target to be frozen by Frost Nova / Cone of Cold!).
  3. Pop |cffffd100Arcane Power|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r -> immediately hit |cffffd100Alter Time|r (snapshots 100% Mana, 4 Arcane Charges, 2 Arcane Missiles procs & all trinket buffs!).
  4. Fire |cffffd100Arcane Missiles|r -> |cffffd100Arcane Missiles|r -> |cffffd100Arcane Barrage|r -> press |cffffd100Alter Time|r back -> repeat |cffffd100Arcane Missiles|r x2 -> |cffffd100Arcane Barrage|r for massive unhealable burst!]=],
[4] = [=[|cffffd100POLYMORPH CHAINS, DIMINISHING RETURNS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[DR] Two-School Fake-Casting & Diminishing Returns (#1 Gladiator Mage Skill):|r Arcane Mage splits damage/CC (|cff00ccffArcane|r) and freezes/walls (|cff00ccffFrost|r) — getting interrupted on |cffffd100Polymorph|r or |cffffd100Arcane Blast|r still leaves |cffffd100Deep Freeze|r, |cffffd100Ring of Frost|r, |cffffd100Frost Nova|r, and |cffffd100Ice Block|r 100% open!
  1. |cff00ccffIncap / Polymorph DR:|r Land |cffffd100Polymorph|r (8s -> 4s -> 2s -> Immune for 18s) -> drop |cffffd100Ring of Frost|r (10s, separate Freeze/Root DR!) under the healer at 1.5s remaining -> follow with |cffffd100Counterspell|r (4s, Silence DR) = **22+ seconds of solo healer shutdown**!
  2. |cff00ccffSpellsteal Purge Mastery:|r Spam |cffffd100Spellsteal|r to strip enemy |cffffd100Hand of Freedom|r, |cffffd100Power Word: Shield|r, |cffffd100Nature's Swiftness|r, and |cffffd100Dark Soul|r (heals you for 5% max HP per buff stolen with Glyph of Spellsteal!).
• |cffffd100[DEFENSE] Cooldown Rotation Against Swaps & Melee Trains:|r
  1. |cff33ff66Vs. Melee Trains (TSG / Turbo / Kitty):|r Swap to |cffffd100Frost Armor|r (passive 30% slow on attackers + extra Haste), kite with |cffffd100Frost Nova|r + |cffffd100Cone of Cold|r + |cffffd100Slow|r, and save |cffffd100Blink|r strictly to break stuns (Storm Bolt / Kidney Shot) or escape Smoke Bomb!
  2. |cff33ff66Incoming Burst Swap:|r Pre-pop |cffffd100Temporal Shield|r + |cffffd100Incanter's Ward|r (absorbs damage, boosts Spell Power by +30%, and heals back 100% of damage taken!).
  3. |cff33ff66Emergency Escape:|r Use |cffffd100Greater Invisibility|r (90% DR for 3s + strips 2 DoTs) or |cffffd100Ice Block|r when your healer is locked in full CC!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (ARCANE MAGE)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Arcane Power + On-Use Trinket + Gloves:
|cff66ccff#showtooltip Arcane Power|r
|cff66ccff/cast Arcane Power|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r

• 2. Instant Presence of Mind + Focus / Mouseover Polymorph:
|cff66ccff#showtooltip Polymorph|r
|cff66ccff/stopcasting|r
|cff66ccff/cast Presence of Mind|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Polymorph|r

• 3. Focus / Mouseover Counterspell Interrupt / Silence (Stops Cast):
|cff66ccff#showtooltip Counterspell|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Counterspell|r

• 4. Focus / Mouseover Deep Freeze Stun:
|cff66ccff#showtooltip Deep Freeze|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Deep Freeze|r

• 5. Emergency Ice Block + Cancelaura Toggle:
|cff66ccff#showtooltip Ice Block|r
|cff66ccff/stopcasting|r
|cff66ccff/cancelaura Ice Block|r
|cff66ccff/cast Ice Block|r

• 6. Focus / Mouseover Spellsteal Purge:
|cff66ccff#showtooltip Spellsteal|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Spellsteal|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (ARCANE PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Silk Cowl|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Pendant of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Silk Amice|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Silk Robe|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Cuffs of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Silk Handguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Cord of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Silk Trousers|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Treads of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Band of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Band of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Dominance)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Dominance|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Int — Human pairs with Badge of Dominance)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Spellblade|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Jade Spirit)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Endgame|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Major Intellect)|r]=]
}

TG.TwinStarPvPGuides["MAGE_Fire"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (FIRE PVP — ARENA & RBG)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > |cff00ccff6.00% Spell Hit (2,040)|r > Crit > PvP Power > |cff00ccffHaste (3,056 Breakpoint)|r > Mastery.
• |cff66ccffWhy Crit Dominates S15 Fire:|r Critical Mass multiplies your Crit chance by 1.3x — high Crit generates rapid |cffffd100Heating Up|r -> |cffffd100Pyroblast!|r instant procs and massive |cffffd100Ignite|r ticks for lethal |cffffd100Combustion|r bursts! |cff00ccff6.00% Spell Hit (2,040)|r guarantees zero misses on Polymorph, Dragon's Breath, Deep Freeze, and Counterspell (Draenei needs 1,700 Hit), while |cff00ccff3,056 Haste|r adds an extra tick to Combustion & Living Bomb.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eePotent Vermilion Onyx|r (+80 Int / +160 Crit)
• |cffffd100Yellow:|r |cffa335eeSmooth Sun's Radiance|r (+320 Crit)
• |cff4488ffBlue:|r |cffa335eeVeiled Imperial Amethyst|r (+80 Int / +160 Hit) or |cffa335eePiercing Wild Jade|r (+160 Crit / +160 Hit) or |cffa335eeRadiant Wild Jade|r (+160 PvP Power / +160 Crit)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int proc — snapshot with Alter Time!). Off-Hand: |cffa335eeMajor Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeGreater Cerulean Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffTailoring|r (Lightweave Embroidery +2,000 Int cloak proc for Combustion snapshotting) + |cff00ccffEngineering|r (Synapse Springs +1,920 Int on-use + Nitro Boosts in BGs) or |cff00ccffBlacksmithing|r (2 extra sockets = +320 Crit / Int).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Presence of Mind|r (instant Pyroblast during burst or instant Polymorph CC setup — mandatory!).
• |cffffd100T2 (Lv.30):|r |cffffd100Temporal Shield|r (4s 15% damage reduction + heals back 100% of damage taken over 6s — usable while stunned!).
• |cffffd100T3 (Lv.45):|r |cffffd100Ring of Frost|r (10s AoE freeze after Dragon's Breath / Deep Freeze) or |cffffd100Frostjaw|r (4s root + silence on enemy healer).
• |cffffd100T4 (Lv.60):|r |cffffd100Greater Invisibility|r (90% damage reduction for 3s + removes 2 DoTs + drops combat — best vs. caster cleaves) or |cffffd100Cauterize|r (cheat-death passive vs. double melee / RBG zergs).
• |cffffd100T5 (Lv.75):|r |cffffd100Living Bomb|r (single-target/3-target DoT pressure + explosion — best for 2v2/3v3) or |cffffd100Nether Tempest|r (RBG AoE rot).
• |cffffd100T6 (Lv.90):|r |cffffd100Incanter's Ward|r (+30% Spell Power when shield breaks — massive Ignite + Combustion multiplier!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Polymorph|r (removes all DoTs from Polymorph target — mandatory so Ignite doesn't break Sheep!), |cffa335eeGlyph of Combustion|r (+100% Combustion duration & damage on 1.5m CD), |cffa335eeGlyph of Spellsteal|r (heals 5% max HP per dispelled buff).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Fire Mage + Sub Rogue / Disc Priest / Resto Druid|r (Dragon's Breath + Deep Freeze 4x Pyroblast 100-to-0 bursts!).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Spicy Chicken|r (Fire Mage / Balance Druid / Holy Paladin — #1 S15 Fire Comp!), |cffffd100RMD|r (Sub Rogue / Fire Mage / Resto Druid), |cffffd100FMP|r (Fire Mage / Feral Druid / Disc Priest).
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight Role:|r Mobile AoE Ignite Spreader (|cffffd100Inferno Blast|r spreads massive Pyroblast + Combustion Ignites across entire enemy clumps!).]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, 4X PYROBLAST ALTER TIME & COMBUSTION|r

• |cffffd100[OPENER] First 10 Seconds (Double-Pyro Banking):|r
  1. Start in |cffffd100Invisibility|r -> apply |cffffd100Living Bomb|r on 3 targets -> cast |cffffd100Scorch|r (castable while moving!) until you hold BOTH |cffffd100Pyroblast! (Hot Streak)|r AND |cffffd100Heating Up|r at the same time!
  2. Never waste your double-proc on a healer with trinket/cooldowns up — wait for your Deep Freeze kill window!
• |cffffd100[BURST & KILL WINDOW] Gladiator 4x Pyroblast + Combustion Sequence:|r
  1. CC enemy healer: Blink -> |cffffd100Dragon's Breath|r (4s disorient) -> free-cast |cffffd100Polymorph|r -> chain |cffffd100Ring of Frost|r or |cffffd100Counterspell|r.
  2. Freeze kill target with |cffffd100Frost Nova|r -> stun with |cffffd100Deep Freeze|r (5s stun — guarantees 100% Crit via Shatter!).
  3. Pop |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r -> hit |cffffd100Alter Time|r (locks in Hot Streak + Heating Up + trinket buffs!).
  4. Fire instant |cffffd100Pyroblast!|r -> |cffffd100Inferno Blast|r (guaranteed crit -> instant 2nd Pyroblast!) -> |cffffd100Pyroblast!|r -> press |cffffd100Alter Time|r back -> fire 3rd |cffffd100Pyroblast!|r -> |cffffd100Presence of Mind + Pyroblast|r (4th Pyro!) -> slam |cffffd100Combustion|r (stuns target for 3s + spreads massive Ignite via Inferno Blast!).]=],
[4] = [=[|cffffd100DRAGON'S BREATH CC, DIMINISHING RETURNS & SURVIVAL|r

• |cffffd100[DR] Three-School Fake-Casting & Diminishing Returns (#1 Gladiator Fire Skill):|r Fire Mage splits **three separate spell schools**: |cff00ccffFire|r (Scorch/Pyroblast/Dragon's Breath), |cff00ccffArcane|r (Polymorph/Spellsteal), and |cff00ccffFrost|r (Deep Freeze/Ring of Frost/Ice Block). Getting kicked on Scorch leaves BOTH Polymorph AND Deep Freeze 100% open!
  1. |cff00ccffDisorient / Incap DR:|r |cffffd100Dragon's Breath|r (4s disorient) is on its own Disorient DR — separate from |cffffd100Polymorph|r (8s -> 4s -> 2s, Incap DR) and |cffffd100Ring of Frost|r (10s, Root/Freeze DR)! Chain Dragon's Breath (4s) -> Polymorph (8s) -> Ring of Frost (10s) -> Counterspell (4s) for **26 seconds of solo healer shutdown**!
• |cffffd100[DEFENSE] Cooldown Rotation & Mobile Scorch Kiting:|r
  1. |cff33ff66Melee Trains (TSG / Turbo / Kitty):|r Swap to |cffffd100Frost Armor|r (30% attacker slow), kite endlessly using mobile |cffffd100Scorch|r + |cffffd100Blazing Speed|r (+150% sprint breaking all snares!) + |cffffd100Frost Nova|r, and save |cffffd100Blink|r strictly to break stuns (Storm Bolt / Kidney Shot)!
  2. |cff33ff66Incoming Burst Swap:|r Pre-pop |cffffd100Temporal Shield|r + |cffffd100Incanter's Ward|r (absorbs damage, boosts Spell Power by +30% for counter-Combustion, and heals back 100% of damage taken!).
  3. |cff33ff66Emergency Escape:|r Use |cffffd100Greater Invisibility|r (90% DR + drops 2 DoTs) or |cffffd100Ice Block|r, and spam |cffffd100Spellsteal|r on enemy Freedom/Shields to heal 5% max HP per steal!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (FIRE MAGE)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Trinket + Gloves + Alter Time Burst Prep:
|cff66ccff#showtooltip Alter Time|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Alter Time|r

• 2. Instant Presence of Mind + Pyroblast (4th Pyro Finisher):
|cff66ccff#showtooltip Presence of Mind|r
|cff66ccff/cast Presence of Mind|r
|cff66ccff/cast Pyroblast|r

• 3. Focus / Mouseover Polymorph (Stops Current Cast):
|cff66ccff#showtooltip Polymorph|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Polymorph|r

• 4. Focus / Mouseover Counterspell Interrupt / Silence:
|cff66ccff#showtooltip Counterspell|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Counterspell|r

• 5. Focus / Mouseover Deep Freeze Stun:
|cff66ccff#showtooltip Deep Freeze|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Deep Freeze|r

• 6. Emergency Ice Block + Cancelaura Toggle:
|cff66ccff#showtooltip Ice Block|r
|cff66ccff/stopcasting|r
|cff66ccff/cancelaura Ice Block|r
|cff66ccff/cast Ice Block|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (FIRE PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Silk Cowl|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Pendant of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Silk Amice|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Silk Robe|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Cuffs of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Silk Handguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Cord of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Silk Trousers|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Treads of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Band of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Band of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Dominance)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Dominance|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Int — Human pairs with Badge of Dominance)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Spellblade|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Jade Spirit)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Endgame|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Major Intellect)|r]=]
}

TG.TwinStarPvPGuides["MAGE_Frost"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (FROST PVP — S15 TIER 1 KING)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > |cff00ccff6.00% Spell Hit (2,040)|r > PvP Power > Haste > Mastery > Crit (up to 24% Shatter Soft Cap).
• |cff66ccffWhy Haste + Mastery Dominate S15 Frost:|r |cff00ccffShatter|r multiplies Crit chance by 2x + 50% on frozen targets — so ~24% unbuffed Crit already gives **98–100% Crit** inside Deep Freeze / Frost Nova! Stack |cff00ccffHaste|r for rapid Polymorphs & Frostbolts, and |cff00ccffMastery (Icicles)|r for lethal 5-Icicle + Frostbolt + Ice Lance bursts! |cff00ccff6.00% Spell Hit (2,040)|r guarantees zero misses on Polymorph, Deep Freeze, and Ring of Frost (Draenei needs 1,700 Hit).

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeBrilliant Primordial Ruby|r (+160 Int)
• |cffffd100Yellow:|r |cffa335eeReckless Vermilion Onyx|r (+80 Int / +160 Haste) or |cffa335eeArtful Vermilion Onyx|r (+80 Int / +160 Mastery)
• |cff4488ffBlue:|r |cffa335eeVeiled Imperial Amethyst|r (+80 Int / +160 Hit) or |cffa335eeMysterious Imperial Amethyst|r (+80 Int / +160 PvP Power)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int proc — snapshot with Alter Time!). Off-Hand: |cffa335eeMajor Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Intellect|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeGreater Haste|r. Legs: |cffa335eeGreater Cerulean Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffTailoring|r (Lightweave Embroidery +2,000 Int cloak proc for Alter Time snapshotting) + |cff00ccffEngineering|r (Synapse Springs +1,920 Int on-use + Nitro Boosts in BGs) or |cff00ccffBlacksmithing|r (2 extra sockets = +320 Int).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Presence of Mind|r (instant Polymorph CC setup or instant Frostbolt during Deep Freeze — mandatory!).
• |cffffd100T2 (Lv.30):|r |cffffd100Temporal Shield|r (4s 15% damage reduction + heals back 100% of damage taken over 6s — usable while stunned! Best defensive talent in MoP 5.4.8).
• |cffffd100T3 (Lv.45):|r |cffffd100Ring of Frost|r (10s AoE freeze after Deep Freeze / Kidney Shot) or |cffffd100Frostjaw|r (4s root + silence on enemy healer).
• |cffffd100T4 (Lv.60):|r |cffffd100Cold Snap|r (resets Ice Block + Frost Nova + heals 30% HP — best vs. melee cleaves!) or |cffffd100Greater Invisibility|r (90% DR + removes 2 DoTs vs. caster cleaves).
• |cffffd100T5 (Lv.75):|r |cffffd100Nether Tempest|r (multi-DoT Brain Freeze proc generator across all 3 targets) or |cffffd100Living Bomb|r (single-target burst).
• |cffffd100T6 (Lv.90):|r |cffffd100Incanter's Ward|r (+30% Spell Power when shield breaks — massive Shatter multiplier!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Polymorph|r (removes all DoTs from Polymorph target — mandatory!), |cffa335eeGlyph of Spellsteal|r (heals 5% max HP per dispelled buff — huge sustain!), |cffa335eeGlyph of Ice Lance|r (splits Ice Lance onto 2nd target for cleave) or |cffa335eeGlyph of Armors|r (fast Frost Armor swap).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Frost Mage + Sub Rogue / Disc Priest / Resto Druid|r (unstoppable Shatter + Polymorph control).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Godcomp|r (Frost Mage / Shadow Priest / Resto Druid — #1 S15 Comp!), |cffffd100RMD|r (Sub Rogue / Frost Mage / Resto Druid), |cffffd100WMD|r (Arms Warrior / Frost Mage / Resto Druid).
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight & Base Role:|r Premier Teamfight Controller (Ring of Frost + Frozen Orb + Deep Freeze healer swaps) & elite 1v1 Base Defender.]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, 5-ICICLE ALTER TIME SHATTER & ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Icicle & Proc Farming):|r
  1. Start in |cffffd100Invisibility|r -> apply |cffffd100Nether Tempest|r on all 3 targets -> cast |cffffd100Frostbolt|r until you store **5 Icicles** + hold BOTH |cffffd100Brain Freeze|r (instant Frostfire Bolt) AND |cffffd100Fingers of Frost|r (2 charges)!
  2. Never waste your double-procs into enemy defensives — wait for Deep Freeze + healer CC!
• |cffffd100[BURST & KILL WINDOW] Gladiator Deep Freeze + Alter Time Shatter:|r
  1. Lock enemy healer with |cffffd100Presence of Mind + Polymorph|r (instant!) -> chain |cffffd100Ring of Frost|r -> |cffffd100Counterspell|r (4s silence).
  2. Freeze kill target with |cffffd100Water Elemental Freeze|r -> stun with |cffffd100Deep Freeze|r (5s stun — 100% Crit Shatter window!).
  3. Pop |cffffd100Icy Veins|r + |cffffd100Frozen Orb|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r -> hit |cffffd100Alter Time|r (snapshots 5 Icicles + Brain Freeze + FoF charges + Icy Veins!).
  4. Unload |cffffd100Frostbolt + instant Frostfire Bolt + Ice Lance|r (fires all 5 Icicles!) -> press |cffffd100Alter Time|r back -> repeat |cffffd100Frostbolt + instant Frostfire Bolt + Ice Lance x2|r for devastating 100-to-0 burst!]=],
[4] = [=[|cffffd100PET FREEZE, CONTROL CHAINS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100Water Elemental Control (Key Gladiator Skill):|r Bind |cffffd100Water Elemental Freeze|r to an easy hotkey! Use it to root melee behind pillars, trigger instant |cffffd100Deep Freeze|r without spending a GCD on Frost Nova, or lock enemies inside |cffffd100Ring of Frost|r.
• |cffffd100Two-School Fake-Casting:|r Frost Mage splits damage/CC (Frost) and Polymorph (Arcane) — if kicked on |cffffd100Polymorph|r, immediately cast |cffffd100Deep Freeze|r or |cffffd100Frostbolt|r; if kicked on Frost, cast |cffffd100Polymorph|r or |cffffd100Ring of Frost|r!
• |cffffd100Defensive Cooldown Rotation:|r
  1. Against Warrior/DK/Rogue trains: swap to |cffffd100Frost Armor|r (30% attacker slow), keep |cffffd100Cone of Cold|r + |cffffd100Frost Nova|r rotating, and use |cffffd100Blink|r ONLY to break stuns (Storm Bolt / Kidney Shot) or escape Smoke Bomb.
  2. Pre-pop |cffffd100Temporal Shield|r + |cffffd100Incanter's Ward|r on incoming swaps to heal back 100% of damage while gaining +30% Spell Power.
  3. Use |cffffd100Ice Block|r -> |cffffd100Cold Snap|r -> 2nd |cffffd100Ice Block|r only when your healer is locked in full CC and you have no Temporal Shield left.]=],
[5] = [=[|cffffd100ARENA & RBG MACROS (FROST MAGE)|r

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Icy Veins + Frozen Orb + Trinket + Gloves:
|cff66ccff#showtooltip Icy Veins|r
|cff66ccff/cast Icy Veins|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Frozen Orb|r

• 2. Instant Presence of Mind + Focus Polymorph:
|cff66ccff#showtooltip Polymorph|r
|cff66ccff/stopcasting|r
|cff66ccff/cast Presence of Mind|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Polymorph|r

• 3. Focus Counterspell Interrupt / Silence:
|cff66ccff#showtooltip Counterspell|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][] Counterspell|r

• 4. Focus Deep Freeze Stun:
|cff66ccff#showtooltip Deep Freeze|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][] Deep Freeze|r

• 5. Water Elemental Ranged Freeze (Reticule):
|cff66ccff#showtooltip Freeze|r
|cff66ccff/cast Freeze|r

• 6. Emergency Ice Block + Cancelaura Toggle:
|cff66ccff#showtooltip Ice Block|r
|cff66ccff/stopcasting|r
|cff66ccff/cancelaura Ice Block|r
|cff66ccff/cast Ice Block|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (FROST PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Silk Cowl|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Pendant of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Silk Amice|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Silk Robe|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Cuffs of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Silk Handguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Cord of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Silk Trousers|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Treads of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Band of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Band of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Dominance)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Dominance|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Int — Human pairs with Badge of Dominance)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Spellblade|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Jade Spirit)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Endgame|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Major Intellect)|r]=]
}

TG.TwinStarPvPGuides["MONK_Brewmaster"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (BREWMASTER RBG FLAG CARRIER)|r

• |cff00ff88Stat Priority [RBG Flag Carrier & Base Defender]:|r Stamina > PvP Resilience > Crit (Elusive Brew dodge stacks) > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > Haste (Energy regen) > Mastery > PvP Power.
• |cff66ccffWhy These Stats Win Games:|r |cff00ccffStamina & PvP Resilience|r keep you alive at 5+ Flag Carrier debuff stacks, while |cff00ccffCrit|r generates Elusive Brew stacks (+30% Dodge!) and |cff00ccff3.00% Hit & Expertise|r guarantees Keg Smash, Clash, and Leg Sweep never miss.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeAustere Primal Diamond|r (+324 Stamina +2% Armor) or |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeShifting Imperial Amethyst|r (+80 Agi / +120 Stam) or |cffa335eeDelicate Primordial Ruby|r (+160 Agi)
• |cffffd100Yellow:|r |cffa335eeMystic Sun's Radiance|r (+320 PvP Resilience) or |cffa335eeSmooth Sun's Radiance|r (+320 Crit)
• |cff4488ffBlue:|r |cffa335eeSolid River's Heart|r (+240 Stamina)

• |cff66ccffEnchants:|r 2H Weapon: |cffa335eeDancing Steel|r (+1,650 Agi proc for huge Vengeance Guard absorbs & Elusive Brew dodge). Shoulders: |cffa335eeGreater Ox Horn Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeSuperior Stamina|r. Bracers: |cffa335eeMajor Dodge|r. Gloves: |cffa335eeSuperior Expertise|r. Legs: |cffa335eeIronscale Leg Armor|r. Boots: |cffa335eeBlurred Speed|r (+140 Agi + Movement Speed).
• |cff00ff88Professions:|r |cff00ccffEngineering|r (Nitro Boosts belt sprint + Goblin Glider parachute for WSG / Twin Peaks roof leaps!) + |cff00ccffBlacksmithing|r (2 extra sockets = +480 Stam / +640 Resilience) or |cff00ccffJewelcrafting|r (2x +320 Stam Serpent's Eyes).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & RBG / ARENA COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Celerity|r (3 Roll/Chi Torpedo charges on 15s CD — fastest flag mobility in the game) or |cffffd100Tiger's Lust|r (breaks roots/snares + 70% sprint for 6s — mandatory on flag carries!).
• |cffffd100T2 (Lv.30):|r |cffffd100Chi Wave|r (smart bounce heal/damage with 0 Energy cost) or |cffffd100Zen Sphere|r (HoT + detonation in flag room).
• |cffffd100T3 (Lv.45):|r |cffffd100Ascension|r (+15% Energy regen & +1 max Chi for smooth Shuffle + Guard uptime) or |cffffd100Chi Brew|r (instant 2 Chi + 5 Elusive Brew stacks on demand).
• |cffffd100T4 (Lv.60):|r |cffffd100Leg Sweep|r (5s AoE stun around you — best peel for flag room & base defense) or |cffffd100Charging Ox Wave|r (ranged line stun).
• |cffffd100T5 (Lv.75):|r |cffffd100Diffuse Magic|r (90% magic DR + reflects all harmful magic DoTs/CC back to casters — God-tier vs. caster swaps!) or |cffffd100Dampen Harm|r (halves next 3 heavy hits >20% max HP).
• |cffffd100T6 (Lv.90):|r |cffffd100Invoke Xuen, the White Tiger|r (strong pressure & taunt peel) or |cffffd100Rushing Jade Wind|r (AoE spinner in RBG node fights).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Fortifying Brew|r (+5% extra damage reduction during Fortifying Brew), |cffa335eeGlyph of Guard|r (+10% Guard absorb vs. magic), |cffa335eeGlyph of Touch of Karma|r (20-yard range on Touch of Karma).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cffcc88ff[Rated BG]|r Primary Role (Warsong Gulch / Twin Peaks):|r Elite Flag Carrier (Transcendence teleport between roof and ground floor splits entire enemy teams!).
• |cffffd100|cffcc88ff[Rated BG]|r Base Defender (Arathi Basin / Battle for Gilneas / Deepwind Gorge):|r Unkillable node anchor — throw |cffffd100Dizzying Haze|r barrels from 40 yards away to stop flag caps!]=],
[3] = [=[|cffffd100HOW TO PLAY: TRANSCENDENCE ESCAPES, SHUFFLE & GUARD ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Flag Pick / Base Clash):|r
  1. Place your |cffffd100Transcendence|r spirit on the top roof/balcony BEFORE picking the flag -> grab flag -> chain |cffffd100Roll|r x3 + |cffffd100Tiger's Lust|r across mid-field!
  2. In |cffffd100Stance of the Sturdy Ox|r, open with |cffffd100Keg Smash|r (2 Chi + Weakened Blows -10% physical damage + 50% AoE snare via Dizzying Haze) -> spend 2 Chi on |cffffd100Blackout Kick|r to activate |cffffd100Shuffle|r (+20% Parry & +20% Stagger).
• |cffffd100[SUSTAINED SURVIVAL] Active Mitigation & Vengeance Guard:|r
  1. Use |cffffd100Guard|r (2 Chi) on cooldown for a massive Vengeance-scaled absorb shield!
  2. When Stagger turns yellow/red against heavy melee trains, clear it with |cffffd100Purifying Brew|r (1 Chi) and strafe through your golden |cffffd100Gift of the Ox|r Healing Spheres on the floor!
• |cffffd100[RBG] Gladiator Transcendence Roof Trick (WSG / Twin Peaks):|r When the enemy team commits cooldowns and leaps onto the roof, drop down to the tunnel/ground floor -> wait 2 seconds for enemy melee to jump down after you -> hit |cffffd100Transcendence: Transfer|r to teleport instantly back onto the roof!]=],
[4] = [=[|cffffd100CC CHAINS, DIMINISHING RETURNS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[DR] Diminishing Returns & Base Cap Stall Chains:|r
  1. |cff00ccffIncap DR:|r |cffffd100Paralysis|r (4s incap from 20 yards — cast from behind so it cannot be parried/dodged!) shares DR with Polymorph and Sap.
  2. |cff00ccffStun DR:|r |cffffd100Leg Sweep|r (5s AoE stun) and |cffffd100Clash|r (AoE charge stun) share Stun DR — chain Paralysis (4s) -> Leg Sweep (5s) -> |cffffd100Grapple Weapon|r (8s disarm) to stall node caps for **17+ seconds**!
• |cffffd100[DEFENSE] Cooldown Rotation (High Flag Carrier Debuff Stacks):|r
  1. |cff33ff66Wave 1 — Physical Melee Train (Warriors/Rogues/DKs):|r Pop |cffffd100Elusive Brew|r (at 10–15 stacks = +30% Dodge for 15s!) + |cffffd100Guard|r + |cffffd100Grapple Weapon|r (8s disarm + steals weapon stats!).
  2. |cff33ff66Wave 2 — Magic Burst (Chaos Bolt / Deep Freeze / Combustion):|r Pop |cffffd100Diffuse Magic|r (90% magic damage reduction + reflects all DoTs/roots back onto casters!) or |cffffd100Zen Meditation|r (90% team magic redirect).
  3. |cff33ff66Wave 3 — 5+ Flag Carrier Debuff Stacks:|r Combine |cffffd100Fortifying Brew|r (+20% max HP + 25% damage reduction with glyph!) + |cffffd100Battlemaster Trinket|r -> spam |cffffd100Expel Harm|r (no CD below 35% HP!) + |cffffd100Chi Wave|r!
  4. |cff33ff66Root / Snare Escape:|r Hit |cffffd100Tiger's Lust|r (breaks all roots/snares + 70% sprint for 6s) or |cffffd100Nimble Brew|r (breaks stuns/fears/roots + 60% CC reduction for 6s)!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (BREWMASTER MONK)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. Emergency Fortifying Brew + Battlemaster Trinket + Guard:
|cff66ccff#showtooltip Fortifying Brew|r
|cff66ccff/cast Fortifying Brew|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/cast Guard|r

• 2. Transcendence Teleport / Place Spirit (Shift = Place):
|cff66ccff#showtooltip Transcendence: Transfer|r
|cff66ccff/cast [mod:shift] Transcendence; Transcendence: Transfer|r

• 3. Tiger's Lust Freedom (Self / Mouseover):
|cff66ccff#showtooltip Tiger's Lust|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Tiger's Lust|r

• 4. Focus / Mouseover Paralysis Incap (Stops Cast):
|cff66ccff#showtooltip Paralysis|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Paralysis|r

• 5. Focus / Mouseover Spear Hand Strike Interrupt + Silence:
|cff66ccff#showtooltip Spear Hand Strike|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Spear Hand Strike|r

• 6. Focus / Mouseover Grapple Weapon Disarm:
|cff66ccff#showtooltip Grapple Weapon|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Grapple Weapon|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (BREWMASTER PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Ironskin Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Necklace of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Ironskin Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Ironskin Tunic|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armwraps of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Ironskin Gloves|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Waistband of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Ironskin Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Footguards of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Ring of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Ring of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (All Races):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(CC Break Trinket)|r
• |cffffd100Trinket 2 (Flag Carrier):|r |cffa335eePrideful Gladiator's Emblem of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Battlemaster HP Use — +2600 PvP Power 2-Set)|r
• |cffffd100Weapon (2H):|r |cffa335eePrideful Gladiator's Pike|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Dancing Steel)|r]=]
}

TG.TwinStarPvPGuides["MONK_Mistweaver"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (MISTWEAVER PVP — TIER 1 HEALER)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > Spirit (until ~9,000–11,000 mana regen) > |cff00ccffHaste (3,145 or 6,141 Breakpoint)|r > Crit (Mana Tea stacks) > PvP Power > Mastery.
• |cff66ccffWhy These Stats Win Games:|r |cff00ccff3,145 Haste|r (+1 Renewing Mist & Enveloping Mist tick) or |cff00ccff6,141 Haste|r (+2 Renewing Mist ticks) maximizes instant healing, while |cff00ccffCrit|r generates extra |cffffd100Mana Tea|r stacks so you never run OOM! Note: Internal Medicine converts Spirit into 100% Spell Hit passively — zero Hit rating is needed!

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience) or |cffa335eeRevitalizing Primal Diamond|r (Int +3% Crit heal)
• |cffff4444Red:|r |cffa335eeBrilliant Primordial Ruby|r (+160 Int)
• |cffffd100Yellow:|r |cffa335eeReckless Vermilion Onyx|r (+80 Int / +160 Haste) or |cffa335eeMystic Sun's Radiance|r (+320 Resilience vs. double melee)
• |cff4488ffBlue:|r |cffa335eePurified Imperial Amethyst|r (+80 Int / +160 Spirit) or |cffa335eeMysterious Imperial Amethyst|r (+80 Int / +160 PvP Power)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int + Spirit proc). Off-Hand: |cffa335eeMajor Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Intellect|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeGreater Haste|r. Legs: |cffa335eeGreater Pearlescent Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffBlacksmithing|r (2 extra sockets = +320 Int / +640 Resilience) + |cff00ccffTailoring|r (Darkglow Embroidery +3,000 Spirit proc) or |cff00ccffEngineering|r (Synapse Springs +1,920 Int burst healing + Nitro Boosts in BGs).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Tiger's Lust|r (breaks all roots/snares + 70% sprint for 6s on yourself or a rooted Warrior/DK partner — mandatory!).
• |cffffd100T2 (Lv.30):|r |cffffd100Chi Wave|r (smart zero-mana bounce heal in 2v2/3v3) or |cffffd100Chi Burst|r (massive line AoE heal in RBG teamfights).
• |cffffd100T3 (Lv.45):|r |cffffd100Chi Brew|r (instant 2 Chi + 2 Mana Tea stacks on 45s CD with 2 charges — allows emergency Enveloping Mist / Uplift bursts!) or |cffffd100Ascension|r.
• |cffffd100T4 (Lv.60):|r |cffffd100Leg Sweep|r (5s AoE stun — best melee peel & offensive CC chain) or |cffffd100Ring of Peace|r (5s AoE disarm + silence aura vs. double melee cleaves!).
• |cffffd100T5 (Lv.75):|r |cffffd100Diffuse Magic|r (90% magic DR + reflects all harmful DoTs/CC back to casters — God-tier vs. LSD / Godcomp!) or |cffffd100Dampen Harm|r (halves 3 heavy hits vs. Warrior/Rogue/Hunter).
• |cffffd100T6 (Lv.90):|r |cffffd100Invoke Xuen, the White Tiger|r (extra 3v3 kill pressure) or |cffffd100Rushing Jade Wind|r (unmatched RBG AoE teamfight healing).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Life Cocoon|r (allows casting Life Cocoon WHILE STUNNED! Mandatory in S15!), |cffa335eeGlyph of Mana Tea|r (instant 2-stack Mana Tea drink without channeling!), |cffa335eeGlyph of Renewing Mist|r (+40 yard jump range in RBGs) or |cffa335eeGlyph of Surging Mist|r (smart-heals lowest HP ally without needing target).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Mistweaver + Unholy DK / Arms Warrior / Windwalker Monk|r (unbeatable Transcendence pillar kiting & mana efficiency).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100TSG|r (Arms Warrior / Frost or Unholy DK / Mistweaver), |cffffd100LSD / Shadowcleave|r (Affliction Lock / Shaman or DK / Mistweaver).
• |cffffd100|cffcc88ff[Rated BG]|r #1 Mandatory Healer:|r Essential in every RBG roster (unmatched mobile AoE healing via Renewing Mist + Uplift + Revival + Ring of Peace!).]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, SOOTHING MIST BEAM & BURST HEALING|r

• |cffffd100[OPENER] First 10 Seconds (Statue & Transcendence Setup):|r
  1. Place |cffffd100Transcendence|r spirit behind your pillar (or on a Z-axis bridge/balcony!) and drop |cffffd100Summon Jade Serpent Statue|r out of enemy LOS (mirrors all your Soothing Mist heals automatically!).
  2. Cast |cffffd100Renewing Mist|r on cooldown across all teammates -> place golden |cffffd100Healing Spheres|r around your pillar so teammates can walk through them for instant heals!
• |cffffd100[BURST HEALING] Emergency Save (When Teammate Drops Below 45%):|r
  1. Channel |cffffd100Soothing Mist|r on the target -> weave instant |cffffd100Enveloping Mist|r (3 Chi, +30% healing received) + instant |cffffd100Surging Mist|r (no cast time while channeling Soothing Mist!).
  2. Hit |cffffd100Thunder Focus Tea|r -> cast |cffffd100Uplift|r (refreshes Renewing Mist on everyone + huge AoE burst) or instant |cffffd100Surging Mist|r (+100% healing!).
  3. |cff33ff66Teammate Stunned at 25% HP Against Full Enemy CDs:|r Pop |cffffd100Life Cocoon|r (massive absorb shield + increases all HoTs on them by +50%!) or |cffffd100Revival|r (instant raid-wide heal + dispels ALL harmful magic/poison/disease effects on your entire team!).]=],
[4] = [=[|cffffd100TRANSCENDENCE KITING, DIMINISHING RETURNS & SURVIVAL|r

• |cffffd100[MOBILITY] Transcendence Pillar & Z-Axis Mastery (#1 Gladiator Mistweaver Skill):|r Always place |cffffd100Transcendence|r behind a pillar or on a bridge/balcony (Blade's Edge, Dalaran Sewers, Mugambala, WSG roof) before the fight starts. The moment enemy melee connect (Shadow Blades / Recklessness) or a Mage drops Ring of Frost, press |cffffd100Transcendence: Transfer|r -> |cffffd100Roll|r -> |cffffd100Tiger's Lust|r to teleport 40 yards out of LOS!
• |cffffd100[DR] Offensive CC Chains & Diminishing Returns:|r
  1. |cff00ccffIncap DR:|r |cffffd100Paralysis|r (4s incap from 20 yards — cast from behind enemy healer so it cannot be parried/dodged!) shares DR with Polymorph and Sap.
  2. |cff00ccffStun DR:|r Chain |cffffd100Paralysis|r (4s) -> |cffffd100Leg Sweep|r (5s AoE stun) -> |cffffd100Grapple Weapon|r (8s disarm on enemy Warrior/DK/Hunter) + |cffffd100Spear Hand Strike|r (4s silence if facing target) for **17 seconds of solo control**!
• |cffffd100[DEFENSE] Surviving Stun Locks & Swaps (Never Overlap!):|r
  1. |cff33ff66Stunned Kill Attempt (Kidney Shot / Deep Freeze / Asphyxiate):|r With |cffffd100Glyph of Life Cocoon|r, you can cast |cffffd100Life Cocoon|r ON YOURSELF **while stunned** without wasting your PvP Medallion!
  2. |cff33ff66Second Stun / Fear Chain:|r Break Stuns, Fears, and Roots with |cffffd100Nimble Brew|r (2m CD — gives 60% CC reduction for 6s + heals!), saving your |cffffd100PvP Medallion|r for full Polymorph / Smoke Bomb / Cyclone lockouts!
  3. |cff33ff66Emergency Wall:|r Pop |cffffd100Fortifying Brew|r (+20% max HP + 20% DR) + |cffffd100Diffuse Magic|r (90% magic DR + reflects all DoTs/roots back!) -> spam instant |cffffd100Expel Harm|r!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (MISTWEAVER MONK)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. Instant Thunder Focus Tea + Mouseover Surging Mist Heal:
|cff66ccff#showtooltip Thunder Focus Tea|r
|cff66ccff/cast Thunder Focus Tea|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Surging Mist|r

• 2. Transcendence Teleport / Place Spirit (Shift = Place):
|cff66ccff#showtooltip Transcendence: Transfer|r
|cff66ccff/cast [mod:shift] Transcendence; Transcendence: Transfer|r

• 3. Mouseover Life Cocoon (Usable While Stunned!):
|cff66ccff#showtooltip Life Cocoon|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Life Cocoon|r

• 4. Focus / Mouseover Paralysis Incap (Stops Cast):
|cff66ccff#showtooltip Paralysis|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Paralysis|r

• 5. Focus / Mouseover Spear Hand Strike Interrupt + Silence:
|cff66ccff#showtooltip Spear Hand Strike|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Spear Hand Strike|r

• 6. Mouseover Detox Dispel:
|cff66ccff#showtooltip Detox|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Detox|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (MISTWEAVER PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Copperskin Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Pendant of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Copperskin Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Drape of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Copperskin Tunic|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Cuffs of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Copperskin Gloves|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Belt of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Copperskin Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Footguards of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Band of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Band of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (All Races):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(CC Break Trinket)|r
• |cffffd100Trinket 2 (Healer Proc):|r |cffa335eePrideful Gladiator's Insignia of Dominance|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Int — or Emblem of Tenacity Battlemaster)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Gavel|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Jade Spirit)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Reprieve|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Major Intellect)|r]=]
}

TG.TwinStarPvPGuides["MONK_Windwalker"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (WINDWALKER PVP — ARENA & RBG)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Agility > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > PvP Power > Crit > Mastery > Haste.
• |cff66ccffWhy Crit + PvP Power Dominate S15 Windwalker:|r |cffffd100Rising Sun Kick|r, |cffffd100Fists of Fury|r, and |cffffd100Blackout Kick|r scale massively when amplified by 10 stacks of |cffffd100Tigereye Brew|r (+60% ALL damage & healing!) — turning every 10-stack window into a lethal 100-to-0 kill! |cff00ccff3.00% Hit & Expertise|r guarantees Leg Sweep, Paralysis, and Grapple Weapon never miss or get dodged.
• |cffcc88ffRacial & Gear Notes:|r Pandaren/Human/Dwarf/Orc with matching weapon racial needs only |cff00ccff680 Expertise|r (2.00%); Draenei needs only |cff00ccff680 Hit|r (2.00%). Human equips 2x Prideful DPS trinkets (Badge + Insignia); other races pair Medallion + Insignia/Badge for the |cff33ff66+2,600 PvP Power|r 2-set bonus.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeDelicate Primordial Ruby|r (+160 Agi)
• |cffffd100Yellow:|r |cffa335eeDeadly Vermilion Onyx|r (+80 Agi / +160 Crit)
• |cff4488ffBlue:|r |cffa335eeGlinting Imperial Amethyst|r (+80 Agi / +160 Hit) or |cffa335eeAssassination Imperial Amethyst|r (+80 Agi / +160 PvP Power)

• |cff66ccffEnchants:|r Dual-Wield 1H Weapons: 2x |cffa335eeDancing Steel|r (+1,650 Agi procs — best for burst & Tigereye snapshotting!). Shoulders: |cffa335eeGreater Tiger Claw Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeGreater Agility|r. Gloves: |cffa335eeSuperior Expertise|r. Legs: |cffa335eeShadowleather Leg Armor|r. Boots: |cffa335eeBlurred Speed|r (+140 Agi + Movement Speed).
• |cff00ff88Professions:|r |cff00ccffEngineering|r (Synapse Springs +1,920 Agi on-use burst + Nitro Boosts in BGs) + |cff00ccffBlacksmithing|r (2 extra sockets = +320 Agi) or |cff00ccffTailoring|r (Swordguard Embroidery +4,000 AP cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Tiger's Lust|r (breaks all roots/snares + 70% sprint for 6s on yourself or a teammate — mandatory!).
• |cffffd100T2 (Lv.30):|r |cffffd100Chi Wave|r (smart bounce damage/heal with 0 Energy cost — huge sustained healing & pressure in 1v1/2v2/3v3!).
• |cffffd100T3 (Lv.45):|r |cffffd100Chi Brew|r (instant 2 Chi + 2 Tigereye Brew stacks on 45s CD with 2 charges — allows rapid 10-stack burst setups!).
• |cffffd100T4 (Lv.60):|r |cffffd100Leg Sweep|r (5s AoE stun — core setup tool for Fists of Fury & healer CC!) or |cffffd100Ring of Peace|r (5s AoE disarm + silence aura vs. double melee cleaves).
• |cffffd100T5 (Lv.75):|r |cffffd100Diffuse Magic|r (90% magic DR + reflects all harmful DoTs/CC back to casters — God-tier vs. Mages/Locks!) or |cffffd100Dampen Harm|r (halves 3 heavy hits vs. Warrior/Rogue/Hunter).
• |cffffd100T6 (Lv.90):|r |cffffd100Invoke Xuen, the White Tiger|r (massive single-target burst + 30% slow — snapshots your Tigereye Brew & trinkets!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Touch of Karma|r (20-yard range on Touch of Karma — mandatory!), |cffa335eeGlyph of Fortifying Brew|r (+5% extra damage reduction), |cffa335eeGlyph of Spinning Fire Blossom|r (roots target if >10 yds away) or |cffa335eeGlyph of Fists of Fury|r (100% Parry while channeling FoF!).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[1v1 / 2v2 Arena]|r King of Duels & 2v2:|r |cffffd100Windwalker + Disc Priest / Resto Druid / Holy Paladin|r (unmatched mobility, Touch of Karma reversals & self-healing!).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Walking Dead|r (Windwalker Monk / Frost or Unholy DK / Holy Paladin or Disc Priest — #1 S15 WW Comp!), |cffffd100Monk / Frost Mage / Healer|r.
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight & Base Role:|r Premier Base Assaulter / Ninja (solo-kills node defenders through Touch of Karma!) & off-cart Flag Carrier.]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, 10-STACK TIGEREYE BREW & KILL ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Arena & RBG):|r
  1. Place |cffffd100Transcendence|r behind your starting pillar -> engage with |cffffd100Flying Serpent Kick|r (70% AoE snare) + |cffffd100Disable|r (50% snare -> second Disable roots for 8s!).
  2. Apply |cffffd100Tiger Palm|r (activates |cffffd100Tiger Power|r = +30% armor ignore!) + |cffffd100Rising Sun Kick|r (+20% damage taken & Mortal Wounds 25% healing reduction!) -> use |cffffd100Chi Brew|r x2 + Jab/Blackout Kick until you hold **10 Tigereye Brew stacks**!
• |cffffd100[BURST & KILL WINDOW] Gladiator 10-Stack Tigereye + Fists of Fury:|r
  1. Lock enemy healer with |cffffd100Paralysis|r (4s incap from behind so it cannot be parried!) -> chain |cffffd100Ring of Peace|r or partner CC (Asphyxiate / Polymorph / Fear).
  2. Stun kill target (and nearby cleave targets) with |cffffd100Leg Sweep|r (5s AoE stun)!
  3. Pop |cffffd100Tigereye Brew|r (10 stacks = +60% damage!) + |cffffd100Invoke Xuen|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  4. Hit |cffffd100Rising Sun Kick|r -> channel |cffffd100Fists of Fury|r (stuns target for 4s + massive damage + 100% Parry with glyph!) -> dump Chi into |cffffd100Blackout Kick|r -> execute below 10% HP (or equal HP) with |cffffd100Touch of Death|r!]=],
[4] = [=[|cffffd100TOUCH OF KARMA, DIMINISHING RETURNS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[DEFENSE] Touch of Karma Mastery (#1 Gladiator Windwalker Skill):|r |cffffd100Touch of Karma|r (20-yard range with glyph!) redirects 100% of all damage you take (up to your max HP) onto your enemy target as Nature damage!
  1. |cff00ccffFortifying Brew + Karma Combo:|r Pop |cffffd100Fortifying Brew|r (+20% max HP + 20% DR) BEFORE Touch of Karma when facing massive burst (Warrior Recklessness, Mage Deep Freeze, Warlock Chaos Bolt) — your larger HP pool creates a 20% bigger Karma shield!
• |cffffd100[DR] Diminishing Returns & Healer Lockdown:|r
  1. |cff00ccffIncap DR:|r |cffffd100Paralysis|r (4s incap from behind so it cannot be parried/dodged!) shares DR with Polymorph and Sap.
  2. |cff00ccffStun DR:|r |cffffd100Leg Sweep|r (5s AoE stun) and |cffffd100Fists of Fury|r (4s stun) share Stun DR — use Leg Sweep on the enemy healer -> Paralysis (4s) -> Spear Hand Strike (4s silence), while using Fists of Fury on your kill target so neither stun gets halved!
• |cffffd100[DEFENSE] Transcendence Kiting, Nimble Brew & Off-Healing:|r
  1. |cff33ff66Pillar Escape:|r Always drop |cffffd100Transcendence|r behind a pillar before engaging — teleport out instantly whenever caught in Smoke Bomb, Ring of Frost, or Solar Beam!
  2. |cff33ff66Stun / Fear Break:|r Break Stuns, Fears, and Roots with |cffffd100Nimble Brew|r (2m CD — gives 60% CC reduction for 6s + heals!), saving your |cffffd100PvP Medallion|r for full Polymorph / Smoke Bomb / Cyclone lockouts.
  3. |cff33ff66Disarm & Off-Healing:|r Disarm enemy Warriors/DKs/Hunters during their burst with |cffffd100Grapple Weapon|r (8s disarm + steals weapon stats!), and off-heal your team with |cffffd100Healing Sphere|r + |cffffd100Chi Wave|r!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (WINDWALKER MONK)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Tigereye Brew + Invoke Xuen + Trinket + Gloves + Rising Sun Kick:
|cff66ccff#showtooltip Tigereye Brew|r
|cff66ccff/cast Tigereye Brew|r
|cff66ccff/cast Invoke Xuen, the White Tiger|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Rising Sun Kick|r

• 2. Focus / Mouseover Paralysis Incap (Stops Cast):
|cff66ccff#showtooltip Paralysis|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Paralysis|r

• 3. Focus / Mouseover Spear Hand Strike Interrupt + Silence:
|cff66ccff#showtooltip Spear Hand Strike|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Spear Hand Strike|r

• 4. Focus / Mouseover Grapple Weapon Disarm:
|cff66ccff#showtooltip Grapple Weapon|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Grapple Weapon|r

• 5. Transcendence Teleport / Place Spirit (Shift = Place):
|cff66ccff#showtooltip Transcendence: Transfer|r
|cff66ccff/cast [mod:shift] Transcendence; Transcendence: Transfer|r

• 6. Tiger's Lust Freedom (Self / Mouseover):
|cff66ccff#showtooltip Tiger's Lust|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Tiger's Lust|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (WINDWALKER PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Ironskin Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Necklace of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Ironskin Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Ironskin Tunic|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armwraps of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Ironskin Gloves|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Waistband of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Ironskin Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Footguards of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Ring of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Ring of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Conquest)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Conquest|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Agi — Human pairs with Badge of Conquest)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Cleaver|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Dancing Steel)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Cleaver|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Dancing Steel)|r]=]
}

TG.TwinStarPvPGuides["PALADIN_Holy"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (HOLY PALADIN PVP — TIER 1 HEALER)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > Spirit (until ~8,500–10,500 mana regen) > Mastery > Crit > PvP Power > |cff00ccffHaste (3,506 Breakpoint)|r.
• |cff66ccffWhy Mastery + Crit Dominate S15 Holy Paladin:|r |cff00ccffMastery (Illuminated Healing)|r places a 15-second absorb shield on every healed target — pairing with |cffffd100Eternal Flame|r (blankets all 3 teammates in rolling Mastery shields!) and |cffffd100Holy Shock|r Crit procs (Infusion of Light)! |cff00ccff3,506 Haste|r adds an extra tick to Eternal Flame. Note: Enlightened Judgements grants 15% Spell Hit passively — zero Hit rating is needed!

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience) or |cffa335eeRevitalizing Primal Diamond|r (Int +3% Crit heal)
• |cffff4444Red:|r |cffa335eeBrilliant Primordial Ruby|r (+160 Int)
• |cffffd100Yellow:|r |cffa335eeArtful Vermilion Onyx|r (+80 Int / +160 Mastery) or |cffa335eeMystic Sun's Radiance|r (+320 Resilience vs. double melee)
• |cff4488ffBlue:|r |cffa335eePurified Imperial Amethyst|r (+80 Int / +160 Spirit) or |cffa335eeMysterious Imperial Amethyst|r (+80 Int / +160 PvP Power)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int + Spirit proc). Shield: |cffa335eeGreater Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Intellect|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeGreater Pearlescent Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffBlacksmithing|r (2 extra sockets = +320 Int / +640 Resilience) + |cff00ccffTailoring|r (Darkglow Embroidery +3,000 Spirit proc) or |cff00ccffEngineering|r (Synapse Springs +1,920 Int burst healing + Nitro Boosts in BGs).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Speed of Light|r (+70% sprint for 8s on 45s CD — mandatory for escaping Smoke Bombs, Ring of Frost, and rushing in for Fist of Justice!) or |cffffd100Pursuit of Justice|r (+15–30% passive speed).
• |cffffd100T2 (Lv.30):|r |cffffd100Fist of Justice|r (6s ranged stun on 30s CD — core offensive CC setup & peel tool!).
• |cffffd100T3 (Lv.45):|r |cffffd100Eternal Flame|r (replaces Word of Glory with a 30s HoT that refreshes Illuminated Healing Mastery shields every tick — God-tier in S15!).
• |cffffd100T4 (Lv.60):|r |cffffd100Clemency|r (2 charges of |cffffd100Hand of Sacrifice|r, |cffffd100Hand of Protection|r, and |cffffd100Hand of Freedom|r — unmatched team utility!).
• |cffffd100T5 (Lv.75):|r |cffffd100Divine Purpose|r (free 3-Holy Power Eternal Flame procs) or |cffffd100Holy Avenger|r (+30% Haste & 3 Holy Power per Holy Shock/Flash of Light for massive burst healing).
• |cffffd100T6 (Lv.90):|r |cffffd100Execution Sentence|r (huge 10-second delayed burst heal — or 10-second burst damage on enemy kill targets!) or |cffffd100Holy Prism|r (instant AoE heal/damage in RBGs).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Hand of Sacrifice|r (removes self-damage taken from Hand of Sacrifice — mandatory!), |cffa335eeGlyph of Blessed Life|r (+1 Holy Power whenever stunned/feared/rooted!), |cffa335eeGlyph of Denounce|r (Holy Shock reduces Denounce cast time) or |cffa335eeGlyph of Flash of Light|r (+10% next heal).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Holy Paladin + Arms Warrior / Frost or Unholy DK / Feral Druid|r (2x Freedom + 2x BoP + 30s HoJ unstoppable melee pressure).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100TSG|r (Arms Warrior / Frost or Unholy DK / Holy Paladin — #1 S15 Melee Cleave!), |cffffd100KFC|r (Arms Warrior / BM or MM Hunter / Holy Paladin), |cffffd100Liberty Cleave / Spicy Chicken|r.
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight & Flag Role:|r Primary Flag Carrier Support Healer (2x Freedom + 2x Sacrifice + Devotion Aura) & tanky point healer.]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, ETERNAL FLAME & BURST HEALING|r

• |cffffd100[OPENER] First 10 Seconds (Mastery Shield Stacking):|r
  1. Place |cffffd100Beacon of Light|r on your primary melee/kill target (swap Beacon dynamically to whoever is taking heavy cleave!) -> use |cffffd100Holy Shock|r on cooldown (1 Holy Power + Infusion of Light proc) + |cffffd100Judgment|r.
  2. Roll 3-Holy Power |cffffd100Eternal Flame|r across ALL 3 teammates so everyone carries permanent |cffffd100Illuminated Healing|r Mastery absorb shields before enemy burst hits!
• |cffffd100[BURST HEALING] Emergency Save (When Teammate Drops Below 40%):|r
  1. Hit |cffffd100Holy Shock|r -> |cffffd100Divine Favor|r (+20% Haste & Crit) -> cast |cffffd100Flash of Light|r (buffed by Infusion of Light & Glyph of Flash of Light) -> 3-HP |cffffd100Eternal Flame|r -> |cffffd100Execution Sentence|r (healing mode).
  2. |cff33ff66Against Full Enemy CDs (Recklessness / Shadow Blades / Dark Soul):|r Pop |cffffd100Avenging Wrath|r (+20% healing) + |cffffd100Guardian of Ancient Kings|r (duplicates your next 5 single-target heals for +100% healing!) + |cffffd100Devotion Aura|r (6s Silence/Interrupt immunity + 20% magic DR for whole team!).]=],
[4] = [=[|cffffd100HAND OF SACRIFICE CC BREAKS, DR & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[CC BREAK] Hand of Sacrifice Mastery (#1 Gladiator Holy Paladin Skill):|r Casting |cffffd100Hand of Sacrifice|r (2 charges via Clemency!) onto a teammate taking damage transfers damage to you, **instantly breaking Polymorph, Freezing Trap, Blind, Repentance, and Fear** on you! Watch enemy Mages/Hunters/Priests and pre-cast Sacrifice on your DPS right before their CC lands on you!
• |cffffd100[DR] Offensive Stun Chains & Denounce Shutdown:|r
  1. |cff00ccffStun DR:|r |cffffd100Fist of Justice|r (6s ranged stun on 30s CD) shares Stun DR with Storm Bolt, Kidney Shot, and Asphyxiate — coordinate with your Warrior/DK so you stun the enemy healer while they stun the kill target!
  2. |cff00ccffDenounce Anti-Crit Lockout:|r Spam |cffffd100Denounce|r on enemy DPS during their burst (Recklessness / Deep Freeze / Chaos Bolt) — prevents the target from landing ANY critical strikes for 4 seconds!
• |cffffd100[DEFENSE] Clemency Hands & Cooldown Rotation:|r
  1. |cff33ff66Physical Stuns & Burst (Kidney Shot / Storm Bolt):|r Strip physical stuns and Warrior/Rogue/Hunter burst off teammates with |cffffd100Hand of Protection|r (2 charges via Clemency — note: drops flags in RBG!).
  2. |cff33ff66Magic / Interrupt Immunity:|r Pop |cffffd100Divine Protection|r (-40% magic damage on 1m CD) + |cffffd100Devotion Aura|r (6s team-wide Silence/Interrupt immunity — lets you free-cast heals in front of enemy kicks!).
  3. |cff33ff66Final Life-Saver:|r Save |cffffd100Divine Shield (Bubble)|r for when your team is dying while you sit in a full CC chain with zero trinket/Sacrifice left!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (HOLY PALADIN)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. Mouseover Hand of Sacrifice (CC-Break & Damage Transfer):
|cff66ccff#showtooltip Hand of Sacrifice|r
|cff66ccff/cast [@mouseover,help,nodead][] Hand of Sacrifice|r

• 2. Mouseover Hand of Protection (Physical Stun / Burst Immunity):
|cff66ccff#showtooltip Hand of Protection|r
|cff66ccff/cast [@mouseover,help,nodead][] Hand of Protection|r

• 3. Mouseover Hand of Freedom (2 Charges via Clemency):
|cff66ccff#showtooltip Hand of Freedom|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Hand of Freedom|r

• 4. Focus / Mouseover Fist of Justice (6s Ranged Stun):
|cff66ccff#showtooltip Fist of Justice|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Fist of Justice|r

• 5. Emergency Divine Shield (Bubble) + Cancelaura Toggle:
|cff66ccff#showtooltip Divine Shield|r
|cff66ccff/stopcasting|r
|cff66ccff/cancelaura Divine Shield|r
|cff66ccff/cast Divine Shield|r

• 6. Mouseover Cleanse Dispel:
|cff66ccff#showtooltip Cleanse|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Cleanse|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (HOLY PALADIN PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Ornamented Headcover|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Pendant of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Ornamented Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Drape of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Ornamented Chestguard|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Bracers of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Ornamented Gloves|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Clasp of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Ornamented Legplates|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Greaves of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Band of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Band of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Insignia/Badge of Dominance)|r
• |cffffd100Trinket 2 (Healer Proc):|r |cffa335eePrideful Gladiator's Insignia of Dominance|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Int — or Emblem of Tenacity Battlemaster)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Gavel|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Jade Spirit)|r
• |cffffd100Shield:|r |cffa335eePrideful Gladiator's Redoubt|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Greater Intellect)|r]=]
}

TG.TwinStarPvPGuides["PALADIN_Protection"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (PROTECTION RBG FLAG CARRIER)|r

• |cff00ff88Stat Priority [RBG Flag Carrier & Base Defender]:|r Stamina > Mastery > PvP Resilience > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > Haste > Dodge / Parry > PvP Power.
• |cff66ccffWhy These Stats Win Games:|r |cff00ccffStamina & Mastery|r amplify Shield of the Righteous physical reduction and massive Vengeance-scaled |cffffd100Word of Glory|r & |cffffd100Sacred Shield|r heals, while |cff00ccff3.00% Hit & Expertise|r guarantees Avenger's Shield, Crusader Strike, and Fist of Justice never miss!

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeAustere Primal Diamond|r (+324 Stamina +2% Armor) or |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeSovereign Imperial Amethyst|r (+80 Str / +120 Stam) or |cffa335eeBold Primordial Ruby|r (+160 Str)
• |cffffd100Yellow:|r |cffa335eeMystic Sun's Radiance|r (+320 PvP Resilience) or |cffa335eeFractured Sun's Radiance|r (+320 Mastery)
• |cff4488ffBlue:|r |cffa335eeSolid River's Heart|r (+240 Stamina)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeDancing Steel|r (+1,650 Str proc for huge Vengeance Word of Glory & Sacred Shield AP scaling) or |cffa335eeRiver's Song|r (+1,650 Dodge proc). Shield: |cffa335eeGreater Parry|r. Shoulders: |cffa335eeGreater Ox Horn Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeSuperior Stamina|r. Bracers: |cffa335eeMajor Dodge|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeIronscale Leg Armor|r. Boots: |cffa335eePandaren's Step|r (Movement Speed + Mastery).
• |cff00ff88Professions:|r |cff00ccffEngineering|r (Nitro Boosts belt sprint + Goblin Glider parachute for WSG / Twin Peaks roof leaps!) + |cff00ccffBlacksmithing|r (2 extra sockets = +480 Stam / +640 Resilience) or |cff00ccffJewelcrafting|r (2x +320 Stam Serpent's Eyes).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & RBG / ARENA COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Speed of Light|r (+70% sprint for 8s on 45s CD — fastest flag burst movement!) or |cffffd100Pursuit of Justice|r (+15–30% passive speed with 3 Holy Power banked).
• |cffffd100T2 (Lv.30):|r |cffffd100Fist of Justice|r (6s ranged stun on 30s CD — core peel & base capper lockdown!).
• |cffffd100T3 (Lv.45):|r |cffffd100Sacred Shield|r (30s absorb shield refreshing every 6s — scales massively with Vengeance AP in RBGs!) or |cffffd100Eternal Flame|r.
• |cffffd100T4 (Lv.60):|r |cffffd100Clemency|r (2 charges of |cffffd100Hand of Freedom|r, |cffffd100Hand of Sacrifice|r, and |cffffd100Hand of Protection|r — mandatory for Flag Carrying!).
• |cffffd100T5 (Lv.75):|r |cffffd100Holy Avenger|r (3 Holy Power per Crusader Strike/Judgment for continuous Shield of the Righteous + Word of Glory spam!) or |cffffd100Divine Purpose|r.
• |cffffd100T6 (Lv.90):|r |cffffd100Execution Sentence|r (huge Vengeance-scaled self-heal or ranged execute) or |cffffd100Light's Hammer|r (AoE slow + heal in flag room).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Dazing Shield|r (Avenger's Shield slows 3 targets by 50% for 10s + silences primary target for 3s — mandatory!), |cffa335eeGlyph of Word of Glory|r (+9% damage after WoG), |cffa335eeGlyph of Divine Protection|r (20% physical + 20% magic DR).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cffcc88ff[Rated BG]|r Base Defender (Arathi Basin / Battle for Gilneas / Deepwind Gorge):|r #1 Node Defender in MoP 5.4.8 — throw |cffffd100Avenger's Shield|r (30-yard range, bounces to 3 targets + silences!) to interrupt flag caps from afar while surviving 1v3!
• |cffffd100|cffcc88ff[Rated BG]|r Flag Carrier (Warsong Gulch / Twin Peaks):|r Double Clemency Hand of Freedom + Emancipate + Speed of Light makes you impossible to slow!]=],
[3] = [=[|cffffd100HOW TO PLAY: VENGEANCE SCALING, SHIELD OF THE RIGHTEOUS & FLAG ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Flag Pick / Base Clash):|r
  1. Activate |cffffd100Righteous Fury|r & |cffffd100Seal of Insight|r (passive healing on every melee swing!) -> cast |cffffd100Sacred Shield|r -> throw |cffffd100Avenger's Shield|r (3s silence + 50% AoE slow on 3 targets!).
  2. Build 3 Holy Power rapidly using |cffffd100Crusader Strike|r, |cffffd100Judgment|r, and |cffffd100Grand Crusader|r Avenger's Shield resets.
• |cffffd100[SUSTAINED SURVIVAL] Active Mitigation & Vengeance Word of Glory:|r
  1. |cff00ccffVs. Melee Trains (Warriors/Rogues/DKs):|r Spend 3 Holy Power on |cffffd100Shield of the Righteous|r (-45% physical damage taken for 3s + stacks +20% next Word of Glory healing via Bastion of Glory up to 5 stacks!).
  2. |cff00ccffAt 5 Stacks of Bastion of Glory (or vs. Magic Bursts):|r Spend 3 Holy Power on |cffffd100Word of Glory|r — amplified by 5-stack Bastion of Glory (+100%) + Vengeance AP, this heals for **50%+ of your entire HP bar** in 1 instant GCD!
• |cffffd100[RBG] Node Defense & Stealth Detection:|r Keep |cffffd100Consecration|r + |cffffd100Hammer of the Righteous|r ticking around the flag so Rogues/Druids cannot sap-cap!]=],
[4] = [=[|cffffd100FREEDOM KITING, DIMINISHING RETURNS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[MOBILITY] Clemency Double-Freedom Flag Rule (#1 Gladiator Prot Skill):|r With |cffffd100Clemency|r, you hold **2 charges of Hand of Freedom** + |cffffd100Speed of Light|r + |cffffd100Emancipate|r (spammable root/snare break!).
  1. |cffff6666CRITICAL FLAG WARNING:|r NEVER cast |cffffd100Hand of Protection|r or |cffffd100Divine Shield (Bubble)|r while carrying the flag — both drop the flag immediately! Use them ONLY when defending a node in Arathi Basin / Gilneas / Deepwind Gorge!
• |cffffd100[DR] Caster Shutdown & Base Cap Stall Chains:|r
  1. |cff00ccffSilence DR:|r |cffffd100Avenger's Shield|r (3s ranged silence) shares DR with Strangulate and Priest Silence — pair it with |cffffd100Rebuke|r (4s kick) to shut down enemy healers!
  2. |cff00ccffStun & Disorient DR:|r Chain |cffffd100Avenger's Shield|r (3s silence) -> |cffffd100Fist of Justice|r (6s stun) -> |cffffd100Blinding Light|r (6s AoE disorient) to stall node caps for **15+ seconds**!
• |cffffd100[DEFENSE] Cooldown Rotation (High Flag Carrier Debuff Stacks):|r
  1. |cff33ff66Wave 1 — Initial Push:|r Pop |cffffd100Divine Protection|r (1m CD — -40% magic or -20%/-20% glyphed) + |cffffd100Sacred Shield|r + |cffffd100Shield of the Righteous|r.
  2. |cff33ff66Wave 2 — Heavy Burst (Shadow Blades / Recklessness / Chaos Bolt):|r Pop |cffffd100Ardent Defender|r (-20% damage taken + cheat-death heal if reduced to 0 HP!) + |cffffd100Avenging Wrath|r (+20% Word of Glory & Sacred Shield scaling!).
  3. |cff33ff66Wave 3 — 5+ Flag Carrier Debuff Stacks:|r Combine |cffffd100Guardian of Ancient Kings|r (-50% ALL damage taken for 12s!) + |cffffd100Battlemaster Trinket|r -> 5-stack Bastion |cffffd100Word of Glory|r + |cffffd100Execution Sentence|r!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (PROTECTION PALADIN)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. Emergency Guardian of Ancient Kings + Battlemaster Trinket:
|cff66ccff#showtooltip Guardian of Ancient Kings|r
|cff66ccff/cast Guardian of Ancient Kings|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r

• 2. Self / Mouseover Hand of Freedom (2 Charges via Clemency):
|cff66ccff#showtooltip Hand of Freedom|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Hand of Freedom|r

• 3. Focus / Mouseover Avenger's Shield Silence + Slow:
|cff66ccff#showtooltip Avenger's Shield|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Avenger's Shield|r

• 4. Focus / Mouseover Fist of Justice (6s Ranged Stun):
|cff66ccff#showtooltip Fist of Justice|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Fist of Justice|r

• 5. Focus / Mouseover Rebuke Interrupt:
|cff66ccff#showtooltip Rebuke|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Rebuke|r

• 6. Mouseover Cleanse Dispel:
|cff66ccff#showtooltip Cleanse|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Cleanse|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (PROTECTION PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Scaled Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Choker of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Scaled Shoulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cloak of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Scaled Chestpiece|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armplates of Proficiency|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Scaled Gauntlets|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Girdle of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Scaled Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Greaves of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Signet of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Signet of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (All Races):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(CC Break — Human uses Badge of Victory)|r
• |cffffd100Trinket 2 (Flag Carrier):|r |cffa335eePrideful Gladiator's Emblem of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Battlemaster HP Use — +2600 PvP Power 2-Set)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Slicer|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Dancing Steel)|r
• |cffffd100Shield:|r |cffa335eePrideful Gladiator's Shield Wall|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Greater Parry)|r]=]
}

TG.TwinStarPvPGuides["PALADIN_Retribution"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (RETRIBUTION PVP — ARENA & RBG)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Strength > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > PvP Power > Mastery > Crit > Haste.
• |cff66ccffWhy Mastery Dominates S15 Retribution:|r |cff00ccffMastery (Hand of Light)|r adds massive extra Holy damage (bypassing 100% of enemy plate armor!) to |cffffd100Templar's Verdict|r, |cffffd100Crusader Strike|r, and |cffffd100Hammer of Wrath|r during Avenging Wrath + Guardian burst windows! |cff00ccff3.00% Hit & Expertise|r guarantees Fist of Justice, Rebuke, and Templar's Verdict never miss or get dodged.
• |cffcc88ffRacial & Gear Notes:|r Human/Dwarf with matching weapon racial needs only |cff00ccff680 Expertise|r (2.00%); Draenei needs only |cff00ccff680 Hit|r (2.00%). Human equips 2x Prideful DPS trinkets (Badge + Insignia); other races pair Medallion + Insignia/Badge for the |cff33ff66+2,600 PvP Power|r 2-set bonus.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeBold Primordial Ruby|r (+160 Str)
• |cffffd100Yellow:|r |cffa335eeKeen Vermilion Onyx|r (+80 Str / +160 Mastery)
• |cff4488ffBlue:|r |cffa335eeEtched Imperial Amethyst|r (+80 Str / +160 Hit) or |cffa335eeRadiant Wild Jade|r (+160 PvP Power / +160 Mastery)

• |cff66ccffEnchants:|r 2H Weapon: |cffa335eeDancing Steel|r (+1,650 Str proc — boosts both burst & Selfless Healer Flash of Light!). Shoulders: |cffa335eeGreater Tiger Fang Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeExceptional Strength|r. Gloves: |cffa335eeSuper Strength|r. Legs: |cffa335eeAngerhide Leg Armor|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffBlacksmithing|r (2 extra sockets = +320 Str) + |cff00ccffEngineering|r (Synapse Springs +1,920 Str on-use for Wings burst + Nitro Boosts in BGs) or |cff00ccffTailoring|r (Swordguard Embroidery +4,000 AP cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Emancipate|r (spammable root/snare break in Seal of Justice — mandatory for sticking to Mages/Druids/Hunters!) or |cffffd100Pursuit of Justice|r (+15–30% passive speed).
• |cffffd100T2 (Lv.30):|r |cffffd100Fist of Justice|r (6s ranged stun on 30s CD — core setup & peel tool!) or |cffffd100Repentance|r (6s CC if running with a Warrior/DK who lacks non-DR CC).
• |cffffd100T3 (Lv.45):|r |cffffd100Selfless Healer|r (at 3 stacks, |cffffd100Flash of Light|r is instant, zero-mana, and heals teammates for +60% — mandatory in 2v2/3v3 & RBG!).
• |cffffd100T4 (Lv.60):|r |cffffd100Clemency|r (2 charges of |cffffd100Hand of Freedom|r, |cffffd100Hand of Sacrifice|r, and |cffffd100Hand of Protection|r — God-tier utility!).
• |cffffd100T5 (Lv.75):|r |cffffd100Sanctified Wrath|r (+50% Avenging Wrath duration = 30s Wings + Hammer of Wrath usable on ANY HP target every 3s!) or |cffffd100Holy Avenger|r (front-loaded 18s burst).
• |cffffd100T6 (Lv.90):|r |cffffd100Execution Sentence|r (huge 10-second delayed burst nuke that detonates right as healer CC ends!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Templar's Verdict|r (-10% all damage taken for 6s after every TV — near-permanent 10% wall!), |cffa335eeGlyph of Hand of Sacrifice|r (removes self-damage), |cffa335eeGlyph of Mass Exorcism|r (melee AoE Exorcism + breaks stealth) or |cffa335eeGlyph of Burden of Guilt|r (Judgment slows 50% for 2s).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[1v1 / 2v2 Arena]|r Best Comps:|r |cffffd100Ret Paladin + MM or BM Hunter / Sub Rogue / Disc Priest|r (unmatched Selfless Healer off-healing + 30s Wings pressure).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100PHP / Cupid Cleave|r (Retribution Paladin / MM Hunter / Disc Priest — #1 S15 Ret Comp!), |cffffd100Vanguard Cleave|r (Retribution Paladin / Unholy DK / Disc Priest or Resto Druid), |cffffd100Ret / Arms Warrior / Healer|r.
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight & Base Role:|r Elite 1v1 Base Assaulter / Defender (Bubbles + Wings + Selfless Healer) & flag escort (2x Freedom + 2x BoP + 2x Sacrifice!).]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, SANCTIFIED WRATH WINGS & KILL ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Inquisition & Ancient Power Setup):|r
  1. Activate |cffffd100Seal of Truth|r (or |cffffd100Seal of Justice|r for passive 50% melee snare!) -> build 3 Holy Power with |cffffd100Crusader Strike|r + |cffffd100Judgment|r + |cffffd100Exorcism|r -> activate |cffffd100Inquisition|r (+30% Holy damage & +10% Crit for 30s!).
  2. Pool **5 Holy Power** and 3 stacks of |cffffd100Selfless Healer|r before committing your Wings burst.
• |cffffd100[BURST & KILL WINDOW] Gladiator 30-Second Wings Kill Sequence:|r
  1. Lock enemy healer with |cffffd100Fist of Justice|r (6s ranged stun) -> chain |cffffd100Blinding Light|r (6s AoE disorient) or partner CC (Trap / Fear / Cyclone).
  2. Cast |cffffd100Execution Sentence|r on kill target FIRST (takes 10s to build up and detonates for a massive 140k+ Holy crit!).
  3. Pop |cffffd100Avenging Wrath|r + |cffffd100Guardian of Ancient Kings|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  4. Alternate |cffffd100Hammer of Wrath|r (usable at 100% HP every 3s during Sanctified Wrath!) -> 3–5 HP |cffffd100Templar's Verdict|r -> |cffffd100Crusader Strike|r -> |cffffd100Judgment|r -> |cffffd100Exorcism|r while keeping |cffffd100Hand of Freedom|r active!]=],
[4] = [=[|cffffd100SELFLESS HEALER, DIMINISHING RETURNS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[SUPPORT] Selfless Healer & Clemency Mastery (#1 Gladiator Ret Skill):|r In MoP 5.4.8, a Gladiator Retribution Paladin wins games by keeping their team alive while Wings is on cooldown:
  1. |cff00ccff3-Stack Instant Flash of Light:|r Every 3 Judgments gives 3 stacks of |cffffd100Selfless Healer|r — cast instant, zero-mana |cffffd100Flash of Light|r on your healer or partner whenever they drop below 70% HP (heals for 120k–160k+ crit!).
  2. |cff00ccffPre-Sacrifice Healer CC:|r Use |cffffd100Hand of Sacrifice|r (2 charges via Clemency!) on your healer right before Polymorph, Freezing Trap, or Fear lands on them — transfers damage and keeps them alive through full CC chains!
  3. |cff00ccffHand of Protection Peels:|r Strip physical stuns (Kidney Shot / Storm Bolt) and Warrior/Rogue burst off teammates with |cffffd100Hand of Protection|r (2 charges).
• |cffffd100[DR] Diminishing Returns & Healer Lockdown:|r
  1. |cff00ccffStun DR:|r |cffffd100Fist of Justice|r (6s stun on 30s CD) shares Stun DR with Kidney Shot, Storm Bolt, and Asphyxiate — never overlap it with partner stuns!
  2. |cff00ccffDisorient DR:|r Chain |cffffd100Fist of Justice|r (6s stun) -> |cffffd100Blinding Light|r (6s AoE disorient) -> |cffffd100Rebuke|r (4s kick) for **16 seconds of solo healer shutdown**!
• |cffffd100[DEFENSE] Cooldown Rotation (Never Overlap!):|r
  1. |cff33ff66Permanent -10% Wall:|r Maintain |cffffd100Glyph of Templar's Verdict|r (-10% all damage taken for 6s after every TV) + |cffffd100Sacred Shield|r.
  2. |cff33ff66Incoming Burst Swap:|r Pop |cffffd100Divine Protection|r (1m CD — -40% magic or -20%/-20% glyphed) + |cffffd100Devotion Aura|r (6s Silence/Interrupt immunity for whole team!).
  3. |cff33ff66Final Life-Saver:|r Save |cffffd100Divine Shield (Bubble)|r for when your healer is locked in full CC and you have zero defensives left!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (RETRIBUTION PALADIN)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Avenging Wrath + Guardian + Trinket + Gloves + Hammer of Wrath:
|cff66ccff#showtooltip Avenging Wrath|r
|cff66ccff/cast Avenging Wrath|r
|cff66ccff/cast Guardian of Ancient Kings|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Hammer of Wrath|r

• 2. Focus / Mouseover Fist of Justice (6s Ranged Stun):
|cff66ccff#showtooltip Fist of Justice|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Fist of Justice|r

• 3. Focus / Mouseover Rebuke Interrupt:
|cff66ccff#showtooltip Rebuke|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Rebuke|r

• 4. Mouseover Selfless Healer Flash of Light (Instant Off-Heal):
|cff66ccff#showtooltip Flash of Light|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Flash of Light|r

• 5. Mouseover Hand of Sacrifice / Freedom (Shift = Freedom):
|cff66ccff#showtooltip Hand of Sacrifice|r
|cff66ccff/cast [mod:shift,@mouseover,help,nodead][mod:shift,@player] Hand of Freedom; [@mouseover,help,nodead][] Hand of Sacrifice|r

• 6. Emergency Divine Shield (Bubble) + Cancelaura Toggle:
|cff66ccff#showtooltip Divine Shield|r
|cff66ccff/stopcasting|r
|cff66ccff/cancelaura Divine Shield|r
|cff66ccff/cast Divine Shield|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (RETRIBUTION PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Scaled Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Choker of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Scaled Shoulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cloak of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Scaled Chestpiece|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armplates of Proficiency|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Scaled Gauntlets|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Girdle of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Scaled Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Greaves of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Signet of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Signet of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Victory)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Victory|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Str — Human pairs with Badge of Victory)|r
• |cffffd100Weapon (2H):|r |cffa335eePrideful Gladiator's Greatsword|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Dancing Steel)|r]=]
}

TG.TwinStarPvPGuides["PRIEST_Discipline"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (DISCIPLINE PVP — TIER 1 HEALER)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > Spirit (until ~8,500–10,500 mana regen) > Crit > Mastery > PvP Power > Haste.
• |cff66ccffWhy Crit + Mastery Dominate S15 Discipline:|r |cff00ccffDivine Aegis|r places a massive absorb shield on every critical heal (|cffffd100Penance|r, |cffffd100Prayer of Mending|r, |cffffd100Flash Heal|r), while |cff00ccffMastery (Shield Discipline)|r amplifies both direct healing AND all absorb shields (|cffffd100Power Word: Shield|r + |cffffd100Spirit Shell|r)! Note: Spiritual Precision converts Spirit into 100% Spell Hit passively — zero Hit rating is needed!

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience) or |cffa335eeRevitalizing Primal Diamond|r (Int +3% Crit heal)
• |cffff4444Red:|r |cffa335eeBrilliant Primordial Ruby|r (+160 Int)
• |cffffd100Yellow:|r |cffa335eePotent Vermilion Onyx|r (+80 Int / +160 Crit) or |cffa335eeMystic Sun's Radiance|r (+320 Resilience vs. double melee)
• |cff4488ffBlue:|r |cffa335eePurified Imperial Amethyst|r (+80 Int / +160 Spirit) or |cffa335eeMysterious Imperial Amethyst|r (+80 Int / +160 PvP Power)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int + Spirit proc). Off-Hand: |cffa335eeMajor Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Intellect|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeGreater Pearlescent Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffBlacksmithing|r (2 extra sockets = +320 Int / +640 Resilience) + |cff00ccffTailoring|r (Darkglow Embroidery +3,000 Spirit proc) or |cff00ccffEngineering|r (Synapse Springs +1,920 Int burst healing + Nitro Boosts in BGs).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Psyfiend|r (drops a totem that casts instant ranged Fear on enemy healer/DPS — God-tier for Jungle/Thug CC chains!) or |cffffd100Dominate Mind|r (Mind Control enemy off ledges or peel burst).
• |cffffd100T2 (Lv.30):|r |cffffd100Angelic Feather|r (3 charges of +80% sprint feathers for you & your melee/hunter partners — mandatory!).
• |cffffd100T3 (Lv.45):|r |cffffd100Solace and Insanity|r (instant Power Word: Solace restores 1% mana every 10s + builds Evangelism stacks without casting!) or |cffffd100From Darkness, Comes Light|r (free instant Surge of Light Flash Heals).
• |cffffd100T4 (Lv.60):|r |cffffd100Desperate Prayer|r (instant 30% max HP self-heal off GCD — best anti-swap button) or |cffffd100Angelic Bulwark|r (auto-shield below 30% HP).
• |cffffd100T5 (Lv.75):|r |cffffd100Twist of Fate|r (+15% healing & damage for 10s whenever you heal/damage a target below 35% HP — huge uptime!) or |cffffd100Power Infusion|r (+20% Haste & -20% mana cost).
• |cffffd100T6 (Lv.90):|r |cffffd100Halo|r (massive 30-yard AoE burst heal + stealth break in RBG/3v3) or |cffffd100Cascade|r (smart bouncing heal around pillars).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Penance|r (allows casting Penance while moving — mandatory!), |cffa335eeGlyph of Weakened Soul|r (-2s Weakened Soul debuff for faster Power Word: Shield spam), |cffa335eeGlyph of Purify|r (heals 5% max HP on successful dispel) or |cffa335eeGlyph of Inner Sanctum|r (-6% magic damage taken in Inner Fire).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Disc Priest + Sub Rogue / Feral Druid / BM or Survival Hunter|r (offensive Purge + Fear + Atonement kill pressure!).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Jungle Cleave|r (Feral Druid / MM Hunter / Disc Priest — #1 S15 Disc Comp!), |cffffd100Thug Cleave|r (Sub Rogue / MM Hunter / Disc Priest), |cffffd100PHP / Cupid Cleave|r (Ret Paladin / MM Hunter / Disc Priest).
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight Healer:|r Premier Shield & Barrier Healer (Spirit Shell + Power Word: Barrier + Mass Dispel!).]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, ARCHANGEL BURST & SPIRIT SHELL WALLS|r

• |cffffd100[OPENER] First 10 Seconds (Shields & Evangelism Stacking):|r
  1. Maintain |cffffd100Inner Fire|r -> pre-shield your entire team with |cffffd100Power Word: Shield|r + |cffffd100Prayer of Mending|r before combat starts -> drop |cffffd100Angelic Feather|r behind your pillar!
  2. Weave |cffffd100Power Word: Solace|r + |cffffd100Holy Fire|r + |cffffd100Penance|r to build **5 stacks of Evangelism** (+25% healing via Archangel!) while adding offensive pressure!
• |cffffd100[BURST HEALING] Emergency Save (When Teammate Drops Below 45%):|r
  1. Pop |cffffd100Archangel|r (at 5 stacks = +25% healing for 18s!) + |cffffd100Inner Focus|r (next Flash Heal / Greater Heal is 100% Crit + 5s interrupt/silence immunity!).
  2. Cast |cffffd100Power Word: Shield|r -> |cffffd100Penance|r (while moving!) -> |cffffd100Inner Focus + Flash Heal|r (guaranteed Divine Aegis shield!) -> |cffffd100Void Shift|r (swaps HP percentages with your dying teammate if they are about to die!).
• |cffffd100[PRE-BURST WALL] Spirit Shell (3v3 & RBG Teamfights):|r Before enemy burst lands, pop |cffffd100Spirit Shell|r + |cffffd100Archangel|r -> cast |cffffd100Prayer of Healing|r x2 to stack massive absorb shields on your entire team!]=],
[4] = [=[|cffffd100SHADOW WORD: DEATH CC DODGING, DR & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[CC BREAK] Shadow Word: Death Backlash Trick (#1 Gladiator Priest Skill):|r |cffffd100Shadow Word: Death|r deals backlash damage to you 0.5 seconds after cast if the target doesn't die — time it right as a Mage finishes |cffffd100Polymorph|r, a Hunter lands |cffffd100Freezing Trap|r, or a Druid casts |cffffd100Cyclone / Blind|r so the backlash damage **instantly breaks your CC**!
• |cffffd100[DR] Offensive Fear Chains & Purge Lockdown:|r
  1. |cff00ccffFear DR:|r |cffffd100Psychic Scream|r (8s AoE Fear) and |cffffd100Psyfiend|r (ranged Fear) share Fear DR (8s -> 4s -> 2s -> Immune for 18s) — separate from |cffffd100Dominate Mind|r (Mind Control) and partner Stuns/Traps!
  2. |cff00ccffOffensive Dispel Magic:|r Spam |cffffd100Dispel Magic|r on your team's kill target to strip |cffffd100Hand of Freedom|r, |cffffd100Power Word: Shield|r, |cffffd100Nature's Swiftness|r, and |cffffd100Ice Barrier|r during kill windows!
• |cffffd100[DEFENSE] Two-School Advantage & Cooldown Rotation:|r
  1. |cff33ff66Two-School Split:|r Discipline splits **Holy** (healing) and **Shadow** (Psychic Scream, Fade, Void Shift, Spectral Guise) — if kicked on Holy, immediately use Shadow abilities!
  2. |cff33ff66Incoming Burst Swap:|r Drop |cffffd100Power Word: Barrier|r (-25% all damage taken + zero cast pushback) + |cffffd100Pain Suppression|r (-40% damage taken — usable while stunned!) + |cffffd100Desperate Prayer|r (30% instant heal) + |cffffd100Spectral Guise|r (drops target/stealths out of casts!).]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (DISCIPLINE PRIEST)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. Shadow Word: Death CC-Break (Focus / Nearest Enemy):
|cff66ccff#showtooltip Shadow Word: Death|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Shadow Word: Death|r

• 2. Instant Inner Focus + Mouseover Flash Heal (Interrupt-Immune Crit):
|cff66ccff#showtooltip Inner Focus|r
|cff66ccff/cast Inner Focus|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Flash Heal|r

• 3. Mouseover Pain Suppression (Usable While Stunned!):
|cff66ccff#showtooltip Pain Suppression|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Pain Suppression|r

• 4. Mouseover Purify (Friendly Dispel) / Dispel Magic (Enemy Purge):
|cff66ccff#showtooltip|r
|cff66ccff/cast [@mouseover,help,nodead] Purify; [@mouseover,harm,nodead][@focus,harm,nodead][] Dispel Magic|r

• 5. Self-Cast Angelic Feather (Drops Instantly Under Your Feet):
|cff66ccff#showtooltip Angelic Feather|r
|cff66ccff/cast [@player] Angelic Feather|r

• 6. Emergency Void Shift HP Swap (Mouseover):
|cff66ccff#showtooltip Void Shift|r
|cff66ccff/cast [@mouseover,help,nodead][] Void Shift|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (DISCIPLINE PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Satin Hood|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Pendant of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Satin Mantle|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Drape of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Satin Robe|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Cuffs of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Satin Gloves|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Cord of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Satin Leggings|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Treads of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Band of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Band of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Insignia/Badge of Dominance)|r
• |cffffd100Trinket 2 (Healer Proc):|r |cffa335eePrideful Gladiator's Insignia of Dominance|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Int — or Emblem of Tenacity Battlemaster)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Gavel|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Jade Spirit)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Reprieve|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Major Intellect)|r]=]
}

TG.TwinStarPvPGuides["PRIEST_Holy"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (HOLY PRIEST PVP — ARENA & RBG)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > Spirit (until ~8,500–10,500 mana regen) > |cff00ccffHaste (4,721 Renew Breakpoint)|r > Mastery > PvP Power > Crit.
• |cff66ccffWhy Haste + Mastery Dominate S15 Holy Priest:|r |cff00ccff4,721 Haste|r gives +1 extra tick on |cffffd100Renew|r (your primary instant HoT while kiting!), while |cff00ccffMastery (Echo of Light)|r adds a 6-second rolling HoT on every direct heal! Note: Spiritual Precision converts Spirit into 100% Spell Hit passively — zero Hit rating is needed so Holy Word: Chastise, Psychic Scream, and Mind Control never miss!

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience) or |cffa335eeRevitalizing Primal Diamond|r (Int +3% Crit heal)
• |cffff4444Red:|r |cffa335eeBrilliant Primordial Ruby|r (+160 Int)
• |cffffd100Yellow:|r |cffa335eeReckless Vermilion Onyx|r (+80 Int / +160 Haste) or |cffa335eeMystic Sun's Radiance|r (+320 Resilience vs. double melee)
• |cff4488ffBlue:|r |cffa335eePurified Imperial Amethyst|r (+80 Int / +160 Spirit) or |cffa335eeMysterious Imperial Amethyst|r (+80 Int / +160 PvP Power)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int + Spirit proc). Off-Hand: |cffa335eeMajor Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Intellect|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeGreater Haste|r. Legs: |cffa335eeGreater Pearlescent Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffBlacksmithing|r (2 extra sockets = +320 Int / +640 Resilience) + |cff00ccffTailoring|r (Darkglow Embroidery +3,000 Spirit proc) or |cff00ccffEngineering|r (Synapse Springs +1,920 Int burst healing + Nitro Boosts in BGs).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Psyfiend|r (drops a totem casting instant ranged Fear — chains directly out of Holy Word: Chastise!) or |cffffd100Dominate Mind|r (Mind Control enemy off ledges or peel burst).
• |cffffd100T2 (Lv.30):|r |cffffd100Angelic Feather|r (3 charges of +80% sprint feathers for you & your partners — mandatory!).
• |cffffd100T3 (Lv.45):|r |cffffd100From Darkness, Comes Light|r (Renew & Prayer of Mending ticks grant free instant |cffffd100Surge of Light|r Flash Heals — huge instant healing on the move!).
• |cffffd100T4 (Lv.60):|r |cffffd100Desperate Prayer|r (instant 30% max HP self-heal off GCD — best anti-swap button) or |cffffd100Angelic Bulwark|r.
• |cffffd100T5 (Lv.75):|r |cffffd100Twist of Fate|r (+15% healing & damage for 10s whenever you heal/damage a target below 35% HP — massive uptime!) or |cffffd100Divine Insight|r (instant Prayer of Mending resets).
• |cffffd100T6 (Lv.90):|r |cffffd100Halo|r (massive 30-yard AoE burst heal + stealth break in RBG/3v3) or |cffffd100Cascade|r (smart bouncing heal around pillars).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Purify|r (heals 5% max HP on successful dispel — mandatory!), |cffa335eeGlyph of Deep Wells|r (+2 extra Lightwell charges for automatic passive healing while you sit in CC!), |cffa335eeGlyph of Renew|r (+33% healing per tick) or |cffa335eeGlyph of Inner Sanctum|r (-6% magic damage taken).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Holy Priest + Sub Rogue / Feral Druid / BM or Survival Hunter|r (30-yard ranged Chastise stun -> Fear setup!).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100RMP / WMP / Jungle / KFC|r (aggressive 3v3 comps love Holy Priest's instant ranged Chastise stun into Psychic Scream!).
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight Healer:|r Premier AoE Teamfight Healer (Lightwell + Circle of Healing + Cascade/Halo + Divine Hymn!).]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, CHAKRA SERENITY & BURST HEALING|r

• |cffffd100[OPENER] First 10 Seconds (Lightwell & Renew Blanketing):|r
  1. Activate |cffffd100Chakra: Serenity|r (single-target heals refresh Renew automatically!) and drop |cffffd100Lightwell|r behind your pillar BEFORE the gates open (auto-heals teammates below 50% HP even while you are in Polymorph/Cyclone!).
  2. Roll |cffffd100Renew|r + |cffffd100Prayer of Mending|r + |cffffd100Power Word: Shield|r across your team -> spend |cffffd100Surge of Light|r procs on free instant |cffffd100Flash Heal|r!
• |cffffd100[BURST HEALING] Emergency Save (When Teammate Drops Below 40%):|r
  1. Hit |cffffd100Holy Word: Serenity|r (10s CD instant heal + grants +25% Crit chance on target for 6s!) -> cast |cffffd100Flash Heal|r -> |cffffd100Circle of Healing|r -> |cffffd100Halo|r.
  2. |cff33ff66Teammate Stunned at 25% HP Against Full Enemy CDs:|r Pop |cffffd100Guardian Spirit|r (+60% healing received + prevents death by sacrificing itself for a 50% HP heal!) or |cffffd100Void Shift|r (swaps HP percentages with your dying ally, then immediately hit |cffffd100Desperate Prayer|r on yourself!).]=],
[4] = [=[|cffffd100CHASTISE -> FEAR COMBO, DIMINISHING RETURNS & SURVIVAL|r

• |cffffd100[DR] Holy Word: Chastise -> Psychic Scream Setup (#1 Gladiator Holy Priest Skill):|r In |cffffd100Chakra: Serenity|r, |cffffd100Holy Word: Chastise|r becomes a **30-yard instant 3-second stun/incap**!
  1. |cff00ccffIncap / Stun -> Fear DR (Zero Overlap!):|r Hit enemy healer with |cffffd100Holy Word: Chastise|r (3s) from 30 yards -> sprint in with |cffffd100Angelic Feather|r -> land |cffffd100Psychic Scream|r (8s Fear) -> drop |cffffd100Psyfiend|r (4s Fear) for **15 seconds of solo healer lockdown**!
• |cffffd100[CC BREAK] Shadow Word: Death Backlash Trick:|r Time |cffffd100Shadow Word: Death|r backlash damage right as a Mage finishes |cffffd100Polymorph|r, a Hunter lands |cffffd100Freezing Trap|r, or a Druid casts |cffffd100Cyclone / Blind|r so the backlash damage instantly breaks your CC!
• |cffffd100[DEFENSE] Two-School Advantage & Surviving Melee Swaps:|r
  1. |cff33ff66Two-School Split:|r Holy Priest splits **Holy** (healing + Chastise) and **Shadow** (Psychic Scream, Fade, Void Shift, Spectral Guise) — if kicked on Holy, immediately use Shadow abilities!
  2. |cff33ff66Escape & Wall Rotation:|r Drop target/stealth out of casts with |cffffd100Spectral Guise|r + sprint around pillars with |cffffd100Angelic Feather|r, saving |cffffd100Guardian Spirit|r + |cffffd100Desperate Prayer|r for lethal burst windows!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (HOLY PRIEST)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. Focus / Mouseover Holy Word: Chastise (30-Yard Instant Stun/Incap):
|cff66ccff#showtooltip Holy Word: Chastise|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Holy Word: Chastise|r

• 2. Shadow Word: Death CC-Break (Focus / Nearest Enemy):
|cff66ccff#showtooltip Shadow Word: Death|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Shadow Word: Death|r

• 3. Mouseover Guardian Spirit (Death-Save +60% Healing):
|cff66ccff#showtooltip Guardian Spirit|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Guardian Spirit|r

• 4. Mouseover Purify (Friendly Dispel) / Dispel Magic (Enemy Purge):
|cff66ccff#showtooltip|r
|cff66ccff/cast [@mouseover,help,nodead] Purify; [@mouseover,harm,nodead][@focus,harm,nodead][] Dispel Magic|r

• 5. Self-Cast Angelic Feather (Drops Instantly Under Your Feet):
|cff66ccff#showtooltip Angelic Feather|r
|cff66ccff/cast [@player] Angelic Feather|r

• 6. Emergency Void Shift HP Swap + Desperate Prayer:
|cff66ccff#showtooltip Void Shift|r
|cff66ccff/cast [@mouseover,help,nodead][] Void Shift|r
|cff66ccff/cast Desperate Prayer|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (HOLY PRIEST PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Satin Hood|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Pendant of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Satin Mantle|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Drape of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Satin Robe|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Cuffs of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Satin Gloves|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Cord of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Satin Leggings|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Treads of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Band of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Band of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Insignia/Badge of Dominance)|r
• |cffffd100Trinket 2 (Healer Proc):|r |cffa335eePrideful Gladiator's Insignia of Dominance|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Int — or Emblem of Tenacity Battlemaster)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Gavel|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Jade Spirit)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Reprieve|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Major Intellect)|r]=]
}

TG.TwinStarPvPGuides["PRIEST_Shadow"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (SHADOW PVP — GODCOMP & RBG KING)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > |cff00ccff6.00% Spell Hit (2,040)|r > |cff00ccffHaste (8,085 or 10,124 Breakpoint)|r > PvP Power > Mastery > Crit.
• |cff66ccffWhy Haste Dominates S15 Shadow:|r |cff00ccff8,085 Haste|r (+1 extra tick on |cffffd100Devouring Plague|r, |cffffd100Vampiric Touch|r, and |cffffd100Shadow Word: Pain|r with 5% raid aura) or |cff00ccff10,124 Haste|r accelerates Vampiric Touch/Psychic Horror casts and generates rapid Divine Insight Mind Blast resets! Note: Spirit counts 1:1 as Spell Hit via Spiritual Precision!

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeBrilliant Primordial Ruby|r (+160 Int)
• |cffffd100Yellow:|r |cffa335eeReckless Vermilion Onyx|r (+80 Int / +160 Haste) or |cffa335eeQuick Sun's Radiance|r (+320 Haste)
• |cff4488ffBlue:|r |cffa335eePurified Imperial Amethyst|r (+80 Int / +160 Spirit/Hit) or |cffa335eeMysterious Imperial Amethyst|r (+80 Int / +160 PvP Power)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int proc). Off-Hand: |cffa335eeMajor Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Intellect|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeGreater Haste|r. Legs: |cffa335eeGreater Cerulean Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffTailoring|r (Lightweave Embroidery +2,000 Int cloak proc for 3-Orb Devouring Plague snapshotting) + |cff00ccffEngineering|r (Synapse Springs +1,920 Int on-use + Nitro Boosts in BGs) or |cff00ccffBlacksmithing|r (2 extra sockets = +320 Int / Haste).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Psyfiend|r (drops a totem casting instant ranged Fear — chains directly out of Psychic Horror & Silence!) or |cffffd100Dominate Mind|r.
• |cffffd100T2 (Lv.30):|r |cffffd100Phantasm|r (Fade breaks all roots/snares + makes you untargetable by ranged attacks for 5s — mandatory in 2v2/3v3!) or |cffffd100Angelic Feather|r (in RBGs).
• |cffffd100T3 (Lv.45):|r |cffffd100From Darkness, Comes Light|r (Vampiric Touch ticks grant free instant |cffffd100Mind Spike|r procs that do NOT remove your DoTs — huge mobile burst!).
• |cffffd100T4 (Lv.60):|r |cffffd100Desperate Prayer|r (instant 30% max HP self-heal usable in Shadowform — best anti-swap button!) or |cffffd100Angelic Bulwark|r.
• |cffffd100T5 (Lv.75):|r |cffffd100Divine Insight|r (Shadow Word: Pain ticks reset Mind Blast CD and make it instant + generate 1 Shadow Orb — mandatory in 3v3 & RBG!).
• |cffffd100T6 (Lv.90):|r |cffffd100Halo|r (massive 30-yard AoE burst damage + stealth break in RBG/3v3) or |cffffd100Cascade|r (smart bouncing pressure around pillars).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Dispersion|r (-15s shorter Dispersion CD = 1.75m CD — mandatory!), |cffa335eeGlyph of Mass Dispel|r (allows Mass Dispel to shatter Ice Block & Divine Shield!), |cffa335eeGlyph of Mind Spike|r (2 instant Mind Spikes make next Mind Blast instant) or |cffa335eeGlyph of Inner Sanctum|r (-6% magic damage taken).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Shadow Priest + Frost Mage / Sub Rogue / Resto Druid|r (3-Orb Devouring Plague + Mass Dispel + Void Shift utility).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Godcomp|r (Frost Mage / Shadow Priest / Resto Druid — #1 S15 Comp!), |cffffd100Shadowplay|r (Affliction Lock / Shadow Priest / Resto Shaman), |cffffd100RPS|r (Sub Rogue / Shadow Priest / Resto Shaman).
• |cffffd100|cffcc88ff[Rated BG]|r #1 Mandatory Rot DPS:|r Essential in every RBG roster (unmatched multi-DoT rot + 0.5s Mass Dispel + Void Shift + Halo!).]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, 3-ORB DEVOURING PLAGUE & KILL ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Multi-DoT & Orb Farming):|r
  1. Blanket |cffffd100Shadow Word: Pain|r and |cffffd100Vampiric Touch|r across ALL 3 enemy targets (generates constant instant |cffffd100Mind Spike|r procs + instant |cffffd100Divine Insight Mind Blast|r resets!).
  2. Build **3 Shadow Orbs** + hold 1–2 instant |cffffd100Mind Spike|r procs before committing your kill window!
• |cffffd100[BURST & KILL WINDOW] Gladiator Godcomp 100-to-0 Sequence:|r
  1. Lock enemy healer with |cffffd100Psychic Horror|r (3s stun + 8s disarm — or |cffffd100Silence|r 5s) -> chain |cffffd100Psychic Scream|r (8s Fear) -> drop |cffffd100Psyfiend|r (4s Fear).
  2. Pop |cffffd100Shadowfiend|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  3. Slam 3-Orb |cffffd100Devouring Plague|r (huge upfront nuke + massive rolling DoT + heals you for 1% max HP per tick!) -> unload instant |cffffd100Mind Spike|r procs -> instant |cffffd100Mind Blast|r -> channel |cffffd100Mind Flay: Insanity|r -> execute below 20% HP with double |cffffd100Shadow Word: Death|r!]=],
[4] = [=[|cffffd100MASS DISPEL, VOID SHIFT, DR & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[SUPPORT] Mass Dispel & Void Shift Mastery (#1 Gladiator Shadow Skill):|r
  1. |cff00ccffMass Dispel Ice Block / Bubble Shatter:|r With |cffffd100Glyph of Mass Dispel|r, cast 0.5s |cffffd100Mass Dispel|r to instantly shatter enemy Mage |cffffd100Ice Block|r or Paladin |cffffd100Divine Shield (Bubble)|r right during your burst — OR Mass Dispel full Polymorph/Ring of Frost/Cyclone off your own healer!
  2. |cff00ccffVoid Shift Life-Swap:|r Swap HP percentages with your dying healer/partner at 15% HP (usable in Shadowform!), then immediately hit |cffffd100Desperate Prayer|r + 3-Orb |cffffd100Devouring Plague|r to heal yourself back to full!
  3. |cff00ccffTeam Off-Healing:|r Roll |cffffd100Prayer of Mending|r + |cffffd100Power Word: Shield|r + |cffffd100Vampiric Embrace|r (+50% single-target damage converted into smart team healing!) during heavy enemy bursts.
• |cffffd100[DR] Diminishing Returns & Healer Lockdown:|r
  1. |cff00ccffStun / Horror DR:|r |cffffd100Psychic Horror|r (3s stun + 8s disarm) shares Stun DR with Deep Freeze, Kidney Shot, and Mighty Bash — use it on the healer or disarm enemy Warriors/Hunters!
  2. |cff00ccffSilence + Fear DR:|r Chain |cffffd100Silence|r (5s) -> |cffffd100Psychic Scream|r (8s Fear) -> |cffffd100Psyfiend|r (4s Fear) for **17 seconds of solo healer lockdown**!
• |cffffd100[DEFENSE] Surviving Melee Trains (Shadow is Primary Target):|r
  1. |cff33ff66Phantasm Root-Break & Kiting:|r Press |cffffd100Fade|r (Phantasm talent) to break roots/snares and kite around pillars while spamming instant |cffffd100Shadow Word: Pain|r and instant procs.
  2. |cff33ff66Dispersion Wall:|r Save |cffffd100Dispersion|r (-90% ALL damage taken for 6s + 36% mana regen — usable while stunned!) strictly for full Kidney Shot / Smoke Bomb or Recklessness/Shadow Blades swaps!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (SHADOW PRIEST)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Shadowfiend + Trinket + Gloves + Devouring Plague:
|cff66ccff#showtooltip Devouring Plague|r
|cff66ccff/cast Shadowfiend|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Devouring Plague|r

• 2. Focus / Mouseover Silence (5s Ranged Silence — Stops Cast):
|cff66ccff#showtooltip Silence|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Silence|r

• 3. Focus / Mouseover Psychic Horror (3s Stun + 8s Disarm):
|cff66ccff#showtooltip Psychic Horror|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Psychic Horror|r

• 4. Shadow Word: Death CC-Break / Execute (Focus / Target):
|cff66ccff#showtooltip Shadow Word: Death|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Shadow Word: Death|r

• 5. Emergency Dispersion + Cancelaura Toggle:
|cff66ccff#showtooltip Dispersion|r
|cff66ccff/stopcasting|r
|cff66ccff/cancelaura Dispersion|r
|cff66ccff/cast Dispersion|r

• 6. Mouseover Void Shift HP Swap + Desperate Prayer:
|cff66ccff#showtooltip Void Shift|r
|cff66ccff/cast [@mouseover,help,nodead][] Void Shift|r
|cff66ccff/cast Desperate Prayer|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (SHADOW PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Satin Hood|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Pendant of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Satin Mantle|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Drape of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Satin Robe|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Cuffs of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Satin Gloves|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Cord of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Satin Leggings|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Treads of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Band of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Band of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Dominance)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Dominance|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Int — Human pairs with Badge of Dominance)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Spellblade|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Jade Spirit)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Reprieve|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Major Intellect)|r]=]
}

TG.TwinStarPvPGuides["ROGUE_Assassination"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (ASSASSINATION PVP — ARENA & RBG)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Agility > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > Mastery > PvP Power > Crit > Haste.
• |cff66ccffWhy Mastery Dominates S15 Assassination:|r |cff00ccffMastery (Potent Poisons)|r boosts all |cffffd100Deadly Poison|r and |cffffd100Envenom|r damage — dealing massive Nature damage that bypasses 100% of enemy plate armor! |cff00ccff3.00% Hit & Expertise|r guarantees Kidney Shot, Blind, Kick, and Gouge never miss or get dodged.
• |cffcc88ffRacial & Gear Notes:|r Human/Dwarf/Orc/Gnome with matching weapon racial needs only |cff00ccff680 Expertise|r (2.00%); Draenei needs only |cff00ccff680 Hit|r (2.00%). Human equips 2x Prideful DPS trinkets (Badge + Insignia); other races pair Medallion + Insignia/Badge for the |cff33ff66+2,600 PvP Power|r 2-set bonus.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeDelicate Primordial Ruby|r (+160 Agi)
• |cffffd100Yellow:|r |cffa335eeAdept Vermilion Onyx|r (+80 Agi / +160 Mastery)
• |cff4488ffBlue:|r |cffa335eeGlinting Imperial Amethyst|r (+80 Agi / +160 Hit) or |cffa335eeAssassination Imperial Amethyst|r (+80 Agi / +160 PvP Power)

• |cff66ccffEnchants & Poisons:|r Daggers (1.80 speed): 2x |cffa335eeDancing Steel|r (+1,650 Agi procs). Poisons: |cffffd100Deadly Poison|r (Lethal) + |cffffd100Crippling Poison|r or |cffffd100Paralytic Poison|r (Non-Lethal). Shoulders: |cffa335eeGreater Tiger Claw Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeGreater Agility|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeShadowleather Leg Armor|r. Boots: |cffa335eeBlurred Speed|r (+140 Agi + Movement Speed).
• |cff00ff88Professions:|r |cff00ccffEngineering|r (Synapse Springs +1,920 Agi on-use burst + Nitro Boosts in BGs) + |cff00ccffBlacksmithing|r (2 extra sockets = +320 Agi) or |cff00ccffTailoring|r (Swordguard Embroidery +4,000 AP cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Subterfuge|r (allows Stealth abilities for 3s after breaking stealth — mandatory for double Cheap Shot / Garrote openers!).
• |cffffd100T2 (Lv.30):|r |cffffd100Nerve Strike|r (reduces target's damage & healing by 50% for 6s after Kidney Shot / Cheap Shot ends — massive peel!) or |cffffd100Combat Readiness|r (vs. double melee trains).
• |cffffd100T3 (Lv.45):|r |cffffd100Elusiveness|r (Feint reduces ALL damage taken by 30% for 5s on a 0s CD — God-tier survival talent in 5.4.8!) or |cffffd100Cheat Death|r (in RBG).
• |cffffd100T4 (Lv.60):|r |cffffd100Shadowstep|r (24s CD teleport behind target — essential for sticking to healers & landing Focus Kidney/Kick!).
• |cffffd100T5 (Lv.75):|r |cffffd100Prey on the Weak|r (+10% damage to your stunned/blinded targets — mandatory for Smoke Bomb kills) or |cffffd100Paralytic Poison|r (4s root/stun utility).
• |cffffd100T6 (Lv.90):|r |cffffd100Marked for Death|r (instant 5 Combo Points on 1m CD, resets on kill — allows instant 5-CP Kidney Shot -> 5-CP Envenom!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Blind|r (removes all DoTs from Blind target — mandatory so Deadly Poison doesn't break Blind!), |cffa335eeGlyph of Smoke Bomb|r (+2s Smoke Bomb duration = 7s LOS isolation), |cffa335eeGlyph of Vendetta|r (+20% Vendetta duration) or |cffa335eeGlyph of Cheap Shot|r (+0.5s Cheap Shot stun).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[1v1 / 2v2 Arena]|r Best Comps:|r |cffffd100Assassination Rogue + Frost or Fire Mage / Disc Priest / Resto Druid|r (Vendetta + Smoke Bomb 100-to-0 bursts).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100RLD / RMD|r (Assassination Rogue / Warlock or Mage / Resto Druid), |cffffd100Thug Cleave|r (Rogue / MM Hunter / Disc Priest).
• |cffffd100|cffcc88ff[Rated BG]|r Base Ninja & Teamfight Role:|r Premier Base Ninja (Sap -> Smoke Bomb cap!) & single-target healer assassin.]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, VENDETTA ENVENOM BURST & ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Subterfuge Gate Opener):|r
  1. Sap enemy healer from Stealth -> open on kill target with |cffffd100Garrote|r (3s silence) + |cffffd100Cheap Shot|r (4s stun via Subterfuge) -> apply 5-CP |cffffd100Rupture|r (triggers Venomous Wounds energy regen!) -> activate |cffffd100Slice and Dice|r.
  2. Build 5 Combo Points with |cffffd100Mutilate|r (or |cffffd100Dispatch|r procs) and keep |cffffd100Envenom|r buff active (+30% poison proc rate).
• |cffffd100[BURST & KILL WINDOW] Gladiator Smoke Bomb + Vendetta Sequence:|r
  1. CC enemy healer with |cffffd100Blind|r (8s — glyphed removes DoTs!) -> chain |cffffd100Sap|r (once out of combat!) or |cffffd100Shadowstep + Kick / Gouge|r.
  2. Stun kill target with 5-CP |cffffd100Kidney Shot|r (6s stun) -> drop |cffffd100Smoke Bomb|r (7s with glyph — blocks healer LOS!).
  3. Pop |cffffd100Vendetta|r (+30% damage on target) + |cffffd100Shadow Blades|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  4. Hit |cffffd100Mutilate|r -> 5-CP |cffffd100Envenom|r -> |cffffd100Marked for Death|r (instant 5 CP!) -> 2nd 5-CP |cffffd100Envenom|r -> |cffffd100Dispatch|r spam below 35% HP!]=],
[4] = [=[|cffffd100FEINT TANKING, DIMINISHING RETURNS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[DEFENSE] Elusiveness Feint Mastery (#1 Gladiator Rogue Skill):|r With |cffffd100Elusiveness|r, pressing |cffffd100Feint|r (20 Energy, zero cooldown!) gives you **-30% ALL damage taken** (both physical and magic!) for 5 seconds. Whenever enemy DPS pop Recklessness, Deep Freeze, Chaos Bolt, or Bestial Wrath on you, press |cffffd100Feint|r every 5 seconds — you become tankier than a plate wearer!
• |cffffd100[DR] Full CC Lockdown Chains & Diminishing Returns:|r
  1. |cff00ccffIncap DR:|r |cffffd100Sap|r (8s -> 4s -> 2s) and |cffffd100Gouge|r (4s) share Incap DR — separate from |cffffd100Blind|r (8s, Disorient DR) and |cffffd100Kidney Shot|r (6s, Stun DR)!
  2. |cff00ccff25-Second Solo Healer Chain:|r |cffffd100Sap|r (8s) -> |cffffd100Blind|r (8s) -> |cffffd100Kidney Shot|r (6s stun) -> |cffffd100Garrote|r (3s silence) = **25 seconds of unbroken healer control**!
• |cffffd100[DEFENSE] Cooldown Rotation & Pillar Resets:|r
  1. |cff33ff66Melee Trains (TSG / Turbo / Kitty):|r Combine |cffffd100Feint|r (-30% ALL DR) + |cffffd100Evasion|r (100% Dodge from front for 10s) + |cffffd100Dismantle|r (8s disarm on enemy Warrior/DK/Hunter!).
  2. |cff33ff66Magic Bursts (Deep Freeze / Chaos Bolt):|r Pop |cffffd100Cloak of Shadows|r (5s 100% spell immunity + clears all magic DoTs/roots).
  3. |cff33ff66Clean Pillar Reset:|r Vanish with |cffffd100Vanish|r + |cffffd100Burst of Speed|r (spammable 70% sprint that breaks all snares!) to eat/restealth behind a pillar!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (ASSASSINATION ROGUE)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Vendetta + Shadow Blades + Trinket + Gloves:
|cff66ccff#showtooltip Vendetta|r
|cff66ccff/cast Vendetta|r
|cff66ccff/cast Shadow Blades|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Mutilate|r

• 2. Focus Shadowstep + Kidney Shot (Instant Healer Stun):
|cff66ccff#showtooltip Kidney Shot|r
|cff66ccff/cast [@focus,harm,nodead][] Shadowstep|r
|cff66ccff/cast [@focus,harm,nodead][] Kidney Shot|r

• 3. Focus / Mouseover Blind (Stops Attack So Auto-Hits Don't Break):
|cff66ccff#showtooltip Blind|r
|cff66ccff/stopattack|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Blind|r

• 4. Focus / Mouseover Kick Interrupt (Stops Cast):
|cff66ccff#showtooltip Kick|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Kick|r

• 5. Focus / Mouseover Dismantle Disarm:
|cff66ccff#showtooltip Dismantle|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Dismantle|r

• 6. Anti-Stealth Sap Spam (Finds Enemy Rogues / Druids):
|cff66ccff#showtooltip Sap|r
|cff66ccff/cleartarget|r
|cff66ccff/targetenemyplayer|r
|cff66ccff/cast Sap|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (ASSASSINATION PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Leather Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Necklace of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Leather Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Leather Tunic|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armwraps of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Leather Gloves|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Waistband of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Leather Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Boots of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Ring of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Ring of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Conquest)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Conquest|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Agi — Human pairs with Badge of Conquest)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Shanker|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(1.80 Dagger — Dancing Steel)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Shanker|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(1.80 Dagger — Dancing Steel)|r]=]
}

TG.TwinStarPvPGuides["ROGUE_Combat"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (COMBAT PVP — ARENA & RBG)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Agility > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > Haste > PvP Power > Mastery > Crit.
• |cff66ccffWhy Haste Dominates S15 Combat:|r Combat's Mastery (Main Gauche) procs off-hand hits that restore +15 Energy via Combat Potency — stacking |cff00ccffHaste|r accelerates Energy regen, lowers cooldowns via Restless Blades (2s CD reduction per Combo Point spent!), and charges |cffffd100Deep Insight (Red Buff = +30% damage)|r faster! |cff00ccff3.00% Hit & Expertise|r guarantees Kidney Shot, Blind, and Kick never miss or get dodged.
• |cffcc88ffRacial & Gear Notes:|r Human/Dwarf/Orc/Gnome with matching weapon racial needs only |cff00ccff680 Expertise|r (2.00%); Draenei needs only |cff00ccff680 Hit|r (2.00%). Human equips 2x Prideful DPS trinkets (Badge + Insignia); other races pair Medallion + Insignia/Badge for the |cff33ff66+2,600 PvP Power|r 2-set bonus.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeDelicate Primordial Ruby|r (+160 Agi)
• |cffffd100Yellow:|r |cffa335eeDeft Vermilion Onyx|r (+80 Agi / +160 Haste)
• |cff4488ffBlue:|r |cffa335eeGlinting Imperial Amethyst|r (+80 Agi / +160 Hit) or |cffa335eeAssassination Imperial Amethyst|r (+80 Agi / +160 PvP Power)

• |cff66ccffEnchants & Weapons:|r Slow 2.60 Speed MH + Slow 2.60 Speed OH (Sword/Axe/Mace/Fist — mandatory for massive Killing Spree & Revealing Strike damage!): 2x |cffa335eeDancing Steel|r (+1,650 Agi procs). Poisons: |cffffd100Deadly Poison|r + |cffffd100Crippling Poison|r (or Paralytic). Shoulders: |cffa335eeGreater Tiger Claw Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeGreater Agility|r. Gloves: |cffa335eeSuperior Expertise|r. Legs: |cffa335eeShadowleather Leg Armor|r. Boots: |cffa335eeBlurred Speed|r (+140 Agi + Movement Speed).
• |cff00ff88Professions:|r |cff00ccffEngineering|r (Synapse Springs +1,920 Agi on-use burst + Nitro Boosts in BGs) + |cff00ccffBlacksmithing|r (2 extra sockets = +320 Agi) or |cff00ccffTailoring|r (Swordguard Embroidery +4,000 AP cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Subterfuge|r (allows Stealth abilities for 3s after breaking stealth — mandatory for Cheap Shot + Garrote openers!).
• |cffffd100T2 (Lv.30):|r |cffffd100Nerve Strike|r (reduces target's damage & healing by 50% for 6s after Kidney Shot / Cheap Shot ends) or |cffffd100Combat Readiness|r (stacking physical DR vs. double melee trains).
• |cffffd100T3 (Lv.45):|r |cffffd100Elusiveness|r (Feint reduces ALL damage taken by 30% for 5s on a 0s CD — God-tier survival talent in 5.4.8!).
• |cffffd100T4 (Lv.60):|r |cffffd100Shadowstep|r (24s CD teleport behind target — essential for sticking to healers & landing Focus Kidney/Kick).
• |cffffd100T5 (Lv.75):|r |cffffd100Prey on the Weak|r (+10% damage to your stunned/blinded targets — massive multiplier inside 8-second Kidney Shot!).
• |cffffd100T6 (Lv.90):|r |cffffd100Marked for Death|r (instant 5 Combo Points on 1m CD, resets on kill — allows instant 8-second Kidney Shot!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Blind|r (removes all DoTs from Blind target — mandatory!), |cffa335eeGlyph of Smoke Bomb|r (+2s Smoke Bomb duration = 7s LOS isolation), |cffa335eeGlyph of Cheap Shot|r (+0.5s Cheap Shot stun) or |cffa335eeGlyph of Garrote|r (+1.5s Garrote silence).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Combat Rogue + Frost or Fire Mage / Disc Priest / Resto Druid|r (8.1-second Kidney Shot + Killing Spree 100-to-0 bursts!).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100RLD|r (Combat Rogue / Affliction Lock / Resto Druid — #1 S15 Combat Comp!), |cffffd100RMD|r (Combat Rogue / Frost Mage / Resto Druid), |cffffd100Thug Cleave|r (Combat Rogue / MM Hunter / Disc Priest).
• |cffffd100|cffcc88ff[Rated BG]|r Base Ninja & Teamfight Role:|r Premier Base Ninja (Sap -> 8.1s Kidney + Smoke Bomb cap!) & sustained cleave DPS.]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, RED BUFF + 8.1S KIDNEY & KILLING SPREE|r

• |cffffd100[OPENER] First 10 Seconds (Subterfuge & Bandit's Guile Prep):|r
  1. Sap enemy healer from Stealth -> open on kill target with |cffffd100Cheap Shot|r (4s stun) + |cffffd100Garrote|r (3s silence) -> activate |cffffd100Slice and Dice|r + |cffffd100Revealing Strike|r (+20% finisher damage & +35% Kidney Shot duration!).
  2. Spam |cffffd100Sinister Strike|r + 5-CP |cffffd100Eviscerate|r until Bandit's Guile reaches **Deep Insight (Red Buff = +30% ALL damage!)**.
• |cffffd100[BURST & KILL WINDOW] Gladiator Red Buff + 8.1-Second Kidney Sequence:|r
  1. CC enemy healer with |cffffd100Blind|r (8s — glyphed removes DoTs!) -> chain |cffffd100Sap|r (once out of combat!) or |cffffd100Shadowstep + Kick / Gouge|r.
  2. Ensure |cffffd100Revealing Strike|r is active on kill target -> slam 5-CP |cffffd100Kidney Shot|r (**8.1-second stun!**) -> drop |cffffd100Smoke Bomb|r (7s LOS block!).
  3. Pop |cffffd100Adrenaline Rush|r + |cffffd100Shadow Blades|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r -> dump 5-CP |cffffd100Eviscerate|r -> |cffffd100Marked for Death|r -> 2nd 5-CP |cffffd100Eviscerate|r -> finish with |cffffd100Killing Spree|r (7 teleports behind target, immune to roots/snares!).]=],
[4] = [=[|cffffd100FEINT TANKING, RESTLESS BLADES, DR & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[ENGINE] Restless Blades Cooldown Reset (#1 Gladiator Combat Skill):|r Every 5-CP |cffffd100Eviscerate|r or |cffffd100Kidney Shot|r cuts the remaining cooldown of |cffffd100Killing Spree|r, |cffffd100Adrenaline Rush|r, |cffffd100Shadow Blades|r, and |cffffd100Sprint|r by **10 full seconds**! Keep spending 5-CP Eviscerates to get Killing Spree back every ~35–45 seconds!
• |cffffd100[DR] 8.1-Second Kidney Shot & Diminishing Returns:|r
  1. |cff00ccffStun DR:|r With |cffffd100Revealing Strike|r active, a 5-CP |cffffd100Kidney Shot|r lasts **8.1 seconds** (instead of 6s!) — NEVER open with Cheap Shot right before an 8.1s Kidney Shot on the same target, or you will halve your own Kidney Shot to 4 seconds!
  2. |cff00ccff27-Second Solo Healer Chain:|r |cffffd100Sap|r (8s) -> |cffffd100Blind|r (8s) -> |cffffd100Kidney Shot|r (8.1s) -> |cffffd100Garrote|r (3s silence) = **27.1 seconds of solo healer shutdown**!
• |cffffd100[DEFENSE] Elusiveness Feint + Combat Readiness Wall:|r
  1. |cff33ff66Feint -30% ALL DR:|r Press |cffffd100Feint|r (with Elusiveness = -30% ALL damage taken for 5s, 0s CD!) before every enemy burst window (Warrior Recklessness, Mage Deep Freeze, Warlock Chaos Bolt).
  2. |cff33ff66Melee Trains (TSG / Kitty):|r Pop |cffffd100Combat Readiness|r (stacks up to -50% physical damage taken) + |cffffd100Evasion|r (100% Dodge from front) + |cffffd100Dismantle|r (8s disarm).
  3. |cff33ff66Magic Immunity & Reset:|r Save |cffffd100Cloak of Shadows|r (5s 100% spell immunity + clears all DoTs/roots) for magic swaps or clean |cffffd100Vanish|r + |cffffd100Burst of Speed|r resets!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (COMBAT ROGUE)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Adrenaline Rush + Shadow Blades + Trinket + Gloves:
|cff66ccff#showtooltip Adrenaline Rush|r
|cff66ccff/cast Adrenaline Rush|r
|cff66ccff/cast Shadow Blades|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Sinister Strike|r

• 2. Focus Shadowstep + Kidney Shot (Instant Healer Stun):
|cff66ccff#showtooltip Kidney Shot|r
|cff66ccff/cast [@focus,harm,nodead][] Shadowstep|r
|cff66ccff/cast [@focus,harm,nodead][] Kidney Shot|r

• 3. Focus / Mouseover Blind (Stops Attack So Auto-Hits Don't Break):
|cff66ccff#showtooltip Blind|r
|cff66ccff/stopattack|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Blind|r

• 4. Focus / Mouseover Kick Interrupt (Stops Cast):
|cff66ccff#showtooltip Kick|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Kick|r

• 5. Focus / Mouseover Dismantle Disarm:
|cff66ccff#showtooltip Dismantle|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Dismantle|r

• 6. Anti-Stealth Sap Spam (Finds Enemy Rogues / Druids):
|cff66ccff#showtooltip Sap|r
|cff66ccff/cleartarget|r
|cff66ccff/targetenemyplayer|r
|cff66ccff/cast Sap|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (COMBAT PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Leather Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Necklace of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Leather Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Leather Tunic|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armwraps of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Leather Gloves|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Waistband of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Leather Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Boots of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Ring of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Ring of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Conquest)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Conquest|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Agi — Human pairs with Badge of Conquest)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Slicer|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(2.60 1H Sword — Dancing Steel)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Slicer|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(2.60 1H Sword — Dancing Steel)|r]=]
}

TG.TwinStarPvPGuides["ROGUE_Subtlety"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (SUBTLETY PVP — S15 TIER 1 KING)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Agility > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > Mastery > Crit > PvP Power > Haste.
• |cff66ccffWhy Mastery + Crit Dominate S15 Subtlety:|r |cff00ccffMastery (Executioner)|r boosts all finishing moves (|cffffd100Eviscerate|r, |cffffd100Rupture|r, |cffffd100Slice and Dice|r) while |cffffd100Sanguinary Vein|r (+25% damage to bleeding targets) + |cffffd100Find Weakness|r (100% armor ignore!) turns Shadow Dance Eviscerates into massive 150k+ crits! |cff00ccff3.00% Hit & Expertise|r guarantees Cheap Shot, Kidney Shot, Blind, and Kick never miss.
• |cffcc88ffRacial & Gear Notes:|r Human/Dwarf/Orc/Gnome with matching weapon racial needs only |cff00ccff680 Expertise|r (2.00%); Draenei needs only |cff00ccff680 Hit|r (2.00%). Human equips 2x Prideful DPS trinkets (Badge + Insignia); other races pair Medallion + Insignia/Badge for the |cff33ff66+2,600 PvP Power|r 2-set bonus.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeDelicate Primordial Ruby|r (+160 Agi)
• |cffffd100Yellow:|r |cffa335eeAdept Vermilion Onyx|r (+80 Agi / +160 Mastery) or |cffa335eeDeadly Vermilion Onyx|r (+80 Agi / +160 Crit)
• |cff4488ffBlue:|r |cffa335eeGlinting Imperial Amethyst|r (+80 Agi / +160 Hit) or |cffa335eeAssassination Imperial Amethyst|r (+80 Agi / +160 PvP Power)

• |cff66ccffEnchants & Weapons:|r Main-Hand: 1.80 Dagger (mandatory for Backstab & Ambush!) with |cffa335eeDancing Steel|r (+1,650 Agi proc). Off-Hand: 1.80 Dagger (or 2.60 Sword/Mace for higher Shiv) with |cffa335eeDancing Steel|r. Poisons: |cffffd100Wound Poison|r (25% healing reduction!) + |cffffd100Crippling Poison|r (or Paralytic). Shoulders: |cffa335eeGreater Tiger Claw Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeGreater Agility|r. Gloves: |cffa335eeSuperior Expertise|r. Legs: |cffa335eeShadowleather Leg Armor|r. Boots: |cffa335eeBlurred Speed|r (+140 Agi + Movement Speed).
• |cff00ff88Professions:|r |cff00ccffEngineering|r (Synapse Springs +1,920 Agi on-use burst + Nitro Boosts in BGs) + |cff00ccffBlacksmithing|r (2 extra sockets = +320 Agi) or |cff00ccffTailoring|r (Swordguard Embroidery +4,000 AP cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Subterfuge|r (allows Stealth abilities for 3s after breaking stealth — enables triple-target Cheap Shot / Garrote openers!).
• |cffffd100T2 (Lv.30):|r |cffffd100Nerve Strike|r (reduces target's damage & healing by 50% for 6s after Kidney Shot / Cheap Shot ends — massive peel!) or |cffffd100Combat Readiness|r (vs. double melee).
• |cffffd100T3 (Lv.45):|r |cffffd100Elusiveness|r (Feint reduces ALL damage taken by 30% for 5s on 0s CD — mandatory!).
• |cffffd100T4 (Lv.60):|r |cffffd100Shadowstep|r (24s CD teleport behind target — essential for Focus Kidney/Kick & Garrote openers).
• |cffffd100T5 (Lv.75):|r |cffffd100Prey on the Weak|r (+10% damage to your stunned/blinded targets — God-tier for Shadow Dance + Smoke Bomb kills!).
• |cffffd100T6 (Lv.90):|r |cffffd100Marked for Death|r (instant 5 Combo Points on 1m CD, resets on kill — allows instant 5-CP Kidney Shot or double Eviscerate!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Cheap Shot|r (+0.5s Cheap Shot stun = 4.5s opener stun!), |cffa335eeGlyph of Garrote|r (+1.5s Garrote silence = 4.5s silence!), |cffa335eeGlyph of Smoke Bomb|r (+2s Smoke Bomb duration = 7s LOS block) or |cffa335eeGlyph of Blind|r (removes DoTs from Blind target).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[1v1 / 2v2 Arena]|r Best Comps:|r |cffffd100Subtlety Rogue + Frost or Fire Mage / Disc Priest / Resto Druid / Balance Druid|r (#1 2v2 double-DPS & control spec!).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100RMD|r (Subtlety Rogue / Frost Mage / Resto Druid — #1 S15 Rogue Comp!), |cffffd100Thug Cleave|r (Sub Rogue / MM Hunter / Disc Priest), |cffffd100RLS|r (Sub Rogue / Affliction Lock / Resto Shaman).
• |cffffd100|cffcc88ff[Rated BG]|r #1 Mandatory Base Ninja & FC Killer:|r Sap -> Smoke Bomb caps nodes solo & deletes enemy Flag Carriers inside Smoke Bomb!]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, FIND WEAKNESS & SHADOW DANCE BURST|r

• |cffffd100[OPENER] First 10 Seconds (3-Buff Preparation):|r
  1. From Stealth, hit |cffffd100Premeditation|r (2 CP) -> |cffffd100Slice and Dice|r -> sap enemy healer -> open on kill target with |cffffd100Cheap Shot|r (applies |cffffd100Find Weakness|r = 100% armor ignore for 10s!).
  2. Immediately apply |cffffd100Rupture|r (activates |cffffd100Sanguinary Vein|r = +25% ALL damage to bleeding targets!) -> build 5 Combo Points with |cffffd100Backstab / Hemorrhage|r.
• |cffffd100[BURST & KILL WINDOW] Gladiator Shadow Dance + Smoke Bomb Sequence:|r
  1. CC enemy healer: |cffffd100Shadowstep + Garrote|r (4.5s silence — glyphed!) -> chain |cffffd100Blind|r (8s) -> |cffffd100Sap|r (once out of combat!) or partner Polymorph / Trap.
  2. Stun kill target with 5-CP |cffffd100Kidney Shot|r (6s stun) -> drop |cffffd100Smoke Bomb|r (7s LOS isolation).
  3. Pop |cffffd100Shadow Dance|r + |cffffd100Shadow Blades|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  4. Alternate |cffffd100Ambush|r (refreshes 100% armor-ignore Find Weakness!) -> 5-CP |cffffd100Eviscerate|r -> |cffffd100Marked for Death|r -> 2nd 5-CP |cffffd100Eviscerate|r -> refresh |cffffd100Cheap Shot|r at 4.5s of Kidney Shot for a **10.5-second unbroken stun lock**!]=],
[4] = [=[|cffffd100SUBTERFUGE TRIPLE-CC, DIMINISHING RETURNS & SURVIVAL|r

• |cffffd100[OPENER CC] Subterfuge Multi-Target Opener (#1 Gladiator Subtlety Skill):|r During the 3-second |cffffd100Subterfuge|r window when breaking Stealth, you can stun/silence **all 3 enemies** in one opener:
  1. |cffffd100Sap|r enemy healer -> |cffffd100Cheap Shot|r DPS #1 -> |cffffd100Cheap Shot|r DPS #2 -> |cffffd100Shadowstep + Garrote|r the healer right before Sap expires!
• |cffffd100[DR] Vanish -> Sap Re-CC Chain & Diminishing Returns:|r
  1. |cff00ccffIncap DR:|r |cffffd100Sap|r (8s -> 4s -> 2s) and |cffffd100Gouge|r (4s) share Incap DR — separate from |cffffd100Blind|r (8s, Disorient DR) and |cffffd100Kidney Shot / Cheap Shot|r (Stun DR)!
  2. |cff00ccffRe-Sap Out of Blind:|r After |cffffd100Blind|r (8s) ends on a healer who didn't trinket, press |cffffd100Vanish|r (or Subterfuge) and immediately |cffffd100Sap|r them again (healer drops combat after 6s!) for an extra 8s -> 4s -> 2s Sap chain!
• |cffffd100[DEFENSE] Elusiveness Feint + Preparation Double-Cooldown Wall:|r
  1. |cff33ff66Feint -30% ALL DR + Recuperate:|r Keep |cffffd100Feint|r (Elusiveness = -30% ALL damage taken for 5s, 0s CD!) + |cffffd100Recuperate|r (3% max HP every 3s + Energy regen) active whenever targeted.
  2. |cff33ff66Double Evasion / Vanish Reset:|r Counter melee trains with |cffffd100Evasion|r (100% Dodge) + |cffffd100Dismantle|r (8s disarm) + |cffffd100Shiv|r (70% Crippling slow) -> reset with |cffffd100Vanish|r + |cffffd100Preparation|r (resets Vanish, Evasion, Sprint, and Dismantle!).]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (SUBTLETY ROGUE)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Shadow Dance + Shadow Blades + Trinket + Gloves + Ambush:
|cff66ccff#showtooltip Shadow Dance|r
|cff66ccff/cast Shadow Dance|r
|cff66ccff/cast Shadow Blades|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Ambush|r

• 2. Stealth Opener (Premeditation + Cheap Shot):
|cff66ccff#showtooltip Cheap Shot|r
|cff66ccff/cast Premeditation|r
|cff66ccff/cast Cheap Shot|r

• 3. Focus Shadowstep + Kidney Shot (or Garrote in Stealth):
|cff66ccff#showtooltip Kidney Shot|r
|cff66ccff/cast [@focus,harm,nodead][] Shadowstep|r
|cff66ccff/cast [stance:1/2/3,@focus,harm,nodead] Garrote; [@focus,harm,nodead][] Kidney Shot|r

• 4. Focus / Mouseover Blind (Stops Attack So Auto-Hits Don't Break):
|cff66ccff#showtooltip Blind|r
|cff66ccff/stopattack|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Blind|r

• 5. Focus / Mouseover Kick Interrupt (Stops Cast):
|cff66ccff#showtooltip Kick|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Kick|r

• 6. Anti-Stealth Sap Spam (Finds Enemy Rogues / Druids):
|cff66ccff#showtooltip Sap|r
|cff66ccff/cleartarget|r
|cff66ccff/targetenemyplayer|r
|cff66ccff/cast Sap|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (SUBTLETY PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Leather Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Necklace of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Leather Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Leather Tunic|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armwraps of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Leather Gloves|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Waistband of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Leather Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Boots of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Ring of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Ring of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Conquest)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Conquest|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Agi — Human pairs with Badge of Conquest)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Shanker|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(1.80 Dagger — Dancing Steel)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Shanker|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(1.80 Dagger — Dancing Steel)|r]=]
}

TG.TwinStarPvPGuides["SHAMAN_Elemental"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (ELEMENTAL PVP — ARENA & RBG)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > |cff00ccff6.00% Spell Hit (2,040)|r > Mastery > PvP Power > Haste > Crit.
• |cff66ccffWhy Mastery Dominates S15 Elemental:|r |cff00ccffMastery (Elemental Overload)|r gives every |cffffd100Lava Burst|r, |cffffd100Lightning Bolt|r, and |cffffd100Chain Lightning|r a high chance to trigger a free, instant 75% duplicate cast — producing massive 1-second global burst! Note: Elemental Precision converts Spirit 1:1 into Spell Hit (Draenei needs 1,700 Hit/Spirit).

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeBrilliant Primordial Ruby|r (+160 Int)
• |cffffd100Yellow:|r |cffa335eeArtful Vermilion Onyx|r (+80 Int / +160 Mastery) or |cffa335eeMystic Sun's Radiance|r (+320 Resilience vs. double melee cleaves)
• |cff4488ffBlue:|r |cffa335eePurified Imperial Amethyst|r (+80 Int / +160 Spirit/Hit) or |cffa335eeMysterious Imperial Amethyst|r (+80 Int / +160 PvP Power)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int proc). Shield: |cffa335eeGreater Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Intellect|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeGreater Cerulean Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffBlacksmithing|r (2 extra sockets = +320 Int / +640 Resilience) + |cff00ccffEngineering|r (Synapse Springs +1,920 Int on-use burst + Nitro Boosts in BGs) or |cff00ccffTailoring|r (Lightweave Embroidery +2,000 Int cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Nature's Guardian|r (auto +25% max HP heal below 30% HP on 30s CD — works while stunned!) or |cffffd100Astral Shift|r (-40% all damage taken for 6s vs. Rogue/Mage).
• |cffffd100T2 (Lv.30):|r |cffffd100Windwalk Totem|r (6s team-wide root & snare immunity — mandatory for freeing Warriors/DKs & kiting!) or |cffffd100Earthgrab Totem|r (AoE root peel vs. double melee trains).
• |cffffd100T3 (Lv.45):|r |cffffd100Totemic Projection|r (relocates active |cffffd100Capacitor Totem|r directly onto enemy healer for an instant 5s AoE stun!).
• |cffffd100T4 (Lv.60):|r |cffffd100Echo of the Elements|r (duplicates Lava Burst & Elemental Blast for huge RNG 1-shot bursts!) or |cffffd100Ancestral Swiftness|r (instant Hex / Healing Surge).
• |cffffd100T5 (Lv.75):|r |cffffd100Ancestral Guidance|r (converts 40% of your Ascendance burst damage into smart team healing — massive 3v3 & RBG save!).
• |cffffd100T6 (Lv.90):|r |cffffd100Elemental Blast|r (+3,500 random secondary stat buff + huge nuke) or |cffffd100Unleashed Fury|r (+30% Lightning Bolt / +10% Lava Burst damage).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Lightning Shield|r (-10% all damage taken whenever hit — near-permanent 10% wall!), |cffa335eeGlyph of Flame Shock|r (heals 45% of Flame Shock damage dealt), |cffa335eeGlyph of Spiritwalker's Grace|r (+5s mobile casting duration) or |cffa335eeGlyph of Capacitor Totem|r (3s stun charge time instead of 5s).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Elemental Shaman + Affliction Lock / Shadow Priest / Resto Druid|r (instant Lava Surge + Hex + Grounding Totem).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100LSD|r (Affliction Lock / Elemental Shaman / Resto Druid or Holy Paladin — #1 S15 Ele Comp!), |cffffd100Thunder Cleave|r (Arms Warrior / Elemental Shaman / Healer).
• |cffffd100|cffcc88ff[Rated BG]|r #1 Mandatory Burst DPS:|r Essential in every RBG roster (Ascendance Lava Beam cleave + Thunderstorm cliff knockoffs + Windwalk/Tremor/Grounding totems!).]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, ASCENDANCE LAVA BURST & KILL ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Multi-Flame Shock & Lightning Shield Prep):|r
  1. Spread |cffffd100Flame Shock|r on ALL 3 enemy targets (generates constant instant |cffffd100Lava Surge|r Lava Burst resets!) and cast |cffffd100Unleash Elements|r (+30% next Flame Shock/Lava Burst).
  2. Build **7 stacks of Lightning Shield** via |cffffd100Lightning Bolt|r / |cffffd100Lava Burst|r to arm a full-power |cffffd100Fulmination (Earth Shock)|r nuke!
• |cffffd100[BURST & KILL WINDOW] Gladiator Ascendance 100-to-0 Sequence:|r
  1. Lock enemy healer: drop |cffffd100Capacitor Totem|r -> project it onto the healer with |cffffd100Totemic Projection|r (5s AoE stun!) -> chain |cffffd100Hex|r (8s) -> |cffffd100Wind Shear|r (12s CD ranged kick).
  2. Ensure |cffffd100Flame Shock|r is active on kill target (guarantees **100% Crit** on every Lava Burst!).
  3. Pop |cffffd100Ascendance|r (removes Lava Burst cooldown for 15s!) + |cffffd100Spiritwalker's Grace|r (cast while moving!) + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  4. Machine-gun |cffffd100Lava Burst|r -> 7-stack |cffffd100Earth Shock|r -> |cffffd100Elemental Blast|r -> |cffffd100Lava Burst|r x3 (Echo + Mastery Overloads melt targets through defensives!).]=],
[4] = [=[|cffffd100GROUNDING TOTEM, DIMINISHING RETURNS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[TOTEMS] Grounding, Tremor & Purge Mastery (#1 Gladiator Shaman Skill):|r
  1. |cff00ccffGrounding Totem Spell Eat:|r Drop |cffffd100Grounding Totem|r (25s CD) right as a Mage casts Deep Freeze/Polymorph, a Warlock casts Chaos Bolt/Fear, or a Hunter throws Freezing Trap — the totem absorbs and nullifies the spell!
  2. |cff00ccffTremor Totem Fear Break:|r Drop |cffffd100Tremor Totem|r (**usable WHILE FEARED/CHARMED/SLEPT!**) to immediately break Psychic Scream, Intimidating Shout, and Fear on your entire team.
  3. |cff00ccffSpam Purge:|r Strip enemy |cffffd100Hand of Freedom|r, |cffffd100Power Word: Shield|r, |cffffd100Nature's Swiftness|r, and |cffffd100Ice Barrier|r right before your team bursts!
• |cffffd100[DR] Diminishing Returns & Healer Lockdown:|r
  1. |cff00ccffStun DR:|r |cffffd100Capacitor Totem|r (5s AoE stun) shares Stun DR with Kidney Shot, Storm Bolt, and Deep Freeze.
  2. |cff00ccffIncap DR (Separate from Stuns!):|r Chain |cffffd100Capacitor Totem + Totemic Projection|r (5s stun) -> |cffffd100Hex|r (8s frog — does NOT break easily on damage!) -> |cffffd100Wind Shear|r (12s CD ranged kick) for **16+ seconds of solo healer shutdown**!
• |cffffd100[DEFENSE] Surviving Melee Trains (Elemental is Primary Kill Target):|r
  1. |cff33ff66Permanent -10% Wall + Thunderstorm:|r Maintain |cffffd100Glyph of Lightning Shield|r (-10% ALL damage taken) + |cffffd100Healing Stream Totem|r; knock melee off bridges/pillars with |cffffd100Thunderstorm|r (**usable while stunned!**).
  2. |cff33ff66Burst Wall + Self-Heal:|r Pop |cffffd100Shamanistic Rage|r (-30% ALL damage taken for 15s on 1m CD — usable while stunned!) + |cffffd100Ancestral Guidance|r while bursting to heal yourself and your team to full!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (ELEMENTAL SHAMAN)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Ascendance + Spiritwalker's Grace + Trinket + Gloves:
|cff66ccff#showtooltip Ascendance|r
|cff66ccff/cast Ascendance|r
|cff66ccff/cast Spiritwalker's Grace|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Lava Burst|r

• 2. Focus / Mouseover Wind Shear Interrupt (12s CD — Stops Cast):
|cff66ccff#showtooltip Wind Shear|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Wind Shear|r

• 3. Focus / Mouseover Hex CC (Stops Current Cast):
|cff66ccff#showtooltip Hex|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Hex|r

• 4. Focus / Mouseover Purge Offensive Dispel:
|cff66ccff#showtooltip Purge|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Purge|r

• 5. Capacitor Totem + Totemic Projection Combo (Press Twice):
|cff66ccff#showtooltip Capacitor Totem|r
|cff66ccff/castsequence reset=10 Capacitor Totem, Totemic Projection|r

• 6. Mouseover Healing Surge Off-Heal:
|cff66ccff#showtooltip Healing Surge|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Healing Surge|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (ELEMENTAL PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Mail Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Pendant of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Mail Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Mail Armor|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Wristguards of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Mail Gauntlets|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Waistguard of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Mail Leggings|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Sabatons of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Band of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Band of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (All Races):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(CC Break Trinket)|r
• |cffffd100Trinket 2 (Burst / Proc):|r |cffa335eePrideful Gladiator's Insignia of Dominance|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Int — or Badge of Dominance On-Use)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Gavel|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Jade Spirit)|r
• |cffffd100Shield:|r |cffa335eePrideful Gladiator's Redoubt|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Greater Intellect)|r]=]
}

TG.TwinStarPvPGuides["SHAMAN_Enhancement"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (ENHANCEMENT PVP — TURBO CLEAVE)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Agility > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > Mastery > PvP Power > Haste > Crit.
• |cff66ccffWhy Mastery Dominates S15 Enhancement:|r |cff00ccffMastery (Enhanced Elements)|r boosts ALL Nature, Fire, and Frost damage — amplifying |cffffd100Stormblast|r (during Ascendance), |cffffd100Lava Lash|r, |cffffd100Lightning Bolt|r, |cffffd100Unleash Elements|r, and |cffffd100Windfury / Flametongue|r hits that bypass 100% of enemy plate armor! |cff00ccff3.00% Hit & Expertise|r guarantees Stormstrike, Lava Lash, and Wind Shear never miss or get dodged.
• |cffcc88ffRacial & Gear Notes:|r Orc/Dwarf with matching weapon racial needs only |cff00ccff680 Expertise|r (2.00%); Draenei needs only |cff00ccff680 Hit|r (2.00%). Human equips 2x Prideful DPS trinkets (Badge + Insignia); other races pair Medallion + Insignia/Badge for the |cff33ff66+2,600 PvP Power|r 2-set bonus.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeDelicate Primordial Ruby|r (+160 Agi)
• |cffffd100Yellow:|r |cffa335eeAdept Vermilion Onyx|r (+80 Agi / +160 Mastery)
• |cff4488ffBlue:|r |cffa335eeGlinting Imperial Amethyst|r (+80 Agi / +160 Hit) or |cffa335eeAssassination Imperial Amethyst|r (+80 Agi / +160 PvP Power)

• |cff66ccffEnchants & Weapon Imbues:|r Dual-Wield Slow 2.60 Weapons: MH |cffa335eeDancing Steel|r + |cffffd100Windfury Weapon|r; OH |cffa335eeDancing Steel|r + |cffffd100Flametongue Weapon|r (swap OH to |cffffd100Frostbrand Weapon|r vs. kiting classes!). Shoulders: |cffa335eeGreater Tiger Claw Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeGreater Agility|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeShadowleather Leg Armor|r. Boots: |cffa335eeBlurred Speed|r (+140 Agi + Movement Speed).
• |cff00ff88Professions:|r |cff00ccffEngineering|r (Synapse Springs +1,920 Agi on-use for Ascendance + Nitro Boosts in BGs) + |cff00ccffBlacksmithing|r (2 extra sockets = +320 Agi) or |cff00ccffTailoring|r (Swordguard Embroidery +4,000 AP cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Nature's Guardian|r (auto +25% max HP heal below 30% HP on 30s CD — works while stunned!) or |cffffd100Astral Shift|r (-40% all damage taken for 6s vs. Rogue/Mage).
• |cffffd100T2 (Lv.30):|r |cffffd100Frozen Power|r (Frost Shock roots target in place for 5s on 6s CD — mandatory for sticking to healers & peeling melee!) or |cffffd100Windwalk Totem|r (team root/snare immunity).
• |cffffd100T3 (Lv.45):|r |cffffd100Totemic Projection|r (relocates active |cffffd100Capacitor Totem|r onto enemy healer for an instant 5s AoE stun!).
• |cffffd100T4 (Lv.60):|r |cffffd100Echo of the Elements|r (duplicates Stormblast, Lava Lash & Lightning Bolt for huge RNG 1-shot bursts!) or |cffffd100Ancestral Swiftness|r (instant Hex / Healing Surge).
• |cffffd100T5 (Lv.75):|r |cffffd100Ancestral Guidance|r (converts 40% of your Ascendance Stormblast damage into massive smart team healing — turns your offensive burst into a Lay on Hands for your whole team!).
• |cffffd100T6 (Lv.90):|r |cffffd100Unleashed Fury|r (+30% Lightning Bolt & +10% Windfury proc burst — best for consistent pressure) or |cffffd100Elemental Blast|r (instant at 5 Maelstrom stacks for huge 1-shot crits!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Lightning Shield|r (-10% all damage taken whenever hit — near-permanent 10% wall!), |cffa335eeGlyph of Healing Storm|r (+20% Healing Surge per Maelstrom Weapon stack = +100% stronger instant heals!), |cffa335eeGlyph of Feral Spirit|r (+60% healing done by Spirit Wolves) or |cffa335eeGlyph of Shamanistic Rage|r (dispels all harmful magic debuffs when activated!).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Enhancement Shaman + Resto Druid / Arms Warrior / BM Hunter|r (5-Maelstrom off-heals + 3-min Ascendance 1-shots).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100Turbo Cleave|r (Arms Warrior / Enhancement Shaman / Resto Druid or Mistweaver — #1 S15 Melee Cleave!), |cffffd100Beast Cleave|r (BM Hunter / Enhancement Shaman / Healer).
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight & Base Role:|r High-burst melee train + Grounding/Tremor/Windwalk totem utility & 5-Maelstrom off-heals.]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, 3-MIN ASCENDANCE STORMBLAST & ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Maelstrom & Searing Flames Setup):|r
  1. Drop |cffffd100Searing Totem|r (builds 5 stacks of |cffffd100Searing Flames|r = +100% Lava Lash damage!) -> apply |cffffd100Flame Shock|r -> root target with |cffffd100Frost Shock|r (Frozen Power 5s root!).
  2. Hit |cffffd100Stormstrike|r (+25% Nature Crit!) -> |cffffd100Lava Lash|r -> spam |cffffd100Purge|r to strip enemy shields/buffs while building **5 stacks of Maelstrom Weapon**!
• |cffffd100[BURST & KILL WINDOW] Gladiator 3-Minute Ascendance Kill Sequence:|r
  1. Lock enemy healer: drop |cffffd100Capacitor Totem|r -> project onto healer with |cffffd100Totemic Projection|r (5s AoE stun!) -> chain instant 5-Maelstrom |cffffd100Hex|r (8s) -> |cffffd100Wind Shear|r (12s CD ranged kick).
  2. Root kill target with |cffffd100Frost Shock|r -> cast |cffffd100Unleash Elements|r.
  3. Pop |cffffd100Ascendance|r (transforms Stormstrike into 30-yard pure Nature |cffffd100Stormblast|r — ignores 100% of armor!) + |cffffd100Feral Spirit|r + |cffffd100Fire Elemental Totem|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  4. Slam |cffffd100Stormblast|r (30-yard range — cannot be kited!) -> |cffffd100Lava Lash|r -> 5-Maelstrom instant |cffffd100Lightning Bolt / Elemental Blast|r -> |cffffd100Stormblast|r!]=],
[4] = [=[|cffffd1005-MAELSTROM OFF-HEALING, DIMINISHING RETURNS & SURVIVAL|r

• |cffffd100[SUPPORT] 5-Maelstrom Off-Healing Mastery (#1 Gladiator Enhancement Skill):|r With |cffffd100Glyph of Healing Storm|r, spending 5 stacks of |cffffd100Maelstrom Weapon|r on an instant |cffffd100Healing Surge|r heals you or your healer for **150k–200k+ HP**! Whenever your healer sits in Polymorph, Trap, or Cyclone, spend Maelstrom stacks on |cffffd100Healing Surge|r + |cffffd100Healing Stream Totem|r + |cffffd100Ancestral Guidance|r instead of Lightning Bolt!
• |cffffd100[DR] Diminishing Returns & Totem Disruption:|r
  1. |cff00ccffStun & Incap DR:|r Chain |cffffd100Capacitor Totem + Totemic Projection|r (5s AoE stun) -> instant 5-Maelstrom |cffffd100Hex|r (8s, separate Incap DR!) -> |cffffd100Wind Shear|r (12s CD ranged kick) for **16+ seconds of solo healer shutdown**!
  2. |cff00ccffRoot DR:|r |cffffd100Frozen Power|r (Frost Shock 5s root on 6s CD) shares Root DR — use it on enemy melee peeling your Warrior/Hunter or on healers trying to pillar-kite!
  3. |cff00ccffGrounding, Tremor & Purge:|r Drop |cffffd100Grounding Totem|r to eat Deep Freeze / Chaos Bolt / Trap, drop |cffffd100Tremor Totem|r (**usable WHILE FEARED!**) to break Psychic Scream / Intimidating Shout, and spam |cffffd100Purge|r on enemy Freedom & shields!
• |cffffd100[DEFENSE] Cooldown Trading (Never Overlap!):|r
  1. |cff33ff66Permanent -10% Wall + Wolves Heal:|r Maintain |cffffd100Glyph of Lightning Shield|r (-10% ALL damage taken) + |cffffd100Glyph of Feral Spirit|r (+60% wolf healing).
  2. |cff33ff66Burst Wall + Self-Dispel:|r Pop |cffffd100Shamanistic Rage|r (-30% ALL damage taken for 15s on 1m CD — usable while stunned + strips all harmful magic DoTs with glyph!) + |cffffd100Astral Shift|r (-40% DR) during heavy swaps!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (ENHANCEMENT SHAMAN)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Ascendance + Feral Spirit + Trinket + Gloves + Stormstrike:
|cff66ccff#showtooltip Ascendance|r
|cff66ccff/cast Ascendance|r
|cff66ccff/cast Feral Spirit|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Stormstrike|r

• 2. Focus / Mouseover Wind Shear Interrupt (12s CD — Stops Cast):
|cff66ccff#showtooltip Wind Shear|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Wind Shear|r

• 3. Instant 5-Maelstrom Focus / Mouseover Hex CC:
|cff66ccff#showtooltip Hex|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Hex|r

• 4. Mouseover 5-Maelstrom Instant Healing Surge (Team Save):
|cff66ccff#showtooltip Healing Surge|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Healing Surge|r

• 5. Focus / Mouseover Purge Offensive Dispel:
|cff66ccff#showtooltip Purge|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Purge|r

• 6. Capacitor Totem + Totemic Projection Combo (Press Twice):
|cff66ccff#showtooltip Capacitor Totem|r
|cff66ccff/castsequence reset=10 Capacitor Totem, Totemic Projection|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (ENHANCEMENT PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Linked Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Necklace of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Linked Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Linked Armor|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armbands of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Linked Gauntlets|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Waistguard of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Linked Leggings|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Sabatons of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Ring of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Ring of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Conquest)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Conquest|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Agi — Human pairs with Badge of Conquest)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Cleaver|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(2.60 Slow 1H — Dancing Steel + Windfury)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Cleaver|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(2.60 Slow 1H — Dancing Steel + Flametongue)|r]=]
}

TG.TwinStarPvPGuides["SHAMAN_Restoration"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (RESTO SHAMAN PVP — TIER 1 HEALER)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > Spirit (until ~9,000–11,000 mana regen) > Mastery > |cff00ccffHaste (3,764 Breakpoint)|r > PvP Power > Crit.
• |cff66ccffWhy Mastery Dominates S15 Resto Shaman:|r |cff00ccffMastery (Deep Healing)|r increases ALL healing by up to **+70–100%** the lower the target's HP is — turning low-HP |cffffd100Healing Surge|r and |cffffd100Riptide|r casts into full-health resets! |cff00ccff3,764 Haste|r adds +1 extra tick to Riptide & Healing Rain. Note: Spiritual Insight converts Spirit 1:1 into Spell Hit — zero Hit rating is needed for Wind Shear, Hex, and Flame Shock!

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience) or |cffa335eeRevitalizing Primal Diamond|r (Int +3% Crit heal)
• |cffff4444Red:|r |cffa335eeBrilliant Primordial Ruby|r (+160 Int)
• |cffffd100Yellow:|r |cffa335eeArtful Vermilion Onyx|r (+80 Int / +160 Mastery) or |cffa335eeMystic Sun's Radiance|r (+320 Resilience vs. double melee trains)
• |cff4488ffBlue:|r |cffa335eePurified Imperial Amethyst|r (+80 Int / +160 Spirit) or |cffa335eeMysterious Imperial Amethyst|r (+80 Int / +160 PvP Power)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int + Spirit proc). Shield: |cffa335eeGreater Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Intellect|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeGreater Pearlescent Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffBlacksmithing|r (2 extra sockets = +320 Int / +640 Resilience) + |cff00ccffTailoring|r (Darkglow Embroidery +3,000 Spirit proc) or |cff00ccffEngineering|r (Synapse Springs +1,920 Int burst healing + Nitro Boosts in BGs).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Nature's Guardian|r (auto +25% max HP heal below 30% HP on 30s CD — works while stunned!) or |cffffd100Astral Shift|r (-40% all damage taken for 6s vs. Rogue/Mage).
• |cffffd100T2 (Lv.30):|r |cffffd100Earthgrab Totem|r (AoE root peel vs. double melee trains) or |cffffd100Windwalk Totem|r (6s team-wide root/snare immunity for Warrior/DK partners).
• |cffffd100T3 (Lv.45):|r |cffffd100Totemic Projection|r (relocates active |cffffd100Capacitor Totem|r onto enemy healer for an instant 5s AoE stun, or moves |cffffd100Spirit Link Totem|r onto a stunned partner!).
• |cffffd100T4 (Lv.60):|r |cffffd100Ancestral Swiftness|r (+5% passive Haste + 1m CD instant |cffffd100Greater Healing Wave|r or instant |cffffd100Hex|r — mandatory!).
• |cffffd100T5 (Lv.75):|r |cffffd100Rushing Streams|r (|cffffd100Healing Stream Totem|r heals 2 targets at once for +15% more — insane passive throughput!) or |cffffd100Ancestral Guidance|r.
• |cffffd100T6 (Lv.90):|r |cffffd100Unleashed Fury|r (+50% next single-target heal after Unleash Life — massive emergency Healing Surge!) or |cffffd100Primal Elementalist|r (Earth Elemental gives -20% DR + stun/channel!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Spiritwalker's Grace|r (+5s mobile casting duration — 20s uninterruptible movement casting!), |cffa335eeGlyph of Healing Stream Totem|r (+10% Fire/Frost/Nature DR to healed targets), |cffa335eeGlyph of Purging|r (2 Purge charges on 6s CD — or unglyphed for spam Purge vs. Mage/Disc!) or |cffa335eeGlyph of Cleansing Waters|r (heals 5% max HP on successful Purify Spirit dispel).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Resto Shaman + Affliction Lock / Arms Warrior / Sub Rogue|r (Wind Shear + Grounding + Tremor + Hex control).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100LSD / LSD2|r (Affliction Lock / Ele or Balance / Resto Shaman — #1 S15 Rot Comp!), |cffffd100WLS|r (Arms Warrior / Affliction Lock / Resto Shaman), |cffffd100Shadowplay / RLS|r.
• |cffffd100|cffcc88ff[Rated BG]|r #1 Mandatory Healer:|r Essential in every RBG roster (Spirit Link Totem + Healing Tide Totem + Ascendance + Windwalk/Tremor/Grounding totems!).]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, TIDAL WAVES & SPIRIT LINK BURST HEALING|r

• |cffffd100[OPENER] First 10 Seconds (Earth Shield & Tidal Waves Prep):|r
  1. Maintain |cffffd100Water Shield|r on yourself and |cffffd100Earth Shield|r (+20% healing received!) on the primary enemy kill target (swap Earth Shield dynamically whenever enemy DPS switch targets!).
  2. Cast |cffffd100Riptide|r on cooldown (grants 2 stacks of |cffffd100Tidal Waves|r = +30% Crit on Healing Surge and -30% cast time on Greater Healing Wave!) -> drop |cffffd100Healing Stream Totem|r on cooldown.
• |cffffd100[BURST HEALING] Emergency Save (When Teammate Drops Below 35%):|r
  1. Hit |cffffd100Unleash Elements|r (+50% next heal with Unleashed Fury) -> |cffffd100Riptide|r -> cast |cffffd100Healing Surge|r (boosted by Tidal Waves + Deep Healing Mastery = 180k+ heal!) or instant |cffffd100Ancestral Swiftness + Greater Healing Wave|r.
  2. |cff33ff66Against Heavy Team Burst / Smoke Bomb:|r Drop |cffffd100Spirit Link Totem|r (equalizes HP percentages across all teammates inside + 10% DR!) + |cffffd100Ascendance|r (duplicates 100% of all healing done across your team!) + |cffffd100Healing Tide Totem|r!]=],
[4] = [=[|cffffd100WIND SHEAR, GROUNDING, DR & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[CONTROL] Wind Shear, Grounding & Tremor Mastery (#1 Gladiator Resto Skill):|r
  1. |cff00ccff12-Second Ranged Kick:|r Use `@focus Wind Shear` (25-yard instant interrupt on 12s CD!) to stop enemy Polymorph, Cyclone, Fear, Chaos Bolt, and healer casts from behind your pillar!
  2. |cff00ccffGrounding & Tremor Totem:|r Drop |cffffd100Grounding Totem|r right before Deep Freeze / Trap / Chaos Bolt lands to absorb it; drop |cffffd100Tremor Totem|r (**usable WHILE FEARED!**) to break Psychic Scream / Intimidating Shout on your entire team!
  3. |cff00ccffFlame Shock + Lava Burst Pressure:|r Keep |cffffd100Flame Shock|r ticking on enemy kill targets to proc instant |cffffd100Lava Surge|r Lava Bursts (guaranteed crits!) for surprise 80k+ healer kill pressure!
• |cffffd100[DR] Diminishing Returns & Healer Lockdown:|r
  1. |cff00ccffStun -> Incap DR:|r Chain |cffffd100Capacitor Totem + Totemic Projection|r (5s AoE stun) -> instant |cffffd100Ancestral Swiftness + Hex|r (8s frog — separate Incap DR!) -> |cffffd100Wind Shear|r for **16+ seconds of solo healer shutdown**!
• |cffffd100[DEFENSE] Fake-Casting & Surviving Melee Trains (Never Overlap!):|r
  1. |cff33ff66Fake-Cast Nature School:|r All Shaman heals + Hex share Nature school — fake-cast Healing Surge at 40% cast bar against Warriors/DKs/Mages, OR pop |cffffd100Spiritwalker's Grace|r (20s cast-while-moving + interrupt immunity!).
  2. |cff33ff66Melee Train Wall:|r Maintain |cffffd100Water Shield|r + |cffffd100Earth Shield|r on yourself, drop |cffffd100Earthgrab Totem|r + |cffffd100Frost Shock|r, kite in |cffffd100Ghost Wolf|r, and rotate |cffffd100Shamanistic Rage|r (-30% ALL DR on 1m CD — usable while stunned!) + |cffffd100Astral Shift|r (-40% DR)!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (RESTO SHAMAN)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. Focus / Mouseover Wind Shear Interrupt (12s CD — Stops Cast):
|cff66ccff#showtooltip Wind Shear|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Wind Shear|r

• 2. Instant Ancestral Swiftness + Mouseover Greater Healing Wave:
|cff66ccff#showtooltip Ancestral Swiftness|r
|cff66ccff/cast Ancestral Swiftness|r
|cff66ccff/cast [@mouseover,help,nodead][@player] Greater Healing Wave|r

• 3. Focus / Mouseover Hex CC (Stops Current Cast):
|cff66ccff#showtooltip Hex|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Hex|r

• 4. Mouseover Purify Spirit (Friendly Dispel) / Purge (Enemy Purge):
|cff66ccff#showtooltip|r
|cff66ccff/cast [@mouseover,help,nodead] Purify Spirit; [@mouseover,harm,nodead][@focus,harm,nodead][] Purge|r

• 5. Capacitor Totem + Totemic Projection Combo (Press Twice):
|cff66ccff#showtooltip Capacitor Totem|r
|cff66ccff/castsequence reset=10 Capacitor Totem, Totemic Projection|r

• 6. Emergency Spirit Link Totem + Healing Tide Totem:
|cff66ccff#showtooltip Spirit Link Totem|r
|cff66ccff/cast Spirit Link Totem|r
|cff66ccff/cast Healing Tide Totem|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (RESTO SHAMAN PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Ringmail Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Pendant of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Ringmail Spaulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Drape of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Ringmail Armor|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armbands of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Ringmail Gauntlets|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Waistguard of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Ringmail Leggings|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Sabatons of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Band of Meditation|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Band of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (All Races):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(CC Break Trinket)|r
• |cffffd100Trinket 2 (Healer Proc):|r |cffa335eePrideful Gladiator's Insignia of Dominance|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Int — or Emblem of Tenacity Battlemaster)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Gavel|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Jade Spirit)|r
• |cffffd100Shield:|r |cffa335eePrideful Gladiator's Redoubt|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Greater Intellect)|r]=]
}

TG.TwinStarPvPGuides["WARLOCK_Affliction"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (AFFLICTION PVP — S15 ROT & RBG KING)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > |cff00ccff6.00% Spell Hit (2,040)|r > |cff00ccffHaste (9,778 Breakpoint)|r > Mastery > PvP Power > Crit.
• |cff66ccffWhy Haste + Mastery Dominate S15 Affliction:|r |cff00ccff9,778 Haste|r adds an extra tick to |cffffd100Agony|r, |cffffd100Corruption|r, and |cffffd100Unstable Affliction|r (generating rapid |cffffd100Nightfall|r Soul Shard procs!), while |cff00ccffMastery (Potent Afflictions)|r multiplies all periodic DoT damage by +55–75% during Soulburn: Soul Swap windows! |cff00ccff6.00% Spell Hit (2,040)|r guarantees zero misses on Fear, Unstable Affliction, and Spell Lock (Draenei needs 1,700 Hit).

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeBrilliant Primordial Ruby|r (+160 Int)
• |cffffd100Yellow:|r |cffa335eeReckless Vermilion Onyx|r (+80 Int / +160 Haste) or |cffa335eeArtful Vermilion Onyx|r (+80 Int / +160 Mastery)
• |cff4488ffBlue:|r |cffa335eeVeiled Imperial Amethyst|r (+80 Int / +160 Hit) or |cffa335eeMysterious Imperial Amethyst|r (+80 Int / +160 PvP Power)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int proc — snapshot with Soulburn: Soul Swap!). Off-Hand: |cffa335eeMajor Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Intellect|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeGreater Haste|r. Legs: |cffa335eeGreater Cerulean Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffTailoring|r (Lightweave Embroidery +2,000 Int cloak proc for DoT snapshotting!) + |cff00ccffEngineering|r (Synapse Springs +1,920 Int on-use + Nitro Boosts in BGs) or |cff00ccffBlacksmithing|r (2 extra sockets = +320 Int / Haste).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Dark Regeneration|r (heals 30% max HP + 25% healing received for 12s — pairs with Healthstone + Battlemaster!).
• |cffffd100T2 (Lv.30):|r |cffffd100Howl of Terror|r (instant AoE Fear peel on 40s CD, reduced by 1s every time you get hit — mandatory vs. melee trains!) or |cffffd100Mortal Coil|r (3s instant horror + 15% HP heal).
• |cffffd100T3 (Lv.45):|r |cffffd100Sacrificial Pact|r (huge 1m CD absorb shield using pet HP — usable while stunned!) or |cffffd100Dark Bargain|r (8s total damage immunity).
• |cffffd100T4 (Lv.60):|r |cffffd100Unbound Will|r (costs 20% HP to instantly clear all stuns, fears, roots & magic debuffs on 1m CD — 2nd PvP Trinket!).
• |cffffd100T5 (Lv.75):|r |cffffd100Grimoire of Supremacy|r (upgrades Felhunter to |cffffd100Observer|r for +20% pet damage + ranged |cffffd100Optical Blast|r interrupt & |cffffd100Clone Magic|r dispel!) or |cffffd100Grimoire of Sacrifice|r (gives YOU instant Spell Lock while silenced).
• |cffffd100T6 (Lv.90):|r |cffffd100Archimonde's Darkness|r (2 charges of Dark Soul: Misery = +30% Haste on demand for DoT snapshotting!) or |cffffd100Kil'jaeden's Cunning|r (cast Malefic Grasp while moving).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Eternal Resolve|r (passive -10% ALL damage taken — mandatory!), |cffa335eeGlyph of Unstable Affliction|r (-0.2s faster UA cast time), |cffa335eeGlyph of Healthstone|r (+100% Healthstone healing over 10s) or |cffa335eeGlyph of Siphon Life|r (Corruption heals 0.5% max HP per tick).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Affliction Lock + Resto Shaman / Resto Druid|r (unstoppable 3-DoT rot + Fear + Observer silence).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100LSD / LSD2|r (Affliction Lock / Ele or Balance / Resto Shaman — #1 S15 Rot Comp!), |cffffd100WLS|r (Arms Warrior / Affliction Lock / Resto Shaman), |cffffd100Shadowplay / RLD|r.
• |cffffd100|cffcc88ff[Rated BG]|r #1 Mandatory Rot DPS:|r Essential in every RBG roster (Soulburn: Soul Swap blankets 10+ players in Unstable Affliction dispel protection!).]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, SOULBURN SNAPSHOT & ROT PRESSURE|r

• |cffffd100[OPENER] First 10 Seconds (Portal Placement & Triple-Target Rot):|r
  1. Place |cffffd100Demonic Circle: Teleport|r behind your starting pillar and drop |cffffd100Demonic Gateway|r across the arena BEFORE gates open!
  2. Apply |cffffd100Curse of the Elements|r (+5% magic damage taken) -> cast |cffffd100Soulburn + Soul Swap|r (applies |cffffd100Agony|r, |cffffd100Corruption|r, and |cffffd100Unstable Affliction|r in 1 instant GCD!) -> |cffffd100Soul Swap|r (inhale -> exhale!) onto Target B & Target C!
• |cffffd100[BURST & KILL WINDOW] Gladiator DoT Snapshotting + Haunt Dump:|r
  1. |cff00ccffDoT Snapshotting Rule (Patch 5.4.8):|r Agony, Corruption, and Unstable Affliction lock in your Intellect, Mastery, Haste, and trinket procs at cast time! Wait for |cffffd100Jade Spirit|r + |cffffd100Prideful Insignia Proc|r -> pop |cffffd100Dark Soul: Misery|r (+30% Haste) + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  2. Cast |cffffd100Soulburn + Soul Swap|r on your kill target (snapshots mega-buffed DoTs!) -> |cffffd100Soul Swap|r exhale onto all 3 enemies!
  3. Lock enemy healer with |cffffd100Fear|r (8s) -> |cffffd100Observer Optical Blast|r (6s silence) -> cast |cffffd100Haunt|r (+35% DoT damage on kill target!) -> channel |cffffd100Malefic Grasp|r -> execute below 20% HP with |cffffd100Drain Soul|r (refunds 3 Soul Shards on kill!).]=],
[4] = [=[|cffffd100PORTAL & GATEWAY KITING, DIMINISHING RETURNS & SURVIVAL|r

• |cffffd100[MOBILITY] Demonic Circle & Gateway Mastery (#1 Gladiator Warlock Skill):|r Always place |cffffd100Demonic Circle: Teleport|r behind a pillar (or on a Z-axis bridge/balcony on Blade's Edge / Dalaran Sewers / Mugambala) and a |cffffd100Demonic Gateway|r across the map. Teleport the instant enemy melee pop Recklessness/Shadow Blades or drop Smoke Bomb!
• |cffffd100[DR] Fear Chains & Diminishing Returns:|r
  1. |cff00ccffFear DR:|r |cffffd100Fear|r (8s -> 4s -> 2s -> Immune for 18s) and |cffffd100Howl of Terror|r (8s AoE Fear) share Fear DR — separate from |cffffd100Mortal Coil|r (3s Horror) and |cffffd100Observer Optical Blast|r (6s Silence)!
  2. |cff00ccff20-Second Solo Healer Chain:|r |cffffd100Fear|r (8s) -> |cffffd100Fear|r (4s) -> |cffffd100Mortal Coil|r (3s) -> |cffffd100Optical Blast|r (6s silence) = **21 seconds of unbroken healer shutdown**!
• |cffffd100[DEFENSE] Cooldown Rotation Against Melee Trains (Never Overlap!):|r
  1. |cff33ff66Wave 1 — Initial Melee Connect:|r Pop |cffffd100Sacrificial Pact|r (huge 1m CD absorb shield using pet HP — usable while stunned!) + |cffffd100Howl of Terror|r -> teleport via |cffffd100Demonic Circle|r.
  2. |cff33ff66Wave 2 — Heavy Burst (Recklessness / Shadow Blades):|r Combine |cffffd100Unending Resolve|r (-40% ALL damage taken + 8s interrupt/silence immunity!) + |cffffd100Dark Regeneration|r + |cffffd100Healthstone|r.
  3. |cff33ff66Wave 3 — Lethal Swap / CC Break:|r Use |cffffd100Unbound Will|r (breaks stuns/fears/roots on 1m CD) or |cffffd100Dark Bargain|r (8s total damage immunity)!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (AFFLICTION WARLOCK)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Dark Soul + On-Use Trinket + Gloves + Soulburn:
|cff66ccff#showtooltip Dark Soul: Misery|r
|cff66ccff/cast Dark Soul: Misery|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Soulburn|r

• 2. Focus / Mouseover Fear (Stops Current Cast):
|cff66ccff#showtooltip Fear|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Fear|r

• 3. Focus / Mouseover Pet Spell Lock / Optical Blast Interrupt (6s Silence):
|cff66ccff#showtooltip|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Optical Blast|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Spell Lock|r

• 4. Demonic Circle Teleport / Summon (Shift = Summon Portal):
|cff66ccff#showtooltip Demonic Circle: Teleport|r
|cff66ccff/cast [mod:shift] Demonic Circle: Summon; Demonic Circle: Teleport|r

• 5. Emergency Dark Regeneration + Healthstone + Battlemaster:
|cff66ccff#showtooltip Dark Regeneration|r
|cff66ccff/cast Dark Regeneration|r
|cff66ccff/use Healthstone|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r

• 6. Focus / Mouseover Clone Magic / Devour Magic Purge:
|cff66ccff#showtooltip|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Clone Magic|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Devour Magic|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (AFFLICTION PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Felweave Cowl|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Pendant of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Felweave Amice|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Felweave Raiment|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Cuffs of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Felweave Handguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Cord of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Felweave Trousers|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Treads of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Band of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Band of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Dominance)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Dominance|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Int — Human pairs with Badge of Dominance)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Spellblade|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Jade Spirit)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Endgame|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Major Intellect)|r]=]
}

TG.TwinStarPvPGuides["WARLOCK_Demonology"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (DEMONOLOGY PVP — ARENA & RBG)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > |cff00ccff6.00% Spell Hit (2,040)|r > Mastery > PvP Power > Haste > Crit.
• |cff66ccffWhy Mastery Dominates S15 Demonology:|r |cff00ccffMastery (Master Demonologist)|r amplifies ALL damage dealt in |cffffd100Metamorphosis|r by up to **3x more** than in caster form — turning |cffffd100Chaos Wave|r, |cffffd100Touch of Chaos|r, and |cffffd100Doom|r into massive unhealable crits! |cff00ccff6.00% Spell Hit (2,040)|r guarantees zero misses on Fear, Axe Toss, and Doom (Draenei needs 1,700 Hit).

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeBrilliant Primordial Ruby|r (+160 Int)
• |cffffd100Yellow:|r |cffa335eeArtful Vermilion Onyx|r (+80 Int / +160 Mastery) or |cffa335eeMystic Sun's Radiance|r (+320 Resilience vs. double melee cleaves)
• |cff4488ffBlue:|r |cffa335eeVeiled Imperial Amethyst|r (+80 Int / +160 Hit) or |cffa335eeMysterious Imperial Amethyst|r (+80 Int / +160 PvP Power)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int proc — snapshot Metamorphosis Doom!). Off-Hand: |cffa335eeMajor Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Intellect|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeGreater Cerulean Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffTailoring|r (Lightweave Embroidery +2,000 Int cloak proc for Metamorphosis burst) + |cff00ccffEngineering|r (Synapse Springs +1,920 Int on-use + Nitro Boosts in BGs) or |cff00ccffBlacksmithing|r (2 extra sockets = +320 Int / Mastery).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Dark Regeneration|r (heals 30% max HP + 25% healing received for 12s — pairs with Healthstone + Battlemaster!).
• |cffffd100T2 (Lv.30):|r |cffffd100Howl of Terror|r (instant AoE Fear peel on 40s CD, reduced by 1s per hit — best vs. melee trains) or |cffffd100Mortal Coil|r (3s instant horror + 15% HP heal).
• |cffffd100T3 (Lv.45):|r |cffffd100Sacrificial Pact|r (huge 1m CD absorb shield using pet HP — usable while stunned!) or |cffffd100Dark Bargain|r (8s total damage immunity).
• |cffffd100T4 (Lv.60):|r |cffffd100Unbound Will|r (costs 20% HP to instantly clear all stuns, fears, roots & magic debuffs on 1m CD — 2nd PvP Trinket!).
• |cffffd100T5 (Lv.75):|r |cffffd100Grimoire of Supremacy|r (upgrades Felguard to |cffffd100Wrathguard|r for +20% pet damage + ranged 4s |cffffd100Axe Toss|r stun + |cffffd100Wrathstorm|r AoE cleave!) or |cffffd100Grimoire of Service|r (2nd Felguard for instant double Axe Toss stun!).
• |cffffd100T6 (Lv.90):|r |cffffd100Archimonde's Darkness|r (2 charges of Dark Soul: Knowledge = +30% Mastery on demand for Metamorphosis burst!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Demon Hunting|r (grants Dark Apotheosis defensive tank stance — +20% damage reduction & instant Demonic Slash while kiting melee!), |cffa335eeGlyph of Eternal Resolve|r (passive -10% ALL damage taken), |cffa335eeGlyph of Imp Swarm|r (summons 4 Wild Imps for instant Demonic Fury & burst!) or |cffa335eeGlyph of Healthstone|r.

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 / 3v3 Arena]|r Best Comps:|r |cffffd100Demonology Lock + Frost Mage / Sub Rogue / Resto Shaman or Resto Druid|r (4s ranged Axe Toss stun + Metamorphosis Chaos Wave 1-shots!).
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight & Base Role:|r High-burst AoE Chaos Wave cleaver + tanky Dark Apotheosis node defender.]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, 900+ DEMONIC FURY & CHAOS WAVE BURST|r

• |cffffd100[OPENER] First 10 Seconds (Portal Placement & Demonic Fury Farming):|r
  1. Place |cffffd100Demonic Circle: Teleport|r behind your starting pillar and drop |cffffd100Demonic Gateway|r across the arena BEFORE gates open!
  2. Apply |cffffd100Curse of the Elements|r + |cffffd100Corruption|r across ALL 3 targets (generates rapid Demonic Fury + instant |cffffd100Molten Core|r Soul Fire procs!) -> build **850–1,000 Demonic Fury** with |cffffd100Shadow Bolt / Soul Fire|r.
• |cffffd100[BURST & KILL WINDOW] Gladiator Metamorphosis + Chaos Wave Sequence:|r
  1. Lock enemy healer with |cffffd100Wrathguard Axe Toss|r (4s ranged stun!) -> chain |cffffd100Fear|r (8s) -> |cffffd100Mortal Coil|r (3s horror).
  2. Enter |cffffd100Metamorphosis|r -> pop |cffffd100Dark Soul: Knowledge|r (+30% Mastery!) + |cffffd100Imp Swarm|r + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  3. Apply snapshotted |cffffd100Doom|r (spawns Wild Imps on crits!) -> slam 2x |cffffd100Chaos Wave|r (massive instant AoE nukes + 50% snare!) -> spam instant |cffffd100Touch of Chaos|r (extends Corruption + usable while moving!) + instant |cffffd100Molten Core Soul Fire|r!]=],
[4] = [=[|cffffd100AXE TOSS STUNS, DARK APOTHEOSIS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[PET MICRO] Wrathguard Axe Toss & Knockback (#1 Gladiator Demo Skill):|r
  1. |cff00ccff4-Second Ranged Stun:|r Bind `@focus Axe Toss` — your Wrathguard throws its axe from 30 yards away to stun the enemy healer for **4 seconds** while you continue dealing full damage!
  2. |cff00ccffCarrion Swarm Knockback:|r In |cffffd100Metamorphosis|r, |cffffd100Carrion Swarm|r is a massive cone knockback + interrupt — blast melee trains off Z-axis bridges (Blade's Edge, Dalaran Sewers, Lumber Mill)!
• |cffffd100[DR] Diminishing Returns & Healer Lockdown:|r
  1. |cff00ccffStun -> Fear -> Horror DR (Zero Overlap!):|r Chain |cffffd100Axe Toss|r (4s Stun DR) -> |cffffd100Fear|r (8s Fear DR) -> |cffffd100Fear|r (4s) -> |cffffd100Mortal Coil|r (3s Horror DR) for **19 seconds of solo healer lockdown**!
• |cffffd100[DEFENSE] Dark Apotheosis Tank Stance & Cooldown Rotation:|r
  1. |cff33ff66Melee Train Wall:|r With |cffffd100Glyph of Demon Hunting|r, toggle |cffffd100Dark Apotheosis|r when tunneled by TSG / Turbo — grants +20% physical damage reduction, +20% Mastery armor, and instant |cffffd100Demonic Slash|r while kiting to your |cffffd100Demonic Circle|r!
  2. |cff33ff66Cooldown Rotation:|r Rotate |cffffd100Sacrificial Pact|r (1m CD absorb — usable while stunned!) -> |cffffd100Unending Resolve|r (-40% ALL DR + 8s interrupt immunity) + |cffffd100Dark Regeneration|r + |cffffd100Healthstone|r -> |cffffd100Unbound Will|r (CC break)!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (DEMONOLOGY WARLOCK)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Metamorphosis + Dark Soul + Imp Swarm + Trinket + Gloves:
|cff66ccff#showtooltip Dark Soul: Knowledge|r
|cff66ccff/cast [nostance:1] Metamorphosis|r
|cff66ccff/cast Dark Soul: Knowledge|r
|cff66ccff/cast Imp Swarm|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r

• 2. Focus / Mouseover Wrathguard Axe Toss (4s Ranged Stun):
|cff66ccff#showtooltip Axe Toss|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Axe Toss|r

• 3. Focus / Mouseover Fear (Stops Current Cast):
|cff66ccff#showtooltip Fear|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Fear|r

• 4. Demonic Circle Teleport / Summon (Shift = Summon Portal):
|cff66ccff#showtooltip Demonic Circle: Teleport|r
|cff66ccff/cast [mod:shift] Demonic Circle: Summon; Demonic Circle: Teleport|r

• 5. Emergency Dark Regeneration + Healthstone + Battlemaster:
|cff66ccff#showtooltip Dark Regeneration|r
|cff66ccff/cast Dark Regeneration|r
|cff66ccff/use Healthstone|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r

• 6. Dark Apotheosis Defensive Tank Form Toggle:
|cff66ccff#showtooltip Dark Apotheosis|r
|cff66ccff/cast !Dark Apotheosis|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (DEMONOLOGY PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Felweave Cowl|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Pendant of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Felweave Amice|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Felweave Raiment|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Cuffs of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Felweave Handguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Cord of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Felweave Trousers|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Treads of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Band of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Band of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Dominance)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Dominance|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Int — Human pairs with Badge of Dominance)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Spellblade|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Jade Spirit)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Endgame|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Major Intellect)|r]=]
}

TG.TwinStarPvPGuides["WARLOCK_Destruction"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (DESTRUCTION PVP — CHAOS BOLT KING)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Intellect > |cff00ccff6.00% Spell Hit (2,040)|r > Mastery > Crit > PvP Power > Haste.
• |cff66ccffWhy Mastery Dominates S15 Destruction:|r |cff00ccffMastery (Emberstorm)|r amplifies ALL Burning Ember spenders (|cffffd100Chaos Bolt|r, |cffffd100Shadowburn|r, and |cffffd100Ember Tap|r self-heals!) by +65–90% — turning Dark Soul Chaos Bolts into **200k+ 1-shot crits** and Ember Tap into a 35% max HP self-heal! |cff00ccff6.00% Spell Hit (2,040)|r guarantees zero misses on Fear, Shadowfury, Chaos Bolt, and Spell Lock (Draenei needs 1,700 Hit).

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeBrilliant Primordial Ruby|r (+160 Int)
• |cffffd100Yellow:|r |cffa335eeArtful Vermilion Onyx|r (+80 Int / +160 Mastery) or |cffa335eeMystic Sun's Radiance|r (+320 Resilience vs. double melee cleaves)
• |cff4488ffBlue:|r |cffa335eeVeiled Imperial Amethyst|r (+80 Int / +160 Hit) or |cffa335eeMysterious Imperial Amethyst|r (+80 Int / +160 PvP Power)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeJade Spirit|r (+1,650 Int proc). Off-Hand: |cffa335eeMajor Intellect|r. Shoulders: |cffa335eeGreater Crane Wing Inscription|r. Cloak: |cffa335eeSuperior Intellect|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeSuper Intellect|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeGreater Cerulean Spellthread|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffTailoring|r (Lightweave Embroidery +2,000 Int cloak proc for Chaos Bolt nukes!) + |cff00ccffEngineering|r (Synapse Springs +1,920 Int on-use + Nitro Boosts in BGs) or |cff00ccffBlacksmithing|r (2 extra sockets = +320 Int / Mastery).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Dark Regeneration|r (heals 30% max HP + 25% healing received for 12s — pairs with Healthstone + Battlemaster!).
• |cffffd100T2 (Lv.30):|r |cffffd100Shadowfury|r (3s ranged AoE stun on 30s CD — guarantees uninterruptible Chaos Bolt landing in 3v3 & RBG!) or |cffffd100Mortal Coil|r (3s instant horror + 15% HP heal in 2v2).
• |cffffd100T3 (Lv.45):|r |cffffd100Sacrificial Pact|r (huge 1m CD absorb shield using pet HP — usable while stunned!) or |cffffd100Dark Bargain|r (8s total damage immunity).
• |cffffd100T4 (Lv.60):|r |cffffd100Unbound Will|r (costs 20% HP to instantly clear all stuns, fears, roots & magic debuffs on 1m CD — 2nd PvP Trinket!).
• |cffffd100T5 (Lv.75):|r |cffffd100Grimoire of Supremacy|r (upgrades Felhunter to |cffffd100Observer|r for ranged |cffffd100Optical Blast|r silence & |cffffd100Clone Magic|r dispel!) or |cffffd100Grimoire of Sacrifice|r (+15% Chaos Bolt/Shadowburn damage + instant Spell Lock while stunned/silenced!).
• |cffffd100T6 (Lv.90):|r |cffffd100Archimonde's Darkness|r (2 charges of Dark Soul: Instability = +30% Crit on demand for back-to-back Chaos Bolt windows!).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Eternal Resolve|r (passive -10% ALL damage taken — mandatory!), |cffa335eeGlyph of Havoc|r (+3 charges on Havoc = copies 1 full Chaos Bolt OR 3 Shadowburns onto a 2nd target!), |cffa335eeGlyph of Conflagrate|r (applies 50% snare without needing Immolate) or |cffa335eeGlyph of Healthstone|r.

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Destruction Lock + Resto Druid / Resto Shaman / Frost Mage|r (Shadowfury + Mortal Coil + double Chaos Bolt 100-to-0s!).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100MLD|r (Frost Mage / Destruction Lock / Resto Druid — #1 S15 Destro Comp!), |cffffd100WLD|r (Arms Warrior / Destruction Lock / Resto Druid), |cffffd100Shadowplay|r (Shadow Priest / Destro Lock / Resto Shaman).
• |cffffd100|cffcc88ff[Rated BG]|r #1 Teamfight Nuke & Base Defender:|r Unmatched RBG teamfight burst (Havoc + Chaos Bolt + triple Shadowburn executes!).]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, 3.5-EMBER HAVOC CHAOS BOLT & SHADOWBURN|r

• |cffffd100[OPENER] First 10 Seconds (Portal Placement & Burning Ember Farming):|r
  1. Place |cffffd100Demonic Circle: Teleport|r behind your starting pillar and drop |cffffd100Demonic Gateway|r across the arena BEFORE gates open!
  2. Apply |cffffd100Curse of the Elements|r + |cffffd100Immolate|r on ALL 3 targets -> use 2 charges of |cffffd100Conflagrate|r (50% snare + Backdraft -30% cast time!) + |cffffd100Incinerate|r until you bank **3.5–4.0 Burning Embers**!
• |cffffd100[BURST & KILL WINDOW] Gladiator Havoc Double-Chaos Bolt Sequence:|r
  1. Lock enemy healer with |cffffd100Fear|r (8s) -> |cffffd100Observer Optical Blast|r (6s silence) -> place |cffffd100Havoc|r on the healer (or 2nd DPS!).
  2. Stun kill target with |cffffd100Shadowfury|r (3s AoE stun — prevents interrupts & grounding!).
  3. Pop |cffffd100Dark Soul: Instability|r (+30% Crit = +30% extra Chaos Bolt damage!) + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  4. Cast |cffffd100Chaos Bolt|r (hits BOTH your kill target AND your Havoc target simultaneously for 180k+ each!) -> cast 2nd |cffffd100Chaos Bolt|r -> execute below 20% HP with |cffffd100Shadowburn|r (refunds 2 Burning Embers if target dies within 5s!).]=],
[4] = [=[|cffffd100THREE-SCHOOL FAKE-CASTING, DR & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[FAKE-CAST] Three-School Spell Lock Baiting (#1 Gladiator Destro Skill):|r Destruction splits **three separate spell schools**: |cff00ccffShadow|r (Fear / Havoc), |cff00ccffFire|r (Incinerate / Immolate), and |cff00ccffChaos|r (Chaos Bolt — getting kicked on Chaos locks ALL schools, so bait interrupts first!):
  1. |cff00ccffBait Kicks with Fear or Incinerate:|r Cast |cffffd100Fear|r (Shadow) or |cffffd100Incinerate|r (Fire) first — if interrupted on Shadow or Fire, your |cffffd100Chaos Bolt|r (Chaos school!) remains **100% castable and uninterruptible**!
• |cffffd100[DR] Shadowfury + Fear Chains & Diminishing Returns:|r
  1. |cff00ccffStun -> Fear DR (Zero Overlap!):|r Chain |cffffd100Shadowfury|r (3s Stun DR) -> |cffffd100Fear|r (8s Fear DR) -> |cffffd100Fear|r (4s) -> |cffffd100Observer Optical Blast|r (6s Silence DR) for **21 seconds of solo healer lockdown**!
• |cffffd100[DEFENSE] Ember Tap Self-Healing & Cooldown Rotation:|r
  1. |cff33ff66Ember Tap Mastery-Scaled Self-Heal:|r Each Burning Ember spent on |cffffd100Ember Tap|r heals you for **30–40% of your max HP** (amplified by Mastery + Dark Regeneration!) — spend 1–2 Embers to survive whenever your healer sits in CC!
  2. |cff33ff66Melee Train Wall:|r Rotate |cffffd100Sacrificial Pact|r (1m CD absorb — usable while stunned!) -> |cffffd100Demonic Circle: Teleport|r behind pillar -> |cffffd100Unending Resolve|r (-40% ALL DR + 8s interrupt immunity!) + |cffffd100Dark Regeneration|r + |cffffd100Healthstone|r -> |cffffd100Unbound Will|r (CC break)!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (DESTRUCTION WARLOCK)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Dark Soul + On-Use Trinket + Gloves + Chaos Bolt:
|cff66ccff#showtooltip Dark Soul: Instability|r
|cff66ccff/cast Dark Soul: Instability|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Chaos Bolt|r

• 2. Focus / Mouseover Havoc (Copies Chaos Bolt / Shadowburn to 2nd Target!):
|cff66ccff#showtooltip Havoc|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Havoc|r

• 3. Focus / Mouseover Fear (Stops Current Cast):
|cff66ccff#showtooltip Fear|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Fear|r

• 4. Focus / Mouseover Pet Optical Blast / Spell Lock (6s Silence):
|cff66ccff#showtooltip|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Optical Blast|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Spell Lock|r

• 5. Demonic Circle Teleport / Summon (Shift = Summon Portal):
|cff66ccff#showtooltip Demonic Circle: Teleport|r
|cff66ccff/cast [mod:shift] Demonic Circle: Summon; Demonic Circle: Teleport|r

• 6. Mouseover Shadowburn Execute (Stops Current Cast):
|cff66ccff#showtooltip Shadowburn|r
|cff66ccff/stopcasting|r
|cff66ccff/cast [@mouseover,harm,nodead][] Shadowburn|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (DESTRUCTION PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Felweave Cowl|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Pendant of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Felweave Amice|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cape of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Felweave Raiment|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Cuffs of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Felweave Handguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Cord of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Felweave Trousers|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Treads of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Band of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Band of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Dominance)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Dominance|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Int — Human pairs with Badge of Dominance)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Spellblade|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Jade Spirit)|r
• |cffffd100Off-Hand:|r |cffa335eePrideful Gladiator's Endgame|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Major Intellect)|r]=]
}

TG.TwinStarPvPGuides["WARRIOR_Arms"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (ARMS PVP — S15 TIER 1 MELEE KING)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Strength > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > Crit > PvP Power > Mastery > Haste.
• |cff66ccffWhy Crit Dominates S15 Arms:|r |cff00ccffCrit|r fuels Rage generation and turns |cffffd100Colossus Smash|r (100% armor ignore for 6.5s!) windows with |cffffd100Mortal Strike|r, |cffffd100Slam|r, |cffffd100Overpower|r, and |cffffd100Execute|r into lethal 160k+ crits! |cff00ccff3.00% Hit & Expertise|r guarantees Colossus Smash, Storm Bolt, Intimidating Shout, and Pummel never miss or get parried/dodged.
• |cffcc88ffRacial & Gear Notes:|r Human/Orc/Dwarf with matching weapon racial needs only |cff00ccff680 Expertise|r (2.00%); Draenei needs only |cff00ccff680 Hit|r (2.00%). Human equips 2x Prideful DPS trinkets (Badge + Insignia); other races pair Medallion + Insignia/Badge for the |cff33ff66+2,600 PvP Power|r 2-set bonus.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeBold Primordial Ruby|r (+160 Str)
• |cffffd100Yellow:|r |cffa335eeInscribed Vermilion Onyx|r (+80 Str / +160 Crit)
• |cff4488ffBlue:|r |cffa335eeEtched Imperial Amethyst|r (+80 Str / +160 Hit) or |cffa335eeSovereign Imperial Amethyst|r (+80 Str / +120 Stam) or |cffa335eeRadiant Wild Jade|r (+160 PvP Power / +160 Crit)

• |cff66ccffEnchants:|r 2H Weapon: |cffa335eeDancing Steel|r (+1,650 Str proc) or |cffa335eeWeapon Chain|r (-60% Disarm duration vs. Rogues/Warriors/Monks — swap via macro!). Shoulders: |cffa335eeGreater Tiger Fang Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeExceptional Strength|r. Gloves: |cffa335eeSuper Strength|r. Legs: |cffa335eeAngerhide Leg Armor|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffBlacksmithing|r (2 extra sockets = +320 Str) + |cff00ccffEngineering|r (Synapse Springs +1,920 Str on-use for Colossus Smash + Nitro Boosts in BGs) or |cff00ccffTailoring|r (Swordguard Embroidery +4,000 AP cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Double Time|r (2 charges of Charge on 20s CD — mandatory for sticking to Mages, Druids, Hunters & healers!).
• |cffffd100T2 (Lv.30):|r |cffffd100Second Wind|r (regenerates 3% max HP per second whenever below 35% HP + generates Rage when stunned/rooted — God-tier in 1v1/2v2/3v3!).
• |cffffd100T3 (Lv.45):|r |cffffd100Disrupting Shout|r (4s AoE interrupt on 40s CD — stops enemy healer casts from 10 yards away while tunneling!) or |cffffd100Staggering Shout|r (5s AoE root).
• |cffffd100T4 (Lv.60):|r |cffffd100Bladestorm|r (6s total CC/root/snare immunity + massive AoE cleave — best in 3v3 & RBG!) or |cffffd100Shockwave|r (4s AoE stun on 20s CD when hitting 3+ targets).
• |cffffd100T5 (Lv.75):|r |cffffd100Safeguard|r (Intervene removes all roots/snares + reduces target's damage taken by 20% for 6s — mandatory #1 Gladiator peel tool!) or |cffffd100Mass Spell Reflection|r (reflects spells for whole team vs. Godcomp/LSD!).
• |cffffd100T6 (Lv.90):|r |cffffd100Storm Bolt|r (4s ranged stun on 30s CD + massive damage on stun-immune targets — mandatory in S15!) or |cffffd100Bloodbath|r (+30% bleed + 50% snare in RBG teamfights).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Unending Rage|r (+20 max Rage = 120 Rage cap for huge Colossus Smash Slam dumps!), |cffa335eeGlyph of Mortal Strike|r (+10% healing received on you — huge with Second Wind & healers!), |cffa335eeGlyph of Bull Rush|r (+15 extra Rage on Charge) or |cffa335eeGlyph of Rude Interruption|r (+6% damage for 20s after Pummel/Disrupting Shout).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[2v2 Arena]|r Best Comps:|r |cffffd100Arms Warrior + Resto Druid / Holy Paladin / Resto Shaman / Mistweaver|r (unstoppable Mortal Wounds + Storm Bolt + Second Wind pressure!).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100WLS|r (Arms Warrior / Affliction Lock / Resto Shaman — #1 S15 Warrior Comp!), |cffffd100TSG|r (Arms Warrior / Frost or Unholy DK / Holy Paladin), |cffffd100Turbo Cleave / KFC / WMD|r.
• |cffffd100|cffcc88ff[Rated BG]|r Premier Melee Cleave & Target-Caller:|r Mortal Wounds (-25% healing) + Bladestorm cleave + Banner utility + Safeguard peels!]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, COLOSSUS SMASH DUMP & EXECUTE ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Battle Stance Rage Pooling):|r
  1. Start in |cffffd100Battle Stance|r (generates massive Rage on melee hits!) -> engage with |cffffd100Charge|r (35 Rage with Glyph of Bull Rush!) -> apply |cffffd100Hamstring|r (50% snare) + |cffffd100Mortal Strike|r (applies 25% Mortal Wounds healing reduction!).
  2. Pool **90–120 Rage** using |cffffd100Mortal Strike|r + |cffffd100Overpower|r (Taste for Blood procs) before committing Colossus Smash + Recklessness!
• |cffffd100[BURST & KILL WINDOW] Gladiator Colossus Smash + Storm Bolt Sequence:|r
  1. Lock enemy healer with |cffffd100Storm Bolt|r (4s ranged stun on 30s CD!) -> chain |cffffd100Intimidating Shout|r (8s Fear) -> |cffffd100Disrupting Shout|r (4s AoE interrupt).
  2. Slam |cffffd100Colossus Smash|r on kill target (100% armor ignore for 6.5s — resets automatically via Sudden Death!).
  3. Pop |cffffd100Recklessness|r + |cffffd100Skull Banner|r (+20% Crit damage for whole team!) + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  4. Unload |cffffd100Mortal Strike|r -> |cffffd100Slam|r x3 (cleaves nearby enemies during Sweeping Strikes!) -> |cffffd100Heroic Strike|r (off GCD when above 80 Rage!) -> execute below 20% HP with |cffffd100Execute|r!]=],
[4] = [=[|cffffd100STANCE DANCING, SAFEGUARD PEELS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[DEFENSE] Defensive Stance + Safeguard Mastery (#1 Gladiator Warrior Skill):|r
  1. |cff00ccff-25% ALL Damage Reduction Stance:|r The moment enemy DPS swap to you (Rogue Shadow Blades, Mage Deep Freeze, Warlock Chaos Bolt), immediately swap to |cffffd100Defensive Stance|r (-25% ALL damage taken passively!) — you can still use Mortal Strike, Colossus Smash, Storm Bolt, and Execute inside Defensive Stance!
  2. |cff00ccffSafeguard Healer Peel:|r Intervene your healer (or drop |cffffd100Mocking Banner|r + Intervene it to leap out of danger!) with |cffffd100Safeguard|r — breaks all roots/snares on them AND reduces all damage they take by **20% for 6 seconds**!
• |cffffd100[DR] Diminishing Returns, Spell Reflection & Healer Lockdown:|r
  1. |cff00ccffStun + Fear DR (Zero Overlap!):|r Chain |cffffd100Storm Bolt|r (4s Stun DR) -> |cffffd100Intimidating Shout|r (8s Fear DR) -> |cffffd100Disrupting Shout|r (4s interrupt) + |cffffd100Pummel|r (4s kick) for **20 seconds of solo healer shutdown**!
  2. |cff00ccffSpell Reflection Timing:|r Pop |cffffd100Spell Reflection|r (or |cffffd100Mass Spell Reflection|r) at 80% of enemy Polymorph, Cyclone, Fear, or Chaos Bolt casts to bounce the spell right back onto the enemy caster!
• |cffffd100[DEFENSE] Cooldown Rotation (Never Overlap!):|r
  1. |cff33ff66Melee Trains (TSG / Turbo / Kitty):|r Swap to |cffffd100Defensive Stance|r + |cffffd100Die by the Sword|r (100% Parry + 20% DR for 8s!) + |cffffd100Disarm|r (8s disarm on enemy Warrior/DK/Hunter!).
  2. |cff33ff66CC Break & Second Wind:|r Break Fears/Saps/Incapacitates with |cffffd100Berserker Rage|r (+10% physical damage + enrage!), and kite around pillars below 35% HP so |cffffd100Second Wind|r + |cffffd100Enraged Regeneration|r heal you back to full!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (ARMS WARRIOR)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Recklessness + Skull Banner + Trinket + Gloves + Colossus Smash:
|cff66ccff#showtooltip Recklessness|r
|cff66ccff/cast Recklessness|r
|cff66ccff/cast Skull Banner|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Colossus Smash|r

• 2. Focus / Mouseover Storm Bolt (4s Ranged Stun):
|cff66ccff#showtooltip Storm Bolt|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Storm Bolt|r

• 3. Focus / Mouseover Pummel Interrupt (Stops Cast):
|cff66ccff#showtooltip Pummel|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Pummel|r

• 4. Mouseover Safeguard Healer Peel / Mocking Banner Escape:
|cff66ccff#showtooltip Safeguard|r
|cff66ccff/cast [@mouseover,help,nodead][@party1,help,nodead][] Safeguard|r

• 5. Battle / Defensive Stance Instant Toggle:
|cff66ccff#showtooltip|r
|cff66ccff/cast [stance:1] Defensive Stance; Battle Stance|r

• 6. Emergency Die by the Sword + Rallying Cry + Enraged Regeneration:
|cff66ccff#showtooltip Die by the Sword|r
|cff66ccff/cast Die by the Sword|r
|cff66ccff/cast Rallying Cry|r
|cff66ccff/cast Enraged Regeneration|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (ARMS PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Plate Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Choker of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Plate Shoulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cloak of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Plate Chestpiece|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armplates of Proficiency|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Plate Gauntlets|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Girdle of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Plate Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Warboots of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Signet of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Signet of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Victory)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Victory|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Str — Human pairs with Badge of Victory)|r
• |cffffd100Weapon (2H):|r |cffa335eePrideful Gladiator's Greatsword|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Dancing Steel)|r]=]
}

TG.TwinStarPvPGuides["WARRIOR_Fury"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (FURY PVP — TITAN'S GRIP BURST)|r

• |cff00ff88Stat Priority [Arena & RBG]:|r Strength > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > Crit > Mastery > PvP Power > Haste.
• |cff66ccffWhy Crit + Mastery Dominate S15 Fury:|r |cffffd100Bloodthirst|r has **2x Crit chance** — landing a Bloodthirst crit activates |cffffd100Enrage|r (+10% physical damage + 10 Rage + activates |cffffd100Raging Blow|r!), while |cff00ccffMastery (Unshackled Fury)|r amplifies ALL damage while Enraged by +45–60% during Colossus Smash windows! |cff00ccff3.00% Hit & Expertise|r guarantees Colossus Smash, Storm Bolt, and Pummel never miss.
• |cffcc88ffRacial & Gear Notes:|r Human/Orc/Dwarf with matching weapon racial needs only |cff00ccff680 Expertise|r (2.00%); Draenei needs only |cff00ccff680 Hit|r (2.00%). Human equips 2x Prideful DPS trinkets (Badge + Insignia); other races pair Medallion + Insignia/Badge for the |cff33ff66+2,600 PvP Power|r 2-set bonus.

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeBold Primordial Ruby|r (+160 Str)
• |cffffd100Yellow:|r |cffa335eeInscribed Vermilion Onyx|r (+80 Str / +160 Crit)
• |cff4488ffBlue:|r |cffa335eeEtched Imperial Amethyst|r (+80 Str / +160 Hit) or |cffa335eeRadiant Wild Jade|r (+160 PvP Power / +160 Crit)

• |cff66ccffEnchants:|r Dual-Wield 2H Weapons (Titan's Grip): MH |cffa335eeDancing Steel|r (+1,650 Str proc), OH |cffa335eeDancing Steel|r (or |cffa335eeWeapon Chain|r vs. Rogues/Warriors/Monks). Shoulders: |cffa335eeGreater Tiger Fang Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeGlorious Stats|r. Bracers: |cffa335eeExceptional Strength|r. Gloves: |cffa335eeSuper Strength|r. Legs: |cffa335eeAngerhide Leg Armor|r. Boots: |cffa335eePandaren's Step|r.
• |cff00ff88Professions:|r |cff00ccffBlacksmithing|r (2 extra sockets = +320 Str) + |cff00ccffEngineering|r (Synapse Springs +1,920 Str on-use for Colossus Smash + Nitro Boosts in BGs) or |cff00ccffTailoring|r (Swordguard Embroidery +4,000 AP cloak proc).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & ARENA / RBG COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Double Time|r (2 charges of Charge on 20s CD — mandatory for sticking to healers & casters!).
• |cffffd100T2 (Lv.30):|r |cffffd100Second Wind|r (regenerates 3% max HP per second below 35% HP + Rage when stunned/rooted — best in 1v1/2v2) or |cffffd100Enraged Regeneration|r (instant 10% + 20% HoT usable while stunned!).
• |cffffd100T3 (Lv.45):|r |cffffd100Disrupting Shout|r (4s AoE interrupt on 40s CD) or |cffffd100Piercing Howl|r (spammable 15-yard AoE 50% snare — frees Fury from GCD-heavy Hamstring!).
• |cffffd100T4 (Lv.60):|r |cffffd100Bladestorm|r (6s CC immunity + massive dual-2H AoE cleave) or |cffffd100Dragon Roar|r (100% Crit + 100% armor-ignore AoE knockback nuke!).
• |cffffd100T5 (Lv.75):|r |cffffd100Safeguard|r (Intervene breaks roots/snares + -20% damage taken on healer/partner for 6s — #1 Gladiator peel tool!) or |cffffd100Mass Spell Reflection|r.
• |cffffd100T6 (Lv.90):|r |cffffd100Storm Bolt|r (4s ranged stun on 30s CD + massive off-hand/main-hand dual-2H damage — God-tier in Fury!) or |cffffd100Bloodbath|r (+30% bleed + 50% snare).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Unending Rage|r (+20 max Rage = 120 Rage cap — mandatory for 3x Raging Blow + Wild Strike Colossus Smash dumps!), |cffa335eeGlyph of Raging Wind|r (+10% Whirlwind after Raging Blow), |cffa335eeGlyph of Bull Rush|r (+15 extra Rage on Charge) or |cffa335eeGlyph of Death From Above|r (-15s Heroic Leap CD).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cff00ff88[1v1 / 2v2 Arena]|r Best Comps:|r |cffffd100Fury Warrior + Holy Paladin / Resto Druid / Disc Priest|r (unstoppable 20-second Colossus Smash 100-to-0 bursts!).
• |cffffd100|cff66ccff[3v3 Arena]|r Tier 1 Comps:|r |cffffd100TSG|r (Fury Warrior / Frost or Unholy DK / Holy Paladin), |cffffd100KFC|r (Fury Warrior / BM or MM Hunter / Healer), |cffffd100WLS|r.
• |cffffd100|cffcc88ff[Rated BG]|r Teamfight Role:|r Single-target healer-deleter (20s Colossus Smash windows + Skull Banner + Rallying Cry!).]=],
[3] = [=[|cffffd100HOW TO PLAY: OPENER, 2-STACK RAGING BLOW & COLOSSUS SMASH BURST|r

• |cffffd100[OPENER] First 10 Seconds (Raging Blow & Rage Banking):|r
  1. Start in |cffffd100Battle Stance|r -> engage with |cffffd100Charge|r + |cffffd100Piercing Howl|r (50% AoE snare) -> hit |cffffd100Bloodthirst|r (4.5s CD — procs Enrage & Raging Blow!).
  2. Build **2 charges of Raging Blow** + **100–120 Rage** before committing |cffffd100Colossus Smash|r (20s CD)!
• |cffffd100[BURST & KILL WINDOW] Gladiator Dual-2H 100-to-0 Sequence:|r
  1. Lock enemy healer with |cffffd100Storm Bolt|r (4s ranged stun!) -> chain |cffffd100Intimidating Shout|r (8s Fear) -> |cffffd100Disrupting Shout|r (4s AoE interrupt).
  2. Slam |cffffd100Colossus Smash|r on kill target (100% armor ignore for 6.5s!).
  3. Pop |cffffd100Recklessness|r + |cffffd100Skull Banner|r (+20% Crit damage!) + |cffffd100Berserker Rage|r (guarantees Enrage!) + |cffffd100Prideful On-Use Badge|r + |cffffd100Synapse Springs|r.
  4. Unload |cffffd100Raging Blow|r -> |cffffd100Bloodthirst|r (generates 3rd Raging Blow!) -> |cffffd100Raging Blow|r -> |cffffd100Dragon Roar|r (or |cffffd100Wild Strike|r / |cffffd100Heroic Strike|r off GCD) -> execute below 20% HP with dual-2H |cffffd100Execute|r!]=],
[4] = [=[|cffffd100STANCE DANCING, SAFEGUARD PEELS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[DEFENSE] Defensive Stance + Safeguard Mastery (#1 Gladiator Warrior Skill):|r
  1. |cff00ccff-25% ALL Damage Reduction Stance:|r Fury takes +10% extra damage while Berserker Rage/Enraged if not careful — the instant enemy DPS swap to you (Rogue Shadow Blades, Mage Deep Freeze, Warlock Chaos Bolt), immediately swap to |cffffd100Defensive Stance|r (-25% ALL damage taken passively!) while continuing to Bloodthirst and Raging Blow!
  2. |cff00ccffSafeguard Healer Peel:|r Intervene your healer (or drop |cffffd100Mocking Banner|r + Intervene it to leap behind a pillar!) with |cffffd100Safeguard|r — breaks all roots/snares AND reduces all damage they take by **20% for 6 seconds**!
• |cffffd100[DR] Diminishing Returns, Spell Reflection & Healer Lockdown:|r
  1. |cff00ccffStun + Fear DR (Zero Overlap!):|r Chain |cffffd100Storm Bolt|r (4s Stun DR) -> |cffffd100Intimidating Shout|r (8s Fear DR) -> |cffffd100Disrupting Shout|r (4s interrupt) + |cffffd100Pummel|r (4s kick) for **20 seconds of solo healer shutdown**!
  2. |cff00ccffSpell Reflection Timing:|r Pop |cffffd100Spell Reflection|r (or |cffffd100Mass Spell Reflection|r) at 80% of enemy Polymorph, Cyclone, Fear, or Chaos Bolt casts to bounce the spell right back onto the caster!
• |cffffd100[DEFENSE] Cooldown Rotation (Never Overlap!):|r
  1. |cff33ff66Melee Trains (TSG / Turbo / Kitty):|r Swap to |cffffd100Defensive Stance|r + |cffffd100Die by the Sword|r (100% Parry + 20% DR for 8s!) + |cffffd100Disarm|r (8s disarm on enemy Warrior/DK/Hunter!).
  2. |cff33ff66CC Break & Second Wind:|r Break Fears/Saps/Incapacitates with |cffffd100Berserker Rage|r (+10% physical damage + activates Raging Blow!), and kite around pillars below 35% HP so |cffffd100Second Wind|r + |cffffd100Bloodthirst|r (heals 2% max HP every 4.5s!) heal you back to full!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (FURY WARRIOR)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. One-Button Recklessness + Skull Banner + Berserker Rage + Trinket + Gloves:
|cff66ccff#showtooltip Recklessness|r
|cff66ccff/cast Recklessness|r
|cff66ccff/cast Skull Banner|r
|cff66ccff/cast Berserker Rage|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/use 10|r
|cff66ccff/cast Colossus Smash|r

• 2. Focus / Mouseover Storm Bolt (4s Ranged Stun):
|cff66ccff#showtooltip Storm Bolt|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Storm Bolt|r

• 3. Focus / Mouseover Pummel Interrupt (Stops Cast):
|cff66ccff#showtooltip Pummel|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Pummel|r

• 4. Mouseover Safeguard Healer Peel / Mocking Banner Escape:
|cff66ccff#showtooltip Safeguard|r
|cff66ccff/cast [@mouseover,help,nodead][@party1,help,nodead][] Safeguard|r

• 5. Battle / Defensive Stance Instant Toggle:
|cff66ccff#showtooltip|r
|cff66ccff/cast [stance:1] Defensive Stance; Battle Stance|r

• 6. Emergency Die by the Sword + Rallying Cry + Enraged Regeneration:
|cff66ccff#showtooltip Die by the Sword|r
|cff66ccff/cast Die by the Sword|r
|cff66ccff/cast Rallying Cry|r
|cff66ccff/cast Enraged Regeneration|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (FURY PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Plate Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Choker of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Plate Shoulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cloak of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Plate Chestpiece|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armplates of Proficiency|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Plate Gauntlets|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Girdle of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Plate Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Warboots of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Signet of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Signet of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (Non-Human):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Human uses Badge of Victory)|r
• |cffffd100Trinket 2 (All Races):|r |cffa335eePrideful Gladiator's Insignia of Victory|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Proc Str — Human pairs with Badge of Victory)|r
• |cffffd100Main Hand (2H):|r |cffa335eePrideful Gladiator's Greatsword|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Titan's Grip 2H — Dancing Steel)|r
• |cffffd100Off-Hand (2H):|r |cffa335eePrideful Gladiator's Greatsword|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Titan's Grip 2H — Dancing Steel)|r]=]
}

TG.TwinStarPvPGuides["WARRIOR_Protection"] = {
[1] = [=[|cffffd100STATS, PVP CAPS, GEMS & ENCHANTS (PROTECTION RBG FLAG CARRIER)|r

• |cff00ff88Stat Priority [RBG Flag Carrier & Base Defender]:|r Stamina > Mastery > PvP Resilience > |cff00ccff3.00% Melee Hit (1,020)|r = |cff00ccff3.00% Expertise (1,020)|r > Dodge / Parry > Crit > PvP Power.
• |cff66ccffWhy These Stats Win Games:|r |cff00ccffStamina & Mastery (Critical Block)|r maximize Shield Block + massive Vengeance-powered |cffffd100Shield Barrier|r absorbs (up to 100% of your max HP!), while |cff00ccff3.00% Hit & Expertise|r guarantees Shield Slam, Shockwave, Storm Bolt, and Pummel never miss!

|cffffd100GEMS, ENCHANTS & PVP PROFESSIONS|r
• |cffcc88ffMeta:|r |cffa335eeAustere Primal Diamond|r (+324 Stamina +2% Armor) or |cffa335eeTyrannical Primal Diamond|r (+665 PvP Power +775 Resilience)
• |cffff4444Red:|r |cffa335eeSovereign Imperial Amethyst|r (+80 Str / +120 Stam) or |cffa335eeBold Primordial Ruby|r (+160 Str)
• |cffffd100Yellow:|r |cffa335eeMystic Sun's Radiance|r (+320 PvP Resilience) or |cffa335eeFractured Sun's Radiance|r (+320 Mastery)
• |cff4488ffBlue:|r |cffa335eeSolid River's Heart|r (+240 Stamina)

• |cff66ccffEnchants:|r Main-Hand: |cffa335eeDancing Steel|r (+1,650 Str proc for huge Vengeance Shield Barrier absorbs) or |cffa335eeWeapon Chain|r (-60% Disarm duration vs. Rogues/Warriors/Monks). Shield: |cffa335eeGreater Parry|r. Shoulders: |cffa335eeGreater Ox Horn Inscription|r. Cloak: |cffa335eeSuperior Critical Strike|r. Chest: |cffa335eeSuperior Stamina|r. Bracers: |cffa335eeMajor Dodge|r. Gloves: |cffa335eeSuperior Mastery|r. Legs: |cffa335eeIronscale Leg Armor|r. Boots: |cffa335eePandaren's Step|r (Movement Speed + Mastery).
• |cff00ff88Professions:|r |cff00ccffEngineering|r (Nitro Boosts belt sprint + Goblin Glider parachute for WSG / Twin Peaks roof leaps!) + |cff00ccffBlacksmithing|r (2 extra sockets = +480 Stam / +640 Resilience) or |cff00ccffJewelcrafting|r (2x +320 Stam Serpent's Eyes).]=],
[2] = [=[|cffffd100TALENTS, GLYPHS & RBG / ARENA COMPS (SEASON 15)|r

• |cffffd100T1 (Lv.15):|r |cffffd100Double Time|r (2 charges of Charge on 20s CD — lets you Charge enemy healers/pets across mid-field while carrying the flag!).
• |cffffd100T2 (Lv.30):|r |cffffd100Second Wind|r (regenerates 3% max HP per second below 35% HP + Rage when stunned/rooted — God-tier for Flag Carriers & 1v2 node defense!) or |cffffd100Impending Victory|r (20% instant self-heal every 30s).
• |cffffd100T3 (Lv.45):|r |cffffd100Disrupting Shout|r (4s AoE interrupt on 40s CD) or |cffffd100Piercing Howl|r (spammable 15-yard AoE 50% snare to kite melee trains!).
• |cffffd100T4 (Lv.60):|r |cffffd100Shockwave|r (4s AoE cone stun on 20s CD when hitting 3+ targets — best flag-room & node peel!).
• |cffffd100T5 (Lv.75):|r |cffffd100Safeguard|r (Intervene friendly/Mocking Banner breaks ALL roots/snares + reduces damage taken by 20% for 6s — mandatory for Flag Carrying!) or |cffffd100Mass Spell Reflection|r (reflects spells for whole team vs. caster cleaves!).
• |cffffd100T6 (Lv.90):|r |cffffd100Storm Bolt|r (4s ranged stun on 30s CD — core base-capper lockdown!) or |cffffd100Bloodbath|r (AoE 50% snare).

|cffffd100MAJOR PVP GLYPHS|r
• |cff66ccffMajor Glyphs:|r |cffa335eeGlyph of Shield Slam|r (Shield Slam dispels 1 beneficial magic buff — strips enemy Freedom/Shields!), |cffa335eeGlyph of Death From Above|r (-15s shorter Heroic Leap CD = 30s leap across roofs!), |cffa335eeGlyph of Bull Rush|r (+15 extra Rage on Charge) or |cffa335eeGlyph of Gag Order|r (Heroic Throw silences target for 3s from 30 yards away!).

|cffffd100ARENA & RATED BATTLEGROUND COMPOSITIONS|r
• |cffffd100|cffcc88ff[Rated BG]|r Primary Role (Warsong Gulch / Twin Peaks):|r Elite Mobility Flag Carrier (Heroic Leap + Double Charge + Safeguard to Mocking Banner/teammates!).
• |cffffd100|cffcc88ff[Rated BG]|r Base Defender (Arathi Basin / Battle for Gilneas / Deepwind Gorge):|r Unkillable node anchor — throw |cffffd100Heroic Throw|r (3s ranged silence with glyph!) + |cffffd100Storm Bolt|r to stop flag caps from afar!]=],
[3] = [=[|cffffd100HOW TO PLAY: FLAG MOBILITY, SHIELD BARRIER & VENGEANCE ROTATION|r

• |cffffd100[OPENER] First 10 Seconds (Flag Pick & Mobility Chain):|r
  1. Stay in |cffffd100Defensive Stance|r (-25% ALL damage taken passively!) -> grab flag -> |cffffd100Heroic Leap|r (30s CD with glyph!) -> |cffffd100Safeguard (Intervene)|r to a teammate ahead -> |cffffd100Charge|r an enemy pet/caster across mid-field!
  2. Apply |cffffd100Thunder Clap|r (Weakened Blows -10% physical damage + Deep Wounds bleed) + |cffffd100Piercing Howl|r (50% AoE snare) -> build Rage with |cffffd100Shield Slam|r (purges enemy Freedom/Shields!) and |cffffd100Revenge|r.
• |cffffd100[SUSTAINED SURVIVAL] Active Mitigation (Shield Barrier vs. Shield Block):|r
  1. |cff00ccffMagic Bursts or High Flag Stacks (60 Rage):|r Dump 60 Rage into |cffffd100Shield Barrier|r — scales with **Vengeance AP** to create a massive **200k–350k+ ALL-damage absorb shield** (absorbs Chaos Bolts, Deep Freezes, and melee bleeds alike!).
  2. |cff00ccffPhysical Melee Trains (60 Rage):|r Pop |cffffd100Shield Block|r (100% Block + Critical Block for 6s) -> weave |cffffd100Impending Victory|r (20% instant self-heal!).
• |cffffd100[RBG] Mocking Banner + Safeguard Roof Escape (WSG / Twin Peaks):|r Drop |cffffd100Mocking Banner|r on the upper balcony -> jump down -> wait 2 seconds for melee to follow -> |cffffd100Safeguard (Intervene)|r your Mocking Banner to fly right back onto the roof while breaking all roots!]=],
[4] = [=[|cffffd100BANNER ESCAPES, DIMINISHING RETURNS & SURVIVAL (GLADIATOR TACTICS)|r

• |cffffd100[MOBILITY] Mocking Banner + Safeguard Root-Break (#1 Gladiator Prot Skill):|r You have **3 independent gap-closers / escapes** while carrying the flag:
  1. |cff00ccffSafeguard Friendly / Banner Jump:|r Intervene any teammate or your own |cffffd100Mocking Banner|r — breaks ALL roots/snares (Frost Nova, Chains of Ice, Entangling Roots) AND grants **-20% damage taken for 6s**!
  2. |cff00ccffHeroic Leap + Double Charge:|r Leap across WSG/Twin Peaks ledges every 30s (glyphed!) and Charge enemy healers/pets forward toward your base!
• |cffffd100[DR] Caster Shutdown & Base Cap Stall Chains:|r
  1. |cff00ccffStun + Fear + Silence DR (Zero Overlap!):|r Chain |cffffd100Heroic Throw|r (3s ranged silence with Glyph of Gag Order!) -> |cffffd100Storm Bolt|r (4s stun) -> |cffffd100Shockwave|r (4s AoE stun) -> |cffffd100Intimidating Shout|r (8s Fear) -> |cffffd100Disrupting Shout|r (4s interrupt) to stall node caps for **23+ seconds**!
  2. |cff00ccffSpell Reflection Timing:|r Pop |cffffd100Spell Reflection|r (or |cffffd100Mass Spell Reflection|r) at 80% of enemy Polymorph, Cyclone, Fear, or Chaos Bolt casts to bounce the spell right back onto the caster!
• |cffffd100[DEFENSE] Cooldown Rotation (High Flag Carrier Debuff Stacks):|r
  1. |cff33ff66Wave 1 — Initial Push:|r Pop |cffffd100Demoralizing Shout|r (-20% damage dealt by all nearby enemies for 10s!) + |cffffd100Disarm|r (8s disarm on enemy Warrior/DK/Hunter) + 60-Rage |cffffd100Shield Barrier|r.
  2. |cff33ff66Wave 2 — Heavy Burst (Shadow Blades / Recklessness / Chaos Bolt):|r Pop |cffffd100Shield Wall|r (-40% ALL damage taken for 12s!).
  3. |cff33ff66Wave 3 — 5+ Flag Carrier Debuff Stacks:|r Combine |cffffd100Last Stand|r (+30% max HP for 20s!) + |cffffd100Rallying Cry|r (+20% team max HP!) + |cffffd100Battlemaster Trinket|r -> hit |cffffd100Enraged Regeneration|r (heals 30% of that massive boosted HP pool!) + |cffffd100Impending Victory|r!]=],
[5] = [=[|cffffd100ARENA & RBG MACROS + RECOMMENDED PVP ADDONS (PROTECTION WARRIOR)|r

• |cffffd100Essential PvP Addons (TwinStar 5.4.8):|r |cff00ccffGladius|r (arena frames, DR & trinket tracker), |cff00ccffOmniBar|r (tracks enemy kicks & offensive CDs), |cff00ccffLoseControl|r (shows CC icons on player/party), |cff00ccffBattlegroundTargets|r (RBG enemy healer & FC targeting).

|cffffd100RECOMMENDED PVP MACROS (CLICK BOX -> CTRL+C)|r
• 1. Emergency Last Stand + Rallying Cry + Battlemaster + Enraged Regeneration:
|cff66ccff#showtooltip Last Stand|r
|cff66ccff/cast Last Stand|r
|cff66ccff/cast Rallying Cry|r
|cff66ccff/use 13|r
|cff66ccff/use 14|r
|cff66ccff/cast Enraged Regeneration|r

• 2. Mouseover Safeguard Healer / Teammate Root-Break Peel:
|cff66ccff#showtooltip Safeguard|r
|cff66ccff/cast [@mouseover,help,nodead][@party1,help,nodead][] Safeguard|r

• 3. Focus / Mouseover Storm Bolt (4s Ranged Stun):
|cff66ccff#showtooltip Storm Bolt|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Storm Bolt|r

• 4. Focus / Mouseover Heroic Throw (3s Ranged Silence w/ Glyph):
|cff66ccff#showtooltip Heroic Throw|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Heroic Throw|r

• 5. Focus / Mouseover Pummel Interrupt (Stops Cast):
|cff66ccff#showtooltip Pummel|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Pummel|r

• 6. Focus / Mouseover Disarm:
|cff66ccff#showtooltip Disarm|r
|cff66ccff/cast [@focus,harm,nodead][@mouseover,harm,nodead][] Disarm|r]=],
[6] = [=[|cffffd100PRIDEFUL GLADIATOR S15 BIS GEAR (PROTECTION PVP — ILVL 550)|r
• |cffffd100Head:|r |cffa335eePrideful Gladiator's Plate Helm|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Neck:|r |cffa335eePrideful Gladiator's Choker of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Shoulders:|r |cffa335eePrideful Gladiator's Plate Shoulders|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Back:|r |cffa335eePrideful Gladiator's Cloak of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Chest:|r |cffa335eePrideful Gladiator's Plate Chestpiece|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Wrists:|r |cffa335eePrideful Gladiator's Armplates of Proficiency|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Hands:|r |cffa335eePrideful Gladiator's Plate Gauntlets|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Waist:|r |cffa335eePrideful Gladiator's Girdle of Prowess|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Legs:|r |cffa335eePrideful Gladiator's Plate Legguards|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Feet:|r |cffa335eePrideful Gladiator's Warboots of Alacrity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 1:|r |cffa335eePrideful Gladiator's Signet of Accuracy|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Ring 2:|r |cffa335eePrideful Gladiator's Signet of Cruelty|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor)|r
• |cffffd100Trinket 1 (All Races):|r |cffa335eePrideful Gladiator's Medallion of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(CC Break — Human uses Badge of Victory)|r
• |cffffd100Trinket 2 (Flag Carrier):|r |cffa335eePrideful Gladiator's Emblem of Tenacity|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Battlemaster HP Use — +2600 PvP Power 2-Set)|r
• |cffffd100Main Hand:|r |cffa335eePrideful Gladiator's Slicer|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Dancing Steel)|r
• |cffffd100Shield:|r |cffa335eePrideful Gladiator's Shield Wall|r |cffff8000[550 S15 Prideful]|r |cffaaaaaa(Conquest Vendor — Greater Parry)|r]=]
}

-- ============================================================================
-- TwinGear: PvP Arena & RBG Tactics (MoP 5.4.8 — TwinStar Helios)
-- ============================================================================
local PVP_TACTICS_TABS = {
    {
        name = "1. All 11 Classes Comps",
        entries = {
            {
                announce = "[DK PvP Comps] 3v3: Walking Dead (Frost/WW/Heal), TSG (Arms/DK/Heal), Shadowcleave (Unholy/Affli/Heal). 2v2: Frost/Unholy + Holy Pala or Mistweaver!",
                text = [=[|cffffd100DEATH KNIGHT — BEST 3v3 & 2v2 ARENA COMPS (FROST / UNHOLY / BLOOD)|r
• |cff00ff88Tier-1 3v3 Comps:|r |cffffd100Walking Dead|r (Frost DK + Windwalker Monk + HPala/RShaman), |cffffd100TSG|r (Arms Warrior + Frost/Unholy DK + HPala), |cffffd100Shadowcleave|r (Unholy DK + Affliction Warlock + RShaman/MW).
• |cff66ccffBest 2v2 Comps:|r Frost or Unholy DK + Holy Paladin / Mistweaver Monk / Resto Druid (Necrotic Strike + Asphyxiate healer dampener).
• |cffcc88ffCore Win Condition:|r Grip healer into Leg Sweep / Shockwave / Asphyxiate -> stack |cff66ccffNecrotic Strike|r + |cff66ccffSoul Reaper|r at 35% HP while Strangulating off-DR.]=]
            },
            {
                announce = "[Druid PvP Comps] 3v3: Godcomp (Frost Mage/Spriest/RDruid), LSD2 (Boomkin/Affli/RShaman), Kitty Cleave (Feral/Arms/HPala). 2v2: Feral/Disc or RDruid/Hunter!",
                text = [=[|cffffd100DRUID — BEST 3v3 & 2v2 ARENA COMPS (RESTORATION / BALANCE / FERAL)|r
• |cff00ff88Restoration 3v3:|r |cffffd100Godcomp|r (Frost Mage + Shadow Priest + RDruid — #1 control comp in 5.4.8), |cffffd100RMD|r (Sub Rogue + Frost Mage + RDruid), |cffffd100WLD|r (Arms Warrior + Affli Warlock + RDruid).
• |cff66ccffBalance & Feral 3v3:|r |cffffd100LSD2|r (Balance Druid + Affli Warlock + RShaman), |cffffd100Kitty Cleave|r (Feral + Arms Warrior + HPala), |cffffd100Jungle Cleave|r (Feral + MM/BM Hunter + Disc Priest).
• |cffcc88ffCore Win Condition:|r Bash/Maim kill target -> |cff66ccffCyclone|r enemy healer off-DR (never overlap with Fear/Poly!) -> Starfall/Incarnation burst.]=]
            },
            {
                announce = "[Hunter PvP Comps] 3v3: Jungle Cleave (MM/Feral/Disc), PHP (MM/Ret/Disc), KFC (MM/Arms/RShaman). 2v2: MM Hunter + Disc Priest or Resto Druid!",
                text = [=[|cffffd100HUNTER — BEST 3v3 & 2v2 ARENA COMPS (MARKSMANSHIP / BEAST MASTERY / SURVIVAL)|r
• |cff00ff88Tier-1 3v3 Comps:|r |cffffd100Jungle Cleave|r (MM Hunter + Feral Druid + Disc Priest), |cffffd100PHP|r (MM Hunter + Ret Paladin + Disc Priest), |cffffd100KFC|r (MM Hunter + Arms Warrior + RShaman/HPala), |cffffd100Thug Cleave|r (MM Hunter + Sub Rogue + Disc/RDruid).
• |cff66ccffBest 2v2 Comps:|r MM Hunter + Disc Priest / Resto Druid (Scatter Shot -> Freezing Trap -> Silencing Shot 12s healer CC chain every 30s).
• |cffcc88ffCore Win Condition:|r Cross-CC healer with |cff66ccffScatter -> Trap -> Silence|r while stunning kill target with |cff66ccffBinding Shot / Intimidation|r + Stampede.]=]
            },
            {
                announce = "[Mage PvP Comps] 3v3: Godcomp (Frost/Spriest/RDruid), RMP (Sub/Frost/Disc), Shatterplay (Frost/Affli/RShaman). 2v2: Frost Mage + Sub Rogue or Disc Priest!",
                text = [=[|cffffd100MAGE — BEST 3v3 & 2v2 ARENA COMPS (FROST / FIRE / ARCANE)|r
• |cff00ff88Tier-1 3v3 Comps:|r |cffffd100Godcomp|r (Frost Mage + Shadow Priest + Resto Druid), |cffffd100RMP / RMD|r (Sub Rogue + Frost/Fire Mage + Disc Priest/RDruid), |cffffd100Shatterplay|r (Frost Mage + Affli Warlock + RShaman).
• |cff66ccffBest 2v2 Comps:|r Frost/Fire Mage + Sub Rogue (double DPS reset king) or Frost Mage + Disc Priest / Resto Druid.
• |cffcc88ffCore Win Condition:|r |cff66ccffDeep Freeze|r kill target -> Blanket |cff66ccffCounterspell -> Polymorph|r enemy healer -> Frozen Orb + Alter Time double Ice Lance Shatter.]=]
            },
            {
                announce = "[Monk PvP Comps] 3v3: Walking Dead (WW/Frost DK/Heal), Turbo Cleave (Arms/Enh/MW), TSG (Arms/DK/MW). 2v2: WW Monk + Disc Priest or Mistweaver + Warrior/DK!",
                text = [=[|cffffd100MONK — BEST 3v3 & 2v2 ARENA COMPS (WINDWALKER / MISTWEAVER)|r
• |cff00ff88Tier-1 3v3 Comps:|r |cffffd100Walking Dead|r (WW Monk + Frost DK + HPala/RShaman), |cffffd100Turbo Cleave|r (Arms Warrior + Enh Shaman + Mistweaver Monk), |cffffd100WWDK / WWLS|r (WW Monk + Affli Warlock + RShaman).
• |cff66ccffBest 2v2 Comps:|r Windwalker Monk + Disc Priest / Resto Druid, or Mistweaver Monk + Arms Warrior / Frost DK.
• |cffcc88ffCore Win Condition:|r |cff66ccffLeg Sweep|r multiple targets -> |cff66ccffFists of Fury|r + 10-stack Tigereye Brew + Touch of Karma pressure while kiting with Transcendence.]=]
            },
            {
                announce = "[Paladin PvP Comps] 3v3: PHP (Ret/MM/Disc), Vanguards (Ret/DK/Disc), TSG / Kitty / Walking Dead (HPala). 2v2: Holy Pala + Arms/DK or Ret + Hunter/Rogue!",
                text = [=[|cffffd100PALADIN — BEST 3v3 & 2v2 ARENA COMPS (HOLY / RETRIBUTION)|r
• |cff00ff88Holy 3v3 Comps:|r |cffffd100TSG|r (Arms + DK + HPala), |cffffd100Kitty Cleave|r (Feral + Arms + HPala), |cffffd100Walking Dead|r (WW + DK + HPala) — top melee-cleave healer via Hand of Freedom/Sacrifice/Protection.
• |cff66ccffRetribution 3v3 & 2v2:|r |cffffd100PHP|r (Ret + MM Hunter + Disc Priest), |cffffd100Vanguards Cleave|r (Ret + Unholy/Frost DK + Disc/RShaman). 2v2: Ret + Hunter/Sub Rogue, or HPala + Arms/DK.
• |cffcc88ffCore Win Condition:|r |cff66ccffHammer of Justice -> Repentance / Blinding Light|r on healer -> Avenging Wrath + Guardian of Ancient Kings burst while saving partners with Sac/BoP.]=]
            },
            {
                announce = "[Priest PvP Comps] 3v3: RMP (Sub/Frost/Disc), Jungle (MM/Feral/Disc), Godcomp (Frost/Spriest/RDruid), Shatterplay (Frost/Spriest/RSham). 2v2: Disc + Hunter/Rogue/Mage!",
                text = [=[|cffffd100PRIEST — BEST 3v3 & 2v2 ARENA COMPS (DISCIPLINE / SHADOW / HOLY)|r
• |cff00ff88Discipline & Holy 3v3:|r |cffffd100RMP|r (Sub Rogue + Frost Mage + Disc/Holy), |cffffd100Jungle Cleave|r (MM Hunter + Feral + Disc), |cffffd100PHP|r (Ret + Hunter + Disc) — offensive Fear + Mind Control + Mass Dispel!
• |cff66ccffShadow 3v3 & 2v2:|r |cffffd100Godcomp|r (Frost Mage + Shadow Priest + Resto Druid), |cffffd100Shatterplay|r (Frost Mage + Shadow Priest + RShaman). 2v2: Disc + MM Hunter / Sub Rogue / Feral.
• |cffcc88ffCore Win Condition:|r |cff66ccffPsychic Horror / Silence|r healer -> |cff66ccffPsychic Scream|r -> Mass Dispel Ice Block/Bubble during 3-Orb Devouring Plague burst.]=]
            },
            {
                announce = "[Rogue PvP Comps] 3v3: RMP / RMD (Sub/Frost/Disc or RDruid), Thug Cleave (Sub/MM/Disc), RLS (Sub/Affli/RSham). 2v2: Sub Rogue + Frost Mage or Disc Priest!",
                text = [=[|cffffd100ROGUE — BEST 3v3 & 2v2 ARENA COMPS (SUBTLETY / ASSASSINATION / COMBAT)|r
• |cff00ff88Tier-1 3v3 Comps:|r |cffffd100RMP / RMD|r (Sub Rogue + Frost/Fire Mage + Disc Priest/RDruid), |cffffd100Thug Cleave|r (Sub Rogue + MM Hunter + Disc/RDruid), |cffffd100RLS|r (Sub Rogue + Affli Warlock + RShaman).
• |cff66ccffBest 2v2 Comps:|r Subtlety Rogue + Frost/Fire Mage (double DPS) or Sub Rogue + Disc Priest / Resto Druid.
• |cffcc88ffCore Win Condition:|r |cff66ccffSap -> Blind -> Smoke Bomb|r healer while locking kill target in |cff66ccffCheap Shot -> Kidney Shot|r during Shadow Dance + Shadow Blades.]=]
            },
            {
                announce = "[Shaman PvP Comps] 3v3: WLS (Arms/Affli/RSham), LSD2 (Boomkin/Affli/RSham), Turbo (Arms/Enh/RDruid or MW). 2v2: RShaman + Affli/Warrior or Enh + RDruid!",
                text = [=[|cffffd100SHAMAN — BEST 3v3 & 2v2 ARENA COMPS (RESTORATION / ENHANCEMENT / ELEMENTAL)|r
• |cff00ff88Restoration 3v3:|r |cffffd100WLS|r (Arms Warrior + Affli Warlock + RShaman — #1 rot comp in 5.4.8), |cffffd100LSD2|r (Balance Druid + Affli Warlock + RShaman), |cffffd100Thunder Cleave|r (Arms + Ele + RShaman).
• |cff66ccffEnhancement & Elemental:|r |cffffd100Turbo Cleave|r (Arms Warrior + Enh Shaman + RDruid/MW), |cffffd100Beast Cleave|r (BM Hunter + Enh Shaman + RDruid). 2v2: RShaman + Affli/Warrior, or Enh + RDruid.
• |cffcc88ffCore Win Condition:|r Grounding/Wind Shear enemy CC -> |cff66ccffHex|r healer -> Ascendance burst with Spirit Link & Healing Tide Totem keeping team unkillable.]=]
            },
            {
                announce = "[Warlock PvP Comps] 3v3: WLS (Arms/Affli/RSham), LSD2 (Boomkin/Affli/RSham), MLS (Frost/Affli/RSham), Shadowcleave. 2v2: Affli/Destro + RShaman or RDruid!",
                text = [=[|cffffd100WARLOCK — BEST 3v3 & 2v2 ARENA COMPS (AFFLICTION / DESTRUCTION / DEMONOLOGY)|r
• |cff00ff88Tier-1 3v3 Comps:|r |cffffd100WLS|r (Arms Warrior + Affli Warlock + RShaman), |cffffd100LSD2|r (Balance Druid + Affli Warlock + RShaman), |cffffd100MLS|r (Frost Mage + Affli/Destro + RShaman), |cffffd100RLS|r (Sub Rogue + Affli + RShaman).
• |cff66ccffBest 2v2 Comps:|r Affliction or Destruction Warlock + Resto Shaman / Resto Druid (unhealable Soulburn: Soul Swap rot + Chaos Bolt pressure).
• |cffcc88ffCore Win Condition:|r Full Soulburn: Soul Swap DoTs across all 3 targets -> |cff66ccffFear -> Spell Lock / Optical Blast -> Mortal Coil|r healer during Dark Soul!]=]
            },
            {
                announce = "[Warrior PvP Comps] 3v3: WLS (Arms/Affli/RSham), Turbo (Arms/Enh/RDruid), KFC (Arms/MM/RSham), TSG (Arms/DK/HPala). 2v2: Arms + RDruid/RShaman/HPala!",
                text = [=[|cffffd100WARRIOR — BEST 3v3 & 2v2 ARENA COMPS (ARMS / FURY)|r
• |cff00ff88Tier-1 3v3 Comps:|r |cffffd100WLS|r (Arms + Affli Warlock + RShaman), |cffffd100Turbo Cleave|r (Arms + Enh Shaman + RDruid/MW), |cffffd100KFC|r (Arms + MM Hunter + RShaman/HPala), |cffffd100TSG|r (Arms + DK + HPala).
• |cff66ccffBest 2v2 Comps:|r Arms Warrior + Resto Druid / Resto Shaman / Holy Paladin / Mistweaver Monk (#1 melee 2v2 spec in 5.4.8).
• |cffcc88ffCore Win Condition:|r |cff66ccffStorm Bolt + Intimidating Shout|r healer -> Skull Banner + Recklessness + Colossus Smash + Mortal Strike -> Execute at 20% HP!]=]
            },
        }
    },
    {
        name = "2. Counter & Kill Targets",
        entries = {
            {
                announce = "[vs RMP / RMD] Kill Target: Rogue or Mage! Pre-wall/trinket Kidney + Deep Freeze opener. Stop Polymorph & Smoke Bomb with AoE CC/peels!",
                text = [=[|cffffd100VS RMP / RMD (ROGUE + MAGE + PRIEST / DRUID)|r
• |cffff4444Kill Target:|r |cffffd100Subtlety Rogue|r (forces Evasion/Cloak/Vanish & stops peels) or |cffffd100Mage|r if Rogue is hiding.
• |cff66ccffEnemy Win Condition:|r Sap healer -> Cheap/Kidney kill target + Deep Freeze -> Smoke Bomb kill every 1 minute.
• |cff00ff88How to Counter:|r Healer positions behind pillar at opener so Rogue cannot Sap + open simultaneously. Peel Rogue immediately during |cff66ccffShadow Dance|r and use defensive CDs inside |cff66ccffSmoke Bomb|r!]=]
            },
            {
                announce = "[vs Godcomp] Kill Target: Shadow Priest (or RDruid swap)! Kick Vampiric Touch/Polymorph, dispel/ground Deep Freeze, never clump for Psychic Scream!",
                text = [=[|cffffd100VS GODCOMP (FROST MAGE + SHADOW PRIEST + RESTO DRUID)|r
• |cffff4444Kill Target:|r |cffffd100Shadow Priest|r (trains him out of Shadowform and stops Vampiric Touch/Devouring Plague) or hard swap |cffffd100Resto Druid|r with no hots.
• |cff66ccffEnemy Win Condition:|r Silence/Horror healer -> Deep Freeze -> Polymorph -> Cyclone chain while 3-Orb Devouring Plague + Frozen Orb melts target.
• |cff00ff88How to Counter:|r Spread out so Priest cannot fear both DPS + Healer. Interrupt |cff66ccffVampiric Touch|r & |cff66ccffPolymorph|r on cooldown, and punish Druid when he pushes in for Cyclone!]=]
            },
            {
                announce = "[vs WLS / LSD2] Kill Target: Warlock or RShaman! Kick Unstable Affliction/Fear, kill Spirit Link & Healing Tide Totems instantly, line Dark Soul!",
                text = [=[|cffffd100VS WLS / LSD2 (WARLOCK + WARRIOR/BOOMKIN + RESTO SHAMAN)|r
• |cffff4444Kill Target:|r |cffffd100Affliction Warlock|r (stops free Soul Swaps & Fears) or hard swap |cffffd100Resto Shaman|r after Earth Shield/Spirit Link is forced.
• |cff66ccffEnemy Win Condition:|r Unlimited rot pressure across all 3 players + Storm Bolt/Bash into Fear/Hex on healer until dampening wins.
• |cff00ff88How to Counter:|r Destroy |cff66ccffHealing Tide Totem|r & |cff66ccffTremor/Grounding|r immediately. Line-of-sight Warlock during |cff66ccffDark Soul: Misery|r and never dispel Unstable Affliction without defensive CD!]=]
            },
            {
                announce = "[vs Turbo Cleave] Kill Target: Enhancement Shaman (or Warrior)! Disarm Ascendance/Recklessness, root/slow melee train, save trinket for Storm Bolt + Hex!",
                text = [=[|cffffd100VS TURBO CLEAVE (ARMS WARRIOR + ENHANCEMENT SHAMAN + HEALER)|r
• |cffff4444Kill Target:|r |cffffd100Enhancement Shaman|r (squishiest target once Astral Shift/Shamanistic Rage are down) or |cffffd100Arms Warrior|r in Battle Stance.
• |cff66ccffEnemy Win Condition:|r Non-stop purge + Storm Bolt/Intimidating Shout -> Hex while |cff66ccffAscendance + Recklessness|r deletes a target in 3 seconds.
• |cff00ff88How to Counter:|r Disarm or root/CC Warrior & Shaman during |cff66ccffAscendance|r (3m CD). Kite around pillars and force Warrior into Defensive Stance!]=]
            },
            {
                announce = "[vs Walking Dead] Kill Target: Windwalker Monk or Frost DK! Root/slow Grip + Leg Sweep go, save defensive CDs for Pillar of Frost + 10-stack Tigereye Brew!",
                text = [=[|cffffd100VS WALKING DEAD (FROST DK + WINDWALKER MONK + HEALER)|r
• |cffff4444Kill Target:|r |cffffd100Windwalker Monk|r (after Touch of Karma & Nimble Brew) or |cffffd100Frost DK|r (low mobility when Grips are down).
• |cff66ccffEnemy Win Condition:|r Death Grip healer into |cff66ccffLeg Sweep|r + Strangulate while Pillar of Frost + 10-stack Tigereye Brew + Soul Reaper executes target.
• |cff00ff88How to Counter:|r Do NOT hit Monk into |cff66ccffTouch of Karma|r (swap DK or healer for 6s!). Spread out so Grip cannot cleave-stun your whole team with Leg Sweep!]=]
            },
        }
    },
    {
        name = "3. RBG Maps (10v10)",
        entries = {
            {
                announce = "[WSG / Twin Peaks] Tank FC (Guardian/Brewmaster/Blood) + 2 Healers escort. Offense: 1 Rogue/Boomkin peels EFC, team wipes mid first!",
                text = [=[|cffffd100WARSONG GULCH & TWIN PEAKS (10v10 CAPTURE THE FLAG)|r
• |cff00ff88Team Split:|r 1 Tank FC (Guardian Druid / Brewmaster Monk / Blood DK) + 1 Dedicated FC Healer; 6 Offense (2 Healers + 4 DPS) win mid teamfight before crossing; 1 Sub Rogue / Boomkin slows EFC.
• |cff66ccffKey Strategy:|r Never trickle into enemy base 1-by-1. Wipe mid first, send 1–2 fast DPS ahead to kill EFC before stacks reach 5+, and kite your FC through roof/tunnel with Symbiosis/Life Grip!]=]
            },
            {
                announce = "[Arathi Basin / Gilneas] 1 Rogue/Hunter sits Farm/LH, 1 Boomkin/Mage sits Stables/Mines. Main 8-man team pushes BS / Waterworks!",
                text = [=[|cffffd100ARATHI BASIN & BATTLE FOR GILNEAS (NODE CONTROL)|r
• |cff00ff88Arathi Basin Split:|r 1 Rogue/Hunter sits Farm (or Stables), 1 Boomkin/Mage sits Stables (or Farm) — stand 30 yds from flag with pet on flag so you never get Sapped + capped! 8-man team wins Blacksmith + Lumber Mill (3-cap = win).
• |cff66ccffBattle for Gilneas Split:|r 1 Sitter at Mine/Lighthouse, 9 players rush Waterworks! Spin the WW flag with AoE until reinforcements arrive; call incoming numbers (`INC 3 WW`) immediately!]=]
            },
            {
                announce = "[Eye of the Storm / Deepwind] 1 Sitter on each home base, 8-man team fights Mid for Flag/Carts! Never cap flag if you hold fewer bases!",
                text = [=[|cffffd100EYE OF THE STORM & DEEPWIND GORGE (10v10)|r
• |cff00ff88Eye of the Storm:|r 1 Sitter on Mage Tower + 1 Sitter on Draenei Ruins (Knockback classes like Boomkin/Ele/Priest shine mid!). 8 players control Mid flag; only cap flag when you hold 2+ bases (or 3-base farm).
• |cff66ccffDeepwind Gorge:|r 1 Sitter at Home Mine, 1 Rogue steals Enemy Mine/Cart, 8 players win Center Mine and escort carts back!]=]
            },
            {
                announce = "[Silvershard Mines / Temple of Kotmogu] SSM: 1-2 Top, 8-9 Lava/Water track switches! Kotmogu: 4 Orb Carriers mid/corners, burn enemy Orbs fast!",
                text = [=[|cffffd100SILVERSHARD MINES & TEMPLE OF KOTMOGU (10v10)|r
• |cff00ff88Silvershard Mines:|r 1–2 players contest Top cart; 8-man team controls Lava + Water carts and flips track switches right before capture!
• |cff66ccffTemple of Kotmogu:|r Pick 4 tanky/mobile Orb Carriers (Warlock, Boomkin, DK, Monk, Hunter) — hold orbs inside center pit for max points (+5 pts/tick) while healers stand on upper ledges and DPS melt enemy Orb Carriers!]=]
            },
        }
    },
    {
        name = "4. DR & Enemy CDs",
        entries = {
            {
                announce = "[MoP 5.4.8 DR Rules] 1st CC = 100% (8s), 2nd = 50% (4s), 3rd = 25% (2s), 4th = IMMUNE! Resets 18-20s after last CC ends!",
                text = [=[|cffffd100DIMINISHING RETURNS (DR) RULES — MOP 5.4.8|r
• |cff00ff88How DR Works:|r 1st CC = |cff00ff88100% duration (8s)|r -> 2nd CC in same category = |cffffd10050% (4s)|r -> 3rd CC = |cffff993325% (2s)|r -> 4th CC = |cffff4444IMMUNE|r! DR timer resets |cff66ccff18–20 seconds|r AFTER the previous CC ends.
• |cff66ccff1. Stuns:|r Kidney Shot, Cheap Shot, Storm Bolt, Shockwave, Hammer of Justice, Asphyxiate, Deep Freeze, Leg Sweep, Bash, Maim, Binding Shot, Shadowfury.
• |cffcc88ff2. Fears / Disorients:|r Psychic Scream, Fear, Howl of Terror, Intimidating Shout, Blind (Note: Cyclone is its own separate DR!).
• |cffff99333. Incapacitates (Poly/Trap/Hex):|r Polymorph, Freezing Trap, Scatter Shot, Hex, Repentance, Sap, Gouge, Paralysis, Ring of Frost.
• |cff00ccff4. Cyclone (Separate DR!):|r Cyclone shares DR ONLY with itself — chain |cff66ccffPolymorph (8s) -> Fear (8s) -> Cyclone (6s)|r for 22 seconds of full CC!]=]
            },
            {
                announce = "[Major Enemy CDs to Track] Trinket (2m), Ice Block (5m/2x), Bubble (5m), Pain Supp/Barkskin/Wall (1-3m), Shadow Dance/Wings/Ascendance (1-3m)!",
                text = [=[|cffffd100MAJOR ENEMY DEFENSIVE & OFFENSIVE COOLDOWNS (MOP 5.4.8)|r
• |cffff4444PvP Trinket / Every Man for Himself:|r |cff66ccff2 min CD|r (Undead Will of the Forsaken triggers 30s shared CD on trinket!). Force trinket first, kill on next CC chain!
• |cff66ccffImmunities & Major Walls:|r |cffffd100Ice Block|r (5m CD, reset by Cold Snap), |cffffd100Divine Shield|r (5m CD — Mass Dispel / Shattering Throw!), |cffffd100Deterrence|r (2 charges, 3m CD), |cffffd100Dispersion|r (2m CD), |cffffd100Touch of Karma|r (1.5m CD — NEVER hit into it!).
• |cff00ff88Offensive Kill Windows:|r |cffffd100Shadow Dance|r (1m), |cffffd100Dark Soul|r (2m), |cffffd100Avenging Wrath|r (2m), |cffffd100Ascendance|r (3m), |cffffd100Recklessness|r (3m), |cffffd100Pillar of Frost|r (1m) — trade wall/disarm/peel immediately!]=]
            },
        }
    },
}

function TG:OpenPvPTactics()
    if TG.PvPTacticsFrame then TG.PvPTacticsFrame:Show(); return end
    local f = CreateFrame("Frame", "TwinGearPvPTacticsFrame", UIParent)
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

    local lastAnnounceTime = 0
    local function PostPvPAnnounce(msg)
        local now = GetTime and GetTime() or 0
        if (now - lastAnnounceTime) < 3.0 then return end
        lastAnnounceTime = now
        local out = tostring(msg or ""):sub(1, 245)
        local inBg = (IsInInstance and select(2, IsInInstance()) == "pvp")
        local chan = "SAY"
        if inBg then
            chan = (UnitIsGroupLeader("player") or UnitIsGroupAssistant("player")) and "RAID_WARNING" or "INSTANCE_CHAT"
        elseif IsInRaid and IsInRaid() then
            chan = (UnitIsGroupLeader("player") or UnitIsGroupAssistant("player")) and "RAID_WARNING" or "RAID"
        elseif IsInGroup and IsInGroup() then
            chan = "PARTY"
        end
        SendChatMessage(out, chan)
    end

    local title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("TOP", 0, -14)
    title:SetText("|cffffd100PvP Arena & RBG Tactics • MoP 5.4.8 (TwinStar Helios)|r")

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
        if TwinGearDB and TwinGearDB.pvpMiniLocked then return end
        self:StartMoving()
    end)
    miniBar:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        TwinGearDB = TwinGearDB or {}
        local l, t = self:GetLeft(), self:GetTop()
        if l and t then
            TwinGearDB.pvpMiniPos = { left = l, top = t }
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
    mTxt:SetText("|cffffd100PvP Tactics|r |cff88aacc(Open)|r")

    local function ShowMiniTip(self)
        local locked = TwinGearDB and TwinGearDB.pvpMiniLocked
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOM", 0, -4)
        GameTooltip:ClearLines()
        GameTooltip:AddLine("|cffffd100PvP Arena & RBG Tactics|r")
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
        local saved = TwinGearDB and TwinGearDB.pvpMiniPos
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
            TwinGearDB.pvpMiniLocked = not TwinGearDB.pvpMiniLocked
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

    local subBanner = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    subBanner:SetPoint("TOPLEFT", 18, -42)
    subBanner:SetText("|cff66ccff[ARENA 3v3 / 2v2 • COUNTER KILL TARGETS • 10v10 RBG MAPS • MOP 5.4.8 DR RULES]|r  |cffaaaaaaClick Post to share in /party or /bg|r")

    local midLine = f:CreateTexture(nil, "ARTWORK")
    midLine:SetPoint("TOPLEFT", 16, -92); midLine:SetPoint("TOPRIGHT", -16, -92); midLine:SetHeight(1)
    midLine:SetTexture(0.88, 0.70, 0.28, 0.35)

    local sf = CreateFrame("ScrollFrame", "TwinGearPvPTacticsScroll", f, "UIPanelScrollFrameTemplate")
    sf:SetPoint("TOPLEFT", 18, -98); sf:SetPoint("BOTTOMRIGHT", -34, 18)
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
        local idx = f.__wingIdx
        for i, tb in ipairs(f.Tabs) do
            if i == idx then
                tb:SetBackdropColor(0.22, 0.18, 0.08, 1.0); tb:SetBackdropBorderColor(0.95, 0.78, 0.30, 1.0); tb.Text:SetTextColor(1, 0.85, 0.25)
            else
                tb:SetBackdropColor(0.08, 0.10, 0.16, 1.0); tb:SetBackdropBorderColor(0.30, 0.34, 0.45, 0.8); tb.Text:SetTextColor(0.80, 0.82, 0.88)
            end
        end
        for _, blk in ipairs(f.BossBlocks) do blk:Hide() end
        local wing = PVP_TACTICS_TABS[idx]
        local yOff = -4
        for bIdx, bData in ipairs(wing.entries) do
            local blk = f.BossBlocks[bIdx]
            if not blk then
                blk = CreateFrame("Frame", nil, content)
                blk:SetWidth(702)
                blk:SetFrameLevel(content:GetFrameLevel() + 2)
                blk:SetBackdrop({ bgFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", edgeFile = TG.FLAT or "Interface\\Buttons\\WHITE8X8", tile = false, edgeSize = 1 })
                blk:SetBackdropColor(0.05, 0.07, 0.13, 0.92)
                blk:SetBackdropBorderColor(0.88, 0.70, 0.28, 0.40)

                local postBtn = MakeFlatBtn(blk, "|cff00ff88Post to /party /bg|r", 118, 20)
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
            local firstLine, restBody = bData.text:match("^([^\n]+)\n(.*)$")
            blk.Header:SetText(firstLine or "")
            blk.Text:SetText(restBody or bData.text)
            local h = math.max(98, (blk.Text:GetStringHeight() or 74) + 46)
            blk:SetHeight(h)
            blk.PostBtn:SetScript("OnClick", function() PostPvPAnnounce(bData.announce) end)
            blk:Show()
            yOff = yOff - h - 12
        end
        content:SetHeight(math.max(460, math.abs(yOff) + 16))
        sf:SetVerticalScroll(0)
    end

    for i = 1, 4 do
        local tb = MakeFlatBtn(f, PVP_TACTICS_TABS[i].name, 180, 24)
        tb:SetPoint("TOPLEFT", 16 + (i - 1) * 185, -62)
        tb:SetScript("OnClick", function() f.__wingIdx = i; RefreshView() end)
        f.Tabs[i] = tb
    end

    local initScale = (TwinGearDB and TwinGearDB.pvpTacticsScale) or 1.45
    f:SetScale(initScale)
    local sizer = CreateFrame("Button", nil, f)
    sizer:SetSize(20, 20); sizer:SetPoint("BOTTOMRIGHT", -3, 3); sizer:SetFrameLevel(f:GetFrameLevel() + 12); sizer:EnableMouse(true)
    local sTex = sizer:CreateTexture(nil, "OVERLAY"); sTex:SetAllPoints(); sTex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up"); sTex:SetVertexColor(0.95, 0.78, 0.30, 1.0)
    sizer:SetNormalTexture(sTex); sizer:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight"); sizer:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
    local function ShowTip(self)
        local pct = math.floor(f:GetScale() * 100 + 0.5)
        GameTooltip:SetOwner(self, "ANCHOR_TOPLEFT"); GameTooltip:ClearLines()
        GameTooltip:AddLine("Resize Window", 1, 0.82, 0)
        GameTooltip:AddDoubleLine("Left-Drag:", "Resize window", 1, 1, 1, 0.8, 0.8, 0.8)
        GameTooltip:AddDoubleLine("Right-Click:", (pct >= 145) and "Reset to 100%" or "Maximize to 145%", 1, 1, 1, 0.8, 0.8, 0.8)
        GameTooltip:AddDoubleLine("Current Scale:", pct .. "%", 1, 1, 1, 0, 1, 0)
        if not GameTooltip.__tgSolidBg then
            local bg = GameTooltip:CreateTexture(nil, "BACKGROUND", nil, -8); bg:SetAllPoints(GameTooltip); bg:SetTexture(0.02, 0.03, 0.06, 0.98); GameTooltip.__tgSolidBg = bg
        end
        GameTooltip:Show()
    end
    sizer:SetScript("OnEnter", ShowTip); sizer:SetScript("OnLeave", function() GameTooltip:Hide() end)
    sizer:RegisterForClicks("LeftButtonDown", "RightButtonUp")
    sizer:SetScript("OnMouseDown", function(_, btn)
        if btn ~= "LeftButton" then return end
        local sx, sy = GetCursorPosition(); local ss = f:GetScale()
        sizer:SetScript("OnUpdate", function()
            local cx, cy = GetCursorPosition()
            local ns = math.max(0.38, math.min(1.45, ss + ((cx - sx) + (sy - cy)) / 420))
            f:SetScale(ns); if TwinGearDB then TwinGearDB.pvpTacticsScale = ns end
            if GameTooltip:IsOwned(sizer) then ShowTip(sizer) end
        end)
    end)
    sizer:SetScript("OnMouseUp", function(_, btn)
        sizer:SetScript("OnUpdate", nil)
        if btn == "RightButton" then
            local ns = (math.floor(f:GetScale() * 100 + 0.5) >= 145) and 1.0 or 1.45
            f:SetScale(ns); if TwinGearDB then TwinGearDB.pvpTacticsScale = ns end; ShowTip(sizer)
        end
    end)

    if UISpecialFrames then table.insert(UISpecialFrames, "TwinGearPvPTacticsFrame") end
    TG.PvPTacticsFrame = f
    f:Show()
    RefreshView()
end
