-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local ClassData = require(game.ReplicatedStorage.Data.ClassData);
local u1 = {};
u1.__index = u1;
local LocalPlayer = Players.LocalPlayer;
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_new_ret2 = Color3.new(0, 0, 0);
local Color3_fromRGB_ret = Color3.fromRGB(201, 192, 168);
local Color3_fromRGB_ret2 = Color3.fromRGB(104, 146, 214);
local u2 = {
    FlowDrift = 14,
    FlowLight = 24
};

local function clamp01(p3) -- Line: 20
    return math.clamp(p3, 0, 1);
end;

function u1.new(p4) -- Line: 24
    -- upvalues: u1 (copy)
    local v5 = setmetatable({}, u1);
    v5.UIHandler = p4;
    v5.Time = 0;
    v5.Shown = 0;
    v5.Ghost = 0;
    v5.GhostHold = 0;
    v5.Target = 0;
    v5.MoteClock = 0;
    v5.PeakAt = -10;
    v5.Motes = {};

    return v5;
end;

function u1.Bind(u6, p7) -- Line: 38
    -- upvalues: RunService (copy)
    if p7 then
        p7 = p7:FindFirstChild("Ornament");
    end;

    if p7 then
        p7 = p7:FindFirstChild("BandBottom");
    end;

    if p7 then
        p7 = p7:FindFirstChild("FlowGauge");
    end;

    if not p7 then
        return;
    end;

    u6.Gauge = p7;

    if #u6.Motes == 0 then
        local Mote = p7.Motes:FindFirstChild("Mote");

        if Mote then
            for i = 1, 32 do
                local v8 = i == 1 and Mote and Mote or Mote:Clone();
                v8.Name = "Mote" .. i;
                v8.Visible = false;
                v8.Parent = p7.Motes;
                table.insert(u6.Motes, {
                    Life = 0,
                    Age = 1,
                    Ui = v8
                });
                local _ = i;
            end;
        end;
    end;

    if u6.Connection then
        return;
    end;

    u6.Connection = RunService.Heartbeat:Connect(function(p9) -- Line: 57
        -- upvalues: u6 (copy)
        if not (u6.Gauge and u6.Gauge.Parent) then
            return;
        end;

        u6:Step((math.min(p9, 0.05)));
    end);
end;

function u1.Palette(p10, p11) -- Line: 63
    -- upvalues: ClassData (copy), Color3_fromRGB_ret2 (copy), Color3_new_ret2 (copy), Color3_new_ret (copy)
    local Attribute = p11:GetAttribute("Class");

    if Attribute ~= p10.ClassName or not p10.Base then
        p10.ClassName = Attribute;
        local v12;

        if type(Attribute) == "string" then
            v12 = ClassData[Attribute];
        else
            v12 = false;
        end;

        local v13 = v12 and typeof(v12.Colour) == "Color3" and v12.Colour or Color3_fromRGB_ret2;
        p10.Base = v13;
        p10.Dark = v13:Lerp(Color3_new_ret2, 0.45);
        p10.Deep = v13:Lerp(Color3_new_ret2, 0.22);
        p10.Light = v13:Lerp(Color3_new_ret, 0.25);
        p10.Edge = v13:Lerp(Color3_new_ret, 0.45);
        p10.Texture = v13:Lerp(Color3_new_ret, 0.12);
    end;

    return p10.Base, p10.Dark, p10.Light;
end;

function u1.Emit(p14, p15, p16, p17, p18, p19, p20) -- Line: 79
    for _, v in p14.Motes do
        if v.Age >= v.Life then
            v.Age = 0;
            v.Life = p18;
            v.Position = Vector2.new(p15, p16);
            v.Velocity = p17;
            v.Size = p20;
            v.Ui.BackgroundColor3 = p19;
            v.Ui.Visible = true;

            return;
        end;
    end;
end;

function u1.Peak(p21, p22) -- Line: 94
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_new_ret (copy)
    p21.PeakAt = p22;
    local v23 = p21.Light or Color3_fromRGB_ret2;

    for i = 1, 26 do
        local math_random_ret = math.random();
        local Vector2_new_ret = Vector2.new((math_random_ret - 0.5) * 0.08, -40 - math.random() * 50);
        local v24 = 0.5 + math.random() * 0.5;
        local v25;

        if math.random() < 0.4 then
            v25 = Color3_new_ret or v23;
        else
            v25 = v23;
        end;

        p21:Emit(math_random_ret, 2, Vector2_new_ret, v24, v25, math.random() < 0.5 and 2 or 1);
        local _ = i;
    end;
end;

function u1.Step(p26, p27) -- Line: 103
    -- upvalues: LocalPlayer (copy), Color3_new_ret (copy), u2 (copy), Color3_fromRGB_ret (copy)
    p26.Time = p26.Time + p27;
    local Time = p26.Time;
    local Gauge = p26.Gauge;
    local Character = LocalPlayer.Character;
    local v28;

    if Character then
        v28 = Character:GetAttribute("Flow");
    else
        v28 = Character;
    end;

    local v29 = type(v28) == "number";

    if Gauge.Visible ~= v29 then
        Gauge.Visible = v29;
    end;

    if not v29 then
        p26.Shown = 0;
        p26.Ghost = 0;
        p26.Target = 0;

        return;
    end;

    local v30 = Character:GetAttribute("FlowPeaks") or 0;

    if p26.PeakChar == Character then
        if v30 ~= p26.Peaks then
            p26.Peaks = v30;
            p26:Peak(Time);
        end;
    else
        p26.PeakChar = Character;
        p26.Peaks = v30;
    end;

    local v31, _, v32 = p26:Palette(Character);
    local v33 = Time - p26.PeakAt;
    local v34 = v33 < 0.35 and 1 or math.clamp(v28 / 100, 0, 1);

    if v34 < p26.Target - 0.001 then
        p26.Ghost = math.max(p26.Ghost, p26.Shown);
        p26.GhostHold = Time + (v33 < 0.39999999999999997 and 0.15 or 0.35);
    end;

    p26.Target = v34;

    if p26.Shown < v34 then
        p26.Shown = math.min(v34, p26.Shown + p27 * 1.6);
    else
        p26.Shown = math.max(v34, p26.Shown - p27 * 4);
    end;

    if p26.Ghost < p26.Shown then
        p26.Ghost = p26.Shown;
    elseif p26.GhostHold < Time then
        p26.Ghost = math.max(p26.Shown, p26.Ghost - p27 * 0.9);
    end;

    local Shown = p26.Shown;
    local v35 = Shown >= 0.5;
    local v36 = v35 and (math.sin(Time * (5 + Shown * 4)) * 0.5 + 0.5 or 0) or 0;
    local math_clamp_ret = math.clamp(Shown * 0.75 + (v35 and 0.25 or 0), 0, 1);
    local v37 = v33 < 0.6 and 1 - v33 / 0.6 or 0;
    local v38 = p26.Edge:Lerp(Color3_new_ret, v36 * 0.15 + v37 * 0.6);
    local v39 = v31:Lerp(Color3_new_ret, v36 * 0.06 + v37 * 0.5);
    local v40 = p26.Deep:Lerp(v31, math_clamp_ret * 0.2 + v37 * 0.5);
    local ColorSequence_new_ret = ColorSequence.new({ ColorSequenceKeypoint.new(0, v40), ColorSequenceKeypoint.new(0.88, v39), ColorSequenceKeypoint.new(1, v38) });
    local v41 = p26.TintFor ~= v31;
    p26.TintFor = v31;

    for _, v in { "L", "R" } do
        local v42 = Gauge["Fill" .. v];
        local v43 = Gauge["Ghost" .. v];
        v42.Size = UDim2.fromScale(Shown * 0.5, 1);
        v42.UIGradient.Color = ColorSequence_new_ret;
        v43.Size = UDim2.fromScale(p26.Ghost * 0.5, 1);
        v43.BackgroundColor3 = v32;
        v43.BackgroundTransparency = 0.35;
        v42.Top.BackgroundColor3 = v38;
        v42.Top.BackgroundTransparency = math.clamp(0.82 - math_clamp_ret * 0.1 - v37 * 0.4, 0, 1);
        local v44 = v;

        for i, v2 in u2 do
            local v45 = v42:FindFirstChild(i);

            if v45 then
                if v41 then
                    v45.ImageColor3 = p26.Texture;
                end;

                local math_round_ret = math.round(Time * v2 % 70);
                v45.Position = v44 == "L" and UDim2.new(1, 70 - math_round_ret, 0, 0) or UDim2.new(0, math_round_ret - 70, 0, 0);
            end;
        end;

        local v46 = Gauge["Edge" .. v44];
        v46.Position = UDim2.new(v44 == "L" and 0.5 - Shown * 0.5 or 0.5 + Shown * 0.5, 0, 0.5, 0);
        local math_round_ret = math.round(14 + math_clamp_ret * 18 + v36 * 6 + v37 * 20);
        v46.Size = UDim2.fromOffset(math_round_ret, math_round_ret);
        v46.ImageColor3 = v38;
        v46.ImageTransparency = Shown < 0.02 and 1 or math.clamp(0.9 - math_clamp_ret * 0.55 - v36 * 0.1 - v37 * 0.4, 0, 1);
        Gauge["Tick" .. v44].BackgroundColor3 = v35 and Color3_fromRGB_ret:Lerp(v38, 0.6) or Color3_fromRGB_ret;
    end;

    Gauge.Flash.BackgroundColor3 = v32:Lerp(Color3_new_ret, 0.5);
    Gauge.Flash.BackgroundTransparency = 1 - v37 * 0.85;
    local v47 = Shown < 0.08 and 0 or (1.5 + Shown * 12) * (v35 and 1.4 or 1);

    if v47 > 0 then
        p26.MoteClock = p26.MoteClock + p27 * v47;

        while p26.MoteClock >= 1 do
            p26.MoteClock = p26.MoteClock - 1;
            local v48 = 0.5 + (math.random() * 2 - 1) * (Shown * 0.5);
            local v49;

            if v35 then
                v49 = math.random() < 0.35;
            else
                v49 = v35;
            end;

            local v50 = 1 + math.random() * 5;
            local Vector2_new_ret = Vector2.new((math.random() - 0.5) * 0.01, -10 - math.random() * (12 + Shown * 20));
            local v51 = 0.5 + math.random() * (0.4 + Shown * 0.4);
            local v52;

            if v49 then
                v52 = Color3_new_ret or v32;
            else
                v52 = v32;
            end;

            p26:Emit(v48, v50, Vector2_new_ret, v51, v52, v35 and math.random() < 0.3 and 2 or 1);
        end;
    else
        p26.MoteClock = 0;
    end;

    for _, v in p26.Motes do
        if v.Age < v.Life then
            v.Age = v.Age + p27;
            local Ui = v.Ui;

            if v.Age >= v.Life then
                Ui.Visible = false;
            else
                v.Position = v.Position + v.Velocity * p27;
                local v53 = v.Age / v.Life;
                Ui.Size = UDim2.fromOffset(v.Size, v.Size);
                Ui.Position = UDim2.new(v.Position.X, -math.floor(v.Size / 2), 0, (math.round(v.Position.Y)));
                Ui.BackgroundTransparency = 1 - (v53 < 0.15 and v53 / 0.15 or 1 - (v53 - 0.15) / 0.85) * 0.9;
            end;
        end;
    end;
end;

return u1;