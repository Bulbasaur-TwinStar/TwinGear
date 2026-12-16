local _, TG = ...
function TG.GetIlvlColor(ilvl)
    ilvl = tonumber(ilvl) or 0
    if ilvl >= 566 then return "|cffff8000"
    elseif ilvl >= 522 then return "|cffa335ee"
    elseif ilvl >= 463 then return "|cff0070dd"
    elseif ilvl >= 410 then return "|cff1eff00"
    else return "|cff9d9d9d" end
end


local function BindRichTooltip(frame, anchor)
    if not frame or frame.__richTipBound then return end
    frame.__richTipBound = true
    frame:EnableMouse(true)
    frame:HookScript("OnEnter", function(self)
        if not self.richTipTitle or not self.richTipLines or #self.richTipLines == 0 then return end
        GameTooltip:SetOwner(self, anchor or "ANCHOR_RIGHT")
        GameTooltip:SetFrameStrata("TOOLTIP")
        GameTooltip:AddLine("|cffffd100" .. self.richTipTitle .. "|r")
        for _, line in ipairs(self.richTipLines) do
            if type(line) == "table" then
                GameTooltip:AddDoubleLine(line[1], line[2], 0.85, 0.85, 0.85, 1, 1, 1)
            else
                GameTooltip:AddLine(line, 0.90, 0.90, 0.90, true)
            end
        end
        GameTooltip:Show()
    end)
    frame:HookScript("OnLeave", function() GameTooltip:Hide() end)
end

local function ShortName(name)
    return name and string.match(name, "^([^-]+)") or name
end

local function CreateRow(parent, x, y, w)
    local r = CreateFrame("Frame", nil, parent)
    r:SetSize(w, 16)
    r:SetPoint("TOPLEFT", x, y)
    r.L = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    r.L:SetPoint("LEFT"); r.L:SetWordWrap(false)
    r.R = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    r.R:SetPoint("RIGHT")
    return r
end

local function CreateHeader(parent, text, x, y)
    local h = parent:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    h:SetPoint("TOPLEFT", x, y)
    h:SetText("|cffffd100" .. text .. "|r")
    local line = parent:CreateTexture(nil, "OVERLAY")
    line:SetTexture("Interface\ChatFrame\ChatFrameBackground")
    line:SetVertexColor(0.82, 0.65, 0.28, 0.32)
    line:SetSize(204, 1)
    line:SetPoint("TOPLEFT", parent, "TOPLEFT", x, y - 16)
    return h
end

function TG:ToggleHistoryMenu(anchor)
    local f = TG.Frame
    if not f.HistMenu then
        local hm = CreateFrame("Frame", nil, f)
        hm:SetSize(215, 258)
        hm:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, -4)
        hm:SetFrameStrata("FULLSCREEN_DIALOG")
        hm:SetBackdrop({
            bgFile = "Interface\DialogFrame\UI-DialogBox-Background-Dark",
            edgeFile = "Interface\DialogFrame\UI-DialogBox-Gold-Border",
            tile = true, tileSize = 16, edgeSize = 12,
            insets = { left = 3, right = 3, top = 3, bottom = 3 }
        })
        hm:SetBackdropColor(0.05, 0.06, 0.09, 0.98)
        hm:Hide()

        local title = hm:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        title:SetPoint("TOPLEFT", 10, -8)
        title:SetText("|cffffd100Recent Scans (Last 12)|r")

        hm.Rows = {}
        for i = 1, 12 do
            local r = CreateFrame("Button", nil, hm)
            r:SetSize(195, 16)
            r:SetPoint("TOPLEFT", 10, -10 - (i * 17))
            r:SetHighlightTexture(nil)
            r.L = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            r.L:SetPoint("LEFT"); r.L:SetWordWrap(false)
            r.R = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            r.R:SetPoint("RIGHT")
            r:SetScript("OnClick", function(self)
                if self.targetName and TG.Cache[self.targetName] then
                    hm:Hide()
                    TG:UpdateUI(TG.Cache[self.targetName])
                end
            end)
            table.insert(hm.Rows, r)
        end
        local clrHist = CreateFrame("Button", nil, hm, "UIPanelButtonTemplate")
        clrHist:SetSize(195, 20)
        clrHist:SetPoint("BOTTOM", hm, "BOTTOM", 0, 8)
        clrHist:SetText("Clear History")
        clrHist:SetScript("OnClick", function()
            wipe(TG.History)
            if TwinGearDB then TwinGearDB.history = {} end
            for i = 1, 12 do hm.Rows[i].targetName = nil; hm.Rows[i]:Hide() end
            hm:Hide()
            DEFAULT_CHAT_FRAME:AddMessage("|cffffd100Twin|r|cff00ff00Gear|r: Scan history cleared.")
        end)
        f.HistMenu = hm
    end

    if f.HistMenu:IsShown() then
        f.HistMenu:Hide()
        return
    end

    for i = 1, 12 do
        local row = f.HistMenu.Rows[i]
        local name = TG.History and TG.History[i]
        local c = name and TG.Cache[name]
        if c then
            local cc = RAID_CLASS_COLORS[c.class] or { r = 1, g = 1, b = 1 }
            local hex = string.format("|cff%02x%02x%02x", cc.r * 255, cc.g * 255, cc.b * 255)
            row.targetName = name
            row.L:SetText(hex .. ShortName(name) .. "|r")
            row.R:SetText("|cff00ff00" .. (c.ilvl or 0) .. "|r |cffaaaaaa" .. (c.spec or "") .. "|r")
            row:Show()
        else
            row.targetName = nil
            row:Hide()
        end
    end
    f.HistMenu:Show()
end

function TG:InitUI()
    local f = CreateFrame("Frame", "TwinGearFrame", UIParent)
    f:SetSize(640, 460)
    f:SetPoint("CENTER")
    f:SetFrameStrata("DIALOG")
    f:SetMovable(true); f:SetToplevel(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", f.StopMovingOrSizing)
    f:Hide()
    tinsert(UISpecialFrames, "TwinGearFrame")

    f:SetBackdrop({
        bgFile = "Interface\DialogFrame\UI-DialogBox-Background-Dark",
        edgeFile = "Interface\DialogFrame\UI-DialogBox-Gold-Border",
        tile = true, tileSize = 32, edgeSize = 16,
        insets = { left = 4, right = 4, top = 4, bottom = 4 }
    })
    f:SetBackdropColor(0.06, 0.07, 0.10, 0.96)
    TG.Frame = f

    local close = CreateFrame("Button", nil, f, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", -4, -4)

    f.Title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    f.Title:SetPoint("TOP", 46, -14)
    f.Sub = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    f.Sub:SetPoint("TOP", f.Title, "BOTTOM", 0, -2)

    local linkBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    linkBtn:SetSize(44, 20)
    linkBtn:SetPoint("TOPLEFT", 14, -14)
    linkBtn:SetText(TG:L("BTN_LINK"))
    linkBtn:SetScript("OnClick", function()
        if not TG.CurrentData then return end
        local d = TG.CurrentData
        local msg = string.format("[TwinGear] %s - %d iLvl (%s %s)", d.name, d.ilvl, d.spec, d.class or "")
        local eb = ChatEdit_ChooseBoxForSend and ChatEdit_ChooseBoxForSend() or DEFAULT_CHAT_FRAME.editBox
        if eb then ChatEdit_ActivateChat(eb); eb:SetText(msg) end
    end)
    f.LinkBtn = linkBtn

    local scanBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    scanBtn:SetSize(58, 20)
    scanBtn:SetPoint("LEFT", linkBtn, "RIGHT", 3, 0)
    scanBtn:SetText(TG:L("BTN_RESCAN"))
    scanBtn:SetScript("OnClick", function()
        if UnitExists("target") and UnitIsPlayer("target") then TG:RequestInspect("target", true, true)
        else TG.InspectUnit = "player"; TG:ScanUnit("player", true) end
    end)
    f.ScanBtn = scanBtn

    local histBtn = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    histBtn:SetSize(54, 20)
    histBtn:SetPoint("LEFT", scanBtn, "RIGHT", 3, 0)
    histBtn:SetText(TG:L("BTN_HISTORY"))
    histBtn:SetScript("OnClick", function(self) TG:ToggleHistoryMenu(self) end)
    f.HistBtn = histBtn

    f.Tab1 = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    f.Tab1:SetSize(85, 22); f.Tab1:SetPoint("BOTTOMLEFT", 14, 12); f.Tab1:SetText(TG:L("TAB_SUMMARY"))
    f.Tab1:SetScript("OnClick", function() TG:SwitchTab(1) end)

    f.Tab2 = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    f.Tab2:SetSize(85, 22); f.Tab2:SetPoint("LEFT", f.Tab1, "RIGHT", 4, 0); f.Tab2:SetText(TG:L("TAB_EQUIP"))
    f.Tab2:SetScript("OnClick", function() TG:SwitchTab(2) end)

    f.Tab3 = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    f.Tab3:SetSize(85, 22); f.Tab3:SetPoint("LEFT", f.Tab2, "RIGHT", 4, 0); f.Tab3:SetText(TG:L("TAB_GROUP"))
    f.Tab3:SetScript("OnClick", function() TG:SwitchTab(3) end)

    f.Tab4 = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    f.Tab4:SetSize(92, 22); f.Tab4:SetPoint("LEFT", f.Tab3, "RIGHT", 4, 0); f.Tab4:SetText(TG:L("TAB_ALTS"))
    f.Tab4:SetScript("OnClick", function() TG:SwitchTab(4) end)

    local scMinus = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    scMinus:SetSize(22, 20); scMinus:SetPoint("BOTTOMRIGHT", -125, 13); scMinus:SetText("-")
    scMinus:SetScript("OnClick", function()
        TwinGearDB = TwinGearDB or {}
        TwinGearDB.scale = math.max(0.6, tonumber(string.format("%.2f", (TwinGearDB.scale or 1.0) - 0.05)))
        f:SetScale(TwinGearDB.scale)
    end)

    local scPlus = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
    scPlus:SetSize(22, 20); scPlus:SetPoint("LEFT", scMinus, "RIGHT", 2, 0); scPlus:SetText("+")
    scPlus:SetScript("OnClick", function()
        TwinGearDB = TwinGearDB or {}
        TwinGearDB.scale = math.min(1.6, tonumber(string.format("%.2f", (TwinGearDB.scale or 1.0) + 0.05)))
        f:SetScale(TwinGearDB.scale)
    end)

    local ver = f:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    ver:SetPoint("BOTTOMRIGHT", -14, 16)
    ver:SetText("|cffffd100Twin|r|cff00ff00Gear|r v2.3.1")
    f:SetScale(TwinGearDB and TwinGearDB.scale or 1.0)

    local p1 = CreateFrame("Frame", nil, f)
    p1:SetAllPoints()
    f.Page1 = p1

    f.AuditHeader = CreateHeader(p1, TG:L("SEC_AUDIT"), 20, -52)
    f.AuditRows = {}
    local aLabels = { TG:L("AUD_ILVL"), TG:L("AUD_CLOAK"), TG:L("AUD_SETS"), TG:L("AUD_UPG"), TG:L("AUD_GEMS"), TG:L("AUD_PVP"), TG:L("AUD_PROFS") }
    for i, lbl in ipairs(aLabels) do
        local slotIdx = (i == 1) and 1 or (i == 7 and 7 or (i + 1))
        local r = CreateRow(p1, 20, -55 - (slotIdx * 18), 210)
        r.L:SetText(lbl)
        if i == 5 then
            r:EnableMouse(true)
            r:SetScript("OnEnter", function(self)
                if not self.tipLines or #self.tipLines == 0 then return end
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                GameTooltip:SetFrameStrata("TOOLTIP")
                GameTooltip:AddLine("|cffffd100Gems & Enchants Audit|r")
                for _, line in ipairs(self.tipLines) do
                    GameTooltip:AddLine(line, 0.9, 0.9, 0.9, true)
                end
                GameTooltip:Show()
            end)
            r:SetScript("OnLeave", function() GameTooltip:Hide() end)
        elseif i == 7 then
            r:EnableMouse(true)
            r:SetScript("OnEnter", function(self)
                if not self.profList or #self.profList == 0 then return end
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                GameTooltip:SetFrameStrata("TOOLTIP")
                GameTooltip:AddLine("|cffffd100Professions|r")
                for _, p in ipairs(self.profList) do
                    GameTooltip:AddDoubleLine(p.name .. "   ", "|cff00ff00" .. p.skill .. "|r", 0.85, 0.85, 0.85)
                end
                GameTooltip:Show()
            end)
            r:SetScript("OnLeave", function() GameTooltip:Hide() end)
        end
        table.insert(f.AuditRows, r)
    end

    f.RaidHeader = CreateHeader(p1, TG:L("SEC_RAIDS"), 20, -208)
    f.RaidRows = {}
    for i = 1, 5 do
        local r = CreateFrame("Button", nil, p1)
        r:SetSize(210, 16)
        r:SetPoint("TOPLEFT", 20, -211 - (i * 18))
        r:SetFrameLevel(f:GetFrameLevel() + 20)
        r.L = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        r.L:SetPoint("LEFT"); r.L:SetWordWrap(false)
        r.R = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        r.R:SetPoint("RIGHT")
        r:SetHighlightTexture(nil)
        r:SetScript("OnEnter", function(self)
            local rd = self.raidData
            if not rd then return end
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetFrameStrata("TOOLTIP")
            GameTooltip:AddLine("|cffffd100" .. rd.name .. "|r")
            local function AddDiffLine(label, val, tot, col)
                local c = val == tot and "|cff00ff00" or (val > 0 and col or "|cff888888")
                GameTooltip:AddDoubleLine(label, c .. val .. " / " .. tot .. "|r", 0.8, 0.8, 0.8)
            end
            AddDiffLine("Heroic:", rd.hc or 0, rd.total, "|cffff8000")
            AddDiffLine("Normal:", rd.norm or 0, rd.total, "|cff00ccff")
            if rd.hasFlex then
                AddDiffLine("Flexible:", rd.flx or 0, rd.total, "|cffffd100")
            end
            AddDiffLine("Raid Finder (LFR):", rd.lfr or 0, rd.total, "|cffffffff")
            GameTooltip:Show()
        end)
        r:SetScript("OnLeave", function() GameTooltip:Hide() end)
        table.insert(f.RaidRows, r)
    end

    f.CMRow = CreateFrame("Button", nil, p1)
    f.CMRow:SetSize(210, 16)
    f.CMRow:SetPoint("TOPLEFT", 20, -328)
    f.CMRow:SetFrameLevel(f:GetFrameLevel() + 20)
    f.CMRow.L = f.CMRow:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    f.CMRow.L:SetPoint("LEFT")
    f.CMRow.L:SetText("|cffffd100" .. TG:L("CM_TITLE") .. "|r")
    f.CMRow.R = f.CMRow:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    f.CMRow.R:SetPoint("RIGHT")
    f.CMRow:SetHighlightTexture("Interface\\QuestFrame\\UI-QuestTitleHighlight", "ADD")
    f.CMRow:SetScript("OnEnter", function(self)
        local list = self.cmList
        if not list or #list == 0 then return end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetFrameStrata("TOOLTIP")
        GameTooltip:AddLine("|cffffd100MoP Challenge Modes|r")
        local labels = { [0] = "|cff888888None|r", [1] = "|cffcd7f32Bronze|r", [2] = "|cffccccccSilver|r", [3] = "|cffffd100Gold|r" }
        for _, item in ipairs(list) do
            GameTooltip:AddDoubleLine(item.name, labels[item.tier or 0] or "|cff888888None|r", 0.85, 0.85, 0.85)
        end
        GameTooltip:Show()
    end)
    f.CMRow:SetScript("OnLeave", function() GameTooltip:Hide() end)

    local model = CreateFrame("PlayerModel", "TwinGearModel", p1)
    model:SetSize(180, 305); model:SetPoint("TOP", 0, -56); model:SetUnit("player"); model:SetPosition(-0.28, 0, 0); model:EnableMouse(true)
    model:SetScript("OnMouseDown", function(self, btn) if btn == "LeftButton" then self.drag = true; self.x = GetCursorPosition() end end)
    model:SetScript("OnMouseUp", function(self) self.drag = false end)
    model:SetScript("OnUpdate", function(self)
        if self.drag then local cx = GetCursorPosition(); self:SetFacing(self:GetFacing() + (cx - self.x) * 0.02); self.x = cx end
    end)
    f.Model = model

    f.StatsHeader = CreateHeader(p1, "Character Stats", 415, -52)
    f.StatRows = {}
    for i = 1, 12 do
        local r = CreateRow(p1, 415, -54 - (i * 17), 212)
        table.insert(f.StatRows, r)
    end

    local p2 = CreateFrame("Frame", nil, f)
    p2:SetAllPoints(); p2:Hide(); f.Page2 = p2

    f.GearRows = {}
    for i = 1, 16 do
        local r = CreateFrame("Button", nil, p2)
        r:SetSize(600, 19); r:SetPoint("TOPLEFT", 20, -34 - (i * 20))
        r.Slot = r:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
        r.Slot:SetPoint("LEFT", 0, 0); r.Slot:SetWidth(80); r.Slot:SetJustifyH("LEFT")
        r.Icon = r:CreateTexture(nil, "ARTWORK"); r.Icon:SetSize(17, 17); r.Icon:SetPoint("LEFT", 85, 0)
        r.Name = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        r.Name:SetPoint("LEFT", 108, 0); r.Name:SetWidth(315); r.Name:SetJustifyH("LEFT")
        r.ILvl = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); r.ILvl:SetPoint("LEFT", 430, 0)
        r.Status = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall"); r.Status:SetPoint("RIGHT", 0, 0)
        r:SetScript("OnEnter", function(self) if self.link then GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:SetHyperlink(self.link); GameTooltip:Show() end end)
        r:SetScript("OnLeave", function() GameTooltip:Hide() end)
        table.insert(f.GearRows, r)
    end

    local p3 = CreateFrame("Frame", nil, f)
    p3:SetAllPoints(); p3:Hide(); f.Page3 = p3

    local gScanBtn = CreateFrame("Button", nil, p3, "UIPanelButtonTemplate")
    gScanBtn:SetSize(115, 22); gScanBtn:SetPoint("TOPLEFT", 20, -48); gScanBtn:SetText(TG:L("BTN_SCAN_GRP"))
    gScanBtn:SetScript("OnClick", function() TG:RunGroupScan() end)
    f.GScanBtn = gScanBtn

    local repBtn = CreateFrame("Button", nil, p3, "UIPanelButtonTemplate")
    repBtn:SetSize(115, 22); repBtn:SetPoint("LEFT", gScanBtn, "RIGHT", 6, 0); repBtn:SetText(TG:L("BTN_REPORT"))
    repBtn:SetScript("OnClick", function() TG:ReportGroupToChat() end)
    repBtn:SetScript("OnEnter", function(self)
        local noFlask, noFood, scanned = TG:GetGroupConsumableReport()
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
        GameTooltip:AddLine("|cffffd100Raid Readiness Summary|r")
        GameTooltip:AddDoubleLine("Scanned Players:", "|cff00ff00" .. scanned .. "|r", 0.85, 0.85, 0.85)
        GameTooltip:AddDoubleLine("Missing Flask:", #noFlask == 0 and "|cff00ff000|r" or ("|cffff3333" .. #noFlask .. "|r"), 0.85, 0.85, 0.85)
        GameTooltip:AddDoubleLine("Missing Food:", #noFood == 0 and "|cff00ff000|r" or ("|cffff3333" .. #noFood .. "|r"), 0.85, 0.85, 0.85)
        GameTooltip:AddLine("Click to announce in chat", 0.6, 0.6, 0.6)
        GameTooltip:Show()
    end)
    repBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
    f.RepBtn = repBtn

    f.GroupAvgText = p3:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    f.GroupAvgText:SetPoint("RIGHT", p3, "TOPRIGHT", -22, -59)
    f.GroupAvgText:SetText("|cffffd100Avg iLvl:|r |cff888888-|r")

    local h3 = p3:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    h3:SetPoint("BOTTOM", p3, "BOTTOM", 0, 55)
    h3:SetText("|cff888888Click any player to inspect  |  Supports up to 40 players (Scroll with mouse wheel)|r")
    local gSep = p3:CreateTexture(nil, "OVERLAY")
    gSep:SetSize(682, 1)
    gSep:SetPoint("BOTTOMLEFT", p3, "BOTTOMLEFT", 28, 72)
    gSep:SetTexture("Interface\\Buttons\\WHITE8X8")
    gSep:SetVertexColor(0.82, 0.65, 0.28, 0.35)

    local gScroll = CreateFrame("ScrollFrame", nil, p3)
    gScroll:SetSize(682, 260); gScroll:SetPoint("TOPLEFT", 18, -82); gScroll:EnableMouseWheel(true)
    local gChild = CreateFrame("Frame", nil, gScroll); gChild:SetSize(610, 485)
    gScroll:SetScrollChild(gChild)
    gScroll:SetScript("OnMouseWheel", function(self, delta)
        local maxS = math.max(0, (TG.GroupMaxScroll or 665))
        self:SetVerticalScroll(math.max(0, math.min(maxS, self:GetVerticalScroll() - (delta * 36))))
    end)

    local sortBtn = CreateFrame("Button", nil, p3, "UIPanelButtonTemplate")
    sortBtn:SetSize(82, 22)
    sortBtn:SetPoint("LEFT", repBtn, "RIGHT", 6, 0)
    sortBtn:SetNormalFontObject("GameFontNormalSmall")
    sortBtn:SetText("Sort: iLvl")
    local sFs = sortBtn:GetFontString()
    if sFs then sFs:SetFontObject("GameFontNormalSmall"); sFs:ClearAllPoints(); sFs:SetPoint("CENTER", 0, 0) end
    TG.GroupSortMode = "ILVL"
    sortBtn:SetScript("OnClick", function(self)
        TG.GroupSortMode = (TG.GroupSortMode == "ILVL") and "ROLE" or "ILVL"
        self:SetText(TG.GroupSortMode == "ILVL" and "Sort: iLvl" or "Sort: Role")
        TG:RefreshGroupList()
    end)
    f.SortGrpBtn = sortBtn

    local div = gChild:CreateTexture(nil, "ARTWORK"); div:Hide()

    f.GroupRows = {}
    for i = 1, 40 do
        local col = (i <= 20) and 0 or 1
        local rowIdx = (i <= 20) and i or (i - 20)
        local r = CreateFrame("Button", nil, gChild)
        r:SetSize(295, 22); r:SetPoint("TOPLEFT", (col == 0) and 2 or 308, 22 - (rowIdx * 24))
        r.Name = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall"); r.Name:SetPoint("TOPLEFT", 2, -1); r.Name:SetWidth(155); r.Name:SetJustifyH("LEFT")
        r.ILvl = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); r.ILvl:SetPoint("TOPRIGHT", -2, -1)
        r.Sub = r:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall"); r.Sub:SetPoint("BOTTOMLEFT", 2, 1)
        r.Audit = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall"); r.Audit:SetPoint("BOTTOMRIGHT", -2, 1)
        r:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        r:SetScript("OnClick", function(self, btn)
            local c = self.playerName and TG.Cache[self.playerName]
            if not c then return end
            if btn == "RightButton" then
                local fl = c.hasFlask and "Flask:OK" or "NoFlask"
                local fd = c.hasFood and "Food:OK" or "NoFood"
                local totG = (c.missGems or 0) + (c.missBuckle and 1 or 0)
                local ge = (totG == 0 and (c.missEnch or 0) == 0 and (c.wrongArmor or 0) == 0) and "Gear:OK" or string.format("-%dG/-%dE", totG, c.missEnch or 0)
                local msg = string.format("[TwinGear] %s - %d iLvl (%s %s) [%s, %s, %s]", ShortName(c.name), c.ilvl or 0, c.spec or "", c.class or "", fl, fd, ge)
                local eb = ChatEdit_ChooseBoxForSend and ChatEdit_ChooseBoxForSend() or DEFAULT_CHAT_FRAME.editBox
                if eb then ChatEdit_ActivateChat(eb); eb:SetText(msg) end
            else
                TG:UpdateUI(c); TG:SwitchTab(2)
            end
        end)
        table.insert(f.GroupRows, r)
    end
end

function TG:SwitchTab(id)
    local f = TG.Frame
    if not f then return end
    f.Page1:Hide(); f.Page2:Hide(); f.Page3:Hide()
    if f.Page4 then f.Page4:Hide() end
    if id == 1 then f.Page1:Show()
    elseif id == 2 then f.Page2:Show()
    elseif id == 3 then f.Page3:Show(); TG:RefreshGroupList()
    elseif id == 4 then TG:BuildPage4(f); TG:RefreshPage4(); f.Page4:Show() end
end

local function FormatCap(valStr, reqCap, lvl)
    if (lvl or 90) < 90 then return "|cff00ff00" .. tostring(valStr) .. "|r" end
    local num = tonumber(string.match(tostring(valStr or "0"), "([%d%.]+)")) or 0
    local col = (num + 0.05 >= reqCap) and "|cff00ff00" or "|cffff3333"
    return col .. tostring(valStr) .. "|r"
end

local function BuildStatRows(d)
    local s = d.stats or {}
    local cat = s.cat or "MELEE"
    local lvl = d.level or 90

    if not d.isSynced then
        local mhLvl, ohLvl, twoHandTag = 0, 0, nil
        local trkCount, pveT, pvpT = 0, 0, 0
        for _, it in ipairs(d.items or {}) do
            if not it.empty then
                if it.slotName == "Trinket 1" or it.slotName == "Trinket 2" then
                    if it.isPvP or (it.link and (string.find(it.link, "Gladiator", 1, true) or string.find(it.link, "Combatant", 1, true))) then pvpT = pvpT + 1 else pveT = pveT + 1 end
                end
                if it.slotName == "Main Hand" then
                    mhLvl = it.ilvl or 0
                    local _, _, _, _, _, _, subType, _, loc = GetItemInfo(it.link or "")
                    if loc == "INVTYPE_RANGED" or loc == "INVTYPE_RANGEDRIGHT" then
                        twoHandTag = (subType == "Bows" and "Bow" or subType == "Crossbows" and "Crossbow" or subType == "Guns" and "Gun" or "Ranged")
                    elseif loc == "INVTYPE_2HWEAPON" then
                        twoHandTag = "2H"
                    end
                elseif it.slotName == "Off Hand" then
                    ohLvl = it.ilvl or 0
                elseif it.slotName == "Trinket 1" or it.slotName == "Trinket 2" then
                    trkCount = trkCount + 1
                end
            end
        end
        local maxWep = math.max(mhLvl, ohLvl)
        local wCol = (maxWep >= 566 and "|cffff8000" or (maxWep >= 522 and "|cffa335ee" or (maxWep >= 463 and "|cff0070dd" or (maxWep >= 410 and "|cff1eff00" or "|cff9d9d9d"))))
        local wepStr = (mhLvl > 0) and (wCol .. (twoHandTag and (twoHandTag .. " " .. mhLvl) or (mhLvl .. " / " .. (ohLvl > 0 and ohLvl or "None"))) .. "|r") or "|cffff3333None|r"
        local tTag = (trkCount == 0) and "" or ((pvpT == 0) and " |cff00ff00(PvE)|r" or ((pveT == 0) and " |cff00ccff(PvP)|r" or string.format(" |cffffaa00(%d PvE / %d PvP)|r", pveT, pvpT)))
        local trkStr = ((trkCount == 2) and "|cff00ff002 / 2|r" or ("|cffff3333" .. trkCount .. " / 2|r")) .. tTag
        local gTot, gFil = d.socTotal or 0, d.socFilled or 0
        local gemStr = (gFil == gTot) and ("|cff00ff00" .. gFil .. " / " .. gTot .. "|r") or ("|cffff3333" .. gFil .. " / " .. gTot .. "|r")
        local eTot, eCur = d.enchMax or 0, d.enchCur or 0
        local enchStr = (eCur == eTot) and ("|cff00ff00" .. eCur .. " / " .. eTot .. "|r") or ("|cffff3333" .. eCur .. " / " .. eTot .. "|r")
        local upgStr = (d.upgCur or 0) .. " / " .. (d.upgMax or 0)
        local pvpCnt = d.pvp or 0
        local pvpStr = (pvpCnt == 0) and "|cff00ff000 PvP items|r" or ("|cffff8800" .. pvpCnt .. " PvP items|r")
        local isReady = (gFil == gTot and eCur == eTot and trkCount == 2 and mhLvl > 0 and (d.wrongArmor or 0) == 0)
        local rdyStr = isReady and "|cff00ff00READY|r" or "|cffff3333INCOMPLETE|r"

        return {
            { "Health:", s.hp or 0 },
            { "Weapons (MH/OH):", wepStr, true },
            { "Trinkets:", trkStr, true },
            { "PvE Readiness:", rdyStr, true },
            { "", "", true },
            { "|cff888888Target:|r", "|cff666666No TwinGear|r", true },
            { "|cff888888Sync:|r", "|cff666666Unavailable|r", true },
        }
    end

    local isStr = (d.class == "WARRIOR" or d.class == "PALADIN" or d.class == "DEATHKNIGHT")
    local isInt = (cat == "CASTER" or cat == "HEALER")
    local primLbl = isInt and "Intellect:" or (isStr and "Strength:" or "Agility:")
    local primVal = isInt and (s.int or 0) or (isStr and (s.str or 0) or (s.agi or 0))

    local rows = {
        { "Health:", s.hp or 0 },
        { "Stamina:", s.sta or 0 },
        { primLbl, primVal },
    }
    local sid = d.specID or s.specID or 0
    local map = {
        C = { "Crit:", s.crit or "0%" }, H = { "Haste:", s.haste or "0%" }, M = { "Mastery:", s.mast or "0%" },
        SP = { "Spell Power:", s.sp or 0 }, AP = { (cat == "RANGED" and "Ranged AP:" or "Attack Power:"), s.ap or 0 },
        SPI = { "Spirit:", s.spi or 0 }, MP5 = (s.mp5 and s.mp5 > 0) and { "Combat Regen:", s.mp5 .. " MP5" } or nil,
        ARM = { "Armor:", s.armor or 0 }, DOD = { "Dodge:", s.dodge or "0%" }, PAR = { "Parry:", s.parry or "0%" },
        H15 = { "Hit:", FormatCap(s.hit or "0%", 15.0, lvl), true }, H75 = { "Hit:", FormatCap(s.hit or "0%", 7.5, lvl), true },
        E75 = { "Expertise:", FormatCap(s.exp or "0%", 7.5, lvl), true }, E15 = { "Expertise:", FormatCap(s.exp or "0%", 15.0, lvl), true },
    }
    local specOrder = {}
    rawset(specOrder, 250, {"ARM","H75","E15","M","PAR","DOD"})
    rawset(specOrder, 251, {"AP","H75","E75","M","H","C"})
    rawset(specOrder, 252, {"AP","H75","E75","C","M","H"})
    rawset(specOrder, 102, {"SP","H15","H","C","M"})
    rawset(specOrder, 103, {"AP","H75","E75","M","C","H"})
    rawset(specOrder, 104, {"ARM","H75","E15","C","M","DOD"})
    rawset(specOrder, 105, {"SP","SPI","H","M","C","MP5"})
    rawset(specOrder, 253, {"AP","H75","E75","C","H","M"})
    rawset(specOrder, 254, {"AP","H75","E75","C","H","M"})
    rawset(specOrder, 255, {"AP","H75","E75","C","H","M"})
    rawset(specOrder, 62, {"SP","H15","M","H","C"})
    rawset(specOrder, 63, {"SP","H15","C","H","M"})
    rawset(specOrder, 64, {"SP","H15","H","M","C"})
    rawset(specOrder, 268, {"ARM","H75","E15","C","H","M","DOD","PAR"})
    rawset(specOrder, 269, {"AP","H75","E75","H","C","M"})
    rawset(specOrder, 270, {"SP","SPI","H","C","M","MP5"})
    rawset(specOrder, 65, {"SP","SPI","M","H","C","MP5"})
    rawset(specOrder, 66, {"ARM","H75","E15","H","M","PAR","DOD"})
    rawset(specOrder, 70, {"AP","H75","E75","H","M","C"})
    rawset(specOrder, 256, {"SP","SPI","C","M","H","MP5"})
    rawset(specOrder, 257, {"SP","SPI","M","H","C","MP5"})
    rawset(specOrder, 258, {"SP","H15","H","C","M"})
    rawset(specOrder, 259, {"AP","H75","E75","M","H","C"})
    rawset(specOrder, 260, {"AP","H75","E75","H","M","C"})
    rawset(specOrder, 261, {"AP","H75","E75","H","C","M"})
    rawset(specOrder, 262, {"SP","H15","M","H","C"})
    rawset(specOrder, 263, {"AP","H75","E75","M","H","C"})
    rawset(specOrder, 264, {"SP","SPI","H","M","C","MP5"})
    rawset(specOrder, 265, {"SP","H15","M","H","C"})
    rawset(specOrder, 266, {"SP","H15","H","M","C"})
    rawset(specOrder, 267, {"SP","H15","M","C","H"})
    rawset(specOrder, 71, {"AP","H75","E75","C","M","H"})
    rawset(specOrder, 72, {"AP","H75","E75","C","M","H"})
    rawset(specOrder, 73, {"ARM","H75","E15","M","PAR","DOD"})
    local seq = rawget(specOrder, sid) or (cat == "CASTER" and {"SP","H15","H","C","M"} or (cat == "HEALER" and {"SP","SPI","M","H","C","MP5"} or (cat == "TANK" and {"ARM","H75","E15","M","PAR","DOD"} or {"AP","H75","E75","C","H","M"})))
    for _, k in ipairs(seq) do if map[k] then table.insert(rows, map[k]) end end
    if (cat == "CASTER" or cat == "HEALER") and TG.GetBreakpointSummary then
        local bp = TG:GetBreakpointSummary(s, d.unit)
        if bp then local l1, l2 = strsplit("\n", bp); if l1 and l1 ~= "" then table.insert(rows, { "Hit Advisor:", l1, true }) end; if l2 then table.insert(rows, { "Haste BP:", l2, true }) end end
    end

    return rows
end

local function HasAnyBuffID(unit, ids)
    if not unit or not UnitExists(unit) then return false end
    for i = 1, 40 do
        local name, _, _, _, _, _, _, _, _, _, sId = UnitBuff(unit, i)
        if not name then break end
        if sId and ids[sId] then return true end
    end
    return false
end

local BUFF_STATS_IDS = { [20217]=true, [1126]=true, [115921]=true, [90363]=true }
local BUFF_STA_IDS   = { [21562]=true, [469]=true, [109773]=true, [90364]=true }
local BUFF_CRIT_IDS  = { [1459]=true, [61316]=true, [17007]=true, [116781]=true, [24604]=true, [90309]=true, [126309]=true }

function TG:UpdateUI(d)
    if not d then return end
    TG.CurrentData = d
    local f = TG.Frame
    local cc = RAID_CLASS_COLORS[d.class] or { r = 1, g = 1, b = 1 }
    local hex = string.format("|cff%02x%02x%02x", cc.r * 255, cc.g * 255, cc.b * 255)

    f.Title:SetText(string.format("%s%s|r - |cffffd100Lvl|r %s%d|r |cffaaaaaa(|r%s%d|r |cffffffffiLvl|r|cffaaaaaa)|r %s%s %s|r",
        hex, d.name, hex, d.level or 90, TG.GetIlvlColor(d.ilvl), d.ilvl, hex, d.spec, d.class or ""))
    f.Sub:SetText(d.guild == "No Guild" and "|cff777777No Guild|r" or ("|cffffd100<" .. d.guild .. ">|r"))
    if d.unit and UnitExists(d.unit) then
        local g = UnitGUID(d.unit)
        if g and f.Model.lastGUID ~= g then
            f.Model.lastGUID = g
            TG:ApplyUnitModel(f.Model, d.unit)
        end
    end

    local ar = f.AuditRows
    ar[1].R:SetText(TG.GetIlvlColor(d.ilvl) .. d.ilvl .. "|r")
    if not f.WeaponRowPvE then
        local wr = CreateRow(f.Page1, 20, -55 - (2 * 18), 210)
        wr.L:SetText("Weapon:")
        wr:EnableMouse(true)
        wr:SetScript("OnEnter", function(self)
            if not self.tipLines then return end
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT"); GameTooltip:SetFrameStrata("TOOLTIP")
            GameTooltip:AddLine("|cffffd100Equipped Weapons|r")
            for _, ln in ipairs(self.tipLines) do GameTooltip:AddDoubleLine(ln[1], ln[2], 0.85, 0.85, 0.85, 1, 1, 1) end
            GameTooltip:Show()
        end)
        wr:SetScript("OnLeave", function() GameTooltip:Hide() end)
        f.WeaponRowPvE = wr
    end
    local mhL, ohL, mhI, ohI = nil, nil, 0, 0
    for _, it in ipairs(d.items or {}) do
        if not it.empty and it.slotName == "Main Hand" then mhL, mhI = it.link, it.ilvl or 0 end
        if not it.empty and it.slotName == "Off Hand" then ohL, ohI = it.link, it.ilvl or 0 end
    end
    local wTxt, mhT, ohT = "|cffff3333None|r", "|cffff3333Empty|r", "|cff888888None|r"
    if mhL or (mhI or 0) > 0 then
        local _, _, _, il1, _, _, sub1, _, loc1 = GetItemInfo(mhL or "")
        il1 = il1 or mhI or 0
        mhT = mhL and (mhL .. " |cffffffff(" .. il1 .. ")|r") or ("iLvl " .. il1)
        if ohL or (ohI or 0) > 0 then
            local _, _, _, il2 = GetItemInfo(ohL or "")
            il2 = il2 or ohI or 0
            ohT = ohL and (ohL .. " |cffffffff(" .. il2 .. ")|r") or ("iLvl " .. il2)
            wTxt = string.format("%s%d / %d|r", TG.GetIlvlColor(math.max(il1, il2)), il1, il2)
        else
            local tg = (loc1 == "INVTYPE_RANGED" or loc1 == "INVTYPE_RANGEDRIGHT") and (sub1 == "Bows" and "Bow" or sub1 == "Crossbows" and "Crossbow" or sub1 == "Guns" and "Gun" or "Ranged") or (loc1 == "INVTYPE_2HWEAPON" and "2H" or "MH")
            wTxt = string.format("%s%s %d|r", TG.GetIlvlColor(il1), tg, il1)
        end
    end
    f.WeaponRowPvE.R:SetText(wTxt)
    f.WeaponRowPvE.tipLines = { { "Main Hand:", mhT }, { "Off Hand:", ohT } }
    local clk = d.cloak == "None" and ("|cff888888" .. TG:L("NONE") .. "|r") or ("|cffff8000" .. d.cloak .. "|r")
    if d.hasMeta then clk = clk .. " |cff00ff00+Meta|r" end
    ar[2].R:SetText(clk)

    local tParts = {}
    local tiers = d.tiers or { T16 = d.t16 or 0 }
    for _, tKey in ipairs({"T16", "T15", "T14"}) do
        local cnt = tiers[tKey] or 0
        if cnt > 0 then
            local col = cnt >= 4 and "|cff00ff00" or (cnt >= 2 and "|cffffa500" or "|cffcccccc")
            table.insert(tParts, col .. tKey .. ":" .. cnt .. "/5|r")
        end
    end
    ar[3].R:SetText(#tParts > 0 and table.concat(tParts, " ") or "|cff8888880 / 5 pcs|r")

    local refTxt = (d.reforged and d.reforged > 0) and (" |cff00ccff(" .. d.reforged .. " Ref)|r") or ""
    ar[4].R:SetText("|cff00ff00" .. d.upgCur .. " / " .. d.upgMax .. "|r" .. refTxt)

    local sTot = d.socTotal or 0
    local sFil = d.socFilled or 0
    local eMax = d.enchMax or 0
    local eCur = d.enchCur or 0
    local gCol = (sFil == sTot) and "|cff00ff00" or "|cffff3333"
    local eCol = (eCur == eMax) and "|cff00ff00" or "|cffff3333"
    local armStr = (d.wrongArmor and d.wrongArmor > 0) and ("|cffff3333-" .. d.wrongArmor .. "A|r ") or ""
    if sFil == sTot and eCur == eMax and (d.wrongArmor or 0) == 0 then
        ar[5].R:SetText("|cff00ff00" .. TG:L("OK") .. " (" .. sFil .. "G / " .. eCur .. "E)|r")
    else
        ar[5].R:SetText(string.format("%s%s%d/%dG|r  %s%d/%dE|r", armStr, gCol, sFil, sTot, eCol, eCur, eMax))
    end
    local tipL = {}
    if d.wrongArmor and d.wrongArmor > 0 then table.insert(tipL, "|cffff3333Wrong Armor Pieces:|r " .. d.wrongArmor) end
    if d.missGemSlots and #d.missGemSlots > 0 then table.insert(tipL, "|cffff3333Missing Gems/Buckle:|r " .. table.concat(d.missGemSlots, ", ")) end
    if d.missEnchSlots and #d.missEnchSlots > 0 then table.insert(tipL, "|cffff3333Missing Enchants:|r " .. table.concat(d.missEnchSlots, ", ")) end
    ar[5].tipLines = tipL
    ar[6].R:SetText(d.pvp == 0 and "|cff00ff000 (Pure PvE)|r" or ("|cffff3333" .. d.pvp .. " PvP pcs|r"))
    for idx = 1, 6 do
        if idx ~= 5 and ar[idx] then BindRichTooltip(ar[idx], "ANCHOR_RIGHT") end
    end
    ar[1].richTipTitle = "Equipped Item Level"
    ar[1].richTipLines = {
        { "Current Equipped iLvl:", TG.GetIlvlColor(d.ilvl) .. tostring(d.ilvl or 0) .. "|r" },
        { "SoO Heroic / BiS:", "|cffff8000566+ iLvl|r" },
        { "ToT / SoO Flex & Normal:", "|cffa335ee522 - 565 iLvl|r" },
        { "Heroic Dungeons / T14:", "|cff0070dd463 - 521 iLvl|r" },
    }
    ar[2].richTipTitle = "Legendary Cloak & Meta Gem"
    ar[2].richTipLines = {
        { "Cloak Status:", d.cloak == "None" and "|cff888888Not Equipped|r" or ("|cffff8000" .. tostring(d.cloak) .. "|r") },
        { "Legendary Meta Gem:", d.hasMeta and "|cff00ff00Active|r" or "|cffff4444Missing|r" },
        { "Ordos Sanctuary Access:", d.cloak ~= "None" and "|cff00ff00Unlocked|r" or "|cffffaa00Requires Cloak|r" },
    }
    ar[3].richTipTitle = "PvE Tier Set Bonuses"
    ar[3].richTipLines = {
        { "Active Tier Sets:", #tParts > 0 and table.concat(tParts, "  ") or "|cff888888None|r" },
        "2-Piece and 4-Piece tier bonuses significantly boost PvE performance.",
    }
    ar[4].richTipTitle = "Valor Upgrades & Reforging"
    ar[4].richTipLines = {
        { "Valor Upgraded Slots:", string.format("|cff00ff00%d / %d|r", d.upgCur or 0, d.upgMax or 0) },
        { "Reforged Pieces:", string.format("|cff00ccff%d pieces|r", d.reforged or 0) },
    }
    ar[6].richTipTitle = "PvP Gear Check"
    ar[6].richTipLines = {
        { "PvP Pieces Equipped:", d.pvp == 0 and "|cff00ff000 (Pure PvE)|r" or ("|cffff3333" .. tostring(d.pvp) .. " pieces|r") },
        "PvP items sacrifice secondary PvE stats for PvP Power and Resilience.",
    }

    local shortProfMap = {
        ["Engineering"] = "Eng", ["Tailoring"] = "Tailor", ["Inscription"] = "Insc",
        ["Leatherworking"] = "LW", ["Blacksmithing"] = "BS", ["Jewelcrafting"] = "JC",
        ["Enchanting"] = "Ench", ["Alchemy"] = "Alch", ["Herbalism"] = "Herb",
        ["Mining"] = "Mine", ["Skinning"] = "Skin"
    }

    local pList, fullList = {}, {}
    if d.isSelf then
        for _, p in ipairs(TG:GetMyProfessions()) do
            local sName = shortProfMap[p.name] or p.name
            table.insert(pList, sName .. " (" .. p.rank .. ")")
            table.insert(fullList, { name = p.name, skill = p.rank .. " / " .. p.max })
        end
    elseif d.syncedProfs and #d.syncedProfs > 0 then
        for _, p in ipairs(d.syncedProfs) do
            local sName = shortProfMap[p.name] or p.name
            local rank = string.match(p.skill, "^(%d+)") or p.skill
            table.insert(pList, sName .. " (" .. rank .. ")")
            table.insert(fullList, { name = p.name, skill = string.gsub(p.skill, "/", " / ") })
        end
    else
        for _, k in ipairs({"Eng", "Tailor", "Insc", "LW", "BS", "JC", "Ench", "Alch"}) do
            if d.profs and d.profs[k] then
                table.insert(pList, "[" .. k .. "]")
                table.insert(fullList, { name = k, skill = "Detected via gear" })
            end
        end
    end

    ar[7].profList = fullList
    ar[7].R:SetText(#pList > 0 and ("|cff00ccff" .. table.concat(pList, " ") .. "|r") or "|cff888888None detected|r")

    if d.isSelf or d.syncedRaids then
        if f.RaidHeader then f.RaidHeader:SetText("|cffffd100" .. TG:L("SEC_RAIDS") .. "|r" .. (d.syncedRaids and " |cff00ccff(Sync)|r" or "")) end
        local raids = d.isSelf and TG:GetMyRaids() or d.syncedRaids
        for i, r in ipairs(raids) do
            f.RaidRows[i].raidData = r
            f.RaidRows[i].L:SetText(r.name)
            local col = r.clr == r.total and "|cff00ff00" or (r.clr > 0 and "|cffffa500" or "|cff888888")
            f.RaidRows[i].R:SetText(col .. r.clr .. "/" .. r.total .. "|r (HC:" .. r.hc .. ")")
        end
        if f.CMRow then
            f.CMRow.L:SetText("|cffffd100" .. TG:L("CM_TITLE") .. "|r")
            if d.isSelf then
                local sum, list = TG:GetMyChallengeMode()
                f.CMRow.R:SetText(sum)
                f.CMRow.cmList = list
            else
                f.CMRow.R:SetText(d.syncedCM or "|cff888888-|r")
                f.CMRow.cmList = d.syncedCMList
            end
        end
    else
        if f.RaidHeader then f.RaidHeader:SetText("|cffffd100" .. TG:L("SEC_BUFFS") .. "|r") end
        for i = 1, 5 do f.RaidRows[i].raidData = nil end
        local u = d.unit
        local hasStats = HasAnyBuffID(u, BUFF_STATS_IDS)
        local hasSta   = HasAnyBuffID(u, BUFF_STA_IDS)
        local hasCrit  = HasAnyBuffID(u, BUFF_CRIT_IDS)

        f.RaidRows[1].L:SetText("Flask:"); f.RaidRows[1].R:SetText(d.hasFlask and "|cff00ff00Active|r" or "|cffff3333Missing|r")
        f.RaidRows[2].L:SetText("Well Fed (Food):"); f.RaidRows[2].R:SetText(d.hasFood and "|cff00ff00Active|r" or "|cffff3333Missing|r")
        f.RaidRows[3].L:SetText("5% Stats Buff:"); f.RaidRows[3].R:SetText(hasStats and "|cff00ff00Yes|r" or "|cff888888No|r")
        f.RaidRows[4].L:SetText("10% Stamina:"); f.RaidRows[4].R:SetText(hasSta and "|cff00ff00Yes|r" or "|cff888888No|r")
        f.RaidRows[5].L:SetText("5% Crit Buff:"); f.RaidRows[5].R:SetText(hasCrit and "|cff00ff00Yes|r" or "|cff888888No|r")
        if f.CMRow then f.CMRow.L:SetText(""); f.CMRow.R:SetText(""); f.CMRow.cmList = nil end
    end

    local catLabels = { TANK = "Tank Stats", HEALER = "Healer Stats", CASTER = "Spell Stats", RANGED = "Ranged Stats", MELEE = "Melee Stats" }
    local catTitle = catLabels[(d.stats and d.stats.cat) or "MELEE"] or "Character Stats"
    f.StatsHeader:SetText("|cffffd100" .. catTitle .. "|r " .. (d.isSynced and "|cff00ccff(Exact)|r" or "|cff00ccff(Gear Audit)|r"))

    local rawSt = BuildStatRows(d)
    local stData = {}
    for _, entry in ipairs(rawSt) do
        if entry[1] ~= "PvP Gear:" then
            if entry[1] == "Equipped iLvl:" then
                entry[2] = TG.GetIlvlColor(d.ilvl) .. tostring(d.ilvl or 0) .. "|r"
                entry[3] = true
            end
            table.insert(stData, entry)
        end
    end
    local pveStatTips = {
        ["Melee Hit:"]     = { "Melee Hit Cap (Lvl 93 Boss)", { { "Current Hit:", "%VAL%" }, { "Raid Boss Cap:", "|cffffd1007.50% (2550 Rating)|r" }, "340 Hit Rating = 1% Hit at Level 90." } },
        ["Spell Hit:"]     = { "Spell Hit Cap (Lvl 93 Boss)", { { "Current Spell Hit:", "%VAL%" }, { "Raid Boss Cap:", "|cffffd10015.00% (5100 Rating)|r" }, "Expertise contributes 1:1 to Spell Hit in MoP." } },
        ["Expertise:"]     = { "Expertise Cap (Lvl 93 Boss)", { { "Current Expertise:", "%VAL%" }, { "Melee Soft Cap:", "|cffffd1007.50% (2550 Rating)|r" }, { "Tank Hard Cap:", "|cffffaa0015.00% (5100 Rating)|r" } } },
        ["Haste:"]         = { "Haste & Breakpoints", { { "Current Haste:", "%VAL%" }, { "Conversion (Lvl 90):", "|cffffffff425 Rating = 1% Haste|r" }, "Increases attack/cast speed and DoT/HoT ticks." } },
        ["Crit:"]          = { "Critical Strike", { { "Current Crit:", "%VAL%" }, { "Conversion (Lvl 90):", "|cffffffff600 Rating = 1% Crit|r" }, "Increases chance for critical hits and heals." } },
        ["Mastery:"]       = { "Mastery", { { "Current Mastery:", "%VAL%" }, { "Conversion (Lvl 90):", "|cffffffff600 Rating = 1 Mastery pt|r" }, "Scales your spec passive mastery bonus." } },
        ["Attack Power:"]  = { "Attack Power", { { "Current AP:", "%VAL%" }, "Increases physical melee and ranged damage." } },
        ["Spell Power:"]   = { "Spell Power", { { "Current SP:", "%VAL%" }, "Increases spell damage and healing output." } },
        ["Dodge / Parry:"] = { "Tank Avoidance", { { "Dodge / Parry:", "%VAL%" }, { "Conversion (Lvl 90):", "|cffffffff885 Rating = 1%|r" }, "Chance to avoid incoming melee attacks." } },
        ["Health:"]        = { "Maximum Health", { { "Current Health:", "%VAL%" }, "Total hit points including raid buffs and Stamina." } },
        ["Equipped iLvl:"] = { "Equipped Item Level", { { "Equipped iLvl:", "%VAL%" }, "Average item level of equipped gear." } },
    }
    for i, row in ipairs(f.StatRows) do
        BindRichTooltip(row, "ANCHOR_RIGHT")
        if stData[i] then
            local lbl, val, preColored = unpack(stData[i])
            local valStr = preColored and tostring(val) or ("|cff00ff00" .. tostring(val) .. "|r")
            row.L:ClearAllPoints()
            row.L:SetPoint("LEFT", row, "LEFT", 0, 0)
            if valStr == "" then
                row.L:SetWidth(205)
            else
                row.L:SetPoint("RIGHT", row.R, "LEFT", -6, 0)
            end
            row.L:SetText(lbl)
            row.R:SetText(valStr)
            local tInfo = pveStatTips[lbl]
            if lbl == "Trinkets:" then
                local t1, t2 = "|cff888888Empty|r", "|cff888888Empty|r"
                for _, it in ipairs(d.items or {}) do
                    if not it.empty and it.slotName == "Trinket 1" then t1 = it.link or ("|cffffffff" .. (it.name or "Equipped") .. "|r") end
                    if not it.empty and it.slotName == "Trinket 2" then t2 = it.link or ("|cffffffff" .. (it.name or "Equipped") .. "|r") end
                end
                row.richTipTitle = "Equipped Trinkets"
                row.richTipLines = { { "Trinket 1:", t1 }, { "Trinket 2:", t2 } }
            elseif lbl == "Weapons (MH/OH):" then
                local w1, w2 = "|cff888888Empty|r", "|cff888888None|r"
                for _, it in ipairs(d.items or {}) do
                    if not it.empty and it.slotName == "Main Hand" then w1 = it.link and (it.link .. " |cffffffff(" .. (it.ilvl or 0) .. ")|r") or ("iLvl " .. (it.ilvl or 0)) end
                    if not it.empty and it.slotName == "Off Hand" then w2 = it.link and (it.link .. " |cffffffff(" .. (it.ilvl or 0) .. ")|r") or ("iLvl " .. (it.ilvl or 0)) end
                end
                row.richTipTitle = "Equipped Weapons"
                row.richTipLines = { { "Main Hand:", w1 }, { "Off Hand:", w2 } }
            elseif tInfo then
                row.richTipTitle = tInfo[1]
                local linesCopy = {}
                for _, ln in ipairs(tInfo[2]) do
                    table.insert(linesCopy, type(ln) == "table" and { ln[1], ln[2] == "%VAL%" and valStr or ln[2] } or ln)
                end
                row.richTipLines = linesCopy
            elseif valStr ~= "" then
                row.richTipTitle = lbl:gsub(":", "")
                row.richTipLines = { { "Current Value:", valStr } }
            else
                row.richTipTitle = nil
                row.richTipLines = nil
            end
        else
            row.L:SetText(""); row.R:SetText(""); row.richTipTitle = nil; row.richTipLines = nil
        end
    end

    if not f.SyncNote then
        local sn = CreateFrame("Button", nil, f.Page1)
        sn:SetSize(205, 34)
        sn:SetPoint("TOPLEFT", 415, -268)
        sn.Txt = sn:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
        sn.Txt:SetAllPoints()
        sn.Txt:SetJustifyH("LEFT")
        sn.Txt:SetJustifyV("TOP")
        sn:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetFrameStrata("TOOLTIP")
            GameTooltip:AddLine("|cffffd100TwinGear P2P Sync|r")
            GameTooltip:AddLine("• |cff00ccffWith TwinGear:|r Shares 100% exact character stats, raid progression, and Challenge Mode medals.", 0.9, 0.9, 0.9, true)
            GameTooltip:AddLine("• |cff888888Without TwinGear:|r Shows verified gear audit & PvE readiness only (WoW API hides remote player talents/stats).", 0.8, 0.8, 0.8, true)
            GameTooltip:Show()
        end)
        sn:SetScript("OnLeave", function() GameTooltip:Hide() end)
        f.SyncNote = sn
    end
    if d.isSynced then
        f.SyncNote.Txt:SetText("|cff00ccff[Sync Active]|r 100% exact stats & progression.")
    else
        f.SyncNote.Txt:SetText("|cff888888Exact stats & raid kills require TwinGear.\nHover here for P2P Sync details.|r")
    end

    for i, r in ipairs(f.GearRows) do
        local it = d.items[i]
        if it and not it.empty then
            r.link = it.link; r.Slot:SetText(it.slotName); r.Icon:SetTexture(it.icon or "Interface\\Icons\\INV_Misc_QuestionMark"); r.Name:SetText(it.link)
            local iv = tonumber(it.ilvl) or 0; if iv >= 550 then r.ILvl:SetTextColor(1, 0.5, 0) elseif iv >= 522 then r.ILvl:SetTextColor(0.64, 0.21, 0.93) elseif iv >= 496 then r.ILvl:SetTextColor(0, 0.44, 0.87) else r.ILvl:SetTextColor(0, 1, 0) end; r.ILvl:SetText(it.ilvl .. (it.upg ~= "" and (" |cffffd100(" .. it.upg .. ")|r") or ""))
            local w = {}
            if it.isWrongArmor then table.insert(w, "|cffff3333Armor!|r") end
            if it.profTag then table.insert(w, "|cff00ccff" .. it.profTag .. "|r") end
            if it.isReforged then table.insert(w, "|cffaaaaaa[Ref]|r") end
            if it.missGem then table.insert(w, "|cffff3333Gem|r") end
            if it.missBuckle then table.insert(w, "|cffff3333Buckle|r") end
            if it.missEnch then table.insert(w, "|cffff3333Ench|r") end
            r.Status:SetText(#w > 0 and table.concat(w, " ") or "|cff00ff00OK|r")
        elseif it then
            r.link = nil; r.Slot:SetText(it.slotName); r.Icon:SetTexture(nil); local mh = d.items[15]; local _,_,_,_,_,_,_,_,mhLoc = (mh and mh.link) and GetItemInfo(mh.link) or nil; r.Name:SetText((i == 16 and (mhLoc == "INVTYPE_2HWEAPON" or mhLoc == "INVTYPE_RANGED" or mhLoc == "INVTYPE_RANGEDRIGHT")) and "|cff888888(2H Equipped)|r" or "|cff555555Empty|r"); r.ILvl:SetText(""); r.Status:SetText("")
        end
    end
end

function TG:RefreshGroupList()
    local rawUnits = {}
    if IsInRaid() then
        for i = 1, GetNumGroupMembers() do table.insert(rawUnits, "raid" .. i) end
    else
        table.insert(rawUnits, "player")
        for i = 1, GetNumSubgroupMembers() do table.insert(rawUnits, "party" .. i) end
    end

    local entries = {}
    local sumILvl, scannedCount = 0, 0
    local tanks, heals, dps = 0, 0, 0

    for _, u in ipairs(rawUnits) do
        if UnitExists(u) then
            local name = GetUnitName(u, true)
            local short = UnitName(u)
            local c = TG.Cache[name] or (short and TG.Cache[short])
            local ilvl = (c and c.ilvl) or 0
            local role = (c and c.role) or (UnitGroupRolesAssigned and UnitGroupRolesAssigned(u)) or "DAMAGER"
            if role == "TANK" then tanks = tanks + 1
            elseif role == "HEALER" then heals = heals + 1
            else dps = dps + 1 end
            if ilvl > 0 then sumILvl = sumILvl + ilvl; scannedCount = scannedCount + 1 end
            table.insert(entries, { unit = u, name = name, ilvl = ilvl, role = role, cache = c })
        end
    end

    TG.GroupMaxScroll = math.max(0, (#entries * 24 + 10) - 272)
    local roleOrder = { TANK = 1, HEALER = 2, DAMAGER = 3 }
    table.sort(entries, function(a, b)
        if TG.GroupSortMode == "ROLE" then
            local rA, rB = roleOrder[a.role] or 9, roleOrder[b.role] or 9
            if rA ~= rB then return rA < rB end
        end
        if a.ilvl ~= b.ilvl then return a.ilvl > b.ilvl end
        return (a.name or "") < (b.name or "")
    end)

    local roleTags = {
        TANK = "|cff999999[|r|cffff4d4dTank|r|cff999999]|r ",
        HEALER = "|cff999999[|r|cff00ff00Heal|r|cff999999]|r ",
        DAMAGER = "|cff999999[|r|cff33aaffDPS|r|cff999999]|r ",
    }

    -- Skryti svisle oddelovaci cary na Page3 i jejích potomcích
    if TG.Frame.Page3 and not TG.Frame.Page3.__cleanedDivider then
        local function HideVerticalLines(frame)
            for _, reg in ipairs({ frame:GetRegions() }) do
                if reg:GetObjectType() == "Texture" and reg:GetWidth() <= 4 and reg:GetHeight() >= 150 then
                    reg:Hide(); reg:SetAlpha(0)
                end
            end
            for _, ch in ipairs({ frame:GetChildren() }) do
                HideVerticalLines(ch)
            end
        end
        HideVerticalLines(TG.Frame.Page3)
        TG.Frame.Page3.__cleanedDivider = true
    end

    local scrollParent = TG.Frame.GroupRows[1] and TG.Frame.GroupRows[1]:GetParent()
    if scrollParent then
        scrollParent:SetWidth(682)
        scrollParent:SetHeight(40 * 24 + 10)
        local sf = scrollParent:GetParent()
        if sf and sf:GetObjectType() == "ScrollFrame" then
            for _, reg in ipairs({ sf:GetRegions() }) do if reg:GetObjectType() == "Texture" then reg:Hide() end end
            sf:ClearAllPoints()
            sf:SetPoint("TOPLEFT", TG.Frame.Page3, "TOPLEFT", 28, -112)
            sf:SetSize(684, 272)
            if sf.SetClipsChildren then sf:SetClipsChildren(true) end
        end
    end

    -- Zlate zahlavi sloupcu pevne ukotvene k Page3 (neujizdi pri scrollovani)
    if TG.Frame.Page3 and not TG.Frame.Page3.__colHeaders then
        local p3 = TG.Frame.Page3
        local cols = {
            { "Player / Role",    "LEFT",  28 + 0,   182 },
            { "Specialization",   "LEFT",  28 + 192, 95  },
            { "Consumables",      "LEFT",  28 + 294, 145 },
            { "Gear & Set Audit", "RIGHT", 28 + 596, 165 },
            { "Item Level",       "RIGHT", 28 + 682, 75  },
        }
        for _, col in ipairs(cols) do
            local fs = p3:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            if col[2] == "LEFT" then
                fs:SetPoint("TOPLEFT", p3, "TOPLEFT", col[3], -90)
            else
                fs:SetPoint("TOPRIGHT", p3, "TOPLEFT", col[3], -90)
            end
            fs:SetWidth(col[4])
            fs:SetJustifyH(col[2])
            fs:SetText("|cffffd100" .. col[1] .. "|r")
        end
        local hLine = p3:CreateTexture(nil, "OVERLAY")
        hLine:SetTexture("Interface\ChatFrame\ChatFrameBackground")
        hLine:SetTexture(0.82, 0.65, 0.28, 0.35)
        hLine:SetSize(682, 1)
        hLine:SetPoint("TOPLEFT", p3, "TOPLEFT", 28, -106)
        p3.__hLine = hLine
        p3.__colHeaders = true
    end
    if TG.Frame.Page3 and TG.Frame.Page3.__hLine then TG.Frame.Page3.__hLine:SetTexture(0.82, 0.65, 0.28, 0.35) end

    for i, r in ipairs(TG.Frame.GroupRows) do
        r:ClearAllPoints()
        if scrollParent then
            r:SetPoint("TOPLEFT", scrollParent, "TOPLEFT", 0, -((i - 1) * 24))
        end
        r:SetSize(682, 22)

        if not r.__SpecCol then
            r.__SpecCol = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        end

        local e = entries[i]
        if e then
            local shortName = ShortName(e.name)
            local _, cls = UnitClass(e.unit)
            local cc = RAID_CLASS_COLORS[cls] or { r = 1, g = 1, b = 1 }
            local hex = string.format("|cff%02x%02x%02x", cc.r * 255, cc.g * 255, cc.b * 255)
            local c = e.cache
            local rTag = roleTags[e.role] or ""

            r.playerName = e.name
            for _, reg in ipairs({ r:GetRegions() }) do
                if reg:GetObjectType() == "Texture" and reg ~= r.__goldBar then
                    reg:Hide(); reg:SetAlpha(0)
                end
            end
            r:SetHighlightTexture(nil)
            if not r.__goldBar then
                local bar = r:CreateTexture(nil, "OVERLAY")
                bar:SetTexture(1.0, 0.82, 0.25, 0.80)
                bar:SetSize(682, 1)
                bar:SetPoint("BOTTOMLEFT", r, "BOTTOMLEFT", 0, 0)
                bar:Hide()
                r.__goldBar = bar
                r:HookScript("OnEnter", function(self) if self.playerName and self.__goldBar then self.__goldBar:SetTexture(1.0, 0.82, 0.25, 0.80); self.__goldBar:Show() end end)
                r:HookScript("OnLeave", function(self) if self.__goldBar then self.__goldBar:Hide() end end)
            end

            -- 5 rovnomerne rozlozenych sloupcu po cele sirce 682px
            r.Name:ClearAllPoints();     r.Name:SetPoint("LEFT", r, "LEFT", 0, 0);    r.Name:SetWidth(182); r.Name:SetJustifyH("LEFT")
            r.__SpecCol:ClearAllPoints(); r.__SpecCol:SetPoint("LEFT", r, "LEFT", 192, 0); r.__SpecCol:SetWidth(95); r.__SpecCol:SetJustifyH("LEFT")
            r.Sub:ClearAllPoints();      r.Sub:SetPoint("LEFT", r, "LEFT", 294, 0);   r.Sub:SetWidth(145); r.Sub:SetJustifyH("LEFT")
            r.Audit:ClearAllPoints();    r.Audit:SetPoint("RIGHT", r, "RIGHT", -86, 0); r.Audit:SetWidth(165); r.Audit:SetJustifyH("RIGHT")
            r.ILvl:ClearAllPoints();     r.ILvl:SetPoint("RIGHT", r, "RIGHT", 0, 0);  r.ILvl:SetWidth(75); r.ILvl:SetJustifyH("RIGHT")

            r.Name:SetText(string.format("|cff888888%d.|r %s%s%s|r", i, rTag, hex, shortName))
            BindRichTooltip(r, "ANCHOR_RIGHT")
            r.richTipTitle = hex .. shortName .. "|r"
            if c and c.ilvl and c.ilvl > 0 then
                local totalG = (c.missGems or 0) + (c.missBuckle and 1 or 0)
                r.richTipLines = {
                    { "Specialization:", "|cffffffff" .. (c.spec ~= "" and c.spec or "Unknown") .. "|r" },
                    { "Equipped iLvl:", TG.GetIlvlColor(c.ilvl) .. tostring(c.ilvl) .. "|r" },
                    { "Flask / Food:", (c.hasFlask and "|cff00ff00Flask|r" or "|cffff4444No Flask|r") .. " / " .. (c.hasFood and "|cff00ff00Food|r" or "|cffff4444No Food|r") },
                    { "Gems & Enchants:", (totalG == 0 and (c.missEnch or 0) == 0) and "|cff00ff00Complete|r" or string.format("|cffff3333-%d Gems, -%d Enchants|r", totalG, c.missEnch or 0) },
                    "|cff00ccffClick row to inspect full gear in TwinGear|r"
                }
            else
                r.richTipLines = { "Player not yet scanned or out of range.", "|cff00ccffClick row to attempt inspect|r" }
            end

            if c and c.ilvl and c.ilvl > 0 then
                local fl = c.hasFlask and "|cff00ff00Flask|r" or "|cffff4444No Flask|r"
                local fd = c.hasFood and "|cff00ff00Food|r" or "|cffff4444No Food|r"
                r.__SpecCol:SetText("|cffffffff" .. (c.spec ~= "" and c.spec or "-") .. "|r")
                r.Sub:SetText("[" .. fl .. " / " .. fd .. "]")

                local tierTag = ""
                if (c.pvp or 0) >= 8 then
                    tierTag = string.format("|cffffae42[%d PvP]|r  ", c.pvp)
                elseif c.tiers and (c.tiers.T16 or 0) > 0 then
                    tierTag = string.format("|cffa335ee[T16: %d/5]|r  ", c.tiers.T16)
                elseif (c.t16 or 0) > 0 then
                    tierTag = string.format("|cffa335ee[T16: %d/5]|r  ", c.t16)
                end
                local clk = (c.cloak ~= "None" and c.cloak ~= "Standard") and "|cffff8000[Leg]|r  " or ""
                local arm = (c.wrongArmor and c.wrongArmor > 0) and ("|cffff3333-" .. c.wrongArmor .. "A|r ") or ""
                local totalG = c.missGems + (c.missBuckle and 1 or 0)
                local ge = (totalG == 0 and c.missEnch == 0 and (c.wrongArmor or 0) == 0) and "|cff00ff00OK|r" or (arm .. string.format("|cffff3333-%dG -%dE|r", totalG, c.missEnch))
                r.Audit:SetText(tierTag .. clk .. ge)
                r.ILvl:SetText(TG.GetIlvlColor(c.ilvl) .. c.ilvl .. "|r |cffffffffiLvl|r")
            elseif not UnitIsConnected(e.unit) then
                r.__SpecCol:SetText(""); r.ILvl:SetText("|cff666666Offline|r"); r.Sub:SetText(""); r.Audit:SetText("")
            else
                r.__SpecCol:SetText(""); r.ILvl:SetText("|cff888888Out of Range|r"); r.Sub:SetText(""); r.Audit:SetText("")
            end
        else
            r.playerName = nil; r:SetHighlightTexture(nil)
            r.__SpecCol:SetText(""); r.Name:SetText(""); r.ILvl:SetText(""); r.Sub:SetText(""); r.Audit:SetText("")
        end
    end

    if not TG.IsScanningGroup then
        local comp = string.format("|cffff4d4d%d Tank|r  |cff00ff00%d Heal|r  |cff33aaff%d DPS|r", tanks, heals, dps)
        if scannedCount > 0 then
            local avg = math.floor((sumILvl / scannedCount) + 0.5)
            TG.Frame.GroupAvgText:SetText(string.format("%s   |cffffd100Avg iLvl:|r %s%d|r (%d/%d)", comp, TG.GetIlvlColor(avg), avg, scannedCount, #entries))
        else
            TG.Frame.GroupAvgText:SetText(comp .. "   |cffffd100Avg iLvl:|r |cff888888-|r")
        end
    end
end

function TG:RunGroupScan()
    if TG.IsScanningGroup then return end
    TG:ScanUnit("player", false)
    local units = {}
    if IsInRaid() then
        for i = 1, GetNumGroupMembers() do table.insert(units, "raid" .. i) end
    else
        for i = 1, GetNumSubgroupMembers() do table.insert(units, "party" .. i) end
    end

    local toScan = {}
    for _, u in ipairs(units) do
        if UnitExists(u) and not UnitIsUnit(u, "player") and UnitIsConnected(u) and CanInspect(u) then
            table.insert(toScan, u)
        end
    end
    if #toScan == 0 then TG:RefreshGroupList(); return end

    TG.IsScanningGroup = true
    local delay = 0
    for idx, u in ipairs(toScan) do
        TG:After(delay, function()
            TG.Frame.GroupAvgText:SetText(string.format("|cffffd100Scanning:|r |cff00ccff%d / %d...|r", idx, #toScan))
            if UnitExists(u) and CanInspect(u) then TG:RequestInspect(u, false, true) end
            if idx == #toScan then
                TG:After(0.9, function() TG.IsScanningGroup = false; TG:RefreshGroupList() end)
            end
        end)
        delay = delay + 0.85
    end
    TG:RefreshGroupList()
end

function TG:GetGroupConsumableReport()
    local noFlask, noFood, scanned = {}, {}, 0
    local units = {}
    if IsInRaid() then
        for i = 1, GetNumGroupMembers() do table.insert(units, "raid" .. i) end
    else
        table.insert(units, "player")
        for i = 1, GetNumSubgroupMembers() do table.insert(units, "party" .. i) end
    end
    for _, u in ipairs(units) do
        if UnitExists(u) then
            local name = GetUnitName(u, true)
            local shortName = ShortName(name)
            local short = UnitName(u)
            local c = TG.Cache[name] or (short and TG.Cache[short])
            if c and c.ilvl and c.ilvl > 0 then
                scanned = scanned + 1
                if not c.hasFlask then table.insert(noFlask, shortName) end
                if not c.hasFood then table.insert(noFood, shortName) end
            end
        end
    end
    return noFlask, noFood, scanned
end

function TG:ReportGroupToChat()
    local noFlask, noFood = TG:GetGroupConsumableReport()
    local chan = IsInRaid() and "RAID" or (IsInGroup() and "PARTY" or "SAY")
    local function SendSafe(p, l)
        local s = p
        for _, n in ipairs(l) do
            local sep = (s == p) and "" or ", "
            if (#s + #sep + #n) > 240 then SendChatMessage(s, chan); s = p .. n else s = s .. sep .. n end
        end
        if s ~= p then SendChatMessage(s, chan) end
    end
    if #noFlask == 0 and #noFood == 0 then SendChatMessage("Raid Check: Everyone has Flask & Food!", chan); return end
    if #noFlask > 0 then SendSafe("Missing Flask: ", noFlask) end
    if #noFood > 0 then SendSafe("Missing Food: ", noFood) end
end

local inspHook = CreateFrame("Frame")
inspHook:RegisterEvent("ADDON_LOADED")
inspHook:SetScript("OnEvent", function(self, event, arg)
    if arg == "Blizzard_InspectUI" and InspectFrame and not InspectFrame.tgBtn then
        local b = CreateFrame("Button", nil, InspectFrame, "UIPanelButtonTemplate")
        b:SetSize(78, 20); b:SetPoint("TOPRIGHT", InspectFrame, "TOPRIGHT", -36, -4)
        b:SetText("|cffffd100Twin|r|cff00ff00Gear|r")
        b:SetScript("OnClick", function()
            if InspectFrame and not InCombatLockdown() then HideUIPanel(InspectFrame) end
            TG.Frame:Show()
            TG:SwitchTab(1)
            if UnitExists("target") and UnitIsPlayer("target") then
                TG.InspectUnit = "target"
                TG:ScanUnit("target", true)
                TG:RequestInspect("target", true, true)
            end
        end)
        InspectFrame.tgBtn = b
    end
end)

function TG:InitMinimap()
    if TwinGearMinimapButton then return end
    local btn = CreateFrame("Button", "TwinGearMinimapButton", UIParent)
    btn:SetSize(32, 32); btn:SetFrameStrata("HIGH"); btn:SetFrameLevel(15)
    btn:RegisterForClicks("LeftButtonUp", "RightButtonUp"); btn:RegisterForDrag("LeftButton")
    btn:SetHighlightTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")

    local overlay = btn:CreateTexture(nil, "OVERLAY")
    overlay:SetSize(54, 54); overlay:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder"); overlay:SetPoint("TOPLEFT")

    local icon = btn:CreateTexture(nil, "ARTWORK")
    icon:SetSize(20, 20); icon:SetTexture("Interface\\Icons\\INV_Helmet_06"); icon:SetPoint("CENTER", 0, 1)

    local function UpdatePos()
        local angle = math.rad((TwinGearDB and TwinGearDB.minimapAngle) or 210)
        btn:ClearAllPoints(); btn:SetPoint("CENTER", Minimap, "CENTER", math.cos(angle) * 96, math.sin(angle) * 96)
    end

    btn:SetScript("OnDragStart", function(self)
        self:SetScript("OnUpdate", function()
            TwinGearDB = TwinGearDB or {}
            local mx, my = Minimap:GetCenter(); local cx, cy = GetCursorPosition(); local scale = Minimap:GetEffectiveScale()
            TwinGearDB.minimapAngle = math.deg(math.atan2((cy / scale) - my, (cx / scale) - mx))
            UpdatePos()
        end)
    end)
    btn:SetScript("OnDragStop", function(self) self:SetScript("OnUpdate", nil) end)

    btn:SetScript("OnClick", function(self, button)
        if button == "RightButton" then
            if TG.Frame:IsShown() and TG.Frame.Page3:IsShown() then TG.Frame:Hide()
            else TG.Frame:Show(); TG:SwitchTab(3); TG:RunGroupScan() end
        else
            if TG.Frame:IsShown() then TG.Frame:Hide()
            else TG:SwitchTab(1); SlashCmdList["TWINGEAR"]("") end
        end
    end)

    btn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:AddLine("|cffffd100Twin|r|cff00ff00Gear|r v2.3.1")
        GameTooltip:AddLine("|cffccccccLeft-Click:|r Toggle Window", 1, 1, 1)
        GameTooltip:AddLine("|cffccccccRight-Click:|r Scan Group / Raid", 1, 1, 1)
        GameTooltip:AddLine("|cffccccccDrag:|r Move Icon", 1, 1, 1)
        GameTooltip:Show()
    end)
    btn:SetScript("OnLeave", function() GameTooltip:Hide() end)

    UpdatePos(); if TwinGearDB and TwinGearDB.hideMinimap then btn:Hide() else btn:Show() end
end

local mmInit = CreateFrame("Frame")
mmInit:RegisterEvent("PLAYER_ENTERING_WORLD")
mmInit:SetScript("OnEvent", function() TG:InitMinimap() end)

function TG:GetSecondaryProfsString()
    local _, _, arch, fish, cook, aid = GetProfessions()
    local list = {}
    for _, idx in ipairs({cook, fish, arch, aid}) do
        if idx then
            local n, _, r, m = GetProfessionInfo(idx)
            if n then
                local sCol = (r >= 600) and "|cff00ff00" or "|cffffd100"
                table.insert(list, string.format("|cffe6cc80%s:|r %s%d/%d|r", n, sCol, r, m))
            end
        end
    end
    return #list > 0 and table.concat(list, "  |  ") or nil
end

function TG:BuildPage4(f)
    if f.Page4 then return end
    local p4 = CreateFrame("Frame", nil, f); p4:SetAllPoints(); p4:Hide()
    f.Page4 = p4

    local function AddGoldLine(yOff)
        local ln = p4:CreateTexture(nil, "OVERLAY")
        ln:SetTexture(0.82, 0.65, 0.28, 0.35)
        ln:SetSize(684, 1)
        ln:SetPoint("TOPLEFT", p4, "TOPLEFT", 28, yOff)
        return ln
    end

    p4.Title = p4:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    p4.Title:SetPoint("TOPLEFT", 28, -46); p4.Title:SetWidth(684); p4.Title:SetJustifyH("LEFT")
    AddGoldLine(-62)

    p4.Curr = p4:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    p4.Curr:SetPoint("TOPLEFT", 28, -68); p4.Curr:SetWidth(684); p4.Curr:SetJustifyH("LEFT"); p4.Curr:SetSpacing(5)

    p4.WBTitle = p4:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    p4.WBTitle:SetPoint("TOPLEFT", 28, -108); p4.WBTitle:SetWidth(684); p4.WBTitle:SetJustifyH("LEFT")
    p4.WBTitle:SetText("|cffffd100Weekly World Bosses & Bonus Rolls|r")
    AddGoldLine(-124)

    p4.WBHeader = p4:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    p4.WBHeader:SetPoint("TOPLEFT", 28, -130); p4.WBHeader:SetWidth(684); p4.WBHeader:SetJustifyH("LEFT"); p4.WBHeader:SetSpacing(4)

    p4.AltTitle = p4:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    p4.AltTitle:SetPoint("TOPLEFT", 28, -158); p4.AltTitle:SetWidth(684); p4.AltTitle:SetJustifyH("LEFT")
    p4.AltTitle:SetText("|cffffd100Account Characters (Sorted by iLvl)|r")
    AddGoldLine(-174)

    -- Zlate zahlavi sloupcu pro alty (1:1 styl jako Group Scan)
    local altCols = {
        { "Character / Spec", "LEFT", 28, 210 },
        { "Item Level", "LEFT", 246, 70 },
        { "Bosses / Seals", "LEFT", 322, 115 },
        { "Raid Progress", "LEFT", 442, 95 },
        { "Professions & Daily CDs", "RIGHT", -28, 195 },
    }
    for _, col in ipairs(altCols) do
        local fs = p4:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        if col[2] == "LEFT" then
            fs:SetPoint("TOPLEFT", p4, "TOPLEFT", col[3], -178)
        else
            fs:SetPoint("TOPRIGHT", p4, "TOPRIGHT", col[3], -178)
        end
        fs:SetWidth(col[4]); fs:SetJustifyH(col[2])
        fs:SetText("|cffffd100" .. col[1] .. "|r")
    end
    AddGoldLine(-193)

    AddGoldLine(-378)
    local aScroll = CreateFrame("ScrollFrame", nil, p4)
    aScroll:SetSize(684, 174); aScroll:SetPoint("TOPLEFT", 28, -198); aScroll:EnableMouseWheel(true)
    if aScroll.SetClipsChildren then aScroll:SetClipsChildren(true) end
    local aChild = CreateFrame("Frame", nil, aScroll); aChild:SetSize(684, 1100)
    aScroll:SetScrollChild(aChild)
    p4.AltRows = {}
    for i = 1, 50 do
        local row = CreateFrame("Frame", nil, aChild)
        row:SetSize(684, 20)
        row:SetPoint("TOPLEFT", aChild, "TOPLEFT", 0, -((i - 1) * 21))
        row:EnableMouse(true)
        local hBar = row:CreateTexture(nil, "OVERLAY")
        hBar:SetTexture(1.0, 0.82, 0.25, 0.80)
        hBar:SetSize(684, 1)
        hBar:SetPoint("BOTTOMLEFT", row, "BOTTOMLEFT", 0, 0)
        hBar:Hide()
        row:SetScript("OnEnter", function() hBar:Hide() end)
        row:SetScript("OnLeave", function() hBar:Hide() end)

        row.c1 = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); row.c1:SetPoint("LEFT", 0, 0); row.c1:SetWidth(210); row.c1:SetJustifyH("LEFT")
        row.c2 = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); row.c2:SetPoint("LEFT", 218, 0); row.c2:SetWidth(70); row.c2:SetJustifyH("LEFT")
        row.c3 = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); row.c3:SetPoint("LEFT", 294, 0); row.c3:SetWidth(115); row.c3:SetJustifyH("LEFT")
        row.c4 = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); row.c4:SetPoint("LEFT", 414, 0); row.c4:SetWidth(95); row.c4:SetJustifyH("LEFT")
        row.c5 = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); row.c5:SetPoint("RIGHT", 0, 0); row.c5:SetWidth(195); row.c5:SetJustifyH("RIGHT")
        p4.AltRows[i] = row
    end
    p4.AltChild = aChild
    aScroll:SetScript("OnMouseWheel", function(self, delta)
        local maxS = math.max(0, (p4.AltContentHeight or 174) - 174)
        self:SetVerticalScroll(math.max(0, math.min(maxS, self:GetVerticalScroll() - (delta * 30))))
    end)

    local h4 = p4:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    h4:SetPoint("BOTTOMLEFT", p4, "BOTTOMLEFT", 28, 55)
    h4:SetText("|cff888888Supports up to 50 account alts (Scroll with mouse wheel)|r")
    p4.ResetText = p4:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    p4.ResetText:SetPoint("RIGHT", p4, "BOTTOMRIGHT", -112, 65)
    p4.ResetText:SetText("")

    local confirmDlg = CreateFrame("Frame", nil, f)
    f.ConfirmDlg = confirmDlg
    confirmDlg:SetSize(340, 114)
    confirmDlg:SetPoint("CENTER", f, "CENTER", 0, 0)
    confirmDlg:SetFrameStrata("FULLSCREEN_DIALOG")
    confirmDlg:SetBackdrop({
        bgFile = "Interface\\ChatFrame\\ChatFrameBackground",
        edgeFile = "Interface\\ChatFrame\\ChatFrameBackground",
        tile = false,
        edgeSize = 1,
        insets = { left = 1, right = 1, top = 1, bottom = 1 },
    })
    confirmDlg:SetBackdropColor(0.06, 0.07, 0.11, 0.98)
    confirmDlg:SetBackdropBorderColor(0.82, 0.65, 0.28, 0.95)
    local texPath = "Interface\\AddOns\\TwinGear\\Textures\\TG_ModernCorner"
    local t1 = confirmDlg:CreateTexture(nil, "OVERLAY", nil, 4); t1:SetTexture(texPath); t1:SetTexCoord(0, 1, 0, 1); t1:SetSize(28, 28); t1:SetPoint("TOPLEFT", -3, 3); t1:SetVertexColor(1, 0.85, 0.45, 1)
    local t2 = confirmDlg:CreateTexture(nil, "OVERLAY", nil, 4); t2:SetTexture(texPath); t2:SetTexCoord(1, 0, 0, 1); t2:SetSize(28, 28); t2:SetPoint("TOPRIGHT", 3, 3); t2:SetVertexColor(1, 0.85, 0.45, 1)
    local t3 = confirmDlg:CreateTexture(nil, "OVERLAY", nil, 4); t3:SetTexture(texPath); t3:SetTexCoord(0, 1, 1, 0); t3:SetSize(28, 28); t3:SetPoint("BOTTOMLEFT", -3, -3); t3:SetVertexColor(1, 0.85, 0.45, 1)
    local t4 = confirmDlg:CreateTexture(nil, "OVERLAY", nil, 4); t4:SetTexture(texPath); t4:SetTexCoord(1, 0, 1, 0); t4:SetSize(28, 28); t4:SetPoint("BOTTOMRIGHT", 3, -3); t4:SetVertexColor(1, 0.85, 0.45, 1)
    confirmDlg:EnableMouse(true)
    confirmDlg:SetMovable(true)
    confirmDlg:SetClampedToScreen(true)
    confirmDlg:RegisterForDrag("LeftButton")
    confirmDlg:SetScript("OnDragStart", confirmDlg.StartMoving)
    confirmDlg:SetScript("OnDragStop", confirmDlg.StopMovingOrSizing)
    confirmDlg:Hide()
    local cTxt = confirmDlg:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    cTxt:SetPoint("TOP", 0, -18)
    cTxt:SetWidth(295)
    cTxt:SetText("Are you sure you want to clear all saved account alts in |cffffd100Twin|r|cff00ff00Gear|r?")
    local yesBtn = CreateFrame("Button", nil, confirmDlg, "UIPanelButtonTemplate")
    yesBtn:SetSize(96, 22); yesBtn:SetPoint("BOTTOMRIGHT", confirmDlg, "BOTTOM", -8, 14); yesBtn:SetText(YES)
    yesBtn:SetScript("OnClick", function()
        confirmDlg:Hide()
        if SlashCmdList["TGCLEARALTS"] then SlashCmdList["TGCLEARALTS"]() end
    end)
    local noBtn = CreateFrame("Button", nil, confirmDlg, "UIPanelButtonTemplate")
    noBtn:SetSize(96, 22); noBtn:SetPoint("BOTTOMLEFT", confirmDlg, "BOTTOM", 8, 14); noBtn:SetText(NO)
    noBtn:SetScript("OnClick", function() confirmDlg:Hide() end)
    local clrAlts = CreateFrame("Button", nil, p4, "UIPanelButtonTemplate")
    clrAlts:SetSize(76, 22)
    clrAlts:SetPoint("BOTTOMRIGHT", p4, "BOTTOMRIGHT", -28, 54)
    clrAlts.SetPoint = function() end
    clrAlts.ClearAllPoints = function() end
    clrAlts:SetNormalFontObject("GameFontNormalSmall")
    clrAlts:SetText("Clear Alts")
    local cFs = clrAlts:GetFontString()
    if cFs then cFs:SetFontObject("GameFontNormalSmall"); cFs:ClearAllPoints(); cFs:SetPoint("CENTER", 0, 0) end
    clrAlts:SetScript("OnClick", function() confirmDlg:Show() end)
end

local function GetWeeklyResetText()
    local secToDaily = GetQuestResetTime and GetQuestResetTime() or 0
    if secToDaily <= 0 then return "" end
    local now = time()
    local resetTs = now + secToDaily
    local wday = tonumber(date("%w", resetTs)) or 3
    local daysUntilWed = (3 - wday + 7) % 7
    local totalSec = secToDaily + (daysUntilWed * 86400)
    local d = math.floor(totalSec / 86400)
    local h = math.floor((totalSec % 86400) / 3600)
    local m = math.floor((totalSec % 3600) / 60)
    return string.format("|cff888888Weekly Reset:|r |cffffd100%dd %dh %dm|r", d, h, m)
end

function TG:RefreshPage4()
    if TG.Frame and TG.Frame.Page4 and TG.Frame.Page4.ResetText then
        TG.Frame.Page4.ResetText:SetText(GetWeeklyResetText())
    end
    if TG.CurrentData and TG.CurrentData.isSelf and TG.SaveCurrentAlt then TG:SaveCurrentAlt(TG.CurrentData) end
    local f = TG.Frame; if not f then return end
    TG:BuildPage4(f)
    if TG.CurrentData and TG.CurrentData.isSelf and TG.SaveCurrentAlt then TG:SaveCurrentAlt(TG.CurrentData) end
    local p4 = f.Page4
    p4.Title:SetText("|cffffd100Currencies & Secondary Professions|r")
    local cParts = {}
    for _, item in ipairs(TG.GetMyCurrencies and TG:GetMyCurrencies() or {}) do
        local name, col, extraVal = item.label, "|cffaaaaaa", ""
        if item.id == 777 then name = "Timeless"; col = "|cff00e676"
        elseif item.id == 396 then
            name = "Valor"; col = "|cffffd100"
            local wkCur = (item.wk and item.wk > 1000) and math.floor(item.wk / 100) or (item.wk or 0)
            local wkCap = (item.wkMax and item.wkMax > 1000) and math.floor(item.wkMax / 100) or ((item.wkMax and item.wkMax > 0) and item.wkMax or 1000)
            local isCapped = (wkCap > 0 and wkCur >= wkCap)
            extraVal = isCapped and string.format(" |cffff4444(%d/%d FULL)|r", wkCur, wkCap) or string.format(" |cff999999(%d/%d)|r", wkCur, wkCap)
        elseif item.id == 395 then name = "Justice"; col = "|cff33aaff"
        elseif item.id == 776 then name = "Seals"; col = "|cffa335ee"
        elseif item.id == 738 then
            name = "Charms"; col = "|cff00ccff"
            if (UnitLevel("player") or 0) >= 90 and not (IsQuestFlaggedCompleted(33133) or IsQuestFlaggedCompleted(33134)) then extraVal = (item.amount >= 50) and " |cff00ff00(50+ OK)|r" or string.format(" |cffffaa00(%d/50)|r", item.amount) end
        end
        table.insert(cParts, col .. name .. ":|r |cffffffff" .. item.amount .. "|r" .. extraVal)
    end
    -- Pridani Mogu Rune of Fate (752) a Elder Charm (697), pokud je postava ma
    if GetCurrencyInfo then
        local _, moguCur = GetCurrencyInfo(752)
        if moguCur and moguCur > 0 then
            table.insert(cParts, "|cffcc66ffMogu Rune:|r |cffffffff" .. tostring(moguCur) .. "|r")
        end
        local _, elderCur = GetCurrencyInfo(697)
        if elderCur and elderCur > 0 then
            table.insert(cParts, "|cffffcc00Elder:|r |cffffffff" .. tostring(elderCur) .. "|r")
        end
        local _, bloodyCur = GetCurrencyInfo(789)
        if bloodyCur and bloodyCur > 0 then
            table.insert(cParts, "|cffff4444Bloody Coin:|r |cffffffff" .. tostring(bloodyCur) .. "|r")
        end
    end
    -- Pridani PvP men (Honor + Conquest s tydennim capem) pro kompletni prehled
    if GetCurrencyInfo then
        local _, honCur = GetCurrencyInfo(392)
        local _, conqCur, _, conqWk, conqMax = GetCurrencyInfo(390)
        if honCur ~= nil then
            table.insert(cParts, "|cff66d9ffHonor:|r |cffffffff" .. tostring(honCur) .. "|r")
        end
        if conqCur ~= nil then
            if (UnitLevel("player") or 90) >= 90 then
                local cWk = (conqWk and conqWk > 10000) and math.floor(conqWk / 100) or (conqWk or 0)
                local cMx = (conqMax and conqMax > 10000) and math.floor(conqMax / 100) or ((conqMax and conqMax >= 1800) and conqMax or 2200)
                table.insert(cParts, string.format("|cffffae42Conquest:|r |cffffffff%d|r |cff999999(%d/%d)|r", conqCur, cWk, cMx))
            else
                table.insert(cParts, string.format("|cffffae42Conquest:|r |cffffffff%d|r", conqCur))
            end
        end
    end
    local secP = TG:GetSecondaryProfsString()
    if secP and secP ~= "" and secP ~= "None" then
        local cleanSec = secP:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
        local sCols = { ["Cooking"] = "|cffffae42", ["Fishing"] = "|cff33aaff", ["Archaeology"] = "|cffa335ee", ["First Aid"] = "|cff00e676" }
        local sParts = {}
        for n, c, m in string.gmatch(cleanSec, "([A-Za-z ]+):%s*(%d+)/(%d+)") do
            n = strtrim(n)
            local nCol = sCols[n] or "|cffffd100"
            local vCol = (tonumber(c) == tonumber(m) and tonumber(m) >= 600) and "|cff00ff00" or "|cffffffff"
            table.insert(sParts, string.format("%s%s:|r %s%s|r|cff888888/%s|r", nCol, n, vCol, c, m))
        end
        secP = table.concat(sParts, " |cff555555•|r ")
    end
    p4.Curr:SetText(table.concat(cParts, " |cff555555•|r ") .. (secP and ("\n|cffffd100Secondary Profs:|r  " .. secP) or ""))

    local wbParts = {}
    for _, w in ipairs(TG.GetMyWorldBosses and TG:GetMyWorldBosses() or {}) do
        table.insert(wbParts, "|cffcccccc" .. w.name .. ":|r " .. (w.killed and "|cffff4444Killed|r" or "|cff00ff00Open|r"))
    end
    if #wbParts > 0 then
        local sealOk, _, cloakOk = false, false, false
        if TG.GetWeeklyExtras then sealOk, _, cloakOk = TG:GetWeeklyExtras() end
        local wbLine = table.concat(wbParts, " |cff555555•|r ")
        wbLine = wbLine:gsub("Sha of Anger", "Sha")
        if not cloakOk then
            wbLine = string.gsub(wbLine, "(|cffccccccOrdos:|r )|c%x%x%x%x%x%x%x%x[^|]+|r", "%1|cff777777No Cloak|r")
        end
        p4.WBHeader:SetText(wbLine .. string.format(" |cff555555•|r |cffccccccRoll:|r %s", sealOk and "|cff00ff00Done|r" or "|cffffaa00Open|r"))
    end

    local altList = {}
    for _, a in pairs((TwinGearDB and TwinGearDB.alts) or {}) do table.insert(altList, a) end
    table.sort(altList, function(x, y) return (x.ilvl or 0) > (y.ilvl or 0) end)

    local pMap = { Engineering="Eng", Tailoring="Tailor", Inscription="Insc", Leatherworking="LW", Blacksmithing="BS", Jewelcrafting="JC", Enchanting="Ench", Alchemy="Alch", Herbalism="Herb", Mining="Mine", Skinning="Skin" }
    for i = 1, 50 do
        local row = p4.AltRows[i]
        local a = altList[i]
        if row and a then
            row:Show()
            local tok = a.classToken or string.upper(string.match(a.spec or "", "(%S+)$") or "WARRIOR")
            if tok == "KNIGHT" then tok = "DEATHKNIGHT" end
            local cc = (RAID_CLASS_COLORS and rawget(RAID_CLASS_COLORS, tok)) or { r = 1, g = 0.82, b = 0 }
            local ilvl = a.ilvl or 0
            local iCol = TG.GetIlvlColor(ilvl)
            local shortSpec = string.match(a.spec or "", "^(%S+)") or (a.spec or "")

            row.c1:SetText(string.format("|cff888888%d.|r |cff%02x%02x%02x%s|r |cff999999(%s, %d)|r", i, cc.r*255, cc.g*255, cc.b*255, a.name or "?", shortSpec, a.level or 90))
            row.c2:SetText(iCol .. tostring(ilvl) .. "|r |cffffffffiLvl|r")

            local wbs = 0; for _, w in ipairs(a.wb or {}) do if w.killed then wbs = wbs + 1 end end
            local sealTxt = ""
            if a.seals ~= nil then
                local sCol = a.seals > 0 and "|cffa335ee" or "|cffff4444"
                sealTxt = string.format(" |cff555555•|r %s%d Seals|r", sCol, a.seals)
            end
            row.c3:SetText(string.format("WB: %s%d/6|r%s", (wbs >= 6) and "|cffff4444" or "|cff00ff00", wbs, sealTxt))

            local rStr = a.raid or "SoO 0/14"
            local rDisp = "|cff33aaff" .. rStr .. "|r"
            if rStr == "SoO 0/14" or rStr == "Lvl <90" then
                rDisp = "|cff888888" .. rStr .. "|r"
            elseif string.find(rStr, " HC", 1, true) then
                rDisp = "|cff33aaff" .. string.gsub(rStr, " HC$", "|r |cffff8000HC|r")
            elseif string.find(rStr, " Flex", 1, true) then
                rDisp = "|cff33aaff" .. string.gsub(rStr, " Flex$", "|r |cff0099ffFlex|r")
            elseif string.find(rStr, " LFR", 1, true) then
                rDisp = "|cff33aaff" .. string.gsub(rStr, " LFR$", "|r |cff1eff00LFR|r")
            elseif string.match(rStr, "^SoO %d+/14$") then
                rDisp = "|cff33aaff" .. rStr .. "|r |cffa335eeN|r"
            end
            row.c4:SetText(rDisp)

            local pr = {}
            for _, x in ipairs(a.profs or {}) do
                local sk = string.match(x.skill or "", "^(%d+)") or x.skill
                table.insert(pr, "|cffcccccc" .. (pMap[x.name] or string.sub(x.name, 1, 4)) .. "|r |cffffd100" .. sk .. "|r")
            end
            local cdStr = (a.cds and #a.cds > 0) and (" |cff00ff00[" .. table.concat(a.cds, ", ") .. "]|r") or ""
            row.c5:SetText((#pr > 0 and table.concat(pr, ", ") or "|cff777777No Profs|r") .. cdStr)
            BindRichTooltip(row, "ANCHOR_RIGHT")
            row.richTipTitle = string.format("|cff%02x%02x%02x%s|r (%s iLvl)", cc.r*255, cc.g*255, cc.b*255, a.name or "?", tostring(ilvl))
            local altTip = {
                { "Specialization:", "|cffffffff" .. tostring(a.spec or "Unknown") .. "|r" },
                { "Warforged Seals:", string.format("|cffa335ee%d|r", a.seals or 0) },
                { "Raid Lockout:", rDisp },
                "|cffffd100Weekly World Bosses:|r",
            }
            for _, w in ipairs(a.wb or {}) do
                table.insert(altTip, { "  " .. (w.name or "Boss") .. ":", w.killed and "|cffff4444Defeated|r" or "|cff00ff00Available|r" })
            end
            if a.cds and #a.cds > 0 then
                table.insert(altTip, { "Ready Daily CDs:", "|cff00ff00" .. table.concat(a.cds, ", ") .. "|r" })
            end
            row.richTipLines = altTip
        elseif row then
            row:Hide()
        end
    end
    p4.AltContentHeight = math.max(212, #altList * 21 + 10)
    if p4.AltChild then p4.AltChild:SetHeight(p4.AltContentHeight) end
end

local uiInitHook = CreateFrame("Frame")
uiInitHook:RegisterEvent("PLAYER_ENTERING_WORLD")
uiInitHook:SetScript("OnEvent", function()
    if PaperDollFrame and not PaperDollFrame.tgCharBtn then
        local b = CreateFrame("Button", nil, PaperDollFrame)
        b:SetSize(66, 18); b:SetPoint("TOPRIGHT", CharacterFrame, "TOPRIGHT", -34, -4)
        b:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8", edgeFile = "Interface\\Buttons\\WHITE8x8", edgeSize = 1 })
        b:SetBackdropColor(0.06, 0.06, 0.08, 0.94); b:SetBackdropBorderColor(0.80, 0.65, 0.22, 0.95)
        local fs = b:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall"); fs:SetPoint("CENTER"); fs:SetText("|cffffd100Twin|r|cff00ff00Gear|r")
        b:SetScript("OnClick", function() if TG.Frame and TG.Frame:IsShown() then TG.Frame:Hide() else TG.InspectUnit = "player"; if TG.ScanUnit then TG:ScanUnit("player", true) end; if TG.Frame then TG.Frame:Show(); TG:SwitchTab(1) end end end)
        PaperDollFrame.tgCharBtn = b
    end
end)

local modelSyncFrame = CreateFrame("Frame")
modelSyncFrame:RegisterEvent("UNIT_MODEL_CHANGED")
modelSyncFrame:RegisterEvent("UPDATE_SHAPESHIFT_FORM")
modelSyncFrame:SetScript("OnEvent", function(_, _, unit)
    if (not unit or unit == "player") and TG.Frame and TG.Frame:IsShown() and TG.CurrentData and TG.CurrentData.isSelf then
        TG:RefreshModel()
        if TG.After then TG:After(0.15, function() if TG.Frame and TG.Frame:IsShown() then TG:RefreshModel() end end) end
    end
end)

function TG:ApplyUnitModel(m, u)
    if not m or not u or not UnitExists(u) then return end
    m:ClearModel()
    m:SetUnit(u)
    if m.RefreshUnit then m:RefreshUnit() end
    m:SetPosition(-0.28, 0, 0)
end

function TG:RefreshModel()
    if TG.Frame and TG.Frame.Model then
        TG.Frame.Model.lastGUID = nil
        TG:ApplyUnitModel(TG.Frame.Model, (TG.CurrentData and TG.CurrentData.unit) or "player")
    end
end
