-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local HttpService = game:GetService("HttpService");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local Color3_fromRGB_ret = Color3.fromRGB(196, 176, 255);
local u1 = {};
local u2 = {
    ["Left Leg"] = true,
    ["Right Leg"] = true
};
local u3 = { CFrame.new(-0.45, 0, 0.4), CFrame.new(0.45, 0, 0.4), CFrame.new(0, 0, 0.8) };
local u4 = { 9, 7, 5 };
local u5 = { "LuaSourceContainer", "Sound", "ParticleEmitter", "BillboardGui", "Beam", "Trail", "Light", "Highlight", "AnimationController" };
local u6 = {};
local u7 = {};
local u8 = nil;

local function tipTint(p9) -- Line: 27
    for _, descendant in p9:GetDescendants() do
        if descendant:IsA("ParticleEmitter") and (descendant.Name == "Glow" and (descendant.Parent and (descendant.Parent:IsA("Bone") and descendant.Parent.Name == "Tip"))) then
            return descendant.Color.Keypoints[1].Value;
        end;
    end;

    return nil;
end;

local function tintOf(p10) -- Line: 36
    -- upvalues: tipTint (copy), Color3_fromRGB_ret (copy)
    local v11 = tipTint(p10);

    if v11 then
        return v11;
    end;

    local Players = workspace:FindFirstChild("Players");
    local v12 = nil;

    for _, v in Players and Players:GetChildren() or {} do
        local v13 = tipTint(v);

        if v13 then
            if v:GetAttribute("MoonVeil") then
                return v13;
            end;

            v12 = v12 or v13;
        end;
    end;

    return v12 or Color3_fromRGB_ret;
end;

local function stacksOf(p14) -- Line: 55
    -- upvalues: HttpService (copy)
    local Attribute = p14:GetAttribute("Effects");

    if type(Attribute) ~= "string" then
        return 0;
    end;

    local success, result = pcall(HttpService.JSONDecode, HttpService, Attribute);

    if success then
        if type(result) == "table" then
            success = result.FoxDouble;
        else
            success = false;
        end;
    end;

    local v15;

    if type(success) == "table" then
        v15 = success.Stacks;

        if not v15 then
            return 1;
        end;
    else
        v15 = 0;
    end;

    return v15;
end;

local function strippable(p16) -- Line: 65
    -- upvalues: u5 (copy)
    for _, v in u5 do
        if p16:IsA(v) then
            return true;
        end;
    end;

    return false;
end;

local function makeGhost(p17) -- Line: 74
    -- upvalues: u5 (copy), tintOf (copy), u1 (copy)
    local v18 = {};

    for _, descendant in p17:GetDescendants() do
        if descendant.Archivable then
            local v19 = descendant;
            local v20 = false;

            for _, v in u5 do
                if v19:IsA(v) then
                    v20 = true;
                    break;
                end;
            end;

            if v20 then
                v19.Archivable = false;
                table.insert(v18, v19);
            end;
        end;
    end;

    local Archivable = p17.Archivable;
    p17.Archivable = true;
    local v21 = p17:Clone();
    p17.Archivable = Archivable;

    for _, v in v18 do
        v.Archivable = true;
    end;

    if not v21 then
        return nil;
    end;

    v21.Name = "FoxDouble";
    local v22 = v21:FindFirstChildOfClass("Humanoid");

    if v22 then
        v22.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
        v22.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
        v22.BreakJointsOnDeath = false;
        v22.RequiresNeck = false;
        local v23 = v22:FindFirstChildOfClass("Animator");

        if v23 then
            v23:Destroy();
        end;
    end;

    for _, descendant in v21:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = descendant.Name == "HumanoidRootPart";
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.Massless = true;
            descendant.CastShadow = false;

            if descendant.Name == "HumanoidRootPart" then
                descendant.Transparency = 1;
            else
                descendant:SetAttribute("GhostBase", descendant.Transparency);
                descendant.Transparency = 1;
            end;
        elseif descendant:IsA("Decal") then
            descendant:SetAttribute("GhostBase", descendant.Transparency);
            descendant.Transparency = 1;
        elseif descendant:IsA("Attachment") then
            descendant:SetAttribute("Ghost", true);
        end;
    end;

    local Highlight = Instance.new("Highlight");
    Highlight.Name = "GhostGlow";
    local v24 = tintOf(p17);
    Highlight.FillColor = v24:Lerp(Color3.new(1, 1, 1), 0.35);
    Highlight.OutlineColor = v24:Lerp(Color3.new(1, 1, 1), 0.6);
    Highlight.FillTransparency = 1;
    Highlight.OutlineTransparency = 1;
    Highlight.DepthMode = Enum.HighlightDepthMode.Occluded;
    Highlight.Parent = v21;

    for i, v in u1 do
        local v25 = v21:FindFirstChild(i);

        if v25 then
            local ParticleEmitter = Instance.new("ParticleEmitter");
            ParticleEmitter.Name = "GhostSmoke";
            ParticleEmitter.Texture = "rbxassetid://6537216468";
            ParticleEmitter.Color = ColorSequence.new(v24);
            ParticleEmitter.LightEmission = 0.4;
            ParticleEmitter.LightInfluence = 0.2;
            ParticleEmitter.Rate = v;
            ParticleEmitter:SetAttribute("BaseRate", v);
            ParticleEmitter.Lifetime = NumberRange.new(0.9, 1.5);
            ParticleEmitter.Speed = NumberRange.new(0.2, 0.5);
            ParticleEmitter.SpreadAngle = Vector2.new(40, 40);
            ParticleEmitter.Acceleration = Vector3.new(0, 0.6, 0);
            ParticleEmitter.Drag = 1;
            ParticleEmitter.Rotation = NumberRange.new(0, 360);
            ParticleEmitter.RotSpeed = NumberRange.new(-30, 30);
            ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.6), NumberSequenceKeypoint.new(1, 1.4) });
            ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.25, 0.6), NumberSequenceKeypoint.new(1, 1) });
            ParticleEmitter.Enabled = false;
            ParticleEmitter.Parent = v25;
        end;
    end;

    return v21;
end;

local function jointsOf(p26) -- Line: 161
    local v27 = {};

    for _, descendant in p26:GetDescendants() do
        if descendant:IsA("Motor6D") and descendant.Parent then
            v27[descendant.Parent.Name .. "/" .. descendant.Name] = descendant;
        end;
    end;

    return v27;
end;

local function bonesOf(p28) -- Line: 171
    local v29 = {};

    for _, descendant in p28:GetDescendants() do
        if descendant:IsA("Bone") and descendant.Parent then
            local v30 = descendant:FindFirstAncestorWhichIsA("Model");
            v29[(v30 and v30.Name or "") .. "/" .. descendant:GetFullName():sub(#p28:GetFullName() + 1)] = descendant;
        end;
    end;

    return v29;
end;

local function setGhostAlpha(p31, p32, p33) -- Line: 182
    -- upvalues: GameSpeed (copy), u2 (copy), TweenService (copy)
    local v34 = GameSpeed.TweenInfo(p33, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

    for _, descendant in p31:GetDescendants() do
        local Attribute = descendant:GetAttribute("GhostBase");

        if Attribute == nil or not (descendant:IsA("BasePart") or descendant:IsA("Decal")) then
            if descendant.Name == "GhostSmoke" and descendant:IsA("ParticleEmitter") then
                descendant.Enabled = p32 < 1;
            end;
        else
            TweenService:Create(descendant, v34, {
                Transparency = p32 >= 1 and 1 or math.max(Attribute, u2[descendant.Name] and 0.88 or 0.8)
            }):Play();
        end;
    end;

    local GhostGlow = p31:FindFirstChild("GhostGlow");

    if GhostGlow then
        TweenService:Create(GhostGlow, v34, {
            OutlineTransparency = 1,
            FillTransparency = p32 >= 1 and 1 or 0.88
        }):Play();
    end;
end;

local function burst(p35, p36) -- Line: 199
    -- upvalues: Color3_fromRGB_ret (copy), TweenService (copy), GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p35;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = p36 or Color3_fromRGB_ret;
    PointLight.Range = 6;
    PointLight.Brightness = 1.4;
    PointLight.Shadows = false;
    PointLight.Parent = Attachment;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(0.35), {
        Brightness = 0
    }):Play();
    game.Debris:AddItem(Attachment, GameSpeed.Time(0.35) + 0.1);
end;

local function hidden(p37) -- Line: 213
    local Head = p37:FindFirstChild("Head");

    return (Head == nil or Head.LocalTransparencyModifier > 0.5) and true or Head.Transparency > 0.9;
end;

local function step(p38) -- Line: 218
    -- upvalues: u7 (copy), GameSpeed (copy), u3 (copy), u4 (copy), setGhostAlpha (copy), u8 (ref)
    local v39 = false;

    for i, v in u7 do
        if i.Parent then
            local HumanoidRootPart = i:FindFirstChild("HumanoidRootPart");

            if HumanoidRootPart then
                v.Clock = (v.Clock or 0) + p38 * GameSpeed.Get();
                local Head = i:FindFirstChild("Head");
                local v40 = (Head == nil or Head.LocalTransparencyModifier > 0.5) and true or Head.Transparency > 0.9;
                local v41 = v;

                for i2, v2 in v.Ghosts do
                    v39 = true;
                    local Model = v2.Model;
                    local HumanoidRootPart2 = Model:FindFirstChild("HumanoidRootPart");

                    if HumanoidRootPart2 then
                        local v42 = math.sin(v41.Clock * 1.6 + i2 * 2.1) * 0.1;
                        local v43 = HumanoidRootPart.CFrame * (u3[i2] or u3[1]) * CFrame.new(v42, math.sin(v41.Clock * 2 + i2) * 0.04, 0);

                        if v2.Place then
                            local Place = v2.Place;
                            local v44 = p38 * GameSpeed.Get() * (u4[i2] or 6);
                            v43 = Place:Lerp(v43, (math.min(1, v44))) or v43;
                        end;

                        v2.Place = v43;
                        HumanoidRootPart2.CFrame = v2.Place;
                    end;

                    local v45 = v2;

                    for i3, v3 in v2.Joints do
                        local v46 = v41.Joints[i3];

                        if v46 and v46.Parent then
                            v3.Transform = v46.Transform;
                        end;
                    end;

                    for i3, v3 in v45.Bones do
                        local v47 = v41.Bones[i3];

                        if v47 and v47.Parent then
                            local Transform = v47.Transform;
                            local CFrame2 = v47.CFrame;
                            v3.Transform = CFrame.new(Transform.Position * 1) * Transform.Rotation;
                            v3.CFrame = CFrame.new(CFrame2.Position * 1) * CFrame2.Rotation;
                        end;
                    end;

                    if v40 ~= v45.Hidden then
                        v45.Hidden = v40;
                        setGhostAlpha(Model, v40 and 1 or 0, 0.2);
                    end;
                end;
            end;
        else
            for _, v2 in v.Ghosts do
                v2.Model:Destroy();
            end;

            u7[i] = nil;
        end;
    end;

    if not (v39 or (next(u7) ~= nil or not u8)) then
        u8:Disconnect();
        u8 = nil;
    end;
end;

local function ensureLoop() -- Line: 270
    -- upvalues: u8 (ref), RunService (copy), step (copy)
    if not u8 then
        u8 = RunService.Heartbeat:Connect(step);
    end;
end;

function u6.Sync(p48) -- Line: 276
    -- upvalues: stacksOf (copy), u3 (copy), u7 (copy), jointsOf (copy), bonesOf (copy), makeGhost (copy), burst (copy), tintOf (copy), setGhostAlpha (copy), u8 (ref), RunService (copy), step (copy)
    if not (p48 and p48.Parent) then
        return;
    end;

    local v49 = stacksOf(p48);
    local math_clamp_ret = math.clamp(v49, 0, #u3);
    local v50 = u7[p48];

    if not v50 then
        if math_clamp_ret == 0 then
            return;
        end;

        v50 = {
            Ghosts = {},
            Joints = jointsOf(p48),
            Bones = bonesOf(p48)
        };
        u7[p48] = v50;
    end;

    while #v50.Ghosts < math_clamp_ret do
        local u51 = makeGhost(p48);

        if not u51 then
            break;
        end;

        local FoxDoubles = workspace.Terrain:FindFirstChild("FoxDoubles");

        if not FoxDoubles then
            FoxDoubles = Instance.new("Folder");
            FoxDoubles.Name = "FoxDoubles";
            FoxDoubles.Parent = workspace.Terrain;
        end;

        u51.Parent = FoxDoubles;
        pcall(function() -- Line: 300
            -- upvalues: u51 (copy)
            u51:ScaleTo(1);
        end);
        local v52 = {
            Hidden = false,
            Model = u51,
            Joints = jointsOf(u51),
            Bones = bonesOf(u51)
        };
        table.insert(v50.Ghosts, v52);
        local HumanoidRootPart = p48:FindFirstChild("HumanoidRootPart");
        local HumanoidRootPart2 = u51:FindFirstChild("HumanoidRootPart");

        if HumanoidRootPart and HumanoidRootPart2 then
            HumanoidRootPart2.CFrame = HumanoidRootPart.CFrame * u3[#v50.Ghosts];
            burst(HumanoidRootPart2.Position, (tintOf(p48)));
        end;

        setGhostAlpha(u51, 0, 0.35);
    end;

    while math_clamp_ret < #v50.Ghosts do
        local Model = table.remove(v50.Ghosts).Model;
        local HumanoidRootPart = Model:FindFirstChild("HumanoidRootPart");

        if HumanoidRootPart then
            burst(HumanoidRootPart.Position, (tintOf(p48)));
        end;

        for _, descendant in Model:GetDescendants() do
            if descendant.Name == "GhostSmoke" and descendant:IsA("ParticleEmitter") then
                descendant:Emit(5);
            end;
        end;

        setGhostAlpha(Model, 1, 0.25);
        game.Debris:AddItem(Model, 1.6);
    end;

    if #v50.Ghosts == 0 then
        u7[p48] = nil;

        return;
    end;

    v50.Joints = jointsOf(p48);
    v50.Bones = bonesOf(p48);

    if not u8 then
        u8 = RunService.Heartbeat:Connect(step);
    end;
end;

function u6.Watch() -- Line: 337
    -- upvalues: u6 (copy), u7 (copy)
    local Players = workspace:WaitForChild("Players");

    local function hook(u53) -- Line: 339
        -- upvalues: u6 (ref), u7 (ref)
        u53:GetAttributeChangedSignal("Effects"):Connect(function() -- Line: 340
            -- upvalues: u6 (ref), u53 (copy)
            u6.Sync(u53);
        end);
        u53.ChildAdded:Connect(function(p54) -- Line: 343
            -- upvalues: u7 (ref), u53 (copy), u6 (ref)
            local v55 = u7[u53];

            if v55 and (p54:IsA("Accessory") or p54:IsA("Model") and string.sub(p54.Name, 1, 7) == "Tails (") then
                for _, v in v55.Ghosts do
                    v.Model:Destroy();
                end;

                u7[u53] = nil;
                task.defer(u6.Sync, u53);
            end;
        end);
        u6.Sync(u53);
    end;

    for _, child in Players:GetChildren() do
        hook(child);
    end;

    Players.ChildAdded:Connect(hook);
end;

return u6;