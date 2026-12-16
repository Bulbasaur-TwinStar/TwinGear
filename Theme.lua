-- TwinGear 2.3.2 - Clean Symmetrical Slate & Gold Modern Theme
local _, TG = ...
if not TG then return end

local FLAT = "Interface\\ChatFrame\\ChatFrameBackground"
local TEX = "Interface\\AddOns\\TwinGear\\Textures\\"

local function ApplyModernBox(frame, bgR, bgG, bgB, bgA, brR, brG, brB, brA)
    if not frame then return end
    frame:SetBackdrop({
        bgFile = FLAT, edgeFile = FLAT, tile = false, edgeSize = 1,
        insets = { left = 1, right = 1, top = 1, bottom = 1 }
    })
    frame:SetBackdropColor(bgR, bgG, bgB, bgA)
    frame:SetBackdropBorderColor(brR, brG, brB, brA)
end

local function AddGeoCorner(parent, point, x, y, size, left, right, top, bottom)
    local t = parent:CreateTexture(nil, "OVERLAY", nil, 4)
    t:SetTexture(TEX .. "TG_ModernCorner")
    t:SetTexCoord(left, right, top, bottom)
    t:SetSize(size, size)
    t:SetPoint(point, parent, point, x, y)
    t:SetVertexColor(0.95, 0.78, 0.35, 1)
    return t
end

local function SkinButton(button)
    if not button or button.__TG_ModernSkinned then return end
    if button:GetObjectType() ~= "Button" then return end
    local label = button.GetFontString and button:GetFontString()
    if not label or not label:GetText() or button:GetWidth() < 42 then return end
    button.__TG_ModernSkinned = true

    for _, region in ipairs({ button:GetRegions() }) do
        if region:GetObjectType() == "Texture" then region:SetTexture(nil); region:Hide() end
    end
    if button.SetNormalTexture then button:SetNormalTexture("") end
    if button.SetPushedTexture then button:SetPushedTexture("") end
    if button.SetDisabledTexture then button:SetDisabledTexture("") end
    if button.SetHighlightTexture then button:SetHighlightTexture("") end

    ApplyModernBox(button, 0.08, 0.10, 0.15, 0.95, 0.75, 0.60, 0.25, 0.85)
    local hl = button:CreateTexture(nil, "HIGHLIGHT")
    hl:SetTexture(FLAT); hl:SetAllPoints(button); hl:SetVertexColor(0.85, 0.68, 0.28, 0.20)

    button:HookScript("OnMouseDown", function(self) self:SetBackdropColor(0.14, 0.17, 0.24, 1) end)
    button:HookScript("OnMouseUp", function(self) self:SetBackdropColor(0.08, 0.10, 0.15, 0.95) end)
    label:SetTextColor(1.0, 0.86, 0.45); label:SetShadowColor(0, 0, 0, 1); label:SetShadowOffset(1, -1)
end
TG.SkinButton = SkinButton

local function SkinAllButtonsInFrame(frame)
    if not frame or not frame.GetChildren then return end
    for _, child in ipairs({ frame:GetChildren() }) do SkinButton(child) end
end

local function CleanRow(row)
    if not row or row.__TG_ModernRow or row.__customHL then return end
    row.__TG_ModernRow = true
    for _, region in ipairs({ row:GetRegions() }) do
        if region:GetObjectType() == "Texture" and region ~= row.Icon then region:Hide() end
    end
    local hl = row:CreateTexture(nil, "HIGHLIGHT")
    hl:SetTexture(FLAT); hl:SetAllPoints(row); hl:SetVertexColor(0.85, 0.68, 0.28, 0.12)
end

local function SkinHistMenu()
    local f = TG.Frame or _G["TwinGearFrame"]
    local menu = f and f.HistMenu
    if not menu or menu.__TG_ModernMenu then return end
    menu.__TG_ModernMenu = true
    ApplyModernBox(menu, 0.06, 0.07, 0.11, 0.98, 0.82, 0.65, 0.28, 1)
end

local function SkinPage4() end

local function AlignColumnsSymmetrically()
    local f = TG.Frame or _G["TwinGearFrame"]
    if not f then return end
    if f.StatRows then
        for i, r in ipairs(f.StatRows) do
            r:ClearAllPoints()
            r:SetPoint("TOPLEFT", f.Page1, "TOPLEFT", 504, -54 - (i * 17))
            r:SetSize(212, 16)
            if r.L then
                r.L:ClearAllPoints()
                r.L:SetPoint("LEFT", r, "LEFT", 0, 0)
                r.L:SetWidth(115)
                r.L:SetJustifyH("LEFT")
            end
            if r.R then
                r.R:ClearAllPoints()
                r.R:SetPoint("RIGHT", r, "RIGHT", 0, 0)
                r.R:SetWidth(95)
                r.R:SetJustifyH("RIGHT")
            end
        end
    end
end

local function AdjustModelCamera()
    local f = TG.Frame or _G["TwinGearFrame"]
    local formID = GetShapeshiftFormID and GetShapeshiftFormID() or 0
    local isCat = (formID == 1)
    local isMoonkin = (formID == 31)
    local catY = (TwinGearDB and TwinGearDB.catOffsetY) or -0.2
    local px = isCat and -0.22 or -0.18
    local py = isCat and catY or (isMoonkin and 0.11 or 0)
    if f and f.Model then
        f.Model:SetPosition(px, py, -0.04)
        if f.Model.SetPortraitZoom then f.Model:SetPortraitZoom(0) end
    end
    if f and f.Page5 and f.Page5.Model then
        f.Page5.Model:SetPosition(px, py, -0.04)
        if f.Page5.Model.SetPortraitZoom then f.Page5.Model:SetPortraitZoom(0) end
    end
end

SLASH_TGCAT1 = "/tgcat"
SlashCmdList["TGCAT"] = function(msg)
    local val = tonumber(msg)
    if val then
        TwinGearDB = TwinGearDB or {}
        TwinGearDB.catOffsetY = val
        AdjustModelCamera()
        DEFAULT_CHAT_FRAME:AddMessage("|cffffd100TwinGear:|r Cat Form střed nastaven na |cff00ff00" .. val .. "|r")
    else
        DEFAULT_CHAT_FRAME:AddMessage("|cffffd100Použití:|r /tgcat -0.08  (záporné = doleva, kladné = doprava)")
    end
end

local sfWatcher = CreateFrame("Frame")
sfWatcher:RegisterEvent("UPDATE_SHAPESHIFT_FORM")
sfWatcher:SetScript("OnEvent", function()
    AdjustModelCamera()
    if TG.After then TG:After(0.05, AdjustModelCamera) end
end)

local function SkinTheme()
    local f = TG.Frame or _G["TwinGearFrame"]
    if not f then return end
    AlignColumnsSymmetrically()
    AdjustModelCamera()
    if f.__TG_ModernTheme then return end
    f.__TG_ModernTheme = true

    f:SetSize(740, 460)
    ApplyModernBox(f, 0.06, 0.07, 0.11, 0.96, 0.82, 0.65, 0.28, 0.95)

    AddGeoCorner(f, "TOPLEFT", -4, 4, 56, 0, 1, 0, 1)
    AddGeoCorner(f, "TOPRIGHT", 4, 4, 56, 1, 0, 0, 1)
    AddGeoCorner(f, "BOTTOMLEFT", -4, -4, 56, 0, 1, 1, 0)
    AddGeoCorner(f, "BOTTOMRIGHT", 4, -4, 56, 1, 0, 1, 0)
    if f.ConfirmDlg and not f.ConfirmDlg.__themed then
        f.ConfirmDlg.__themed = true
        ApplyModernBox(f.ConfirmDlg, 0.05, 0.06, 0.09, 0.98, 0.82, 0.65, 0.28, 0.95)
        AddGeoCorner(f.ConfirmDlg, "TOPLEFT", -3, 3, 28, 0, 1, 0, 1)
        AddGeoCorner(f.ConfirmDlg, "TOPRIGHT", 3, 3, 28, 1, 0, 0, 1)
        AddGeoCorner(f.ConfirmDlg, "BOTTOMLEFT", -3, -3, 28, 0, 1, 1, 0)
        AddGeoCorner(f.ConfirmDlg, "BOTTOMRIGHT", 3, -3, 28, 1, 0, 1, 0)
    end

    local crest = CreateFrame("Frame", nil, f)
    crest:SetSize(440, 46); crest:SetPoint("BOTTOM", f, "TOP", 0, 6); crest:SetFrameLevel(f:GetFrameLevel() + 4)
    crest:EnableMouse(true); crest:RegisterForDrag("LeftButton")
    crest:SetScript("OnDragStart", function() f:StartMoving() end)
    crest:SetScript("OnDragStop", function() f:StopMovingOrSizing() end)
    ApplyModernBox(crest, 0.06, 0.07, 0.11, 0.98, 0.82, 0.65, 0.28, 1)

    AddGeoCorner(crest, "TOPLEFT", -3, 3, 28, 0, 1, 0, 1)
    AddGeoCorner(crest, "TOPRIGHT", 3, 3, 28, 1, 0, 0, 1)
    AddGeoCorner(crest, "BOTTOMLEFT", -3, -3, 28, 0, 1, 1, 0)
    AddGeoCorner(crest, "BOTTOMRIGHT", 3, -3, 28, 1, 0, 1, 0)

    local topCrown = crest:CreateTexture(nil, "OVERLAY", nil, 5)
    topCrown:SetTexture(TEX .. "TG_ModernCrestTop"); topCrown:SetSize(440, 52); topCrown:SetPoint("BOTTOM", crest, "TOP", 0, -10)
    topCrown:SetVertexColor(1.0, 0.85, 0.45, 1)

    local gemHit = CreateFrame("Frame", nil, crest)
    gemHit:SetSize(140, 44)
    gemHit:SetPoint("BOTTOM", crest, "TOP", 0, -8)
    gemHit:EnableMouse(true)
    gemHit:RegisterForDrag("LeftButton")
    f:SetClampedToScreen(true)
    local function AttachSmoothDrag(handle)
        handle:EnableMouse(true)
        handle:RegisterForDrag()
        handle:SetScript("OnMouseDown", function(_, btn)
            if btn ~= "LeftButton" then return end
            local startX, startY = GetCursorPosition()
            local es = f:GetEffectiveScale() or 1
            local origX, origY = f:GetLeft(), f:GetTop()
            if not origX or not origY then return end
            f:ClearAllPoints()
            f:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", origX, origY)
            handle:SetScript("OnUpdate", function()
                local curX, curY = GetCursorPosition()
                local dx = (curX - startX) / es
                local dy = (curY - startY) / es
                f:ClearAllPoints()
                f:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", origX + dx, origY + dy)
            end)
        end)
        handle:SetScript("OnMouseUp", function()
            handle:SetScript("OnUpdate", nil)
        end)
    end
    AttachSmoothDrag(crest)
    AttachSmoothDrag(gemHit)
    AttachSmoothDrag(f)
    crest:Hide()

    if f.Title then f.Title:SetParent(f); f.Title:ClearAllPoints(); f.Title:SetPoint("TOP", f, "TOP", 0, -8) end
    if f.Sub then f.Sub:SetParent(f); f.Sub:ClearAllPoints(); f.Sub:SetPoint("TOP", f.Title, "BOTTOM", 0, -2) end

    local topLine = f:CreateTexture(nil, "ARTWORK"); topLine:SetTexture(FLAT)
    topLine:SetPoint("TOPLEFT", f, "TOPLEFT", 12, -40); topLine:SetPoint("TOPRIGHT", f, "TOPRIGHT", -12, -40); topLine:SetHeight(1)
    topLine:SetVertexColor(0.82, 0.65, 0.28, 0.35)

    local botLine = f:CreateTexture(nil, "ARTWORK"); botLine:SetTexture(FLAT)
    botLine:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 12, 45); botLine:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -12, 45); botLine:SetHeight(1)
    botLine:SetVertexColor(0.82, 0.65, 0.28, 0.35)

    if f.Page1 then
        local leftBox = CreateFrame("Frame", nil, f.Page1)
        leftBox:SetPoint("TOPLEFT", f.Page1, "TOPLEFT", 12, -46); leftBox:SetSize(236, 342); leftBox:SetFrameLevel(f.Page1:GetFrameLevel())
        ApplyModernBox(leftBox, 0.04, 0.05, 0.08, 0.65, 0.82, 0.65, 0.28, 0.25)

        local rightBox = CreateFrame("Frame", nil, f.Page1)
        rightBox:SetPoint("TOPLEFT", f.Page1, "TOPLEFT", 492, -46); rightBox:SetSize(236, 342); rightBox:SetFrameLevel(f.Page1:GetFrameLevel())
        ApplyModernBox(rightBox, 0.04, 0.05, 0.08, 0.65, 0.82, 0.65, 0.28, 0.25)

        if f.Model then f.Model:ClearAllPoints(); f.Model:SetPoint("TOPLEFT", f.Page1, "TOPLEFT", 252, -46); f.Model:SetSize(236, 342) end
    end

    if f.GearRows then for _, row in ipairs(f.GearRows) do row:SetWidth(700); CleanRow(row) end end
    for _, region in ipairs({ f:GetRegions() }) do
        if region:GetObjectType() == "FontString" and string.find(region:GetText() or "", "v%d+%.%d+%.%d+") then
            if not f.__TG_VerBadge then
                local badge = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
                badge:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -24, 13)
                badge:SetFrameLevel(f:GetFrameLevel() + 2)
                badge:EnableMouse(false)
                f.__TG_VerBadge = badge
                badge:Show()
            end
            region:Hide()
            f.__TG_VerBadge:SetText("|cffffd100Twin|r|cff00ff00Gear|r |cffffffffv2.3.2|r")
            local bFs = f.__TG_VerBadge:GetFontString(); local bw = (bFs and bFs:GetStringWidth() or 86) + 26; f.__TG_VerBadge:SetSize(98, 22); f.__TG_VerBadge:SetNormalFontObject("GameFontNormalSmall"); local vfs = f.__TG_VerBadge:GetFontString(); if vfs then vfs:SetFontObject("GameFontNormalSmall"); vfs:ClearAllPoints(); vfs:SetPoint("CENTER", 0, 0) end
        end
    end
    for _, child in ipairs({ f:GetChildren() }) do
        if child ~= f.__TG_VerBadge and child:GetObjectType() == "Button" and child:GetWidth() < 30 then
            local fs = child:GetFontString()
            local t = fs and fs:GetText() or ""
            local pt = child:GetPoint()
            if pt == "BOTTOMRIGHT" or t == "+" or t == "-" then
                child:Hide()
            end
        end
    end

    if not f.__TG_CornerGrip then
        local grip = CreateFrame("Frame", nil, f)
        grip:SetSize(48, 48)
        grip:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", 4, -4)
        grip:SetFrameLevel(f:GetFrameLevel() + 12)
        grip:EnableMouse(true)

        local hint = grip:CreateTexture(nil, "HIGHLIGHT")
        hint:SetTexture(TEX .. "TG_ModernCorner")
        hint:SetTexCoord(1, 0, 1, 0)
        hint:SetSize(56, 56)
        hint:SetPoint("BOTTOMRIGHT", grip, "BOTTOMRIGHT", 0, 0)
        hint:SetBlendMode("ADD")
        hint:SetVertexColor(0.25, 0.88, 1.0, 1.0)

        grip:SetScript("OnEnter", function()
            GameTooltip:SetOwner(grip, "ANCHOR_TOPLEFT")
            GameTooltip:SetText("|cffffd100Resize Window|r")
            GameTooltip:AddLine("Hold Left-Click & drag to scale", 0.90, 0.90, 0.90)
            GameTooltip:Show()
        end)
        grip:SetScript("OnLeave", function() GameTooltip:Hide() end)

        grip:SetScript("OnMouseDown", function(_, btn)
            if btn ~= "LeftButton" then return end
            local startX, startY = GetCursorPosition()
            local startScale = f:GetScale() or 1
            local baseW = f:GetWidth() or 740
            grip:SetScript("OnUpdate", function()
                local curX, curY = GetCursorPosition()
                local delta = ((curX - startX) - (curY - startY)) * 0.8
                local newScale = math.max(0.65, math.min(1.45, startScale + (delta / baseW)))
                f:SetScale(newScale)
                if TwinGearDB then TwinGearDB.scale = newScale end
            end)
        end)
        grip:SetScript("OnMouseUp", function()
            grip:SetScript("OnUpdate", nil)
        end)
        f.__TG_CornerGrip = grip
    end

    -- Sjednoceni vsech tlacitek a zvyrazneni vsech 4 spodnich zalozek + History + odezva Link/Re-Scan
    local function UpdateTabHighlight()
        local pages = { f.Page1, f.Page2, f.Page3, f.Page4, f.Page5 }
        local bottomTabs = {}
        local fBot = f:GetBottom() or 0
        for _, child in ipairs({ f:GetChildren() }) do
            if child:GetObjectType() == "Button" and child ~= f.__TG_VerBadge then
                local cBot = child:GetBottom() or 9999
                local fs = child:GetFontString()
                local raw = (fs and fs:GetText() or ""):gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
                if (cBot - fBot) >= 0 and (cBot - fBot) < 35 and child:GetWidth() > 42 then
                    table.insert(bottomTabs, { btn = child, left = child:GetLeft() or 0 })
                elseif string.find(raw, "History", 1, true) then
                    local menuOpen = f.HistMenu and f.HistMenu:IsShown()
                    if menuOpen then
                        child:SetBackdropColor(0.22, 0.17, 0.06, 1.0)
                        child:SetBackdropBorderColor(1.0, 0.85, 0.25, 1.0)
                    else
                        child:SetBackdropColor(0.08, 0.10, 0.15, 0.95)
                        child:SetBackdropBorderColor(0.75, 0.60, 0.25, 0.45)
                    end
                    if not child.__TG_HistHooked then
                        child.__TG_HistHooked = true
                        child:HookScript("OnClick", function()
                            if TG.After then TG:After(0.02, UpdateTabHighlight) else UpdateTabHighlight() end
                        end)
                    end
                else
                    if not child.__TG_Flashing and not child.__TG_KeepRed then
                        child:SetBackdropColor(0.08, 0.10, 0.15, 0.95)
                        child:SetBackdropBorderColor(0.75, 0.60, 0.25, 0.45)
                    end
                    if not child.__TG_ActionHooked then
                        child.__TG_ActionHooked = true
                        child:HookScript("OnClick", function(self)
                            self.__TG_Flashing = true
                            self:SetBackdropColor(0.22, 0.17, 0.06, 1.0)
                            self:SetBackdropBorderColor(1.0, 0.85, 0.25, 1.0)
                            if TG.After then
                                TG:After(0.35, function()
                                    self.__TG_Flashing = false
                                    UpdateTabHighlight()
                                end)
                            end
                        end)
                    end
                end
            end
        end
        table.sort(bottomTabs, function(a, b) return a.left < b.left end)
        local curX = 24
        for idx, item in ipairs(bottomTabs) do
            local tFs = item.btn:GetFontString()
            local tw = (tFs and tFs:GetStringWidth() or 40) + 22
            item.btn:SetSize(tw, 22)
            item.btn:ClearAllPoints()
            item.btn:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", curX, 13)
            curX = curX + tw + 6
            local active = pages[idx] and pages[idx]:IsShown()
            if active then
                item.btn:SetBackdropColor(0.22, 0.17, 0.06, 1.0)
                item.btn:SetBackdropBorderColor(1.0, 0.85, 0.25, 1.0)
            else
                item.btn:SetBackdropColor(0.08, 0.10, 0.15, 0.95)
                item.btn:SetBackdropBorderColor(0.75, 0.60, 0.25, 0.45)
            end
            if not item.btn.__TG_ClickHooked then
                item.btn.__TG_ClickHooked = true
                item.btn:HookScript("OnClick", function()
                    if TG.After then TG:After(0.02, UpdateTabHighlight) else UpdateTabHighlight() end
                end)
            end
        end
        for _, p in ipairs(pages) do
            if p and not p.__TG_TabHooked then
                p.__TG_TabHooked = true
                p:HookScript("OnShow", UpdateTabHighlight)
            end
        end
    end
    f.__TG_UpdateTabs = UpdateTabHighlight
    UpdateTabHighlight()

    SkinHistMenu(); AlignColumnsSymmetrically(); AdjustModelCamera()
end

hooksecurefunc(TG, "InitUI", function() SkinTheme(); if TG.Frame then TG.Frame:HookScript("OnShow", SkinTheme) end end)
if TG.UpdateUI then hooksecurefunc(TG, "UpdateUI", function() if SkinPage4 then  end; AlignColumnsSymmetrically(); AdjustModelCamera(); if TG.After then TG:After(0.05, AlignColumnsSymmetrically) end end) end
if TG.RefreshModel and AdjustModelCamera then hooksecurefunc(TG, "RefreshModel", AdjustModelCamera) end
if TG.ApplyUnitModel and AdjustModelCamera then hooksecurefunc(TG, "ApplyUnitModel", AdjustModelCamera) end
if TG.BuildPage4 then hooksecurefunc(TG, "BuildPage4", function() if TG.Frame and TG.Frame.__TG_UpdateTabs then TG.Frame.__TG_UpdateTabs() end end) end
if TG.ToggleHistoryMenu then hooksecurefunc(TG, "ToggleHistoryMenu", SkinHistMenu) end
SkinTheme()
