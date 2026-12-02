-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local Debris = game:GetService("Debris");
local TweenService = game:GetService("TweenService");
local LocalPlayer = Players.LocalPlayer;
local FX = game.ReplicatedStorage.Storage.FX;
local u1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(115, 255, 40);
local Color3_fromRGB_ret2 = Color3.fromRGB(200, 255, 150);
local Color3_fromRGB_ret3 = Color3.fromRGB(40, 110, 20);
local Color3_fromRGB_ret4 = Color3.fromRGB(46, 42, 38);
local u2 = { "TurnOrder", "Deck.SkillsCard", "Deck.CommandsCard", "Deck.Hint", "Deck.Back", "Deck.Tile", "Deck.Shade", "Deck.Ornament", "Deck.Panel", "Deck.Vitals.BossBar", "Foes" };
local u3 = nil;
local HexWellHits = require(game.ReplicatedStorage.Classes:WaitForChild("HexWellHits"));

local function now() -- Line: 22
    return workspace:GetServerTimeNow();
end;

local function client() -- Line: 26
    -- upvalues: LocalPlayer (copy)
    return require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
end;

local u4 = nil;

local function ambience() -- Line: 32
    -- upvalues: LocalPlayer (copy)
    local success, result = pcall(require, LocalPlayer.PlayerScripts.Handlers.AmbienceHandler);

    return success and result and result or nil;
end;

local function grabMusic() -- Line: 37
    -- upvalues: LocalPlayer (copy), u4 (ref)
    local success, result = pcall(require, LocalPlayer.PlayerScripts.Handlers.AmbienceHandler);
    local v5 = success and result and result or nil;
    local v6, v7;

    if not v5 then
        if u4 then
            return;
        end;

        v6, v7 = pcall(function() -- Line: 46
            -- upvalues: LocalPlayer (ref)
            return require(LocalPlayer.PlayerScripts.Handlers.ClientHandler):CombatMusic();
        end);

        if v6 and v7 then
            u4 = v7;
        end;

        return;
    end;

    local v8, v9, v10;
    v8, v9, v10 = pairs(v5.ActiveMusic);
    local v11, v12;

    if type(v8) == "function" then
        v11 = v8(v9, v12);
    else
        v11 = next(v8, v12);
    end;

    v12 = v11;

    if u4 then
        return;
    end;

    v6, v7 = pcall(function() -- Line: 46
        -- upvalues: LocalPlayer (ref)
        return require(LocalPlayer.PlayerScripts.Handlers.ClientHandler):CombatMusic();
    end);

    if v6 and v7 then
        u4 = v7;
    end;
end;

local function keepMusic() -- Line: 54
    -- upvalues: LocalPlayer (copy), u4 (ref)
    local success, result = pcall(require, LocalPlayer.PlayerScripts.Handlers.AmbienceHandler);
    local v13 = success and result and result or nil;

    if not (v13 and u4) then
        return;
    end;

    if not v13.ActiveMusic[u4] then
        pcall(v13.SetMusic, v13, u4);

        return;
    end;

    local v14 = v13.Music and v13.Music[u4];
    local success2, result2 = pcall(require, game.ReplicatedStorage.Data.Ambience);
    local v15 = success2 and result2.Music and result2.Music[u4];
    local v16 = v15 and (v15.Sound and v15.Sound.Volume) or 0.5;

    if v14 and (not v14.IsPlaying or v14.Volume < v16 * 0.9) and not (v13.MusicTweens and v13.MusicTweens[u4]) then
        if not v14.IsPlaying then
            v14:Play();
        end;

        pcall(v13.FadeMusic, v13, u4, v16);
    end;
end;

local function phaseMusic() -- Line: 73
    -- upvalues: LocalPlayer (copy), u4 (ref)
    local success, result = pcall(require, LocalPlayer.PlayerScripts.Handlers.AmbienceHandler);
    local v17 = success and result and result or nil;
    local success2, result2 = pcall(function() -- Line: 75
        -- upvalues: LocalPlayer (ref)
        return require(LocalPlayer.PlayerScripts.Handlers.ClientHandler):PhaseMusic();
    end);

    if not (v17 and (success2 and result2)) then
        return false;
    end;

    u4 = result2;

    if not v17.ActiveMusic[result2] then
        pcall(v17.SetMusic, v17, result2);
        local v18 = v17.Music and v17.Music[result2];
        local v19 = v17.MusicTweens and v17.MusicTweens[result2];
        local success3, result3 = pcall(require, game.ReplicatedStorage.Data.Ambience);
        local v20 = success3 and result3.Music and result3.Music[result2];

        if v19 then
            v19:Cancel();
            v17.MusicTweens[result2] = nil;
        end;

        if v18 and v20 then
            v18.Volume = v20.Sound.Volume or 0.5;
        end;
    end;

    return true;
end;

local function endMusic() -- Line: 99
    -- upvalues: LocalPlayer (copy), u4 (ref), TweenService (copy)
    local success, result = pcall(require, LocalPlayer.PlayerScripts.Handlers.AmbienceHandler);
    local v21 = success and result and result or nil;

    if not v21 then
        return;
    end;

    local v22 = {};

    for i in pairs(v21.ActiveMusic) do
        table.insert(v22, i);
    end;

    for _, v in v22 do
        pcall(v21.StopMusic, v21, v);
    end;

    local Audio = workspace:FindFirstChild("Audio");
    local v23 = Audio and u4 and Audio:FindFirstChild(u4);

    if v23 and (v23:IsA("Sound") and v23.IsPlaying) then
        TweenService:Create(v23, TweenInfo.new(1.5), {
            Volume = 0
        }):Play();
    end;
end;

local function ease(p24) -- Line: 116
    local math_clamp_ret = math.clamp(p24, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function dirOf(p25) -- Line: 121
    local math_sin_ret = math.sin(p25);
    local v26 = -math.cos(p25);

    return Vector3.new(math_sin_ret, 0, v26);
end;

local function angleOf(p27) -- Line: 125
    return math.atan2(p27.X, -p27.Z);
end;

local function wrap(p28) -- Line: 129
    return (p28 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
end;

local function toWorld(p29) -- Line: 133
    -- upvalues: u3 (ref)
    return u3.Origin:PointToWorldSpace(p29);
end;

local function floorCf(p30) -- Line: 137
    -- upvalues: toWorld (copy)
    return CFrame.new(toWorld((Vector3.new(p30.X, 0.12, p30.Z))));
end;

local function anchorPart(p31, p32) -- Line: 141
    -- upvalues: Debris (copy)
    local Part = Instance.new("Part");
    Part.Name = "WellFX";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = p31;
    Part.Parent = workspace;
    Debris:AddItem(Part, p32 or 4);

    return Part;
end;

local function emit(p33, p34, p35) -- Line: 156
    -- upvalues: FX (copy), Debris (copy)
    local v36 = FX;

    for i in string.gmatch(p33, "[^%.]+") do
        if v36 then
            v36 = v36:FindFirstChild(i);
        end;
    end;

    if not v36 then
        return;
    end;

    local Part = Instance.new("Part");
    Part.Name = "WellFX";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Transparency = 1;
    Part.Size = Vector3.new(0.2, 0.2, 0.2);
    Part.CFrame = p34;
    Part.Parent = workspace;
    Debris:AddItem(Part, 5);
    local v37 = v36:Clone();

    if v37:IsA("BasePart") then
        for _, child in ipairs(v37:GetChildren()) do
            child.Parent = Part;
        end;

        v37:Destroy();
    else
        v37.Parent = Part;
    end;

    for _, descendant in ipairs(Part:GetDescendants()) do
        if descendant:IsA("ParticleEmitter") then
            local u38;

            if p35 and p35 ~= 1 then
                u38 = descendant;
                local v39 = {};

                for _, v in ipairs(descendant.Size.Keypoints) do
                    table.insert(v39, NumberSequenceKeypoint.new(v.Time, v.Value * p35, v.Envelope * p35));
                end;

                u38.Size = NumberSequence.new(v39);
            else
                u38 = descendant;
            end;

            u38.Enabled = false;
            local u40 = u38:GetAttribute("EmitCount") or 18;
            local Attribute = u38:GetAttribute("EmitDelay");

            if u40 > 0 then
                if Attribute and Attribute > 0 then
                    task.delay(Attribute, function() -- Line: 188
                        -- upvalues: u38 (copy), u40 (copy)
                        if u38.Parent then
                            u38:Emit(u40);
                        end;
                    end);
                else
                    u38:Emit(u40);
                end;
            end;
        end;
    end;
end;

local function sound(p41, p42, p43) -- Line: 201
    -- upvalues: FX (copy), Debris (copy)
    local v44 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild(p41);

    if not v44 then
        return;
    end;

    local v45;

    if typeof(p42) == "Vector3" then
        local CFrame_new_ret = CFrame.new(p42);
        v45 = Instance.new("Part");
        v45.Name = "WellFX";
        v45.Anchored = true;
        v45.CanCollide = false;
        v45.CanQuery = false;
        v45.CanTouch = false;
        v45.Transparency = 1;
        v45.Size = Vector3.new(0.2, 0.2, 0.2);
        v45.CFrame = CFrame_new_ret;
        v45.Parent = workspace;
        Debris:AddItem(v45, 8);
    elseif typeof(p42) == "CFrame" then
        v45 = Instance.new("Part");
        v45.Name = "WellFX";
        v45.Anchored = true;
        v45.CanCollide = false;
        v45.CanQuery = false;
        v45.CanTouch = false;
        v45.Transparency = 1;
        v45.Size = Vector3.new(0.2, 0.2, 0.2);
        v45.CFrame = p42;
        v45.Parent = workspace;
        Debris:AddItem(v45, 8);
    else
        v45 = p42;
    end;

    if typeof(v45) ~= "Instance" then
        v45 = workspace.CurrentCamera;
    end;

    local v46 = v44:Clone();
    local Attribute = v44:GetAttribute("PitchVariance");

    if Attribute then
        v46.PlaybackSpeed = v46.PlaybackSpeed * (1 + (math.random() * 2 - 1) * Attribute);
    end;

    if p43 then
        v46.Volume = v46.Volume * p43;
    end;

    v46.Parent = v45;
    v46:Play();
    local v47 = v46.TimeLength / math.max(v46.PlaybackSpeed, 0.1) + 0.5;
    Debris:AddItem(v46, (math.max(3, v47)));
end;

local function soundAt(u48, p49, u50, u51) -- Line: 228
    -- upvalues: u3 (ref), sound (copy)
    local task_delay = task.delay;
    local v52 = p49 - workspace:GetServerTimeNow();
    task_delay(math.max(0, v52), function() -- Line: 229
        -- upvalues: u3 (ref), sound (ref), u48 (copy), u50 (copy), u51 (copy)
        if u3 then
            sound(u48, u50, u51);
        end;
    end);
end;

local function stopLoop(p53, p54) -- Line: 236
    -- upvalues: TweenService (copy), Debris (copy)
    if not (p53 and p53.Parent) then
        return;
    end;

    TweenService:Create(p53, TweenInfo.new(p54 or 0.35), {
        Volume = 0
    }):Play();
    Debris:AddItem(p53, (p54 or 0.35) + 0.1);
end;

local function loopSound(p55, p56, p57) -- Line: 245
    -- upvalues: FX (copy), u3 (ref), TweenService (copy)
    local v58 = FX:FindFirstChild("Sounds") and FX.Sounds:FindFirstChild(p55);

    if not (v58 and u3) then
        return nil;
    end;

    local v59 = v58:Clone();
    v59.Looped = true;
    local v60 = v59.Volume * (p57 or 1);
    v59.Volume = 0;
    v59.Parent = typeof(p56) == "Instance" and p56 and p56 or workspace.CurrentCamera;
    v59:Play();
    TweenService:Create(v59, TweenInfo.new(0.15), {
        Volume = v60
    }):Play();
    u3.Loops = u3.Loops or {};
    table.insert(u3.Loops, v59);

    return v59;
end;

local function shake(p61, p62) -- Line: 262
    -- upvalues: u3 (ref)
    if not u3 then
        return;
    end;

    u3.Shake = {
        Power = p61,
        Until = workspace:GetServerTimeNow() + p62,
        Length = p62
    };
end;

local function hud(p63) -- Line: 269
    -- upvalues: LocalPlayer (copy), u2 (copy)
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui");

    if PlayerGui then
        PlayerGui = PlayerGui:FindFirstChild("MainUI");
    end;

    local v64 = PlayerGui and PlayerGui:FindFirstChild("UI") and PlayerGui.UI:FindFirstChild("Game");

    if not v64 then
        return;
    end;

    for _, v in ipairs(u2) do
        local v65 = v64;

        for _, v2 in ipairs(string.split(v, ".")) do
            if v64 then
                v64 = v64:FindFirstChild(v2);
            end;
        end;

        if v64 and v64:IsA("GuiObject") then
            if p63 then
                if v64:GetAttribute("WellWasVisible") == nil then
                    v64:SetAttribute("WellWasVisible", v64.Visible);
                end;

                v64.Visible = false;
                v64 = v65;
            elseif v64:GetAttribute("WellWasVisible") == nil then
                v64 = v65;
            else
                v64.Visible = v64:GetAttribute("WellWasVisible");
                v64:SetAttribute("WellWasVisible", nil);
                v64 = v65;
            end;
        else
            v64 = v65;
        end;
    end;

    if not p63 then
        local UIHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).UIHandler;

        if UIHandler and UIHandler.RestoreDeckFrame then
            pcall(UIHandler.RestoreDeckFrame, UIHandler);
        end;
    end;
end;

local function cover(u66) -- Line: 301
    -- upvalues: LocalPlayer (copy)
    local UIHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).UIHandler;

    if UIHandler then
        task.spawn(function() -- Line: 304
            -- upvalues: UIHandler (copy), u66 (copy)
            pcall(UIHandler.HandleTransitionFade, UIHandler, u66);
        end);
    end;
end;

local function newPart(p67, p68, p69, p70, p71, p72) -- Line: 310
    -- upvalues: u3 (ref)
    local Part = Instance.new("Part");
    Part.Name = p67;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = p70;
    Part.Transparency = p71;
    Part.Size = p68;
    Part.CFrame = p69;
    Part.Parent = p72 or (u3 and u3.Folder or workspace);

    return Part;
end;

local function wedgePart(p73, p74) -- Line: 327
    -- upvalues: u3 (ref)
    local WedgePart = Instance.new("WedgePart");
    WedgePart.Name = "Fill";
    WedgePart.Anchored = true;
    WedgePart.CanCollide = false;
    WedgePart.CanQuery = false;
    WedgePart.CanTouch = false;
    WedgePart.CastShadow = false;
    WedgePart.Material = Enum.Material.Neon;
    WedgePart.Color = p73;
    WedgePart.Transparency = p74;
    WedgePart.TopSurface = Enum.SurfaceType.Smooth;
    WedgePart.BottomSurface = Enum.SurfaceType.Smooth;
    WedgePart.Parent = u3.Folder;

    return WedgePart;
end;

local function triangle(p75, p76, p77, p78, p79, p80) -- Line: 344
    -- upvalues: wedgePart (copy)
    local v81 = p77 - p76;
    local v82 = p78 - p76;
    local v83 = p78 - p77;
    local v84 = v81:Dot(v81);
    local v85 = v82:Dot(v82);
    local v86 = v83:Dot(v83);

    if v85 < v84 and v86 < v84 then
        local v87 = p78;
        p78 = p76;
        p76 = p77;
        p77 = v87;
    elseif v86 < v85 then
        if v84 >= v85 then
            local v88 = p77;
            p77 = p76;
            p76 = v88;
        end;
    else
        local v89 = p77;
        p77 = p76;
        p76 = v89;
    end;

    local v90 = p76 - p77;
    local v91 = p78 - p77;
    local v92 = p78 - p76;
    local v93 = v91:Cross(v90);

    if v93.Magnitude < 1e-6 then
        return;
    end;

    local Unit = v93.Unit;
    local Unit2 = v92:Cross(Unit).Unit;
    local Unit3 = v92.Unit;
    local v94 = v90:Dot(Unit2);
    local math_abs_ret = math.abs(v94);
    local v95 = wedgePart(p79, p80);
    local v96 = v90:Dot(Unit3);
    local math_abs_ret2 = math.abs(v96);
    v95.Size = Vector3.new(0.05, math_abs_ret, math_abs_ret2);
    v95.CFrame = CFrame.fromMatrix((p77 + p76) / 2, Unit, Unit2, Unit3);
    local v97 = wedgePart(p79, p80);
    local v98 = v91:Dot(Unit3);
    local math_abs_ret3 = math.abs(v98);
    v97.Size = Vector3.new(0.05, math_abs_ret, math_abs_ret3);
    v97.CFrame = CFrame.fromMatrix((p77 + p78) / 2, -Unit, Unit2, -Unit3);
    table.insert(p75, v95);
    table.insert(p75, v97);
end;

local function sector(p99, p100, p101, p102, p103, p104, p105) -- Line: 371
    -- upvalues: u3 (ref), triangle (copy), Color3_fromRGB_ret (copy)
    local v106 = p102 - p101;
    local math_abs_ret = math.abs(v106);
    local v107 = math.abs(v106) > 3.141592653589793 and 6 or 4;
    local v108 = math_abs_ret / math.rad(v107);
    local math_ceil_ret = math.ceil(v108);
    local math_max_ret = math.max(1, math_ceil_ret);
    local v109 = v106 / math_max_ret;
    local v110 = p105 or 0.12;
    local v111 = {};

    for i = 0, math_max_ret - 1 do
        local v112 = p101 + v109 * i;
        local v113 = p101 + v109 * (i + 1);
        local math_sin_ret = math.sin(v112);
        local v114 = -math.cos(v112);
        local v115 = Vector3.new(math_sin_ret, 0, v114) * p99 + Vector3.new(0, v110, 0);
        local v116 = u3.Origin:PointToWorldSpace(v115);
        local math_sin_ret2 = math.sin(v113);
        local v117 = -math.cos(v113);
        local v118 = Vector3.new(math_sin_ret2, 0, v117) * p99 + Vector3.new(0, v110, 0);
        local v119 = u3.Origin:PointToWorldSpace(v118);
        local math_sin_ret3 = math.sin(v112);
        local v120 = -math.cos(v112);
        local v121 = Vector3.new(math_sin_ret3, 0, v120) * p100 + Vector3.new(0, v110, 0);
        local v122 = u3.Origin:PointToWorldSpace(v121);
        local math_sin_ret4 = math.sin(v113);
        local v123 = -math.cos(v113);
        local v124 = Vector3.new(math_sin_ret4, 0, v123) * p100 + Vector3.new(0, v110, 0);
        local v125 = u3.Origin:PointToWorldSpace(v124);
        triangle(v111, v116, v122, v125, p104 or Color3_fromRGB_ret, p103);
        triangle(v111, v116, v125, v119, p104 or Color3_fromRGB_ret, p103);
        local _ = i;
    end;

    return v111;
end;

local function arcLine(p126, p127, p128, p129, p130, p131, p132) -- Line: 389
    -- upvalues: sector (copy)
    return sector(p126 - p129 / 2, p126 + p129 / 2, p127, p128, p130, p131, (p132 or 0.12) + 0.02);
end;

local function radial(p133, p134, p135, p136, p137, p138) -- Line: 393
    -- upvalues: u3 (ref), toWorld (copy), Color3_fromRGB_ret (copy)
    local math_sin_ret = math.sin(p133);
    local v139 = -math.cos(p133);
    local v140 = Vector3.new(math_sin_ret, 0, v139) * ((p134 + p135) / 2);
    local CFrame_lookAt = CFrame.lookAt;
    local Vector3_new_ret = Vector3.new(v140.X, 0.15, v140.Z);
    local v141 = CFrame_lookAt(u3.Origin:PointToWorldSpace(Vector3_new_ret), toWorld((Vector3.new(v140.X * 2, 0.15, v140.Z * 2))));
    local Vector3_new_ret2 = Vector3.new(p136, 0.08, p135 - p134);
    local Part = Instance.new("Part");
    Part.Name = "Edge";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = p138 or Color3_fromRGB_ret;
    Part.Transparency = p137;
    Part.Size = Vector3_new_ret2;
    Part.CFrame = v141;
    Part.Parent = u3 and u3.Folder or workspace;

    return Part;
end;

local function disc(p142, p143, p144, p145) -- Line: 399
    -- upvalues: toWorld (copy), Color3_fromRGB_ret (copy), u3 (ref)
    local Vector3_new_ret = Vector3.new(0.05, p143 * 2, p143 * 2);
    local v146 = CFrame.new(toWorld((Vector3.new(p142.X, 0.12, p142.Z)))) * CFrame.Angles(0, 0, 1.5707963267948966);
    local Part = Instance.new("Part");
    Part.Name = "Disc";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = p145 or Color3_fromRGB_ret;
    Part.Transparency = p144;
    Part.Size = Vector3_new_ret;
    Part.CFrame = v146;
    Part.Parent = u3 and u3.Folder or workspace;
    Part.Shape = Enum.PartType.Cylinder;

    return Part;
end;

local function ring(u147, p148, p149, p150, p151) -- Line: 405
    -- upvalues: toWorld (copy), u3 (ref), triangle (copy), Color3_fromRGB_ret (copy)
    local v152 = {};

    for i = 0, 35 do
        local v153 = i / 36 * 2 * 3.141592653589793;
        local v154 = (i + 1) / 36 * 2 * 3.141592653589793;

        local function at(p155, p156) -- Line: 410
            -- upvalues: toWorld (ref), u147 (copy)
            local math_sin_ret = math.sin(p155);
            local v157 = -math.cos(p155);

            return toWorld(u147 + Vector3.new(math_sin_ret, 0, v157) * p156 + Vector3.new(0, 0.14, 0));
        end;

        local math_sin_ret = math.sin(v153);
        local v158 = -math.cos(v153);
        local v159 = u147 + Vector3.new(math_sin_ret, 0, v158) * (p148 - p149 / 2) + Vector3.new(0, 0.14, 0);
        local v160 = u3.Origin:PointToWorldSpace(v159);
        local math_sin_ret2 = math.sin(v154);
        local v161 = -math.cos(v154);
        local v162 = u147 + Vector3.new(math_sin_ret2, 0, v161) * (p148 - p149 / 2) + Vector3.new(0, 0.14, 0);
        local v163 = u3.Origin:PointToWorldSpace(v162);
        local math_sin_ret3 = math.sin(v153);
        local v164 = -math.cos(v153);
        local v165 = u147 + Vector3.new(math_sin_ret3, 0, v164) * (p148 + p149 / 2) + Vector3.new(0, 0.14, 0);
        local v166 = u3.Origin:PointToWorldSpace(v165);
        local math_sin_ret4 = math.sin(v154);
        local v167 = -math.cos(v154);
        local v168 = u147 + Vector3.new(math_sin_ret4, 0, v167) * (p148 + p149 / 2) + Vector3.new(0, 0.14, 0);
        local v169 = u3.Origin:PointToWorldSpace(v168);
        triangle(v152, v160, v166, v169, p151 or Color3_fromRGB_ret, p150);
        triangle(v152, v160, v169, v163, p151 or Color3_fromRGB_ret, p150);
        local _ = i;
    end;

    return v152;
end;

local function setAlpha(p170, p171) -- Line: 421
    for _, v in ipairs(p170) do
        if v.Parent then
            v.Transparency = p171;
        end;
    end;
end;

local function destroyAll(p172) -- Line: 429
    for _, v in ipairs(p172) do
        v:Destroy();
    end;
end;

local function ownSpot() -- Line: 435
    -- upvalues: LocalPlayer (copy), u3 (ref)
    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    if Character then
        Character = u3.Origin:PointToObjectSpace(Character.Position);
    end;

    return Character;
end;

local function crouching() -- Line: 441
    -- upvalues: LocalPlayer (copy)
    local Systems = LocalPlayer.PlayerScripts:FindFirstChild("Systems");

    if Systems then
        Systems = Systems:FindFirstChild("CharacterHandler");
    end;

    if Systems then
        Systems = Systems:FindFirstChild("Crouch");
    end;

    if Systems then
        local success, result = pcall(require, Systems);

        if success and type(result) == "table" then
            return result.Active == true;
        end;
    end;

    local Character = LocalPlayer.Character;
    local v173;

    if Character == nil then
        v173 = false;
    else
        v173 = Character:GetAttribute("Crouching") == true;
    end;

    return v173;
end;

local function reportHit(p174) -- Line: 455
    local Remotes = game.ReplicatedStorage:FindFirstChild("Remotes");

    if Remotes then
        Remotes = Remotes:FindFirstChild("PlayerRequest");
    end;

    if Remotes then
        Remotes:FireServer("PhaseHit", p174);
    end;
end;

local function checkHits(p175) -- Line: 463
    -- upvalues: u3 (ref), LocalPlayer (copy), crouching (copy), HexWellHits (copy)
    local Checks = u3.Checks;

    if not Checks or #Checks == 0 then
        return;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    if Character then
        Character = u3.Origin:PointToObjectSpace(Character.Position);
    end;

    local v176;

    if Character == nil then
        v176 = false;
    else
        v176 = crouching();
    end;

    local v177 = {};

    for _, v in ipairs(Checks) do
        local Info = v.Info;

        if Character and HexWellHits.Test(Info, p175, Character, v176, v.Memo) then
            local Id = Info.Id;
            local Remotes = game.ReplicatedStorage:FindFirstChild("Remotes");

            if Remotes then
                Remotes = Remotes:FindFirstChild("PlayerRequest");
            end;

            if Remotes then
                Remotes:FireServer("PhaseHit", Id);
            end;
        end;

        if not v.Memo.Done and p175 <= HexWellHits.EndOf(Info) + 0.5 then
            table.insert(v177, v);
        end;
    end;

    u3.Checks = v177;
end;

local function prompt(u178, u179, p180, u181) -- Line: 483
    -- upvalues: u3 (ref)
    local task_delay = task.delay;
    local v182 = p180 - workspace:GetServerTimeNow();
    task_delay(math.max(0, v182), function() -- Line: 484
        -- upvalues: u3 (ref), u178 (copy), u179 (copy), u181 (copy)
        if not u3 then
            return;
        end;

        local Prompt = u3.Prompt;
        local TweenService2 = game:GetService("TweenService");
        local UserInputService = game:GetService("UserInputService");
        local v183 = string.upper((string.sub(u178, 1, 1))) .. string.lower((string.sub(u178, 2)));
        Prompt.Word.Text = v183;
        Prompt.Echo.Text = v183;
        Prompt.Key.Text.Text = string.upper(u179);
        Prompt.Key.Visible = UserInputService.KeyboardEnabled or not UserInputService.TouchEnabled;
        local X = Prompt.Word.TextBounds.X;
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = v183;
        GetTextBoundsParams.Font = Prompt.Word.FontFace;
        GetTextBoundsParams.Size = Prompt.Word.TextSize;
        GetTextBoundsParams.Width = 1000;
        local GetTextBoundsAsync = game:GetService("TextService").GetTextBoundsAsync;
        local TextService = game:GetService("TextService");
        local success, result = pcall(GetTextBoundsAsync, TextService, GetTextBoundsParams);

        if success and result then
            X = result.X;
        end;

        local math_max_ret = math.max(90, X / 2 + 42);
        Prompt.Plate.Size = UDim2.fromOffset(math_max_ret * 2, 70);

        if not u3 or u3.Prompt ~= Prompt then
            return;
        end;

        Prompt.Visible = true;
        Prompt.Pop.Scale = 1.35;
        TweenService2:Create(Prompt.Pop, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
        Prompt.Plate.ImageColor3 = Color3.fromRGB(96, 150, 50);
        TweenService2:Create(Prompt.Plate, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
            ImageColor3 = Color3.fromRGB(46, 58, 34)
        }):Play();
        Prompt.Echo.TextTransparency = 0.35;
        Prompt.Echo.Scale.Scale = 1;
        TweenService2:Create(Prompt.Echo, TweenInfo.new(0.45, Enum.EasingStyle.Quad), {
            TextTransparency = 1
        }):Play();
        TweenService2:Create(Prompt.Echo.Scale, TweenInfo.new(0.45, Enum.EasingStyle.Quad), {
            Scale = 1.6
        }):Play();
        u3.PromptUntil = u181;
    end);
end;

local function maw() -- Line: 524
    -- upvalues: u3 (ref)
    local Boss = u3.Boss;
    local v184;

    if Boss then
        v184 = Boss:FindFirstChild("Head");
    else
        v184 = Boss;
    end;

    if not v184 then
        return nil;
    end;

    local Head_MawGlow = Boss:FindFirstChild("Head_MawGlow", true);

    return (Head_MawGlow and Head_MawGlow:IsA("BasePart") and v184.CFrame - v184.Position + Head_MawGlow.Position or v184.CFrame * CFrame.new(0, -1.6, -1.8)) * CFrame.new(0, 0, -6.5);
end;

local function handPoint() -- Line: 535
    -- upvalues: u3 (ref)
    local v185 = u3.Boss and u3.Boss:FindFirstChild("RightHand");

    if v185 then
        v185 = v185.Position;
    end;

    return v185;
end;

local function addTrack(p186) -- Line: 540
    -- upvalues: u3 (ref)
    table.insert(u3.Tracks, p186);
end;

local function facingTo(u187, u188, u189) -- Line: 544
    -- upvalues: u3 (ref)
    local u190 = nil;
    table.insert(u3.Tracks, function(p191) -- Line: 546
        -- upvalues: u188 (copy), u190 (ref), u3 (ref), u189 (copy), u187 (copy)
        if p191 < u188 then
            return nil;
        end;

        u190 = u190 or u3.Facing;

        if u189 <= p191 then
            return u187, true;
        end;

        local math_clamp_ret = math.clamp((p191 - u188) / (u189 - u188), 0, 1);

        return u190 + ((u187 - u190 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
    end);
end;

local u286 = {
    Flame = function(u192) -- Line: 561, Name: Flame
        -- upvalues: sector (copy), Color3_fromRGB_ret (copy), radial (copy), Color3_fromRGB_ret2 (copy), u3 (ref), toWorld (copy), sound (copy), loopSound (copy), FX (copy), Debris (copy), maw (copy), emit (copy), stopLoop (copy)
        local u193 = u192.Span * u192.Turn;
        local Start = u192.Start;
        local v194 = u192.Start + u193;
        local math_min_ret = math.min(Start, v194);
        local math_max_ret = math.max(Start, v194);
        local u195 = sector(u192.Inner, u192.Outer, math_min_ret, math_max_ret, 0.92, Color3_fromRGB_ret);
        local u196 = sector(u192.Inner, u192.Outer, u192.Start - u192.Width, u192.Start + u192.Width, 0.9, Color3_fromRGB_ret);
        local Outer = u192.Outer;
        local u197 = {};

        for _, v in ipairs((sector(Outer - 0.25, Outer + 0.25, math_min_ret, math_max_ret, 0.5, Color3_fromRGB_ret, 0.13999999999999999))) do
            table.insert(u197, v);
        end;

        local v198 = radial(Start, u192.Inner, u192.Outer, 0.5, 0.35, Color3_fromRGB_ret);
        table.insert(u197, v198);
        local v199 = radial(v194, u192.Inner, u192.Outer, 0.5, 0.35, Color3_fromRGB_ret2);
        table.insert(u197, v199);
        local u200 = {};

        for i = 1, 6 do
            local v201 = u192.Start + u193 * (i / 7);
            local math_sin_ret = math.sin(v201);
            local v202 = -math.cos(v201);
            local v203 = Vector3.new(math_sin_ret, 0, v202) * (u192.Outer - 6);
            local v204 = v201 + u192.Turn * 0.17453292519943295;
            local math_sin_ret2 = math.sin(v204);
            local v205 = -math.cos(v204);
            local v206 = Vector3.new(math_sin_ret2, 0, v205) * (u192.Outer - 6);
            local CFrame_lookAt = CFrame.lookAt;
            local Vector3_new_ret = Vector3.new(v203.X, 0.16, v203.Z);
            local v207 = CFrame_lookAt(u3.Origin:PointToWorldSpace(Vector3_new_ret), toWorld((Vector3.new(v206.X, 0.16, v206.Z))));
            local Part = Instance.new("Part");
            Part.Name = "Arrow";
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = Enum.Material.Neon;
            Part.Color = Color3_fromRGB_ret2;
            Part.Transparency = 0.4;
            Part.Size = Vector3.new(0.6, 0.08, 2.6);
            Part.CFrame = v207;
            Part.Parent = u3 and u3.Folder or workspace;
            table.insert(u200, Part);
            local _ = i;
        end;

        local Model = Instance.new("Model");
        Model.Name = "FlameChevrons";
        local u208 = {};

        for i = 1, 3 do
            local v209 = i;

            for _, v in ipairs({ 20, 36, 52, 68 }) do
                local v210 = u192.Turn * math.rad(v209 * 12 + 10);
                local math_sin_ret = math.sin(v210);
                local v211 = -math.cos(v210);
                local v212 = Vector3.new(math_sin_ret, 0, v211) * v;
                local v213 = v210 + u192.Turn * 0.05;
                local math_sin_ret2 = math.sin(v213);
                local v214 = -math.cos(v213);
                local Unit = (Vector3.new(math_sin_ret2, 0, v214) * v - v212).Unit;
                local math_sin_ret3 = math.sin(v210);
                local v215 = -math.cos(v210);
                local Vector3_new_ret = Vector3.new(math_sin_ret3, 0, v215);

                for _, v2 in ipairs({ 1, -1 }) do
                    local Unit2 = (-Unit * 0.766044443118978 + Vector3_new_ret * v2 * 0.6427876096865393).Unit;
                    local v216 = v212 + Unit2 * 1.7;
                    local CFrame_lookAt = CFrame.lookAt;
                    local Vector3_new_ret2 = Vector3.new(v216.X, 0.18, v216.Z);
                    local v217 = CFrame_lookAt(u3.Origin:PointToWorldSpace(Vector3_new_ret2), toWorld((Vector3.new(v216.X + Unit2.X, 0.18, v216.Z + Unit2.Z))));
                    local Part = Instance.new("Part");
                    Part.Name = "Chevron";
                    Part.Anchored = true;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.CastShadow = false;
                    Part.Material = Enum.Material.Neon;
                    Part.Color = Color3_fromRGB_ret2;
                    Part.Transparency = 0.3;
                    Part.Size = Vector3.new(0.8, 0.08, 3.4);
                    Part.CFrame = v217;
                    Part.Parent = u3 and u3.Folder or workspace;
                    Part.Parent = Model;
                    table.insert(u208, {
                        Part = Part,
                        Step = v209
                    });
                end;
            end;
        end;

        Model.WorldPivot = u3.Origin;
        Model.Parent = u3.Folder;
        Model:PivotTo(u3.Origin * CFrame.Angles(0, -u192.Start, 0));

        local function pulse(p218) -- Line: 599
            -- upvalues: u208 (copy)
            local v219 = p218 * 2.2 % 1;

            for _, v in ipairs(u208) do
                if v.Part.Parent then
                    v.Part.Transparency = 0.1 + 0.65 * ((v219 - (v.Step - 1) / 3) % 1);
                end;
            end;
        end;

        local Start2 = u192.Start;
        local At = u192.At;
        local u220 = u192.At + math.min(0.9, u192.HitAt - u192.At);
        local u221 = nil;
        table.insert(u3.Tracks, function(p222) -- Line: 546
            -- upvalues: At (copy), u221 (ref), u3 (ref), u220 (copy), Start2 (copy)
            if p222 < At then
                return nil;
            end;

            u221 = u221 or u3.Facing;

            if u220 <= p222 then
                return Start2, true;
            end;

            local math_clamp_ret = math.clamp((p222 - At) / (u220 - At), 0, 1);

            return u221 + ((Start2 - u221 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
        end);
        table.insert(u3.Tracks, function(p223) -- Line: 608
            -- upvalues: u192 (copy), u193 (copy)
            if p223 < u192.HitAt then
                return nil;
            end;

            if u192.EndAt < p223 then
                return u192.Start + u193, true;
            end;

            return u192.Start + u192.Turn * u192.Speed * (p223 - u192.HitAt);
        end);
        local v224 = u192.HitAt - 0.05;
        local u225 = u3.Boss and u3.Boss:FindFirstChild("Head");
        local task_delay = task.delay;
        local v226 = v224 - workspace:GetServerTimeNow();
        local math_max_ret2 = math.max(0, v226);
        local u227 = "HexFlame";
        local u228 = 1.4;
        task_delay(math_max_ret2, function() -- Line: 229
            -- upvalues: u3 (ref), sound (ref), u227 (copy), u225 (copy), u228 (copy)
            if u3 then
                sound(u227, u225, u228);
            end;
        end);
        local u229 = nil;
        local u230 = false;
        local task_delay2 = task.delay;
        local v231 = u192.HitAt - workspace:GetServerTimeNow();
        task_delay2(math.max(0, v231), function() -- Line: 620
            -- upvalues: u3 (ref), u230 (ref), u229 (ref), loopSound (ref)
            if u3 and not u230 then
                local v232 = u3.Boss and u3.Boss:FindFirstChild("Head");
                u229 = loopSound("HexFlameLoop", v232, 1);
            end;
        end);
        local u233 = nil;
        local u234 = {};
        local u235 = 0;
        local u236 = {};
        local u237 = nil;

        return function(p238) -- Line: 630
            -- upvalues: u192 (copy), u196 (copy), pulse (copy), u233 (ref), u200 (copy), u195 (copy), FX (ref), Debris (ref), u234 (copy), Color3_fromRGB_ret (ref), u236 (ref), sector (ref), u237 (ref), u3 (ref), maw (ref), Model (copy), u235 (ref), emit (ref), toWorld (ref), u230 (ref), stopLoop (ref), u229 (ref), u197 (copy)
            if p238 < u192.HitAt then
                local math_clamp_ret = math.clamp((p238 - u192.At) / (u192.HitAt - u192.At), 0, 1);
                local v239 = 0.9 - 0.3 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));

                for _, v in ipairs(u196) do
                    if v.Parent then
                        v.Transparency = v239;
                    end;
                end;

                pulse(p238);

                return false;
            end;

            if not u233 then
                for _, v in ipairs(u196) do
                    v:Destroy();
                end;

                for _, v in ipairs(u200) do
                    v:Destroy();
                end;

                for _, v in ipairs(u195) do
                    if v.Parent then
                        v.Transparency = 0.95;
                    end;
                end;

                local v240 = FX:FindFirstChild("Hex") and FX.Hex:FindFirstChild("FlameStream");
                local CFrame_new_ret = CFrame.new();
                local Part = Instance.new("Part");
                Part.Name = "WellFX";
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.Transparency = 1;
                Part.Size = Vector3.new(0.2, 0.2, 0.2);
                Part.CFrame = CFrame_new_ret;
                Part.Parent = workspace;
                Debris:AddItem(Part, 30);
                u233 = Part;

                if v240 then
                    local v241 = v240:Clone();
                    v241.Parent = u233;

                    for _, child in ipairs(v241:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            child.Enabled = true;
                            table.insert(u234, child);
                        end;
                    end;
                end;

                local PointLight = Instance.new("PointLight");
                PointLight.Color = Color3_fromRGB_ret;
                PointLight.Range = 30;
                PointLight.Brightness = 4;
                PointLight.Parent = u233;
                u236 = sector(u192.Inner, u192.Outer, -u192.Width, u192.Width, 0.45, Color3_fromRGB_ret);
                u237 = Instance.new("Model");
                u237.Name = "Beam";

                for _, v in ipairs(u236) do
                    v.Parent = u237;
                end;

                u237.WorldPivot = u3.Origin;
                u237.Parent = u3.Folder;
            end;

            local v242 = u192.Start + u192.Turn * u192.Speed * math.min(p238 - u192.HitAt, u192.EndAt - u192.HitAt);
            local v243 = maw();
            local math_sin_ret = math.sin(v242);
            local v244 = -math.cos(v242);
            local v245 = Vector3.new(math_sin_ret, 0, v244) * (u192.Outer * 0.6) + Vector3.new(0, 0.12, 0);
            local v246 = u3.Origin:PointToWorldSpace(v245);

            if v243 then
                u233.CFrame = CFrame.lookAt(v243.Position, v246);
                local Magnitude = (v246 - v243.Position).Magnitude;

                for _, v in ipairs(u234) do
                    local v247 = Magnitude / 0.42 * (v:GetAttribute("SpeedScale") or 1);
                    v.Speed = NumberRange.new(v247 * 0.9, v247 * 1.1);
                end;
            end;

            u237:PivotTo(u3.Origin * CFrame.Angles(0, -v242, 0));

            if Model.Parent then
                Model:PivotTo(u3.Origin * CFrame.Angles(0, -v242, 0));
                pulse(p238);
            end;

            if p238 - u235 > 0.12 and p238 <= u192.EndAt then
                u235 = p238;

                for _, v in ipairs({ 16, 30, 46, 62, 76 }) do
                    local CFrame_new = CFrame.new;
                    local v248 = v242 + (math.random() - 0.5) * u192.Width;
                    local math_sin_ret2 = math.sin(v248);
                    local v249 = -math.cos(v248);
                    emit("Hex.FlameBurst", CFrame_new(toWorld(Vector3.new(math_sin_ret2, 0, v249) * v + Vector3.new(0, 0.5, 0))), 1.1);
                end;
            end;

            if u192.EndAt >= p238 then
                return false;
            end;

            u230 = true;
            stopLoop(u229, 0.4);

            for _, v in ipairs(u234) do
                v.Enabled = false;
            end;

            if u237 then
                u237:Destroy();
            end;

            Model:Destroy();

            for _, v in ipairs(u195) do
                v:Destroy();
            end;

            for _, v in ipairs(u197) do
                v:Destroy();
            end;

            Debris:AddItem(u233, 1.5);

            return true;
        end;
    end,

    Sweep = function(u250) -- Line: 707, Name: Sweep
        -- upvalues: sector (copy), Color3_fromRGB_ret (copy), radial (copy), Color3_fromRGB_ret2 (copy), u3 (ref), LocalPlayer (copy), sound (copy), toWorld (copy), emit (copy)
        local u251 = u250.Facing + u250.From;
        local u252 = u250.Facing + u250.To;
        local math_min_ret = math.min(u251, u252);
        local math_max_ret = math.max(u251, u252);
        local u253 = sector(u250.Inner, u250.Outer, math_min_ret, math_max_ret, 0.92, Color3_fromRGB_ret);
        local Outer = u250.Outer;
        local u254 = sector(Outer - 0.25, Outer + 0.25, math_min_ret, math_max_ret, 0.45, Color3_fromRGB_ret, 0.13999999999999999);
        local v255 = u250.Inner + 0.3;

        for _, v in ipairs((sector(v255 - 0.175, v255 + 0.175, math_min_ret, math_max_ret, 0.55, Color3_fromRGB_ret, 0.13999999999999999))) do
            table.insert(u254, v);
        end;

        local u256 = radial(u251, u250.Inner, u250.Outer, 1.2, 0.2, Color3_fromRGB_ret2);
        local Facing = u250.Facing;
        local At = u250.At;
        local u257 = u250.At + math.min(0.9, u250.HitAt - u250.At);
        local u258 = nil;
        table.insert(u3.Tracks, function(p259) -- Line: 546
            -- upvalues: At (copy), u258 (ref), u3 (ref), u257 (copy), Facing (copy)
            if p259 < At then
                return nil;
            end;

            u258 = u258 or u3.Facing;

            if u257 <= p259 then
                return Facing, true;
            end;

            local math_clamp_ret = math.clamp((p259 - At) / (u257 - At), 0, 1);

            return u258 + ((Facing - u258 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
        end);
        local Character = LocalPlayer.Character;
        local v260 = Character and Character:FindFirstChild("HumanoidRootPart");

        if v260 then
            v260 = u3.Origin:PointToObjectSpace(v260.Position);
        end;

        if v260 then
            local Magnitude = Vector3.new(v260.X, 0, v260.Z).Magnitude;
            local v261 = (math.atan2(v260.X, -v260.Z) - u250.Facing + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
            local v262 = (u250.From - v261) / (u250.From - u250.To);

            if Magnitude <= u250.Outer + 3 and (v262 >= -0.05 and v262 <= 1.05) then
                local v263 = u250.HitAt + math.clamp(v262, 0, 1) * u250.Duration;
                local u264 = v263 + 0.15;
                local task_delay = task.delay;
                local v265 = v263 - 0.9 - workspace:GetServerTimeNow();
                local math_max_ret2 = math.max(0, v265);
                local u266 = "JUMP!";
                local u267 = "Space";
                task_delay(math_max_ret2, function() -- Line: 484
                    -- upvalues: u3 (ref), u266 (copy), u267 (copy), u264 (copy)
                    if not u3 then
                        return;
                    end;

                    local Prompt = u3.Prompt;
                    local TweenService2 = game:GetService("TweenService");
                    local UserInputService = game:GetService("UserInputService");
                    local v268 = string.upper((string.sub(u266, 1, 1))) .. string.lower((string.sub(u266, 2)));
                    Prompt.Word.Text = v268;
                    Prompt.Echo.Text = v268;
                    Prompt.Key.Text.Text = string.upper(u267);
                    Prompt.Key.Visible = UserInputService.KeyboardEnabled or not UserInputService.TouchEnabled;
                    local X = Prompt.Word.TextBounds.X;
                    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
                    GetTextBoundsParams.Text = v268;
                    GetTextBoundsParams.Font = Prompt.Word.FontFace;
                    GetTextBoundsParams.Size = Prompt.Word.TextSize;
                    GetTextBoundsParams.Width = 1000;
                    local GetTextBoundsAsync = game:GetService("TextService").GetTextBoundsAsync;
                    local TextService = game:GetService("TextService");
                    local success, result = pcall(GetTextBoundsAsync, TextService, GetTextBoundsParams);

                    if success and result then
                        X = result.X;
                    end;

                    local math_max_ret3 = math.max(90, X / 2 + 42);
                    Prompt.Plate.Size = UDim2.fromOffset(math_max_ret3 * 2, 70);

                    if not u3 or u3.Prompt ~= Prompt then
                        return;
                    end;

                    Prompt.Visible = true;
                    Prompt.Pop.Scale = 1.35;
                    TweenService2:Create(Prompt.Pop, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                        Scale = 1
                    }):Play();
                    Prompt.Plate.ImageColor3 = Color3.fromRGB(96, 150, 50);
                    TweenService2:Create(Prompt.Plate, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
                        ImageColor3 = Color3.fromRGB(46, 58, 34)
                    }):Play();
                    Prompt.Echo.TextTransparency = 0.35;
                    Prompt.Echo.Scale.Scale = 1;
                    TweenService2:Create(Prompt.Echo, TweenInfo.new(0.45, Enum.EasingStyle.Quad), {
                        TextTransparency = 1
                    }):Play();
                    TweenService2:Create(Prompt.Echo.Scale, TweenInfo.new(0.45, Enum.EasingStyle.Quad), {
                        Scale = 1.6
                    }):Play();
                    u3.PromptUntil = u264;
                end);
            end;
        end;

        local v269 = u250.HitAt - 0.1;
        local u270 = u3.Boss and u3.Boss:FindFirstChild("RightHand");
        local task_delay = task.delay;
        local v271 = v269 - workspace:GetServerTimeNow();
        local math_max_ret2 = math.max(0, v271);
        local u272 = "HexMawPull";
        local u273 = 1;
        task_delay(math_max_ret2, function() -- Line: 229
            -- upvalues: u3 (ref), sound (ref), u272 (copy), u270 (copy), u273 (copy)
            if u3 then
                sound(u272, u270, u273);
            end;
        end);
        local v274 = u250.HitAt - 0.12;
        local u275 = u3.Boss and u3.Boss:FindFirstChild("RightHand");
        local task_delay2 = task.delay;
        local v276 = v274 - workspace:GetServerTimeNow();
        local math_max_ret3 = math.max(0, v276);
        local u277 = "HexSweepScrape";
        local u278 = 1.2;
        task_delay2(math_max_ret3, function() -- Line: 229
            -- upvalues: u3 (ref), sound (ref), u277 (copy), u275 (copy), u278 (copy)
            if u3 then
                sound(u277, u275, u278);
            end;
        end);
        local u279 = 0;

        return function(p280) -- Line: 729
            -- upvalues: u250 (copy), u253 (copy), u251 (copy), u252 (copy), u256 (copy), u3 (ref), toWorld (ref), u279 (ref), emit (ref), u254 (copy)
            if p280 < u250.HitAt then
                local math_clamp_ret = math.clamp((p280 - u250.At) / (u250.HitAt - u250.At), 0, 1);
                local v281 = 0.92 - 0.3 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));

                for _, v in ipairs(u253) do
                    if v.Parent then
                        v.Transparency = v281;
                    end;
                end;

                return false;
            end;

            local math_clamp_ret = math.clamp((p280 - u250.HitAt) / u250.Duration, 0, 1);
            local v282 = u251 + (u252 - u251) * math_clamp_ret;
            local math_sin_ret = math.sin(v282);
            local v283 = -math.cos(v282);
            local v284 = Vector3.new(math_sin_ret, 0, v283) * ((u250.Inner + u250.Outer) / 2);
            local CFrame_lookAt = CFrame.lookAt;
            local Vector3_new_ret = Vector3.new(v284.X, 0.16999999999999998, v284.Z);
            u256.CFrame = CFrame_lookAt(u3.Origin:PointToWorldSpace(Vector3_new_ret), toWorld((Vector3.new(v284.X * 2, 0.16999999999999998, v284.Z * 2))));

            if p280 - u279 > 0.06 and math_clamp_ret < 1 then
                u279 = p280;

                for _, v in ipairs({
                    22,
                    38,
                    54,
                    u250.Outer - 4
                }) do
                    local CFrame_new = CFrame.new;
                    local math_sin_ret2 = math.sin(v282);
                    local v285 = -math.cos(v282);
                    emit("Hex.Slam", CFrame_new(toWorld(Vector3.new(math_sin_ret2, 0, v285) * v + Vector3.new(0, 0.2, 0))), 0.5);
                end;
            end;

            if math_clamp_ret < 1 then
                return false;
            end;

            for _, v in ipairs(u253) do
                v:Destroy();
            end;

            for _, v in ipairs(u254) do
                v:Destroy();
            end;

            u256:Destroy();

            return true;
        end;
    end
};

local function buildChain(p287, p288) -- Line: 754
    -- upvalues: Color3_fromRGB_ret4 (copy), u3 (ref)
    local v289 = {};

    for i = 1, p288 do
        local Model = Instance.new("Model");
        Model.Name = "LashLink";
        local v290 = {};

        for i2 = 1, 4 do
            local CFrame_new_ret = CFrame.new();
            local Part = Instance.new("Part");
            Part.Name = "Bar";
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = Enum.Material.Neon;
            Part.Color = Color3_fromRGB_ret4;
            Part.Transparency = 0;
            Part.Size = Vector3.new(0.35, 0.35, 2.4);
            Part.CFrame = CFrame_new_ret;
            Part.Parent = Model or (u3 and u3.Folder or workspace);
            Part.Material = Enum.Material.Metal;
            v290[i2] = Part;
            local _ = i2;
        end;

        Model.Parent = p287;
        v289[i] = v290;
    end;

    return v289;
end;

local function placeChain(p291, p292, p293) -- Line: 771
    local v294 = #p291;

    for i, v in ipairs(p291) do
        local v295 = p292:Lerp(p293, (i - 1) / v294);
        local v296 = p292:Lerp(p293, i / v294);
        local v297 = CFrame.lookAt((v295 + v296) / 2, v296) * CFrame.Angles(0, 0, i % 2 * 3.141592653589793 / 2);
        local math_max_ret = math.max((v296 - v295).Magnitude + 0.2, 0.5);
        v[1].Size = Vector3.new(0.35, 0.35, math_max_ret);
        v[2].Size = Vector3.new(0.35, 0.35, math_max_ret);
        v[1].CFrame = v297 * CFrame.new(0.55, 0, 0);
        v[2].CFrame = v297 * CFrame.new(-0.55, 0, 0);
        v[3].CFrame = v297 * CFrame.new(0, 0, math_max_ret / 2);
        v[4].CFrame = v297 * CFrame.new(0, 0, -math_max_ret / 2);
        v[3].Size = Vector3.new(1.45, 0.35, 0.35);
        v[4].Size = Vector3.new(1.45, 0.35, 0.35);
    end;
end;

function u286.Lash(u298) -- Line: 790
    -- upvalues: sector (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), u3 (ref), buildChain (copy), LocalPlayer (copy), sound (copy), placeChain (copy)
    local u299 = sector(u298.Inner, u298.Outer, 0, 6.283185307179586, 0.93, Color3_fromRGB_ret);
    local Outer = u298.Outer;
    local u300 = sector(Outer - 0.25, Outer + 0.25, 0, 6.283185307179586, 0.45, Color3_fromRGB_ret, 0.13999999999999999);
    local v301 = u298.Outer - 2;
    local u302 = sector(v301 - 0.15, v301 + 0.15, 0, 6.283185307179586, 0.6, Color3_fromRGB_ret2, (u298.Height or 0.12) + 0.02);
    local Folder = Instance.new("Folder");
    Folder.Name = "Lash";
    Folder.Parent = u3.Folder;
    local u303 = buildChain(Folder, 22);
    table.insert(u3.Tracks, function(p304) -- Line: 798
        -- upvalues: u298 (copy)
        if p304 < u298.HitAt then
            return nil;
        end;

        local math_clamp_ret = math.clamp((p304 - u298.HitAt) / u298.Duration, 0, 1);

        if math_clamp_ret >= 1 then
            return u298.Facing + u298.Turn * 2 * 3.141592653589793, true;
        end;

        return u298.Facing + u298.Turn * 2 * 3.141592653589793 * math_clamp_ret;
    end);
    local Character = LocalPlayer.Character;
    local v305 = Character and Character:FindFirstChild("HumanoidRootPart");

    if v305 then
        v305 = u3.Origin:PointToObjectSpace(v305.Position);
    end;

    if v305 and Vector3.new(v305.X, 0, v305.Z).Magnitude <= u298.Outer + 3 then
        local v306 = u298.Facing + u298.Turn * u298.Arm;
        local v307 = ((math.atan2(v305.X, -v305.Z) - v306 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * u298.Turn;

        if v307 < 0 then
            v307 = v307 + 6.283185307179586;
        end;

        local v308 = u298.HitAt + v307 / 6.283185307179586 * u298.Duration;
        local math_min_ret = math.min(v308 - 0.9, u298.HitAt - 0.4);
        local u309 = v308 + 0.2;
        local task_delay = task.delay;
        local v310 = math_min_ret - workspace:GetServerTimeNow();
        local math_max_ret = math.max(0, v310);
        local u311 = "CROUCH!";
        local u312 = "C";
        task_delay(math_max_ret, function() -- Line: 484
            -- upvalues: u3 (ref), u311 (copy), u312 (copy), u309 (copy)
            if not u3 then
                return;
            end;

            local Prompt = u3.Prompt;
            local TweenService2 = game:GetService("TweenService");
            local UserInputService = game:GetService("UserInputService");
            local v313 = string.upper((string.sub(u311, 1, 1))) .. string.lower((string.sub(u311, 2)));
            Prompt.Word.Text = v313;
            Prompt.Echo.Text = v313;
            Prompt.Key.Text.Text = string.upper(u312);
            Prompt.Key.Visible = UserInputService.KeyboardEnabled or not UserInputService.TouchEnabled;
            local X = Prompt.Word.TextBounds.X;
            local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
            GetTextBoundsParams.Text = v313;
            GetTextBoundsParams.Font = Prompt.Word.FontFace;
            GetTextBoundsParams.Size = Prompt.Word.TextSize;
            GetTextBoundsParams.Width = 1000;
            local GetTextBoundsAsync = game:GetService("TextService").GetTextBoundsAsync;
            local TextService = game:GetService("TextService");
            local success, result = pcall(GetTextBoundsAsync, TextService, GetTextBoundsParams);

            if success and result then
                X = result.X;
            end;

            local math_max_ret2 = math.max(90, X / 2 + 42);
            Prompt.Plate.Size = UDim2.fromOffset(math_max_ret2 * 2, 70);

            if not u3 or u3.Prompt ~= Prompt then
                return;
            end;

            Prompt.Visible = true;
            Prompt.Pop.Scale = 1.35;
            TweenService2:Create(Prompt.Pop, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Scale = 1
            }):Play();
            Prompt.Plate.ImageColor3 = Color3.fromRGB(96, 150, 50);
            TweenService2:Create(Prompt.Plate, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
                ImageColor3 = Color3.fromRGB(46, 58, 34)
            }):Play();
            Prompt.Echo.TextTransparency = 0.35;
            Prompt.Echo.Scale.Scale = 1;
            TweenService2:Create(Prompt.Echo, TweenInfo.new(0.45, Enum.EasingStyle.Quad), {
                TextTransparency = 1
            }):Play();
            TweenService2:Create(Prompt.Echo.Scale, TweenInfo.new(0.45, Enum.EasingStyle.Quad), {
                Scale = 1.6
            }):Play();
            u3.PromptUntil = u309;
        end);
    end;

    local v314 = u298.At + 0.2;
    local u315 = u3.Boss and u3.Boss:FindFirstChild("RightHand");
    local task_delay = task.delay;
    local v316 = v314 - workspace:GetServerTimeNow();
    local math_max_ret = math.max(0, v316);
    local u317 = "ChainRattle";
    local u318 = 1.5;
    task_delay(math_max_ret, function() -- Line: 229
        -- upvalues: u3 (ref), sound (ref), u317 (copy), u315 (copy), u318 (copy)
        if u3 then
            sound(u317, u315, u318);
        end;
    end);
    local HitAt = u298.HitAt;
    local u319 = u3.Boss and u3.Boss:FindFirstChild("Head");
    local task_delay2 = task.delay;
    local v320 = HitAt - workspace:GetServerTimeNow();
    local math_max_ret2 = math.max(0, v320);
    local u321 = "HexMawPull";
    local u322 = 1.2;
    task_delay2(math_max_ret2, function() -- Line: 229
        -- upvalues: u3 (ref), sound (ref), u321 (copy), u319 (copy), u322 (copy)
        if u3 then
            sound(u321, u319, u322);
        end;
    end);
    local v323 = u298.HitAt - 0.15;
    local u324 = u3.Boss and u3.Boss:FindFirstChild("RightHand");
    local task_delay3 = task.delay;
    local v325 = v323 - workspace:GetServerTimeNow();
    local math_max_ret3 = math.max(0, v325);
    local u326 = "HexLashWhoosh";
    local u327 = 1.2;
    task_delay3(math_max_ret3, function() -- Line: 229
        -- upvalues: u3 (ref), sound (ref), u326 (copy), u324 (copy), u327 (copy)
        if u3 then
            sound(u326, u324, u327);
        end;
    end);
    local v328 = u298.HitAt + u298.Duration * 0.5 - 0.15;
    local v329 = u298.Facing + u298.Turn * u298.Arm * 0.5;
    local math_sin_ret = math.sin(v329);
    local v330 = -math.cos(v329);
    local v331 = Vector3.new(math_sin_ret, 0, v330) * 30;
    local u332 = u3.Origin:PointToWorldSpace(v331);
    local task_delay4 = task.delay;
    local v333 = v328 - workspace:GetServerTimeNow();
    local math_max_ret4 = math.max(0, v333);
    local u334 = "HexLashWhoosh";
    local u335 = 0.9;
    task_delay4(math_max_ret4, function() -- Line: 229
        -- upvalues: u3 (ref), sound (ref), u334 (copy), u332 (copy), u335 (copy)
        if u3 then
            sound(u334, u332, u335);
        end;
    end);
    local u336 = 0;

    return function(p337) -- Line: 826
        -- upvalues: u3 (ref), u298 (copy), u299 (copy), placeChain (ref), u303 (copy), u336 (ref), sound (ref), u300 (copy), u302 (copy), Folder (copy)
        local v338 = u3.Boss and u3.Boss:FindFirstChild("RightHand");

        if v338 then
            v338 = v338.Position;
        end;

        if p337 < u298.HitAt then
            local math_clamp_ret = math.clamp((p337 - u298.At) / (u298.HitAt - u298.At), 0, 1);
            local v339 = 0.93 - 0.3 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));

            for _, v in ipairs(u299) do
                if v.Parent then
                    v.Transparency = v339;
                end;
            end;

            if v338 then
                local v340 = (p337 - u298.At) * 9;
                local v341 = math.cos(v340) * 14;
                local v342 = math.sin(v340 * 2) * 1.5 + 6;
                local v343 = math.sin(v340) * 14;
                placeChain(u303, v338, v338 + Vector3.new(v341, v342, v343));
            end;

            return false;
        end;

        local math_clamp_ret = math.clamp((p337 - u298.HitAt) / u298.Duration, 0, 1);
        local v344 = u3.Facing + u298.Turn * u298.Arm;
        local math_sin_ret2 = math.sin(v344);
        local v345 = -math.cos(v344);
        local v346 = Vector3.new(math_sin_ret2, 0, v345) * u298.Outer + Vector3.new(0, u298.Height, 0);
        local v347 = u3.Origin:PointToWorldSpace(v346);

        if v338 then
            local v348 = v344 - u298.Turn * 0.12;
            local math_sin_ret3 = math.sin(v348);
            local v349 = -math.cos(v348);
            local v350 = Vector3.new(math_sin_ret3, 0, v349) * (u298.Outer * 0.55) + Vector3.new(0, u298.Height + 0.6, 0);
            local v351 = u3.Origin:PointToWorldSpace(v350);
            local math_floor_ret = math.floor(#u303 / 2);
            local v352 = {};
            local v353 = {};

            for i, v in ipairs(u303) do
                if i <= math_floor_ret then
                    table.insert(v352, v);
                else
                    table.insert(v353, v);
                end;
            end;

            placeChain(v352, v338, v351);
            placeChain(v353, v351, v347);
        end;

        if p337 - u336 > 0.35 and math_clamp_ret < 1 then
            u336 = p337;
            sound("ChainRattle", v347, 0.8);
        end;

        if math_clamp_ret < 1 then
            return false;
        end;

        for _, v in ipairs(u299) do
            v:Destroy();
        end;

        for _, v in ipairs(u300) do
            v:Destroy();
        end;

        for _, v in ipairs(u302) do
            v:Destroy();
        end;

        Folder:Destroy();

        return true;
    end;
end;

function u286.Slam(u354) -- Line: 870
    -- upvalues: Color3_fromRGB_ret (copy), toWorld (copy), u3 (ref), ring (copy), emit (copy), sound (copy), LocalPlayer (copy)
    local Spot = u354.Spot;
    local v355 = CFrame.new(toWorld((Vector3.new(Spot.X, 0.12, Spot.Z)))) * CFrame.Angles(0, 0, 1.5707963267948966);
    local Part = Instance.new("Part");
    Part.Name = "Disc";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = Color3_fromRGB_ret or Color3_fromRGB_ret;
    Part.Transparency = 0.5;
    Part.Size = Vector3.new(0.05, 1, 1);
    Part.CFrame = v355;
    Part.Parent = u3 and u3.Folder or workspace;
    Part.Shape = Enum.PartType.Cylinder;
    local u356 = ring(u354.Spot, u354.Radius, 0.5, 0.35, Color3_fromRGB_ret);
    local Facing = u354.Facing;
    local At = u354.At;
    local u357 = u354.At + math.min(0.6, u354.HitAt - u354.At - 0.2);
    local u358 = nil;
    table.insert(u3.Tracks, function(p359) -- Line: 546
        -- upvalues: At (copy), u358 (ref), u3 (ref), u357 (copy), Facing (copy)
        if p359 < At then
            return nil;
        end;

        u358 = u358 or u3.Facing;

        if u357 <= p359 then
            return Facing, true;
        end;

        local math_clamp_ret = math.clamp((p359 - At) / (u357 - At), 0, 1);

        return u358 + ((Facing - u358 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793) * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
    end);

    return function(p360) -- Line: 874
        -- upvalues: u354 (copy), Part (copy), toWorld (ref), emit (ref), sound (ref), LocalPlayer (ref), u3 (ref), u356 (copy)
        if p360 < u354.HitAt then
            local math_clamp_ret = math.clamp((p360 - u354.At) / (u354.HitAt - u354.At), 0, 1);
            local v361 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
            local math_max_ret = math.max(0.2, u354.Radius * v361);
            Part.Size = Vector3.new(0.05, math_max_ret * 2, math_max_ret * 2);
            Part.Transparency = 0.75 - 0.25 * v361;

            return false;
        end;

        local Spot2 = u354.Spot;
        local CFrame_new_ret = CFrame.new(toWorld((Vector3.new(Spot2.X, 0.12, Spot2.Z))));
        emit("Hex.Slam", CFrame_new_ret, 1.3);
        emit("Hex.BileSplash", CFrame_new_ret, 1.2);
        sound("HexRimSlam", CFrame_new_ret.Position, 1.2);
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("HumanoidRootPart");
        end;

        if Character then
            Character = u3.Origin:PointToObjectSpace(Character.Position);
        end;

        local v362 = (Character and (Vector3.new(Character.X, 0, Character.Z) - u354.Spot).Magnitude or 99) < 20 and 1 or 0.4;

        if u3 then
            u3.Shake = {
                Length = 0.35,
                Power = v362,
                Until = workspace:GetServerTimeNow() + 0.35
            };
        end;

        Part:Destroy();

        for _, v in ipairs(u356) do
            v:Destroy();
        end;

        return true;
    end;
end;

local function thrallTemplate() -- Line: 895
    -- upvalues: u3 (ref)
    if not u3 then
        return nil;
    end;

    if u3.ThrallTemplate ~= nil then
        return u3.ThrallTemplate or nil;
    end;

    u3.ThrallTemplate = false;
    local Map = workspace:FindFirstChild("Map");
    local v363 = nil;

    for _, descendant in ipairs((Map or workspace):GetDescendants()) do
        if descendant:IsA("Model") and descendant.Name:match("^StrungThrall") then
            v363 = descendant;
            break;
        end;
    end;

    if not v363 then
        return nil;
    end;

    local v364 = v363:Clone();

    for _, descendant in ipairs(v364:GetDescendants()) do
        if descendant:IsA("BasePart") then
            local v365 = descendant.Name:lower();

            if v365 == "link" or (v365 == "band" or (v365 == "plate" or (v365 == "backplate" or (v365 == "backring" or (v365:find("shackle") or (v365:find("rope") or (v365:find("chain") or v365:find("hook")))))))) then
                descendant:Destroy();
            else
                descendant.Anchored = true;
                descendant.CanCollide = false;
                descendant.CanQuery = false;
                descendant.CanTouch = false;
            end;
        elseif descendant:IsA("Script") or descendant:IsA("LocalScript") then
            descendant:Destroy();
        end;
    end;

    local BoundingBox, v366 = v364:GetBoundingBox();
    local HumanoidRootPart = v364:FindFirstChild("HumanoidRootPart");

    if HumanoidRootPart then
        BoundingBox = CFrame.new(BoundingBox.Position) * (HumanoidRootPart.CFrame - HumanoidRootPart.Position) or BoundingBox;
    end;

    v364:SetAttribute("Height", v366.Y);
    v364:SetAttribute("Depth", (math.min(v366.X, v366.Z)));
    v364:SetAttribute("Offset", BoundingBox:ToObjectSpace(v364:GetPivot()).Position);
    u3.ThrallTemplate = v364;

    return v364;
end;

local CFrame_new_ret = CFrame.new(0, -300, 0);

local function warmThralls() -- Line: 942
    -- upvalues: thrallTemplate (copy), u3 (ref), CFrame_new_ret (copy)
    local v367 = thrallTemplate();

    if not v367 then
        return;
    end;

    u3.ThrallPool = u3.ThrallPool or {};
    local v368 = u3;

    for i = 1, 10 do
        if u3 ~= v368 then
            return;
        end;

        local v369 = v367:Clone();
        v369:PivotTo(CFrame_new_ret);
        v369.Parent = v368.Folder;
        table.insert(v368.ThrallPool, v369);
        task.wait();
        local _ = i;
    end;
end;

local function thrallModel() -- Line: 961
    -- upvalues: u3 (ref), thrallTemplate (copy)
    local ThrallPool = u3.ThrallPool;

    if ThrallPool then
        ThrallPool = table.remove(ThrallPool);
    end;

    if ThrallPool and ThrallPool.Parent then
        return ThrallPool;
    end;

    local v370 = thrallTemplate();

    if not v370 then
        return nil;
    end;

    local v371 = v370:Clone();
    v371.Parent = u3.Folder;

    return v371;
end;

local function recycleThrall(p372) -- Line: 976
    -- upvalues: u3 (ref), CFrame_new_ret (copy)
    if not (u3 and (u3.ThrallPool and p372.Parent)) then
        p372:Destroy();

        return;
    end;

    p372:PivotTo(CFrame_new_ret);
    table.insert(u3.ThrallPool, p372);
end;

function u286.Rain(u373) -- Line: 985
    -- upvalues: Color3_fromRGB_ret (copy), toWorld (copy), u3 (ref), ring (copy), thrallTemplate (copy), sound (copy), emit (copy), RunService (copy), CFrame_new_ret (copy)
    local u374 = {};
    local u375 = {};

    for _, v in ipairs(u373.Circles) do
        local v376 = CFrame.new(toWorld((Vector3.new(v.X, 0.12, v.Z)))) * CFrame.Angles(0, 0, 1.5707963267948966);
        local Part = Instance.new("Part");
        Part.Name = "Disc";
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.Neon;
        Part.Color = Color3_fromRGB_ret or Color3_fromRGB_ret;
        Part.Transparency = 0.5;
        Part.Size = Vector3.new(0.05, 0.8, 0.8);
        Part.CFrame = v376;
        Part.Parent = u3 and u3.Folder or workspace;
        Part.Shape = Enum.PartType.Cylinder;
        table.insert(u375, Part);

        for _, v2 in ipairs((ring(v, u373.Size, 0.4, 0.35, Color3_fromRGB_ret))) do
            table.insert(u374, v2);
        end;
    end;

    local u377 = {};

    for i, v in ipairs(u373.Circles) do
        local task_delay = task.delay;
        local v378 = u373.HitAt - u373.Fall - workspace:GetServerTimeNow() - 0.05;
        task_delay(math.max(0, v378), function() -- Line: 996
            -- upvalues: u3 (ref), thrallTemplate (ref), u377 (copy), i (copy), v (copy)
            if not u3 then
                return;
            end;

            local ThrallPool = u3.ThrallPool;

            if ThrallPool then
                ThrallPool = table.remove(ThrallPool);
            end;

            if not (ThrallPool and ThrallPool.Parent) then
                local v379 = thrallTemplate();

                if v379 then
                    ThrallPool = v379:Clone();
                    ThrallPool.Parent = u3.Folder;
                else
                    ThrallPool = nil;
                end;
            end;

            if ThrallPool then
                u377[i] = {
                    Model = ThrallPool,
                    Spot = v,
                    Height = ThrallPool:GetAttribute("Height") or 5,
                    Depth = ThrallPool:GetAttribute("Depth") or 1.5,
                    Offset = ThrallPool:GetAttribute("Offset") or Vector3.new(0, 0, 0),
                    Yaw = math.random() * 3.141592653589793 * 2
                };
            end;
        end);
    end;

    for i, v in ipairs(u373.Circles) do
        local v380 = u373.HitAt - 0.43 + (i - 1) * 0.03;
        local u381 = u3.Origin:PointToWorldSpace(v);
        local u382 = i == 1 and 1 or 0.75;
        local task_delay = task.delay;
        local v383 = v380 - workspace:GetServerTimeNow();
        local math_max_ret = math.max(0, v383);
        local u384 = "HexBodyDrop";
        task_delay(math_max_ret, function() -- Line: 229
            -- upvalues: u3 (ref), sound (ref), u384 (copy), u381 (copy), u382 (copy)
            if u3 then
                sound(u384, u381, u382);
            end;
        end);
    end;

    return function(p385) -- Line: 1009
        -- upvalues: u373 (copy), u375 (copy), u377 (copy), toWorld (ref), emit (ref), RunService (ref), u3 (ref), CFrame_new_ret (ref), u374 (copy)
        local math_clamp_ret = math.clamp((p385 - u373.At) / (u373.HitAt - u373.At), 0, 1);
        local v386 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);

        for _, v in ipairs(u375) do
            if v.Parent then
                local math_max_ret = math.max(0.2, u373.Size * v386);
                v.Size = Vector3.new(0.05, math_max_ret * 2, math_max_ret * 2);
                v.Transparency = 0.75 - 0.25 * v386;
            end;
        end;

        local v387 = u373.HitAt - u373.Fall;

        for _, v in pairs(u377) do
            if v.Model.Parent and not v.Landed then
                local math_clamp_ret2 = math.clamp((p385 - v387) / u373.Fall, 0, 1);
                local v388 = CFrame.new(toWorld(v.Spot + Vector3.new(0, (1 - math_clamp_ret2 * math_clamp_ret2) * 70 + v.Height / 2, 0))) * CFrame.Angles(0, v.Yaw, 0) * CFrame.Angles(math.sin(math_clamp_ret2 * 9) * 0.15 * (1 - math_clamp_ret2), 0, 0);
                v.Model:PivotTo(v388 * CFrame.new(v.Offset));
            end;
        end;

        if u373.HitAt > p385 then
            return false;
        end;

        for _, v in ipairs(u373.Circles) do
            emit("Hex.Slam", CFrame.new(toWorld((Vector3.new(v.X, 0.12, v.Z)))), 0.8);
            emit("Hex.BileSplash", CFrame.new(toWorld((Vector3.new(v.X, 0.12, v.Z)))), 0.9);
        end;

        for _, v in pairs(u377) do
            local Model = v.Model;
            v.Landed = true;
            local os_clock_ret = os.clock();
            local u389 = nil;
            u389 = RunService.RenderStepped:Connect(function() -- Line: 1037
                -- upvalues: Model (copy), u3 (ref), u389 (ref), os_clock_ret (copy), v (copy), toWorld (ref)
                if not (Model.Parent and u3) then
                    u389:Disconnect();

                    return;
                end;

                local v390 = (os.clock() - os_clock_ret) / 0.35;
                local math_clamp_ret2 = math.clamp(v390, 0, 1);
                local v391 = math_clamp_ret2 * math_clamp_ret2;
                local v392 = v391 * 3.141592653589793 / 2;
                local v393 = v.Height / 2 * math.cos(v392) + v.Depth / 2 * math.sin(v392);
                Model:PivotTo(CFrame.new(toWorld(v.Spot + Vector3.new(0, v393, 0))) * CFrame.Angles(0, v.Yaw, 0) * CFrame.Angles(-v392, 0, 0) * CFrame.new(v.Offset));

                if v391 >= 1 then
                    u389:Disconnect();
                end;
            end);
            task.delay(1.6, function() -- Line: 1052
                -- upvalues: Model (copy), emit (ref), u3 (ref), CFrame_new_ret (ref)
                if Model.Parent then
                    emit("Hex.Death", CFrame.new(Model:GetPivot().Position), 0.4);
                    local v394 = Model;

                    if u3 and (u3.ThrallPool and v394.Parent) then
                        v394:PivotTo(CFrame_new_ret);
                        table.insert(u3.ThrallPool, v394);

                        return;
                    end;

                    v394:Destroy();
                end;
            end);
        end;

        if u3 then
            u3.Shake = {
                Power = 0.5,
                Length = 0.3,
                Until = workspace:GetServerTimeNow() + 0.3
            };
        end;

        for _, v in ipairs(u375) do
            v:Destroy();
        end;

        for _, v in ipairs(u374) do
            v:Destroy();
        end;

        return true;
    end;
end;

local function leverModel(p395) -- Line: 1068
    local Map = workspace:FindFirstChild("Map");

    if Map then
        Map = Map:FindFirstChild("WellPhase", true);
    end;

    if Map then
        Map = Map:FindFirstChild("Lever" .. p395);
    end;

    return Map;
end;

local function leverMarker(p396, p397) -- Line: 1074
    -- upvalues: Color3_fromRGB_ret (copy), u3 (ref), toWorld (copy), Color3_fromRGB_ret2 (copy)
    local CFrame_new_ret2 = CFrame.new(p397 + Vector3.new(0, 30, 0));
    local Part = Instance.new("Part");
    Part.Name = "Column";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = Color3_fromRGB_ret;
    Part.Transparency = 0.8;
    Part.Size = Vector3.new(1.2, 60, 1.2);
    Part.CFrame = CFrame_new_ret2;
    Part.Parent = u3 and u3.Folder or workspace;
    local v398 = u3.Origin:PointToObjectSpace(p397) * Vector3.new(1, 0, 1);
    local v399 = CFrame.new(toWorld((Vector3.new(v398.X, 0.12, v398.Z)))) * CFrame.Angles(0, 0, 1.5707963267948966);
    local Part2 = Instance.new("Part");
    Part2.Name = "Disc";
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanQuery = false;
    Part2.CanTouch = false;
    Part2.CastShadow = false;
    Part2.Material = Enum.Material.Neon;
    Part2.Color = Color3_fromRGB_ret or Color3_fromRGB_ret;
    Part2.Transparency = 0.65;
    Part2.Size = Vector3.new(0.05, 8, 8);
    Part2.CFrame = v399;
    Part2.Parent = u3 and u3.Folder or workspace;
    Part2.Shape = Enum.PartType.Cylinder;
    local Map = workspace:FindFirstChild("Map");

    if Map then
        Map = Map:FindFirstChild("WellPhase", true);
    end;

    if Map then
        Map = Map:FindFirstChild("Lever" .. p396);
    end;

    local v400;

    if Map then
        v400 = Instance.new("Highlight");
        v400.FillColor = Color3_fromRGB_ret;
        v400.OutlineColor = Color3_fromRGB_ret2;
        v400.FillTransparency = 0.4;
        v400.OutlineTransparency = 0;
        v400.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
        v400.Adornee = Map;
        v400.Parent = u3.Folder;
    else
        v400 = nil;
    end;

    u3.Markers[p396] = {
        Column = Part,
        Glow = Part2,
        Highlight = v400,
        Spot = p397
    };
end;

local function clearMarker(p401) -- Line: 1092
    -- upvalues: u3 (ref)
    local v402 = u3.Markers[p401];

    if v402 then
        v402.Column:Destroy();
        v402.Glow:Destroy();

        if v402.Highlight then
            v402.Highlight:Destroy();
        end;

        u3.Markers[p401] = nil;
    end;
end;

local function buildHud() -- Line: 1104
    -- upvalues: LocalPlayer (copy), u3 (ref)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "HexWellHud";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.DisplayOrder = 20;
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");
    local v403 = game.ReplicatedStorage.Storage.UI.HexCueTemplate:Clone();
    v403.Name = "Prompt";
    v403.Visible = false;
    v403.Parent = ScreenGui;
    u3.Hud = ScreenGui;
    u3.Prompt = v403;
end;

local function cameraFrame() -- Line: 1119
    -- upvalues: LocalPlayer (copy), u3 (ref)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Character = LocalPlayer.Character;
    local v404;

    if Character then
        v404 = Character:FindFirstChild("HumanoidRootPart");
    else
        v404 = Character;
    end;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    local v405 = u3.Origin:PointToWorldSpace(u3.Centre);
    local v406;

    if v404 and (Character and Character.Health > 0) then
        local v407 = v404.Position - v405;
        local Vector3_new_ret = Vector3.new(v407.X, 0, v407.Z);
        local v408 = u3.Radius * u3.CameraReach;

        if v408 < Vector3_new_ret.Magnitude then
            Vector3_new_ret = Vector3_new_ret.Unit * v408;
        end;

        local v409 = v405 + Vector3_new_ret + Vector3.new(0, v404.Position.Y - v405.Y, 0);
        v406 = CFrame.lookAt(v409 + u3.CameraOffset, v409 + u3.CameraLook);
    else
        v406 = CFrame.lookAt(v405 + u3.Overview, v405);
    end;

    return v406, workspace_CurrentCamera;
end;

local function stepCamera(p410) -- Line: 1141
    -- upvalues: u3 (ref), cameraFrame (copy)
    if not u3 then
        return;
    end;

    local v411, v412 = cameraFrame();
    local v413 = (u3.CameraCf or v411):Lerp(v411, 1 - math.exp(-u3.CameraEase * p410));
    u3.CameraCf = v413;
    local Shake = u3.Shake;

    if Shake and workspace:GetServerTimeNow() < Shake.Until then
        local v414 = (Shake.Until - workspace:GetServerTimeNow()) / Shake.Length;
        local v415 = Shake.Power * v414;
        v413 = v413 * CFrame.new((math.random() - 0.5) * v415, (math.random() - 0.5) * v415, 0);
    end;

    v412.CameraType = Enum.CameraType.Scriptable;
    v412.CFrame = v413;
end;

local function stepWorld() -- Line: 1161
    -- upvalues: u3 (ref), checkHits (copy), hud (copy), LocalPlayer (copy), sound (copy), endMusic (copy), emit (copy)
    if not u3 then
        return;
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();
    local success, result = pcall(checkHits, ServerTimeNow);

    if not success then
        warn("[WellFX] hit check: " .. tostring(result));
    end;

    local Facing = u3.Facing;
    local v416 = {};

    for _, v in ipairs(u3.Tracks) do
        local v417, v418 = v(ServerTimeNow);
        Facing = v417 or Facing;

        if not v418 then
            table.insert(v416, v);
        end;
    end;

    u3.Tracks = v416;
    u3.Facing = Facing;

    if u3.Boss and (u3.Boss.Parent and (u3.BossHome and not u3.Dropped)) then
        local Origin = u3.Origin;
        u3.Boss:PivotTo(Origin * CFrame.Angles(0, -Facing, 0) * Origin:ToObjectSpace(u3.BossHome));
    end;

    local v419 = {};

    for _, v in ipairs(u3.Visuals) do
        local success2, result2 = pcall(v, ServerTimeNow);

        if success2 and not result2 then
            table.insert(v419, v);
        elseif not success2 then
            warn("[WellFX] " .. tostring(result2));
        end;
    end;

    u3.Visuals = v419;

    if ServerTimeNow - (u3.HudAt or 0) > 0.2 then
        u3.HudAt = ServerTimeNow;
        hud(true);
    end;

    if u3.PromptUntil and u3.PromptUntil < ServerTimeNow then
        u3.PromptUntil = nil;
        u3.Prompt.Visible = false;
    end;

    for _, v in pairs(u3.Markers) do
        local v420 = math.sin(ServerTimeNow * 5) * 0.5 + 0.5;
        v.Column.Transparency = 0.82 - v420 * 0.1;

        if v.Highlight then
            v.Highlight.FillTransparency = 0.55 - v420 * 0.3;
        end;
    end;

    local Character = LocalPlayer.Character;

    if Character then
        Character = Character:FindFirstChildOfClass("Humanoid");
    end;

    if Character then
        local Shake = u3.Shake;

        if Shake and ServerTimeNow < Shake.Until then
            local v421 = Shake.Power * (Shake.Until - ServerTimeNow) / Shake.Length;
            local v422 = (math.random() - 0.5) * v421;
            local v423 = (math.random() - 0.5) * v421;
            Character.CameraOffset = Vector3.new(v422, v423, 0);
        elseif Character.CameraOffset ~= Vector3.new(0, 0, 0) then
            Character.CameraOffset = Vector3.new(0, 0, 0);
        end;
    end;

    if u3.Drop then
        local Drop = u3.Drop;

        if Drop.At <= ServerTimeNow and (u3.Seal and (u3.Seal.Parent and Drop.Home)) then
            local Home = Drop.Home;
            local v424 = Drop.HeadY or Home.Position.Y;
            local v425, v426;

            if ServerTimeNow < Drop.Impact then
                local math_clamp_ret = math.clamp((ServerTimeNow - Drop.At) / Drop.Fall, 0, 1);
                v425 = Home.Position.Y + (v424 - Home.Position.Y) * math_clamp_ret * math_clamp_ret;
                v426 = math_clamp_ret * 0.4;
            else
                local v427 = ServerTimeNow - Drop.Impact;
                local v428 = { 0, 0.07, 0.3, 0.8, 1.4, 1.75 };
                local v429 = { 0, -5.1, -7.6, -15.6, -23.6, -27.6 };
                local v430 = v429[#v429];

                for i = 1, #v428 - 1 do
                    if v427 <= v428[i + 1] then
                        v430 = v429[i] + (v429[i + 1] - v429[i]) * ((v427 - v428[i]) / (v428[i + 1] - v428[i]));
                        break;
                    end;

                    local _ = i;
                end;

                v425 = math.max(Drop.To or (-1 / 0), v424 + v430);
                v426 = math.min(1, 0.4 + v427 * 0.8);
            end;

            local v431 = Home.Rotation:Lerp(Drop.Flat or Home.Rotation, v426);
            u3.Seal:PivotTo(CFrame.new(Home.Position.X, v425, Home.Position.Z) * v431);
        end;

        if Drop.Impact <= ServerTimeNow and not Drop.Landed then
            Drop.Landed = true;

            if u3 then
                u3.Shake = {
                    Power = 2.2,
                    Length = 1.2,
                    Until = workspace:GetServerTimeNow() + 1.2
                };
            end;

            sound("HexMawBoom", u3.Origin.Position, 1.4);
            sound("HexLand", u3.Origin.Position, 1.6);
            sound("HexSinkGrind", u3.Origin.Position, 1.3);
            endMusic();
            emit("Hex.Death", u3.Origin * CFrame.new(0, 6, 0), 2);
            emit("Hex.RoarGround", u3.Origin * CFrame.new(0, 0.5, 0), 2);
            emit("Hex.Slam", u3.Origin * CFrame.new(0, 4, 0), 2.6);
        end;
    end;
end;

local function begin(p432, u433) -- Line: 1265
    -- upvalues: u3 (ref), u1 (copy), LocalPlayer (copy), buildHud (copy), hud (copy), warmThralls (copy), phaseMusic (copy), u4 (ref), grabMusic (copy), keepMusic (copy), RunService (copy), stepWorld (copy), sound (copy)
    if u3 then
        u1.Cleanup();
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "WellFX";
    Folder.Parent = workspace;
    local Map = workspace:FindFirstChild("Map");

    if Map then
        Map = Map:FindFirstChild("WellSeal", true);
    end;

    local v434 = {
        Facing = 0,
        Count = 0,
        Folder = Folder,
        Origin = u433.Origin,
        Times = u433.Times,
        Boss = u433.Boss
    };
    local v435 = u433.Boss and u433.Boss:GetPivot();
    v434.BossHome = v435;
    v434.Centre = u433.Centre;
    v434.Radius = u433.Radius;
    v434.CameraOffset = u433.CameraOffset;
    v434.CameraLook = u433.CameraLook;
    v434.CameraEase = u433.CameraEase;
    v434.CameraReach = u433.CameraReach;
    v434.Overview = u433.Overview;
    v434.Tracks = {};
    v434.Visuals = {};
    v434.Markers = {};
    v434.Checks = {};
    v434.Seal = Map;
    v434.Fov = workspace.CurrentCamera.FieldOfView;
    v434.Zoom = LocalPlayer.CameraMaxZoomDistance;
    v434.Fx = p432;
    u3 = v434;
    buildHud();
    hud(true);
    task.defer(warmThralls);

    if not (phaseMusic() or u4) then
        grabMusic();
    end;

    keepMusic();
    task.spawn(function() -- Line: 1305
        -- upvalues: u3 (ref), keepMusic (ref)
        local v436 = u3;

        while u3 == v436 and not v436.Dropped do
            keepMusic();
            task.wait(0.5);
        end;
    end);
    local ClientHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
    pcall(ClientHandler.LockControls, ClientHandler, true);
    RunService:BindToRenderStep("HexWellFacing", Enum.RenderPriority.First.Value, stepWorld);
    local workspace_CurrentCamera = workspace.CurrentCamera;
    u3.Zoom = LocalPlayer.CameraMaxZoomDistance;
    LocalPlayer.CameraMaxZoomDistance = math.min(u3.Zoom, u433.Zoom or 18);
    local v437 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");
    workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;

    if v437 then
        workspace_CurrentCamera.CameraSubject = v437;
    end;

    local task_delay = task.delay;
    local v438 = u433.Times.Reveal - workspace:GetServerTimeNow();
    task_delay(math.max(0, v438), function() -- Line: 1323
        -- upvalues: u3 (ref), LocalPlayer (ref), sound (ref)
        if u3 then
            local UIHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).UIHandler;

            if UIHandler then
                local u439 = false;
                task.spawn(function() -- Line: 304
                    -- upvalues: UIHandler (copy), u439 (copy)
                    pcall(UIHandler.HandleTransitionFade, UIHandler, u439);
                end);
            end;

            local v440 = u3.Boss and u3.Boss:FindFirstChild("Head");
            sound("HexMawRoar", v440, 1);

            if not u3 then
                return;
            end;

            u3.Shake = {
                Power = 1,
                Length = 0.8,
                Until = workspace:GetServerTimeNow() + 0.8
            };
        end;
    end);
    task.spawn(function() -- Line: 1330
        -- upvalues: u3 (ref), u433 (copy), ClientHandler (copy)
        while u3 and workspace:GetServerTimeNow() < u433.Times.Control do
            task.wait(0.05);
        end;

        if u3 then
            pcall(ClientHandler.LockControls, ClientHandler, false);
        end;
    end);
end;

local Font_new_ret = Font.new("rbxasset://fonts/families/GrenzeGotisch.json", Enum.FontWeight.Heavy);

local function victory(u441) -- Line: 1342
    -- upvalues: LocalPlayer (copy), Color3_fromRGB_ret (copy), Font_new_ret (copy), Color3_fromRGB_ret3 (copy), sound (copy), TweenService (copy), Debris (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "HexVictory";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.DisplayOrder = 60;
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global;
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");
    local Frame = Instance.new("Frame");
    Frame.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame.Position = UDim2.fromScale(0.5, 0.46);
    Frame.Size = UDim2.fromScale(1, 0.22);
    Frame.BackgroundTransparency = 1;
    Frame.Parent = ScreenGui;
    local Frame2 = Instance.new("Frame");
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.fromScale(0.5, 0.5);
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.BackgroundColor3 = Color3.fromRGB(6, 8, 5);
    Frame2.BackgroundTransparency = 1;
    Frame2.BorderSizePixel = 0;
    Frame2.ZIndex = 3;
    Frame2.Parent = Frame;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.2, 0.25),
        NumberSequenceKeypoint.new(0.8, 0.25),
        NumberSequenceKeypoint.new(1, 1)
    });
    UIGradient.Parent = Frame2;
    local u442 = {};

    for _, v in { 0, 1 } do
        local Frame3 = Instance.new("Frame");
        Frame3.AnchorPoint = Vector2.new(0.5, v);
        Frame3.Position = UDim2.fromScale(0.5, v);
        Frame3.Size = UDim2.new(0.7, 0, 0, 2);
        Frame3.BackgroundColor3 = Color3_fromRGB_ret;
        Frame3.BackgroundTransparency = 1;
        Frame3.BorderSizePixel = 0;
        Frame3.ZIndex = 4;
        Frame3.Parent = Frame2;
        local UIGradient2 = Instance.new("UIGradient");
        UIGradient2.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) });
        UIGradient2.Parent = Frame3;
        table.insert(u442, Frame3);
    end;

    local UIScale = Instance.new("UIScale");
    UIScale.Scale = 0.94;
    UIScale.Parent = Frame;

    local function label(p443, p444, p445) -- Line: 1387
        -- upvalues: Font_new_ret (ref), u441 (copy), Frame (copy)
        local TextLabel = Instance.new("TextLabel");
        TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        TextLabel.Position = UDim2.new(0.5, p444, 0.5, p444);
        TextLabel.Size = UDim2.fromScale(1, 1);
        TextLabel.BackgroundTransparency = 1;
        TextLabel.FontFace = Font_new_ret;
        TextLabel.Text = string.upper(u441);
        TextLabel.TextColor3 = p443;
        TextLabel.TextSize = 96;
        TextLabel.TextTransparency = 1;
        TextLabel.ZIndex = p445;
        TextLabel.Parent = Frame;

        return TextLabel;
    end;

    local u446 = label(Color3.new(0, 0, 0), 4, 5);
    local u447 = label(Color3_fromRGB_ret, 0, 7);
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret3;
    UIStroke.Thickness = 2;
    UIStroke.Transparency = 1;
    UIStroke.Parent = u447;
    local math_max_ret = math.max(workspace.CurrentCamera.ViewportSize.Y / 720, 0.6);

    for _, v in { u446, u447 } do
        local UIScale2 = Instance.new("UIScale");
        UIScale2.Scale = math_max_ret;
        UIScale2.Parent = v;
    end;

    sound("VictorySting", workspace.CurrentCamera, 1);
    local TweenInfo_new_ret = TweenInfo.new(0.9, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    TweenService:Create(Frame2, TweenInfo_new_ret, {
        BackgroundTransparency = 0
    }):Play();

    for _, v in u442 do
        TweenService:Create(v, TweenInfo_new_ret, {
            BackgroundTransparency = 0.2
        }):Play();
    end;

    TweenService:Create(u447, TweenInfo_new_ret, {
        TextTransparency = 0
    }):Play();
    TweenService:Create(u446, TweenInfo_new_ret, {
        TextTransparency = 0.45
    }):Play();
    TweenService:Create(UIStroke, TweenInfo_new_ret, {
        Transparency = 0.3
    }):Play();
    TweenService:Create(UIScale, TweenInfo.new(5.2, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        Scale = 1.04
    }):Play();
    task.delay(3.8, function() -- Line: 1426
        -- upvalues: TweenService (ref), Frame2 (copy), u442 (copy), u447 (copy), u446 (copy), UIStroke (copy)
        local TweenInfo_new_ret2 = TweenInfo.new(1.4, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        TweenService:Create(Frame2, TweenInfo_new_ret2, {
            BackgroundTransparency = 1
        }):Play();

        for _, v in u442 do
            TweenService:Create(v, TweenInfo_new_ret2, {
                BackgroundTransparency = 1
            }):Play();
        end;

        TweenService:Create(u447, TweenInfo_new_ret2, {
            TextTransparency = 1
        }):Play();
        TweenService:Create(u446, TweenInfo_new_ret2, {
            TextTransparency = 1
        }):Play();
        TweenService:Create(UIStroke, TweenInfo_new_ret2, {
            Transparency = 1
        }):Play();
    end);
    Debris:AddItem(ScreenGui, 5.6);
end;

u1.Victory = victory;
local u448 = 0;

local function leave() -- Line: 1444
    -- upvalues: u3 (ref), u1 (copy), LocalPlayer (copy)
    local u449;

    if u3 == nil then
        u449 = false;
    else
        u449 = u3.Dropped == true;
    end;

    u1.Cleanup();
    local ClientHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
    task.spawn(function() -- Line: 1448
        -- upvalues: ClientHandler (copy), u449 (copy), LocalPlayer (ref)
        task.wait(0.2);
        pcall(ClientHandler.RefreshStageCamera, ClientHandler, 0.01);

        if u449 then
            local os_clock_ret = os.clock();

            while ClientHandler.State == "Game" and os.clock() - os_clock_ret < 8 do
                task.wait(0.1);
            end;

            task.wait(0.35);
        else
            task.wait(0.15);
        end;

        local UIHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).UIHandler;

        if UIHandler then
            local u450 = false;
            task.spawn(function() -- Line: 304
                -- upvalues: UIHandler (copy), u450 (copy)
                pcall(UIHandler.HandleTransitionFade, UIHandler, u450);
            end);
        end;
    end);
end;

function u1.Handle(p451, p452, p453) -- Line: 1464
    -- upvalues: u448 (ref), u3 (ref), u1 (copy), LocalPlayer (copy), grabMusic (copy), keepMusic (copy), sound (copy), emit (copy), victory (copy), begin (copy), u286 (copy), leverMarker (copy)
    if p452 ~= "Exit" then
        if p452 == "Roar" then
            grabMusic();
            keepMusic();
            local v454 = p453.Boss and p453.Boss:FindFirstChild("Head");

            if v454 then
                sound("HexMawRoar", v454, 1.2);
                emit("Hex.Roar", v454.CFrame * CFrame.new(0, 0, -6), 1.6);

                return;
            end;
        else
            if p452 == "Cover" then
                local UIHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).UIHandler;

                if UIHandler then
                    local u455 = true;
                    task.spawn(function() -- Line: 304
                        -- upvalues: UIHandler (copy), u455 (copy)
                        pcall(UIHandler.HandleTransitionFade, UIHandler, u455);
                    end);
                end;

                u448 = u448 + 1;
                local u456 = u448;
                task.delay(8, function() -- Line: 1482
                    -- upvalues: u448 (ref), u456 (copy), u3 (ref), u1 (ref), LocalPlayer (ref)
                    if u448 == u456 then
                        warn("[WellFX] no Intro or Exit after Cover, lifting");
                        local u457;

                        if u3 == nil then
                            u457 = false;
                        else
                            u457 = u3.Dropped == true;
                        end;

                        u1.Cleanup();
                        local ClientHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
                        task.spawn(function() -- Line: 1448
                            -- upvalues: ClientHandler (copy), u457 (copy), LocalPlayer (ref)
                            task.wait(0.2);
                            pcall(ClientHandler.RefreshStageCamera, ClientHandler, 0.01);

                            if u457 then
                                local os_clock_ret = os.clock();

                                while ClientHandler.State == "Game" and os.clock() - os_clock_ret < 8 do
                                    task.wait(0.1);
                                end;

                                task.wait(0.35);
                            else
                                task.wait(0.15);
                            end;

                            local UIHandler2 = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).UIHandler;

                            if UIHandler2 then
                                local u458 = false;
                                task.spawn(function() -- Line: 304
                                    -- upvalues: UIHandler2 (copy), u458 (copy)
                                    pcall(UIHandler2.HandleTransitionFade, UIHandler2, u458);
                                end);
                            end;
                        end);
                    end;
                end);

                return;
            end;

            if p452 == "Card" then
                task.spawn(victory, p453 and p453.Title or "Victory");

                return;
            end;

            if p452 == "Intro" then
                u448 = u448 + 1;
                begin(p451, p453);

                return;
            end;

            if not u3 then
                return;
            end;

            if p452 == "Hazard" then
                if type(p453.Id) == "number" and type(p453.HitAt) == "number" then
                    table.insert(u3.Checks, {
                        Info = p453,
                        Memo = {}
                    });
                end;

                local v459 = u286[p453.Kind];
                sound("HexWarn", workspace.CurrentCamera, 0.8);

                if v459 then
                    local success, result = pcall(v459, p453);

                    if success and result then
                        table.insert(u3.Visuals, result);

                        return;
                    end;

                    if not success then
                        warn("[WellFX] draw " .. tostring(p453.Kind) .. ": " .. tostring(result));

                        return;
                    end;
                end;
            elseif p452 == "Lever" then
                if p453.State == "Lit" then
                    leverMarker(p453.Index, p453.Spot);
                    u3.LeverSpots = u3.LeverSpots or {};
                    u3.LeverSpots[p453.Index] = p453.Spot;
                    sound("HexChainHoist", p453.Spot, 1.4);
                    sound("ChainRattle", p453.Spot, 1.2);

                    return;
                end;

                if p453.State == "Pulled" then
                    local Index = p453.Index;
                    local v460 = u3.Markers[Index];

                    if v460 then
                        v460.Column:Destroy();
                        v460.Glow:Destroy();

                        if v460.Highlight then
                            v460.Highlight:Destroy();
                        end;

                        u3.Markers[Index] = nil;
                    end;

                    u3.Count = p453.Count;
                    local v461 = u3.LeverSpots and u3.LeverSpots[p453.Index];
                    local v462 = p453.By and p453.By:FindFirstChild("HumanoidRootPart");
                    sound("HexLeverClunk", v461 or (v462 and v462.Position or u3.Origin.Position), 1.3);
                    local v463 = u3.Origin.Position + Vector3.new(0, 34, 0);
                    sound("ChainSnap", v463, 1.4);
                    sound("HexChainBreak", v463, 0.9);

                    if not u3 then
                        return;
                    end;

                    u3.Shake = {
                        Power = 0.6,
                        Length = 0.4,
                        Until = workspace:GetServerTimeNow() + 0.4
                    };

                    return;
                end;
            elseif p452 == "Hit" then
                local Hero = p453.Hero;

                if Hero == LocalPlayer.Character then
                    local v464 = p453.Kind == "Slam" and 1.2 or 0.8;

                    if u3 then
                        u3.Shake = {
                            Length = 0.35,
                            Power = v464,
                            Until = workspace:GetServerTimeNow() + 0.35
                        };
                    end;

                    local HumanoidRootPart = Hero:FindFirstChild("HumanoidRootPart");

                    if HumanoidRootPart then
                        local v465 = HumanoidRootPart.Position - u3.Origin.Position;
                        local Vector3_new_ret = Vector3.new(v465.X, 0, v465.Z);
                        HumanoidRootPart:ApplyImpulse(((Vector3_new_ret.Magnitude > 0.1 and Vector3_new_ret.Unit or Vector3.new(0, 0, 1)) * 45 + Vector3.new(0, 30, 0)) * HumanoidRootPart.AssemblyMass);
                    end;
                end;

                if Hero then
                    sound(p453.Kind == "Flame" and "HexBurn" or "HexLand", Hero:FindFirstChild("HumanoidRootPart"), 1);
                    emit(p453.Kind == "Flame" and "Hex.FlameBurst" or "Hex.Hit", Hero:GetPivot(), 1);

                    return;
                end;
            else
                if p452 == "Drop" then
                    u3.Dropped = true;

                    for i in pairs(u3.Markers) do
                        local v466 = u3.Markers[i];

                        if v466 then
                            v466.Column:Destroy();
                            v466.Glow:Destroy();

                            if v466.Highlight then
                                v466.Highlight:Destroy();
                            end;

                            u3.Markers[i] = nil;
                        end;
                    end;

                    for _, v in ipairs(u3.Visuals) do
                        pcall(v, (1 / 0));
                    end;

                    u3.Visuals = {};
                    u3.Drop = {
                        At = p453.At,
                        Impact = p453.Impact,
                        Fall = p453.Fall,
                        Home = p453.Home,
                        To = p453.To,
                        HeadY = p453.HeadY,
                        Flat = p453.Flat
                    };
                    sound("HexChainBreak", u3.Origin.Position + Vector3.new(0, 34, 0), 1.4);
                    sound("ChainSnap", u3.Origin.Position + Vector3.new(0, 34, 0), 1.4);

                    if not u3 then
                        return;
                    end;

                    u3.Shake = {
                        Power = 0.8,
                        Length = 0.5,
                        Until = workspace:GetServerTimeNow() + 0.5
                    };

                    return;
                end;

                if p452 == "Victory" then
                    task.spawn(victory, p453.Title or "Maw Shut");
                end;
            end;
        end;

        return;
    end;

    u448 = u448 + 1;
    local u467;

    if u3 == nil then
        u467 = false;
    else
        u467 = u3.Dropped == true;
    end;

    u1.Cleanup();
    local ClientHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
    task.spawn(function() -- Line: 1448
        -- upvalues: ClientHandler (copy), u467 (copy), LocalPlayer (ref)
        task.wait(0.2);
        pcall(ClientHandler.RefreshStageCamera, ClientHandler, 0.01);

        if u467 then
            local os_clock_ret = os.clock();

            while ClientHandler.State == "Game" and os.clock() - os_clock_ret < 8 do
                task.wait(0.1);
            end;

            task.wait(0.35);
        else
            task.wait(0.15);
        end;

        local UIHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).UIHandler;

        if UIHandler then
            local u468 = false;
            task.spawn(function() -- Line: 304
                -- upvalues: UIHandler (copy), u468 (copy)
                pcall(UIHandler.HandleTransitionFade, UIHandler, u468);
            end);
        end;
    end);
end;

function u1.Cleanup() -- Line: 1561
    -- upvalues: RunService (copy), u1 (copy), u3 (ref), hud (copy), LocalPlayer (copy)
    pcall(function() -- Line: 1562
        -- upvalues: RunService (ref)
        RunService:UnbindFromRenderStep("HexWellCamera");
    end);
    pcall(function() -- Line: 1565
        -- upvalues: RunService (ref)
        RunService:UnbindFromRenderStep("HexWellFacing");
    end);
    local success, result = pcall(u1.Teardown);

    if not success then
        warn("[WellFX] " .. tostring(result));
    end;

    u3 = nil;
    hud(false);
    local ClientHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
    pcall(ClientHandler.LockControls, ClientHandler, true);
end;

function u1.Teardown() -- Line: 1578
    -- upvalues: u3 (ref), LocalPlayer (copy)
    if u3 then
        for _, v in ipairs(u3.Loops or {}) do
            if v.Parent then
                v:Destroy();
            end;
        end;

        if u3.Boss and (u3.Boss.Parent and (u3.BossHome and not u3.Dropped)) then
            u3.Boss:PivotTo(u3.BossHome);
        end;

        if u3.Hud then
            u3.Hud:Destroy();
        end;

        if u3.Zoom then
            LocalPlayer.CameraMaxZoomDistance = u3.Zoom;
        end;

        local v469 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");

        if v469 then
            v469.CameraOffset = Vector3.new(0, 0, 0);
        end;

        u3.Folder:Destroy();
        workspace.CurrentCamera.FieldOfView = u3.Fov or 70;
    end;
end;

return u1;