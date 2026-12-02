-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(176, 140, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(232, 220, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(70, 44, 128);
local u1 = {
    ["Mawsworn Acolyte"] = true,
    ["Mawsworn Warden"] = true,
    ["Mawsworn Fang"] = true,
    ["Mawsworn Coilhook"] = true,
    ["The Ossarch"] = true
};
local u2 = {};

local function kit() -- Line: 22
    -- upvalues: FX (copy)
    return FX.Skills:FindFirstChild("Maw");
end;

local function ignoreFolder() -- Line: 26
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function crookHead(p3) -- Line: 30
    local v4;

    if p3 then
        v4 = p3:FindFirstChild("Rune Crook");
    else
        v4 = p3;
    end;

    if v4 then
        v4 = v4:FindFirstChild("RuneGlow") or v4:FindFirstChild("Spine");
    end;

    if v4 then
        p3 = v4;
    elseif p3 then
        p3 = p3:FindFirstChild("RightGrip") or p3:FindFirstChild("HumanoidRootPart");
    end;

    return p3;
end;

local function lanternGlass(p5) -- Line: 36
    local v6;

    if p5 then
        v6 = p5:FindFirstChild("Pole Lantern");
    else
        v6 = p5;
    end;

    local v7 = v6 and v6:FindFirstChild("LanternGlass");

    if v7 then
        p5 = v7;
    elseif p5 then
        p5 = p5:FindFirstChild("RightGrip") or p5:FindFirstChild("HumanoidRootPart");
    end;

    return p5;
end;

local function setEmitters(p8, p9) -- Line: 41
    for _, descendant in ipairs(p8:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            descendant.Enabled = p9;
        end;
    end;
end;

local function hold(p10, p11, p12, p13) -- Line: 49
    -- upvalues: setEmitters (copy), GameSpeed (copy)
    if p10 and p11 then
        local u14 = p11:Clone();
        u14.Parent = p10;
        u14.CFrame = p12 or CFrame.new();
        setEmitters(u14, true);
        GameSpeed.Delay(p13, function() -- Line: 55
            -- upvalues: setEmitters (ref), u14 (copy)
            setEmitters(u14, false);
            game.Debris:AddItem(u14, 1.2);
        end);

        return u14;
    end;
end;

local function isMember(p15) -- Line: 62
    -- upvalues: u1 (copy)
    if p15 then
        p15 = u1[p15:GetAttribute("Name") or ""] == true;
    end;

    return p15;
end;

local function living(p16) -- Line: 66
    local v17 = p16 and (p16.Parent and not p16:GetAttribute("Dead")) and (p16:GetAttribute("Health") or 1) > 0;

    return v17;
end;

function u2.MawBolt(u18, p19, p20, p21, u22) -- Line: 70
    -- upvalues: FX (copy), crookHead (copy), Color3_fromRGB_ret (copy)
    local Maw = FX.Skills:FindFirstChild("Maw");
    local u23 = u18:BodyPart(p20);
    local v24 = crookHead(p19);

    if not (Maw and (u23 and v24)) then
        return;
    end;

    u18:FlyBolt(u22 and (p19:FindFirstChild("Left Arm") and (p19["Left Arm"].CFrame * CFrame.new(0, -1, 0)).Position) or v24.Position, function() -- Line: 76
        -- upvalues: u23 (copy)
        return u23.Position;
    end, p21 or 0.28, Maw:FindFirstChild("Bolt"), "rbxassetid://116771627401470", Color3_fromRGB_ret, u22 and 0.6 or 0.9, u22 and 0.9 or 0.5, function(p25) -- Line: 78
        -- upvalues: Maw (copy), u18 (copy), u22 (copy), u23 (copy)
        local Impact = Maw:FindFirstChild("Impact");

        if Impact then
            u18:TriggerEmitters(u18:PlaceEffect(Impact, workspace.Terrain, CFrame.new(p25)));
        end;

        if u22 and Maw:FindFirstChild("Brand") then
            u18:TriggerEmitters(u18:PlaceEffect(Maw.Brand, workspace.Terrain, CFrame.new(p25)));
        end;

        u18:PlaySound(u22 and "MawBrandHiss" or "MawHexImpact", u23);
        u18:CameraShake(0.12, 0.15);
    end);
end;

local function circleCentre() -- Line: 91
    -- upvalues: u1 (copy)
    local Enemies = workspace:FindFirstChild("Enemies");

    if not Enemies then
        return nil;
    end;

    local v26 = {};
    local v27 = Vector3.new(0, 0, 0);
    local v28 = 0;

    for _, child in ipairs(Enemies:GetChildren()) do
        local HumanoidRootPart = child:FindFirstChild("HumanoidRootPart");

        if HumanoidRootPart then
            local v29;

            if child then
                v29 = u1[child:GetAttribute("Name") or ""] == true;
            else
                v29 = child;
            end;

            if v29 then
                local v30 = child and (child.Parent and not child:GetAttribute("Dead")) and (child:GetAttribute("Health") or 1) > 0;

                if v30 then
                    v27 = v27 + HumanoidRootPart.Position;
                    v28 = v28 + 1;
                    table.insert(v26, HumanoidRootPart);
                end;
            end;
        end;
    end;

    if v28 == 0 then
        for _, child in ipairs(Enemies:GetChildren()) do
            local HumanoidRootPart = child:FindFirstChild("HumanoidRootPart");

            if HumanoidRootPart then
                local v31 = child and (child.Parent and not child:GetAttribute("Dead")) and (child:GetAttribute("Health") or 1) > 0;

                if v31 then
                    v27 = v27 + HumanoidRootPart.Position;
                    v28 = v28 + 1;
                    table.insert(v26, HumanoidRootPart);
                end;
            end;
        end;
    end;

    if v28 == 0 then
        return nil;
    end;

    return v27 / v28, v26;
end;

local function homeCentre() -- Line: 117
    -- upvalues: u1 (copy)
    local Enemies = workspace:FindFirstChild("Enemies");

    if not Enemies then
        return nil;
    end;

    local v32 = Vector3.new(0, 0, 0);
    local v33 = 0;

    for _, child in ipairs(Enemies:GetChildren()) do
        local Attribute = child:GetAttribute("StageHome");

        if typeof(Attribute) == "CFrame" then
            local v34;

            if child then
                v34 = u1[child:GetAttribute("Name") or ""] == true;
            else
                v34 = child;
            end;

            if v34 then
                local v35 = child and (child.Parent and not child:GetAttribute("Dead")) and (child:GetAttribute("Health") or 1) > 0;

                if v35 then
                    v32 = v32 + Attribute.Position;
                    v33 = v33 + 1;
                end;
            end;
        end;
    end;

    return v33 > 0 and v32 / v33 or nil;
end;

function u2.MawCircleFollow(p36, p37) -- Line: 131
    -- upvalues: homeCentre (copy), circleCentre (copy)
    if p37 then
        p37 = p37.Part;
    end;

    local v38 = homeCentre();

    if not (p37 and (p37.Parent and v38)) then
        return;
    end;

    local Position = p37.Position;

    if Vector2.new(v38.X - Position.X, v38.Z - Position.Z).Magnitude < 4 then
        return;
    end;

    local _, v39 = circleCentre();
    local v40 = v39 and v39[1] and p36:GroundCFrame(v39[1]);
    p37.CFrame = p37.CFrame.Rotation + Vector3.new(v38.X, (v40 and v40.Position.Y or Position.Y - 0.06) + 0.06, v38.Z);
end;

function u2.MawCircleBuild(p41, p42) -- Line: 143
    -- upvalues: circleCentre (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), TweenService (copy)
    local v43, v44 = circleCentre();

    if not v43 then
        return nil;
    end;

    local v45 = 0;

    for _, v in ipairs(v44) do
        v45 = math.max(v45, (v.Position - v43).Magnitude);
    end;

    local v46 = p41:GroundCFrame(v44[1]);
    local v47 = v46 and v46.Position.Y or v43.Y - 3;
    local math_clamp_ret = math.clamp(v45 * 2 + 6, 11, 18);
    local Players = workspace:FindFirstChild("Players");
    local v48 = Vector3.new(0, 0, -1);

    if Players then
        local v49 = Vector3.new(0, 0, 0);
        local v50 = 0;

        for _, child in ipairs(Players:GetChildren()) do
            local HumanoidRootPart = child:FindFirstChild("HumanoidRootPart");

            if HumanoidRootPart then
                v49 = v49 + HumanoidRootPart.Position;
                v50 = v50 + 1;
            end;
        end;

        if v50 > 0 then
            local v51 = (v49 / v50 - v43) * Vector3.new(1, 0, 1);

            if v51.Magnitude > 0.1 then
                v48 = v51.Unit;
            end;
        end;
    end;

    local Part = Instance.new("Part");
    Part.Name = "MawRiteCircle";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(math_clamp_ret, 0.05, math_clamp_ret);
    Part.CFrame = CFrame.lookAt(Vector3.new(v43.X, v47 + 0.06, v43.Z), Vector3.new(v43.X, v47 + 0.06, v43.Z) + v48);
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Face = Enum.NormalId.Top;
    SurfaceGui.LightInfluence = 0;
    SurfaceGui.Brightness = 2;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize;
    SurfaceGui.CanvasSize = Vector2.new(512, 512);
    SurfaceGui.AlwaysOnTop = false;
    SurfaceGui.Parent = Part;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.Name = "Ring";
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Image = "rbxassetid://88571308536499";
    ImageLabel.ImageColor3 = Color3_fromRGB_ret;
    ImageLabel.ImageTransparency = 1;
    ImageLabel.Parent = SurfaceGui;
    local v52 = {};

    for i = 1, p42 do
        local math_rad_ret = math.rad(-90 + (i - (p42 + 1) / 2) * (p42 >= 4 and 34 or 42));
        local ImageLabel2 = Instance.new("ImageLabel");
        ImageLabel2.Name = "Socket" .. i;
        ImageLabel2.BackgroundTransparency = 1;
        ImageLabel2.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel2.Size = UDim2.fromScale(0.15, 0.15);
        ImageLabel2.Position = UDim2.fromScale(math.cos(math_rad_ret) * 0.355 + 0.5, 0.5 - math.sin(math_rad_ret) * 0.355);
        ImageLabel2.Image = "rbxassetid://139972691909153";
        ImageLabel2.ImageColor3 = Color3_fromRGB_ret3;
        ImageLabel2.ImageTransparency = 1;
        ImageLabel2.Parent = SurfaceGui;
        v52[i] = ImageLabel2;
        local _ = i;
    end;

    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    TweenService:Create(ImageLabel, TweenInfo.new(0.8), {
        ImageTransparency = 0.35
    }):Play();

    for _, v in ipairs(v52) do
        TweenService:Create(v, TweenInfo.new(0.8), {
            ImageTransparency = 0.55
        }):Play();
    end;

    return {
        Lit = 0,
        Part = Part,
        Ring = ImageLabel,
        Sockets = v52,
        Max = p42,
        Size = math_clamp_ret
    };
end;

function u2.MawCircleSet(p53, p54, p55) -- Line: 220
    -- upvalues: Color3_fromRGB_ret2 (copy), TweenService (copy), GameSpeed (copy), Color3_fromRGB_ret (copy), FX (copy), Color3_fromRGB_ret3 (copy)
    for i, v in ipairs(p54.Sockets) do
        local v56 = i <= p55;
        local v57 = i <= p54.Lit;

        if v56 and not v57 then
            v.Size = UDim2.fromScale(0.26, 0.26);
            v.ImageTransparency = 0;
            v.ImageColor3 = Color3_fromRGB_ret2;
            TweenService:Create(v, GameSpeed.TweenInfo(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Size = UDim2.fromScale(0.16, 0.16),
                ImageColor3 = Color3_fromRGB_ret
            }):Play();
            local Maw = FX.Skills:FindFirstChild("Maw");

            if Maw then
                Maw = Maw:FindFirstChild("SocketFlare");
            end;

            if Maw then
                local Vector3_new_ret = Vector3.new((v.Position.X.Scale - 0.5) * p54.Size, 0.2, (v.Position.Y.Scale - 0.5) * p54.Size);
                local v58 = p54.Part.CFrame:PointToWorldSpace((Vector3.new(-Vector3_new_ret.X, Vector3_new_ret.Y, -Vector3_new_ret.Z)));
                p53:TriggerEmitters(p53:PlaceEffect(Maw, workspace.Terrain, CFrame.new(v58)));
            end;
        elseif v57 and not v56 then
            TweenService:Create(v, TweenInfo.new(0.5), {
                ImageTransparency = 0.55,
                ImageColor3 = Color3_fromRGB_ret3,
                Size = UDim2.fromScale(0.15, 0.15)
            }):Play();
        end;
    end;

    if p55 == 0 and p54.Lit > 0 then
        p54.Ring.ImageColor3 = Color3_fromRGB_ret2;
        TweenService:Create(p54.Ring, TweenInfo.new(0.9), {
            ImageColor3 = Color3_fromRGB_ret
        }):Play();
    end;

    p54.Lit = p55;
    TweenService:Create(p54.Ring, TweenInfo.new(0.4), {
        ImageTransparency = math.max(0.05, 0.35 - 0.08 * p55)
    }):Play();
end;

function u2.MawCircleClear(p59, p60) -- Line: 249
    -- upvalues: TweenService (copy)
    if not p60 then
        return;
    end;

    local Part = p60.Part;
    TweenService:Create(p60.Ring, TweenInfo.new(0.8), {
        ImageTransparency = 1
    }):Play();

    for _, v in ipairs(p60.Sockets) do
        TweenService:Create(v, TweenInfo.new(0.8), {
            ImageTransparency = 1
        }):Play();
    end;

    game.Debris:AddItem(Part, 1);
end;

function u2.MawChantOn(p61, p62) -- Line: 259
    -- upvalues: FX (copy), setEmitters (copy), TweenService (copy)
    local Maw = FX.Skills:FindFirstChild("Maw");

    if Maw then
        Maw = Maw:FindFirstChild("Chant");
    end;

    local v63 = {};

    if Maw then
        for _, v in ipairs({ "Left Arm", "Right Arm" }) do
            local v64 = p62:FindFirstChild(v);

            if v64 then
                local v65 = Maw:Clone();
                v65.Parent = v64;
                v65.CFrame = CFrame.new(0, -1, 0);
                setEmitters(v65, true);
                table.insert(v63, v65);
            end;
        end;
    end;

    local HumanoidRootPart = p62:FindFirstChild("HumanoidRootPart");
    local MawChantHum = FX.Sounds:FindFirstChild("MawChantHum");
    local v66;

    if HumanoidRootPart and MawChantHum then
        v66 = MawChantHum:Clone();
        v66.Looped = true;
        local Volume = MawChantHum.Volume;
        v66.Volume = 0;
        v66.Parent = HumanoidRootPart;
        v66:Play();
        TweenService:Create(v66, TweenInfo.new(0.6), {
            Volume = Volume
        }):Play();
    else
        v66 = nil;
    end;

    return {
        Holders = v63,
        Sound = v66
    };
end;

function u2.MawChantOff(p67, p68) -- Line: 290
    -- upvalues: setEmitters (copy), TweenService (copy)
    for _, v in ipairs(p68.Holders) do
        if v.Parent then
            setEmitters(v, false);
            game.Debris:AddItem(v, 1);
        end;
    end;

    local Sound = p68.Sound;

    if Sound and Sound.Parent then
        TweenService:Create(Sound, TweenInfo.new(0.4), {
            Volume = 0
        }):Play();
        game.Debris:AddItem(Sound, 0.5);
    end;
end;

local Color3_fromRGB_ret4 = Color3.fromRGB(232, 214, 255);

function u2.MawWatch(p69) -- Line: 306
    -- upvalues: u2 (copy), RunService (copy), GameSpeed (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy)
    local v70 = getmetatable(p69) or {};
    local v71 = rawget(v70, "SkillHooks") or p69.SkillHooks;

    if not v71 then
        v71 = {};
        local v72 = getmetatable(p69);

        if v72 then
            v72.SkillHooks = v71;
        else
            p69.SkillHooks = v71;
        end;
    end;

    for i, v in pairs(u2.SkillHooks) do
        v71[i] = v;
    end;

    local GameFolder = game.ReplicatedStorage:WaitForChild("GameFolder");
    local v73 = {};
    local u74 = nil;
    local u75 = 0;
    RunService.Heartbeat:Connect(function(p76) -- Line: 324
        -- upvalues: u74 (ref), u75 (ref), GameSpeed (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret4 (ref)
        if u74 and u74.Ring.Parent then
            u75 = (u75 + p76 * GameSpeed.Get() * 6) % 360;
            u74.Ring.Rotation = u75;
            local v77 = u74.Pending or 0;
            local os_clock_ret = os.clock();

            for i, v in ipairs(u74.Sockets) do
                if u74.Lit < i and i <= u74.Lit + v77 then
                    local v78 = math.sin(os_clock_ret * 9 + i * 1.7) * 0.25 + 0.55 + 0.35 * math.noise(os_clock_ret * 4, i * 3.1);
                    local math_clamp_ret = math.clamp(v78, 0, 1);
                    v.ImageColor3 = Color3_fromRGB_ret3:Lerp(Color3_fromRGB_ret4, math_clamp_ret);
                    v.ImageTransparency = 0.3 - math_clamp_ret * 0.3;
                    v.Size = UDim2.fromScale(math_clamp_ret * 0.06 + 0.16, math_clamp_ret * 0.06 + 0.16);
                    v:SetAttribute("Lamp", true);
                elseif v:GetAttribute("Lamp") then
                    v:SetAttribute("Lamp", nil);

                    if u74.Lit < i then
                        v.ImageColor3 = Color3_fromRGB_ret3;
                        v.ImageTransparency = 0.55;
                        v.Size = UDim2.fromScale(0.15, 0.15);
                    end;
                end;
            end;
        end;
    end);

    while true do
        local Attribute = GameFolder:GetAttribute("RiteMax");
        local v79 = GameFolder:GetAttribute("RiteMarks") or 0;

        if Attribute and not u74 then
            local success, result = pcall(p69.MawCircleBuild, p69, Attribute);
            u74 = success and result and result or nil;
        elseif not Attribute and u74 then
            p69:MawCircleClear(u74);
            u74 = nil;
        end;

        if u74 and u74.Lit ~= v79 then
            p69:MawCircleSet(u74, v79);
        end;

        if u74 then
            pcall(p69.MawCircleFollow, p69, u74);
        end;

        local Enemies = workspace:FindFirstChild("Enemies");

        if u74 then
            local v80 = 0;

            if Enemies then
                for _, child in ipairs(Enemies:GetChildren()) do
                    if child:GetAttribute("Name") == "Mawsworn Warden" or child.Name == "Mawsworn Warden" then
                        local v81 = child and (child.Parent and not child:GetAttribute("Dead")) and (child:GetAttribute("Health") or 1) > 0;

                        if v81 then
                            v80 = v80 + 1;
                        end;
                    end;
                end;
            end;

            u74.Pending = v80;
        end;

        local v82 = {};

        if Enemies then
            for _, child in ipairs(Enemies:GetChildren()) do
                if child:GetAttribute("Chanting") then
                    local v83 = child and (child.Parent and not child:GetAttribute("Dead")) and (child:GetAttribute("Health") or 1) > 0;

                    if v83 then
                        v82[child] = true;

                        if not v73[child] then
                            v73[child] = p69:MawChantOn(child);
                        end;
                    end;
                end;
            end;
        end;

        for i, v in pairs(v73) do
            if not v82[i] then
                p69:MawChantOff(v);
                v73[i] = nil;
            end;
        end;

        task.wait(0.15);
    end;
end;

local function hexStart(p84, p85) -- Line: 397
    -- upvalues: FX (copy), hold (copy), crookHead (copy)
    local Maw = FX.Skills:FindFirstChild("Maw");
    local v86 = crookHead(p85);

    if Maw then
        Maw = Maw:FindFirstChild("Charge");
    end;

    hold(v86, Maw, nil, 0.73);
end;

local function brandStart(p87, p88) -- Line: 402
    -- upvalues: FX (copy), hold (copy)
    local Maw = FX.Skills:FindFirstChild("Maw");
    local v89 = p88:FindFirstChild("Left Arm");

    if Maw then
        Maw = Maw:FindFirstChild("Charge");
    end;

    hold(v89, Maw, CFrame.new(0, -1, 0), 0.63);
end;

local function gloomStart(u90, u91) -- Line: 407
    -- upvalues: FX (copy), hold (copy), GameSpeed (copy)
    local Maw = FX.Skills:FindFirstChild("Maw");
    local v92;

    if u91 then
        v92 = u91:FindFirstChild("Pole Lantern");
    else
        v92 = u91;
    end;

    local v93 = v92 and v92:FindFirstChild("LanternGlass");

    if not v93 then
        if u91 then
            v93 = u91:FindFirstChild("RightGrip") or u91:FindFirstChild("HumanoidRootPart");
        else
            v93 = u91;
        end;
    end;

    local v94;

    if Maw then
        v94 = Maw:FindFirstChild("LanternGlow");
    else
        v94 = Maw;
    end;

    hold(v93, v94, nil, 1.2);
    GameSpeed.Delay(0.9, function() -- Line: 411
        -- upvalues: u91 (copy), Maw (copy), u90 (copy)
        local v95 = u91;
        local v96;

        if v95 then
            v96 = v95:FindFirstChild("Pole Lantern");
        else
            v96 = v95;
        end;

        local v97 = v96 and v96:FindFirstChild("LanternGlass");

        if v97 then
            v95 = v97;
        elseif v95 then
            v95 = v95:FindFirstChild("RightGrip") or v95:FindFirstChild("HumanoidRootPart");
        end;

        local v98 = Maw and Maw:FindFirstChild("Flare");

        if v95 and v98 then
            u90:TriggerEmitters(u90:PlaceEffect(v98, workspace.Terrain, CFrame.new(v95.Position)));
            u90:CameraShake(0.18, 0.2);
        end;
    end);
end;

local function coilRise(u99, u100) -- Line: 421
    -- upvalues: FX (copy), circleCentre (copy), TweenService (copy), GameSpeed (copy)
    local Maw = FX.Skills:FindFirstChild("Maw");
    local v101;

    if Maw then
        v101 = Maw:FindFirstChild("Coil");
    else
        v101 = Maw;
    end;

    if u100 then
        u100 = u100:FindFirstChild("HumanoidRootPart");
    end;

    if not (v101 and u100) then
        return;
    end;

    local v102 = ((circleCentre() or u100.Position + u100.CFrame.LookVector * 10) - u100.Position) * Vector3.new(1, 0, 1);
    local v103 = v102.Magnitude > 0.1 and v102.Unit or Vector3.new(0, 0, -1);
    local v104 = u99:GroundCFrame(u100);
    local u105 = Vector3.new(u100.Position.X, v104 and v104.Position.Y or u100.Position.Y - 3, u100.Position.Z) - v103 * 2.2;
    local CFrame_lookAt_ret = CFrame.lookAt(u105, u105 + v103);
    local u106 = CFrame_lookAt_ret * CFrame.new(0, -10, 0);
    local u107 = CFrame_lookAt_ret * CFrame.new(0, -0.4, 0) * CFrame.Angles(-0.6981317007977318, 0, 0);
    local u108 = v101:Clone();
    u108:PivotTo(u106);
    u108.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
    local CFrameValue = Instance.new("CFrameValue");
    CFrameValue.Value = u106;
    CFrameValue.Changed:Connect(function(p109) -- Line: 440
        -- upvalues: u108 (copy)
        if u108.Parent then
            u108:PivotTo(p109);
        end;
    end);
    local CoilBurst = Maw:FindFirstChild("CoilBurst");

    if CoilBurst then
        u99:TriggerEmitters(u99:PlaceEffect(CoilBurst, workspace.Terrain, CFrame.new(u105)));
    end;

    TweenService:Create(CFrameValue, GameSpeed.TweenInfo(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Value = CFrame_lookAt_ret
    }):Play();
    GameSpeed.Delay(0.73, function() -- Line: 450
        -- upvalues: TweenService (ref), CFrameValue (copy), GameSpeed (ref), u107 (copy)
        TweenService:Create(CFrameValue, GameSpeed.TweenInfo(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Value = u107
        }):Play();
    end);
    GameSpeed.Delay(0.85, function() -- Line: 453
        -- upvalues: Maw (copy), u99 (copy), u100 (copy), u105 (copy)
        local CoilDust = Maw:FindFirstChild("CoilDust");

        if CoilDust then
            u99:TriggerEmitters(u99:PlaceEffect(CoilDust, workspace.Terrain, CFrame.new(u100.Position.X, u105.Y, u100.Position.Z)));
        end;

        u99:PlaySound("MawCoilSlam", u100);
        u99:CameraShake(0.5, 0.3);
    end);
    GameSpeed.Delay(1.1, function() -- Line: 461
        -- upvalues: TweenService (ref), CFrameValue (copy), GameSpeed (ref), u106 (copy), u108 (copy)
        TweenService:Create(CFrameValue, GameSpeed.TweenInfo(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Value = u106
        }):Play();

        for _, descendant in ipairs(u108:GetDescendants()) do
            if descendant:IsA("BasePart") then
                TweenService:Create(descendant, GameSpeed.TweenInfo(0.5), {
                    Transparency = 1
                }):Play();
            end;
        end;
    end);
    game.Debris:AddItem(u108, GameSpeed.Time(1.8));
    game.Debris:AddItem(CFrameValue, GameSpeed.Time(1.8));
end;

local u110 = {
    MawFangReap = { { 0.42, 0.68 } },
    MawHookHaul = { { 0.1, 0.24 }, { 0.33, 0.47 } },
    MawCoilSweep = { { 0.47, 0.82 } },
    MawFeedCoil = { { 0.5, 0.72 } },
    MawSwornReach = { { 0, 0.24 } }
};
local u111 = {};

local function glaive(p112) -- Line: 488
    if p112 then
        p112 = p112:FindFirstChild("Fang Glaive");
    end;

    local v113;

    if p112 then
        v113 = p112:FindFirstChild("Main");
    else
        v113 = p112;
    end;

    return v113, p112, v113 and v113.Size.Z / 6.8252 or 1;
end;

local function bladeTrails(u114) -- Line: 494
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy)
    if u114 then
        u114 = u114:FindFirstChild("Fang Glaive");
    end;

    if u114 then
        u114 = u114:FindFirstChild("Main");
    end;

    local u115 = u114 and u114.Size.Z / 6.8252 or 1;

    if u114 then
        local CoilTrails = u114:FindFirstChild("CoilTrails");

        if CoilTrails then
            return CoilTrails;
        end;

        local Folder = Instance.new("Folder");
        Folder.Name = "CoilTrails";
        local u116 = {};

        local function point(p117) -- Line: 504
            -- upvalues: u116 (copy), u115 (copy), u114 (copy)
            if u116[p117] then
                return u116[p117];
            end;

            local Attachment = Instance.new("Attachment");
            Attachment.Name = "CoilBlade" .. p117;
            Attachment.Position = Vector3.new(0, 0, p117 * u115);
            Attachment.Parent = u114;
            u116[p117] = Attachment;

            return Attachment;
        end;

        for i, v in ipairs({
            {
                4.2,
                6.5,
                Color3_fromRGB_ret,
                Color3_fromRGB_ret3,
                0.2,
                0.45,
                0.45,
                "rbxassetid://116771627401470"
            },
            {
                5.2,
                6.5,
                Color3_fromRGB_ret2,
                Color3_fromRGB_ret,
                0.13,
                0.25,
                0.8,
                "rbxassetid://116771627401470"
            },
            {
                6.1,
                6.5,
                Color3_fromRGB_ret2,
                Color3_fromRGB_ret2,
                0.08,
                0.15,
                1,
                nil
            }
        }) do
            local Trail = Instance.new("Trail");
            Trail.Name = "Layer" .. i;
            local v118 = v[1];
            local v119;

            if u116[v118] then
                v119 = u116[v118];
            else
                v119 = Instance.new("Attachment");
                v119.Name = "CoilBlade" .. v118;
                v119.Position = Vector3.new(0, 0, v118 * u115);
                v119.Parent = u114;
                u116[v118] = v119;
            end;

            Trail.Attachment0 = v119;
            local v120 = v[2];
            local v121;

            if u116[v120] then
                v121 = u116[v120];
            else
                v121 = Instance.new("Attachment");
                v121.Name = "CoilBlade" .. v120;
                v121.Position = Vector3.new(0, 0, v120 * u115);
                v121.Parent = u114;
                u116[v120] = v121;
            end;

            Trail.Attachment1 = v121;
            Trail.Color = ColorSequence.new(v[3], v[4]);
            Trail.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, v[6]), NumberSequenceKeypoint.new(0.45, (math.min(0.92, v[6] + 0.4))), NumberSequenceKeypoint.new(1, 1) });
            Trail.WidthScale = NumberSequence.new(1, 0.35);
            Trail.LightEmission = v[7];
            Trail.LightInfluence = 0;
            Trail.Lifetime = v[5];
            Trail.MinLength = 0.05;

            if v[8] then
                Trail.Texture = v[8];
                Trail.TextureMode = Enum.TextureMode.Stretch;
            end;

            Trail.Enabled = false;
            Trail:SetAttribute("Life", v[5]);
            Trail.Parent = Folder;
        end;

        Folder.Parent = u114;

        return Folder;
    end;
end;

local function setTrails(p122, p123) -- Line: 542
    -- upvalues: GameSpeed (copy)
    if not (p122 and p122.Parent) then
        return;
    end;

    for _, child in ipairs(p122:GetChildren()) do
        if child:IsA("Trail") then
            child.Lifetime = GameSpeed.Time(child:GetAttribute("Life") or 0.15);
            child.Enabled = p123;
        end;
    end;
end;

local u124 = {};
local u125 = {
    MawFangReap = 0.567,
    MawFeedCoil = 0.683
};

local function tipOf(p126) -- Line: 558
    if p126 then
        p126 = p126:FindFirstChild("Fang Glaive");
    end;

    if p126 then
        p126 = p126:FindFirstChild("Main");
    end;

    local v127 = p126 and p126.Parent and p126.CFrame * Vector3.new(0, 0, 5.6 * (p126 and p126.Size.Z / 6.8252 or 1));

    return v127;
end;

local function trackTip(u128, p129) -- Line: 563
    -- upvalues: u124 (copy), RunService (copy), GameSpeed (copy)
    local u130 = {
        Points = {}
    };
    u124[u128] = u130;
    local u131 = nil;
    u131 = RunService.RenderStepped:Connect(function() -- Line: 567
        -- upvalues: u128 (copy), u124 (ref), u130 (copy), u131 (ref)
        local v132 = u128;

        if v132 then
            v132 = v132:FindFirstChild("Fang Glaive");
        end;

        if v132 then
            v132 = v132:FindFirstChild("Main");
        end;

        local v133 = v132 and v132.Parent and v132.CFrame * Vector3.new(0, 0, 5.6 * (v132 and v132.Size.Z / 6.8252 or 1));

        if not v133 or u124[u128] ~= u130 then
            u131:Disconnect();

            return;
        end;

        local Points = u130.Points;
        local v134 = { os.clock(), v133 };
        table.insert(Points, v134);

        if #u130.Points > 120 then
            table.remove(u130.Points, 1);
        end;
    end);
    GameSpeed.Delay(p129, function() -- Line: 578
        -- upvalues: u124 (ref), u128 (copy), u130 (copy), u131 (ref)
        if u124[u128] == u130 then
            u124[u128] = nil;
        end;

        u131:Disconnect();
    end);
end;

local function sampleAt(p135, p136) -- Line: 586
    local v137 = p135.Points[1] and p135.Points[1][2];

    for _, v in ipairs(p135.Points) do
        if v[1] <= p136 then
            v137 = v[2];
        end;
    end;

    return v137;
end;

local function slashAngle(p138) -- Line: 596
    -- upvalues: u124 (copy), GameSpeed (copy)
    local v139 = u124[p138];

    if p138 then
        p138 = p138:FindFirstChild("Fang Glaive");
    end;

    if p138 then
        p138 = p138:FindFirstChild("Main");
    end;

    local v140 = p138 and p138.Parent and p138.CFrame * Vector3.new(0, 0, 5.6 * (p138 and p138.Size.Z / 6.8252 or 1));

    if not (v139 and v140) then
        return nil;
    end;

    local os_clock_ret = os.clock();
    local v141 = os_clock_ret - GameSpeed.Time(0.12);
    local v142 = v139.Points[1] and v139.Points[1][2];

    for _, v in ipairs(v139.Points) do
        if v[1] <= v141 then
            v142 = v[2];
        end;
    end;

    local v143 = os_clock_ret - GameSpeed.Time(0.06);
    local v144 = v139.Points[1] and v139.Points[1][2];

    for _, v in ipairs(v139.Points) do
        if v[1] <= v143 then
            v144 = v[2];
        end;
    end;

    if not (v142 and v144) then
        return nil;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v145 = workspace_CurrentCamera:WorldToViewportPoint(v142);
    local v146 = workspace_CurrentCamera:WorldToViewportPoint(v144);
    local v147 = workspace_CurrentCamera:WorldToViewportPoint(v140);
    local v148 = v147.X - v145.X;
    local v149 = v147.Y - v145.Y;

    if v148 * v148 + v149 * v149 < 9 then
        return nil;
    end;

    local v150 = v146.X - (v145.X + v147.X) / 2;
    local v151 = v146.Y - (v145.Y + v147.Y) / 2;
    local math_atan2_ret = math.atan2(v149, v148);

    return math.deg(math_atan2_ret), v150 * v149 - v151 * v148 >= 0;
end;

local function aimedSlash(p152, p153, p154) -- Line: 614
    -- upvalues: FX (copy), slashAngle (copy)
    local MawCoilSlash = FX.Skills:FindFirstChild("MawCoilSlash");

    if p154 then
        p154 = p152:BodyPart(p154);
    end;

    if MawCoilSlash then
        MawCoilSlash = MawCoilSlash:FindFirstChild("Cut");
    end;

    if not (MawCoilSlash and p154) then
        return;
    end;

    local v155 = slashAngle(p153);

    if not v155 then
        return;
    end;

    local v156 = p152:PlaceEffect(MawCoilSlash, workspace.Terrain, CFrame.new(p154.Position) * MawCoilSlash.CFrame);

    for _, child in ipairs(v156:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            child.Rotation = NumberRange.new(v155);
        end;
    end;

    p152:TriggerEmitters(v156);
end;

local function coilSwing(u157, u158, u159, p160) -- Line: 630
    -- upvalues: trackTip (copy), u125 (copy), GameSpeed (copy), aimedSlash (copy), u110 (copy), bladeTrails (copy), setTrails (copy)
    trackTip(u158, 1.8);
    local v161 = u125[p160];

    if v161 then
        GameSpeed.Delay(v161, function() -- Line: 634
            -- upvalues: aimedSlash (ref), u157 (copy), u158 (copy), u159 (copy)
            aimedSlash(u157, u158, u159);
        end);
    end;

    local v162 = u110[p160];
    local u163;

    if v162 then
        u163 = bladeTrails(u158);
    else
        u163 = v162;
    end;

    if not u163 then
        return;
    end;

    for _, v in ipairs(v162) do
        GameSpeed.Delay(v[1], function() -- Line: 642
            -- upvalues: setTrails (ref), u163 (copy)
            setTrails(u163, true);
        end);
        GameSpeed.Delay(v[2], function() -- Line: 645
            -- upvalues: setTrails (ref), u163 (copy)
            setTrails(u163, false);
        end);
    end;
end;

local function bodyOf(p164) -- Line: 651
    if p164 then
        p164 = p164:FindFirstChild("Torso") or (p164:FindFirstChild("UpperTorso") or p164:FindFirstChild("HumanoidRootPart"));
    end;

    return p164;
end;

local function tetherOff(p165, p166) -- Line: 655
    -- upvalues: u111 (copy), GameSpeed (copy), TweenService (copy)
    local v167 = u111[p165];

    if not v167 then
        return;
    end;

    u111[p165] = nil;
    local v168 = GameSpeed.TweenInfo(p166 or 0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In);

    for _, v in ipairs(v167.Beams) do
        TweenService:Create(v, v168, {
            Width0 = 0,
            Width1 = 0,
            CurveSize0 = 0,
            CurveSize1 = 0
        }):Play();
    end;

    game.Debris:AddItem(v167.Folder, GameSpeed.Time((p166 or 0.16) + 0.05));
end;

local function tetherOn(u169, p170, p171, p172) -- Line: 666
    -- upvalues: tetherOff (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), TweenService (copy), GameSpeed (copy), u111 (copy)
    local v173;

    if u169 then
        v173 = u169:FindFirstChild("Fang Glaive");
    else
        v173 = u169;
    end;

    if v173 then
        v173 = v173:FindFirstChild("Main");
    end;

    local v174 = v173 and v173.Size.Z / 6.8252 or 1;

    if p172 then
        p172 = u169:FindFirstChild("Left Arm");
    end;

    if p170 then
        p170 = p170:FindFirstChild("Torso") or (p170:FindFirstChild("UpperTorso") or p170:FindFirstChild("HumanoidRootPart"));
    end;

    if not ((p172 or v173) and p170) then
        return;
    end;

    tetherOff(u169, 0.05);
    local Folder = Instance.new("Folder");
    Folder.Name = "CoilTether";
    local Attachment = Instance.new("Attachment");

    if p172 then
        Attachment.Position = Vector3.new(0, -p172.Size.Y / 2, 0);
        Attachment.Parent = p172;
    else
        Attachment.Position = Vector3.new(0, 0, 5.4 * v174);
        Attachment.Parent = v173;
    end;

    local Attachment2 = Instance.new("Attachment");
    Attachment2.Parent = p170;
    local v175 = {};

    for i, v in ipairs({
        {
            Color3_fromRGB_ret,
            Color3_fromRGB_ret3,
            0.7,
            0.25,
            0.6,
            "rbxassetid://116771627401470",
            2.5
        },
        {
            Color3_fromRGB_ret2,
            Color3_fromRGB_ret,
            0.22,
            0.05,
            1,
            nil,
            0
        }
    }) do
        local Beam = Instance.new("Beam");
        Beam.Name = "Tether" .. i;
        Beam.Attachment0 = Attachment;
        Beam.Attachment1 = Attachment2;
        Beam.Color = ColorSequence.new(v[1], v[2]);
        Beam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, v[4]), NumberSequenceKeypoint.new(0.85, v[4] + 0.1), NumberSequenceKeypoint.new(1, 0.6) });
        Beam.Width0 = 0;
        Beam.Width1 = 0;
        Beam.LightEmission = v[5];
        Beam.LightInfluence = 0;
        Beam.FaceCamera = true;
        Beam.Segments = 24;
        Beam.CurveSize0 = 1.2;
        Beam.CurveSize1 = -0.8;

        if v[6] then
            Beam.Texture = v[6];
            Beam.TextureLength = 1.6;
            Beam.TextureSpeed = -v[7];
        end;

        Beam.Parent = Folder;
        TweenService:Create(Beam, GameSpeed.TweenInfo(0.07, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            CurveSize0 = 0.15,
            CurveSize1 = -0.1,
            Width0 = v[3],
            Width1 = v[3] * 0.6
        }):Play();
        table.insert(v175, Beam);
    end;

    Folder.Parent = Attachment.Parent;
    Attachment2:SetAttribute("CoilTether", true);
    local u176 = {
        Folder = Folder,
        Beams = v175
    };
    Folder.Destroying:Connect(function() -- Line: 716
        -- upvalues: Attachment (copy), Attachment2 (copy)
        Attachment:Destroy();
        Attachment2:Destroy();
    end);
    u111[u169] = u176;
    GameSpeed.Delay(p171, function() -- Line: 721
        -- upvalues: u111 (ref), u169 (copy), u176 (copy), tetherOff (ref)
        if u111[u169] == u176 then
            tetherOff(u169, 0.18);
        end;
    end);
end;

local function runeFlare(p177, u178) -- Line: 728
    -- upvalues: TweenService (copy), GameSpeed (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), FX (copy)
    if u178 then
        u178 = u178:FindFirstChild("Fang Glaive");
    end;

    local v179;

    if u178 then
        v179 = u178:FindFirstChild("Main");
    else
        v179 = u178;
    end;

    local v180 = v179 and v179.Size.Z / 6.8252 or 1;

    if u178 then
        u178 = u178:FindFirstChild("WRune");
    end;

    if not u178 then
        return;
    end;

    local Color = u178.Color;
    TweenService:Create(u178, GameSpeed.TweenInfo(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Color = Color3_fromRGB_ret2
    }):Play();
    GameSpeed.Delay(0.12, function() -- Line: 734
        -- upvalues: u178 (copy), TweenService (ref), GameSpeed (ref), Color (copy)
        if u178.Parent then
            TweenService:Create(u178, GameSpeed.TweenInfo(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Color = Color
            }):Play();
        end;
    end);
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Range = 10;
    PointLight.Brightness = 4;
    PointLight.Shadows = false;
    PointLight.Parent = u178;
    TweenService:Create(PointLight, GameSpeed.TweenInfo(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Brightness = 0
    }):Play();
    game.Debris:AddItem(PointLight, GameSpeed.Time(0.7));
    local Maw = FX.Skills:FindFirstChild("Maw");

    if Maw then
        Maw = Maw:FindFirstChild("CoilBurst");
    end;

    if Maw and v179 then
        p177:TriggerEmitters(p177:PlaceEffect(Maw, workspace.Terrain, v179.CFrame * CFrame.new(0, 0, 5.4 * v180)));
    end;
end;

local function lastLight(u181, p182) -- Line: 754
    -- upvalues: FX (copy), circleCentre (copy), GameSpeed (copy), Color3_fromRGB_ret (copy)
    local Maw = FX.Skills:FindFirstChild("Maw");

    if Maw then
        Maw = Maw:FindFirstChild("Bolt");
    end;

    if p182 then
        p182 = p182:FindFirstChild("HumanoidRootPart");
    end;

    local v183 = circleCentre();

    if not (Maw and (p182 and v183)) then
        return;
    end;

    local u184 = p182.Position + Vector3.new(0, 2.5, 0);
    local v185 = u181:GroundCFrame(p182);
    local Vector3_new_ret = Vector3.new(v183.X, (v185 and v185.Position.Y or v183.Y - 3) + 0.4, v183.Z);
    GameSpeed.Delay(0.25, function() -- Line: 763
        -- upvalues: u181 (copy), u184 (copy), Vector3_new_ret (copy), Maw (copy), Color3_fromRGB_ret (ref)
        u181:FlyBolt(u184, function() -- Line: 764
            -- upvalues: Vector3_new_ret (ref)
            return Vector3_new_ret;
        end, 0.6, Maw, "rbxassetid://116771627401470", Color3_fromRGB_ret, 0.6, 2.2);
    end);
end;

u2.SkillHooks = {
    MawHexSpark = function(p186, p187, p188, p189) -- Line: 771, Name: MawHexSpark
        -- upvalues: FX (copy), hold (copy), crookHead (copy)
        if p189 == "Start" then
            local Maw = FX.Skills:FindFirstChild("Maw");
            local v190 = crookHead(p187);

            if Maw then
                Maw = Maw:FindFirstChild("Charge");
            end;

            hold(v190, Maw, nil, 0.73);
        end;
    end,

    MawVenomBrand = function(p191, p192, p193, p194) -- Line: 776, Name: MawVenomBrand
        -- upvalues: FX (copy), hold (copy)
        if p194 == "Start" then
            local Maw = FX.Skills:FindFirstChild("Maw");
            local v195 = p192:FindFirstChild("Left Arm");

            if Maw then
                Maw = Maw:FindFirstChild("Charge");
            end;

            hold(v195, Maw, CFrame.new(0, -1, 0), 0.63);
        end;
    end,

    MawGloomlight = function(p196, p197, p198, p199) -- Line: 781, Name: MawGloomlight
        -- upvalues: gloomStart (copy)
        if p199 == "Start" then
            gloomStart(p196, p197);
        end;
    end,

    MawCoilAnswers = function(p200, p201, p202, p203) -- Line: 786, Name: MawCoilAnswers
        -- upvalues: coilRise (copy)
        if p203 == "Rise" then
            coilRise(p200, p201);
        end;
    end,

    MawLastLight = function(p204, p205, p206, p207) -- Line: 791, Name: MawLastLight
        -- upvalues: lastLight (copy)
        if p207 == "Shatter" then
            lastLight(p204, p205);
        end;
    end,

    MawFangReap = function(p208, p209, p210, p211) -- Line: 796, Name: MawFangReap
        -- upvalues: coilSwing (copy)
        if p211 == "Start" then
            coilSwing(p208, p209, p210, "MawFangReap");
        end;
    end,

    MawHookHaul = function(p212, p213, p214, p215) -- Line: 801, Name: MawHookHaul
        -- upvalues: coilSwing (copy), tetherOn (copy), tetherOff (copy), aimedSlash (copy)
        if p215 == "Start" then
            coilSwing(p212, p213, p214, "MawHookHaul");

            return;
        end;

        if p215 == "Hook" then
            tetherOn(p213, p214, 0.4, true);

            return;
        end;

        if p215 == "Haul" then
            tetherOff(p213, 0.14);
            aimedSlash(p212, p213, p214);
        end;
    end,

    MawCoilSweep = function(p216, p217, p218, p219) -- Line: 811, Name: MawCoilSweep
        -- upvalues: coilSwing (copy), aimedSlash (copy)
        if p219 == "Start" then
            coilSwing(p216, p217, p218, "MawCoilSweep");

            return;
        end;

        if p219 == "Hit" then
            aimedSlash(p216, p217, p218);
        end;
    end,

    MawFeedCoil = function(p220, p221, p222, p223) -- Line: 818, Name: MawFeedCoil
        -- upvalues: coilSwing (copy), runeFlare (copy)
        if p223 == "Start" then
            coilSwing(p220, p221, p222, "MawFeedCoil");

            return;
        end;

        if p223 == "Feed" then
            runeFlare(p220, p221);
        end;
    end,

    MawSwornReach = function(p224, p225, p226, p227) -- Line: 825, Name: MawSwornReach
        -- upvalues: coilSwing (copy), tetherOn (copy), aimedSlash (copy)
        if p227 == "Start" then
            coilSwing(p224, p225, p226, "MawSwornReach");

            return;
        end;

        if p227 == "Hit" then
            tetherOn(p225, p226, 0.2);
            aimedSlash(p224, p225, p226);
        end;
    end
};

return u2;