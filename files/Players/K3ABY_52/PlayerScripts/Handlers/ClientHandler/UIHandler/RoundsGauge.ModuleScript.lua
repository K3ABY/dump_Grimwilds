-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = {};
u1.__index = u1;
local u2 = {
    Ring = "rbxassetid://116891537449633",
    Body = "rbxassetid://94942884605692",
    Chamber6 = "rbxassetid://111735506216914",
    Hole6 = "rbxassetid://131054283152527",
    Chamber8 = "rbxassetid://91252587875081",
    Hole8 = "rbxassetid://73088513433466",
    Flute = "rbxassetid://92618726695332",
    Halo = "rbxassetid://135728381322950",
    Bar = "rbxassetid://89921984694344",
    Pip6 = "rbxassetid://126399263466559",
    Pip6Storm = "rbxassetid://82137243695428",
    PipEmpty6 = "rbxassetid://87895475894367",
    Pip8 = "rbxassetid://125887232947466",
    Pip8Storm = "rbxassetid://83337632821573",
    PipEmpty8 = "rbxassetid://75958732278675"
};
u1.Art = u2;
local Color3_fromRGB_ret = Color3.fromRGB(201, 192, 168);
local Color3_fromRGB_ret2 = Color3.fromRGB(240, 206, 112);
local Color3_fromRGB_ret3 = Color3.fromRGB(226, 178, 112);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 224, 110);
local Color3_fromRGB_ret5 = Color3.fromRGB(120, 118, 128);
local Color3_fromRGB_ret6 = Color3.fromRGB(132, 128, 120);

local function flashCurve(p3, p4, p5) -- Line: 34
    if p3 < 0 or p4 <= p3 then
        return 0;
    end;

    local v6 = p3 / p4;

    if v6 < p5 then
        return v6 / p5;
    end;

    return (1 - (v6 - p5) / (1 - p5)) ^ 1.6;
end;

function u1.new() -- Line: 43
    -- upvalues: u1 (copy)
    local v7 = setmetatable({}, u1);
    v7.Gauges = {};

    return v7;
end;

function u1.Bind(p8, p9, p10, p11) -- Line: 49
    local v12 = p8.Gauges[p10];

    if not v12 or v12.Char ~= p11 then
        v12 = {
            Shown = nil,
            Speed = 0,
            Storm = 0,
            NextSpark = 0,
            Kind = p9,
            Ui = p10,
            Char = p11,
            Events = {},
            Seed = math.random() * 10
        };
        p8.Gauges[p10] = v12;
        p8:Dress(v12);
    end;

    p8:Run();

    return v12;
end;

function u1.Unbind(p13, p14) -- Line: 60
    p13.Gauges[p14] = nil;
end;

function u1.Dress(p15, p16) -- Line: 64
    -- upvalues: u2 (copy)
    local Ui = p16.Ui;

    if p16.Kind ~= "Heart" then
        Ui.Well.Image = u2.Bar;

        return;
    end;

    Ui.Ring.Image = u2.Ring;
    Ui.Body.Image = u2.Body;
    Ui.Halo.Image = u2.Halo;

    for _, child in Ui.Flutes:GetChildren() do
        child.Image = u2.Flute;
    end;
end;

function u1.Run(u17) -- Line: 78
    -- upvalues: RunService (copy)
    if u17.Connection then
        return;
    end;

    u17.Connection = RunService.RenderStepped:Connect(function(p18) -- Line: 80
        -- upvalues: u17 (copy)
        local math_min_ret = math.min(p18, 0.05);
        local os_clock_ret = os.clock();

        for i, v in u17.Gauges do
            if i.Parent and v.Char.Parent then
                if i.Visible then
                    u17:Step(v, math_min_ret, os_clock_ret);
                end;
            else
                u17.Gauges[i] = nil;
            end;
        end;

        if next(u17.Gauges) == nil then
            u17.Connection:Disconnect();
            u17.Connection = nil;
        end;
    end);
end;

function u1.Read(p19, p20, p21) -- Line: 98
    local Char = p20.Char;
    local v22 = Char:GetAttribute("RoundsCap") or 6;
    local math_max_ret = math.max(v22, 1);
    local v23 = Char:GetAttribute("Rounds") or math_max_ret;
    local math_clamp_ret = math.clamp(v23, 0, math_max_ret);
    local Rounds = p20.Rounds;

    if Rounds and math_clamp_ret ~= Rounds then
        if math_clamp_ret < Rounds then
            p20.Events.Shot = p21;
        elseif math_clamp_ret == math_max_ret and Rounds < math_max_ret then
            p20.Events.Reload = p21;

            if p20.Shown then
                p20.Shown = p20.Shown + math_max_ret;
            end;
        end;
    end;

    p20.Rounds = math_clamp_ret;
    p20.Cap = math_max_ret;

    return math_clamp_ret, math_max_ret;
end;

function u1.Step(p24, p25, p26, p27) -- Line: 118
    local v28, v29 = p24:Read(p25, p27);
    local v30 = p25.Char:GetAttribute("Stormcalled") and 1 or 0;
    p25.Storm = p25.Storm + (v30 - p25.Storm) * math.min(p26 * 6, 1);

    if p25.Kind == "Heart" then
        p24:StepHeart(p25, p26, p27, v28, v29);

        return;
    end;

    p24:StepCard(p25, p27, v28, v29);
end;

function u1.StepHeart(p31, p32, p33, p34, p35, p36) -- Line: 129
    -- upvalues: u2 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy)
    local Ui = p32.Ui;
    local v37 = p36 - p35;

    if p32.Shown == nil then
        p32.Shown = v37;
    end;

    local v38 = p34 - (p32.Events.Reload or -10) < 0.9;
    p32.Speed = p32.Speed + (v37 - p32.Shown) * (v38 and 90 or 240) * p33;
    p32.Speed = p32.Speed * math.exp(-(v38 and 9 or 16) * p33);
    p32.Shown = p32.Shown + p32.Speed * p33;

    if math.abs(v37 - p32.Shown) < 0.002 and math.abs(p32.Speed) < 0.01 then
        p32.Shown = v37;
        p32.Speed = 0;
    end;

    local v39 = p36 <= 6;
    local v40 = v39 and 13 or 13.5;
    local v41 = v39 and 14 or 12;
    local v42 = v39 and u2.Chamber6 or u2.Chamber8;
    local v43 = v39 and u2.Hole6 or u2.Hole8;
    local v44 = 6.283185307179586 / p36;
    local Storm = p32.Storm;
    local v45 = Color3_fromRGB_ret3:Lerp(Color3_fromRGB_ret4, Storm);

    for i = 1, 8 do
        local v46 = Ui.Chambers:FindFirstChild("Chamber" .. i);
        local v47 = Ui.Flutes:FindFirstChild("Flute" .. i);
        local v48 = i - 1;
        local v49 = v48 < p36;

        if v46 then
            v46.Visible = v49;

            if v49 then
                local v50 = -1.5707963267948966 + (v48 - p32.Shown) * v44;
                v46.Size = UDim2.fromOffset(v41, v41);
                local UDim2_fromOffset = UDim2.fromOffset;
                local v51 = 32 + math.cos(v50) * v40 - v41 / 2;
                local math_round_ret = math.round(v51);
                local v52 = 48 + math.sin(v50) * v40 - v41 / 2;
                v46.Position = UDim2_fromOffset(math_round_ret, (math.round(v52)));
                local v53 = v37 <= v48;
                v46.Image = v53 and v42 and v42 or v43;
                v46.ImageColor3 = v53 and v45 and v45 or Color3.new(1, 1, 1);
            end;
        end;

        local v54;

        if v47 then
            v47.Visible = v49;

            if v49 then
                local v55 = -1.5707963267948966 + (v48 + 0.5 - p32.Shown) * v44;
                local UDim2_fromOffset = UDim2.fromOffset;
                local v56 = math.cos(v55) * 19 + 32 - 3;
                local math_round_ret = math.round(v56);
                local v57 = math.sin(v55) * 19 + 48 - 3;
                v47.Position = UDim2_fromOffset(math_round_ret, (math.round(v57)));
                v54 = i;
            else
                v54 = i;
            end;
        else
            v54 = i;
        end;
    end;

    Ui.Ring.ImageColor3 = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, Storm);
    Ui.Body.ImageColor3 = Color3_fromRGB_ret5:Lerp(Color3_fromRGB_ret6, Storm);
    local v58 = math.sin((p34 + p32.Seed) * 5.2) * 0.5 + 0.5;
    local v59 = math.random() < 0.08 and 0.25 or 0;
    Ui.Halo.ImageTransparency = 1 - Storm * math.min(0.95, v58 * 0.3 + 0.45 + v59);
    Ui.Glow.ImageTransparency = 1 - Storm * (v58 * 0.25 + 0.2);
    local v60 = p34 - (p32.Events.Shot or -10);
    local v61;

    if v60 < 0 or v60 >= 0.35 then
        v61 = 0;
    else
        local v62 = v60 / 0.35;

        if v62 < 0.15 then
            v61 = v62 / 0.15;
        else
            v61 = (1 - (v62 - 0.15) / 0.85) ^ 1.6;
        end;
    end;

    local v63 = p34 - (p32.Events.Reload or -10);
    local v64;

    if v63 < 0 or v63 >= 0.6 then
        v64 = 0;
    else
        local v65 = v63 / 0.6;

        if v65 < 0.2 then
            v64 = v65 / 0.2;
        else
            v64 = (1 - (v65 - 0.2) / 0.8) ^ 1.6;
        end;
    end;

    Ui.Flash.ImageTransparency = 1 - math.max(v61 * 0.85, v64 * 0.5);

    if Storm <= 0.05 or p32.NextSpark > p34 then
        if Storm <= 0.05 then
            for _, child in Ui.Sparks:GetChildren() do
                child.BackgroundTransparency = 1;
            end;
        end;

        return;
    end;

    p32.NextSpark = p34 + 0.07;

    for _, child in Ui.Sparks:GetChildren() do
        if math.random() < 0.45 then
            local v66 = math.random() * 2 * 3.141592653589793;
            local v67 = 25 + math.random() * 5;
            local UDim2_fromOffset = UDim2.fromOffset;
            local v68 = 32 + math.cos(v66) * v67;
            local math_round_ret = math.round(v68);
            local v69 = 48 + math.sin(v66) * v67;
            child.Position = UDim2_fromOffset(math_round_ret, (math.round(v69)));
            child.BackgroundTransparency = 1 - Storm * (0.6 + 0.4 * math.random());
            child.Size = math.random() < 0.3 and UDim2.fromOffset(3, 1) or UDim2.fromOffset(2, 2);
        else
            child.BackgroundTransparency = 1;
        end;
    end;
end;

function u1.StepCard(p70, p71, p72, p73, p74) -- Line: 209
    -- upvalues: u2 (copy)
    local Ui = p71.Ui;
    local v75 = 232 / p74;
    local v76 = p71.Storm > 0.5 and u2.Pip6Storm or u2.Pip6;
    local v77 = p72 - (p71.Events.Shot or -10);
    local v78;

    if v77 < 0 or v77 >= 0.35 then
        v78 = 0;
    else
        local v79 = v77 / 0.35;

        if v79 < 0.15 then
            v78 = v79 / 0.15;
        else
            v78 = (1 - (v79 - 0.15) / 0.85) ^ 1.6;
        end;
    end;

    for i = 1, 8 do
        local v80 = Ui.Pips:FindFirstChild("Pip" .. i);
        local v81;

        if v80 then
            v80.Visible = i <= p74;

            if i <= p74 then
                local math_floor_ret = math.floor(3 + (i - 1) * v75 + 1);
                local math_floor_ret2 = math.floor(3 + i * v75 - 2);
                v80.Size = UDim2.fromOffset(math_floor_ret2 - math_floor_ret + 1, 6);
                v80.Position = UDim2.fromOffset(math_floor_ret + 6, 8);
                v80.Image = i <= p73 and v76 and v76 or u2.PipEmpty6;
                v80.ImageTransparency = i == p73 + 1 and (0.5 * v78 or 0) or 0;
                v81 = i;
            else
                v81 = i;
            end;
        else
            v81 = i;
        end;
    end;
end;

return u1;