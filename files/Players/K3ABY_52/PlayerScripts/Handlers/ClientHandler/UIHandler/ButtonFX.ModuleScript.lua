-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local UILight = require(script.Parent.UILight);
local TweenInfo_new_ret = TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.06, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret4 = TweenInfo.new(0.34, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret5 = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local Color3_new_ret = Color3.new(1, 1, 1);
local u1 = {};
u1.__index = u1;

local function getScale(p2) -- Line: 25
    local FXScale = p2:FindFirstChild("FXScale");

    if not FXScale then
        FXScale = Instance.new("UIScale");
        FXScale.Name = "FXScale";
        FXScale.Parent = p2;
    end;

    return FXScale;
end;

function u1.new(p3) -- Line: 35
    -- upvalues: u1 (copy)
    local v4 = setmetatable({}, u1);
    v4.Sounds = p3;
    v4.LastHover = 0;

    return v4;
end;

function u1.IsShown(p5) -- Line: 14
    while p5 and not p5:IsA("LayerCollector") do
        if p5:IsA("GuiObject") and not p5.Visible then
            return false;
        end;

        p5 = p5.Parent;
    end;

    local v6;

    if p5 == nil then
        v6 = false;
    else
        v6 = p5.Enabled;
    end;

    return v6;
end;

function u1.Play(p7, p8) -- Line: 44
    local v9 = p7.Sounds and p7.Sounds:FindFirstChild(p8);

    if not v9 then
        return;
    end;

    if p8 == "Hover" or p8 == "GildHover" then
        local os_clock_ret = os.clock();

        if os_clock_ret - p7.LastHover < 0.05 then
            return;
        end;

        p7.LastHover = os_clock_ret;
    end;

    v9:Play();
end;

function u1.Attach(u10, u11, p12) -- Line: 55
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), TweenInfo_new_ret2 (copy), Color3_new_ret (copy), TweenInfo_new_ret3 (copy), TweenInfo_new_ret5 (copy), TweenInfo_new_ret4 (copy)
    local u13 = p12 or {};
    local FXScale = u11:FindFirstChild("FXScale");

    if not FXScale then
        FXScale = Instance.new("UIScale");
        FXScale.Name = "FXScale";
        FXScale.Parent = u11;
    end;

    local u14 = u13.Scale or 1.04;
    local u15 = u13.Press or 0.94;
    local u16 = u13.Flash or u11:FindFirstChild("Flash");
    local u17 = u13.Brighten or 0.45;
    local u18 = u13.Frames or {};

    for _, v in u18 do
        if v:GetAttribute("Base") == nil then
            v:SetAttribute("Base", v.ImageColor3);
        end;
    end;

    local u19 = {
        Hovered = false,
        Pressed = false
    };

    local function disabled() -- Line: 69
        -- upvalues: u11 (copy)
        return u11:GetAttribute("Disabled") == true;
    end;

    local function setHover(p20) -- Line: 72
        -- upvalues: u19 (copy), u11 (copy), TweenService (ref), FXScale (copy), TweenInfo_new_ret (ref), TweenInfo_new_ret2 (ref), u14 (copy), u18 (copy), Color3_new_ret (ref), u17 (copy), u13 (ref)
        u19.Hovered = p20;
        local v21;

        if p20 then
            local v22 = u11:GetAttribute("Disabled") == true;
            v21 = not v22;
        else
            v21 = p20;
        end;

        TweenService:Create(FXScale, p20 and TweenInfo_new_ret or TweenInfo_new_ret2, {
            Scale = v21 and u14 or 1
        }):Play();

        for _, v in u18 do
            local v23 = v:GetAttribute("Base") or v.ImageColor3;
            local v24 = {};

            if v21 then
                v23 = v23:Lerp(Color3_new_ret, u17) or v23;
            end;

            v24.ImageColor3 = v23;
            TweenService:Create(v, TweenInfo_new_ret2, v24):Play();
        end;

        if u13.OnHover then
            u13.OnHover(v21);
        end;
    end;

    u11.MouseEnter:Connect(function() -- Line: 84
        -- upvalues: u11 (copy), u10 (copy), u13 (ref), setHover (copy)
        if u11:GetAttribute("Disabled") == true then
            return;
        end;

        u10:Play(u13.HoverSound or "Hover");
        setHover(true);
    end);
    u11.MouseLeave:Connect(function() -- Line: 89
        -- upvalues: u19 (copy), setHover (copy)
        u19.Pressed = false;
        setHover(false);
    end);

    local function pressDown() -- Line: 93
        -- upvalues: u11 (copy), u10 (copy), u19 (copy), TweenService (ref), FXScale (copy), TweenInfo_new_ret3 (ref), u15 (copy), u13 (ref), u16 (copy), TweenInfo_new_ret5 (ref)
        if u11:GetAttribute("Disabled") == true then
            u10:Play("Denied");

            return false;
        end;

        u19.Pressed = true;
        TweenService:Create(FXScale, TweenInfo_new_ret3, {
            Scale = u15
        }):Play();
        u10:Play(u13.PressSound or "Click");

        if u16 then
            u16.BackgroundTransparency = u13.FlashFrom or 0.6;
            TweenService:Create(u16, TweenInfo_new_ret5, {
                BackgroundTransparency = 1
            }):Play();
        end;

        if u13.OnPress then
            u13.OnPress();
        end;

        return true;
    end;

    local function pressUp() -- Line: 110
        -- upvalues: u19 (copy), TweenService (ref), FXScale (copy), TweenInfo_new_ret4 (ref), u14 (copy)
        if not u19.Pressed then
            return;
        end;

        u19.Pressed = false;
        TweenService:Create(FXScale, TweenInfo_new_ret4, {
            Scale = u19.Hovered and u14 or 1
        }):Play();
    end;

    u11.MouseButton1Down:Connect(function() -- Line: 115
        -- upvalues: u19 (copy), pressDown (copy)
        u19.LastDown = os.clock();
        pressDown();
    end);
    u11.MouseButton1Up:Connect(pressUp);
    u11.SelectionGained:Connect(function() -- Line: 120
        -- upvalues: u11 (copy), u10 (copy), u13 (ref), setHover (copy)
        if u11:GetAttribute("Disabled") == true then
            return;
        end;

        u10:Play(u13.HoverSound or "Hover");
        setHover(true);
    end);
    u11.SelectionLost:Connect(function() -- Line: 125
        -- upvalues: u19 (copy), setHover (copy)
        u19.Pressed = false;
        setHover(false);
    end);
    u11.Activated:Connect(function(p25) -- Line: 129
        -- upvalues: u19 (copy), pressDown (copy), pressUp (copy)
        if not p25 or p25.KeyCode ~= Enum.KeyCode.ButtonA then
            return;
        end;

        if os.clock() - (u19.LastDown or 0) < 0.4 then
            return;
        end;

        if pressDown() then
            task.delay(0.08, pressUp);
        end;
    end);
    u11:GetAttributeChangedSignal("Disabled"):Connect(function() -- Line: 136
        -- upvalues: u11 (copy), setHover (copy)
        if u11:GetAttribute("Disabled") == true then
            setHover(false);
        end;
    end);

    return u19;
end;

function u1.Spark(p26, p27, p28, p29, p30) -- Line: 144
    -- upvalues: TweenService (copy)
    local v31 = p30 and p30[math.random(#p30)] or math.random(2, 3);
    local Frame = Instance.new("Frame");
    Frame.Name = "Spark";
    Frame.BorderSizePixel = 0;
    Frame.BackgroundColor3 = p28();
    Frame.Size = UDim2.fromOffset(v31, v31);
    Frame.Position = UDim2.new(math.random(6, 94) / 100, 0, 1, math.random(-8, 2));
    Frame.ZIndex = p27.ZIndex;
    Frame.Parent = p27;
    local v32 = math.random(90, 160) / 100;
    TweenService:Create(Frame, TweenInfo.new(v32, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1,
        Position = Frame.Position + UDim2.fromOffset(math.random(-10, 10), -math.random(p29 or 30, (p29 or 30) + 32))
    }):Play();
    task.delay(v32, function() -- Line: 159
        -- upvalues: Frame (copy)
        Frame:Destroy();
    end);
end;

function u1.Gilded(p33, u34, p35) -- Line: 164
    -- upvalues: UILight (copy), TweenService (copy), TweenInfo_new_ret2 (copy)
    local v36 = p35 or {};
    local u37 = u34:FindFirstChild("Gild") or u34;
    local Fill = u37.Fill;
    local Glint = Fill:FindFirstChild("Glint");

    if Glint then
        Glint:Destroy();
    end;

    local Quiet = v36.Quiet;
    local u38 = false;
    local v39 = v36.Light or u34:GetAttribute("LightStyle");

    local function active() -- Line: 175
        -- upvalues: u34 (copy), Quiet (copy), u38 (ref)
        local v40;

        if u34:GetAttribute("Disabled") == true then
            v40 = false;
        else
            v40 = not Quiet or u38;
        end;

        return v40;
    end;

    local u41 = { UILight.Breath(Fill.Under, {
            Low = 0.55,
            High = 0.05,
            Colour = Color3.fromRGB(255, 184, 80),
            HotColour = Color3.fromRGB(255, 205, 120),
            Active = active
        }), UILight.Embers(Fill.Dust, {
            Rate = 1.6,
            HotRate = 7,
            Active = active
        }) };

    if v39 == "Fuse" then
        table.insert(u41, UILight.Fuse(Fill.Dust, {
            Active = active
        }));
    elseif v39 == "Rail" then
        local v42 = u37:FindFirstChild("Border") or u34:FindFirstChild("Border");

        if v42 then
            table.insert(u41, UILight.Rail(v42, {
                Active = active
            }));
        end;
    elseif v39 == "Runes" then
        table.insert(u41, UILight.Runes(Fill.Dust, {
            Active = active
        }));
    end;

    if Quiet and u37:IsA("CanvasGroup") then
        u37.GroupTransparency = 1;
    end;

    return function(p43) -- Line: 195, Name: setHot
        -- upvalues: u38 (ref), Quiet (copy), u37 (copy), TweenService (ref), TweenInfo_new_ret2 (ref), u41 (copy)
        if u38 == p43 then
            return;
        end;

        u38 = p43;

        if Quiet and u37:IsA("CanvasGroup") then
            TweenService:Create(u37, TweenInfo_new_ret2, {
                GroupTransparency = p43 and 0 or 1
            }):Play();
        end;

        for _, v in u41 do
            v.SetHot(p43);
        end;
    end;
end;

return u1;