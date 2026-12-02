-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local Players = game:GetService("Players");
local Debris = game:GetService("Debris");
local LocalPlayer = Players.LocalPlayer;
local GatherNode = require(script.Parent.GatherNode);
local Data = GatherNode.Data;
local u1 = setmetatable({}, GatherNode);
u1.__index = u1;
local u2 = {
    [Enum.KeyCode.W] = true,
    [Enum.KeyCode.A] = true,
    [Enum.KeyCode.S] = true,
    [Enum.KeyCode.D] = true,
    [Enum.KeyCode.Up] = true,
    [Enum.KeyCode.Down] = true,
    [Enum.KeyCode.Left] = true,
    [Enum.KeyCode.Right] = true
};
local u3 = {
    Coal = true,
    Iron = true,
    Deep = true
};
local Color3_fromRGB_ret = Color3.fromRGB(255, 240, 200);

function u1.new(p4) -- Line: 22
    -- upvalues: GatherNode (copy), u1 (copy)
    local v5 = GatherNode.new(p4);
    local u6 = setmetatable(v5, u1);
    u6.Name = "Vein";
    u6.OreSizes = {};
    u6.OreOrder = {};
    u6.OreShown = {};
    u6.GlowBase = {};
    u6.Colours = {};
    local Ores = p4:FindFirstChild("Ores");

    if Ores then
        for _, descendant in Ores:GetDescendants() do
            if descendant:IsA("BasePart") then
                u6.OreSizes[descendant] = descendant.Size;
                u6.OreShown[descendant] = true;
                table.insert(u6.OreOrder, descendant);
            end;
        end;
    end;

    table.sort(u6.OreOrder, function(p7, p8) -- Line: 40
        return p7.Name < p8.Name;
    end);
    local Glows = p4:FindFirstChild("Glows");

    if Glows then
        for _, descendant in Glows:GetDescendants() do
            if descendant:IsA("BasePart") and descendant.Name == "Glow" then
                u6.GlowBase[descendant] = descendant.Transparency;
            end;
        end;
    end;

    u6:ApplyKind();
    u6:ApplyDormant(true);
    u6:UpdateOres(true);
    u6:RefreshPrompt();
    u6.Connects.Kind = p4:GetAttributeChangedSignal("Kind"):Connect(function() -- Line: 55
        -- upvalues: u6 (copy)
        u6:ApplyKind();
    end);
    u6.Connects.Dormant = p4:GetAttributeChangedSignal("Dormant"):Connect(function() -- Line: 58
        -- upvalues: u6 (copy)
        u6:ApplyDormant(false);
    end);
    u6.Connects.HP = p4:GetAttributeChangedSignal("VeinHP"):Connect(function() -- Line: 61
        -- upvalues: u6 (copy)
        u6:UpdateOres(false);
        local v9 = u6:GatherUI();

        if v9 then
            v9:RefreshStrikePips(u6);
        end;
    end);

    return u6;
end;

function u1.Kind(p10) -- Line: 71
    return p10.Model:GetAttribute("Kind") or "Coal";
end;

function u1.Info(p11) -- Line: 75
    -- upvalues: Data (copy)
    return Data.Veins[p11:Kind()] or Data.Veins.Coal;
end;

function u1.GetPromptText(p12) -- Line: 79
    return p12:Info().Prompt;
end;

function u1.ApplyKind(p13) -- Line: 83
    -- upvalues: u3 (copy)
    local v14 = p13:Kind();
    local v15 = p13:Info();

    if u3[v14] then
        for i in p13.OreSizes do
            i.Color = v15.Colour;

            if v15.Material then
                i.Material = v15.Material;
            end;
        end;

        for i in p13.GlowBase do
            i.Color = v15.Glow;
        end;
    end;

    table.clear(p13.Colours);

    for _, descendant in p13.Model:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Name ~= "InteractionPart" then
            p13.Colours[descendant] = descendant.Color;
        end;
    end;

    local PromptUI = p13:GetPromptUI();

    if PromptUI and p13.Prompt then
        PromptUI:SetText(p13.Prompt, p13:GetPromptText());
    end;
end;

function u1.ApplyDormant(p16, p17) -- Line: 109
    -- upvalues: TweenService (copy), GatherNode (copy)
    local Attribute = p16.Model:GetAttribute("Dormant");

    for i, v in p16.GlowBase do
        if p17 then
            i.Transparency = Attribute and 0.92 or v;
        else
            TweenService:Create(i, TweenInfo.new(Attribute and 0.3 or 1.2, Enum.EasingStyle.Quad), {
                Transparency = Attribute and 0.92 or v
            }):Play();
        end;
    end;

    if not (p17 or (Attribute or not p16.InteractionPart)) then
        GatherNode.Emit("OreHit", p16.InteractionPart.Position, 0.6);
        GatherNode.Sound("Sounds.VeinShimmer", p16.InteractionPart.Position, 0.6);
    end;

    p16:RefreshPrompt();
end;

function u1.UpdateOres(p18, p19) -- Line: 125
    -- upvalues: GatherNode (copy), TweenService (copy)
    local v20 = p18.Model:GetAttribute("VeinHP") or 1;
    local v21 = p18.Model:GetAttribute("VeinMaxHP") or 1;
    local v22 = #p18.OreOrder;
    local v23 = v20 / math.max(v21, 1);
    local v24 = v22 * math.clamp(v23, 0, 1);
    local math_ceil_ret = math.ceil(v24);

    for i, v in p18.OreOrder do
        local v25 = i <= math_ceil_ret;

        if v.Parent and p18.OreShown[v] ~= v25 then
            p18.OreShown[v] = v25;
            local v26 = p18.OreSizes[v];

            if p19 then
                v.Size = v25 and v26 and v26 or v26 * 0.3;
                v.Transparency = v25 and 0 or 1;
            elseif v25 then
                TweenService:Create(v, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    Transparency = 0,
                    Size = v26
                }):Play();
            else
                GatherNode.Emit("OreHit", v.Position, 0.7);

                if p18:Kind() == "Geode" then
                    GatherNode.Sound("Sounds.GeodeCrack", v.Position, 0.4, 1.25);
                end;

                TweenService:Create(v, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                    Transparency = 1,
                    Size = v26 * 0.3
                }):Play();
            end;
        end;
    end;
end;

function u1.Interact(u27) -- Line: 151
    -- upvalues: UserInputService (copy), u2 (copy)
    u27:Client():LockControls(true);
    u27:SetBusy(true);
    u27.Mining = true;
    u27:ClearConnect("StopKeys");
    u27.Connects.StopKeys = UserInputService.InputBegan:Connect(function(p28, p29) -- Line: 157
        -- upvalues: u2 (ref), u27 (copy)
        if p29 then
            return;
        end;

        if u2[p28.KeyCode] or p28.KeyCode == Enum.KeyCode.Thumbstick1 then
            u27:Stop();
        end;
    end);
    u27.Connects.StopStick = UserInputService.InputChanged:Connect(function(p30) -- Line: 163
        -- upvalues: u27 (copy)
        if p30.KeyCode == Enum.KeyCode.Thumbstick1 and p30.Position.Magnitude > 0.6 then
            u27:Stop();
        end;
    end);
end;

function u1.Stop(u31) -- Line: 170
    if not u31.Mining or u31.Stopping then
        return;
    end;

    u31.Stopping = true;
    local v32 = u31:GatherUI();

    if v32 then
        v32:StopStrike(u31);
    end;

    task.spawn(function() -- Line: 177
        -- upvalues: u31 (copy)
        u31.InteractableHandler.InteractRequest:InvokeServer("Action", u31.Model, "Stop");
    end);
end;

function u1.Strike(p33, p34) -- Line: 182
    return p33.InteractableHandler.InteractRequest:InvokeServer("Action", p33.Model, "Strike", p34);
end;

function u1.MiningReady(p35) -- Line: 186
    if not p35.Mining then
        return;
    end;

    local v36 = p35:GatherUI();

    if v36 then
        v36:StartStrike(p35);
    end;
end;

function u1.MiningEnded(p37) -- Line: 194
    p37.Mining = false;
    p37.Stopping = false;
    p37:ClearConnect("StopKeys");
    p37:ClearConnect("StopStick");
    local v38 = p37:GatherUI();

    if v38 then
        v38:StopStrike(p37);
    end;

    p37:Client():LockControls(false);
    p37:SetBusy(false);
end;

function u1.Flash(p39, p40) -- Line: 207
    -- upvalues: Color3_fromRGB_ret (copy), TweenService (copy)
    for i, v in p39.Colours do
        if i.Parent and i.Transparency < 1 then
            i.Color = v:Lerp(Color3_fromRGB_ret, p40);
            TweenService:Create(i, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                Color = v
            }):Play();
        end;
    end;
end;

function u1.Aim(p41, p42) -- Line: 216
    local Position = p41.InteractionPart.Position;

    if p42 then
        p42 = p42:FindFirstChild("HumanoidRootPart");
    end;

    local v43 = Vector3.new(1, 0, 0);

    if p42 then
        local v44 = p42.Position - Position;
        local Vector3_new_ret = Vector3.new(v44.X, 0, v44.Z);

        if Vector3_new_ret.Magnitude > 0.05 then
            v43 = Vector3_new_ret.Unit;
        end;
    end;

    return Position, v43;
end;

function u1.RockParts(p45) -- Line: 230
    local v46 = {};

    for _, descendant in (p45.Model:FindFirstChild("Rocks") or p45.Model):GetDescendants() do
        if descendant:IsA("BasePart") and (descendant.Name ~= "InteractionPart" and descendant.Transparency < 1) then
            table.insert(v46, descendant);
        end;
    end;

    return v46;
end;

local function launchChunk(p47, p48, p49, p50) -- Line: 241
    -- upvalues: TweenService (copy), Debris (copy)
    local Part = Instance.new("Part");
    Part.Name = "VeinChunk";
    Part.Size = Vector3.new(1, 1, 1) * (math.random(28, 46) / 100);
    Part.Material = p47.Material;
    Part.Color = p47.Color;
    Part.CanCollide = true;
    Part.CollisionGroup = "Debris";
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Massless = true;
    Part.CFrame = CFrame.new(p48) * CFrame.Angles(math.random() * 6.28, math.random() * 6.28, math.random() * 6.28);
    Part.AssemblyLinearVelocity = p49;
    Part.AssemblyAngularVelocity = p50;
    Part.Parent = workspace.IgnoreFolder;
    local v51 = math.random(150, 230) / 100;
    task.delay(v51, function() -- Line: 258
        -- upvalues: Part (copy), TweenService (ref)
        if Part.Parent then
            TweenService:Create(Part, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                Transparency = 1,
                Size = Part.Size * 0.5
            }):Play();
        end;
    end);
    Debris:AddItem(Part, v51 + 0.35);
end;

function u1.Chunks(p52, p53, p54, p55) -- Line: 266
    -- upvalues: launchChunk (copy)
    local v56 = p52:RockParts();

    if #v56 == 0 then
        return;
    end;

    local v57, v58 = p52:Aim(p53);
    local v59 = v57 + v58 * 1.1 - Vector3.new(0, 0.8, 0);

    for i = 1, p54 do
        local v60 = math.random(-60, 60) / 100;
        local v61 = math.random(90, 160) / 100;
        local v62 = math.random(-60, 60) / 100;
        local Vector3_new_ret = Vector3.new(v60, v61, v62);
        local v63 = v58 * math.random(9, 14) * p55 + Vector3_new_ret * 5;
        local v64 = v56[math.random(1, #v56)];
        local math_random_ret = math.random(-12, 12);
        local math_random_ret2 = math.random(-12, 12);
        launchChunk(v64, v59, v63, (Vector3.new(math_random_ret, math_random_ret2, math.random(-12, 12))));
        local _ = i;
    end;
end;

function u1.VeinHit(p65, p66, p67) -- Line: 278
    -- upvalues: GatherNode (copy), LocalPlayer (copy)
    if not p65.InteractionPart then
        return;
    end;

    local v68, v69 = p65:Aim(p66);
    local v70 = v68 + v69 * 1.2 - Vector3.new(0, 0.9, 0);
    local v71 = p67 == "Flawless";
    local v72 = p67 ~= "Glancing";
    p65:Flash(v72 and 0.85 or 0.4);
    GatherNode.Emit("OreHit", v70, v71 and 1.6 or (v72 and 1 or 0.5));
    p65:Chunks(p66, v71 and math.random(12, 16) or (v72 and math.random(7, 10) or math.random(3, 5)), v72 and 1 or 0.7);

    if v72 then
        GatherNode.Sound("Sounds.PickImpact" .. math.random(1, 4), v70, nil, v71 and 1.08 or 1);

        if v71 then
            GatherNode.Sound("Sounds.AimGlint", v70, 0.7, 1.2);
        end;
    else
        GatherNode.Sound("Sounds.PickImpact" .. math.random(1, 4), v70, 0.55, 0.78);
        GatherNode.Sound("Sounds.BluntThud", v70, 0.35, 0.9);
    end;

    local v73 = p66 == LocalPlayer.Character and p65:GatherUI();

    if v73 then
        v73:Kick(v72 and 0.18 or 0.3, 0.12);
    end;
end;

function u1.VeinBreak(p74, p75) -- Line: 304
    -- upvalues: GatherNode (copy), launchChunk (copy), LocalPlayer (copy), TweenService (copy)
    if p74.Broken or not p74.InteractionPart then
        return;
    end;

    p74.Broken = true;
    local v76 = p74:Kind();
    local v77 = p74.InteractionPart.Position - Vector3.new(0, 0.6, 0);
    local v78 = v76 == "Wall";
    GatherNode.Emit("OreHit", v77, v78 and 5 or 3);
    GatherNode.Emit("Combat.DodgeDust", v77 - Vector3.new(0, 1, 0), v78 and 4 or 2);
    GatherNode.Sound("Sounds.OreCrumble", v77, v78 and 1.4 or 1, v78 and 0.8 or 1);

    if v78 then
        GatherNode.Sound("Sounds.WallCollapse", v77, 0.95);
    elseif v76 == "Geode" then
        GatherNode.Sound("Sounds.GeodeCrack", v77, 0.85);
    end;

    local v79 = p74:RockParts();

    if #v79 > 0 then
        for i = 1, v78 and 22 or 12 do
            local v80 = math.random() * 3.141592653589793 * 2;
            local math_cos_ret = math.cos(v80);
            local math_sin_ret = math.sin(v80);
            local Vector3_new_ret = Vector3.new(math_cos_ret, 0, math_sin_ret);
            local v81 = v79[math.random(1, #v79)];
            local v82 = Vector3_new_ret * math.random(6, 11);
            local v83 = math.random(40, 80) / 10;
            local v84 = v82 + Vector3.new(0, v83, 0);
            local math_random_ret = math.random(-12, 12);
            local math_random_ret2 = math.random(-12, 12);
            launchChunk(v81, v77, v84, (Vector3.new(math_random_ret, math_random_ret2, math.random(-12, 12))));
            local _ = i;
        end;
    end;

    local v85 = p74:GatherUI();

    if v85 then
        v85:Kick(v78 and 0.7 or 0.35, v78 and 0.5 or 0.25);

        if p75 == LocalPlayer.Character then
            v85:StrikeWord(v78 and "Wall Broken" or (v76 == "Geode" and "Geode Cracked" or "Vein Broken"), "Flawless");
        end;
    end;

    for _, descendant in p74.Model:GetDescendants() do
        if descendant:IsA("Light") then
            TweenService:Create(descendant, TweenInfo.new(0.8, Enum.EasingStyle.Quad), {
                Brightness = 0
            }):Play();
        end;
    end;

    for _, descendant in p74.Model:GetDescendants() do
        if descendant:IsA("BasePart") and (descendant.Name ~= "InteractionPart" and not descendant:GetAttribute("Keep")) then
            local CFrame2 = descendant.CFrame;
            task.delay(math.random() * 0.15, function() -- Line: 341
                -- upvalues: descendant (copy), TweenService (ref), CFrame2 (copy)
                if descendant.Parent then
                    TweenService:Create(descendant, TweenInfo.new(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Transparency = 1,
                        CFrame = CFrame2 - Vector3.new(0, 0.55, 0)
                    }):Play();
                end;
            end);
        end;
    end;

    p74:RefreshPrompt();
end;

function u1.Destroy(p86) -- Line: 351
    -- upvalues: GatherNode (copy)
    if p86.Mining then
        local v87 = p86:GatherUI();

        if v87 then
            v87:StopStrike(p86);
        end;

        p86:Client():LockControls(false);
    end;

    GatherNode.Destroy(p86);
end;

return u1;