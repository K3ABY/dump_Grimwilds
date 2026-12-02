-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local Color3_fromRGB_ret = Color3.fromRGB(70, 74, 72);
local Color3_fromRGB_ret2 = Color3.fromRGB(58, 52, 66);
local v1 = {
    SkillHooks = {}
};

local function kitFolder(p2) -- Line: 30
    -- upvalues: FX (copy)
    if p2 then
        p2 = p2:GetAttribute("FXKit");
    end;

    return p2 and FX:FindFirstChild(p2) or FX:FindFirstChild("Tendril");
end;

local function kit(p3, p4) -- Line: 35
    -- upvalues: FX (copy)
    if p4 then
        p4 = p4:GetAttribute("FXKit");
    end;

    local v5 = p4 and FX:FindFirstChild(p4) or FX:FindFirstChild("Tendril");

    if v5 then
        v5 = v5:FindFirstChild(p3);
    end;

    return v5;
end;

local function ignoreFolder() -- Line: 40
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function animate(u6, u7, u8) -- Line: 44
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u9 = GameSpeed.Clock();
    local u10 = nil;
    u10 = RunService.Heartbeat:Connect(function() -- Line: 47
        -- upvalues: GameSpeed (ref), u9 (copy), u6 (copy), u7 (copy), u10 (ref), u8 (copy)
        local v11 = (GameSpeed.Clock() - u9) / u6;
        local math_clamp_ret = math.clamp(v11, 0, 1);
        local v12 = u7(math_clamp_ret);

        if math_clamp_ret >= 1 or v12 == false then
            u10:Disconnect();

            if u8 then
                u8();
            end;
        end;
    end);

    return u10;
end;

local function terrainAttachment(p13) -- Line: 60
    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p13;
    Attachment.Parent = workspace.Terrain;

    return Attachment;
end;

local function budGlow(p14) -- Line: 67
    if p14 then
        p14 = p14:FindFirstChild("BudGlow", true);
    end;

    return p14;
end;

local function bodyPart(p15) -- Line: 71
    if p15 then
        p15 = p15:FindFirstChild("Torso") or (p15:FindFirstChild("UpperTorso") or p15:FindFirstChild("HumanoidRootPart"));
    end;

    return p15;
end;

local function arc(p16, p17, p18, p19) -- Line: 75
    return p16:Lerp(p17, p19) + Vector3.new(0, p18 * 4 * p19 * (1 - p19), 0);
end;

function v1.TendrilGround(p20, p21, p22) -- Line: 79
    if p20.HollowGround then
        return p20:HollowGround(p21, p22);
    end;

    return p21 - Vector3.new(0, 3, 0);
end;

function v1.TendrilEntry(p23, p24) -- Line: 86
    -- upvalues: FX (copy)
    p23.Tendrils = p23.Tendrils or {};
    local v25 = p23.Tendrils[p24];

    if v25 then
        return v25;
    end;

    local v26;

    if p24 then
        v26 = p24:FindFirstChild("BudGlow", true);
    else
        v26 = p24;
    end;

    local v27;

    if p24 then
        v27 = p24:GetAttribute("FXKit");
    else
        v27 = p24;
    end;

    local v28 = v27 and FX:FindFirstChild(v27) or FX:FindFirstChild("Tendril");

    if v28 then
        v28 = v28:FindFirstChild("BudSpores");
    end;

    local v29;

    if p24 then
        v29 = p24:GetAttribute("FXKit");
    else
        v29 = p24;
    end;

    local v30 = v29 and FX:FindFirstChild(v29) or FX:FindFirstChild("Tendril");

    if v30 then
        v30 = v30:FindFirstChild("BudLight");
    end;

    if not (v26 and (v28 and v30)) then
        return nil;
    end;

    local v31 = v30:Clone();
    v31.Parent = v26.Parent;
    local v32 = v28:Clone();
    v32.Parent = v26;
    local v33 = {
        Growth = 0,
        Model = p24,
        Glow = v26,
        Light = v31,
        Spores = v32
    };
    p23.Tendrils[p24] = v33;
    p23:TendrilGrowthChanged(v33);

    return v33;
end;

function v1.TendrilGrowthChanged(p34, p35) -- Line: 107
    p35.Growth = p35.Model:GetAttribute("Growth") or 0;

    if not p35.Dead then
        p35.Spores.Rate = 1 + 1.5 * p35.Growth;
    end;
end;

function v1.TendrilPieces(p36, p37, p38) -- Line: 114
    local v39 = {};

    for _, descendant in ipairs(p37:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Name == "Growth" .. p38 or descendant.Name:find("^Growth" .. p38 .. "_")) then
            table.insert(v39, descendant);
        end;
    end;

    return v39;
end;

function v1.TendrilFling(p40, p41, p42, p43, p44, u45) -- Line: 124
    -- upvalues: GameSpeed (copy), RunService (copy)
    local v46 = p40:TendrilPieces(p41, p42);
    local v47 = nil;

    for _, v in ipairs(v46) do
        if v.Name == "Growth" .. p42 then
            v47 = v;
        end;
    end;

    local v48 = v47 or v46[1];
    local HumanoidRootPart = p41:FindFirstChild("HumanoidRootPart");

    if not (v48 and HumanoidRootPart) then
        return;
    end;

    local CFrame2 = v48.CFrame;
    local u49 = {};

    for _, v in ipairs(v46) do
        local v50 = v:Clone();

        for _, child in ipairs(v50:GetChildren()) do
            if not (child:IsA("DataModelMesh") or child:IsA("SurfaceAppearance")) then
                child:Destroy();
            end;
        end;

        v50.Anchored = true;
        v50.CanCollide = false;
        v50.CanQuery = false;
        v50.CanTouch = false;
        v50.CastShadow = false;
        v50.Transparency = 0;
        v50.LocalTransparencyModifier = 0;
        v50.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
        local v51 = {
            Part = v50,
            Offset = CFrame2:ToObjectSpace(v.CFrame)
        };
        table.insert(u49, v51);
    end;

    local v52 = -(HumanoidRootPart.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit;
    local u53 = (v52 + v52:Cross(Vector3.new(0, 1, 0)) * (math.random() - 0.5) * 1.2).Unit * p43 + Vector3.new(0, p44, 0);
    local v54 = math.random() - 0.5;
    local v55 = math.random() - 0.5;
    local v56 = math.random() - 0.5;
    local Unit = Vector3.new(v54, v55, v56).Unit;
    local u57 = p40:TendrilGround(CFrame2.Position, { p41 }).Y + 0.3;
    local u58 = nil;

    local function u64(p59) -- Line: 163
        -- upvalues: CFrame2 (copy), u53 (copy), u45 (copy), u57 (copy), u58 (ref), Unit (copy), u49 (copy)
        local v60 = p59 * 1.4;
        local v61 = CFrame2.Position + u53 * v60 + Vector3.new(0, -34 * v60 * v60, 0);
        local v62 = u45 * v60;

        if v61.Y < u57 then
            u58 = u58 or {
                Pos = Vector3.new(v61.X, u57, v61.Z),
                Turn = v62
            };
        end;

        local v63;

        if u58 then
            v63 = CFrame.new(u58.Pos) * CFrame.fromAxisAngle(Unit, u58.Turn) * CFrame2.Rotation;
        else
            v63 = CFrame.new(v61) * CFrame.fromAxisAngle(Unit, v62) * CFrame2.Rotation;
        end;

        local math_clamp_ret = math.clamp((p59 - 0.62) / 0.38, 0, 1);

        for _, v in ipairs(u49) do
            v.Part.CFrame = v63 * v.Offset;
            v.Part.Transparency = math_clamp_ret;
        end;
    end;

    local function u65() -- Line: 181
        -- upvalues: u49 (copy)
        for _, v in ipairs(u49) do
            v.Part:Destroy();
        end;
    end;

    local u66 = GameSpeed.Clock();
    local u67 = nil;
    local u68 = 1.4;
    u67 = RunService.Heartbeat:Connect(function() -- Line: 47
        -- upvalues: GameSpeed (ref), u66 (copy), u68 (copy), u64 (copy), u67 (ref), u65 (copy)
        local v69 = (GameSpeed.Clock() - u66) / u68;
        local math_clamp_ret = math.clamp(v69, 0, 1);
        local v70 = u64(math_clamp_ret);

        if math_clamp_ret >= 1 or v70 == false then
            u67:Disconnect();

            if u65 then
                u65();
            end;
        end;
    end);
end;

function v1.TendrilLightOverride(p71, p72, u73, u74, u75) -- Line: 188
    -- upvalues: GameSpeed (copy), RunService (copy)
    local u76 = p71:TendrilEntry(p72);

    if not u76 then
        return;
    end;

    u76.Token = (u76.Token or 0) + 1;
    local Token = u76.Token;
    u76.Override = true;

    local function u80(p77) -- Line: 196
        -- upvalues: u76 (copy), Token (copy), u74 (copy)
        if u76.Token ~= Token then
            return false;
        end;

        local v78, v79 = u74(p77);
        u76.Light.Brightness = v78;
        u76.Light.Range = v79 or 6;
    end;

    local function u81() -- Line: 203
        -- upvalues: u76 (copy), Token (copy), u75 (copy)
        if u76.Token == Token then
            u76.Override = nil;

            if u75 then
                u75(u76);
            end;
        end;
    end;

    local u82 = GameSpeed.Clock();
    local u83 = nil;
    u83 = RunService.Heartbeat:Connect(function() -- Line: 47
        -- upvalues: GameSpeed (ref), u82 (copy), u73 (copy), u80 (copy), u83 (ref), u81 (copy)
        local v84 = (GameSpeed.Clock() - u82) / u73;
        local math_clamp_ret = math.clamp(v84, 0, 1);
        local v85 = u80(math_clamp_ret);

        if math_clamp_ret >= 1 or v85 == false then
            u83:Disconnect();

            if u81 then
                u81();
            end;
        end;
    end);
end;

function v1.TendrilThorns(u86, u87, u88) -- Line: 213
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local v89;

    if u87 then
        v89 = u87:FindFirstChild("BudGlow", true);
    else
        v89 = u87;
    end;

    if u88 then
        u88 = u88:FindFirstChild("Torso") or (u88:FindFirstChild("UpperTorso") or u88:FindFirstChild("HumanoidRootPart"));
    end;

    local v90;

    if u87 then
        v90 = u87:GetAttribute("FXKit");
    else
        v90 = u87;
    end;

    local u91 = v90 and FX:FindFirstChild(v90) or FX:FindFirstChild("Tendril");

    if u91 then
        u91 = u91:FindFirstChild("ThornBolt");
    end;

    if not (v89 and (u88 and u91)) then
        return;
    end;

    local WorldPosition = v89.WorldPosition;
    local HumanoidRootPart = u87:FindFirstChild("HumanoidRootPart");
    local u92 = HumanoidRootPart and HumanoidRootPart.CFrame.RightVector or Vector3.new(1, 0, 0);

    for i = 1, 7 do
        GameSpeed.Delay((i - 1) * 0.006, function() -- Line: 224
            -- upvalues: WorldPosition (copy), u92 (copy), u88 (copy), u91 (copy), i (copy), GameSpeed (ref), RunService (ref)
            local v93 = WorldPosition + u92 * (math.random() - 0.5) * 0.8;
            local v94 = (math.random() - 0.5) * 0.8;
            local u95 = v93 + Vector3.new(0, v94, 0);
            local CFrame2 = u88.CFrame;
            local v96 = (math.random() - 0.5) * 1.3;
            local v97 = (math.random() - 0.5) * 1.6;
            local u98 = CFrame2 * Vector3.new(v96, v97, 0);
            local u99 = 1.2 + math.random() * 1.2;
            local Attachment = Instance.new("Attachment");
            Attachment.WorldPosition = u95;
            Attachment.Parent = workspace.Terrain;
            local Attachment2 = Instance.new("Attachment");
            Attachment2.WorldPosition = u95;
            Attachment2.Parent = workspace.Terrain;
            local u100 = u91:Clone();
            u100.Attachment0 = Attachment2;
            u100.Attachment1 = Attachment;
            u100.Parent = workspace.Terrain;
            local u101 = 0.22 - (i - 1) * 0.006;

            local function u106(p102) -- Line: 235
                -- upvalues: u95 (copy), u98 (copy), u99 (copy), Attachment2 (copy), Attachment (copy)
                local v103 = p102 ^ 0.85;
                local v104 = u95:Lerp(u98, v103) + Vector3.new(0, u99 * 4 * v103 * (1 - v103), 0);
                local math_max_ret = math.max(0, v103 - 0.06);
                local v105 = v104 - (u95:Lerp(u98, math_max_ret) + Vector3.new(0, u99 * 4 * math_max_ret * (1 - math_max_ret), 0));

                if v105.Magnitude < 0.001 then
                    v105 = u98 - u95;
                end;

                Attachment2.WorldPosition = v104;
                Attachment.WorldPosition = v104 - v105.Unit * 2.4 * math.min(1, v103 * 4 + 0.15);
            end;

            local function u107() -- Line: 245
                -- upvalues: u100 (copy), Attachment2 (copy), Attachment (copy)
                u100:Destroy();
                Attachment2:Destroy();
                Attachment:Destroy();
            end;

            local u108 = GameSpeed.Clock();
            local u109 = nil;
            u109 = RunService.Heartbeat:Connect(function() -- Line: 47
                -- upvalues: GameSpeed (ref), u108 (copy), u101 (copy), u106 (copy), u109 (ref), u107 (copy)
                local v110 = (GameSpeed.Clock() - u108) / u101;
                local math_clamp_ret = math.clamp(v110, 0, 1);
                local v111 = u106(math_clamp_ret);

                if math_clamp_ret >= 1 or v111 == false then
                    u109:Disconnect();

                    if u107 then
                        u107();
                    end;
                end;
            end);
        end);
        local _ = i;
    end;

    GameSpeed.Delay(0.22, function() -- Line: 252
        -- upvalues: u86 (copy), u88 (copy), WorldPosition (copy), u87 (copy)
        u86:TendrilStuck(u88, WorldPosition, u87);
    end);
end;

function v1.TendrilStuck(p112, p113, p114, p115) -- Line: 257
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    if p115 then
        p115 = p115:GetAttribute("FXKit");
    end;

    local v116 = p115 and FX:FindFirstChild(p115) or FX:FindFirstChild("Tendril");

    if v116 then
        v116 = v116:FindFirstChild("ThornStuck");
    end;

    if not (v116 and p113.Parent) then
        return;
    end;

    local u117 = {};

    for i = 1, 3 do
        local v118 = p113.CFrame * Vector3.new(i * 0.28 + -0.5, 0.6 - i * 0.45, 0);
        local Unit = (v118 - p114).Unit;
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = v118 + Unit * 0.15;
        Attachment.Parent = p113;
        local Attachment2 = Instance.new("Attachment");
        Attachment2.WorldPosition = v118 - Unit * 0.75;
        Attachment2.Parent = p113;
        local v119 = v116:Clone();
        v119.Attachment0 = Attachment;
        v119.Attachment1 = Attachment2;
        v119.Parent = p113;
        table.insert(u117, {
            Beam = v119,
            A = Attachment,
            B = Attachment2
        });
        local _ = i;
    end;

    GameSpeed.Delay(0.43, function() -- Line: 278
        -- upvalues: u117 (copy), GameSpeed (ref), RunService (ref)
        local function u121(p120) -- Line: 279
            -- upvalues: u117 (ref)
            for _, v in ipairs(u117) do
                v.Beam.Transparency = NumberSequence.new(p120);
            end;
        end;

        local function u122() -- Line: 283
            -- upvalues: u117 (ref)
            for _, v in ipairs(u117) do
                v.Beam:Destroy();
                v.A:Destroy();
                v.B:Destroy();
            end;
        end;

        local u123 = GameSpeed.Clock();
        local u124 = nil;
        local u125 = 0.3;
        u124 = RunService.Heartbeat:Connect(function() -- Line: 47
            -- upvalues: GameSpeed (ref), u123 (copy), u125 (copy), u121 (copy), u124 (ref), u122 (copy)
            local v126 = (GameSpeed.Clock() - u123) / u125;
            local math_clamp_ret = math.clamp(v126, 0, 1);
            local v127 = u121(math_clamp_ret);

            if math_clamp_ret >= 1 or v127 == false then
                u124:Disconnect();

                if u122 then
                    u122();
                end;
            end;
        end);
    end);
end;

function v1.TendrilTrail(p128, p129, p130, u131) -- Line: 293
    -- upvalues: FX (copy), GameSpeed (copy)
    local v132;

    if p129 then
        v132 = p129:FindFirstChild("BudGlow", true);
    else
        v132 = p129;
    end;

    if p129 then
        p129 = p129:GetAttribute("FXKit");
    end;

    local v133 = p129 and FX:FindFirstChild(p129) or FX:FindFirstChild("Tendril");

    if v133 then
        v133 = v133:FindFirstChild("BudTrail");
    end;

    if not (v132 and v133) then
        return;
    end;

    local Parent = v132.Parent;
    local Attachment = Instance.new("Attachment");
    Attachment.Position = v132.Position + Vector3.new(0, 0.35, 0);
    Attachment.Parent = Parent;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = v132.Position - Vector3.new(0, 0.35, 0);
    Attachment2.Parent = Parent;
    local u134 = v133:Clone();
    u134.Attachment0 = Attachment;
    u134.Attachment1 = Attachment2;
    u134.Parent = Parent;
    GameSpeed.Delay(p130, function() -- Line: 310
        -- upvalues: u134 (copy), GameSpeed (ref), u131 (copy), Attachment (copy), Attachment2 (copy)
        u134.Enabled = true;
        GameSpeed.Delay(u131, function() -- Line: 312
            -- upvalues: u134 (ref), GameSpeed (ref), Attachment (ref), Attachment2 (ref)
            u134.Enabled = false;
            GameSpeed.Delay(0.5, function() -- Line: 314
                -- upvalues: u134 (ref), Attachment (ref), Attachment2 (ref)
                u134:Destroy();
                Attachment:Destroy();
                Attachment2:Destroy();
            end);
        end);
    end);
end;

function v1.TendrilFurrow(p135, p136, p137) -- Line: 323
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local v138;

    if p136 then
        v138 = p136:FindFirstChild("BudGlow", true);
    else
        v138 = p136;
    end;

    local v139;

    if p137 then
        v139 = p137:FindFirstChild("HumanoidRootPart");
    else
        v139 = p137;
    end;

    local v140;

    if p136 then
        v140 = p136:GetAttribute("FXKit");
    else
        v140 = p136;
    end;

    local v141 = v140 and FX:FindFirstChild(v140) or FX:FindFirstChild("Tendril");

    if v141 then
        v141 = v141:FindFirstChild("SoilFurrow");
    end;

    if not (v138 and (v139 and v141)) then
        return;
    end;

    local u142 = p135:TendrilGround(v138.WorldPosition + Vector3.new(0, 1, 0), { p136 }) + Vector3.new(0, 0.08, 0);
    local u143 = p135:TendrilGround(v139.Position, { p137 }) + Vector3.new(0, 0.08, 0);
    local Vector3_new_ret = Vector3.new(u143.X - u142.X, 0, u143.Z - u142.Z);

    if Vector3_new_ret.Magnitude < 0.5 then
        return;
    end;

    local u144 = Vector3_new_ret.Unit:Cross(Vector3.new(0, 1, 0));
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldCFrame = CFrame.fromMatrix(u142, u144, Vector3.new(0, 1, 0));
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Parent = workspace.Terrain;
    Attachment2.WorldCFrame = CFrame.fromMatrix(u142, u144, Vector3.new(0, 1, 0));
    local u145 = v141:Clone();
    u145.Attachment0 = Attachment;
    u145.Attachment1 = Attachment2;
    u145.Parent = workspace.Terrain;
    local Attachment3 = Instance.new("Attachment");
    Attachment3.WorldCFrame = CFrame.fromMatrix(u142, u144, Vector3.new(0, 1, 0));
    Attachment3.Parent = workspace.Terrain;
    local u146 = {};

    for _, v in ipairs({ "FurrowPuff", "FurrowClods" }) do
        local v147;

        if p136 then
            v147 = p136:GetAttribute("FXKit");
        else
            v147 = p136;
        end;

        local v148 = v147 and FX:FindFirstChild(v147) or FX:FindFirstChild("Tendril");

        if v148 then
            v148 = v148:FindFirstChild(v);
        end;

        if v148 then
            local v149 = v148:Clone();
            v149.Enabled = true;
            v149.Parent = Attachment3;
            table.insert(u146, v149);
        end;
    end;

    local function u152(p150) -- Line: 361
        -- upvalues: u142 (copy), u143 (copy), Attachment2 (copy), u144 (copy), Attachment3 (copy)
        local v151 = u142:Lerp(u143, 1 - (1 - p150) ^ 2);
        Attachment2.WorldCFrame = CFrame.fromMatrix(v151, u144, Vector3.new(0, 1, 0));
        Attachment3.WorldCFrame = CFrame.fromMatrix(v151, u144, Vector3.new(0, 1, 0));
    end;

    local function u161() -- Line: 366
        -- upvalues: u146 (copy), Attachment3 (copy), GameSpeed (ref), u145 (copy), Attachment (copy), Attachment2 (copy), RunService (ref)
        for _, v in ipairs(u146) do
            v.Enabled = false;
        end;

        game.Debris:AddItem(Attachment3, GameSpeed.Time(1.2));
        GameSpeed.Delay(0.45, function() -- Line: 371
            -- upvalues: u145 (ref), Attachment (ref), Attachment2 (ref), GameSpeed (ref), RunService (ref)
            local function u154(p153) -- Line: 372
                -- upvalues: u145 (ref)
                u145.Transparency = NumberSequence.new(p153);
            end;

            local function u155() -- Line: 374
                -- upvalues: u145 (ref), Attachment (ref), Attachment2 (ref)
                u145:Destroy();
                Attachment:Destroy();
                Attachment2:Destroy();
            end;

            local u156 = GameSpeed.Clock();
            local u157 = nil;
            local u158 = 0.6;
            u157 = RunService.Heartbeat:Connect(function() -- Line: 47
                -- upvalues: GameSpeed (ref), u156 (copy), u158 (copy), u154 (copy), u157 (ref), u155 (copy)
                local v159 = (GameSpeed.Clock() - u156) / u158;
                local math_clamp_ret = math.clamp(v159, 0, 1);
                local v160 = u154(math_clamp_ret);

                if math_clamp_ret >= 1 or v160 == false then
                    u157:Disconnect();

                    if u155 then
                        u155();
                    end;
                end;
            end);
        end);
    end;

    local u162 = GameSpeed.Clock();
    local u163 = nil;
    local u164 = 0.3699999999999999;
    u163 = RunService.Heartbeat:Connect(function() -- Line: 47
        -- upvalues: GameSpeed (ref), u162 (copy), u164 (copy), u152 (copy), u163 (ref), u161 (copy)
        local v165 = (GameSpeed.Clock() - u162) / u164;
        local math_clamp_ret = math.clamp(v165, 0, 1);
        local v166 = u152(math_clamp_ret);

        if math_clamp_ret >= 1 or v166 == false then
            u163:Disconnect();

            if u161 then
                u161();
            end;
        end;
    end);
end;

function v1.TendrilRoots(p167, p168, p169) -- Line: 383
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local v170;

    if p168 then
        v170 = p168:FindFirstChild("HumanoidRootPart");
    else
        v170 = p168;
    end;

    if not v170 then
        return;
    end;

    local v171 = p167:TendrilGround(v170.Position, { p168 });
    local v172 = workspace.CurrentCamera.CFrame.LookVector * Vector3.new(1, 0, 1);
    local CFrame_lookAt_ret = CFrame.lookAt(v171, v171 + (v172.Magnitude < 0.01 and Vector3.new(0, 0, -1) or v172).Unit);
    local u173 = {};

    for _, v in ipairs({ "BlightDirt", "BlightRootBark", "BlightRootVein" }) do
        local v174;

        if p169 then
            v174 = p169:GetAttribute("FXKit");
        else
            v174 = p169;
        end;

        local v175 = v174 and FX:FindFirstChild(v174) or FX:FindFirstChild("Tendril");

        if v175 then
            v175 = v175:FindFirstChild(v);
        end;

        if v175 then
            local v176 = v175:Clone();
            v176.Anchored = true;
            v176.CanCollide = false;
            v176.CanQuery = false;
            v176.CanTouch = false;
            v176.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
            local v177 = {
                Part = v176,
                Offset = v176:GetAttribute("Offset") or Vector3.new(0, 0, 0),
                Sinks = v ~= "BlightDirt",
                Size = v176.Size
            };
            table.insert(u173, v177);
        end;
    end;

    local function place(p178, p179, p180) -- Line: 408
        -- upvalues: u173 (copy), CFrame_lookAt_ret (copy)
        for _, v in ipairs(u173) do
            local v181 = v.Sinks and 4.4 * (1 - p178) + 4.4 * p179 or 0.6 * p179;
            local v182 = v.Sinks and (1 - 0.12 * p180 or 1) or 1;
            v.Part.Size = v.Size * Vector3.new(v182, 1, v182);
            v.Part.CFrame = CFrame_lookAt_ret * CFrame.new(v.Offset * Vector3.new(v182, 1, v182) - Vector3.new(0, v181, 0));
        end;
    end;

    place(0, 0, 0);

    local function u184(p183) -- Line: 417
        -- upvalues: place (copy)
        place(1 - (1 - p183) ^ 3, 0, 0);
    end;

    local function u201() -- Line: 419
        -- upvalues: place (copy), u173 (copy), GameSpeed (ref), RunService (ref)
        local function u186(p185) -- Line: 420
            -- upvalues: place (ref)
            place(1, 0, (math.sin(3.141592653589793 * p185)));
        end;

        local function u195() -- Line: 422
            -- upvalues: place (ref), u173 (ref), GameSpeed (ref), RunService (ref)
            local function u188(p187) -- Line: 423
                -- upvalues: place (ref)
                place(1, p187 * p187, 0);
            end;

            local function u189() -- Line: 425
                -- upvalues: u173 (ref)
                for _, v in ipairs(u173) do
                    v.Part:Destroy();
                end;
            end;

            local u190 = GameSpeed.Clock();
            local u191 = nil;
            local u192 = 0.35;
            u191 = RunService.Heartbeat:Connect(function() -- Line: 47
                -- upvalues: GameSpeed (ref), u190 (copy), u192 (copy), u188 (copy), u191 (ref), u189 (copy)
                local v193 = (GameSpeed.Clock() - u190) / u192;
                local math_clamp_ret = math.clamp(v193, 0, 1);
                local v194 = u188(math_clamp_ret);

                if math_clamp_ret >= 1 or v194 == false then
                    u191:Disconnect();

                    if u189 then
                        u189();
                    end;
                end;
            end);
        end;

        local u196 = GameSpeed.Clock();
        local u197 = nil;
        local u198 = 0.33;
        u197 = RunService.Heartbeat:Connect(function() -- Line: 47
            -- upvalues: GameSpeed (ref), u196 (copy), u198 (copy), u186 (copy), u197 (ref), u195 (copy)
            local v199 = (GameSpeed.Clock() - u196) / u198;
            local math_clamp_ret = math.clamp(v199, 0, 1);
            local v200 = u186(math_clamp_ret);

            if math_clamp_ret >= 1 or v200 == false then
                u197:Disconnect();

                if u195 then
                    u195();
                end;
            end;
        end);
    end;

    local u202 = GameSpeed.Clock();
    local u203 = nil;
    local u204 = 0.12;
    u203 = RunService.Heartbeat:Connect(function() -- Line: 47
        -- upvalues: GameSpeed (ref), u202 (copy), u204 (copy), u184 (copy), u203 (ref), u201 (copy)
        local v205 = (GameSpeed.Clock() - u202) / u204;
        local math_clamp_ret = math.clamp(v205, 0, 1);
        local v206 = u184(math_clamp_ret);

        if math_clamp_ret >= 1 or v206 == false then
            u203:Disconnect();

            if u201 then
                u201();
            end;
        end;
    end);
end;

function v1.TendrilSporeStream(p207, p208, p209) -- Line: 434
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local v210;

    if p208 then
        v210 = p208:FindFirstChild("BudGlow", true);
    else
        v210 = p208;
    end;

    if p209 then
        p209 = p209:FindFirstChild("Torso") or (p209:FindFirstChild("UpperTorso") or p209:FindFirstChild("HumanoidRootPart"));
    end;

    if p208 then
        p208 = p208:GetAttribute("FXKit");
    end;

    local v211 = p208 and FX:FindFirstChild(p208) or FX:FindFirstChild("Tendril");

    if v211 then
        v211 = v211:FindFirstChild("SporeStream");
    end;

    if not (v210 and (p209 and v211)) then
        return;
    end;

    local WorldPosition = v210.WorldPosition;

    for i = 1, 3 do
        local v212 = (math.random() - 0.5) * 1.2;
        local v213 = (math.random() - 0.5) * 0.8;
        local v214 = (math.random() - 0.5) * 1.2;
        local u215 = WorldPosition + Vector3.new(v212, v213, v214);
        local CFrame2 = p209.CFrame;
        local v216 = (math.random() - 0.5) * 1.2;
        local v217 = (math.random() - 0.5) * 1.6;
        local u218 = CFrame2 * Vector3.new(v216, v217, 0);
        local u219 = 3 + math.random() * 1.5;
        local Attachment = Instance.new("Attachment");
        Attachment.WorldPosition = u215;
        Attachment.Parent = workspace.Terrain;
        local u220 = v211:Clone();
        u220.Enabled = true;
        u220.Parent = Attachment;
        GameSpeed.Delay((i - 1) * 0.025, function() -- Line: 450
            -- upvalues: i (copy), Attachment (copy), u215 (copy), u218 (copy), u219 (copy), u220 (copy), GameSpeed (ref), RunService (ref)
            local u221 = 0.32 - (i - 1) * 0.025;

            local function u224(p222) -- Line: 451
                -- upvalues: Attachment (ref), u215 (ref), u218 (ref), u219 (ref)
                local v223 = 1 - (1 - p222) ^ 1.6;
                Attachment.WorldPosition = u215:Lerp(u218, v223) + Vector3.new(0, u219 * 4 * v223 * (1 - v223), 0);
            end;

            local function u225() -- Line: 454
                -- upvalues: u220 (ref), Attachment (ref), GameSpeed (ref)
                u220.Enabled = false;
                game.Debris:AddItem(Attachment, GameSpeed.Time(0.6));
            end;

            local u226 = GameSpeed.Clock();
            local u227 = nil;
            u227 = RunService.Heartbeat:Connect(function() -- Line: 47
                -- upvalues: GameSpeed (ref), u226 (copy), u221 (copy), u224 (copy), u227 (ref), u225 (copy)
                local v228 = (GameSpeed.Clock() - u226) / u221;
                local math_clamp_ret = math.clamp(v228, 0, 1);
                local v229 = u224(math_clamp_ret);

                if math_clamp_ret >= 1 or v229 == false then
                    u227:Disconnect();

                    if u225 then
                        u225();
                    end;
                end;
            end);
        end);
        local _ = i;
    end;
end;

function v1.TendrilDeathFade(p230, u231) -- Line: 462
    -- upvalues: GameSpeed (copy), FX (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), TweenService (copy)
    local u232 = p230:TendrilEntry(u231);

    if u232 then
        u232.Dead = true;
        GameSpeed.Delay(0.4, function() -- Line: 466
            -- upvalues: u232 (copy)
            u232.Spores.Rate = 0;
        end);
        local Brightness = u232.Light.Brightness;
        p230:TendrilLightOverride(u231, 1.75, function(p233) -- Line: 470
            -- upvalues: Brightness (copy)
            local v234 = p233 * 1.75;

            if v234 < 0.4 then
                return Brightness, 6;
            end;

            if v234 >= 1.4 then
                return Brightness * 0.5 * (1 - (v234 - 1.4) / 0.35), 6;
            end;

            local v235 = (v234 - 0.4) / 1;

            return math.random() > 0.3 + v235 * 0.4 and Brightness * (1 - 0.5 * v235) or Brightness * 0.15, 6;
        end, function(p236) -- Line: 480
            p236.Light.Brightness = 0;
        end);
    end;

    local v237;

    if u231 then
        v237 = u231:GetAttribute("FXKit");
    else
        v237 = u231;
    end;

    local u238 = v237 and FX:FindFirstChild(v237) or FX:FindFirstChild("Tendril");

    if u238 then
        u238 = u238:GetAttribute("DeadColor");
    end;

    GameSpeed.Delay(1.4, function() -- Line: 486
        -- upvalues: GameSpeed (ref), u231 (copy), u238 (copy), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), TweenService (ref)
        local v239 = GameSpeed.TweenInfo(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

        for _, descendant in ipairs(u231:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.Material == Enum.Material.Neon then
                TweenService:Create(descendant, v239, {
                    Color = u238 or (descendant.Name:find("Gland") and Color3_fromRGB_ret or Color3_fromRGB_ret2)
                }):Play();
                GameSpeed.Delay(0.4, function() -- Line: 492
                    -- upvalues: descendant (copy)
                    if descendant.Parent then
                        descendant.Material = Enum.Material.SmoothPlastic;
                    end;
                end);
            end;
        end;
    end);
end;

function v1.TendrilWatchEnemy(u240, u241) -- Line: 502
    if not u241:IsA("Model") then
        return;
    end;

    task.defer(function() -- Line: 506
        -- upvalues: u241 (copy), u240 (copy)
        local v242 = u241:FindFirstChild("BudGlow", true) or u241:WaitForChild("Bud", 5) and u241:FindFirstChild("BudGlow", true);

        if not v242 then
            return;
        end;

        local u243 = u240:TendrilEntry(u241);

        if not u243 then
            return;
        end;

        u241:GetAttributeChangedSignal("Growth"):Connect(function() -- Line: 518
            -- upvalues: u240 (ref), u243 (copy)
            u240:TendrilGrowthChanged(u243);
        end);
    end);
end;

function v1.TendrilWatch(u244) -- Line: 524
    -- upvalues: RunService (copy)
    task.spawn(function() -- Line: 525
        -- upvalues: u244 (copy)
        local Enemies = workspace:WaitForChild("Enemies");
        Enemies.ChildAdded:Connect(function(p245) -- Line: 527
            -- upvalues: u244 (ref)
            if p245.Name == "Blightroot Tendril" or p245:GetAttribute("Growth") ~= nil then
                u244:TendrilWatchEnemy(p245);
            end;
        end);

        for _, child in ipairs(Enemies:GetChildren()) do
            if child.Name == "Blightroot Tendril" or child:GetAttribute("Growth") ~= nil then
                u244:TendrilWatchEnemy(child);
            end;
        end;
    end);
    RunService.Heartbeat:Connect(function() -- Line: 538
        -- upvalues: u244 (copy)
        if not u244.Tendrils then
            return;
        end;

        local os_clock_ret = os.clock();

        for i, v in pairs(u244.Tendrils) do
            if i.Parent then
                if not (v.Override or v.Dead) then
                    v.Light.Brightness = (0.25 + 0.2 * v.Growth) * (math.sin(os_clock_ret * 2.6) * 0.08 + 0.92);
                    v.Light.Range = 6 + v.Growth;
                end;
            else
                u244.Tendrils[i] = nil;
            end;
        end;
    end);
end;

function v1.SkillHooks.TendrilLash(u246, u247, u248) -- Line: 554
    -- upvalues: GameSpeed (copy)
    u246:TendrilEntry(u247);
    u246:TendrilTrail(u247, 0.3, 0.42);
    GameSpeed.Delay(0.6, function() -- Line: 557
        -- upvalues: u246 (copy), u247 (copy), u248 (copy)
        u246:TendrilThorns(u247, u248);
    end);
end;

function v1.SkillHooks.TendrilGrasp(u249, u250, u251) -- Line: 562
    -- upvalues: GameSpeed (copy)
    u249:TendrilEntry(u250);
    GameSpeed.Delay(0.5800000000000001, function() -- Line: 564
        -- upvalues: u249 (copy), u250 (copy), u251 (copy)
        u249:TendrilFurrow(u250, u251);
    end);
    GameSpeed.Delay(0.95, function() -- Line: 567
        -- upvalues: u249 (copy), u251 (copy), u250 (copy)
        u249:TendrilRoots(u251, u250);
    end);
end;

function v1.SkillHooks.TendrilBloom(p252, p253, p254, p255) -- Line: 572
    if p255 == "Swell" then
        local v256 = p252:TendrilEntry(p253);

        if v256 then
            v256.BloomGrowth = p253:GetAttribute("Growth");
        end;

        local u257 = v256 and v256.Light.Brightness or 0.8;
        p252:TendrilLightOverride(p253, 1.1, function(p258) -- Line: 579
            -- upvalues: u257 (copy)
            local v259 = p258 * 1.1;
            local v260 = math.sin(v259 * (v259 > 0.6 and 34 or 9)) * 0.15 + 0.85;
            local v261 = p258 * p258;

            return (u257 + (1.6 - u257) * v261) * v260, 6 + 6 * v261;
        end);

        return;
    end;

    if p255 ~= "Burst" then
        if p255 == "Spore" then
            p252:TendrilSporeStream(p253, p254);
        end;

        return;
    end;

    local v262 = p252:TendrilEntry(p253);

    if v262 then
        p252:TendrilLightOverride(p253, 0.45, function(p263) -- Line: 588
            return 1.6 * (1 - p263) + 0.25 * p263, 12 - 6 * p263;
        end);
    end;

    local v264 = v262 and (v262.BloomGrowth or 3) or 3;

    if v262 then
        v262.BloomGrowth = nil;
    end;

    for i = 1, math.clamp(v264, 1, 3) do
        p252:TendrilFling(p253, i, 4 + math.random() * 3, 9 + math.random() * 4, 6 + math.random() * 6);
        local _ = i;
    end;
end;

function v1.SkillHooks.TendrilGrow(p265, p266, p267, p268) -- Line: 604
    -- upvalues: GameSpeed (copy)
    local v269 = tonumber(p268);

    if not v269 then
        return;
    end;

    local u270 = p265:TendrilPieces(p266, v269);

    for _, v in ipairs(u270) do
        v.LocalTransparencyModifier = 1;
    end;

    GameSpeed.Delay(0.4, function() -- Line: 613
        -- upvalues: u270 (copy)
        for _, v in ipairs(u270) do
            if v.Parent then
                v.LocalTransparencyModifier = 0;
            end;
        end;
    end);
end;

function v1.SkillHooks.TendrilPrune(p271, p272, p273, p274) -- Line: 622
    local v275 = tonumber(p274);

    if v275 then
        p271:TendrilFling(p272, v275, 5, 6, 9);
    end;
end;

function v1.SkillHooks.TendrilHurt(p276, p277, p278, p279) -- Line: 629
    if p279 == "Death" then
        p276:TendrilDeathFade(p277);
    end;
end;

for _, v in { "Lash", "Grasp", "Bloom", "Grow", "Prune", "Hurt" } do
    v1.SkillHooks["Sapling" .. v] = v1.SkillHooks["Tendril" .. v];
end;

return v1;