local _, TG = ...
if not TG then return end
TG.FLAT = "Interface\\ChatFrame\\ChatFrameBackground"
TG.TEX  = "Interface\\AddOns\\TwinGear\\Textures\\"

function TG:AddSmartTooltipLine(tip, label, val, lr, lg, lb, vr, vg, vb)
    val = tostring(val or "")
    local clean = val:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
    local colorCode = string.match(val, "^(|c%x%x%x%x%x%x%x%x)")
    local goldLabel = "|cffe6cc80" .. tostring(label or "") .. "|r"

    if string.find(clean, " | ", 1, true) then
        tip:AddLine(goldLabel)
        for part in string.gmatch(clean, "([^|]+)") do
            local trimmed = part:match("^%s*(.-)%s*$")
            if trimmed ~= "" then
                trimmed = trimmed
                    :gsub("^Meta:", "|cffffd100Meta:|r")
                    :gsub("^Red:", "|cffff5555Red:|r")
                    :gsub("^Yellow:", "|cffffe033Yellow:|r")
                    :gsub("^Blue:", "|cff4da6ffBlue:|r")
                tip:AddLine("  |cff888888•|r |cffffffff" .. trimmed .. "|r", 1, 1, 1, true)
            end
        end
    elseif #clean > 30 then
        local cStart = colorCode or "|cffffffff"
        tip:AddLine(goldLabel .. " " .. cStart .. clean .. "|r", 1, 1, 1, true)
    else
        tip:AddDoubleLine(goldLabel, val, 0.9, 0.8, 0.5, vr or 1, vg or 1, vb or 1)
    end
end

function TG:CreateBox(parent, w, h, alpha)
    local box = CreateFrame("Frame", nil, parent)
    if w and h then box:SetSize(w, h) end
    box:SetBackdrop({
        bgFile = TG.FLAT, edgeFile = TG.FLAT, tile = false, edgeSize = 1,
        insets = { left = 1, right = 1, top = 1, bottom = 1 }
    })
    box:SetBackdropColor(0.04, 0.05, 0.08, alpha or 0.74)
    box:SetBackdropBorderColor(0.82, 0.65, 0.28, 0.36)
    return box
end

function TG:AddCorners(parent, size, offset)
    parent.__corners = parent.__corners or {}
    parent.__corners = parent.__corners or {}
    size = size or 52
    offset = offset or 4
    local corners = {
        { "TOPLEFT",     -offset,  offset, 0, 1, 0, 1 },
        { "TOPRIGHT",     offset,  offset, 1, 0, 0, 1 },
        { "BOTTOMLEFT",  -offset, -offset, 0, 1, 1, 0 },
        { "BOTTOMRIGHT",  offset, -offset, 1, 0, 1, 0 },
    }
    for _, c in ipairs(corners) do
        local t = parent:CreateTexture(nil, "OVERLAY", nil, 4)
    table.insert(parent.__corners, t)
        t:SetTexture(TG.TEX .. "TG_ModernCorner")
        t:SetTexCoord(c[4], c[5], c[6], c[7])
        t:SetSize(size, size)
        t:SetPoint(c[1], parent, c[1], c[2], c[3])
        t:SetVertexColor(0.95, 0.78, 0.35, 1)
    end
end
function TG:CreateLine(parent, w, a)
    local ln = parent:CreateTexture(nil, "ARTWORK")
    ln:SetTexture(TG.FLAT)
    ln:SetSize(w or 284, 1)
    ln:SetVertexColor(0.82, 0.65, 0.28, a or 0.36)
    return ln
end

function TG:CreateHeader(parent, text, x, y, w)
    local h = parent:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    h:SetPoint("TOPLEFT", parent, "TOPLEFT", x, y)
    h:SetText("|cffffd100" .. text .. "|r")
    local ln = TG:CreateLine(parent, w or 284, 0.36)
    ln:SetPoint("TOPLEFT", parent, "TOPLEFT", x, y - 16)
    return h, ln
end

function TG:CreateBtn(parent, text, w, h)
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(w or 76, h or 22)
    b:SetBackdrop({
        bgFile = TG.FLAT, edgeFile = TG.FLAT, tile = false, edgeSize = 1,
        insets = { left = 1, right = 1, top = 1, bottom = 1 }
    })
    b:SetBackdropColor(0.06, 0.08, 0.13, 0.98)
    b:SetBackdropBorderColor(0.85, 0.68, 0.28, 0.85)

    local glow = b:CreateTexture(nil, "BACKGROUND")
    glow:SetTexture(TG.FLAT)
    glow:SetPoint("TOPLEFT", 1, -1); glow:SetPoint("BOTTOMRIGHT", -1, 1)
    glow:SetVertexColor(0.95, 0.75, 0.22, 0.0)
    b.Glow = glow

    local fs = b:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    fs:SetPoint("CENTER", 0, 0)
    fs:SetText(text or "")
    fs:SetTextColor(0.95, 0.82, 0.42)
    b.Label = fs
    b.SetText = function(self, t) self.Label:SetText(t) end
    b.GetText = function(self) return self.Label:GetText() end

    b.SetActive = function(self, active)
        self.__isActive = active
        if active then
            self:SetBackdropColor(0.22, 0.16, 0.05, 1.0)
            self:SetBackdropBorderColor(1.0, 0.86, 0.30, 1.0)
            self.Glow:SetVertexColor(0.95, 0.75, 0.22, 0.22)
            self.Label:SetTextColor(1.0, 0.96, 0.74)
        else
            self:SetBackdropColor(0.06, 0.08, 0.13, 0.98)
            self:SetBackdropBorderColor(0.85, 0.68, 0.28, 0.85)
            self.Glow:SetVertexColor(0.95, 0.75, 0.22, 0.0)
            self.Label:SetTextColor(1.0, 0.86, 0.45)
        end
    end

    b:HookScript("OnMouseDown", function(self)
        self:SetBackdropColor(0.28, 0.21, 0.07, 1.0)
        self:SetBackdropBorderColor(1.0, 0.90, 0.38, 1.0)
        self.Glow:SetVertexColor(0.95, 0.75, 0.22, 0.28)
    end)
    b:HookScript("OnMouseUp", function(self)
        self:SetActive(self.__isActive)
    end)
    return b
end

function TG:BindTooltip(frame, anchor)
    if not frame or frame.__tgTip then return end
    frame.__tgTip = true
    frame:EnableMouse(true)
    frame:SetScript("OnEnter", function(self)
        if not self.tipTitle and (not self.tipLines or #self.tipLines == 0) then return end
        GameTooltip:SetOwner(self, anchor or "ANCHOR_RIGHT")
        GameTooltip:SetFrameStrata("TOOLTIP")
        if self.tipTitle then GameTooltip:AddLine("|cffffd100" .. self.tipTitle .. "|r") end
        for _, ln in ipairs(self.tipLines or {}) do
            if type(ln) == "table" and ln[2] then
                TG:AddSmartTooltipLine(GameTooltip, ln[1], ln[2], 0.85, 0.85, 0.85, 1, 1, 1)
            else
                GameTooltip:AddLine(type(ln) == "table" and ln[1] or ln, 0.90, 0.90, 0.90, true)
            end
        end
        GameTooltip:Show()
    end)
    frame:SetScript("OnLeave", function() GameTooltip:Hide() end)
end

function TG:CreateStatRow(parent, x, y, w)
    w = w or 284
    local r = CreateFrame("Button", nil, parent)
    r:SetSize(w, 17)
    r:SetPoint("TOPLEFT", parent, "TOPLEFT", x, y)
    r.L = r:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    r.L:SetPoint("LEFT", r, "LEFT", 0, 0)
    r.L:SetWidth(145); r.L:SetJustifyH("LEFT"); r.L:SetWordWrap(false)
    r.R = r:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    r.R:SetPoint("RIGHT", r, "RIGHT", 0, 0)
    r.R:SetWidth(w - 148); r.R:SetJustifyH("RIGHT"); r.R:SetWordWrap(false)
    TG:BindTooltip(r, "ANCHOR_RIGHT")
    return r
end
