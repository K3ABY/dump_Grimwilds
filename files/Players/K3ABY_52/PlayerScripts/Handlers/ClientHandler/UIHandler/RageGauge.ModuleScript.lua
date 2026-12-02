-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local HttpService = game:GetService("HttpService");
local u1 = {};
u1.__index = u1;
local u2 = { 40, 50 };
local u3 = { 6, 22, 13, 28, 9, 18, 31, 4, 25, 15 };
local u4 = { {
        Left = 29,
        Drift = -3,
        Delay = 0
    }, {
        Left = 33,
        Drift = 2,
        Delay = 0.35
    }, {
        Left = 31,
        Drift = -1,
        Delay = 0.7
    }, {
        Left = 34,
        Drift = 4,
        Delay = 0.95
    } };
local Color3_new_ret = Color3.new(0, 0, 0);
local Color3_fromRGB_ret = Color3.fromRGB(255, 190, 170);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 40, 50);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 70, 64);
local u5 = { {
        Name = "Surge",
        Length = 0.75,
        From = 0.7,
        To = 1.55
    }, {
        Name = "Full",
        Length = 0.9,
        From = 0.6,
        To = 2.1
    } };

local function beatCurve(p6) -- Line: 20
    if p6 < 0.1 then
        return 0.3 + 0.7 * p6 / 0.1;
    end;

    if p6 < 0.2 then
        return 1 - 0.55 * (p6 - 0.1) / 0.1;
    end;

    if p6 < 0.3 then
        return 0.45 + 0.4 * (p6 - 0.2) / 0.1;
    end;

    return p6 >= 0.55 and 0.3 or 0.85 - 0.55 * (p6 - 0.3) / 0.25;
end;

local function flashCurve(p7, p8, p9) -- Line: 33
    if p7 < 0 or p8 <= p7 then
        return 0;
    end;

    local v10 = p7 / p8;

    if v10 < p9 then
        return v10 / p9;
    end;

    return (1 - (v10 - p9) / (1 - p9)) ^ 1.6;
end;

local function easeOut(p11) -- Line: 42
    return 1 - (1 - math.clamp(p11, 0, 1)) ^ 3;
end;

local function isBloodraged(p12) -- Line: 46
    -- upvalues: HttpService (copy)
    local Attribute = p12:GetAttribute("Effects");

    if type(Attribute) ~= "string" or Attribute == "" then
        return false;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, Attribute);

    if success then
        if type(result) == "table" then
            success = result.Bloodraged ~= nil;
        else
            success = false;
        end;
    end;

    return success;
end;

function u1.new() -- Line: 53
    -- upvalues: u1 (copy)
    local v13 = setmetatable({}, u1);
    v13.Gauges = {};

    return v13;
end;

function u1.Bind(p14, p15, p16, p17) -- Line: 59
    local v18 = p14.Gauges[p16];

    if not v18 or v18.Char ~= p17 then
        v18 = {
            Shown = nil,
            Speed = 0,
            FrontPhase = 0,
            BackPhase = 0,
            Neck = 0,
            Kind = p15,
            Ui = p16,
            Char = p17,
            Seed = math.random() * 10,
            Events = {}
        };
        p14.Gauges[p16] = v18;
    end;

    p14:Refresh(p16);
    p14:Run();

    return v18;
end;

function u1.Unbind(p19, p20) -- Line: 81
    p19.Gauges[p20] = nil;
end;

function u1.Refresh(p21, p22) -- Line: 85
    -- upvalues: HttpService (copy)
    local v23 = p21.Gauges[p22];

    if not v23 then
        return;
    end;

    local Char = v23.Char;
    local v24 = Char:GetAttribute("RageCap") or 100;
    local math_max_ret = math.max(v24, 1);
    local v25 = Char:GetAttribute("Rage") or 0;
    local math_clamp_ret = math.clamp(v25, 0, math_max_ret);
    local Rage = v23.Rage;
    v23.Rage = math_clamp_ret;
    v23.Cap = math_max_ret;
    local Attribute = Char:GetAttribute("Effects");
    local v26;

    if type(Attribute) == "string" and Attribute ~= "" then
        local v27;
        v26, v27 = pcall(HttpService.JSONDecode, HttpService, Attribute);

        if v26 then
            if type(v27) == "table" then
                v26 = v27.Bloodraged ~= nil;
            else
                v26 = false;
            end;
        end;
    else
        v26 = false;
    end;

    v23.Raged = v26;

    if v23.Shown == nil then
        v23.Shown = math_clamp_ret / math_max_ret;
        p21:Place(v23);
    elseif Rage and math_clamp_ret ~= Rage then
        local os_clock_ret = os.clock();
        v23.Events.Slosh = os_clock_ret;

        if math_clamp_ret < Rage then
            v23.Events.Drain = os_clock_ret;
        else
            v23.Events.Pop = os_clock_ret;

            if Rage < 50 and (math_clamp_ret >= 50 and math_clamp_ret < math_max_ret) then
                v23.Events.Surge = os_clock_ret;
                v23.Events.Flash = os_clock_ret;
            end;

            if Rage < math_max_ret and math_max_ret <= math_clamp_ret then
                v23.Events.Full = os_clock_ret;
                v23.Events.Flash = os_clock_ret;
            end;
        end;
    end;

    local Value = p22.Value;
    local math_floor_ret = math.floor(math_clamp_ret);
    Value.Text = tostring(math_floor_ret);
    local v28;

    if v23.Kind == "Vessel" then
        v28 = p22:FindFirstChild("Armour");
    else
        v28 = false;
    end;

    if v28 then
        local v29 = tonumber(Char:GetAttribute("RageArmour")) or 0;
        local math_max_ret2 = math.max(v29, 0);
        local Armour = v23.Armour;
        v23.Armour = math_max_ret2;
        v28.Visible = math_max_ret2 > 0;
        v28.Value.Text = `{math.round(math_max_ret2 * 10) / 10}%`;

        if Armour and math_max_ret2 < Armour - 0.05 then
            v23.Events.Crack = os.clock();

            return;
        end;

        if Armour and Armour + 0.05 < math_max_ret2 then
            v23.Events.Harden = os.clock();
        end;
    end;
end;

function u1.Place(p30, p31) -- Line: 131
    -- upvalues: u2 (copy)
    local Ui = p31.Ui;
    local Cap = p31.Cap;

    if p31.Kind == "Vessel" then
        for _, v in u2 do
            local v32 = Ui:FindFirstChild("Notch" .. v);

            if v32 then
                v32.Visible = v < Cap;
                v32.Position = UDim2.fromOffset(7, math.round(39 * (1 - v / Cap)) + 29 - 2);
            end;
        end;
    else
        for _, v in u2 do
            local v33 = Ui.Back:FindFirstChild("Tick" .. v);

            if v33 then
                v33.Visible = v < Cap;
                v33.Position = UDim2.fromScale(v / Cap, 0);
            end;
        end;
    end;

    p31.PlacedCap = Cap;
end;

function u1.Run(u34) -- Line: 154
    -- upvalues: RunService (copy)
    if u34.Connection then
        return;
    end;

    u34.Connection = RunService.RenderStepped:Connect(function(p35) -- Line: 156
        -- upvalues: u34 (copy)
        local math_min_ret = math.min(p35, 0.05);
        local os_clock_ret = os.clock();

        for i, v in u34.Gauges do
            if i.Parent and v.Char.Parent then
                if i.Visible then
                    u34:Step(v, math_min_ret, os_clock_ret);
                end;
            else
                u34.Gauges[i] = nil;
            end;
        end;

        if next(u34.Gauges) == nil then
            u34.Connection:Disconnect();
            u34.Connection = nil;
        end;
    end);
end;

function u1.Step(p36, p37, p38, p39) -- Line: 174
    if p37.PlacedCap ~= p37.Cap then
        p36:Place(p37);
    end;

    local v40 = p37.Rage / p37.Cap;
    p37.Speed = p37.Speed + (v40 - p37.Shown) * 150 * p38;
    p37.Speed = p37.Speed * math.exp(-11 * p38);
    p37.Shown = p37.Shown + p37.Speed * p38;

    if math.abs(v40 - p37.Shown) < 0.0005 and math.abs(p37.Speed) < 0.002 then
        p37.Shown = v40;
        p37.Speed = 0;
    end;

    if p37.Kind == "Vessel" then
        p36:StepVessel(p37, p38, p39);

        return;
    end;

    p36:StepCard(p37, p39);
end;

function u1.StepVessel(p41, p42, p43, p44) -- Line: 193
    -- upvalues: u3 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), u2 (copy), u5 (copy), u4 (copy)
    local Ui = p42.Ui;
    local Events = p42.Events;
    local Rage = p42.Rage;
    local Cap = p42.Cap;
    local math_clamp_ret = math.clamp(p42.Shown, 0, 1.04);
    local math_clamp_ret2 = math.clamp(Rage / Cap, 0, 1);
    local Raged = p42.Raged;
    local v45 = p44 - (Events.Slosh or -10);
    local v46;

    if v45 < 0.8 then
        local v47 = math.exp(-v45 * 5) * -2.2 * math.sin(v45 * 15);
        v46 = math.round(v47) or 0;
    else
        v46 = 0;
    end;

    local v48 = math.round((1 - math_clamp_ret) * 39) - 3 + v46;
    local v49 = 3.4 - math_clamp_ret2 * 1.9;
    p42.FrontPhase = (p42.FrontPhase + p43 * 76 / v49) % 76;
    p42.BackPhase = (p42.BackPhase + p43 * 76 / (v49 * 1.4)) % 76;
    local Liquid = Ui.Liquid;
    local Front = Liquid.Slosh.Front;
    local Back = Liquid.Slosh.Back;
    Front.Position = UDim2.fromOffset(-math.floor(p42.FrontPhase), v48);
    Back.Position = UDim2.fromOffset(math.floor(p42.BackPhase) + -76, v48 - 1);
    Front.Visible = p42.Shown > 0.003;
    Back.Visible = Front.Visible;
    local v50 = 1.25 - math_clamp_ret2 * 0.6 - (Raged and 0.15 or 0);
    local v51 = (p44 + p42.Seed) % v50 / v50;
    local v52;

    if v51 < 0.1 then
        v52 = 0.3 + 0.7 * v51 / 0.1;
    elseif v51 < 0.2 then
        v52 = 1 - 0.55 * (v51 - 0.1) / 0.1;
    elseif v51 < 0.3 then
        v52 = 0.45 + 0.4 * (v51 - 0.2) / 0.1;
    else
        v52 = v51 >= 0.55 and 0.3 or 0.85 - 0.55 * (v51 - 0.3) / 0.25;
    end;

    Liquid.Beat.ImageTransparency = Rage > 0 and (1 - math.min((math_clamp_ret2 * 0.55 + 0.18 + (Raged and 0.15 or 0)) * v52, 0.95) or 1) or 1;
    local v53 = p44 - (Events.Drain or -10);
    local v54;

    if v53 < 0 or v53 >= 0.6 then
        v54 = 0;
    else
        local v55 = v53 / 0.6;

        if v55 < 0.2 then
            v54 = v55 / 0.2;
        else
            v54 = (1 - (v55 - 0.2) / 0.8) ^ 1.6;
        end;
    end;

    Liquid.Drain.BackgroundTransparency = 1 - 0.55 * v54;
    local math_min_ret = math.min(0, v48 + 5 - 35);
    local v56 = Rage > 0 and (math.round(math_clamp_ret2 * 9 + 1) or 0) or 0;

    for i, v in u3 do
        local v57 = Liquid.Bubbles:FindFirstChild("Bubble" .. i);

        if v57 then
            if v56 < i or math_min_ret >= -6 then
                v57.ImageTransparency = 1;
            else
                local v58 = 1.6 + (i - 1) % 4 * 0.35 - math_clamp_ret2 * 0.6;
                local v59 = (p44 + p42.Seed - (i - 1) * 0.37) % v58 / v58;
                v57.ImageTransparency = 1 - (v59 < 0.12 and v59 / 0.12 or (v59 > 0.88 and ((1 - v59) / 0.12 or 1) or 1)) * 0.9;
                local UDim2_fromOffset = UDim2.fromOffset;
                local v60 = math.sin(v59 * 6.283 + i) * 0.8;
                v57.Position = UDim2_fromOffset(v + math.round(v60), math.floor(math_min_ret * v59) + 35);
            end;
        end;
    end;

    p42.Neck = p42.Neck + ((Cap <= Rage and 1 or 0) - p42.Neck) * math.min(p43 * 10, 1);
    Ui.Neck.ImageTransparency = 1 - p42.Neck;

    if Raged then
        Ui.Halo.ImageColor3 = Color3_fromRGB_ret2;
        Ui.Halo.ImageTransparency = 0.35 - 0.25 * v52;
    elseif Rage >= 50 then
        Ui.Halo.ImageColor3 = Color3_fromRGB_ret3;
        Ui.Halo.ImageTransparency = 0.78 - 0.12 * v52;
    else
        Ui.Halo.ImageTransparency = 1;
    end;

    for _, v in u2 do
        local v61 = Ui:FindFirstChild("Notch" .. v);

        if v61 then
            v61.Image = v <= Rage and "rbxassetid://100738900691097" or "rbxassetid://99822575637818";
        end;
    end;

    local v62 = p44 - (Events.Pop or -10);
    Ui.Value.UIScale.Scale = v62 < 0.4 and math.exp(-v62 * 9) * 0.28 + 1 or 1;

    for _, v in u5 do
        local v63 = Ui[v.Name];
        local v64 = p44 - (Events[v.Name] or -10);

        if v64 < v.Length then
            local v65 = v64 / v.Length;
            v63.UIScale.Scale = v.From + (v.To - v.From) * (1 - (1 - math.clamp(v65, 0, 1)) ^ 3);
            v63.UIStroke.Transparency = v65 < 0.15 and 1 - v65 / 0.15 or (v65 - 0.15) / 0.85;
        else
            v63.UIStroke.Transparency = 1;
        end;
    end;

    local v66 = p44 - (Events.Flash or -10);
    local v67;

    if v66 < 0 or v66 >= 0.8 then
        v67 = 0;
    else
        local v68 = v66 / 0.8;

        if v68 < 0.12 then
            v67 = v68 / 0.12;
        else
            v67 = (1 - (v68 - 0.12) / 0.88) ^ 1.6;
        end;
    end;

    Ui.Flash.ImageTransparency = 1 - 0.95 * v67;
    local Armour = Ui:FindFirstChild("Armour");

    if Armour and Armour.Visible then
        local v69 = p44 - (Events.Crack or -10);
        local v70;

        if v69 < 0 or v69 >= 0.45 then
            v70 = 0;
        else
            local v71 = v69 / 0.45;

            if v71 < 0.15 then
                v70 = v71 / 0.15;
            else
                v70 = (1 - (v71 - 0.15) / 0.85) ^ 1.6;
            end;
        end;

        local v72 = p44 - (Events.Harden or -10);
        local v73;

        if v72 < 0 or v72 >= 0.4 then
            v73 = 0;
        else
            local v74 = v72 / 0.4;

            if v74 < 0.2 then
                v73 = v74 / 0.2;
            else
                v73 = (1 - (v74 - 0.2) / 0.8) ^ 1.6;
            end;
        end;

        Armour.UIScale.Scale = 1 + 0.12 * v73 - 0.08 * v70;
        Armour.Crack.BackgroundTransparency = 1 - math.max(v70, v73 * 0.5) * 0.7;
        local UDim2_fromOffset = UDim2.fromOffset;
        local v75 = math.sin(p44 * 70) * 1.5 * v70;
        Armour.Position = UDim2_fromOffset(math.round(v75) + 32, 98);
    end;

    for i, v in u4 do
        local v76 = Ui.Embers:FindFirstChild("Ember" .. i);

        if v76 then
            if p42.Neck > 0.5 then
                local v77 = (p44 - v.Delay) % 1.1 / 1.1;
                local v78 = math.floor(v77 * 14) / 14;
                v76.Position = UDim2.fromOffset(v.Left + math.round(v.Drift * v78), 8 - math.round(v78 * 16));

                if v77 < 0.15 then
                    v77 = 1 - v77 / 0.15 or v77;
                end;

                v76.BackgroundTransparency = v77;
            else
                v76.BackgroundTransparency = 1;
            end;
        end;
    end;
end;

function u1.StepCard(p79, p80, p81) -- Line: 303
    -- upvalues: u2 (copy), Color3_fromRGB_ret (copy), Color3_new_ret (copy)
    local Back = p80.Ui.Back;
    local Rage = p80.Rage;
    local math_clamp_ret = math.clamp(p80.Shown, 0, 1);
    Back.Fill.Size = UDim2.fromScale(math_clamp_ret, 1);

    for _, v in u2 do
        local v82 = Back:FindFirstChild("Tick" .. v);

        if v82 then
            local v83 = v <= Rage;
            v82.BackgroundColor3 = v83 and Color3_fromRGB_ret or Color3_new_ret;
            v82.BackgroundTransparency = v83 and 0.1 or 0.3;
        end;
    end;

    if Rage >= 50 then
        local v84 = 0.5 - math.cos((p81 + p80.Seed) % 1.1 / 1.1 * 3.141592653589793 * 2) * 0.5;
        Back.Ready.Transparency = 1 - (p80.Raged and 0.95 or 0.8) * v84;
    else
        Back.Ready.Transparency = 1;
    end;

    local v85 = p81 - (p80.Events.Flash or -10);
    local v86;

    if v85 < 0 or v85 >= 0.8 then
        v86 = 0;
    else
        local v87 = v85 / 0.8;

        if v87 < 0.1 then
            v86 = v87 / 0.1;
        else
            v86 = (1 - (v87 - 0.1) / 0.9) ^ 1.6;
        end;
    end;

    Back.Flash.BackgroundTransparency = 1 - v86;
end;

return u1;