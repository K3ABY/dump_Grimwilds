-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local ProximityPromptService = game:GetService("ProximityPromptService");
local RunService = game:GetService("RunService");
local TextService = game:GetService("TextService");
local InputMode = require(game:GetService("ReplicatedStorage"):WaitForChild("InputMode"));
local UDim2_fromOffset_ret = UDim2.fromOffset(960, 796);
local UDim2_fromOffset_ret2 = UDim2.fromOffset(960, 810);
local TweenInfo_new_ret = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret4 = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local TweenInfo_new_ret5 = TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret6 = TweenInfo.new(0.38, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret7 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local Color3_fromRGB_ret = Color3.fromRGB(255, 244, 222);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret2 = Color3.fromRGB(201, 192, 168);
local Color3_fromRGB_ret3 = Color3.fromRGB(236, 226, 200);
local u1 = {
    [Enum.KeyCode.Return] = "ENTER",
    [Enum.KeyCode.Space] = "SPACE",
    [Enum.KeyCode.LeftShift] = "SHIFT",
    [Enum.KeyCode.Tab] = "TAB",
    [Enum.KeyCode.One] = "1",
    [Enum.KeyCode.Two] = "2",
    [Enum.KeyCode.Three] = "3",
    [Enum.KeyCode.Four] = "4",
    [Enum.KeyCode.Five] = "5"
};
local u2 = {};

local function measure(p3, p4) -- Line: 37
    -- upvalues: u2 (copy), TextService (copy)
    local v5 = p4 .. "|" .. p3.TextSize;

    if u2[v5] then
        return u2[v5];
    end;

    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
    GetTextBoundsParams.Text = p4;
    GetTextBoundsParams.Font = p3.FontFace;
    GetTextBoundsParams.Size = p3.TextSize;
    GetTextBoundsParams.Width = 4000;
    local success, result = pcall(function() -- Line: 47
        -- upvalues: TextService (ref), GetTextBoundsParams (copy)
        return TextService:GetTextBoundsAsync(GetTextBoundsParams);
    end);
    local v6 = success and result.X or #p4 * 13;
    u2[v5] = v6;

    return v6;
end;

local function cleanText(p7) -- Line: 55
    local v8 = tostring(p7 or ""):gsub("^%s*%b[]%s*", ""):gsub("^[Tt]o%s+", "");

    return (v8 == "" and "Interact" or v8):gsub("^%l", string.upper);
end;

local u9 = {};
u9.__index = u9;

function u9.new(p10, p11, p12) -- Line: 69
    -- upvalues: u9 (copy), UDim2_fromOffset_ret (copy), UDim2_fromOffset_ret2 (copy), ProximityPromptService (copy), UserInputService (copy)
    local u13 = setmetatable({}, u9);
    u13.Ui = p10;
    u13.Root = p10.MainUI.UI:WaitForChild(p11 or "Interaction");
    u13.RestPosition = UDim2_fromOffset_ret + UDim2.fromOffset(0, p12 or 0);
    u13.RisePosition = UDim2_fromOffset_ret2 + UDim2.fromOffset(0, p12 or 0);
    u13.Frame = u13.Root:WaitForChild("Prompt");
    u13.Tag = u13.Frame.Tag;
    u13.Action = u13.Tag.Action;
    u13.Medal = u13.Frame.Medal;
    u13.Key = u13.Medal.Key;
    u13.Glow = u13.Medal.Glow;
    u13.Sounds = u13.Root:FindFirstChild("Sounds");
    u13.Shown = false;
    u13.Owner = nil;
    u13.Text = "";
    u13.Suppressed = {};
    u13.Fades = {};
    u13.Token = 0;
    u13.AlphaValue = Instance.new("NumberValue");
    u13.Boost = Instance.new("NumberValue");
    u13:CollectFades();
    u13:ApplyAlpha(0);
    u13.Root.Visible = false;
    u13.AlphaValue.Changed:Connect(function(p14) -- Line: 93
        -- upvalues: u13 (copy)
        u13:ApplyAlpha(p14);
    end);
    u13.HoldFill = u13.Medal:FindFirstChild("Hold");
    local Hit = u13.Frame.Hit;
    Hit.Activated:Connect(function() -- Line: 98
        -- upvalues: u13 (copy)
        local Owner = u13.Owner;

        if Owner and Owner.HoldDuration > 0 then
            return;
        end;

        u13:Trigger();
    end);
    Hit.MouseButton1Down:Connect(function() -- Line: 103
        -- upvalues: u13 (copy)
        u13:BeginClickHold();
    end);
    Hit.MouseButton1Up:Connect(function() -- Line: 106
        -- upvalues: u13 (copy)
        u13:EndClickHold();
    end);
    Hit.MouseEnter:Connect(function() -- Line: 109
        -- upvalues: u13 (copy)
        u13:SetHover(true);
    end);
    Hit.MouseLeave:Connect(function() -- Line: 112
        -- upvalues: u13 (copy)
        u13:SetHover(false);
        u13:EndClickHold();
    end);
    ProximityPromptService.PromptTriggered:Connect(function(p15) -- Line: 116
        -- upvalues: u13 (copy)
        if p15 == u13.Owner then
            u13:Press();
        end;

        u13:ResetHoldFill();
    end);
    ProximityPromptService.PromptButtonHoldBegan:Connect(function(p16) -- Line: 122
        -- upvalues: u13 (copy)
        if p16 == u13.Owner and p16.HoldDuration > 0 then
            u13:BeginHoldFill(p16.HoldDuration);
        end;
    end);
    ProximityPromptService.PromptButtonHoldEnded:Connect(function(p17) -- Line: 127
        -- upvalues: u13 (copy)
        if p17 == u13.Owner then
            u13:ResetHoldFill();
        end;
    end);
    UserInputService.LastInputTypeChanged:Connect(function() -- Line: 132
        -- upvalues: u13 (copy)
        if u13.Owner then
            u13:RefreshKey();
        end;
    end);
    p10.MainUI:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 137
        -- upvalues: u13 (copy)
        u13:Scale();
    end);
    u13:Scale();
    u13:SetLabel(u13.Action.Text);
    local UI = p10.MainUI.UI;
    local Camp = UI:FindFirstChild("Camp");
    local v18;

    if Camp then
        v18 = Camp:FindFirstChild("Coach");
    else
        v18 = Camp;
    end;

    if v18 then
        u13:WatchOverlay("Coach", { Camp, v18 });
    end;

    local InventoryUI = UI:FindFirstChild("InventoryUI");

    if InventoryUI then
        u13:WatchOverlay("Inventory", { InventoryUI });
    end;

    return u13;
end;

function u9.WatchOverlay(u19, u20, u21) -- Line: 155
    local function update() -- Line: 156
        -- upvalues: u21 (copy), u19 (copy), u20 (copy)
        local v22 = true;

        for _, v in u21 do
            if not v.Visible then
                v22 = false;
                break;
            end;
        end;

        u19:Suppress(u20, v22);
    end;

    for _, v in u21 do
        v:GetPropertyChangedSignal("Visible"):Connect(update);
    end;

    local v23 = true;

    for _, v in u21 do
        if not v.Visible then
            v23 = false;
            break;
        end;
    end;

    u19:Suppress(u20, v23);
end;

function u9.CollectFades(p24) -- Line: 172
    for _, descendant in p24.Frame:GetDescendants() do
        if descendant ~= p24.Glow and (descendant.Name ~= "Flash" and descendant.Name ~= "Shadow") then
            if descendant:IsA("ImageLabel") then
                table.insert(p24.Fades, { descendant, "ImageTransparency", descendant.ImageTransparency });
            elseif descendant:IsA("TextLabel") then
                table.insert(p24.Fades, { descendant, "TextTransparency", descendant.TextTransparency });
            elseif descendant:IsA("UIStroke") then
                table.insert(p24.Fades, { descendant, "Transparency", descendant.Transparency });
            elseif descendant:IsA("Frame") and descendant.BackgroundTransparency < 1 then
                table.insert(p24.Fades, { descendant, "BackgroundTransparency", descendant.BackgroundTransparency });
            end;
        end;
    end;

    local Shadow = p24.Frame:FindFirstChild("Shadow");

    if Shadow then
        table.insert(p24.Fades, { Shadow, "ImageTransparency", Shadow.ImageTransparency });
    end;
end;

function u9.ApplyAlpha(p25, p26) -- Line: 193
    for _, v in p25.Fades do
        v[1][v[2]] = 1 - (1 - v[3]) * p26;
    end;

    p25:StepGlow();
end;

function u9.StepGlow(p27) -- Line: 200
    local v28 = os.clock() * 2.6;
    local v29 = math.sin(v28) * 0.07 + 0.6 - p27.Boost.Value;
    p27.Glow.ImageTransparency = 1 - (1 - math.clamp(v29, 0, 1)) * p27.AlphaValue.Value;
end;

function u9.StartGlow(u30) -- Line: 205
    -- upvalues: RunService (copy)
    if u30.GlowConnection then
        return;
    end;

    u30.GlowConnection = RunService.Heartbeat:Connect(function() -- Line: 207
        -- upvalues: u30 (copy)
        if u30.Root.Visible then
            u30:StepGlow();

            return;
        end;

        u30.GlowConnection:Disconnect();
        u30.GlowConnection = nil;
    end);
end;

function u9.Scale(p31) -- Line: 217
    local AbsoluteSize = p31.Ui.MainUI.AbsoluteSize;

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        return;
    end;

    local HudScale = p31.Root.HudScale;
    local math_min_ret = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
    HudScale.Scale = math.clamp(math_min_ret, 0.5, 1.25);
end;

function u9.Play(p32, p33) -- Line: 223
    local v34 = p32.Sounds and p32.Sounds:FindFirstChild(p33);

    if v34 then
        v34:Play();
    end;
end;

function u9.GetInputMode(p35) -- Line: 230
    -- upvalues: InputMode (copy), UserInputService (copy)
    local v36 = InputMode.Get();

    if v36 == "Gamepad" or v36 == "Touch" then
        return v36;
    end;

    local LastInputType = UserInputService:GetLastInputType();

    return LastInputType == Enum.UserInputType.Touch and "Touch" or (string.find(LastInputType.Name, "Gamepad") and "Gamepad" or (UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and "Touch" or "Keyboard"));
end;

function u9.RefreshKey(p37) -- Line: 248
    -- upvalues: InputMode (copy), u1 (copy)
    local Owner = p37.Owner;
    local InputMode2 = p37:GetInputMode();
    local v38;

    if InputMode2 == "Touch" then
        v38 = "TAP";
    elseif InputMode2 == "Gamepad" then
        v38 = InputMode.ButtonName(Owner and Owner.GamepadKeyCode or Enum.KeyCode.ButtonX);
    else
        local v39 = Owner and Owner.KeyboardKeyCode or Enum.KeyCode.E;
        v38 = u1[v39] or string.upper(v39.Name);
    end;

    p37.Key.Text = v38;
    p37.Key.TextSize = #v38 <= 1 and 28 or (#v38 <= 3 and 16 or 12);
end;

function u9.SetLabel(p40, p41, p42) -- Line: 265
    -- upvalues: measure (copy), TweenService (copy), TweenInfo_new_ret7 (copy), TweenInfo_new_ret6 (copy)
    local v43 = tostring(p41 or ""):gsub("^%s*%b[]%s*", ""):gsub("^[Tt]o%s+", "");
    local v44 = (v43 == "" and "Interact" or v43):gsub("^%l", string.upper);

    if v44 == p40.Text then
        return;
    end;

    p40.Text = v44;
    local v45 = measure(p40.Action, v44);
    local v46 = math.ceil(v45) + 60;
    p40.Action.Text = v44;
    p40.Tag.Size = UDim2.fromOffset(v46, 46);
    p40.Frame.Size = UDim2.fromOffset(v46 + 40, 64);

    if p42 and p40.Shown then
        p40.Action.Position = UDim2.fromOffset(36, 7);
        TweenService:Create(p40.Action, TweenInfo_new_ret7, {
            Position = UDim2.fromOffset(36, 0)
        }):Play();
        local Flash = p40.Tag.Flash;
        Flash.BackgroundTransparency = 0.75;
        TweenService:Create(Flash, TweenInfo_new_ret6, {
            BackgroundTransparency = 1
        }):Play();
    end;
end;

function u9.WatchOwner(u47, u48) -- Line: 282
    if u47.OwnerConnection then
        u47.OwnerConnection:Disconnect();
        u47.OwnerConnection = nil;
    end;

    if not u48 then
        return;
    end;

    u47.OwnerConnection = u48.AncestryChanged:Connect(function() -- Line: 288
        -- upvalues: u48 (copy), u47 (copy)
        if not u48:IsDescendantOf(workspace) then
            u47:Hide(u48);
        end;
    end);
end;

function u9.Show(p49, p50, p51) -- Line: 295
    if p50 ~= p49.Owner then
        p49.Owner = p50;
        p49:WatchOwner(p50);
    end;

    p49:SetLabel(p51, true);
    p49:RefreshKey();
    p49:Refresh();
end;

function u9.SetText(p52, p53, p54) -- Line: 305
    if p53 and p53 ~= p52.Owner then
        return;
    end;

    p52:SetLabel(p54, true);
end;

function u9.Hide(p55, p56) -- Line: 310
    if p56 and p56 ~= p55.Owner then
        return;
    end;

    p55:EndClickHold();
    p55:ResetHoldFill();
    p55.Owner = nil;
    p55:WatchOwner(nil);
    p55:Refresh();
end;

function u9.Suppress(p57, p58, p59) -- Line: 319
    p57.Suppressed[p58] = p59 and true or nil;
    p57:Refresh();
end;

function u9.Refresh(p60) -- Line: 324
    local v61;

    if p60.Owner == nil then
        v61 = false;
    else
        v61 = next(p60.Suppressed) == nil;
    end;

    if v61 and not p60.Shown then
        p60:AnimateIn();

        return;
    end;

    if not v61 and p60.Shown then
        p60:AnimateOut();
    end;
end;

function u9.AnimateIn(p62) -- Line: 333
    -- upvalues: TweenService (copy), TweenInfo_new_ret2 (copy), TweenInfo_new_ret (copy), TweenInfo_new_ret3 (copy)
    p62.Shown = true;
    p62.Token = p62.Token + 1;
    local v63 = p62.Root.Visible and p62.AlphaValue.Value > 0.05;
    p62.Root.Visible = true;

    if not v63 then
        p62.Frame.Position = p62.RisePosition;
        p62.Frame.Pop.Scale = 0.86;
        p62.Medal.Press.Scale = 1;
        p62:Play("Show");
    end;

    TweenService:Create(p62.Frame, TweenInfo_new_ret2, {
        Position = p62.RestPosition
    }):Play();
    TweenService:Create(p62.Frame.Pop, TweenInfo_new_ret, {
        Scale = 1
    }):Play();
    TweenService:Create(p62.AlphaValue, TweenInfo_new_ret3, {
        Value = 1
    }):Play();
    p62:StartGlow();
end;

function u9.AnimateOut(u64) -- Line: 350
    -- upvalues: TweenService (copy), TweenInfo_new_ret4 (copy)
    u64.Shown = false;
    u64.Token = u64.Token + 1;
    local Token = u64.Token;
    TweenService:Create(u64.Frame.Pop, TweenInfo_new_ret4, {
        Scale = 0.94
    }):Play();
    local v65 = TweenService:Create(u64.AlphaValue, TweenInfo_new_ret4, {
        Value = 0
    });
    v65.Completed:Connect(function() -- Line: 356
        -- upvalues: u64 (copy), Token (copy)
        if u64.Token == Token then
            u64.Root.Visible = false;
            u64:SetHover(false);
        end;
    end);
    v65:Play();
end;

function u9.SetHover(p66, p67) -- Line: 365
    -- upvalues: TweenService (copy), TweenInfo_new_ret7 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy)
    if p67 then
        p67 = p66.Shown;
    end;

    if p67 and not p66.Hovered then
        p66:Play("Hover");
    end;

    p66.Hovered = p67;
    TweenService:Create(p66.Tag, TweenInfo_new_ret7, {
        ImageColor3 = p67 and Color3_fromRGB_ret3 or Color3_fromRGB_ret2
    }):Play();
end;

function u9.Press(p68) -- Line: 374
    -- upvalues: TweenService (copy), TweenInfo_new_ret5 (copy), Color3_new_ret (copy), TweenInfo_new_ret6 (copy), Color3_fromRGB_ret (copy)
    if not p68.Shown then
        return;
    end;

    p68:Play("Press");
    local Press = p68.Medal.Press;
    Press.Scale = 0.84;
    TweenService:Create(Press, TweenInfo_new_ret5, {
        Scale = 1
    }):Play();
    p68.Key.TextColor3 = Color3_new_ret;
    TweenService:Create(p68.Key, TweenInfo_new_ret6, {
        TextColor3 = Color3_fromRGB_ret
    }):Play();
    local Flash = p68.Tag.Flash;
    Flash.BackgroundTransparency = 0.6;
    TweenService:Create(Flash, TweenInfo_new_ret6, {
        BackgroundTransparency = 1
    }):Play();
    p68.Boost.Value = 0.4;
    TweenService:Create(p68.Boost, TweenInfo_new_ret6, {
        Value = 0
    }):Play();
end;

function u9.BeginHoldFill(p69, p70) -- Line: 389
    -- upvalues: TweenService (copy)
    local HoldFill = p69.HoldFill;

    if not HoldFill then
        return;
    end;

    if p69.HoldTween then
        p69.HoldTween:Cancel();
    end;

    HoldFill.Size = UDim2.fromOffset(48, 0);
    p69.HoldTween = TweenService:Create(HoldFill, TweenInfo.new(p70, Enum.EasingStyle.Linear), {
        Size = UDim2.fromOffset(48, 48)
    });
    p69.HoldTween:Play();
end;

function u9.ResetHoldFill(p71) -- Line: 400
    -- upvalues: TweenService (copy), TweenInfo_new_ret7 (copy)
    local HoldFill = p71.HoldFill;

    if not HoldFill then
        return;
    end;

    if p71.HoldTween then
        p71.HoldTween:Cancel();
    end;

    p71.HoldTween = TweenService:Create(HoldFill, TweenInfo_new_ret7, {
        Size = UDim2.fromOffset(48, 0)
    });
    p71.HoldTween:Play();
end;

function u9.BeginClickHold(p72) -- Line: 410
    local Owner = p72.Owner;

    if not (Owner and (Owner.Enabled and (p72.Shown and Owner.HoldDuration > 0))) then
        return;
    end;

    p72.ClickHolding = Owner;
    Owner:InputHoldBegin();
end;

function u9.EndClickHold(p73) -- Line: 417
    local ClickHolding = p73.ClickHolding;
    p73.ClickHolding = nil;

    if ClickHolding and ClickHolding.Parent then
        ClickHolding:InputHoldEnd();
    end;
end;

function u9.Trigger(p74) -- Line: 425
    local Owner = p74.Owner;

    if not (Owner and (Owner.Enabled and p74.Shown)) then
        return;
    end;

    Owner:InputHoldBegin();
    task.delay(0.05, function() -- Line: 429
        -- upvalues: Owner (copy)
        if Owner.Parent then
            Owner:InputHoldEnd();
        end;
    end);
end;

return u9;