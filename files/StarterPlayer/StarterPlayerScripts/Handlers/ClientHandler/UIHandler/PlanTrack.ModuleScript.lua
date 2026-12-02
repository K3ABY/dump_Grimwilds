-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local u1 = {};
u1.__index = u1;
local Color3_fromRGB_ret = Color3.fromRGB(232, 214, 176);
local Color3_fromRGB_ret2 = Color3.fromRGB(140, 130, 150);
local Color3_fromRGB_ret3 = Color3.fromRGB(176, 166, 154);
local Color3_fromRGB_ret4 = Color3.fromRGB(176, 140, 230);
local Color3_fromRGB_ret5 = Color3.fromRGB(226, 120, 96);
local Color3_fromRGB_ret6 = Color3.fromRGB(200, 185, 220);
local Color3_fromRGB_ret7 = Color3.fromRGB(120, 110, 130);
local Color3_fromRGB_ret8 = Color3.fromRGB(150, 90, 80);
local Color3_fromRGB_ret9 = Color3.fromRGB(215, 190, 255);
local Color3_fromRGB_ret10 = Color3.fromRGB(120, 112, 130);
local Color3_fromRGB_ret11 = Color3.fromRGB(110, 90, 90);
local Color3_fromRGB_ret12 = Color3.fromRGB(226, 190, 120);
local TweenInfo_new_ret = TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true);

local function iconFor(p2) -- Line: 25
    local v3 = p2 and (p2.Image and tostring(p2.Image)) or "";

    if v3 ~= "" and not v3:find("rbxasset") then
        v3 = "rbxassetid://" .. v3;
    end;

    return v3;
end;

local function parseSteps(p4) -- Line: 33
    local v5 = {};

    for i in string.gmatch(p4 or "", "[^;]+") do
        local v6, v7 = i:match("^([^|]*)|?(.*)$");
        table.insert(v5, {
            Move = v6,
            Target = v7 or ""
        });
    end;

    return v5;
end;

local function parseSet(p8) -- Line: 42
    local v9 = {};

    for i in string.gmatch(p8 or "", "[^,]+") do
        v9[tonumber(i) or i] = true;
    end;

    return v9;
end;

function u1.new(p10) -- Line: 50
    -- upvalues: u1 (copy), RunService (copy)
    local u11 = setmetatable({}, u1);
    u11.Handler = p10;
    u11.Frame = p10.MainUI.UI.Game:FindFirstChild("PlanTrack");
    u11.Model = nil;
    u11.Key = nil;
    u11.Pulses = {};
    u11.Clock = 0;

    if not u11.Frame then
        return u11;
    end;

    u11.Frame.Visible = false;
    u11.Body = u11.Frame:FindFirstChild("Body");
    local HudScale = u11.Frame:FindFirstChild("HudScale");

    if HudScale then
        HudScale:GetPropertyChangedSignal("Scale"):Connect(function() -- Line: 65
            -- upvalues: u11 (copy)
            if u11.Frame.Visible then
                u11:Place();
            end;
        end);
    end;

    RunService.Heartbeat:Connect(function(p12) -- Line: 71
        -- upvalues: u11 (copy)
        local v13 = u11;
        v13.Clock = v13.Clock + p12;

        if u11.Clock < 0.2 then
            return;
        end;

        u11.Clock = 0;
        u11:Scan();
    end);

    return u11;
end;

function u1.Find(p14) -- Line: 80
    if p14.Model and (p14.Model.Parent and p14.Model:GetAttribute("GambitSteps")) then
        return p14.Model;
    end;

    for _, v in { "Enemies", "Allies" } do
        local v15 = workspace:FindFirstChild(v);

        if v15 then
            for _, child in v15:GetChildren() do
                if child:GetAttribute("GambitSteps") then
                    return child;
                end;
            end;
        end;
    end;

    return nil;
end;

function u1.Scan(p16) -- Line: 97
    local v17 = p16:Find();

    if not v17 then
        if p16.Frame.Visible then
            p16:Hide();
        end;

        p16.Model = nil;
        p16.Key = nil;

        return;
    end;

    p16.Model = v17;
    local table_concat_ret = table.concat({
        tostring(v17:GetAttribute("GambitSteps")),
        tostring(v17:GetAttribute("GambitIndex")),
        tostring(v17:GetAttribute("GambitBroken")),
        (tostring(v17:GetAttribute("GambitPerfect")))
    }, "#");

    if table_concat_ret == p16.Key and p16.Frame.Visible then
        return;
    end;

    local v18 = not p16.Frame.Visible or (p16.Key == nil and true or p16.Key:match("^[^#]*") ~= table_concat_ret:match("^[^#]*"));
    p16.Key = table_concat_ret;
    p16:Apply(v17, v18);
end;

function u1.Place(p19) -- Line: 120
    local TurnOrder = p19.Handler.MainUI.UI.Game:FindFirstChild("TurnOrder");
    local HudScale = p19.Frame:FindFirstChild("HudScale");
    local v20 = HudScale and HudScale.Scale or 1;
    local v21;

    if TurnOrder then
        local HudScale2 = TurnOrder:FindFirstChild("HudScale");
        v21 = TurnOrder.Position.Y.Offset + TurnOrder.Size.Y.Offset * (HudScale2 and HudScale2.Scale or 1);
    else
        v21 = 6;
    end;

    p19.Frame.Position = UDim2.new(0.5, 0, 0, (math.round(v21 + 4 * v20)));
end;

function u1.StopPulses(p22) -- Line: 133
    for _, v in p22.Pulses do
        v:Cancel();
    end;

    p22.Pulses = {};
end;

function u1.Apply(p23, p24, p25) -- Line: 140
    -- upvalues: ReplicatedStorage (copy), parseSteps (copy), parseSet (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret2 (copy), TweenService (copy), TweenInfo_new_ret2 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret3 (copy), TweenInfo_new_ret3 (copy), Color3_fromRGB_ret6 (copy), TweenInfo_new_ret (copy)
    local ActionData = require(ReplicatedStorage.Data.ActionData);
    local v26 = parseSteps(p24:GetAttribute("GambitSteps"));
    local v27 = tonumber(p24:GetAttribute("GambitIndex")) or 1;
    local v28 = parseSet(p24:GetAttribute("GambitBroken"));
    local v29 = p24:GetAttribute("GambitPerfect") == true;
    local Body = p23.Body;
    Body.Title.Text = v29 and "The Perfect Plan" or "Three Moves Ahead";
    Body.Title.TextColor3 = v29 and Color3_fromRGB_ret12 or Color3_fromRGB_ret4;
    local v30 = 0;

    for _ in v28 do
        v30 = v30 + 1;
    end;

    Body.Seal.Sub.Text = v29 and "Break two to stop it  " .. v30 .. "/2" or "Break any step";
    p23:StopPulses();

    for i = 1, 3 do
        local v31 = Body:FindFirstChild("Step" .. i);
        local v32 = v26[i];

        if v31 then
            v31.Visible = v32 ~= nil;
        end;

        local v33;

        if v31 and v32 then
            local v34 = ActionData[v32.Move];
            local Socket = v31.Socket;
            local Icon = Socket.Icon;
            local Halo = v31.Halo;
            local Visible = Socket.Cross.Visible;
            local v35 = v34 and v34.Image and (tostring(v34.Image) or "") or "";

            if v35 ~= "" and not v35:find("rbxasset") then
                v35 = "rbxassetid://" .. v35;
            end;

            Icon.Image = v35;
            v31.Move.Text = v34 and v34.Name or v32.Move;
            v31.Target.Text = v32.Target == "" and "everyone" or ("on " .. v32.Target or "everyone");
            Socket.Cross.Visible = v28[i] == true;
            Halo.Visible = false;
            v31.Numeral.TextColor3 = Color3_fromRGB_ret;

            if v28[i] then
                Socket.ImageColor3 = Color3_fromRGB_ret8;
                Icon.ImageColor3 = Color3_fromRGB_ret11;
                v31.Move.Text = "Broken";
                v31.Move.TextColor3 = Color3_fromRGB_ret5;
                v31.Target.TextColor3 = Color3_fromRGB_ret2;

                if Visible or p25 then
                    v33 = i;
                else
                    Socket.Size = UDim2.fromOffset(104, 104);
                    TweenService:Create(Socket, TweenInfo_new_ret2, {
                        Size = UDim2.fromOffset(84, 84)
                    }):Play();
                    v33 = i;
                end;
            elseif i < v27 then
                Socket.ImageColor3 = Color3_fromRGB_ret7;
                Icon.ImageColor3 = Color3_fromRGB_ret10;
                v31.Move.TextColor3 = Color3_fromRGB_ret2;
                v31.Target.TextColor3 = Color3_fromRGB_ret2;
                v31.Numeral.TextColor3 = Color3_fromRGB_ret2;
                v33 = i;
            elseif i == v27 then
                Socket.ImageColor3 = Color3_fromRGB_ret9;
                Icon.ImageColor3 = Color3.new(1, 1, 1);
                v31.Move.TextColor3 = Color3_fromRGB_ret4;
                v31.Target.TextColor3 = Color3_fromRGB_ret3;
                Halo.Visible = true;
                Halo.ImageTransparency = 0.15;
                local v36 = TweenService:Create(Halo, TweenInfo_new_ret3, {
                    ImageTransparency = 0.55
                });
                v36:Play();
                table.insert(p23.Pulses, v36);
                v33 = i;
            else
                Socket.ImageColor3 = Color3_fromRGB_ret6;
                Icon.ImageColor3 = Color3.new(1, 1, 1);
                v31.Move.TextColor3 = Color3_fromRGB_ret;
                v31.Target.TextColor3 = Color3_fromRGB_ret3;
                v33 = i;
            end;
        else
            v33 = i;
        end;
    end;

    if p25 or not p23.Frame.Visible then
        p23:Place();
        p23.Frame.Visible = true;
        local Pop = Body:FindFirstChild("Pop");

        if Pop then
            Pop.Scale = 0.85;
            TweenService:Create(Pop, TweenInfo_new_ret, {
                Scale = 1
            }):Play();
        end;
    end;
end;

function u1.Hide(p37) -- Line: 218
    p37:StopPulses();
    p37.Frame.Visible = false;
end;

return u1;