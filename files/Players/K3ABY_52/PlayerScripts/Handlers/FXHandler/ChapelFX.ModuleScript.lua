-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local GameSpeed = require(ReplicatedStorage.Classes.GameSpeed);
local FX = ReplicatedStorage.Storage.FX;
local Random_new_ret = Random.new();
local ChapelBurstData = script:WaitForChild("ChapelBurstData");
local u1 = { "WallWMid_StoneA", "WallWMid_StoneB", "WallWMid_Mortar", "MidButtress_StoneA", "MidButtress_StoneB", "MidButtress_Cap", "MidButtress_Mortar" };
local u2 = { "WallWMid_Frame", "WallWMid_Iron", "WallWMid_Rubble" };
local u3 = { "WallWBreak_StoneA", "WallWBreak_StoneB", "WallWBreak_Mortar" };
local u4 = { "WallWBreak_Rubble", "WallWBreak_Loose", "WallWBreak_Moss" };
local v5 = {};
local u6 = setmetatable({}, {
    __mode = "k"
});

local function cueMusic(p7) -- Line: 30
    local LocalPlayer = game:GetService("Players").LocalPlayer;
    local success, result = pcall(require, LocalPlayer.PlayerScripts.Handlers.AmbienceHandler);

    if success and (result and result.Cue) then
        result:Cue(p7);
    end;
end;

local function animate(u8, u9) -- Line: 38
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u10 = GameSpeed.Clock();
    local u11 = u10;
    local u12 = nil;
    u12 = RunService.Heartbeat:Connect(function() -- Line: 42
        -- upvalues: GameSpeed (ref), u8 (copy), u10 (copy), u11 (ref), u12 (ref), u9 (copy)
        local v13 = GameSpeed.Clock();
        local v14 = u8(v13 - u10, v13 - u11);
        u11 = v13;

        if v14 == false then
            u12:Disconnect();

            if u9 then
                u9();
            end;
        end;
    end);

    return u12;
end;

local function show(p15, p16, p17) -- Line: 54
    for _, v in ipairs(p16) do
        local v18 = v;

        for _, child in ipairs(p15:GetChildren()) do
            if child.Name == v18 and child:IsA("BasePart") then
                child.LocalTransparencyModifier = p17 and 0 or 1;
            end;
        end;
    end;
end;

local function applyState(p19) -- Line: 64
    -- upvalues: show (copy), u1 (copy), u2 (copy), u3 (copy), u4 (copy)
    local v20 = p19:GetAttribute("WestWall") == "Broken";
    show(p19, u1, not v20);
    show(p19, u2, not v20);
    show(p19, u3, v20);
    show(p19, u4, v20);
end;

local function dustEmitter(p21, p22, p23, p24) -- Line: 72
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = "rbxassetid://93545138342424";
    ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(150, 140, 124), Color3.fromRGB(116, 108, 96));
    ParticleEmitter.LightEmission = 0;
    ParticleEmitter.LightInfluence = 1;
    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, p22 * 0.45), NumberSequenceKeypoint.new(0.4, p22), NumberSequenceKeypoint.new(1, p22 * 1.35) });
    ParticleEmitter.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.4), NumberSequenceKeypoint.new(0.6, 0.62), NumberSequenceKeypoint.new(1, 1) });
    ParticleEmitter.Lifetime = NumberRange.new(p23 * 0.7, p23);
    ParticleEmitter.Speed = NumberRange.new(p24 * 0.4, p24);
    ParticleEmitter.SpreadAngle = Vector2.new(35, 35);
    ParticleEmitter.Drag = 1.6;
    ParticleEmitter.Acceleration = Vector3.new(0, 1.2, 0);
    ParticleEmitter.Rotation = NumberRange.new(0, 360);
    ParticleEmitter.RotSpeed = NumberRange.new(-25, 25);
    ParticleEmitter.Rate = 0;
    ParticleEmitter.Enabled = false;
    ParticleEmitter.Parent = p21;

    return ParticleEmitter;
end;

local function dustAt(p25, p26, p27, p28, p29, p30, p31, p32) -- Line: 93
    -- upvalues: dustEmitter (copy)
    local Attachment = Instance.new("Attachment");
    local Unit = p26:VectorToWorldSpace(p28).Unit;
    local v33 = Unit:Cross(Vector3.new(0, 1, 0));

    if v33.Magnitude < 0.1 then
        v33 = Unit:Cross(Vector3.new(1, 0, 0));
    end;

    Attachment.WorldCFrame = CFrame.fromMatrix(p26 * p27, v33.Unit, Unit);
    Attachment.Parent = p25;
    dustEmitter(Attachment, p30, p31, p32):Emit(p29);

    return Attachment;
end;

local function lookOf(p34, p35) -- Line: 105
    return p34:FindFirstChild(p35 == "B" and "WallWMid_StoneB" or (p35 == "T" and "WallWMid_Frame" or "WallWMid_StoneA"));
end;

local function makePiece(p36, p37, p38, p39) -- Line: 110
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Size = Vector3.new(p39[4], p39[5], p39[6]) * 0.985;
    local v40 = p39[7];
    local v41 = p36:FindFirstChild(v40 == "B" and "WallWMid_StoneB" or (v40 == "T" and "WallWMid_Frame" or "WallWMid_StoneA"));

    if v41 then
        Part.Color = v41.Color;
        Part.Material = v41.Material;
        Part.MaterialVariant = v41.MaterialVariant;
    end;

    local CFrame_new_ret = CFrame.new(p39[1], p39[2], p39[3]);
    Part.CFrame = p38 * CFrame_new_ret;
    Part.Parent = p37;

    return {
        Part = Part,
        Rest = CFrame_new_ret,
        Tone = p39[7],
        Offset = CFrame.new(),
        Spin = CFrame.new()
    };
end;

function v5.ChapelBurst(u42, u43) -- Line: 129
    -- upvalues: u6 (copy), applyState (copy), ChapelBurstData (copy), makePiece (copy), FX (copy), show (copy), u1 (copy), u3 (copy), u4 (copy), dustAt (copy), Random_new_ret (copy), GameSpeed (copy), u2 (copy), RunService (copy)
    if u6[u43] then
        return;
    end;

    local Grout = u43:FindFirstChild("Grout");

    if not Grout then
        applyState(u43);

        return;
    end;

    u6[u43] = true;
    local CFrame2 = Grout.CFrame;
    local v44 = require(ChapelBurstData);
    local Folder = Instance.new("Folder");
    Folder.Name = "ChapelBurst";
    local u45 = {};
    local u46 = {};

    for _, v in ipairs(v44.Blocks) do
        local v47 = makePiece(u43, Folder, CFrame2, v);

        if v[7] == "T" then
            v47.Part.Transparency = 1;
            table.insert(u46, v47);
        end;

        table.insert(u45, v47);
    end;

    local Part = Instance.new("Part");
    Part.Name = "BurstSound";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(1, 1, 1);
    Part.CFrame = CFrame2 * CFrame.new(Vector3.new(26.15, 9.16, -5));
    Part.Parent = Folder;
    Folder.Parent = workspace;
    u42:PlayOnBeat(FX.Sounds:FindFirstChild("SaintsmireWallBurst"), Part, 0.25);
    show(u43, u1, false);
    show(u43, u3, true);
    show(u43, u4, false);
    local u48 = false;
    local u49 = false;
    local u50 = false;

    local function u69(p51, p52) -- Line: 167
        -- upvalues: u48 (ref), u42 (copy), dustAt (ref), Folder (copy), CFrame2 (copy), u45 (copy), Random_new_ret (ref), u49 (ref), GameSpeed (ref), Part (copy), show (ref), u43 (copy), u2 (ref), u46 (copy), u4 (ref), u50 (ref)
        if not u48 and p51 >= 0.25 then
            u48 = true;
            u42:CameraShake(0.45, 0.4);
            dustAt(Folder, CFrame2, Vector3.new(27.75, 9.16, -5), Vector3.new(1, 0.35, 0), 22, 3.2, 1.6, 9);

            for _, v in ipairs(u45) do
                if v.Tone ~= "T" then
                    local v53 = v.Rest.Position - Vector3.new(26.15, 9.16, -5);
                    local math_exp_ret = math.exp(-(v53.Z * v53.Z) / 40 - v53.Y * v53.Y / 26);

                    if math_exp_ret > 0.04 then
                        local CFrame_new = CFrame.new;
                        local v54 = Vector3.new(-1, 0, 0) * (math_exp_ret * 1.7 + Random_new_ret:NextNumber(0, 0.5) * math_exp_ret);
                        local v55 = Random_new_ret:NextNumber(-0.2, 0.2) * math_exp_ret;
                        v.Offset = CFrame_new(v54 + Vector3.new(0, math_exp_ret * -0.2, v55));
                        v.Spin = CFrame.fromAxisAngle(Random_new_ret:NextUnitVector(), Random_new_ret:NextNumber(-0.28, 0.28) * math_exp_ret);
                    end;
                end;
            end;
        end;

        if u48 and not u49 then
            local math_clamp_ret = math.clamp((p51 - 0.25) / 0.12, 0, 1);

            for _, v in ipairs(u45) do
                if v.Tone ~= "T" then
                    v.Part.CFrame = CFrame2 * v.Rest * v.Offset:Lerp(CFrame.new(), 1 - math_clamp_ret) * CFrame.new():Lerp(v.Spin, math_clamp_ret);
                end;
            end;
        end;

        if not u49 and p51 >= 1.15 then
            u49 = true;
            u42:CameraShake(0.9, 0.8);
            local v56 = nil;
            local v57 = v56 and v56:FindFirstChild("Rocks");

            if v57 then
                v57 = v57:FindFirstChild("RockfallCrash");
            end;

            local u58 = v57;

            if u58 then
                GameSpeed.Delay(0.35, function() -- Line: 198
                    -- upvalues: Part (ref), u42 (ref), u58 (ref)
                    if Part.Parent then
                        u42:PlaySkillSound(u58, Part);
                    end;
                end);
            end;

            show(u43, u2, false);

            for _, v in ipairs(u46) do
                v.Part.Transparency = 0;
            end;

            for _, v in ipairs(u45) do
                local v59 = CFrame2:PointToObjectSpace((CFrame2 * v.Rest * v.Offset).Position);
                local math_exp_ret = math.exp(-(v59.Z - -5) ^ 2 / 500);
                v.Local = v.Rest * v.Offset * v.Spin;
                local v60 = Vector3.new(-1, 0, 0) * Random_new_ret:NextNumber(10, 24) * (math_exp_ret + 0.5);
                local v61 = Random_new_ret:NextNumber(1, 9);
                local v62 = (v59.Z - -5) * Random_new_ret:NextNumber(0.1, 0.35);
                v.Velocity = v60 + Vector3.new(0, v61, v62);
                v.Axis = Random_new_ret:NextUnitVector();
                v.Rate = Random_new_ret:NextNumber(4, 12);
                v.Half = (v.Part.Size.X + v.Part.Size.Y + v.Part.Size.Z) / 6;
            end;

            for i = 0, 7 do
                local v63 = (i + 0.5) * 46 / 8 + -28;
                local v64 = Random_new_ret:NextNumber(3, 9);
                dustAt(Folder, CFrame2, Vector3.new(23.5, v64, v63), Vector3.new(-1, 0.25, 0), 16, 8, 3.2, 10);
                local v65 = Random_new_ret:NextNumber(2, 6);
                dustAt(Folder, CFrame2, Vector3.new(26.5, v65, v63), Vector3.new(1, 0.4, 0), 6, 6, 2.4, 6);
                local _ = i;
            end;

            GameSpeed.Delay(0.8, function() -- Line: 221
                -- upvalues: show (ref), u43 (ref), u4 (ref)
                show(u43, u4, true);
            end);
        end;

        if u49 then
            for _, v in ipairs(u45) do
                local v66 = v.Velocity + Vector3.new(0, -60 * p52, 0);
                local Local = v.Local;
                local v67 = Local.Position + v66 * p52;

                if v67.Y - v.Half < 0.2 then
                    v67 = Vector3.new(v67.X, 0.2 + v.Half, v67.Z);

                    if v66.Y < 0 then
                        v66 = Vector3.new(v66.X * 0.55, -v66.Y * 0.28, v66.Z * 0.55);
                        v.Rate = v.Rate * 0.5;
                    end;
                end;

                v.Velocity = v66;
                v.Local = CFrame.new(v67) * CFrame.fromAxisAngle(v.Axis, v.Rate * p52) * Local.Rotation;
                v.Part.CFrame = CFrame2 * v.Local;
            end;

            local v68 = p51 - 1.15;

            if v68 >= 1.7 then
                local math_clamp_ret = math.clamp((v68 - 1.7) / 0.7, 0, 1);

                for _, v in ipairs(u45) do
                    v.Part.Transparency = math_clamp_ret;
                end;

                u50 = math_clamp_ret >= 1;
            end;

            if v68 >= 2.7 and u50 then
                return false;
            end;
        end;

        return true;
    end;

    local function u70() -- Line: 255
        -- upvalues: Folder (copy), u6 (ref), u43 (copy), applyState (ref)
        Folder:Destroy();
        u6[u43] = nil;
        applyState(u43);
    end;

    local u71 = GameSpeed.Clock();
    local u72 = u71;
    local u73 = nil;
    u73 = RunService.Heartbeat:Connect(function() -- Line: 42
        -- upvalues: GameSpeed (ref), u69 (copy), u71 (copy), u72 (ref), u73 (ref), u70 (copy)
        local v74 = GameSpeed.Clock();
        local v75 = u69(v74 - u71, v74 - u72);
        u72 = v74;

        if v75 == false then
            u73:Disconnect();

            if u70 then
                u70();
            end;
        end;
    end);
end;

local Color3_fromRGB_ret = Color3.fromRGB(255, 196, 96);
local Color3_fromRGB_ret2 = Color3.fromRGB(70, 64, 54);
local u76 = setmetatable({}, {
    __mode = "k"
});
local u77 = setmetatable({}, {
    __mode = "k"
});

local function wardOf(p78) -- Line: 274
    local v79 = p78.Parent and p78.Parent.Parent;

    if v79 then
        v79 = v79:FindFirstChild("Ward");
    end;

    return v79;
end;

local function hideWard(p80) -- Line: 279
    for _, descendant in ipairs(p80:GetDescendants()) do
        if descendant:IsA("Beam") then
            descendant.Enabled = false;
        elseif descendant:IsA("ParticleEmitter") then
            descendant.Enabled = false;
            descendant:Clear();
        elseif descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = 1;
        end;
    end;
end;

local function setSigil(p81, p82) -- Line: 292
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u77 (copy)
    for _, child in ipairs(p81:GetChildren()) do
        if child:IsA("BasePart") and child:GetAttribute("Glyph") then
            child.Material = p82 and Enum.Material.Neon or Enum.Material.Slate;
            child.Color = p82 and Color3_fromRGB_ret or Color3_fromRGB_ret2;
        end;
    end;

    local v83 = p81:FindFirstChildWhichIsA("PointLight", true);

    if v83 then
        v83.Enabled = p82;
    end;

    u77[p81] = p82;

    return v83;
end;

function v5.ApplySigils(p84, p85, p86) -- Line: 307
    -- upvalues: u77 (copy), setSigil (copy), GameSpeed (copy), RunService (copy)
    local Sigils = p85:FindFirstChild("Sigils");

    if not Sigils then
        return;
    end;

    local v87 = p85:GetAttribute("Sigils") or "";
    local v88 = false;

    for i = 1, 6 do
        local v89 = Sigils:FindFirstChild("Sigil" .. i);
        local v90;

        if v89 then
            local v91 = v87:sub(i, i) == "1";
            local v92 = u77[v89];
            local u93 = setSigil(v89, v91);

            if p86 and (v91 and (not v92 and u93)) then
                local Parent = u93.Parent;

                if not v88 then
                    p84:PlaySound("SaintsmireSigilLight", Parent);
                    v88 = true;
                end;

                local function u95(p94) -- Line: 324
                    -- upvalues: u93 (copy)
                    local math_clamp_ret = math.clamp(p94 / 0.7, 0, 1);
                    u93.Brightness = (1 - math_clamp_ret) ^ 2 * 6 + 1.6;
                    u93.Range = (1 - math_clamp_ret) * 6 + 8;

                    return math_clamp_ret < 1;
                end;

                local u96 = GameSpeed.Clock();
                local u97 = u96;
                local u98 = nil;
                local u99 = nil;
                u98 = RunService.Heartbeat:Connect(function() -- Line: 42
                    -- upvalues: GameSpeed (ref), u95 (copy), u96 (copy), u97 (ref), u98 (ref), u99 (copy)
                    local v100 = GameSpeed.Clock();
                    local v101 = u95(v100 - u96, v100 - u97);
                    u97 = v100;

                    if v101 == false then
                        u98:Disconnect();

                        if u99 then
                            u99();
                        end;
                    end;
                end);
                v90 = i;
            else
                v90 = i;
            end;
        else
            v90 = i;
        end;
    end;
end;

local function shardPart(p102) -- Line: 335
    -- upvalues: Color3_fromRGB_ret (copy), Random_new_ret (copy)
    local WedgePart = Instance.new("WedgePart");
    WedgePart.Anchored = true;
    WedgePart.CanCollide = false;
    WedgePart.CanQuery = false;
    WedgePart.CanTouch = false;
    WedgePart.CastShadow = false;
    WedgePart.Material = Enum.Material.Neon;
    WedgePart.Color = Color3_fromRGB_ret;
    local v103 = Random_new_ret:NextNumber(0.5, 1.6);
    local v104 = v103 * Random_new_ret:NextNumber(0.5, 1.1);
    WedgePart.Size = Vector3.new(0.05, v104, v103);
    WedgePart.Transparency = 0.1;
    WedgePart.Parent = p102;

    return WedgePart;
end;

function v5.SealBreak(u105, u106) -- Line: 351
    -- upvalues: u76 (copy), cueMusic (copy), setSigil (copy), Color3_fromRGB_ret (copy), FX (copy), Random_new_ret (copy), shardPart (copy), hideWard (copy), GameSpeed (copy), RunService (copy)
    if u76[u106] then
        return;
    end;

    local u107 = u106.Parent and u106.Parent.Parent;

    if u107 then
        u107 = u107:FindFirstChild("Ward");
    end;

    if not u107 then
        return;
    end;

    u76[u106] = true;
    task.spawn(cueMusic, "KnellDoor");
    local Sigils = u106:FindFirstChild("Sigils");

    for _, v in ipairs(Sigils and Sigils:GetChildren() or {}) do
        setSigil(v, true);
    end;

    local Seal = u106:FindFirstChild("Seal");
    local Folder = Instance.new("Folder");
    Folder.Name = "SealBreak";
    local Part = Instance.new("Part");
    Part.Name = "SealSound";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(1, 1, 1);
    Part.CFrame = Seal and Seal.CFrame * CFrame.new(0, 0, -1.5) or u106:GetPivot();
    Part.Parent = Folder;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret;
    PointLight.Brightness = 0;
    PointLight.Range = 40;
    PointLight.Shadows = false;
    PointLight.Parent = Part;
    local Position = u106:GetPivot().Position;
    local u108 = {};
    local u109 = 0;
    local u110 = {};
    local u111 = {};

    for _, descendant in ipairs(u107:GetDescendants()) do
        if descendant:IsA("BasePart") then
            table.insert(u108, descendant);
            u109 = u109 + descendant.Size.X;
        elseif descendant:IsA("Beam") then
            table.insert(u110, {
                Beam = descendant,
                Keys = descendant.Transparency.Keypoints
            });
        elseif descendant:IsA("ParticleEmitter") then
            table.insert(u111, descendant);
        end;
    end;

    Folder.Parent = workspace;
    u105:PlayOnBeat(FX.Sounds:FindFirstChild("SaintsmireSealBreak"), Part, 0.3);
    local u112 = {};
    local u113 = false;

    local function u130(p114, p115) -- Line: 396
        -- upvalues: PointLight (copy), u113 (ref), u105 (copy), u111 (copy), Random_new_ret (ref), u109 (ref), u108 (copy), Position (copy), shardPart (ref), Folder (copy), u112 (copy), u110 (copy)
        PointLight.Brightness = p114 < 0.3 and 5 * p114 / 0.3 or math.max(0, 5 * (1 - (p114 - 0.3) / 1));

        if not u113 and p114 >= 0.3 then
            u113 = true;
            u105:CameraShake(0.35, 0.35);

            for _, v in ipairs(u111) do
                v.Enabled = false;
            end;

            for i = 1, 300 do
                local v116 = Random_new_ret:NextNumber(0, u109);
                local v117 = u108[#u108];
                local _ = i;

                for _, v in ipairs(u108) do
                    v116 = v116 - v.Size.X;

                    if v116 <= 0 then
                        v117 = v;
                        break;
                    end;
                end;

                local v118 = 34 * Random_new_ret:NextNumber() ^ 1.8;
                local Position2 = (v117.CFrame * CFrame.new(Random_new_ret:NextNumber(-0.5, 0.5) * v117.Size.X, v118, 0)).Position;
                local v119 = (Position2 - Position) * Vector3.new(1, 0, 1);
                local v120 = v119.Magnitude > 0.1 and v119.Unit or Vector3.new(1, 0, 0);
                local v121 = shardPart(Folder);
                v121.CFrame = CFrame.new(Position2) * CFrame.fromAxisAngle(Random_new_ret:NextUnitVector(), Random_new_ret:NextNumber(0, 3.141592653589793));
                local v122 = {
                    Part = v121,
                    Floor = v117.Position.Y + 0.05
                };
                local v123 = v120 * Random_new_ret:NextNumber(3, 13);
                local v124 = Random_new_ret:NextNumber(-2, 2);
                local v125 = Random_new_ret:NextNumber(1, 9);
                v122.Velocity = v123 + Vector3.new(v124, v125, Random_new_ret:NextNumber(-2, 2));
                v122.Axis = Random_new_ret:NextUnitVector();
                v122.Rate = Random_new_ret:NextNumber(4, 14);
                table.insert(u112, v122);
            end;
        end;

        if u113 then
            local v126 = p114 - 0.3;
            local math_clamp_ret = math.clamp(v126 / 0.35, 0, 1);

            for _, v in ipairs(u110) do
                local v127 = {};

                for _, v2 in ipairs(v.Keys) do
                    table.insert(v127, NumberSequenceKeypoint.new(v2.Time, v2.Value + (1 - v2.Value) * math_clamp_ret));
                end;

                v.Beam.Transparency = NumberSequence.new(v127);
            end;

            for _, v in ipairs(u108) do
                v.LocalTransparencyModifier = math_clamp_ret;
            end;

            local math_clamp_ret2 = math.clamp((v126 - 0.9) / 0.6, 0, 1);

            for _, v in ipairs(u112) do
                local v128 = v.Velocity + Vector3.new(0, -38 * p115, 0);
                local CFrame2 = v.Part.CFrame;
                local v129 = CFrame2.Position + v128 * p115;

                if v129.Y < v.Floor then
                    v129 = Vector3.new(v129.X, v.Floor, v129.Z);
                    v128 = Vector3.new(v128.X * 0.4, 0, v128.Z * 0.4);
                    v.Rate = v.Rate * 0.6;
                end;

                v.Velocity = v128;
                v.Part.CFrame = CFrame.new(v129) * CFrame.fromAxisAngle(v.Axis, v.Rate * p115) * CFrame2.Rotation;
                v.Part.Transparency = math_clamp_ret2 * 0.9 + 0.1;
            end;

            if v126 >= 1.8 then
                return false;
            end;
        end;

        return true;
    end;

    local function u131() -- Line: 461
        -- upvalues: Folder (copy), u110 (copy), hideWard (ref), u107 (copy), u76 (ref), u106 (copy)
        Folder:Destroy();

        for _, v in ipairs(u110) do
            v.Beam.Transparency = NumberSequence.new(v.Keys);
        end;

        hideWard(u107);
        u76[u106] = nil;
    end;

    local u132 = GameSpeed.Clock();
    local u133 = u132;
    local u134 = nil;
    u134 = RunService.Heartbeat:Connect(function() -- Line: 42
        -- upvalues: GameSpeed (ref), u130 (copy), u132 (copy), u133 (ref), u134 (ref), u131 (copy)
        local v135 = GameSpeed.Clock();
        local v136 = u130(v135 - u132, v135 - u133);
        u133 = v135;

        if v136 == false then
            u134:Disconnect();

            if u131 then
                u131();
            end;
        end;
    end);
end;

function v5.SealState(u137, u138) -- Line: 471
    -- upvalues: hideWard (copy)
    if u138:GetAttribute("Seal") ~= "Broken" then
        return;
    end;

    local Attribute = u138:GetAttribute("SealBreakAt");
    local ServerTimeNow = workspace:GetServerTimeNow();

    if typeof(Attribute) == "number" and ServerTimeNow - Attribute <= 4 then
        task.delay(math.max(0, Attribute - ServerTimeNow), function() -- Line: 480
            -- upvalues: u138 (copy), u137 (copy)
            if u138.Parent then
                u137:SealBreak(u138);
            end;
        end);

        return;
    end;

    local v139 = u138.Parent and u138.Parent.Parent;

    if v139 then
        v139 = v139:FindFirstChild("Ward");
    end;

    if v139 then
        hideWard(v139);
    end;
end;

function v5.ChapelWatchModel(u140, u141) -- Line: 487
    -- upvalues: applyState (copy), u6 (copy)
    applyState(u141);
    u140:ApplySigils(u141);
    u141:GetAttributeChangedSignal("Sigils"):Connect(function() -- Line: 490
        -- upvalues: u140 (copy), u141 (copy)
        u140:ApplySigils(u141, true);
    end);
    u140:SealState(u141);
    u141:GetAttributeChangedSignal("Seal"):Connect(function() -- Line: 494
        -- upvalues: u140 (copy), u141 (copy)
        u140:SealState(u141);
    end);
    u141.ChildAdded:Connect(function(p142) -- Line: 497
        -- upvalues: u6 (ref), u141 (copy), applyState (ref)
        if p142:IsA("BasePart") and not u6[u141] then
            applyState(u141);
        end;
    end);
    u141:GetAttributeChangedSignal("WestWall"):Connect(function() -- Line: 502
        -- upvalues: u141 (copy), applyState (ref), u140 (copy)
        if u141:GetAttribute("WestWall") ~= "Broken" then
            applyState(u141);

            return;
        end;

        local Attribute = u141:GetAttribute("BurstAt");
        local ServerTimeNow = workspace:GetServerTimeNow();

        if typeof(Attribute) == "number" and ServerTimeNow - Attribute <= 4 then
            task.delay(math.max(0, Attribute - ServerTimeNow), function() -- Line: 513
                -- upvalues: u141 (ref), u140 (ref)
                if u141.Parent then
                    u140:ChapelBurst(u141);
                end;
            end);

            return;
        end;

        applyState(u141);
    end);
end;

function v5.ChapelWatch(u143) -- Line: 521
    -- upvalues: CollectionService (copy)
    for _, v in ipairs(CollectionService:GetTagged("SaintsmireChapel")) do
        task.spawn(function() -- Line: 523
            -- upvalues: u143 (copy), v (copy)
            u143:ChapelWatchModel(v);
        end);
    end;

    CollectionService:GetInstanceAddedSignal("SaintsmireChapel"):Connect(function(p144) -- Line: 525
        -- upvalues: u143 (copy)
        u143:ChapelWatchModel(p144);
    end);
end;

return v5;