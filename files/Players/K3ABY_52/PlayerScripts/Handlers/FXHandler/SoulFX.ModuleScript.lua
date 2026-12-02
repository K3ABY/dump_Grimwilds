-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local CFrame_new_ret = CFrame.new(0, -2.95, 0.05);
local v1 = {};

local function fadeParts(p2) -- Line: 20
    local v3 = {};

    for _, descendant in ipairs(p2:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Name ~= "HumanoidRootPart" and descendant.Name ~= "Hem") or descendant:IsA("Beam") then
            table.insert(v3, descendant);
        end;
    end;

    return v3;
end;

local function setFade(p4, p5) -- Line: 30
    for _, v in ipairs(p4) do
        if v:IsA("Beam") then
            v.Enabled = p5 < 0.5;
        else
            v.LocalTransparencyModifier = p5;
        end;
    end;
end;

local function setEmitters(p6, p7) -- Line: 40
    for _, child in ipairs(p6:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            child.Enabled = p7;
        end;
    end;
end;

local function clearOnJump(p8, p9, p10) -- Line: 48
    if p10 then
        p10 = p10.Position;
    end;

    if p10 and (p8.At and (p10 - p8.At).Magnitude > 4) then
        for _, child in ipairs(p9:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                child:Clear();
            end;
        end;
    end;

    p8.At = p10;
end;

local function scaledSequence(p11, p12) -- Line: 60
    local v13 = {};

    for _, v in ipairs(p11.Keypoints) do
        table.insert(v13, NumberSequenceKeypoint.new(v.Time, v.Value * p12, v.Envelope * p12));
    end;

    return NumberSequence.new(v13);
end;

local function scaleHem(p14, p15) -- Line: 68
    -- upvalues: scaledSequence (copy), CFrame_new_ret (copy)
    p14.Size = p14.Size * p15;

    for _, child in ipairs(p14:GetChildren()) do
        if child:IsA("ParticleEmitter") then
            child.Size = scaledSequence(child.Size, p15);
            child.Speed = NumberRange.new(child.Speed.Min * p15, child.Speed.Max * p15);
        end;
    end;

    return CFrame.new(CFrame_new_ret.Position * p15);
end;

function v1.SoulTrack(u16, u17, u18) -- Line: 79
    -- upvalues: setFade (copy), fadeParts (copy), FX (copy), CFrame_new_ret (copy), scaleHem (copy), setEmitters (copy)
    if not (u17:IsA("Model") and (u16.SoulFloats[u17] == nil and u17:GetAttribute("SoulModel"))) then
        return;
    end;

    u16.SoulFloats[u17] = false;

    if u18 then
        setFade(fadeParts(u17), 1);
    end;

    task.spawn(function() -- Line: 87
        -- upvalues: u17 (copy), u16 (copy), FX (ref), CFrame_new_ret (ref), scaleHem (ref), fadeParts (ref), u18 (copy), setEmitters (ref), setFade (ref)
        local HumanoidRootPart = u17:WaitForChild("HumanoidRootPart", 5);
        local Torso = u17:WaitForChild("Torso", 5);

        if HumanoidRootPart then
            HumanoidRootPart = HumanoidRootPart:WaitForChild("RootJoint", 5);
        end;

        if not (HumanoidRootPart and (Torso and u17.Parent)) then
            u16.SoulFloats[u17] = nil;

            return;
        end;

        local v19 = (u17:GetAttribute("LichSoul") and FX:FindFirstChild("SoulLich") or FX.Soul).Hem:Clone();
        v19.Archivable = false;
        local v20 = CFrame_new_ret;

        if u17:GetAttribute("MegaMinion") and u17:GetScale() ~= 1 then
            v20 = scaleHem(v19, u17:GetScale());
        end;

        v19.CFrame = Torso.CFrame * v20;
        local Weld = Instance.new("Weld");
        Weld.Part0 = Torso;
        Weld.Part1 = v19;
        Weld.C0 = v20;
        Weld.Parent = v19;
        v19.Parent = u17;
        local u21 = {
            Rise = 0,
            Alive = true,
            Sink = 0,
            Joint = HumanoidRootPart,
            Base = HumanoidRootPart.C0,
            Hem = v19,
            Phase = math.random() * 2 * 3.141592653589793,
            Parts = fadeParts(u17)
        };
        u16.SoulFloats[u17] = u21;

        if u18 and u16.SoulRaiseBurst then
            if u17:GetAttribute("SoulHold") then
                setEmitters(u21.Hem, false);
                local u22 = nil;
                u22 = u17:GetAttributeChangedSignal("SoulHold"):Connect(function() -- Line: 123
                    -- upvalues: u17 (ref), u22 (ref), setEmitters (ref), u21 (copy), u16 (ref)
                    if not u17:GetAttribute("SoulHold") then
                        u22:Disconnect();
                        setEmitters(u21.Hem, true);
                        u16:SoulRaiseBurst(u17, u21);
                    end;
                end);
            else
                u16:SoulRaiseBurst(u17, u21);
            end;
        else
            setFade(u21.Parts, 0);
        end;

        u17:GetAttributeChangedSignal("SoulSnuffed"):Connect(function() -- Line: 136
            -- upvalues: u17 (ref), u16 (ref), setEmitters (ref), u21 (copy)
            if u17:GetAttribute("SoulSnuffed") and u16.SoulSnuffBurst then
                setEmitters(u21.Hem, false);
                u16:SoulSnuffBurst(u17, u21);
            end;
        end);
    end);
end;

function v1.SoulMegaHem(u23, u24) -- Line: 145
    -- upvalues: FX (copy), scaleHem (copy)
    if not u24:IsA("Model") or u23.MegaHems[u24] ~= nil then
        return;
    end;

    u23.MegaHems[u24] = false;
    task.spawn(function() -- Line: 150
        -- upvalues: u24 (copy), u23 (copy), FX (ref), scaleHem (ref)
        local v25 = 0;

        while u24.Parent and not (u24:GetAttribute("MegaMinion") or (u24:GetAttribute("SoulMega") or v25 >= 3)) do
            v25 = v25 + task.wait(0.1);
        end;

        local v26 = u24.Parent and (u24:GetAttribute("MegaMinion") or u24:GetAttribute("SoulMega")) and u24:WaitForChild("Torso", 5);

        if not v26 then
            u23.MegaHems[u24] = nil;

            return;
        end;

        local v27 = nil;

        for i = 1, 50 do
            local v28 = u23.SoulFloats[u24];

            if v28 and v28.Hem then
                v27 = v28.Hem;
                break;
            end;

            if not (u24:GetAttribute("SoulModel") and u24.Parent) then
                break;
            end;

            task.wait(0.1);
            local _ = i;
        end;

        if not v27 then
            v27 = (u24:GetAttribute("LichSoul") and FX:FindFirstChild("SoulLich") or FX.Soul).Hem:Clone();
            v27.Archivable = false;
            local v29 = scaleHem(v27, u24:GetScale());
            v27.CFrame = v26.CFrame * v29;
            local Weld = Instance.new("Weld");
            Weld.Part0 = v26;
            Weld.Part1 = v27;
            Weld.C0 = v29;
            Weld.Parent = v27;
            v27.Parent = u24;
        end;

        u23.MegaHems[u24] = {
            On = true,
            Hem = v27,
            Torso = v26
        };
    end);
end;

function v1.SoulWatch(u30) -- Line: 188
    -- upvalues: RunService (copy), GameSpeed (copy), clearOnJump (copy), setEmitters (copy), setFade (copy)
    u30.SoulFloats = setmetatable({}, {
        __mode = "k"
    });
    u30.MegaHems = setmetatable({}, {
        __mode = "k"
    });
    task.spawn(function() -- Line: 191
        -- upvalues: u30 (copy)
        u30:SoulLanternWatch();
    end);

    for _, v in ipairs({ "Allies", "Enemies" }) do
        task.spawn(function() -- Line: 195
            -- upvalues: v (copy), u30 (copy)
            local v31 = workspace:WaitForChild(v);
            v31.ChildAdded:Connect(function(p32) -- Line: 197
                -- upvalues: u30 (ref), v (ref)
                u30:SoulTrack(p32, true);

                if v == "Allies" then
                    u30:SoulMegaHem(p32);

                    if u30.SummonEcho then
                        u30:SummonEcho(p32);
                    end;
                end;
            end);

            for _, child in ipairs(v31:GetChildren()) do
                u30:SoulTrack(child);

                if v == "Allies" then
                    u30:SoulMegaHem(child);

                    if u30.SummonEcho then
                        u30:SummonEcho(child);
                    end;
                end;
            end;
        end);
    end;

    RunService.Heartbeat:Connect(function(p33) -- Line: 217
        -- upvalues: GameSpeed (ref), u30 (copy), clearOnJump (ref), setEmitters (ref), setFade (ref)
        local v34 = p33 * GameSpeed.Get();

        for i, v in pairs(u30.MegaHems) do
            if v then
                if i.Parent and v.Hem.Parent then
                    clearOnJump(v, v.Hem, v.Torso);
                    local v35;

                    if v.Torso.LocalTransparencyModifier < 0.5 and (i:GetAttribute("Health") or 1) > 0 then
                        v35 = not (i:GetAttribute("Dead") or i:GetAttribute("SoulFused")) and not i:GetAttribute("SoulSnuffed");
                    else
                        v35 = false;
                    end;

                    if v35 ~= v.On then
                        v.On = v35;
                        setEmitters(v.Hem, v35);
                    end;
                else
                    u30.MegaHems[i] = nil;
                end;
            end;
        end;

        for i, v in pairs(u30.SoulFloats) do
            if v then
                if i.Parent and v.Joint.Parent then
                    clearOnJump(v, v.Hem, v.Joint.Part0);
                    local v36 = (i:GetAttribute("Health") or 1) > 0;

                    if v36 ~= v.Alive then
                        v.Alive = v36;
                        setEmitters(v.Hem, v36);

                        if not v36 and u30.SoulSnuffBurst then
                            u30:SoulSnuffBurst(i, v);
                        end;
                    end;

                    local v37 = 0;

                    if v.Snuffing then
                        v.Snuffing = v.Snuffing + v34;

                        if v.Snuffing < 0.35 then
                            local Parts = v.Parts;
                            local v38 = math.sin(v.Snuffing * 22) * math.sin(v.Snuffing * 9);
                            setFade(Parts, math.abs(v38) * 0.45);
                        else
                            local math_clamp_ret = math.clamp((v.Snuffing - 0.35) / 0.7, 0, 1);
                            setFade(v.Parts, math_clamp_ret ^ 0.7);
                            v37 = math_clamp_ret * 1.2;
                        end;

                        v.Rise = 1;
                    elseif v.Sink > 0 or v.RaiseClock then
                        v.RaiseClock = (v.RaiseClock or 0) + v34;
                        local math_clamp_ret = math.clamp((v.RaiseClock - 0.45) / 0.75, 0, 1);
                        local v39 = math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2);
                        v37 = (1 - v39) * -2.5;
                        setFade(v.Parts, 1 - v39);

                        if math_clamp_ret >= 1 then
                            v.Sink = 0;
                            v.RaiseClock = nil;
                        end;
                    end;

                    if not v.Snuffing then
                        v.Rise = math.clamp(v.Rise + (v36 and v34 and v34 or -v34) / 0.8, 0, 1);
                    end;

                    v.Phase = v.Phase + v34 * 2 * 3.141592653589793 / 3.2;
                    local v40 = 1 - (1 - v.Rise) ^ 3;
                    v.Joint.C0 = CFrame.new(0, (math.sin(v.Phase) * 0.14 + 0.65) * v40 + v37, 0) * v.Base;
                else
                    u30.SoulFloats[i] = nil;
                end;
            end;
        end;
    end);
end;

local NumberRange_new_ret = NumberRange.new(3.6, 4.6);

local function scaleSequence(p41, p42) -- Line: 291
    local v43 = {};

    for _, v in ipairs(p41.Keypoints) do
        table.insert(v43, NumberSequenceKeypoint.new(v.Time, v.Value * p42, v.Envelope * p42));
    end;

    return NumberSequence.new(v43);
end;

local function raceOf(p44) -- Line: 302
    while p44 and p44 ~= workspace do
        local Attribute = p44:GetAttribute("Race");

        if Attribute then
            return Attribute;
        end;

        p44 = p44.Parent;
    end;

    return nil;
end;

local function tintLantern(p45) -- Line: 314
    local v46 = p45:FindFirstAncestorWhichIsA("Model");

    if not v46 or v46:GetAttribute("LichTinted") then
        return;
    end;

    v46:SetAttribute("LichTinted", true);

    local function tint(p47) -- Line: 320
        if p47:IsA("BasePart") and (p47.Name == "Glass" or p47.Material == Enum.Material.Glass) then
            p47.Color = Color3.fromRGB(200, 245, 215);
        end;
    end;

    for _, descendant in v46:GetDescendants() do
        if descendant:IsA("BasePart") and (descendant.Name == "Glass" or descendant.Material == Enum.Material.Glass) then
            descendant.Color = Color3.fromRGB(200, 245, 215);
        end;
    end;

    v46.DescendantAdded:Connect(tint);
end;

function v1.SoulLanternTrack(p48, p49) -- Line: 332
    -- upvalues: raceOf (copy), FX (copy), tintLantern (copy)
    if not (p49:IsA("Bone") and (p49.Name == "SoulCore" and not p48.SoulLanterns[p49])) then
        return;
    end;

    local v50 = p49:FindFirstAncestorWhichIsA("BasePart");
    local v51;

    if v50 then
        v51 = raceOf(v50) == "Lichborn";
    else
        v51 = v50;
    end;

    local Lantern = (v51 and FX:FindFirstChild("SoulLich") or FX.Soul):FindFirstChild("Lantern");

    if v51 then
        tintLantern(v50);
    end;

    if not (v50 and Lantern) then
        return;
    end;

    local v52 = {
        Phase = 0,
        Flare = 0,
        Off = v50,
        Made = {},
        Spirals = {},
        NextFlare = 1 + math.random() * 2
    };

    for _, v in ipairs({ "Flame", "Roof" }) do
        local v53 = Lantern[v]:Clone();
        v53.Archivable = false;
        v53.Parent = v50;
        v52[v] = v53;
        v52[v .. "Offset"] = v53:GetAttribute("Offset");
        table.insert(v52.Made, v53);
    end;

    for i = 1, 2 do
        local v54 = Lantern.Spiral:Clone();
        v54.Archivable = false;
        v54.Parent = v50;
        table.insert(v52.Spirals, {
            Item = v54,
            Shift = (i - 1) * 0.5
        });
        table.insert(v52.Made, v54);
        local _ = i;
    end;

    v52.Light = v52.Flame:FindFirstChildOfClass("PointLight");
    v52.Grow = {};

    for _, v in ipairs({ "FlameCore", "FlameAura" }) do
        local v55 = v52.Flame:FindFirstChild(v);

        if v55 then
            v52.Grow[v55] = {
                Size = v55.Size,
                Rate = v55.Rate
            };
        end;
    end;

    v52.Burst = v52.Roof:FindFirstChild("Burst");
    p48.SoulLanterns[p49] = v52;
end;

function v1.SoulLanternClear(p56, p57, p58) -- Line: 373
    for _, v in ipairs(p58.Made) do
        v:Destroy();
    end;

    p56.SoulLanterns[p57] = nil;
end;

function v1.SoulLanternStep(p59, p60, p61, p62) -- Line: 380
    -- upvalues: NumberRange_new_ret (copy), scaleSequence (copy)
    local TransformedWorldCFrame = p60.TransformedWorldCFrame;
    p61.Flame.WorldCFrame = TransformedWorldCFrame * p61.FlameOffset;
    p61.Roof.WorldCFrame = TransformedWorldCFrame * p61.RoofOffset;
    local v63 = TransformedWorldCFrame * (p61.FlameOffset - p61.FlameOffset.Position);
    local UpVector = v63.UpVector;
    local RightVector = v63.RightVector;
    local LookVector = v63.LookVector;
    p61.Phase = (p61.Phase + p62 / 1.8) % 1;

    for _, v in ipairs(p61.Spirals) do
        local v64 = (p61.Phase + v.Shift) % 1;
        local v65 = v64 * 1.6 * 2 * 3.141592653589793 + v.Shift * 3.141592653589793 * 2;
        v.Item.WorldPosition = TransformedWorldCFrame.Position + UpVector * (-0.55 + 1.3 * v64) + (RightVector * math.cos(v65) + LookVector * math.sin(v65)) * (0.55 * (1 - 0.3 * v64));
    end;

    p61.NextFlare = p61.NextFlare - p62;

    if p61.NextFlare <= 0 then
        p61.NextFlare = NumberRange_new_ret.Min + math.random() * (NumberRange_new_ret.Max - NumberRange_new_ret.Min);
        p61.Flare = 1;

        for i, v in pairs(p61.Grow) do
            i.Size = scaleSequence(v.Size, 1.35);
            i.Rate = v.Rate * 1.35;
        end;

        if p61.Burst then
            p61.Burst:Emit(10);
        end;
    elseif p61.Flare > 0 then
        p61.Flare = math.max(0, p61.Flare - p62 / 0.9);

        if p61.Flare == 0 then
            for i, v in pairs(p61.Grow) do
                i.Size = v.Size;
                i.Rate = v.Rate;
            end;
        end;
    end;

    if p61.Light then
        local os_clock_ret = os.clock();
        local v66 = math.sin(os_clock_ret * 13.1) * 0.1 + 0.82 + math.sin(os_clock_ret * 7.3 + 1) * 0.08 + math.sin(os_clock_ret * 23) * 0.05;
        p61.Light.Brightness = v66 * 1.6 * (1 + 0.7 * p61.Flare);
    end;
end;

function v1.SoulLanternWatch(u67) -- Line: 420
    -- upvalues: RunService (copy), GameSpeed (copy)
    u67.SoulLanterns = {};
    workspace.DescendantAdded:Connect(function(u68) -- Line: 422
        -- upvalues: u67 (copy)
        if u68.Name == "SoulCore" then
            task.defer(function() -- Line: 424
                -- upvalues: u68 (copy), u67 (ref)
                if u68.Parent then
                    u67:SoulLanternTrack(u68);
                end;
            end);
        end;
    end);

    for _, descendant in ipairs(workspace:GetDescendants()) do
        if descendant.Name == "SoulCore" then
            u67:SoulLanternTrack(descendant);
        end;
    end;

    RunService.Heartbeat:Connect(function(p69) -- Line: 436
        -- upvalues: GameSpeed (ref), u67 (copy)
        local v70 = p69 * GameSpeed.Get();

        for i, v in pairs(u67.SoulLanterns) do
            if i.Parent and (i:IsDescendantOf(workspace) and v.Off.Parent) then
                u67:SoulLanternStep(i, v, v70);
            else
                u67:SoulLanternClear(i, v);
            end;
        end;
    end);
end;

return v1;