-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local ScreenScale = require(game.ReplicatedStorage:WaitForChild("ScreenScale"));
local u1 = {};
u1.__index = u1;
local Color3_fromRGB_ret = Color3.fromRGB(160, 120, 220);
local Color3_fromRGB_ret2 = Color3.fromRGB(226, 92, 80);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 150, 140);
local Color3_fromRGB_ret4 = Color3.fromRGB(242, 213, 140);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 122, 106);

local function tween(p2, p3, p4) -- Line: 19
    -- upvalues: TweenService (copy)
    local v5 = TweenService:Create(p2, p3, p4);
    v5:Play();

    return v5;
end;

function u1.new(p6, p7, p8, p9) -- Line: 25
    -- upvalues: u1 (copy), ScreenScale (copy), RunService (copy)
    local CrownTimerTemplate = game.ReplicatedStorage.Storage.UI:FindFirstChild("CrownTimerTemplate");

    if not (CrownTimerTemplate and p6) then
        return nil;
    end;

    local u10 = setmetatable({}, u1);
    u10.Frame = CrownTimerTemplate:Clone();
    u10.Frame.Name = "CrownTimer";
    u10.Frame.Visible = false;
    u10.Frame.Parent = p6;
    u10.Body = u10.Frame.Body;
    u10.Pop = u10.Body.Pop;
    u10.Lives = { u10.Body.Right.Live, u10.Body.Left.Live };
    u10.Boss = p7;
    u10.Length = math.max(p8 or 120, 1);
    u10.ShowAt = p9 or 0;
    u10.Drops = 0;
    u10.Connections = {};
    u10:Scale();
    local Connections = u10.Connections;
    local PropertyChangedSignal = workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize");
    table.insert(Connections, PropertyChangedSignal:Connect(function() -- Line: 44
        -- upvalues: u10 (copy)
        u10:Scale();
    end));
    table.insert(u10.Connections, ScreenScale.OnInputChanged(function() -- Line: 47
        -- upvalues: u10 (copy)
        u10:Scale();
    end));
    table.insert(u10.Connections, RunService.Heartbeat:Connect(function(p11) -- Line: 50
        -- upvalues: u10 (copy)
        u10:Step(p11);
    end));

    return u10;
end;

function u1.Scale(p12) -- Line: 56
    -- upvalues: ScreenScale (copy)
    local v13 = ScreenScale.Base(workspace.CurrentCamera.ViewportSize, 0.33, 1) * 1.25;

    if ScreenScale.IsTouch() then
        v13 = math.max(v13, 0.54);
    end;

    p12.Frame.HudScale.Scale = v13;
end;

function u1.Draw(p14, p15) -- Line: 64
    local v16 = math.clamp(p15, 0, 1) * 360;
    p14.Lives[1].UIGradient.Rotation = math.clamp(v16, 0, 180);
    p14.Lives[2].UIGradient.Rotation = math.clamp(v16 - 180, 0, 180) + 180;
    p14.Body.HeadPivot.Rotation = v16;
end;

function u1.Heat(p17, p18) -- Line: 71
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy)
    if p17.Hot == p18 then
        return;
    end;

    p17.Hot = p18;

    for _, v in p17.Lives do
        v.ImageColor3 = p18 and Color3_fromRGB_ret2 or Color3_fromRGB_ret;
    end;

    p17.Body.HeadPivot.Head.ImageColor3 = p18 and Color3_fromRGB_ret3 or Color3.new(1, 1, 1);
    p17.Body.Time.TextColor3 = p18 and Color3_fromRGB_ret5 or Color3_fromRGB_ret4;
end;

function u1.Tick(p19, p20) -- Line: 83
    -- upvalues: TweenService (copy)
    local math_floor_ret = math.floor(p20);
    local math_max_ret = math.max(0, math_floor_ret);
    p19.Body.Time.Text = string.format("%d:%02d", math_max_ret // 60, math_max_ret % 60);
    local v21;

    if math_max_ret <= 10 then
        v21 = math_max_ret > 0;
    else
        v21 = false;
    end;

    p19:Heat(v21);

    if v21 and (p19.Frame.Visible and not p19.Popping) then
        p19.Pop.Scale = 1.12;
        TweenService:Create(p19.Pop, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
    end;
end;

function u1.Show(u22) -- Line: 94
    -- upvalues: TweenService (copy)
    u22.Frame.Visible = true;
    u22.Popping = true;
    u22.Pop.Scale = 0;
    local v23 = TweenService:Create(u22.Pop, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = 1
    });
    v23:Play();
    v23.Completed:Connect(function() -- Line: 99
        -- upvalues: u22 (copy)
        u22.Popping = false;
    end);
end;

function u1.Step(p24, p25) -- Line: 104
    if p24.Done then
        return;
    end;

    local Boss = p24.Boss;
    local v26 = Boss and Boss.Parent and Boss:GetAttribute("CrownLeft");

    if type(v26) ~= "number" or workspace:GetServerTimeNow() < p24.ShowAt then
        return;
    end;

    if v26 ~= p24.Left then
        p24.Left = v26;
        p24.LeftAt = os.clock();
        p24:Tick(v26);
    end;

    local v27 = v26 - (os.clock() - p24.LeftAt);
    local math_max_ret = math.max(v26 - 1, 0);
    local v28 = math.clamp(v27, math_max_ret, v26) / p24.Length;

    if not p24.Frame.Visible then
        p24.Shown = v28;
        p24:Show();
    end;

    p24.Shown = p24.Shown + (v28 - p24.Shown) * math.min(1, p25 * 7);
    p24:Draw(p24.Shown);
end;

function u1.Drop(u29, p30) -- Line: 128
    -- upvalues: TweenService (copy)
    if u29.Done then
        return;
    end;

    u29.Drops = u29.Drops + 1;
    local v31 = u29.Body:FindFirstChild("Stone" .. u29.Drops);

    if v31 then
        v31.Image = "rbxassetid://123930641605087";
        v31.Size = UDim2.fromOffset(26, 21);
        TweenService:Create(v31, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(20, 16)
        }):Play();
    end;

    local Cut = u29.Body.Cut;
    local v32 = tonumber(p30) or 0;
    local math_round_ret = math.round(v32);
    Cut.Text = "-" .. tostring(math_round_ret) .. "s";
    Cut.Position = UDim2.new(1, 14, 0.5, 0);
    Cut.TextTransparency = 0;
    Cut.UIStroke.Transparency = 0;
    Cut.Visible = true;
    u29.CutId = (u29.CutId or 0) + 1;
    local CutId = u29.CutId;
    TweenService:Create(Cut, TweenInfo.new(1.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Position = UDim2.new(1, 14, 0.5, -28)
    }):Play();
    task.delay(0.9, function() -- Line: 148
        -- upvalues: u29 (copy), CutId (copy), Cut (copy), TweenService (ref)
        if u29.CutId == CutId and Cut.Parent then
            local TweenInfo_new_ret = TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
            TweenService:Create(Cut, TweenInfo_new_ret, {
                TextTransparency = 1
            }):Play();
            TweenService:Create(Cut.UIStroke, TweenInfo_new_ret, {
                Transparency = 1
            }):Play();
        end;
    end);

    if u29.Frame.Visible and not u29.Popping then
        u29.Pop.Scale = 1.15;
        TweenService:Create(u29.Pop, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
    end;
end;

function u1.Finish(u33) -- Line: 161
    -- upvalues: TweenService (copy)
    if u33.Done then
        return;
    end;

    u33.Done = true;
    u33:Draw(0);
    u33.Body.Time.Text = "0:00";

    if not u33.Frame.Visible then
        return;
    end;

    u33.Popping = true;
    local v34 = TweenService:Create(u33.Pop, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Scale = 0
    });
    v34:Play();
    v34.Completed:Connect(function() -- Line: 173
        -- upvalues: u33 (copy)
        if u33.Frame.Parent then
            u33.Frame.Visible = false;
        end;
    end);
end;

function u1.Destroy(p35) -- Line: 180
    for _, v in p35.Connections do
        v:Disconnect();
    end;

    p35.Connections = {};
    p35.Done = true;

    if p35.Frame then
        p35.Frame:Destroy();
    end;
end;

return u1;