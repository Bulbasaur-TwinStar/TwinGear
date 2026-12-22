-- TwinGear 2.5.1 - Symmetrical 880x510 Modern UI Engine
local _, TG = ...
if not TG then return end

function TG.GetIlvlColor(ilvl)
    ilvl = tonumber(ilvl) or 0
    if ilvl >= 566 then return "|cffff8000"
    elseif ilvl >= 522 then return "|cffa335ee"
    elseif ilvl >= 463 then return "|cff0070dd"
    elseif ilvl >= 410 then return "|cff1eff00"
    else return "|cff9d9d9d" end
end

local function ShortName(name)
    return name and string.match(name, "^([^-]+)") or name
end

function TG:ApplyUnitModel(m, u)
    if not m or not u or not UnitExists(u) then return end
    if not m.__tgInteractive then
        m.__tgInteractive = true
        m:EnableMouse(true)
        m:EnableMouseWheel(true)
        m.__facing = 0
        m.__zoom = 1.12
        local function RotUpdate(self)
            if not self.__rotating or not IsMouseButtonDown("LeftButton") then
                self.__rotating = false
                self:SetScript("OnUpdate", nil)
                return
            end
            local x = GetCursorPosition()
            self.__facing = (self.__facing or 0) + ((x - (self.__prevX or x)) * 0.015)
            self.__prevX = x
            self:SetFacing(self.__facing)
        end
        m:SetScript("OnMouseDown", function(self, btn)
            if btn == "LeftButton" then
                self.__rotating = true
                self.__prevX = GetCursorPosition()
                self:SetScript("OnUpdate", RotUpdate)
            end
        end)
        m:SetScript("OnMouseUp", function(self, btn)
            if btn == "LeftButton" then
                self.__rotating = false
                self:SetScript("OnUpdate", nil)
            end
        end)
        m:SetScript("OnHide", function(self)
            self.__rotating = false
            self:SetScript("OnUpdate", nil)
        end)
        m:SetScript("OnMouseWheel", function(self, delta)
            self.__zoom = math.max(0.65, math.min(2.20, (self.__zoom or 1.38) - (delta * 0.08)))
            if self.SetCamDistanceScale then self:SetCamDistanceScale(self.__zoom) end
        end)
    end

    m:ClearModel()
    m:SetUnit(u)
    if m.RefreshUnit then m:RefreshUnit() end
    m.__facing = 0
    m.__zoom = 1.38
    if m.SetCamDistanceScale then m:SetCamDistanceScale(1.38) end
    m:SetFacing(0)
end

function TG:RefreshModel()
    local u = (TG.CurrentData and TG.CurrentData.unit) or "player"
    local function DoRefresh()
        if TG.Frame and TG.Frame.Model and TG.Frame.Model:IsVisible() then
            TG.Frame.Model.lastGUID = nil
            TG:ApplyUnitModel(TG.Frame.Model, u)
        end
        if TG.Frame and TG.Frame.Page5 and TG.Frame.Page5.Model and TG.Frame.Page5.Model:IsVisible() then
            TG:ApplyUnitModel(TG.Frame.Page5.Model, u)
        end
    end
    DoRefresh()
    if TG.After then TG:After(0.12, DoRefresh) end
end

local formWatcher = CreateFrame("Frame")
formWatcher:RegisterEvent("UPDATE_SHAPESHIFT_FORM")
formWatcher:RegisterEvent("UNIT_MODEL_CHANGED")
formWatcher:SetScript("OnEvent", function(_, event, unit)
    if event == "UPDATE_SHAPESHIFT_FORM" or unit == "player" or unit == "target" then
        TG:RefreshModel()
    end
end)

function TG:ToggleHistoryMenu(anchor)
    local f = TG.Frame
    if not f.HistMenu then
        local hm = TG:CreateBox(f, 232, 260, 0.98)
        hm:SetPoint("TOPLEFT", anchor, "BOTTOMLEFT", 0, -4)
        hm:SetFrameStrata("MEDIUM")
    hm:SetToplevel(true)
    f:SetToplevel(true)
        hm:SetBackdropBorderColor(0.82, 0.65, 0.28, 0.95)
        TG:AddCorners(hm, 24, 3); hm:Hide()

        local title = hm:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        title:SetPoint("TOPLEFT", 12, -10); title:SetText("|cffffd100Recent Scans (Last 12)|r")
        hm.Rows = {}
        for i = 1, 12 do
            local r = CreateFrame("Button", nil, hm)
            r:SetSize(208, 16); r:SetPoint("TOPLEFT", 12, -12 - (i * 17))
            r.L = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall"); r.L:SetPoint("LEFT"); r.L:SetWordWrap(false)
            r.R = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); r.R:SetPoint("RIGHT")
            r:SetScript("OnClick", function(self)
                if self.targetName and TG.Cache[self.targetName] then hm:Hide(); TG:UpdateUI(TG.Cache[self.targetName]) end
            end)
            table.insert(hm.Rows, r)
        end
        local clrHist = TG:CreateBtn(hm, "Clear History", 208, 20)
        clrHist:SetPoint("BOTTOM", hm, "BOTTOM", 0, 10)
        clrHist:SetScript("OnClick", function()
            wipe(TG.History); if TwinGearDB then TwinGearDB.history = {} end
            for i = 1, 12 do hm.Rows[i].targetName = nil; hm.Rows[i]:Hide() end
            hm:Hide(); DEFAULT_CHAT_FRAME:AddMessage("|cffffd100Twin|r|cff00ff00Gear|r: Scan history cleared.")
        end)
        f.HistMenu = hm
    end
    if f.HistMenu:IsShown() then f.HistMenu:Hide(); return end
    for i = 1, 12 do
        local row = f.HistMenu.Rows[i]; local name = TG.History and TG.History[i]; local c = name and TG.Cache[name]
        if c then
            local cc = RAID_CLASS_COLORS[c.class] or { r = 1, g = 1, b = 1 }
            local hex = string.format("|cff%02x%02x%02x", cc.r * 255, cc.g * 255, cc.b * 255)
            row.targetName = name; row.L:SetText(hex .. ShortName(name) .. "|r")
            row.R:SetText("|cff00ff00" .. (c.ilvl or 0) .. "|r |cffaaaaaa" .. (c.spec or "") .. "|r"); row:Show()
        else row.targetName = nil; row:Hide() end
    end
    f.HistMenu:Show()
end

function TG:InitUI()
    if TG.Frame then return TG.Frame end
    local f = CreateFrame("Frame", "TwinGearFrame", UIParent)
    f:SetSize(880, 510); f:SetPoint("CENTER"); f:SetFrameStrata("MEDIUM")
    f:SetMovable(true); f:SetToplevel(true); f:SetClampedToScreen(true); f:SetUserPlaced(false)
    f:EnableMouse(true); f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", nil); f:SetScript("OnDragStop", nil); f:Hide()
    -- UISpecialFrames disabled so mini-bar stays visible

    f:SetBackdrop({ bgFile = TG.FLAT, edgeFile = TG.FLAT, tile = false, edgeSize = 1, insets = { left = 1, right = 1, top = 1, bottom = 1 } })
    f:SetBackdropColor(0.05, 0.06, 0.10, 0.97); f:SetBackdropBorderColor(0.82, 0.65, 0.28, 0.95)
    TG:AddCorners(f, 54, 4); TG.Frame = f

    local linkBtn = TG:CreateBtn(f, TG:L("BTN_LINK"), 48, 22); linkBtn:SetPoint("TOPLEFT", 16, -13)
    linkBtn:SetScript("OnClick", function()
        if not TG.CurrentData then return end
        local d = TG.CurrentData
        local eb = ChatEdit_ChooseBoxForSend and ChatEdit_ChooseBoxForSend() or DEFAULT_CHAT_FRAME.editBox
        if eb then ChatEdit_ActivateChat(eb); eb:SetText(string.format("[TwinGear] %s - %d iLvl (%s %s)", d.name, d.ilvl, d.spec, d.class or "")) end
    end)

    local scanBtn = TG:CreateBtn(f, TG:L("BTN_RESCAN"), 60, 22); scanBtn:SetPoint("LEFT", linkBtn, "RIGHT", 5, 0)
    scanBtn:SetScript("OnClick", function()
        if UnitExists("target") and UnitIsPlayer("target") then
            TG.InspectUnit = "target"
            TG:RequestInspect("target", true, true)
            if f.Page5 and f.Page5:IsShown() and TG.RefreshPage5 then TG:RefreshPage5("target") end
        else
            TG.InspectUnit = "player"
            TG:ScanUnit("player", true)
            if f.Page5 and f.Page5:IsShown() and TG.RefreshPage5 then TG:RefreshPage5("player") end
        end
    end)

    local close = TG:CreateBtn(f, "X", 24, 22); close:SetPoint("TOPRIGHT", -16, -13)
    close:SetScript("OnClick", function(self) f:StopMovingOrSizing(); if TG.SetMiniMode then TG.SetMiniMode(true) end end)

    local histBtn = TG:CreateBtn(f, TG:L("BTN_HISTORY"), 58, 22); histBtn:SetPoint("RIGHT", close, "LEFT", -6, 0)
    histBtn:SetScript("OnClick", function(self) TG:ToggleHistoryMenu(self) end)
    f.HistBtn = histBtn

    local bookBtn = TG:CreateBtn(f, "Guides & Tools", 136, 22)
    bookBtn:SetPoint("RIGHT", histBtn, "LEFT", -6, 0)
    bookBtn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOMRIGHT")
        GameTooltip:ClearLines()
        GameTooltip:AddLine("Guides & Tools — Guides & Raid Utilities", 1, 0.82, 0)
        GameTooltip:AddDoubleLine("Included Modules:", "How to Play (PvE) & More", 1, 1, 1, 0, 0.8, 1)
        GameTooltip:AddLine("Opens the Guides & Tools hub containing the complete 34-spec PvE Class & BiS Atlas and upcoming raid utilities.", 0.8, 0.8, 0.8, true)
        GameTooltip:AddLine("Left-Click to open Guides & Tools", 0, 1, 0)
        GameTooltip:Show()
    end)
    bookBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
    bookBtn:SetScript("OnClick", function()
        if TG.ToggleBookHub then
            TG:ToggleBookHub()
        elseif TG.OpenTwinStarBook then
            local d = TG.CurrentData
            TG:OpenTwinStarBook(d and (d.classToken or d.class) or select(2, UnitClass("player")), d and d.spec or nil)
        end
    end)
    f.BookBtn = bookBtn

    f.Title = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    f.Title:SetPoint("TOP", f, "TOP", 0, -9); f.Title:SetWidth(540); f.Title:SetJustifyH("CENTER")
    f.Sub = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall"); f.Sub:SetPoint("TOP", f.Title, "BOTTOM", 0, -2); f.Sub:SetJustifyH("CENTER")

    local function GetTopCenterScreen()
        local cx = f:GetCenter()
        local top = f:GetTop()
        local fs = f:GetScale() or 1
        if cx and top then
            return cx * fs, top * fs
        end
        return nil, nil
    end
    local function ApplyTopCenterScreen(tx, ty)
        local fs = f:GetScale() or 1
        f:ClearAllPoints()
        f:SetPoint("TOP", UIParent, "BOTTOMLEFT", tx / fs, ty / fs)
    end
    local function SavePos()
        TwinGearDB = TwinGearDB or {}
        local tx, ty = GetTopCenterScreen()
        if tx and ty then
            if f.__isMini then
                TwinGearDB.miniPos = { "TOP", "BOTTOMLEFT", tx, ty }
            else
                TwinGearDB.fullPos = { "TOP", "BOTTOMLEFT", tx, ty }
            end
        end
    end
    f:EnableKeyboard(true)
    f:SetScript("OnKeyDown", function(self, key)
        if key == "ESCAPE" and not self.__isMini then
            if self.SetPropagateKeyboardInput then self:SetPropagateKeyboardInput(false) end
            if TG.SetMiniMode then TG.SetMiniMode(true) end
        else
            if self.SetPropagateKeyboardInput then self:SetPropagateKeyboardInput(true) end
        end
    end)
    local function SetMiniMode(mini)
        TwinGearDB = TwinGearDB or {}
        if f:IsShown() and f.__isMini ~= nil and f.__isMini ~= mini then
            SavePos()
        end
        local curTx, curTy = GetTopCenterScreen()
        f.__isMini = mini
        TwinGearDB.isMini = mini
        for _, ch in ipairs({ f:GetChildren() }) do
            if ch ~= f.__topBar and not ch.__isMiniKeep then
                if mini then ch:Hide() else ch:Show() end
            end
        end
        if mini then
            f:SetScale(1.0)
            f:SetSize(200, 20)
            f:SetBackdropColor(0.05, 0.06, 0.10, 0.98)
            f:SetBackdropBorderColor(0.88, 0.70, 0.28, 1.0)
            if f.Sub then f.Sub:Hide() end
            f.Title:ClearAllPoints(); f.Title:SetPoint("CENTER", f, "CENTER", 0, 0); f.Title:SetWidth(188); f.Title:SetFontObject("GameFontNormalSmall")
            if f.__miniTitle then f.Title:SetText(f.__miniTitle) end
            if f.__topLine then f.__topLine:Hide() end
            if f.__topBar then f.__topBar:ClearAllPoints(); f.__topBar:SetAllPoints(f) end
            for _, c in ipairs(f.__corners or {}) do c:Hide() end
            if f.__botLine then f.__botLine:Hide() end
            local mp = TwinGearDB.miniPos or TwinGearDB.pos
            local tx = (mp and mp[3]) or curTx
            local ty = (mp and mp[4]) or curTy
            if tx and ty then ApplyTopCenterScreen(tx, ty) end
        else
            if (TwinGearDB.scale or 1) < 0.65 then TwinGearDB.scale = 1.0 end
            f:SetScale(TwinGearDB.scale or 1.0)
            f:SetSize(880, 510)
            if f.__topLine then f.__topLine:Show() end
            if f.__topBar then f.__topBar:ClearAllPoints(); f.__topBar:SetPoint("TOPLEFT", f, "TOPLEFT", 132, -4); f.__topBar:SetPoint("TOPRIGHT", f, "TOPRIGHT", -178, -4); f.__topBar:SetHeight(36) end
            for _, c in ipairs(f.__corners or {}) do c:Show() end
            if f.__botLine then f.__botLine:Show() end
            f.Title:ClearAllPoints(); f.Title:SetPoint("TOP", f, "TOP", 0, -9); f.Title:SetWidth(540); f.Title:SetFontObject("GameFontNormal")
            if f.__fullTitle then f.Title:SetText(f.__fullTitle) end
            f.Sub:ClearAllPoints(); f.Sub:SetPoint("TOP", f.Title, "BOTTOM", 0, -2); f.Sub:SetWidth(540); f.Sub:Show()
            TG:SwitchTab(TG.ActiveTab or 1)
            local fp = TwinGearDB.fullPos
            if fp and fp[3] and fp[4] then
                ApplyTopCenterScreen(fp[3], fp[4])
            elseif curTx and curTy then
                ApplyTopCenterScreen(curTx, math.max(520, curTy - 26))
                SavePos()
            end
        end
        if f.__updateLockTip then f.__updateLockTip() end
    end
    local topBar = CreateFrame("Frame", nil, f)
    f.__topBar = topBar
    topBar:SetPoint("TOPLEFT", f, "TOPLEFT", 132, -4)
    topBar:SetPoint("TOPRIGHT", f, "TOPRIGHT", -178, -4)
    topBar:SetHeight(36)
    topBar:SetFrameLevel(f:GetFrameLevel() + 8)
    topBar:EnableMouse(true)
    topBar.tipTitle = "|cffffd100Twin|r|cff00ff00Gear|r"
    local function IsCurLocked()
        if not TwinGearDB then return false end
        if f.__isMini then
            return TwinGearDB.miniLocked == true
        else
            return TwinGearDB.fullLocked == true
        end
    end
    local function UpdateLockTip()
        local locked = IsCurLocked()
        local modeName = f.__isMini and "Mini Bar" or "Full Window"
        topBar.tipLines = {
            { "Left Double-Click:", "|cff00ff00Full Screen Window / Minimize Window|r" },
            { "Left-Click & Hold:", locked and "|cff888888Locked (cannot move)|r" or "|cffffffffDrag & Move (" .. modeName .. ")|r" },
            { "Right-Click:", locked and "|cffff4444Locked|r |cffcccccc(Click to Unlock " .. modeName .. ")|r" or "|cff00ff00Unlocked|r |cffcccccc(Click to Lock " .. modeName .. ")|r" },
        }
    end
    f.__updateLockTip = UpdateLockTip
    UpdateLockTip()
    TG:BindTooltip(topBar, "ANCHOR_BOTTOM")
    topBar:SetScript("OnMouseDown", function(self, btn)
        if btn == "RightButton" then
            TwinGearDB = TwinGearDB or {}
            if f.__isMini then
                TwinGearDB.miniLocked = not TwinGearDB.miniLocked
                DEFAULT_CHAT_FRAME:AddMessage("|cffffd100[TwinGear]|r Mini Bar position " .. (TwinGearDB.miniLocked and "|cffff4444LOCKED|r" or "|cff00ff00UNLOCKED|r"))
            else
                TwinGearDB.fullLocked = not TwinGearDB.fullLocked
                DEFAULT_CHAT_FRAME:AddMessage("|cffffd100[TwinGear]|r Full Window position " .. (TwinGearDB.fullLocked and "|cffff4444LOCKED|r" or "|cff00ff00UNLOCKED|r"))
            end
            UpdateLockTip()
            if self:GetScript("OnEnter") and MouseIsOver(self) then
                self:GetScript("OnEnter")(self)
            end
            return
        end
        if btn ~= "LeftButton" then return end
        local now = GetTime()
        if self.__lastClick and (now - self.__lastClick) < 0.35 then
            self.__lastClick = nil
            self:SetScript("OnUpdate", nil)
            SetMiniMode(not f.__isMini)
            return
        end
        self.__lastClick = now
        if IsCurLocked() then return end
        local cx, cy = GetCursorPosition()
        local us = UIParent:GetEffectiveScale()
        local tx, ty = GetTopCenterScreen()
        if not tx or not ty then return end
        local offX = (cx / us) - tx
        local offY = (cy / us) - ty
        self:SetScript("OnUpdate", function()
            if not IsMouseButtonDown("LeftButton") then
                self:SetScript("OnUpdate", nil)
                SavePos()
                return
            end
            local nx, ny = GetCursorPosition()
            local curUs = UIParent:GetEffectiveScale()
            ApplyTopCenterScreen((nx / curUs) - offX, (ny / curUs) - offY)
        end)
    end)
    topBar:SetScript("OnMouseUp", function(self, btn)
        if btn == "LeftButton" and self:GetScript("OnUpdate") then
            self:SetScript("OnUpdate", nil)
            SavePos()
        end
    end)
    f:SetClampedToScreen(true); f:SetUserPlaced(false)
        local topLine = TG:CreateLine(f, 848, 0.35); topLine:SetPoint("TOPLEFT", 16, -44); f.__topLine = topLine
    local botLine = TG:CreateLine(f, 848, 0.35); botLine:SetPoint("BOTTOMLEFT", 16, 46); f.__botLine = botLine

    f.Tab1 = TG:CreateBtn(f, "PvE", 68, 22);               f.Tab1:SetPoint("BOTTOMLEFT", 16, 13)
    f.Tab5 = TG:CreateBtn(f, "PvP", 68, 22);               f.Tab5:SetPoint("LEFT", f.Tab1, "RIGHT", 6, 0)
    f.Tab2 = TG:CreateBtn(f, "Equipment", 92, 22);         f.Tab2:SetPoint("LEFT", f.Tab5, "RIGHT", 6, 0)
    f.Tab3 = TG:CreateBtn(f, "Group Scan", 96, 22);        f.Tab3:SetPoint("LEFT", f.Tab2, "RIGHT", 6, 0)
    f.Tab4 = TG:CreateBtn(f, "Alts & Currencies", 128, 22);f.Tab4:SetPoint("LEFT", f.Tab3, "RIGHT", 6, 0)

    f.Tab1:SetScript("OnClick", function() TG:SwitchTab(1) end)
    f.Tab5:SetScript("OnClick", function() TG:SwitchTab(5) end)
    f.Tab2:SetScript("OnClick", function() TG:SwitchTab(2) end)
    f.Tab3:SetScript("OnClick", function() TG:SwitchTab(3) end)
    f.Tab4:SetScript("OnClick", function() TG:SwitchTab(4) end)

    local verBadge = TG:CreateBox(f, 134, 22, 0.98); verBadge:SetPoint("BOTTOMRIGHT", -16, 13)
    verBadge:SetBackdropBorderColor(0.88, 0.70, 0.28, 0.95)
    local vTxt = verBadge:CreateFontString(nil, "OVERLAY", "GameFontNormal"); vTxt:SetPoint("CENTER", 0, 0)
    vTxt:SetText("|cffffd100Twin|r|cff00ff00Gear|r |cff00ccffv2.5.1|r")

    local grip = CreateFrame("Button", nil, f)
   grip:SetSize(20, 20)
   grip:SetPoint("BOTTOMRIGHT", -3, 3)
   grip:SetFrameLevel(f:GetFrameLevel() + 10)
   grip:EnableMouse(true)

   local gTex = grip:CreateTexture(nil, "OVERLAY")
   gTex:SetAllPoints()
   gTex:SetTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
   gTex:SetVertexColor(0.95, 0.78, 0.30, 1.0)
   grip:SetNormalTexture(gTex)
   grip:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
   grip:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
   if grip:GetHighlightTexture() then grip:GetHighlightTexture():SetVertexColor(1.0, 0.88, 0.35, 1.0) end
   if grip:GetPushedTexture() then grip:GetPushedTexture():SetVertexColor(1.0, 0.85, 0.25, 1.0) end

   grip:SetScript("OnMouseDown", function(_, btn)
       if btn ~= "LeftButton" then return end
       local sx, sy = GetCursorPosition()
       local ss = f:GetScale() or 1
       local left, top = f:GetLeft(), f:GetTop()
       grip:SetScript("OnUpdate", function()
           local cx, cy = GetCursorPosition()
           local ns = math.max(0.65, math.min(1.45, ss + (((cx - sx) - (cy - sy)) * 0.8) / 880))
           if left and top then
               local ratio = ss / ns
               f:ClearAllPoints()
               f:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", left * ratio, top * ratio)
           end
           f:SetScale(ns)
           if TwinGearDB then TwinGearDB.scale = ns end
       end)
   end)
   grip:SetScript("OnMouseUp", function(_, btn)
       grip:SetScript("OnUpdate", nil)
       if btn == "RightButton" then
           if TwinGearDB then TwinGearDB.scale = 1.45 end
           if TG.SetMiniMode then TG.SetMiniMode(false) end
           f:SetScale(1.45)
       end
       grip.tipLines[3][2] = string.format("|cff00ff00%d%%|r", math.floor((f:GetScale() or 1) * 100 + 0.5))
       if grip:GetScript("OnEnter") and MouseIsOver(grip) then
           grip:GetScript("OnEnter")(grip)
       end
   end)
   grip.tipTitle = "Resize Window"
   grip.tipLines = {
       { "Left-Drag:", "|cffffffffResize window|r" },
       { "Right-Click:", "|cffccccccMaximize to 145%|r" },
       { "Current Scale:", string.format("|cff00ff00%d%%|r", math.floor((TwinGearDB and TwinGearDB.scale or 1) * 100 + 0.5)) },
   }
   TG:BindTooltip(grip, "ANCHOR_TOPLEFT")

    -- PAGE 1: PvE (312px levy + 200px 3D model + 312px pravy)
    local p1 = CreateFrame("Frame", nil, f); p1:SetAllPoints(); f.Page1 = p1
    local leftBox = TG:CreateBox(p1, 312, 404); leftBox:SetPoint("TOPLEFT", 16, -52)
    local rightBox = TG:CreateBox(p1, 312, 404); rightBox:SetPoint("TOPRIGHT", -16, -52)

    f.AuditHeader = TG:CreateHeader(leftBox, TG:L("SEC_AUDIT"), 14, -10, 284)
    f.AuditRows = {}
    local aLabels = { TG:L("AUD_ILVL"), "Weapon:", "Meta Gem:", "Cloak:", TG:L("AUD_SETS"), TG:L("AUD_UPG"), TG:L("AUD_GEMS"), TG:L("AUD_PROFS") }
    for i, lbl in ipairs(aLabels) do
        local r = TG:CreateStatRow(leftBox, 14, -15 - (i * 18), 284)
        r.L:SetText(lbl); table.insert(f.AuditRows, r)
    end

    f.RaidHeader = TG:CreateHeader(leftBox, TG:L("SEC_RAIDS"), 14, -192, 284)
    f.RaidRows = {}
    for i = 1, 5 do
        local r = TG:CreateStatRow(leftBox, 14, -197 - (i * 19), 284)
        table.insert(f.RaidRows, r)
    end

    f.CMRow = TG:CreateStatRow(leftBox, 14, -330, 284)
    f.CMRow.L:SetText("|cffffd100" .. TG:L("CM_TITLE") .. "|r")

    local model = CreateFrame("PlayerModel", "TwinGearModel", p1)
    model:SetSize(224, 404); model:SetPoint("TOP", 0, -52); model:SetFrameLevel(p1:GetFrameLevel() + 1)
    leftBox:SetFrameLevel(p1:GetFrameLevel() + 5); rightBox:SetFrameLevel(p1:GetFrameLevel() + 5)
    if TG.AttachModelZoom then TG:AttachModelZoom(model) end
    f.Model = model
    p1:HookScript("OnShow", function() model:Show(); model.lastGUID = nil; if TG.CurrentData and TG.CurrentData.unit and UnitExists(TG.CurrentData.unit) then TG:ApplyUnitModel(model, TG.CurrentData.unit) end end)

    f.StatsHeader = TG:CreateHeader(rightBox, "Character Stats", 14, -10, 284)
    f.StatRows = {}
    for i = 1, 9 do
        local r = TG:CreateStatRow(rightBox, 14, -15 - (i * 18), 284)
        table.insert(f.StatRows, r)
    end

    local gf = CreateFrame("Frame", nil, rightBox)
    gf:SetSize(284, 126); gf:SetPoint("TOPLEFT", rightBox, "TOPLEFT", 14, -206)
    local gLine = TG:CreateLine(gf, 284, 0.36); gLine:SetPoint("TOPLEFT", 0, 0)
    gf.Header = gf:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    gf.Header:SetPoint("TOPLEFT", 0, -8)
    gf.SubHeader = gf:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    gf.SubHeader:SetPoint("TOPLEFT", gf.Header, "BOTTOMLEFT", 0, -2)
    gf.SubHeader:SetText("|cffffd100Caps, Breakpoints & Priority|r")
    gf.Rows = {}
    for i = 1, 4 do
        local r = TG:CreateStatRow(gf, 0, -28 - (i * 18), 284)
        gf.Rows[i] = r
    end
    f.SpecGuideFrame = gf

    local sn = CreateFrame("Button", nil, rightBox)
    sn:SetSize(284, 30); sn:SetPoint("BOTTOMLEFT", rightBox, "BOTTOMLEFT", 14, 10)
    sn.Txt = sn:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    sn.Txt:SetAllPoints(); sn.Txt:SetJustifyH("LEFT"); sn.Txt:SetWordWrap(true)
    sn.tipTitle = "TwinGear P2P Sync"
    sn.tipLines = {
        { "With TwinGear:", "|cff00ccff100% exact character stats, raid kills & Challenge Modes.|r" },
        { "Without TwinGear:", "|cffaaaaaaVerified gear audit, tier sets, gems & enchants.|r" },
    }
    TG:BindTooltip(sn, "ANCHOR_RIGHT")
    f.SyncNote = sn

    -- PAGE 2: Equipment (848 x 404)
    local p2 = CreateFrame("Frame", nil, f); p2:SetAllPoints(); p2:Hide(); f.Page2 = p2
    local eqBox = TG:CreateBox(p2, 848, 404); eqBox:SetPoint("TOPLEFT", 16, -52)

    local eqTitle = eqBox:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    eqTitle:SetPoint("TOPLEFT", 16, -11); eqTitle:SetText("|cffffd100Equipped Gear & Enhancement Audit|r")

    TG.EquipFilterIssues = false
    local filterBtn = TG:CreateBtn(eqBox, "Filter: All Slots", 140, 20)
    filterBtn:SetPoint("TOPRIGHT", -16, -9)
    filterBtn:SetScript("OnClick", function(self)
        TG.EquipFilterIssues = not TG.EquipFilterIssues
        self:SetText(TG.EquipFilterIssues and "Filter: Issues Only" or "Filter: All Slots")
        self:SetActive(TG.EquipFilterIssues)
        if TG.CurrentData then TG:UpdateUI(TG.CurrentData) end
    end)

    local eqLine = TG:CreateLine(eqBox, 816, 0.35); eqLine:SetPoint("TOPLEFT", 16, -34)

    f.GearRows = {}
    for i = 1, 16 do
        local r = CreateFrame("Button", nil, eqBox)
        r:SetSize(816, 20); r:SetPoint("TOPLEFT", 16, -20 - (i * 21))
        r.Slot = r:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall"); r.Slot:SetPoint("LEFT", 0, 0); r.Slot:SetWidth(95); r.Slot:SetJustifyH("LEFT")
        r.Icon = r:CreateTexture(nil, "ARTWORK"); r.Icon:SetSize(18, 18); r.Icon:SetPoint("LEFT", 100, 0)
        r.Name = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall"); r.Name:SetPoint("LEFT", 124, 0); r.Name:SetWidth(400); r.Name:SetJustifyH("LEFT")
        r.ILvl = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); r.ILvl:SetPoint("LEFT", 535, 0); r.ILvl:SetWidth(100); r.ILvl:SetJustifyH("LEFT")
        r.Status = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall"); r.Status:SetPoint("RIGHT", 0, 0); r.Status:SetWidth(170); r.Status:SetJustifyH("RIGHT")
        r:SetScript("OnEnter", function(self)
            if not self.link then return end
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetHyperlink(self.link)
            GameTooltip:Show()
        end)
        r:SetScript("OnLeave", function() GameTooltip:Hide() end)
        table.insert(f.GearRows, r)
    end

    -- PAGE 3: Group Scan (848 x 404)
    local p3 = CreateFrame("Frame", nil, f); p3:SetAllPoints(); p3:Hide(); f.Page3 = p3
    local grpBox = TG:CreateBox(p3, 848, 404); grpBox:SetPoint("TOPLEFT", 16, -52)

    local gScanBtn = TG:CreateBtn(grpBox, TG:L("BTN_SCAN_GRP"), 110, 22); gScanBtn:SetPoint("TOPLEFT", 16, -10)
    gScanBtn:SetScript("OnClick", function() TG:RunGroupScan() end)

    local repBtn = TG:CreateBtn(grpBox, TG:L("BTN_REPORT"), 114, 22); repBtn:SetPoint("LEFT", gScanBtn, "RIGHT", 6, 0)
    repBtn:SetScript("OnClick", function() TG:ReportGroupToChat() end)

    TG.GroupSortMode = "ILVL"
    local sortBtn = TG:CreateBtn(grpBox, "Sort: iLvl", 84, 22); sortBtn:SetPoint("LEFT", repBtn, "RIGHT", 6, 0)
    sortBtn:SetScript("OnClick", function(self)
        TG.GroupSortMode = (TG.GroupSortMode == "ILVL") and "ROLE" or "ILVL"
        self:SetText(TG.GroupSortMode == "ILVL" and "Sort: iLvl" or "Sort: Role")
        TG:RefreshGroupList()
    end)

    TG.GroupScanMode = "PVE"
    local modeGrp = TG:CreateBtn(grpBox, "Scan: PvE", 84, 22); modeGrp:SetPoint("LEFT", sortBtn, "RIGHT", 6, 0)
    modeGrp:SetScript("OnClick", function(self)
        TG.GroupScanMode = (TG.GroupScanMode == "PVE") and "PVP" or "PVE"
        self:SetText(TG.GroupScanMode == "PVE" and "Scan: PvE" or "Scan: PvP")
        self:SetActive(TG.GroupScanMode == "PVP")
        TG:RefreshGroupList()
    end)

    f.GroupAvgText = grpBox:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    f.GroupAvgText:SetPoint("TOPRIGHT", -16, -15); f.GroupAvgText:SetText("|cffffd100Avg iLvl:|r |cff888888-|r")

    local gCols = {
        { "Player / Role", "LEFT", 16, 230 },
        { "Specialization", "LEFT", 252, 130 },
        { "Readiness / Buffs", "LEFT", 388, 175 },
        { "Gear & Set Audit", "RIGHT", -110, 200 },
        { "Item Level", "RIGHT", -16, 85 },
    }
    for _, col in ipairs(gCols) do
        local fs = grpBox:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        if col[2] == "LEFT" then fs:SetPoint("TOPLEFT", grpBox, "TOPLEFT", col[3], -42)
        else fs:SetPoint("TOPRIGHT", grpBox, "TOPRIGHT", col[3], -42) end
        fs:SetWidth(col[4]); fs:SetJustifyH(col[2]); fs:SetText("|cffffd100" .. col[1] .. "|r")
    end
    local ghLine = TG:CreateLine(grpBox, 816, 0.35); ghLine:SetPoint("TOPLEFT", 16, -58)

    local gScroll = CreateFrame("ScrollFrame", nil, grpBox)
    gScroll:SetSize(816, 308); gScroll:SetPoint("TOPLEFT", 16, -64); gScroll:EnableMouseWheel(true)
    if gScroll.SetClipsChildren then gScroll:SetClipsChildren(true) end
    local gChild = CreateFrame("Frame", nil, gScroll); gChild:SetSize(816, 980)
    gScroll:SetScrollChild(gChild)
    gScroll:SetScript("OnMouseWheel", function(self, delta)
        local maxS = math.max(0, (TG.GroupMaxScroll or 665))
        self:SetVerticalScroll(math.max(0, math.min(maxS, self:GetVerticalScroll() - (delta * 36))))
    end)

    f.GroupRows = {}
    for i = 1, 40 do
        local r = CreateFrame("Button", nil, gChild)
        r:SetSize(816, 22); r:SetPoint("TOPLEFT", 0, -((i - 1) * 24))
        r.Name = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall"); r.Name:SetPoint("LEFT", 0, 0); r.Name:SetWidth(230); r.Name:SetJustifyH("LEFT")
        r.__SpecCol = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); r.__SpecCol:SetPoint("LEFT", 236, 0); r.__SpecCol:SetWidth(130); r.__SpecCol:SetJustifyH("LEFT")
        r.Sub = r:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall"); r.Sub:SetPoint("LEFT", 372, 0); r.Sub:SetWidth(175); r.Sub:SetJustifyH("LEFT")
        r.Audit = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall"); r.Audit:SetPoint("RIGHT", -94, 0); r.Audit:SetWidth(200); r.Audit:SetJustifyH("RIGHT")
        r.ILvl = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); r.ILvl:SetPoint("RIGHT", 0, 0); r.ILvl:SetWidth(85); r.ILvl:SetJustifyH("RIGHT")
        r:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        r:SetScript("OnClick", function(self, btn)
            local c = self.playerName and TG.Cache[self.playerName]
            if not c then return end
            if btn == "RightButton" then
                local eb = ChatEdit_ChooseBoxForSend and ChatEdit_ChooseBoxForSend() or DEFAULT_CHAT_FRAME.editBox
                if eb then ChatEdit_ActivateChat(eb); eb:SetText(string.format("[TwinGear] %s - %d iLvl (%s %s)", ShortName(c.name), c.ilvl or 0, c.spec or "", c.class or "")) end
            else
                TG:UpdateUI(c); TG:SwitchTab(2)
            end
        end)
        TG:BindTooltip(r, "ANCHOR_RIGHT")
        table.insert(f.GroupRows, r)
    end

    local gbLine = TG:CreateLine(grpBox, 816, 0.30); gbLine:SetPoint("BOTTOMLEFT", 16, 26)
    local h3 = grpBox:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall"); h3:SetPoint("BOTTOM", 0, 9)
    h3:SetText("|cff888888Left-Click row to inspect gear  •  Right-Click to link in chat  •  Scroll with mouse wheel|r")
    local function RestorePos()
        if f.__isMini ~= false then
            f:SetScale(1.0)
        end
        local initP = TwinGearDB and ((f.__isMini ~= false and (TwinGearDB.miniPos or TwinGearDB.pos)) or (TwinGearDB.fullPos or TwinGearDB.pos))
        if initP and initP[3] and initP[4] then
            ApplyTopCenterScreen(initP[3], initP[4])
            return
        end
        f:ClearAllPoints()
        f:SetPoint("TOP", UIParent, "TOP", 0, -18)
    end
    TG.RestoreWindowPos = RestorePos
    TG.SetMiniMode = SetMiniMode
    f.__isMini = true
    RestorePos()
    SetMiniMode(true)
    local posEv = CreateFrame("Frame")
    posEv:RegisterEvent("ADDON_LOADED")
    posEv:SetScript("OnEvent", function(_, _, name)
        if name == "TwinGear" then
            RestorePos()
        end
    end)
    f:Show()
end

function TG:SwitchTab(id)
    local f = TG.Frame
    if not f then return end
    if f.Page1 then f.Page1:Hide() end
    if f.Page2 then f.Page2:Hide() end
    if f.Page3 then f.Page3:Hide() end
    if f.Page4 then f.Page4:Hide() end
    if f.Page5 then f.Page5:Hide() end

    f.Tab1:SetActive(id == 1); f.Tab5:SetActive(id == 5); f.Tab2:SetActive(id == 2); f.Tab3:SetActive(id == 3); f.Tab4:SetActive(id == 4)
    if id == 1 then f.Page1:Show()
    elseif id == 2 then f.Page2:Show()
    elseif id == 3 then f.Page3:Show(); TG:RefreshGroupList()
    elseif id == 4 then TG:BuildPage4(f); TG:RefreshPage4(); f.Page4:Show()
    elseif id == 5 then TG:BuildPage5(f); TG:RefreshPage5(); f.Page5:Show() end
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
    if d.unit then TG.InspectUnit = d.unit end
    local f = TG.Frame
    if not f then return end

    local cc = RAID_CLASS_COLORS[d.class] or { r = 1, g = 1, b = 1 }
    local hex = string.format("|cff%02x%02x%02x", cc.r * 255, cc.g * 255, cc.b * 255)
    f.__fullTitle = string.format("%s%s|r |cff888888•|r Lvl %s%d|r |cff888888•|r %s%d|r |cffffffffiLvl|r |cff888888•|r %s%s %s|r",
        hex, d.name, hex, d.level or 90, TG.GetIlvlColor(d.ilvl), d.ilvl, hex, d.spec, d.class or "")
    f.__miniTitle = string.format("%s%s|r |cff888888•|r %s%d|r |cff888888•|r %s%s|r",
        hex, d.name, TG.GetIlvlColor(d.ilvl), d.ilvl, hex, d.spec)
    f.Title:SetText(f.__isMini and f.__miniTitle or f.__fullTitle)
    if f.__isMini and TG.SetMiniMode then TG.SetMiniMode(true) end
    f.Sub:SetText(d.guild == "No Guild" and "|cff777777No Guild|r" or ("|cffffd100<" .. d.guild .. ">|r"))

    if d.unit and UnitExists(d.unit) then
        local g = UnitGUID(d.unit)
        f.Model:Show(); if g then f.Model.lastGUID = g; TG:ApplyUnitModel(f.Model, d.unit) end
    end

    local ar = f.AuditRows
    ar[1].R:SetText(TG.GetIlvlColor(d.ilvl) .. d.ilvl .. "|r")
    ar[1].tipTitle = "Equipped Item Level"
    ar[1].tipLines = { { "Current Equipped iLvl:", TG.GetIlvlColor(d.ilvl) .. tostring(d.ilvl or 0) .. "|r" }, { "SoO Heroic / BiS:", "|cffff8000566+ iLvl|r" }, { "ToT / SoO Normal:", "|cffa335ee522 - 565 iLvl|r" } }

    local mhL, ohL, mhI, ohI = nil, nil, 0, 0
    for _, it in ipairs(d.items or {}) do
        if not it.empty and it.slotName == "Main Hand" then
            local linkIlvl = it.link and select(4, GetItemInfo(it.link)) or 0
            mhL, mhI = it.link, math.max(it.ilvl or 0, linkIlvl or 0)
        elseif not it.empty and it.slotName == "Off Hand" then
            local linkIlvl = it.link and select(4, GetItemInfo(it.link)) or 0
            ohL, ohI = it.link, math.max(it.ilvl or 0, linkIlvl or 0)
        end
    end
    local wTxt, mhT, ohT = "|cffff3333None|r", "|cffff3333Empty|r", "|cff888888None|r"
    if mhL or mhI > 0 then
        local _, _, _, il1, _, _, sub1, _, loc1 = GetItemInfo(mhL or "")
        il1 = math.max(il1 or 0, mhI or 0)
        mhT = mhL and (mhL .. " |cffffffff(" .. il1 .. ")|r") or ("iLvl " .. il1)
        if ohL or ohI > 0 then
            local _, _, _, il2 = GetItemInfo(ohL or "")
            il2 = math.max(il2 or 0, ohI or 0)
            ohT = ohL and (ohL .. " |cffffffff(" .. il2 .. ")|r") or ("iLvl " .. il2)
            wTxt = string.format("%s%d / %d|r", TG.GetIlvlColor(math.max(il1, il2)), il1, il2)
        else
            local tg = (loc1 == "INVTYPE_RANGED" or loc1 == "INVTYPE_RANGEDRIGHT") and (sub1 == "Bows" and "Bow" or sub1 == "Crossbows" and "Crossbow" or sub1 == "Guns" and "Gun" or "Ranged") or (loc1 == "INVTYPE_2HWEAPON" and "2H" or "MH")
            wTxt = string.format("%s%s %d|r", TG.GetIlvlColor(il1), tg, il1)
        end
    end
    ar[2].R:SetText(wTxt); ar[2].tipTitle = "Equipped Weapons"; ar[2].tipLines = { { "Main Hand:", mhT }, { "Off Hand:", ohT } }

    local mVal = d.hasMeta and ("|cffff8000" .. (d.metaName or "Legendary Meta") .. "|r") or (d.metaName and ("|cff0070dd" .. d.metaName .. "|r") or "|cffff4444Missing|r")
    ar[3].R:SetText(mVal); ar[3].tipTitle = "Meta Gem"; ar[3].tipLines = { { "Equipped:", mVal }, { "Status:", d.hasMeta and "|cff00ff00Legendary Primal Diamond Active|r" or "|cffffae42Standard / Missing Legendary Meta|r" } }

    local backLink = d.unit and GetInventoryItemLink(d.unit, 15) or nil
    local backQual = backLink and select(3, GetItemInfo(backLink)) or nil
    local qCol = (backQual and ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[backQual] and ITEM_QUALITY_COLORS[backQual].hex) or nil
    local cDisp = d.cloakName or d.cloak
    local cCheck = (d.cloakName or d.cloak or ""); local isLeg = (backQual == 5) or (string.find(cCheck, "Xing-Ho", 1, true) or string.find(cCheck, "Jina-Kang", 1, true) or string.find(cCheck, "Fen-Yu", 1, true) or string.find(cCheck, "Gong-Lu", 1, true) or string.find(cCheck, "Qian-Le", 1, true) or string.find(cCheck, "Qian-Ying", 1, true)) or (d.cloak and (string.find(d.cloak, "Xing-Ho", 1, true) or string.find(d.cloak, "Jina-Kang", 1, true) or string.find(d.cloak, "Fen-Yu", 1, true) or string.find(d.cloak, "Gong-Lu", 1, true) or string.find(d.cloak, "Qian-Le", 1, true) or string.find(d.cloak, "Qian-Ying", 1, true) or d.cloak == "Legendary Cloak"))
    local clkCol = isLeg and "|cffff8000" or (qCol or ((d.cloak and string.find(d.cloak, "^Epic")) and "|cffa335ee" or "|cffffffff"))
    local clk = (not cDisp or cDisp == "None") and ("|cff888888" .. TG:L("NONE") .. "|r") or (clkCol .. cDisp .. "|r")
    local bIlvl = backLink and select(4, GetItemInfo(backLink)) or nil
    ar[4].R:SetText(clk); ar[4].tipTitle = "Equipped Cloak"; ar[4].tipLines = { { "Item:", clk }, { "Item Level:", bIlvl and ("|cffffffff" .. bIlvl .. "|r") or "-" }, { "Type:", isLeg and "|cffff8000Legendary Cloak|r" or "|cffccccccStandard Cloak|r" } }

    local tParts = {}
    local tiers = d.tiers or { T16 = d.t16 or 0 }
    local tColors = { T16 = "|cffff8000", T15 = "|cffa335ee", T14 = "|cff0070dd" }
    for _, tKey in ipairs({"T16", "T15", "T14"}) do
        local cnt = tiers[tKey] or 0
        if cnt > 0 then
            local col = cnt >= 4 and "|cff00ff00" or (cnt >= 2 and "|cffffd100" or "|cffcccccc")
            table.insert(tParts, (tColors[tKey] or "|cffffd100") .. tKey .. ":|r" .. col .. cnt .. "/5|r")
        end
    end
    ar[5].R:SetText(#tParts > 0 and table.concat(tParts, " ") or "|cff8888880 / 5 pcs|r")

    local refTxt = (d.reforged and d.reforged > 0) and (" |cff00ccff(" .. d.reforged .. " Ref)|r") or ""
    ar[6].R:SetText("|cff00ff00" .. d.upgCur .. " / " .. d.upgMax .. "|r" .. refTxt)

    local sTot, sFil = d.socTotal or 0, d.socFilled or 0
    local eMax, eCur = d.enchMax or 0, d.enchCur or 0
    local gCol = (sFil == sTot) and "|cff00ff00" or "|cffff3333"
    local eCol = (eCur == eMax) and "|cff00ff00" or "|cffff3333"
    local armStr = (d.wrongArmor and d.wrongArmor > 0) and ("|cffff3333-" .. d.wrongArmor .. "A|r ") or ""
    if sFil == sTot and eCur == eMax and (d.wrongArmor or 0) == 0 then
        ar[7].R:SetText("|cff00ff00OK (" .. sFil .. "G / " .. eCur .. "E)|r")
    else
        ar[7].R:SetText(string.format("%s%s%d/%dG|r  %s%d/%dE|r", armStr, gCol, sFil, sTot, eCol, eCur, eMax))
    end
    local tipL = {
        { "Gem Sockets:", gCol .. sFil .. " / " .. sTot .. " Filled|r" },
        { "Enchants:", eCol .. eCur .. " / " .. eMax .. " Applied|r" },
        { "Armor Mastery:", (d.wrongArmor and d.wrongArmor > 0) and ("|cffff3333" .. d.wrongArmor .. " Wrong Pieces|r") or "|cff00ff00Valid (100%)|r" },
    }
    if d.missGemSlots and #d.missGemSlots > 0 then table.insert(tipL, { "Missing Gems:", "|cffff4444" .. table.concat(d.missGemSlots, ", ") .. "|r" }) end
    if d.missEnchSlots and #d.missEnchSlots > 0 then table.insert(tipL, { "Missing Ench:", "|cffff4444" .. table.concat(d.missEnchSlots, ", ") .. "|r" }) end
    ar[7].tipTitle = "Gems & Enchants Audit"; ar[7].tipLines = tipL

    local shortProfMap = { Engineering="Eng", Tailoring="Tailor", Inscription="Insc", Leatherworking="LW", Blacksmithing="BS", Jewelcrafting="JC", Enchanting="Ench", Alchemy="Alch", Herbalism="Herb", Mining="Mine", Skinning="Skin" }
    local pList, fullList = {}, {}
    if d.isSelf then
        for _, p in ipairs(TG:GetMyProfessions()) do
            local rCol = (tonumber(p.rank) or 0) >= 600 and "|cff00ff00" or "|cffffd100"
            table.insert(pList, "|cff00ccff" .. (shortProfMap[p.name] or p.name) .. "|r " .. rCol .. "(" .. p.rank .. ")|r")
            table.insert(fullList, { "|cffffd100" .. p.name .. ":|r", rCol .. p.rank .. " / " .. p.max .. "|r" })
        end
    elseif d.syncedProfs and #d.syncedProfs > 0 then
        for _, p in ipairs(d.syncedProfs) do
            local rNum = tonumber(string.match(p.skill, "^(%d+)")) or 0
            local rCol = rNum >= 600 and "|cff00ff00" or "|cffffd100"
            table.insert(pList, "|cff00ccff" .. (shortProfMap[p.name] or p.name) .. "|r " .. rCol .. "(" .. rNum .. ")|r")
            table.insert(fullList, { "|cffffd100" .. p.name .. ":|r", rCol .. p.skill .. "|r" })
        end
    else
        for _, k in ipairs({"Eng", "Tailor", "Insc", "LW", "BS", "JC", "Ench", "Alch"}) do
            if d.profs and d.profs[k] then
                table.insert(pList, "|cff00ccff[" .. k .. "]|r")
                table.insert(fullList, { "|cffffd100" .. k .. ":|r", "|cff00ccffDetected via gear|r" })
            end
        end
    end
    ar[8].R:SetText(#pList > 0 and table.concat(pList, " ") or "|cff888888None detected|r")
    ar[8].tipTitle = "Professions"; ar[8].tipLines = fullList

    if d.isSelf or d.syncedRaids then
        f.RaidHeader:SetText("|cffffd100" .. TG:L("SEC_RAIDS") .. "|r" .. (d.syncedRaids and " |cff00ccff(Sync)|r" or ""))
        local raids = d.isSelf and TG:GetMyRaids() or d.syncedRaids
        for i, r in ipairs(raids) do
            local row = f.RaidRows[i]
            row.L:SetText(r.name)
            local col = r.clr == r.total and "|cff00ff00" or (r.clr > 0 and "|cffffa500" or "|cff888888")
            local hcValCol = (r.hc or 0) > 0 and "|cff00ff00" or "|cff888888"
            row.R:SetText(string.format("%s%d/%d|r |cffff8000(HC:|r%s%d|r|cffff8000)|r", col, r.clr, r.total, hcValCol, r.hc or 0))
            local rLines = {
                { "|cffff8000Heroic:|r", string.format("%s%d / %d|r", (r.hc or 0) == r.total and "|cff00ff00" or "|cffff8000", r.hc or 0, r.total) },
                { "|cff00ccffNormal:|r", string.format("%s%d / %d|r", (r.norm or 0) == r.total and "|cff00ff00" or "|cff00ccff", r.norm or 0, r.total) },
            }
            if r.hasFlex then
                table.insert(rLines, { "|cffffd100Flexible:|r", string.format("%s%d / %d|r", (r.flx or 0) == r.total and "|cff00ff00" or "|cffffd100", r.flx or 0, r.total) })
            end
            table.insert(rLines, { "|cffccccccRaid Finder:|r", string.format("|cffffffff%d / %d|r", r.lfr or 0, r.total) })
            if r.hcNames and #r.hcNames > 0 then
                table.insert(rLines, { "|cffff8000Heroic Kills:|r", "|cffffd100" .. table.concat(r.hcNames, ", ") .. "|r" })
            elseif r.normNames and #r.normNames > 0 and #r.normNames < r.total then
                table.insert(rLines, { "|cff00ccffNormal Kills:|r", "|cffcccccc" .. table.concat(r.normNames, ", ") .. "|r" })
            end
            table.insert(rLines, { "Character Audit:", "|cff00ff00100% Personal Kill Statistics (This Character Only).|r" })
            row.tipTitle = r.name; row.tipLines = rLines
            if TG.SetTip then TG:SetTip(row, r.name .. " Progression", rLines, "ANCHOR_RIGHT") end
        end
        f.CMRow.L:SetText("|cffffd100" .. TG:L("CM_TITLE") .. "|r")
        if d.isSelf then
            local sum, list = TG:GetMyChallengeMode()
            f.CMRow.R:SetText(sum); f.CMRow.tipTitle = "MoP Challenge Modes"
            local labels = { [0] = "|cff888888None|r", [1] = "|cffcd7f32Bronze|r", [2] = "|cffccccccSilver|r", [3] = "|cffffd100Gold|r" }
            local cmLines = {}
            for _, item in ipairs(list or {}) do
                local tStr = (labels[item.tier or 0] or "|cffffd100Completed|r") .. (item.time and (" |cff00ccff(" .. item.time .. ")|r") or "")
                table.insert(cmLines, { "|cffffffff" .. item.name .. ":|r", tStr })
            end
            table.insert(cmLines, { "Account-Wide (Lvl 90+):", "|cff00ff00Shared across all level 90+ characters on this account.|r" })
           table.insert(cmLines, { "Gold Rewards:", "|cff00ccff9/9 Gold unlocks Class Transmog Set, Ancestral Phoenix Mount & Dungeon Teleports.|r" })
            f.CMRow.tipLines = cmLines
            if TG.SetTip then TG:SetTip(f.CMRow, "MoP Challenge Modes (9 Dungeons)", cmLines, "ANCHOR_RIGHT") end
        else
            f.CMRow.R:SetText(d.syncedCM or "|cff888888-|r")
            if d.syncedCMList and #d.syncedCMList > 0 then
                local labels = { [0] = "|cff888888None|r", [1] = "|cffcd7f32Bronze|r", [2] = "|cffccccccSilver|r", [3] = "|cffffd100Gold|r" }
                local cmLines = {}
                for _, item in ipairs(d.syncedCMList) do
                    table.insert(cmLines, { "|cffffffff" .. item.name .. ":|r", (labels[item.tier or 0] or "|cffffd100Completed|r") })
                end
                table.insert(cmLines, { "Account-Wide (Lvl 90+):", "|cff00ff00Shared across all level 90+ characters on this account.|r" })
           table.insert(cmLines, { "Gold Rewards:", "|cff00ccff9/9 Gold unlocks Class Transmog Set, Ancestral Phoenix Mount & Dungeon Teleports.|r" })
                f.CMRow.tipTitle = "MoP Challenge Modes (9 Dungeons)"; f.CMRow.tipLines = cmLines
                if TG.SetTip then TG:SetTip(f.CMRow, "MoP Challenge Modes (9 Dungeons)", cmLines, "ANCHOR_RIGHT") end
            end
        end
    else
        f.RaidHeader:SetText("|cffffd100" .. TG:L("SEC_BUFFS") .. "|r")
        local u = d.unit
        f.RaidRows[1].L:SetText("Flask:"); f.RaidRows[1].R:SetText(d.hasFlask and "|cff00ff00Active|r" or "|cffff3333Missing|r")
        f.RaidRows[2].L:SetText("Well Fed:"); f.RaidRows[2].R:SetText(d.hasFood and "|cff00ff00Active|r" or "|cffff3333Missing|r")
        f.RaidRows[3].L:SetText("5% Stats:"); f.RaidRows[3].R:SetText(HasAnyBuffID(u, BUFF_STATS_IDS) and "|cff00ff00Yes|r" or "|cff888888No|r")
        f.RaidRows[4].L:SetText("10% Stam:"); f.RaidRows[4].R:SetText(HasAnyBuffID(u, BUFF_STA_IDS) and "|cff00ff00Yes|r" or "|cff888888No|r")
        f.RaidRows[5].L:SetText("5% Crit:");  f.RaidRows[5].R:SetText(HasAnyBuffID(u, BUFF_CRIT_IDS) and "|cff00ff00Yes|r" or "|cff888888No|r")
        local bTips = {
            { "Raid Flask Check", { { "Status:", f.RaidRows[1].R:GetText() }, { "Bonus:", "|cff00ccff+1000 Primary Stat (or +1500 Stamina for Tanks).|r" } } },
            { "Well Fed Food Buff", { { "Status:", f.RaidRows[2].R:GetText() }, { "Bonus:", "|cff00ccff+300 Primary Stat (or +450 Stamina) from Pandaria feasts/food.|r" } } },
            { "5% Primary Stats Aura", { { "Status:", f.RaidRows[3].R:GetText() }, { "Provided By:", "|cffffd100Druid (MotW), Paladin (Kings), Monk (Legacy of the Emperor).|r" } } },
            { "10% Stamina Aura", { { "Status:", f.RaidRows[4].R:GetText() }, { "Provided By:", "|cffffd100Priest (Fortitude), Warlock (Imp Blood Pact), Warrior (Commanding Shout).|r" } } },
            { "5% Critical Strike Aura", { { "Status:", f.RaidRows[5].R:GetText() }, { "Provided By:", "|cffffd100Mage (Arcane Brilliance), Druid (Leader of the Pack), Monk (Legacy of the White Tiger).|r" } } },
        }
        for idx = 1, 5 do
            if TG.SetTip then TG:SetTip(f.RaidRows[idx], bTips[idx][1], bTips[idx][2], "ANCHOR_RIGHT") end
        end
        f.CMRow.L:SetText(""); f.CMRow.R:SetText(""); f.CMRow.tipLines = nil; f.CMRow:SetScript("OnEnter", nil); f.CMRow:SetScript("OnLeave", nil)
    end

    local s = d.stats or {}
    local cat = s.cat or "MELEE"
    local catLabels = { TANK = "Tank Stats", HEALER = "Healer Stats", CASTER = "Spell Stats", RANGED = "Ranged Stats", MELEE = "Melee Stats" }
    local stRows = {}
    local isStr = (d.class == "WARRIOR" or d.class == "PALADIN" or d.class == "DEATHKNIGHT")
    local isInt = (cat == "CASTER" or cat == "HEALER")
    local cTag = "|cff00ff00"

    if d.isSynced then
        f.StatsHeader:SetText("|cffffd100" .. (catLabels[cat] or "Character Stats") .. "|r |cff00ccff(Exact)|r")
        table.insert(stRows, { "Health:", "|cff00ff00" .. tostring(s.hp or 0) .. "|r" })
        table.insert(stRows, { "Stamina:", "|cff00ff00" .. tostring(s.sta or 0) .. "|r" })
        table.insert(stRows, { isInt and "Intellect:" or (isStr and "Strength:" or "Agility:"), "|cff00ff00" .. tostring(isInt and (s.int or 0) or (isStr and (s.str or 0) or (s.agi or 0))) .. "|r" })
        table.insert(stRows, { cat == "TANK" and "Armor:" or (isInt and "Spell Power:" or "Attack Power:"), "|cff00ff00" .. tostring(cat == "TANK" and (s.armor or 0) or (isInt and (s.sp or 0) or (s.ap or 0))) .. "|r" })
        table.insert(stRows, { "Hit:", cTag .. tostring(s.hit or "0%") .. "|r" })
        if cat == "TANK" or cat == "MELEE" or cat == "RANGED" then
            table.insert(stRows, { "Expertise:", cTag .. tostring(s.exp or "0%") .. "|r" })
        elseif cat == "HEALER" then
            table.insert(stRows, { "Spirit:", cTag .. tostring(s.spi or 0) .. "|r" })
            table.insert(stRows, { "Combat Regen (MP5):", cTag .. tostring(s.mp5 or 0) .. "|r" })
        end
        local sidTmp = d.specID or s.specID or 0
        local infoTmp = TG.SPEC_DB and TG.SPEC_DB[sidTmp]
        local prioStr = (infoTmp and infoTmp.pvePrio) or ""
        if sidTmp == 250 then
            local pPct = d.isSelf and string.format("%.2f%%", GetParryChance() or 0) or (s.parry or "0%")
            local dPct = d.isSelf and string.format("%.2f%%", GetDodgeChance() or 0) or (s.dodge or "0%")
            table.insert(stRows, { "Mastery:", cTag .. tostring(s.mast or "0%") .. "|r" })
            table.insert(stRows, { "Parry:", cTag .. tostring(pPct) .. "|r" })
            table.insert(stRows, { "Dodge:", cTag .. tostring(dPct) .. "|r" })
        elseif sidTmp == 73 then
            local pPct = d.isSelf and string.format("%.2f%%", GetParryChance() or 0) or (s.parry or "0%")
            local bPct = d.isSelf and string.format("%.2f%%", GetBlockChance() or 0) or (s.block or "0%")
            table.insert(stRows, { "Mastery:", cTag .. tostring(s.mast or "0%") .. "|r" })
            table.insert(stRows, { "Parry:", cTag .. tostring(pPct) .. "|r" })
            table.insert(stRows, { "Block:", cTag .. tostring(bPct) .. "|r" })
        elseif sidTmp == 66 then
            local pPct = d.isSelf and string.format("%.2f%%", GetParryChance() or 0) or (s.parry or "0%")
            local bPct = d.isSelf and string.format("%.2f%%", GetBlockChance() or 0) or (s.block or "0%")
            table.insert(stRows, { "Haste:", cTag .. tostring(s.haste or "0%") .. "|r" })
            table.insert(stRows, { "Mastery:", cTag .. tostring(s.mast or "0%") .. "|r" })
            table.insert(stRows, { "Parry / Block:", cTag .. tostring(pPct) .. " / " .. tostring(bPct) .. "|r" })
        elseif sidTmp == 104 or sidTmp == 268 then
            local dPct = d.isSelf and string.format("%.2f%%", GetDodgeChance() or 0) or (s.dodge or "0%")
            table.insert(stRows, { "Critical Strike:", cTag .. tostring(s.crit or "0%") .. "|r" })
            table.insert(stRows, { "Mastery:", cTag .. tostring(s.mast or "0%") .. "|r" })
            table.insert(stRows, { "Dodge:", cTag .. tostring(dPct) .. "|r" })
        else
            local secPool = {
                { key = "Crit", row = { "Critical Strike:", cTag .. tostring(s.crit or "0%") .. "|r" } },
                { key = "Haste", row = { "Haste:", cTag .. tostring(s.haste or "0%") .. "|r" } },
                { key = "Mastery", row = { "Mastery:", cTag .. tostring(s.mast or "0%") .. "|r" } },
            }
            table.sort(secPool, function(a, b)
                local pa = string.find(prioStr, a.key, 1, true) or 99
                local pb = string.find(prioStr, b.key, 1, true) or 99
                return pa < pb
            end)
            for _, item in ipairs(secPool) do table.insert(stRows, item.row) end
        end
    else
        f.StatsHeader:SetText("|cffffd100Inspection Summary|r |cffffae42(Verified Only)|r")
        local isReady = (sFil == sTot and eCur == eMax and (d.wrongArmor or 0) == 0 and mhI > 0)
        table.insert(stRows, { "Health (Live):", "|cff00ff00" .. tostring(s.hp or 0) .. "|r" })
        table.insert(stRows, { "Equipped iLvl:", TG.GetIlvlColor(d.ilvl or 0) .. tostring(d.ilvl or 0) .. "|r" })
        table.insert(stRows, { "PvE Readiness:", isReady and "|cff00ff00READY (100% Audit)|r" or "|cffff4444INCOMPLETE|r" })
        table.insert(stRows, { "|cffffae42[No TwinGear Detected]|r", "|cff888888Limited Inspect|r" })
        table.insert(stRows, { "|cffccccccPlayer has no TwinGear addon.|r", "" })
        table.insert(stRows, { "|cffaaaaaa100% live sync is unavailable:|r", "" })
        table.insert(stRows, { "|cff888888exact stats, raid kills, CMs &|r", "" })
        table.insert(stRows, { "|cff888888arena ratings require TwinGear.|r", "" })
    end

    for i = 1, 9 do
        local row = f.StatRows[i]
        if stRows[i] then row.L:SetWidth(stRows[i][2] == "" and 284 or 165); row.L:SetText(stRows[i][1]); row.R:SetText(stRows[i][2]); row:Show() else row:Hide() end
    end

    local sid = d.specID or s.specID or 0
    local info = TG.SPEC_DB and TG.SPEC_DB[sid]
    local gf = f.SpecGuideFrame
    if info and gf then
        gf.Header:SetText(hex .. info.name .. "|r")
        local _, race = UnitRace(d.unit or "player")
        local gLines = {}
        if info.hit then
            local reqH = (race == "Draenei") and (info.hit - 1.0) or info.hit
            table.insert(gLines, { string.format("Hit (%.1f%%):", reqH), d.isSynced and TG:FormatCapDiff(TG:ParsePct(s.hit), reqH, 340) or string.format("|cff00ccff%.1f%% Target Cap|r", reqH), { { "PvE Hit Cap:", reqH .. "%" }, "Reforge excess Hit into your top secondary stat." } })
        end
        if info.exp then
            local rExp = (race == "Human" or race == "Dwarf" or race == "Orc" or race == "Gnome")
            local reqE = rExp and (info.exp - 1.0) or info.exp
            table.insert(gLines, { string.format("Exp (%.1f%%):", reqE), d.isSynced and TG:FormatCapDiff(TG:ParsePct(s.exp), reqE, 340) or string.format("|cff00ccff%.1f%% Target Cap|r", reqE), { { "PvE Expertise Cap:", reqE .. "%" } } })
        end
        if info.bps and #info.bps > 0 then
            local hr = TG:GetAccurateHasteRating(d, s)
            local adj = {}
            for _, bp in ipairs(info.bps) do
                table.insert(adj, tostring((race == "Goblin") and math.floor((bp + 42500) / 1.01 - 42500) or bp))
            end
            table.insert(gLines, { "Haste BP:", d.isSynced and string.format("|cff00ff00%d|r |cffdcdcdc(%s)|r", hr, table.concat(adj, "/")) or string.format("|cff00ccff%s|r", table.concat(adj, " / ")), { { "Haste Breakpoints:", table.concat(adj, " / ") } } })
        end
        local sp = info.pvePrio:gsub("^Intellect > ",""):gsub("^Agility > ",""):gsub("^Strength > ",""):gsub("^Stamina > ",""):gsub("%(Breakpoint%)","(BP)"):gsub(" %(24%% Shatter Cap%)","")
        local secOnly = (info.pvePrio or ""):gsub("^Intellect > ", ""):gsub("^Agility > ", ""):gsub("^Strength > ", ""):gsub("^Stamina > ", "")
        while sp:find("^Hit") or sp:find("^Exp") or sp:find("^Stam") do sp = sp:gsub("^[^>]+>%s*", "", 1) end; sp = sp:gsub("%b()", ""):gsub("%s+>", " >"):gsub("Critical Strike", "Crit"):gsub("Mastery", "Mast"):gsub("Agility", "Agi"):gsub("Strength", "Str"):gsub("Stamina", "Stam"); table.insert(gLines, { "Sec. Priority:", "|cff66d9ff" .. sp .. "|r", { { "Stat Priority:", secOnly }, " ", "|cff00ff00Full How-to-Play Guide:|r |cffccccccClick |cffffd100[Guides & Tools]|r > |cff66ccffHow to Play (PvE)|r in the top bar for the complete MoP 5.4.8 guide (Stats, Breakpoints, Gems, Enchants, Talents, Opener, Rotation, AoE & CDs).|r" } })

        for i = 1, 4 do
            local r = gf.Rows[i]
            if gLines[i] then
                if gLines[i][1] == "Sec. Priority:" then r.L:SetWidth(68); r.R:SetWidth(216) else r.L:SetWidth(115); r.R:SetWidth(169) end; r.L:SetText("|cffffd100" .. gLines[i][1] .. "|r"); r.R:SetText(gLines[i][2])
                local guide = TG.GetSpecGuide and TG:GetSpecGuide(d.class, d.spec)
                r.tipTitle = (d.spec or "") .. " " .. (d.class or "") .. " — " .. (gLines[i][1]:gsub(":", ""))
                local lines = {}
                if gLines[i][3] then
                    for _, pair in ipairs(gLines[i][3]) do table.insert(lines, pair) end
                end
                if guide then
                    local lbl = gLines[i][1]
                    if lbl:find("Hit") or lbl:find("Exp") or lbl:find("Regen") then
                        table.insert(lines, { "Cap Formula:", "|cffffffff1% Hit / Exp = 340 Rating|r" })
                        table.insert(lines, { "Spec Cap:", "|cff00ff00" .. guide.cap .. "|r" })
                        table.insert(lines, { "Reforging:", "|cffffd100" .. guide.reforge .. "|r" })
                    elseif lbl:find("Haste") then
                        table.insert(lines, { "Breakpoints & Mechanics:", "|cffffffff" .. guide.haste .. "|r" })
                    elseif lbl:find("Priority") then
                        -- Clean compact tooltip; full guide lives in [How to Play]
                    end
                end
                if #lines > 0 then
                    r.tipLines = lines
                    TG:BindTooltip(r, "ANCHOR_LEFT")
                else
                    r.tipTitle = nil; r.tipLines = nil; r:SetScript("OnEnter", nil); r:SetScript("OnLeave", nil)
                end
                r:Show()
            else r:Hide() end
        end
        gf:Show()
    elseif gf then gf:Hide() end

    f.SyncNote.Txt:SetText(d.isSynced and (d and d.isSelf and "|cff00ff00[Local Character]|r |cff00ccff100% exact stats & progression.|r" or "|cff00ccff[Sync Active] 100% exact stats & progression.|r") or "|cffffae42[No TwinGear]|r |cffaaaaaa100% sync unavailable — showing verified data only.|r")

    local visIdx = 0
    for i, r in ipairs(f.GearRows) do
        local it = d.items and d.items[i]
        local hasIssue = it and not it.empty and (it.missGem or it.missBuckle or it.missEnch or it.isWrongArmor)
        if it and (not TG.EquipFilterIssues or hasIssue) then
            visIdx = visIdx + 1
            r:ClearAllPoints(); r:SetPoint("TOPLEFT", r:GetParent(), "TOPLEFT", 16, -20 - (visIdx * 21)); r:Show()
            if not it.empty then
                r.link = it.link; r.Slot:SetText(it.slotName); r.Icon:SetTexture(it.icon or "Interface\\Icons\\INV_Misc_QuestionMark"); r.Name:SetText(it.link)
                local iv = tonumber(it.ilvl) or 0
                r.ILvl:SetText(TG.GetIlvlColor(iv) .. iv .. "|r" .. (it.upg ~= "" and (" |cffffd100(" .. it.upg .. ")|r") or ""))
                local w = {}
                if it.isWrongArmor then table.insert(w, "|cffff3333Armor!|r") end
                if it.profTag then table.insert(w, "|cffd896ff[" .. it.profTag .. "]|r") end
                if it.isReforged then table.insert(w, "|cff00ccff[Ref]|r") end
                if it.missGem then table.insert(w, "|cffff3333Gem|r") end
                if it.missBuckle then table.insert(w, "|cffff3333Buckle|r") end
                if it.missEnch then table.insert(w, "|cffff3333Ench|r") end
                r.Status:SetText(#w > 0 and table.concat(w, " ") or "|cff00ff00OK|r")
            else
                local hideOH = false
                if it.slotName == "Off Hand" then
                    for _, mIt in ipairs(d.items or {}) do
                        if mIt.slotName == "Main Hand" and mIt.link then
                            local _, _, _, _, _, _, _, _, loc = GetItemInfo(mIt.link)
                            local isTG = (d.class == "WARRIOR" and d.specID == 72)
                            if (loc == "INVTYPE_2HWEAPON" and not isTG) or (d.class == "HUNTER" and (loc == "INVTYPE_RANGED" or loc == "INVTYPE_RANGEDRIGHT")) then
                                hideOH = true
                            end
                        end
                    end
                end
                if hideOH then r:Hide() else r.link = nil; r.Slot:SetText(it.slotName); r.Icon:SetTexture(nil); r.Name:SetText("|cff555555Empty|r"); r.ILvl:SetText(""); r.Status:SetText("") end
            end
        else r:Hide() end
    end
end

function TG:RefreshGroupList()
    local f = TG.Frame
    if not f or not f.GroupRows then return end
    local rawUnits = {}
    if IsInRaid() then
        for i = 1, GetNumGroupMembers() do table.insert(rawUnits, "raid" .. i) end
    else
        table.insert(rawUnits, "player")
        for i = 1, GetNumSubgroupMembers() do table.insert(rawUnits, "party" .. i) end
    end
    local entries = {}
    local sumILvl, scannedCount, tanks, heals, dps = 0, 0, 0, 0, 0
    for _, u in ipairs(rawUnits) do
        if UnitExists(u) then
            local name = GetUnitName(u, true)
            local short = UnitName(u)
            local c = TG.Cache[name] or (short and TG.Cache[short])
            local ilvl = (c and c.ilvl) or 0
            local role = (c and c.role) or (UnitGroupRolesAssigned and UnitGroupRolesAssigned(u)) or "DAMAGER"
            if role == "TANK" then tanks = tanks + 1 elseif role == "HEALER" then heals = heals + 1 else dps = dps + 1 end
            if ilvl > 0 then sumILvl = sumILvl + ilvl; scannedCount = scannedCount + 1 end
            table.insert(entries, { unit = u, name = name, ilvl = ilvl, role = role, cache = c })
        end
    end
    TG.GroupMaxScroll = math.max(0, (#entries * 24 + 10) - 308)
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
    for i, r in ipairs(f.GroupRows) do
        local e = entries[i]
        if e then
            local shortName = ShortName(e.name)
            local _, cls = UnitClass(e.unit)
            local cc = RAID_CLASS_COLORS[cls] or { r = 1, g = 1, b = 1 }
            local hex = string.format("|cff%02x%02x%02x", cc.r * 255, cc.g * 255, cc.b * 255)
            local c = e.cache
            r.playerName = e.name
            r.Name:SetText(string.format("|cff888888%d.|r %s%s%s|r", i, roleTags[e.role] or "", hex, shortName))
            r.tipTitle = hex .. shortName .. "|r"
            if c and c.ilvl and c.ilvl > 0 then
                r.__SpecCol:SetText("|cffffffff" .. (c.spec ~= "" and c.spec or "-") .. "|r")
                if TG.GroupScanMode == "PVP" then
                    local pCol = (c.pvp or 0) >= 14 and "|cff00ff00" or ((c.pvp or 0) >= 10 and "|cffffaa00" or "|cffff4444")
                    r.Sub:SetText(string.format("%s[%d/15 PvP Gear]|r", pCol, c.pvp or 0))
                else
                    local fl = c.hasFlask and "|cff00ff00Flask|r" or "|cffff4444No Flask|r"
                    local fd = c.hasFood and "|cff00ff00Food|r" or "|cffff4444No Food|r"
                    r.Sub:SetText("[" .. fl .. " / " .. fd .. "]")
                end
                local tierTag = ""
                if (c.pvp or 0) >= 8 then tierTag = string.format("|cffffae42[%d PvP]|r  ", c.pvp)
                elseif c.tiers and (c.tiers.T16 or 0) > 0 then tierTag = string.format("|cffa335ee[T16: %d/5]|r  ", c.tiers.T16) end
                local clk = (c.cloak ~= "None" and c.cloak ~= "Standard") and "|cffff8000[Leg]|r  " or ""
                local totalG = (c.missGems or 0) + (c.missBuckle and 1 or 0)
                local ge = (totalG == 0 and (c.missEnch or 0) == 0 and (c.wrongArmor or 0) == 0) and "|cff00ff00OK|r" or string.format("|cffff3333-%dG -%dE|r", totalG, c.missEnch or 0)
                r.Audit:SetText(tierTag .. clk .. ge)
                r.ILvl:SetText(TG.GetIlvlColor(c.ilvl) .. c.ilvl .. "|r |cffffffffiLvl|r")
                r.tipLines = {
                    { "Spec:", "|cffffffff" .. (c.spec or "-") .. "|r" },
                    { "Equipped iLvl:", TG.GetIlvlColor(c.ilvl) .. c.ilvl .. "|r" },
                    { "Sync Status:", c.isSynced and "|cff00ccffTwinGear Sync Active|r" or "|cff888888Gear Audit Only|r" },
                    "|cff00ccffLeft-Click to inspect gear|r",
                }
            elseif not UnitIsConnected(e.unit) then
                r.__SpecCol:SetText(""); r.ILvl:SetText("|cff666666Offline|r"); r.Sub:SetText(""); r.Audit:SetText("")
            else
                r.__SpecCol:SetText(""); r.ILvl:SetText("|cff888888Out of Range|r"); r.Sub:SetText(""); r.Audit:SetText("")
            end
        else
            r.playerName = nil; r.__SpecCol:SetText(""); r.Name:SetText(""); r.ILvl:SetText(""); r.Sub:SetText(""); r.Audit:SetText("")
        end
    end
    if not TG.IsScanningGroup then
        local comp = string.format("|cffff4d4d%d Tank|r  |cff00ff00%d Heal|r  |cff33aaff%d DPS|r", tanks, heals, dps)
        if scannedCount > 0 then
            local avg = math.floor((sumILvl / scannedCount) + 0.5)
            f.GroupAvgText:SetText(string.format("%s   |cffffd100Avg iLvl:|r %s%d|r (%d/%d)", comp, TG.GetIlvlColor(avg), avg, scannedCount, #entries))
        else
            f.GroupAvgText:SetText(comp .. "   |cffffd100Avg iLvl:|r |cff888888-|r")
        end
    end
end

function TG:RunGroupScan()
    if TG.IsScanningGroup then return end
    TG:ScanUnit("player", false)
    local units = {}
    if IsInRaid() then for i = 1, GetNumGroupMembers() do table.insert(units, "raid" .. i) end
    else for i = 1, GetNumSubgroupMembers() do table.insert(units, "party" .. i) end end
    local toScan = {}
    for _, u in ipairs(units) do
        if UnitExists(u) and not UnitIsUnit(u, "player") and UnitIsConnected(u) and CanInspect(u) then table.insert(toScan, u) end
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

function TG:ReportGroupToChat()
    local noFlask, noFood = {}, {}
    local units = {}
    if IsInRaid() then for i = 1, GetNumGroupMembers() do table.insert(units, "raid" .. i) end
    else table.insert(units, "player"); for i = 1, GetNumSubgroupMembers() do table.insert(units, "party" .. i) end end
    for _, u in ipairs(units) do
        if UnitExists(u) then
            local name = GetUnitName(u, true)
            local c = TG.Cache[name] or (UnitName(u) and TG.Cache[UnitName(u)])
            if c and c.ilvl and c.ilvl > 0 then
                if not c.hasFlask then table.insert(noFlask, ShortName(name)) end
                if not c.hasFood then table.insert(noFood, ShortName(name)) end
            end
        end
    end
    local chan = IsInRaid() and "RAID" or (IsInGroup() and "PARTY" or "SAY")
    if #noFlask == 0 and #noFood == 0 then SendChatMessage("[TwinGear] Raid Check: Everyone has Flask & Food!", chan); return end
    if #noFlask > 0 then SendChatMessage("[TwinGear] Missing Flask: " .. table.concat(noFlask, ", "), chan) end
    if #noFood > 0 then SendChatMessage("[TwinGear] Missing Food: " .. table.concat(noFood, ", "), chan) end
end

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
    local p4 = CreateFrame("Frame", nil, f); p4:SetAllPoints(); p4:Hide(); f.Page4 = p4
    local box = TG:CreateBox(p4, 848, 404); box:SetPoint("TOPLEFT", 16, -52)

    p4.Title = box:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    p4.Title:SetPoint("TOPLEFT", 16, -10); p4.Title:SetText("|cffffd100Currencies & Secondary Professions|r")
    local l1 = TG:CreateLine(box, 816, 0.35); l1:SetPoint("TOPLEFT", 16, -26)

    p4.Curr = box:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    p4.Curr:SetPoint("TOPLEFT", 16, -32); p4.Curr:SetWidth(816); p4.Curr:SetJustifyH("LEFT"); p4.Curr:SetSpacing(5)

    p4.WBTitle = box:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    p4.WBTitle:SetPoint("TOPLEFT", 16, -88); p4.WBTitle:SetText("|cffffd100Weekly World Bosses & Bonus Rolls|r")
    local l2 = TG:CreateLine(box, 816, 0.35); l2:SetPoint("TOPLEFT", 16, -104)

    p4.WBHeader = box:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    p4.WBHeader:SetPoint("TOPLEFT", 16, -110); p4.WBHeader:SetWidth(816); p4.WBHeader:SetJustifyH("LEFT")

    p4.AltTitle = box:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    p4.AltTitle:SetPoint("TOPLEFT", 16, -136); p4.AltTitle:SetText("|cffffd100Account Characters (Sorted by iLvl)|r")
    local l3 = TG:CreateLine(box, 816, 0.35); l3:SetPoint("TOPLEFT", 16, -152)

    local altCols = {
        { "Character / Spec", "LEFT", 16, 260 },
        { "Item Level", "LEFT", 286, 85 },
        { "Bosses / Seals", "LEFT", 382, 145 },
        { "Raid Progress", "LEFT", 538, 120 },
        { "Professions & Daily CDs", "RIGHT", -16, 170 },
    }
    for _, col in ipairs(altCols) do
        local fs = box:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        if col[2] == "LEFT" then fs:SetPoint("TOPLEFT", box, "TOPLEFT", col[3], -157)
        else fs:SetPoint("TOPRIGHT", box, "TOPRIGHT", col[3], -157) end
        fs:SetWidth(col[4]); fs:SetJustifyH(col[2]); fs:SetText("|cffffd100" .. col[1] .. "|r")
    end
    local l4 = TG:CreateLine(box, 816, 0.35); l4:SetPoint("TOPLEFT", 16, -172)

    local aScroll = CreateFrame("ScrollFrame", nil, box)
    aScroll:SetSize(816, 196); aScroll:SetPoint("TOPLEFT", 16, -177); aScroll:EnableMouseWheel(true)
    if aScroll.SetClipsChildren then aScroll:SetClipsChildren(true) end
    local aChild = CreateFrame("Frame", nil, aScroll); aChild:SetSize(816, 1100)
    aScroll:SetScrollChild(aChild)

    p4.AltRows = {}
    for i = 1, 50 do
        local row = CreateFrame("Button", nil, aChild)
        row:SetSize(816, 20); row:SetPoint("TOPLEFT", 0, -((i - 1) * 21))
        row.c1 = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); row.c1:SetPoint("LEFT", 0, 0); row.c1:SetWidth(260); row.c1:SetJustifyH("LEFT")
        row.c2 = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); row.c2:SetPoint("LEFT", 270, 0); row.c2:SetWidth(85); row.c2:SetJustifyH("LEFT")
        row.c3 = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); row.c3:SetPoint("LEFT", 366, 0); row.c3:SetWidth(145); row.c3:SetJustifyH("LEFT")
        row.c4 = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); row.c4:SetPoint("LEFT", 522, 0); row.c4:SetWidth(120); row.c4:SetJustifyH("LEFT")
        row.c5 = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); row.c5:SetPoint("RIGHT", 0, 0); row.c5:SetWidth(170); row.c5:SetJustifyH("RIGHT")
        TG:BindTooltip(row, "ANCHOR_RIGHT")
        p4.AltRows[i] = row
    end
    p4.AltChild = aChild
    aScroll:SetScript("OnMouseWheel", function(self, delta)
        local maxS = math.max(0, (p4.AltContentHeight or 196) - 196)
        self:SetVerticalScroll(math.max(0, math.min(maxS, self:GetVerticalScroll() - (delta * 30))))
    end)

    local l5 = TG:CreateLine(box, 816, 0.30); l5:SetPoint("BOTTOMLEFT", 16, 28)
    local h4 = box:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    h4:SetPoint("BOTTOMLEFT", 16, 9); h4:SetText("|cff888888Supports up to 50 account alts (Scroll with mouse wheel)|r")

    local clrAlts = TG:CreateBtn(box, "Clear Alts", 86, 20)
    clrAlts:SetPoint("BOTTOMRIGHT", -16, 5)
    clrAlts.tipTitle = "Clear Saved Alts"
    clrAlts.tipLines = {
        "Removes all saved characters from the account roster.",
        { "Note:", "|cff00ccffYour current character will be saved again automatically.|r" }
    }
    TG:BindTooltip(clrAlts, "ANCHOR_TOP")
    clrAlts:SetScript("OnClick", function()
        if SlashCmdList["TGCLEARALTS"] then SlashCmdList["TGCLEARALTS"]() end
    end)

    p4.ResetText = box:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    p4.ResetText:SetPoint("RIGHT", clrAlts, "LEFT", -12, 0)
end

function TG:RefreshPage4()
    local f = TG.Frame; if not f then return end
    TG:BuildPage4(f)
    if TG.CurrentData and TG.CurrentData.isSelf and TG.SaveCurrentAlt then TG:SaveCurrentAlt(TG.CurrentData) end
    local p4 = f.Page4

    local secToDaily = GetQuestResetTime and GetQuestResetTime() or 0
    if secToDaily > 0 and p4.ResetText then
        local wday = tonumber(date("%w", time() + secToDaily)) or 3
        local totalSec = secToDaily + (((3 - wday + 7) % 7) * 86400)
        p4.ResetText:SetText(string.format("|cff888888Weekly Reset:|r |cffffd100%dd %dh %dm|r", math.floor(totalSec / 86400), math.floor((totalSec % 86400) / 3600), math.floor((totalSec % 3600) / 60)))
    end

    local cParts = {}
    for _, item in ipairs(TG.GetMyCurrencies and TG:GetMyCurrencies() or {}) do
        local name, col, extra = item.label, "|cffaaaaaa", ""
        if item.id == 777 then name = "Timeless"; col = "|cff00e676"
        elseif item.id == 396 then name = "Valor"; col = "|cffffd100"; extra = string.format(" |cff999999(%d/%d)|r", math.floor((item.wk or 0)/100), math.floor((item.wkMax or 100000)/100))
        elseif item.id == 395 then name = "Justice"; col = "|cff33aaff"
        elseif item.id == 776 then name = "Seals"; col = "|cffa335ee"
        elseif item.id == 738 then name = "Charms"; col = "|cff00ccff" end
        table.insert(cParts, col .. name .. ":|r |cffffffff" .. item.amount .. "|r" .. extra)
    end
    local _, honCur = GetCurrencyInfo(392)
    local _, conqCur = GetCurrencyInfo(390)
    local secP = TG:GetSecondaryProfsString()
    p4.Curr:SetText(table.concat(cParts, " |cff555555•|r ") .. string.format("\n|cff66d9ffHonor:|r |cffffffff%d|r |cff555555•|r |cffffae42Conquest:|r |cffffffff%d|r", honCur or 0, conqCur or 0) .. (secP and ("\n|cffffd100Secondary Profs:|r  " .. secP) or ""))

    local wbParts = {}
    for _, w in ipairs(TG.GetMyWorldBosses and TG:GetMyWorldBosses() or {}) do
        table.insert(wbParts, "|cffcccccc" .. w.name:gsub("Sha of Anger", "Sha") .. ":|r " .. (w.killed and "|cffff4444Killed|r" or "|cff00ff00Open|r"))
    end
    p4.WBHeader:SetText(table.concat(wbParts, " |cff555555•|r "))

    local altList = {}
    for _, a in pairs((TwinGearDB and TwinGearDB.alts) or {}) do table.insert(altList, a) end
    table.sort(altList, function(x, y) return (x.ilvl or 0) > (y.ilvl or 0) end)

    for i = 1, 50 do
        local row = p4.AltRows[i]
        local a = altList[i]
        if row and a then
            row:Show()
            local cc = (RAID_CLASS_COLORS and a.classToken and RAID_CLASS_COLORS[a.classToken]) or { r = 1, g = 0.82, b = 0 }
            row.c1:SetText(string.format("|cff888888%d.|r |cff%02x%02x%02x%s|r |cff999999(%s, %d)|r", i, cc.r*255, cc.g*255, cc.b*255, a.name or "?", a.spec or "", a.level or 90))
            row.c2:SetText(TG.GetIlvlColor(a.ilvl or 0) .. tostring(a.ilvl or 0) .. "|r |cffffffffiLvl|r")
            local wbs = 0; for _, w in ipairs(a.wb or {}) do if w.killed then wbs = wbs + 1 end end
            row.c3:SetText(string.format("WB: %s%d/6|r |cff555555•|r |cffa335ee%d Seals|r", (wbs >= 6) and "|cffff4444" or "|cff00ff00", wbs, a.seals or 0))
            row.c4:SetText("|cff33aaff" .. (a.raid or "SoO 0/14") .. "|r")
            local pr = {}
            for _, x in ipairs(a.profs or {}) do table.insert(pr, "|cffcccccc" .. string.sub(x.name, 1, 4) .. "|r |cffffd100" .. (string.match(x.skill or "", "^(%d+)") or "") .. "|r") end
            row.c5:SetText(#pr > 0 and table.concat(pr, ", ") or "|cff777777No Profs|r")
            row.tipTitle = (a.name or "?") .. " (" .. tostring(a.ilvl or 0) .. " iLvl)"
            row.tipLines = { { "Spec:", a.spec or "-" }, { "Raid:", a.raid or "-" }, { "Warforged Seals:", tostring(a.seals or 0) } }
        elseif row then
            row:Hide()
        end
    end
    p4.AltContentHeight = math.max(196, #altList * 21 + 10)
    if p4.AltChild then p4.AltChild:SetHeight(p4.AltContentHeight) end
end

local uiInitHook = CreateFrame("Frame")
uiInitHook:RegisterEvent("PLAYER_ENTERING_WORLD")
uiInitHook:SetScript("OnEvent", function()
    if PaperDollFrame and not PaperDollFrame.tgCharBtn then
        local b = TG:CreateBtn(PaperDollFrame, "|cffffd100Twin|r|cff00ff00Gear|r", 68, 18)
        b:SetPoint("TOPRIGHT", CharacterFrame, "TOPRIGHT", -34, -4)
        b:SetScript("OnClick", function()
            if TG.Frame:IsShown() then TG.Frame:Hide()
            else TG.InspectUnit = "player"; TG:ScanUnit("player", true); TG.Frame:Show(); TG:SwitchTab(1) end
        end)
        PaperDollFrame.tgCharBtn = b
    end
    if not TwinGearMinimapButton then
        local btn = CreateFrame("Button", "TwinGearMinimapButton", UIParent)
        btn:SetSize(32, 32); btn:SetFrameStrata("MEDIUM")
    btn:SetToplevel(true); btn:SetFrameLevel(15)
        btn:RegisterForClicks("LeftButtonUp", "RightButtonUp"); btn:RegisterForDrag("LeftButton")
        local overlay = btn:CreateTexture(nil, "OVERLAY"); overlay:SetSize(54, 54); overlay:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder"); overlay:SetPoint("TOPLEFT")
        local icon = btn:CreateTexture(nil, "ARTWORK"); icon:SetSize(20, 20); icon:SetTexture("Interface\\Icons\\INV_Helmet_06"); icon:SetPoint("CENTER", 0, 1)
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
        btn:SetScript("OnClick", function(_, button)
            if not TG.Frame and TG.InitUI then TG:InitUI() end
            if button == "RightButton" then
                if TG.SetMiniMode then TG.SetMiniMode(false) end
                TG.Frame:Show()
                TG:SwitchTab(3)
                TG:RunGroupScan()
            else
                if TG.Frame:IsShown() then
                    TG.Frame:Hide()
                else
                    if TG.SetMiniMode then TG.SetMiniMode(true) end
                    TG.Frame:Show()
                    TG:ScanUnit("player", true)
                end
            end
        end)
        UpdatePos(); if TwinGearDB and TwinGearDB.hideMinimap then btn:Hide() else btn:Show() end
    end
end)
