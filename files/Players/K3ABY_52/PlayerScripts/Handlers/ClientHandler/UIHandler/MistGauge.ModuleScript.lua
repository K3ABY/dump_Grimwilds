-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = {};
u1.__index = u1;
local u2 = {
    Frame = "rbxassetid://115276487633037",
    Back = "rbxassetid://92465526352544",
    Fog = "rbxassetid://105206157967419",
    Wisp = "rbxassetid://140436731896331",
    Halo = "rbxassetid://92042984798486",
    Well = "rbxassetid://87620494267350",
    SegEmpty = "rbxassetid://140276112968559",
    SegFill = "rbxassetid://75328057819461",
    GemOn = "rbxassetid://95501312760583",
    GemOff = "rbxassetid://139372130558020"
};
u1.Art = u2;
local Color3_fromRGB_ret = Color3.fromRGB(201, 192, 168);
local Color3_fromRGB_ret2 = Color3.fromRGB(120, 132, 160);
local Color3_fromRGB_ret3 = Color3.fromRGB(226, 234, 246);
local Color3_fromRGB_ret4 = Color3.fromRGB(244, 247, 250);
local Color3_fromRGB_ret5 = Color3.fromRGB(225, 232, 245);

function u1.new() -- Line: 27
    -- upvalues: u1 (copy)
    local v3 = setmetatable({}, u1);
    v3.Gauges = {};

    return v3;
end;

function u1.Bind(p4, p5, p6, p7) -- Line: 33
    local v8 = p4.Gauges[p6];

    if not v8 or v8.Char ~= p7 then
        v8 = {
            Shown = nil,
            Kind = p5,
            Ui = p6,
            Char = p7,
            Seed = math.random() * 10
        };
        p4.Gauges[p6] = v8;
        p4:Dress(v8);
    end;

    p4:Run();

    return v8;
end;

function u1.Unbind(p9, p10) -- Line: 44
    p9.Gauges[p10] = nil;
end;

function u1.Dress(p11, p12) -- Line: 48
    -- upvalues: u2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy)
    local Ui = p12.Ui;

    if p12.Kind ~= "Heart" then
        Ui.Well.Image = u2.Well;

        for _, child in Ui.Segments:GetChildren() do
            if child.Name:match("^Empty") then
                child.Image = u2.SegEmpty;
                child.ImageColor3 = Color3_fromRGB_ret;
            elseif child.Name:match("^Fill") then
                child.Image = u2.SegFill;
                child.ImageColor3 = Color3_fromRGB_ret3;
            end;
        end;

        return;
    end;

    Ui.Frame.Image = u2.Frame;
    Ui.Frame.ImageColor3 = Color3_fromRGB_ret;
    Ui.Back.Image = u2.Back;
    Ui.Back.ImageColor3 = Color3_fromRGB_ret2;
    Ui.FogClip.Fog.Image = u2.Fog;
    Ui.FogClip.Fog.ImageColor3 = Color3_fromRGB_ret3;
    Ui.Wisp.Image = u2.Wisp;
    Ui.Wisp.ImageColor3 = Color3_fromRGB_ret4;
    Ui.Halo.Image = u2.Halo;
    Ui.Halo.ImageColor3 = Color3_fromRGB_ret3;
end;

function u1.Run(u13) -- Line: 75
    -- upvalues: RunService (copy)
    if u13.Connection then
        return;
    end;

    u13.Connection = RunService.RenderStepped:Connect(function(p14) -- Line: 77
        -- upvalues: u13 (copy)
        local math_min_ret = math.min(p14, 0.05);
        local os_clock_ret = os.clock();

        for i, v in u13.Gauges do
            if i.Parent and v.Char.Parent then
                if i.Visible then
                    local v15 = v.Char:GetAttribute("Mist") or 0;
                    local math_clamp_ret = math.clamp(v15, 0, 100);
                    v.Over = math.clamp((v15 - 100) / 50, 0, 1);
                    v.Shown = v.Shown or math_clamp_ret;
                    v.Shown = v.Shown + (math_clamp_ret - v.Shown) * math.min(math_min_ret * 7, 1);

                    if math.abs(math_clamp_ret - v.Shown) < 0.05 then
                        v.Shown = math_clamp_ret;
                    end;

                    if v.Kind == "Heart" then
                        u13:StepHeart(v, os_clock_ret);
                    else
                        u13:StepCard(v);
                    end;
                end;
            else
                u13.Gauges[i] = nil;
            end;
        end;

        if next(u13.Gauges) == nil then
            u13.Connection:Disconnect();
            u13.Connection = nil;
        end;
    end);
end;

function u1.StepHeart(p16, p17, p18) -- Line: 107
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy)
    local Ui = p17.Ui;
    local v19 = p17.Shown / 100;
    local math_round_ret = math.round(42 * v19);
    Ui.FogClip.Position = UDim2.fromOffset(21, 65 - math_round_ret);
    Ui.FogClip.Size = UDim2.fromOffset(23, math_round_ret);
    Ui.FogClip.Fog.Position = UDim2.fromOffset(0, math_round_ret - 42);
    local v20 = math.sin((p18 + p17.Seed) * 2.4) > 0.6 and 1 or 0;
    local v21;

    if math_round_ret > 0 then
        v21 = math_round_ret < 42;
    else
        v21 = false;
    end;

    Ui.Wisp.Visible = v21;
    Ui.Wisp.Position = UDim2.fromOffset(21, 65 - math_round_ret - 4 - v20);
    Ui.FogClip.Fog.ImageColor3 = Color3_fromRGB_ret3:Lerp(Color3_fromRGB_ret4, p17.Over or 0);
    local v22;

    if (p17.Over or 0) > 0 then
        v22 = math.sin((p18 + p17.Seed) * (3 + 3 * p17.Over)) * 0.2 + 0.8;
    elseif p17.Shown >= 99.5 then
        v22 = math.sin((p18 + p17.Seed) * 3) * 0.2 + 0.7;
    else
        v22 = p17.Shown <= 0.5 and 0 or 0.08 + 0.22 * v19;
    end;

    Ui.Halo.ImageTransparency = 1 - v22;
end;

function u1.StepCard(p23, p24) -- Line: 131
    -- upvalues: u2 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret (copy)
    local Segments = p24.Ui.Segments;

    for i = 1, 4 do
        local v25 = math.clamp(p24.Shown - (i - 1) * 25, 0, 25) / 25 * 56;
        local math_round_ret = math.round(v25);
        local v26 = Segments:FindFirstChild("Fill" .. i);
        local v27 = Segments:FindFirstChild("Gem" .. i);

        if v26 then
            v26.Visible = math_round_ret >= 2;
            v26.Size = UDim2.fromOffset(math.max(math_round_ret, 2), 6);
        end;

        local v28;

        if v27 then
            local v29 = p24.Shown >= i * 25 - 0.5;
            v27.Image = v29 and u2.GemOn or u2.GemOff;
            v27.ImageColor3 = v29 and Color3_fromRGB_ret5 or Color3_fromRGB_ret;
            v28 = i;
        else
            v28 = i;
        end;
    end;
end;

return u1;