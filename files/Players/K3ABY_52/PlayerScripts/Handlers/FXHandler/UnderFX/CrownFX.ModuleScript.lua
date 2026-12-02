-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local SoundService = game:GetService("SoundService");
local Lighting = game:GetService("Lighting");
local LocalPlayer = Players.LocalPlayer;
local FX = game.ReplicatedStorage.Storage.FX;
local u1 = {};
local CoilDriver = require(script.Parent:WaitForChild("CoilDriver"));
local Tells = require(script.Parent:WaitForChild("Tells"));
local CrownTimer = require(script.Parent:WaitForChild("CrownTimer"));
local RealTimeHits = require(game.ReplicatedStorage.Classes:WaitForChild("RealTimeHits"));
local Color3_fromRGB_ret = Color3.fromRGB(184, 244, 104);
local Color3_fromRGB_ret2 = Color3.fromRGB(96, 172, 58);
local Color3_fromRGB_ret3 = Color3.fromRGB(236, 255, 196);
local Color3_fromRGB_ret4 = Color3.fromRGB(250, 240, 255);
local Color3_fromRGB_ret5 = Color3.fromRGB(236, 70, 66);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 226, 190);
local Color3_fromRGB_ret7 = Color3.fromRGB(120, 200, 110);
local Color3_fromRGB_ret8 = Color3.fromRGB(178, 124, 255);
local Color3_fromRGB_ret9 = Color3.fromRGB(214, 196, 255);
local Color3_fromRGB_ret10 = Color3.fromRGB(92, 58, 140);
local Color3_fromRGB_ret11 = Color3.fromRGB(70, 44, 108);
local Color3_fromRGB_ret12 = Color3.fromRGB(255, 246, 236);
local u2 = {
    SerpentIdle = "rbxassetid://121324369859422",
    SerpentBite = "rbxassetid://133264677265346",
    SerpentHit = "rbxassetid://123021486847839",
    SerpentGaze = "rbxassetid://71936824946872",
    SerpentVenom = "rbxassetid://132284091132529",
    SerpentRise = "rbxassetid://96743269246742"
};
local u3 = {
    SerpentIdle = "rbxassetid://135334415441547",
    SerpentBite = "rbxassetid://122027441138635",
    SerpentHit = "rbxassetid://134396302168439",
    SerpentGaze = "rbxassetid://74455169123924",
    SerpentVenom = "rbxassetid://88686145391209",
    VaelIdle = "rbxassetid://90515196736751",
    VaelBolt = "rbxassetid://78799147338239",
    VaelGaze = "rbxassetid://122172287323615"
};
local Color3_fromRGB_ret13 = Color3.fromRGB(46, 92, 44);
local Color3_fromRGB_ret14 = Color3.fromRGB(58, 94, 64);
local Color3_fromRGB_ret15 = Color3.fromRGB(96, 124, 98);
local Color3_fromRGB_ret16 = Color3.fromRGB(246, 238, 255);
local u4 = { "TurnOrder", "Deck.SkillsCard", "Deck.CommandsCard", "Deck.Hint", "Deck.Back", "Deck.Tile", "Deck.Shade", "Deck.Ornament", "Deck.Panel" };
local u5 = nil;

local function now() -- Line: 97
    return workspace:GetServerTimeNow();
end;

local function client() -- Line: 101
    -- upvalues: LocalPlayer (copy)
    return require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
end;

local function rim(p6, p7, p8) -- Line: 105
    local v9 = math.cos(p6) * p7;
    local v10 = math.sin(p6) * p7;

    return Vector3.new(v9, p8 or 0, v10);
end;

local function ease(p11) -- Line: 109
    local math_clamp_ret = math.clamp(p11, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function easeOut(p12) -- Line: 114
    local math_clamp_ret = math.clamp(p12, 0, 1);

    return 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret);
end;

local function easeBack(p13) -- Line: 119
    local math_clamp_ret = math.clamp(p13, 0, 1);

    return 1 + 2.6 * (math_clamp_ret - 1) ^ 3 + 1.6 * (math_clamp_ret - 1) ^ 2;
end;

local function sound(p14, p15) -- Line: 125
    -- upvalues: FX (copy), SoundService (copy)
    local v16 = FX:FindFirstChild("Under") and FX.Under:FindFirstChild("Sounds");

    if v16 then
        v16 = v16:FindFirstChild(p14);
    end;

    if not v16 then
        return;
    end;

    local v17 = v16:Clone();

    if p15 then
        v17.Volume = v17.Volume * p15;
    end;

    v17.Parent = SoundService;
    v17:Play();
    game.Debris:AddItem(v17, (math.max(3, v17.TimeLength + 0.5)));
end;

local function soundAt(u18, p19, u20) -- Line: 140
    -- upvalues: u5 (ref), sound (copy)
    local task_delay = task.delay;
    local v21 = p19 - workspace:GetServerTimeNow();
    task_delay(math.max(0, v21), function() -- Line: 141
        -- upvalues: u5 (ref), sound (ref), u18 (copy), u20 (copy)
        if u5 then
            sound(u18, u20);
        end;
    end);
end;

local function leadOf(p22) -- Line: 148
    -- upvalues: FX (copy)
    local v23 = FX:FindFirstChild("Under") and FX.Under:FindFirstChild("Sounds");

    if v23 then
        v23 = v23:FindFirstChild(p22);
    end;

    return v23 and v23:GetAttribute("Lead") or 0;
end;

local function kit(p24) -- Line: 154
    -- upvalues: FX (copy)
    for _, v in ipairs({ "UnderRework", "Under", "Gloom" }) do
        local v25 = FX:FindFirstChild(v);

        if v25 then
            v25 = v25:FindFirstChild(p24);
        end;

        if v25 and v25:IsA("ParticleEmitter") then
            return v25;
        end;
    end;

    return nil;
end;

local function puff(p26, p27, p28, p29, p30) -- Line: 165
    -- upvalues: kit (copy)
    local v31 = kit(p26);

    if not v31 then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p27;
    Attachment.Parent = workspace.Terrain;
    local v32 = v31:Clone();

    if p29 then
        local v33 = {};

        for _, v in ipairs(v32.Size.Keypoints) do
            table.insert(v33, NumberSequenceKeypoint.new(v.Time, v.Value * p29, v.Envelope * p29));
        end;

        v32.Size = NumberSequence.new(v33);
    end;

    if p30 then
        v32.Color = ColorSequence.new(p30);
    end;

    v32.Enabled = false;
    v32.Parent = Attachment;
    v32:Emit(p28 or 1);
    game.Debris:AddItem(Attachment, v32.Lifetime.Max + 0.5);
end;

local function newPart(p34, p35, p36, p37, p38) -- Line: 190
    -- upvalues: u5 (ref)
    local Instance_new_ret = Instance.new(p38 or "Part");
    Instance_new_ret.Anchored = true;
    Instance_new_ret.CanCollide = false;
    Instance_new_ret.CanQuery = false;
    Instance_new_ret.CanTouch = false;
    Instance_new_ret.CastShadow = false;
    Instance_new_ret.Material = Enum.Material.Neon;
    Instance_new_ret.Color = p36;
    Instance_new_ret.Size = p34;
    Instance_new_ret.CFrame = p35;

    if p37 then
        Instance_new_ret.Shape = p37;
    end;

    Instance_new_ret.Transparency = 1;
    Instance_new_ret.Parent = u5.Folder;

    return Instance_new_ret;
end;

local function toWorld(p39) -- Line: 209
    -- upvalues: u5 (ref)
    return u5.Origin:PointToWorldSpace(p39);
end;

local function frame(p40) -- Line: 213
    -- upvalues: u5 (ref)
    return u5.Origin * CFrame.new(p40);
end;

local function disc(p41, p42, p43, p44) -- Line: 217
    -- upvalues: u5 (ref)
    local Vector3_new_ret = Vector3.new(0.08, p42 * 2, p42 * 2);
    local v45 = p41 + Vector3.new(0, p44 or 0.08, 0);
    local v46 = u5.Origin * CFrame.new(v45) * CFrame.Angles(0, 0, 1.5707963267948966);
    local Cylinder = Enum.PartType.Cylinder;
    local Part = Instance.new("Part");
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = p43;
    Part.Size = Vector3_new_ret;
    Part.CFrame = v46;

    if Cylinder then
        Part.Shape = Cylinder;
    end;

    Part.Transparency = 1;
    Part.Parent = u5.Folder;

    return Part;
end;

local function triangle(p47, p48, p49, p50, p51) -- Line: 221
    -- upvalues: u5 (ref)
    local v52 = u5.Origin:PointToWorldSpace(p47);
    local v53 = u5.Origin:PointToWorldSpace(p48);
    local v54 = u5.Origin:PointToWorldSpace(p49);
    local v55 = v53 - v52;
    local v56 = v54 - v52;
    local v57 = v54 - v53;
    local v58 = v55:Dot(v55);
    local v59 = v56:Dot(v56);
    local v60 = v57:Dot(v57);

    if v59 < v58 and v60 < v58 then
        local v61 = v54;
        v54 = v52;
        v52 = v53;
        v53 = v61;
    elseif v60 < v59 then
        if v58 >= v59 then
            local v62 = v53;
            v53 = v52;
            v52 = v62;
        end;
    else
        local v63 = v53;
        v53 = v52;
        v52 = v63;
    end;

    local v64 = v52 - v53;
    local v65 = v54 - v53;
    local v66 = v54 - v52;
    local v67 = v65:Cross(v64);

    if v67.Magnitude < 0.0001 then
        return;
    end;

    local Unit = v67.Unit;
    local Unit2 = v66:Cross(Unit).Unit;
    local Unit3 = v66.Unit;
    local v68 = v64:Dot(Unit2);
    local math_abs_ret = math.abs(v68);
    local v69 = v64:Dot(Unit3);
    local math_abs_ret2 = math.abs(v69);
    local Vector3_new_ret = Vector3.new(0.06, math_abs_ret, math_abs_ret2);
    local CFrame_fromMatrix_ret = CFrame.fromMatrix((v53 + v52) / 2, Unit, Unit2, Unit3);
    local WedgePart = Instance.new("WedgePart");
    WedgePart.Anchored = true;
    WedgePart.CanCollide = false;
    WedgePart.CanQuery = false;
    WedgePart.CanTouch = false;
    WedgePart.CastShadow = false;
    WedgePart.Material = Enum.Material.Neon;
    WedgePart.Color = p50;
    WedgePart.Size = Vector3_new_ret;
    WedgePart.CFrame = CFrame_fromMatrix_ret;
    WedgePart.Transparency = 1;
    WedgePart.Parent = u5.Folder;
    local v70 = v65:Dot(Unit3);
    local math_abs_ret3 = math.abs(v70);
    local Vector3_new_ret2 = Vector3.new(0.06, math_abs_ret, math_abs_ret3);
    local CFrame_fromMatrix_ret2 = CFrame.fromMatrix((v53 + v54) / 2, -Unit, Unit2, -Unit3);
    local WedgePart2 = Instance.new("WedgePart");
    WedgePart2.Anchored = true;
    WedgePart2.CanCollide = false;
    WedgePart2.CanQuery = false;
    WedgePart2.CanTouch = false;
    WedgePart2.CastShadow = false;
    WedgePart2.Material = Enum.Material.Neon;
    WedgePart2.Color = p50;
    WedgePart2.Size = Vector3_new_ret2;
    WedgePart2.CFrame = CFrame_fromMatrix_ret2;
    WedgePart2.Transparency = 1;
    WedgePart2.Parent = u5.Folder;
    table.insert(p51, WedgePart);
    table.insert(p51, WedgePart2);
end;

local function fan(p71, p72, p73, p74, p75, p76, p77) -- Line: 245
    -- upvalues: triangle (copy)
    for i = 1, p75 do
        local v78 = p72 + p73 * (i - 1) / p75;
        local v79 = p72 + p73 * i / p75;
        local v80 = math.cos(v78) * p74;
        local v81 = math.sin(v78) * p74;
        local v82 = p71 + Vector3.new(v80, 0.1, v81);
        local v83 = math.cos(v79) * p74;
        local v84 = math.sin(v79) * p74;
        triangle(p71 + Vector3.new(0, 0.1, 0), v82, p71 + Vector3.new(v83, 0.1, v84), p76, p77);
        local _ = i;
    end;
end;

local function shade(p85, p86, p87) -- Line: 253
    for _, v in ipairs(p85) do
        if v.Parent then
            v.Transparency = p86;

            if p87 then
                v.Color = p87;
            end;
        end;
    end;
end;

local function clear(p88) -- Line: 264
    for _, v in ipairs(p88) do
        v:Destroy();
    end;
end;

local function tellAlpha(p89, p90, p91) -- Line: 270
    local v92 = (p89 - p90) / math.max(p91 - p90, 0.01);
    local math_clamp_ret = math.clamp(v92, 0, 1);
    local v93 = math_clamp_ret > 0.7 and math.sin(p89 * 40) * 0.08 or 0;

    return 0.82 - math_clamp_ret * 0.42 + v93;
end;

local function flashOut(p94, p95, p96, p97) -- Line: 276
    -- upvalues: Color3_fromRGB_ret6 (copy)
    local v98 = (p95 - p96) / (p97 or 0.3);

    if v98 >= 1 then
        for _, v in ipairs(p94) do
            v:Destroy();
        end;

        return true;
    end;

    local v99 = 0.1 + 0.9 * v98;
    local v100 = Color3_fromRGB_ret6;

    for _, v in ipairs(p94) do
        if v.Parent then
            v.Transparency = v99;

            if v100 then
                v.Color = v100;
            end;
        end;
    end;

    return false;
end;

local function shake(p101, p102) -- Line: 286
    -- upvalues: u5 (ref)
    u5.Shake = {
        Size = p101,
        Length = p102,
        Until = workspace:GetServerTimeNow() + p102
    };
end;

local function flash(p103, p104, p105, p106) -- Line: 290
    -- upvalues: u5 (ref), LocalPlayer (copy)
    if not u5.Flash then
        local ScreenGui = Instance.new("ScreenGui");
        ScreenGui.Name = "RootCrownFlash";
        ScreenGui.IgnoreGuiInset = true;
        ScreenGui.DisplayOrder = 50;
        local Frame = Instance.new("Frame");
        Frame.Size = UDim2.fromScale(1, 1);
        Frame.BorderSizePixel = 0;
        Frame.BackgroundTransparency = 1;
        local UIGradient = Instance.new("UIGradient");
        UIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.35), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 0.35) });
        UIGradient.Rotation = 90;
        UIGradient.Parent = Frame;
        Frame.Parent = ScreenGui;
        ScreenGui.Parent = LocalPlayer.PlayerGui;
        u5.Flash = {
            Gui = ScreenGui,
            Frame = Frame
        };
    end;

    u5.Flash.Frame.BackgroundColor3 = p103;
    u5.Flash.At = workspace:GetServerTimeNow();
    u5.Flash.Length = p104;
    u5.Flash.Peak = p105 or 0;
    u5.Flash.In = p106 == true;
end;

local function hud(p107) -- Line: 315
    -- upvalues: LocalPlayer (copy), u4 (copy)
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui");

    if PlayerGui then
        PlayerGui = PlayerGui:FindFirstChild("MainUI");
    end;

    local v108 = PlayerGui and PlayerGui:FindFirstChild("UI") and PlayerGui.UI:FindFirstChild("Game");

    if not v108 then
        return;
    end;

    for _, v in ipairs(u4) do
        local v109 = v108;

        for _, v2 in ipairs(string.split(v, ".")) do
            if v108 then
                v108 = v108:FindFirstChild(v2);
            end;
        end;

        if v108 and v108:IsA("GuiObject") then
            if p107 then
                if v108:GetAttribute("CrownWasVisible") == nil then
                    v108:SetAttribute("CrownWasVisible", v108.Visible);
                end;

                v108.Visible = false;
                v108 = v109;
            elseif v108:GetAttribute("CrownWasVisible") == nil then
                v108 = v109;
            else
                v108.Visible = v108:GetAttribute("CrownWasVisible");
                v108:SetAttribute("CrownWasVisible", nil);
                v108 = v109;
            end;
        else
            v108 = v109;
        end;
    end;
end;

local function cover(u110) -- Line: 341
    -- upvalues: LocalPlayer (copy)
    local UIHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).UIHandler;

    if UIHandler then
        task.spawn(function() -- Line: 344
            -- upvalues: UIHandler (copy), u110 (copy)
            pcall(UIHandler.HandleTransitionFade, UIHandler, u110);
        end);
    end;
end;

local function buildHead() -- Line: 350
    -- upvalues: Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret7 (copy), u5 (ref), Color3_fromRGB_ret8 (copy)
    local Model = Instance.new("Model");
    Model.Name = "CrownHead";
    local u111 = {};

    local function piece(p112, p113, p114, p115, p116, p117) -- Line: 354
        -- upvalues: Model (copy), u111 (copy)
        local Part = Instance.new("Part");
        Part.Name = p112;
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.Material = p116 or Enum.Material.SmoothPlastic;
        Part.Color = p115;
        Part.Size = p113;

        if p117 then
            Part.Shape = p117;
        end;

        Part.Parent = Model;
        u111[p112] = {
            Part = Part,
            Offset = p114
        };
    end;

    piece("Skull", Vector3.new(10, 8, 15), CFrame.new(), Color3_fromRGB_ret10);
    piece("Jaw", Vector3.new(9, 2.4, 13), CFrame.new(0, -4.6, -1), Color3_fromRGB_ret11);
    piece("EyeL", Vector3.new(1.8, 1.8, 1.8), CFrame.new(-3.4, 2, -6.6), Color3_fromRGB_ret7, Enum.Material.Neon, Enum.PartType.Ball);
    piece("EyeR", Vector3.new(1.8, 1.8, 1.8), CFrame.new(3.4, 2, -6.6), Color3_fromRGB_ret7, Enum.Material.Neon, Enum.PartType.Ball);
    piece("Vael", Vector3.new(2, 5, 2), CFrame.new(0, u5.VaelHeight - u5.HeadHeight - 1, 2), Color3_fromRGB_ret8, Enum.Material.Neon);
    piece("Neck1", Vector3.new(9, 9, 14), CFrame.new(0, -2, 13) * CFrame.Angles(-0.4363323129985824, 0, 0), Color3_fromRGB_ret11);
    piece("Neck2", Vector3.new(9, 9, 16), CFrame.new(0, -10, 24) * CFrame.Angles(-0.8726646259971648, 0, 0), Color3_fromRGB_ret10);
    piece("Neck3", Vector3.new(9, 9, 18), CFrame.new(0, -22, 30) * CFrame.Angles(-1.3089969389957472, 0, 0), Color3_fromRGB_ret11);
    Model.Parent = u5.Folder;
    u5.Head = {
        Model = Model,
        Parts = u111
    };
end;

local function rigTracks(p118, p119, p120) -- Line: 382
    -- upvalues: u3 (copy)
    if p118 then
        p118 = p118:FindFirstChildWhichIsA("Animator", true);
    end;

    local v121 = {};

    if not p118 then
        return v121;
    end;

    for _, v in ipairs(p119) do
        local Animation = Instance.new("Animation");
        Animation.AnimationId = p120 and p120[v] or u3[v];
        local success, result = pcall(p118.LoadAnimation, p118, Animation);

        if success and result then
            v121[v] = result;
        end;
    end;

    return v121;
end;

local function playAt(u122, p123, p124, p125, u126) -- Line: 399
    -- upvalues: u5 (ref)
    if u122 then
        u122 = u122[p123];
    end;

    if not u122 then
        return;
    end;

    local u127 = p124 - p125;

    local function go() -- Line: 405
        -- upvalues: u5 (ref), u122 (copy), u126 (copy), u127 (copy)
        if not u5 then
            return;
        end;

        u122.Priority = Enum.AnimationPriority.Action;
        u122.Looped = false;
        u122:Play(u126 or 0.08);
        local v128 = workspace:GetServerTimeNow() - u127;

        if v128 > 0.03 and u122.Length > 0 then
            u122.TimePosition = math.min(v128, u122.Length - 0.05);
        end;
    end;

    local v129 = u127 - workspace:GetServerTimeNow();

    if v129 > 0 then
        task.delay(v129, go);

        return;
    end;

    if not u5 then
        return;
    end;

    u122.Priority = Enum.AnimationPriority.Action;
    u122.Looped = false;
    u122:Play(u126 or 0.08);
    local v130 = workspace:GetServerTimeNow() - u127;

    if v130 > 0.03 and u122.Length > 0 then
        u122.TimePosition = math.min(v130, u122.Length - 0.05);
    end;
end;

local function playOnce(p131, p132, p133) -- Line: 425
    if p131 then
        p131 = p131[p132];
    end;

    if p131 then
        p131.Priority = Enum.AnimationPriority.Action;
        p131.Looped = false;
        p131:Play(p133 or 0.12);
    end;
end;

local function idleReady(p134) -- Line: 434
    local v135 = p134.SerpentTracks and p134.SerpentTracks.SerpentIdle;
    local v136 = not v135;

    if not v136 then
        v136 = v135.IsPlaying;

        if v136 then
            if v135.Length > 0 then
                v136 = v135.TimePosition > 0.15;
            else
                v136 = false;
            end;
        end;
    end;

    return v136;
end;

local function attachRigs(p137) -- Line: 439
    -- upvalues: u5 (ref), rigTracks (copy), u2 (copy), playAt (copy), CoilDriver (copy)
    local v138 = workspace:FindFirstChild("RootCrownArena") or workspace:WaitForChild("RootCrownArena", 5);
    local v139;

    if v138 then
        v139 = v138:WaitForChild("CrownSerpent", 5);
    else
        v139 = v138;
    end;

    local v140;

    if v138 then
        v140 = v138:WaitForChild("CrownVael", 5);
    else
        v140 = v138;
    end;

    if not (u5 and (v139 and v139.PrimaryPart)) then
        return;
    end;

    local v141 = {
        Serpent = v139,
        Vael = v140,
        SerpentOffset = v139.PrimaryPart.CFrame:ToObjectSpace(v139:GetPivot())
    };

    for _, descendant in ipairs(v139:GetDescendants()) do
        if descendant:IsA("Bone") and descendant.Name == "Head" then
            v141.Bone = descendant;
        elseif descendant:IsA("Bone") and descendant.Name == "Neck9" then
            v141.Neck = descendant;
        end;
    end;

    v141.Since = workspace:GetServerTimeNow();
    local v142 = v139:GetAttribute("Strung") == true;
    v141.SerpentTracks = rigTracks(v139, {
        "SerpentIdle",
        "SerpentBite",
        "SerpentHit",
        "SerpentGaze",
        "SerpentVenom",
        v142 and "SerpentRise" or nil
    }, v142 and u2 or nil);

    if v141.SerpentTracks.SerpentIdle then
        v141.SerpentTracks.SerpentIdle.Looped = true;
        v141.SerpentTracks.SerpentIdle:Play(0);
    end;

    if v142 and (p137 and (p137.Times and p137.Times.Head)) then
        playAt(v141.SerpentTracks, "SerpentRise", p137.Times.Head, 0, 0.1);
    end;

    if v140 and v140.PrimaryPart then
        v141.VaelOffset = v140.PrimaryPart.CFrame:ToObjectSpace(v140:GetPivot());
        v141.VaelTracks = rigTracks(v140, { "VaelIdle", "VaelBolt", "VaelGaze" });

        if v141.VaelTracks.VaelIdle then
            v141.VaelTracks.VaelIdle.Looped = true;
            v141.VaelTracks.VaelIdle:Play(0);
        end;
    end;

    if v142 then
        local Below = v138:FindFirstChild("Below");

        if Below then
            Below = Below:FindFirstChild("Trunk_Bark");
        end;

        if Below then
            v141.Coil = CoilDriver.Attach(v139, {
                Axis = Below.Position
            });
        end;
    end;

    u5.Rigs = v141;
end;

local function seatVael(p143) -- Line: 483
    -- upvalues: u5 (ref)
    local TransformedWorldCFrame = p143.Bone.TransformedWorldCFrame;
    local v144 = {};
    local v145 = {};

    for _, descendant in ipairs(p143.Serpent:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
            v144[descendant] = descendant.CanQuery;
            descendant.CanQuery = true;
            table.insert(v145, descendant);
        end;
    end;

    local RaycastParams_new_ret = RaycastParams.new();
    RaycastParams_new_ret.FilterType = Enum.RaycastFilterType.Include;
    RaycastParams_new_ret.FilterDescendantsInstances = v145;
    local v146 = (u5.Origin.Position - TransformedWorldCFrame.Position) * Vector3.new(1, 0, 1);
    local v147 = v146.Magnitude > 0.01 and v146.Unit or Vector3.new(0, 0, -1);
    local v148 = v147:Cross(Vector3.new(0, 1, 0));
    local v149 = {};

    for _, v in ipairs({ -2, -1, 0, 1, 2 }) do
        local v150 = v;

        for _, v2 in ipairs({ -1.5, 0, 1.5 }) do
            local v151 = workspace:Raycast(TransformedWorldCFrame.Position + v147 * (-1 + v150) + v148 * v2 + Vector3.new(0, 30, 0), Vector3.new(0, -45, 0), RaycastParams_new_ret);

            if v151 then
                v151 = v151.Position.Y - TransformedWorldCFrame.Position.Y;
            end;

            if v151 and v151 < 9 then
                table.insert(v149, v151);
            end;
        end;
    end;

    for i, v in pairs(v144) do
        i.CanQuery = v;
    end;

    table.sort(v149);
    local v152;

    if #v149 > 0 then
        local math_ceil_ret = math.ceil(#v149 * 0.7);
        v152 = v149[math.max(1, math_ceil_ret)] or 6;
    else
        v152 = 6;
    end;

    p143.Seat = TransformedWorldCFrame:PointToObjectSpace(TransformedWorldCFrame.Position + v147 * -1 + Vector3.new(0, v152, 0));
    local Vael = p143.Vael;
    local v153 = (1 / 0);

    for _, descendant in ipairs(Vael:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Name == "Left Leg" or descendant.Name == "Right Leg") then
            v153 = math.min(v153, descendant.Position.Y - descendant.Size.Y / 2);
        end;
    end;

    if v153 == (1 / 0) then
        local BoundingBox, v154 = Vael:GetBoundingBox();
        v153 = BoundingBox.Position.Y - v154.Y / 2;
    end;

    p143.Hip = Vael.PrimaryPart.Position.Y - v153;
end;

local function vaelHand() -- Line: 530
    -- upvalues: u5 (ref)
    local Rigs = u5.Rigs;

    if Rigs then
        Rigs = Rigs.Vael;
    end;

    if not (Rigs and (Rigs.Parent and Rigs.PrimaryPart)) then
        return nil;
    end;

    local v155 = Rigs:FindFirstChild("Right Arm");

    if v155 then
        return v155.Position - v155.CFrame.UpVector * v155.Size.Y * 0.5;
    end;

    return Rigs.PrimaryPart.Position + Vector3.new(0, 2, 0);
end;

local function headAngle(p156) -- Line: 543
    -- upvalues: u5 (ref)
    local NextHead = u5.NextHead;

    if NextHead and NextHead.At <= p156 then
        u5.HeadMove = NextHead;
        u5.NextHead = nil;
    end;

    local HeadMove = u5.HeadMove;

    if not HeadMove then
        return u5.HeadStart;
    end;

    local v157 = (p156 - HeadMove.At) / math.max(HeadMove.Duration, 0.01);
    local v158 = HeadMove.Linear and math.clamp(v157, 0, 1);

    if not v158 then
        local math_clamp_ret = math.clamp(v157, 0, 1);
        v158 = 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret);
    end;

    return HeadMove.From + (HeadMove.To - HeadMove.From) * v158;
end;

local function serpentMouth() -- Line: 558
    -- upvalues: u5 (ref), toWorld (copy), headAngle (copy), now (copy)
    local Rigs = u5.Rigs;
    local v159;

    if Rigs then
        v159 = Rigs.Bone;
    else
        v159 = Rigs;
    end;

    if v159 and Rigs.Serpent.Parent then
        local TransformedWorldCFrame = v159.TransformedWorldCFrame;
        local v160 = (u5.Origin.Position - TransformedWorldCFrame.Position) * Vector3.new(1, 0, 1);

        return TransformedWorldCFrame.Position + (v160.Magnitude > 0.01 and v160.Unit or Vector3.new(0, 0, -1)) * 6 - Vector3.new(0, 1.5, 0);
    end;

    local v161 = headAngle(now());
    local v162 = u5.HeadRadius - 6;
    local HeadHeight = u5.HeadHeight;
    local v163 = math.cos(v161) * v162;
    local v164 = math.sin(v161) * v162;

    return toWorld((Vector3.new(v163, HeadHeight or 0, v164)));
end;

local function headHeight(p165) -- Line: 570
    -- upvalues: u5 (ref)
    local Times = u5.Times;

    if p165 < Times.Head then
        return u5.HeadSunk;
    end;

    local HeadSunk = u5.HeadSunk;
    local v166 = u5.HeadHeight - u5.HeadSunk;
    local math_clamp_ret = math.clamp((p165 - Times.Head) / (0.9 * u5.Pace), 0, 1);
    local v167 = HeadSunk + v166 * (1 + 2.6 * (math_clamp_ret - 1) ^ 3 + 1.6 * (math_clamp_ret - 1) ^ 2);

    if not u5.Collapsed then
        return v167;
    end;

    local math_clamp_ret2 = math.clamp((p165 - u5.Collapsed) / 1.3, 0, 1);

    return v167 + (u5.HeadSunk - 6 - v167) * (math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2));
end;

local function updateHead(p168) -- Line: 583
    -- upvalues: u5 (ref), headAngle (copy), headHeight (copy), seatVael (copy)
    local Head = u5.Head;

    if not Head then
        return;
    end;

    local v169 = headAngle(p168);
    local v170 = 0;
    local v171 = 0;
    local v172 = false;
    local Stuck = u5.Stuck;
    local Rear = u5.Rear;

    if Rear and (Stuck or Rear.HitAt + 0.2 < p168) then
        u5.Rear = nil;
        Rear = nil;
    end;

    if Rear and not Stuck then
        local v173 = (p168 - Rear.At) / math.max(Rear.HitAt - Rear.At, 0.01);
        local math_clamp_ret = math.clamp(v173, 0, 1);
        local v174 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
        local v175 = v174 > 0.6 and (math.sin(p168 * 52) * 0.35 * v174 or 0) or 0;
        v170 = -5 * v174 + v175;
        v171 = -4 * v174;
    elseif Stuck then
        local math_clamp_ret = math.clamp((p168 - Stuck.At) / 0.12, 0, 1);
        local HeadRadius = u5.HeadRadius;
        local v176 = math.cos(v169) * HeadRadius;
        local v177 = math.sin(v169) * HeadRadius;
        v170 = ((Vector3.new(v176, 0, v177) - Stuck.Finish) * Vector3.new(1, 0, 1)).Magnitude * math_clamp_ret;
        v171 = (u5.HeadHeight - 3) * math_clamp_ret;
        v172 = Stuck.Dropped == true;
    elseif u5.Returning then
        local Returning = u5.Returning;
        local v178 = 1 - math.clamp((p168 - Returning.At) / 0.45, 0, 1);
        v170 = Returning.Offset * v178;
        v171 = Returning.Drop * v178;

        if v178 <= 0 then
            u5.Returning = nil;
        end;
    end;

    local Snap = u5.Snap;

    if Snap and (Snap.At <= p168 and p168 < Snap.At + 0.3) then
        v170 = v170 + math.sin((p168 - Snap.At) / 0.3 * 3.141592653589793) * 7;
    end;

    local v179 = math.cos(v169) * 1;
    local v180 = math.sin(v169) * 1;
    local v181 = -Vector3.new(v179, 0, v180);
    local HeadRadius = u5.HeadRadius;
    local v182 = headHeight(p168);
    local v183 = math.cos(v169) * HeadRadius;
    local v184 = math.sin(v169) * HeadRadius;
    local v185 = Vector3.new(v183, v182 or 0, v184) + v181 * v170 - Vector3.new(0, v171, 0);
    local v186 = u5.Stuck and 0 or math.sin(p168 * 1.3) * 0.6;
    local v187 = u5.Origin * CFrame.lookAt(v185 + Vector3.new(0, v186, 0), v185 + v181 + Vector3.new(0, v186, 0));

    for i, v in pairs(Head.Parts) do
        local Offset = v.Offset;

        if i == "Skull" and v172 then
            v.Part.Size = Vector3.new(10, 4, 15);
        elseif i == "Skull" then
            v.Part.Size = Vector3.new(10, 8, 15);
        end;

        v.Part.CFrame = v187 * Offset;
    end;

    local Rigs = u5.Rigs;

    if Rigs and Rigs.Serpent.Parent then
        local v188 = v187.LookVector * Vector3.new(1, 0, 1);
        local v189 = v188.Magnitude > 0.01 and v188.Unit or Vector3.new(0, 0, -1);
        local Calib = Rigs.Calib;

        if Calib then
            local v190 = CFrame.lookAt(Vector3.new(0, 0, 0), v189) * Calib.Turn;
            local v191 = CFrame.new(v187.Position + Vector3.new(0, Calib.Lift, 0) - v190:VectorToWorldSpace(Calib.Head)) * v190;
            Rigs.Serpent:PivotTo(v191 * Rigs.SerpentOffset);

            if Rigs.Vael and (Rigs.Vael.Parent and (Rigs.VaelOffset and Rigs.Bone)) then
                if not (Rigs.Seat or (not Rigs.CalibAt or workspace:GetServerTimeNow() <= Rigs.CalibAt + 0.3)) then
                    pcall(seatVael, Rigs);
                end;

                local v192;

                if Rigs.Seat then
                    v192 = Rigs.Bone.TransformedWorldCFrame * Rigs.Seat + Vector3.new(0, Rigs.Hip, 0);
                else
                    v192 = Rigs.Bone.TransformedWorldCFrame.Position + Vector3.new(0, 7 - v171 * 0.2, 0) + v189 * -1 + v189:Cross(Vector3.new(0, 1, 0)) * 0;
                end;

                Rigs.Vael:PivotTo(CFrame.lookAt(v192, v192 + v189) * Rigs.VaelOffset);
            end;
        elseif Rigs.Bone and (Rigs.Neck and workspace:GetServerTimeNow() > Rigs.Since + 0.25) then
            local v193 = Rigs.SerpentTracks and Rigs.SerpentTracks.SerpentIdle;
            local v194 = not v193;

            if not v194 then
                v194 = v193.IsPlaying;

                if v194 then
                    if v193.Length > 0 then
                        v194 = v193.TimePosition > 0.15;
                    else
                        v194 = false;
                    end;
                end;
            end;

            if v194 then
                local CFrame2 = Rigs.Serpent.PrimaryPart.CFrame;
                local v195 = CFrame2:PointToObjectSpace(Rigs.Bone.TransformedWorldCFrame.Position);
                local v196 = (v195 - CFrame2:PointToObjectSpace(Rigs.Neck.TransformedWorldCFrame.Position)) * Vector3.new(1, 0, 1);
                Rigs.Calib = {
                    Lift = 0,
                    Head = v195,
                    Turn = CFrame.lookAt(Vector3.new(0, 0, 0), v196.Magnitude > 0.01 and v196.Unit or Vector3.new(0, 0, -1)):Inverse()
                };
                Rigs.CalibAt = workspace:GetServerTimeNow();

                for _, v in pairs(Head.Parts) do
                    v.Part.Transparency = 1;
                end;

                local v197 = CFrame.lookAt(Vector3.new(0, 0, 0), v189) * Rigs.Calib.Turn;
                local v198 = CFrame.new(v187.Position - v197:VectorToWorldSpace(Rigs.Calib.Head)) * v197;
                Rigs.Serpent:PivotTo(v198 * Rigs.SerpentOffset);
            else
                Rigs.Serpent:PivotTo(u5.Origin * CFrame.new(0, -120, 0) * Rigs.SerpentOffset);
            end;
        else
            Rigs.Serpent:PivotTo(u5.Origin * CFrame.new(0, -120, 0) * Rigs.SerpentOffset);
        end;
    end;

    u5.HeadLast = {
        Offset = v170,
        Drop = v171
    };
end;

local function boltSpot(p199, p200, p201) -- Line: 677
    local Origin = p199.Origin;

    if p200.Curve == 0 then
        local v202 = Origin.X + math.cos(p200.Heading) * p199.Speed * p201;
        local Y = Origin.Y;
        local v203 = Origin.Z + math.sin(p200.Heading) * p199.Speed * p201;

        return Vector3.new(v202, Y, v203);
    end;

    local v204 = p199.Speed / p200.Curve;
    local v205 = Origin.X + v204 * (math.sin(p200.Heading + p200.Curve * p201) - math.sin(p200.Heading));
    local Y = Origin.Y;
    local v206 = Origin.Z - v204 * (math.cos(p200.Heading + p200.Curve * p201) - math.cos(p200.Heading));

    return Vector3.new(v205, Y, v206);
end;

local u207 = { 70, 62, 50, 30, 8 };
local u208 = { 72, 76, 80, 84, 86 };
local Color3_fromRGB_ret17 = Color3.fromRGB(78, 62, 48);

local function tailRadius(p209) -- Line: 700
    return math.max(0, 1 - p209) ^ 0.9 * 2.75 + 0.55;
end;

local function tailPitches(p210) -- Line: 704
    -- upvalues: u208 (copy), u207 (copy)
    local v211 = {};
    local v212 = -8.3;

    for i = 1, 20 do
        local v213;

        if p210 then
            local v214 = u208[i] or math.max(88 - (i - 6) * 12, -100);
            v213 = math.rad(v214);
        elseif u207[i] then
            v213 = math.rad(u207[i]);
        else
            local v215 = 1 - math.min(1, i * 3.2 / 64);
            local v216 = ((math.max(0, v215) ^ 0.9 * 2.75 + 0.55) * 0.9 - v212) / 3.2;
            local math_clamp_ret = math.clamp(v216, -1, 1);
            v213 = math.asin(math_clamp_ret);
        end;

        v211[i] = v213;
        v212 = v212 + math.sin(v213) * 3.2;
        local _ = i;
    end;

    return v211;
end;

local u217 = tailPitches(false);
local u218 = tailPitches(true);

local function blendPitches(p219, p220, p221) -- Line: 726
    local v222 = {};

    for i, v in ipairs(p219) do
        v222[i] = v + (p220[i] - v) * p221;
    end;

    return v222;
end;

local function crownStones() -- Line: 734
    -- upvalues: u5 (ref)
    local RootCrownArena = workspace:FindFirstChild("RootCrownArena");
    local v223 = {};

    for i = 1, 4 do
        local v224;

        if RootCrownArena then
            v224 = RootCrownArena:FindFirstChild("Ring" .. i);
        else
            v224 = RootCrownArena;
        end;

        if v224 then
            v224 = v224:FindFirstChild("Stone" .. i);
        end;

        local v225;

        if v224 then
            local v226 = u5.Origin:PointToObjectSpace(v224.Position);
            local v227 = {
                Part = v224,
                Angle = math.atan2(v226.Z, v226.X)
            };
            table.insert(v223, v227);
            v225 = i;
        else
            v225 = i;
        end;
    end;

    return v223;
end;

local function tailRig(p228) -- Line: 748
    -- upvalues: u5 (ref), crownStones (copy), FX (copy)
    local v229 = u5.Rigs and u5.Rigs.Coil;

    if v229 and v229.Conn then
        return {
            Weight = 0,
            Real = v229,
            Stones = crownStones()
        };
    end;

    local UnderRework = FX:FindFirstChild("UnderRework");

    if UnderRework then
        UnderRework = UnderRework:FindFirstChild("CrownTail");
    end;

    if not UnderRework then
        return nil;
    end;

    local v230 = UnderRework:Clone();
    local Origin = u5.Origin;
    local CFrame_lookAt = CFrame.lookAt;
    local v231 = math.cos(p228) * 58;
    local v232 = math.sin(p228) * 58;
    local Vector3_new_ret = Vector3.new(v231, -8.3, v232);
    local v233 = math.cos(p228) * 59;
    local v234 = math.sin(p228) * 59;
    v230:PivotTo(Origin * CFrame_lookAt(Vector3_new_ret, (Vector3.new(v233, -8.3, v234))));
    v230.Parent = u5.Folder;
    local v235 = {};

    for i = 0, 19 do
        v235[i + 1] = v230:FindFirstChild("Tail" .. i, true);

        if not v235[i + 1] then
            v230:Destroy();

            return nil;
        end;

        local _ = i;
    end;

    local Unit = (v235[2].WorldPosition - v235[1].WorldPosition).Unit;
    local Unit2 = Unit:Cross(Vector3.new(0, 1, 0)).Unit;
    local v236 = Unit2:Cross(Unit);
    local v237 = {};

    for i, v in ipairs(v235) do
        v237[i] = CFrame.fromMatrix(v.WorldPosition, Unit2, v236):Inverse() * v.WorldCFrame;
    end;

    return {
        Model = v230,
        Bones = v235,
        Offsets = v237,
        Stones = crownStones()
    };
end;

local function tailStones(p238, p239, p240) -- Line: 780
    -- upvalues: puff (copy), u5 (ref), Color3_fromRGB_ret17 (copy), sound (copy)
    for _, v in ipairs(p238.Stones) do
        if not v.Hit and (v.Part.Parent and v.Part.Anchored) then
            local v241 = (v.Angle - p239 + 3.141592653589793) % 6.283185307179586 - 3.141592653589793;
            local v242 = p240 - p239;

            if v242 >= 0 and (v241 >= 0 and v241 <= v242) or v242 < 0 and (v241 <= 0 and v242 <= v241) then
                v.Hit = true;
                local Angle = v.Angle;
                local v243 = math.cos(Angle) * 31;
                local v244 = math.sin(Angle) * 31;
                local Vector3_new_ret = Vector3.new(v243, 0.8, v244);
                puff("TailDust", u5.Origin:PointToWorldSpace(Vector3_new_ret + Vector3.new(0, 1, 0)), 3, 1.4);
                puff("Rubble", u5.Origin:PointToWorldSpace(Vector3_new_ret + Vector3.new(0, 1, 0)), 12, 1.6);
                puff("Grit", u5.Origin:PointToWorldSpace(Vector3_new_ret), 10, 2.2, Color3_fromRGB_ret17);
                u5.Shake = {
                    Size = 0.45,
                    Length = 0.2,
                    Until = workspace:GetServerTimeNow() + 0.2
                };
                sound("UcBreak", 0.45);
            end;
        end;
    end;
end;

local function tailPoints(p245, p246, p247, p248) -- Line: 798
    -- upvalues: u5 (ref)
    local v249 = math.cos(p247) * 58;
    local v250 = math.sin(p247) * 58;
    local Vector3_new_ret = Vector3.new(v249, p246 or 0, v250);
    local v251 = u5.Origin:PointToWorldSpace(Vector3_new_ret);
    local UpVector = u5.Origin.UpVector;
    local v252 = { v251 };

    for i = 1, 20 do
        local Origin = u5.Origin;
        local v253 = p247 + (p248 and (p248(i) or 0) or 0);
        local v254 = math.cos(v253) * 1;
        local v255 = math.sin(v253) * 1;
        local v256 = Origin:VectorToWorldSpace(-Vector3.new(v254, 0, v255));
        local v257 = p245[i];
        v251 = v251 + (v256 * math.cos(v257) + UpVector * math.sin(v257)) * 3.2;
        v252[i + 1] = v251;
        local _ = i;
    end;

    return v252;
end;

local function tailPose(p258, p259, p260, p261, p262) -- Line: 811
    -- upvalues: tailPoints (copy), u5 (ref)
    if p258.Real then
        p258.Real:SetTail(tailPoints(p259, p260, p261, p262), p258.Weight);

        return;
    end;

    local Model = p258.Model;
    local Origin = u5.Origin;
    local CFrame_lookAt = CFrame.lookAt;
    local v263 = math.cos(p261) * 58;
    local v264 = math.sin(p261) * 58;
    local Vector3_new_ret = Vector3.new(v263, p260 or 0, v264);
    local v265 = math.cos(p261) * 59;
    local v266 = math.sin(p261) * 59;
    Model:PivotTo(Origin * CFrame_lookAt(Vector3_new_ret, (Vector3.new(v265, p260 or 0, v266))));
    local v267 = math.cos(p261) * 58;
    local v268 = math.sin(p261) * 58;
    local Vector3_new_ret2 = Vector3.new(v267, p260 or 0, v268);
    local v269 = u5.Origin:PointToWorldSpace(Vector3_new_ret2);
    local UpVector = u5.Origin.UpVector;

    for i, v in ipairs(p258.Bones) do
        local Origin2 = u5.Origin;
        local v270 = p261 + (p262 and (p262(i) or 0) or 0);
        local v271 = math.cos(v270) * 1;
        local v272 = math.sin(v270) * 1;
        local v273 = Origin2:VectorToWorldSpace(-Vector3.new(v271, 0, v272));
        local v274 = p259[i];
        local v275 = v273 * math.cos(v274) + UpVector * math.sin(v274);
        local Unit = v273:Cross(UpVector).Unit;
        v.WorldCFrame = CFrame.fromMatrix(v269, Unit, Unit:Cross(v275)) * p258.Offsets[i];
        v269 = v269 + v275 * 3.2;
    end;
end;

local function quietDomain() -- Line: 829
    local v276 = {};
    local DomainGrade = game:GetService("Lighting"):FindFirstChild("DomainGrade");

    if DomainGrade and DomainGrade.Enabled then
        DomainGrade.Enabled = false;
        table.insert(v276, DomainGrade);
    end;

    local IgnoreFolder = workspace:FindFirstChild("IgnoreFolder");

    if IgnoreFolder then
        IgnoreFolder = IgnoreFolder:FindFirstChild("DomainVolume");
    end;

    for _, v in ipairs(IgnoreFolder and IgnoreFolder:GetDescendants() or {}) do
        if v:IsA("ParticleEmitter") and v.Enabled then
            v.Enabled = false;
            v:Clear();
            table.insert(v276, v);
        end;
    end;

    return v276;
end;

local function dreadProps() -- Line: 848
    -- upvalues: u5 (ref), quietDomain (copy)
    local v277 = workspace:FindFirstChild("RootCrownArena") or workspace:WaitForChild("RootCrownArena", 5);

    if not (u5 and v277) then
        return;
    end;

    if u5.Dread.Blight then
        u5.Quiet = quietDomain();
    end;

    local v278 = u5.Dread.Sigil and v277:WaitForChild("CrownSigil", 5);

    if v278 then
        local BoundingBox = v278:GetBoundingBox();
        local v279 = {};
        local v280 = {};

        for _, descendant in ipairs(v278:GetDescendants()) do
            if descendant:IsA("BasePart") then
                table.insert(v279, descendant);

                if descendant.Material == Enum.Material.Neon then
                    table.insert(v280, {
                        Part = descendant,
                        Colour = descendant.Color
                    });
                end;
            end;
        end;

        u5.Sigil = {
            Fade = 0,
            Model = v278,
            Offset = BoundingBox:ToObjectSpace(v278:GetPivot()),
            Runes = v280,
            Parts = v279
        };
    end;

    local v281 = u5.Dread.Eclipse and v277:WaitForChild("CrownSun", 5);

    if v281 then
        local BoundingBox = v281:GetBoundingBox();
        local v282 = {};

        for _, descendant in ipairs(v281:GetDescendants()) do
            if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                descendant.LocalTransparencyModifier = 1;
                table.insert(v282, descendant);
            end;
        end;

        local ColorCorrectionEffect = Instance.new("ColorCorrectionEffect");
        ColorCorrectionEffect.Name = "CrownEclipse";
        ColorCorrectionEffect.Parent = game:GetService("Lighting");
        u5.Sun = {
            Shown = 1,
            Progress = 0,
            Model = v281,
            Offset = BoundingBox:ToObjectSpace(v281:GetPivot()),
            Parts = v282,
            Grade = ColorCorrectionEffect
        };
    end;
end;

local function drawBlight(p283) -- Line: 887
    -- upvalues: u5 (ref), triangle (copy), Color3_fromRGB_ret14 (copy), kit (copy), Color3_fromRGB_ret15 (copy)
    local v284 = u5.Blight or {
        Parts = {},
        Mist = {}
    };
    u5.Blight = v284;

    for _, v in ipairs(v284.Parts) do
        v:Destroy();
    end;

    v284.Parts = {};

    for _, v in ipairs(v284.Mist) do
        v:Destroy();
    end;

    v284.Mist = {};
    local Radius = u5.Radius;
    local v285 = u5.Radius - p283;

    for i = 1, 48 do
        local v286 = (i - 1) / 48 * 2 * 3.141592653589793;
        local v287 = i / 48 * 2 * 3.141592653589793;
        local v288 = math.cos(v286) * v285;
        local v289 = math.sin(v286) * v285;
        local Vector3_new_ret = Vector3.new(v288, 0.05, v289);
        local v290 = math.cos(v286) * Radius;
        local v291 = math.sin(v286) * Radius;
        local Vector3_new_ret2 = Vector3.new(v290, 0.05, v291);
        local v292 = math.cos(v287) * Radius;
        local v293 = math.sin(v287) * Radius;
        triangle(Vector3_new_ret, Vector3_new_ret2, Vector3.new(v292, 0.05, v293), Color3_fromRGB_ret14, v284.Parts);
        local v294 = math.cos(v286) * v285;
        local v295 = math.sin(v286) * v285;
        local Vector3_new_ret3 = Vector3.new(v294, 0.05, v295);
        local v296 = math.cos(v287) * Radius;
        local v297 = math.sin(v287) * Radius;
        local Vector3_new_ret4 = Vector3.new(v296, 0.05, v297);
        local v298 = math.cos(v287) * v285;
        local v299 = math.sin(v287) * v285;
        triangle(Vector3_new_ret3, Vector3_new_ret4, Vector3.new(v298, 0.05, v299), Color3_fromRGB_ret14, v284.Parts);
        local _ = i;
    end;

    for _, v in ipairs(v284.Parts) do
        v.Material = Enum.Material.SmoothPlastic;
        v.Transparency = 0.5;
    end;

    local v300 = kit("VenomFog");

    if v300 then
        for i = 1, 12 do
            local Attachment = Instance.new("Attachment");
            local v301 = i / 12 * 2 * 3.141592653589793;
            local v302 = u5.Radius - p283 / 2;
            local v303 = math.cos(v301) * v302;
            local v304 = math.sin(v301) * v302;
            local Vector3_new_ret = Vector3.new(v303, 0.6, v304);
            Attachment.WorldPosition = u5.Origin:PointToWorldSpace(Vector3_new_ret);
            Attachment.Parent = workspace.Terrain;
            local v305 = v300:Clone();
            v305.Color = ColorSequence.new(Color3_fromRGB_ret15);
            v305.Rate = 0.6;
            v305.Enabled = true;
            v305.Parent = Attachment;
            table.insert(v284.Mist, Attachment);
            local _ = i;
        end;
    end;

    v284.Since = workspace:GetServerTimeNow();
end;

local function updateDread(p306) -- Line: 925
    -- upvalues: u5 (ref), Color3_fromRGB_ret16 (copy)
    if u5.Quiet then
        local DomainGrade = game:GetService("Lighting"):FindFirstChild("DomainGrade");

        if DomainGrade and DomainGrade.Enabled then
            DomainGrade.Enabled = false;

            if not table.find(u5.Quiet, DomainGrade) then
                table.insert(u5.Quiet, DomainGrade);
            end;
        end;
    end;

    local Blight = u5.Blight;

    if Blight then
        local v307 = math.sin(p306 * 1.7) * 0.05 + 0.5;

        for _, v in ipairs(Blight.Parts) do
            v.Transparency = v307;
        end;
    end;

    local Sigil = u5.Sigil;
    local Rigs = u5.Rigs;

    if Sigil and (Sigil.Model.Parent and (Rigs and (Rigs.Vael and Rigs.Vael.PrimaryPart))) then
        local Vael = Rigs.Vael;
        Sigil.Height = Sigil.Height or Vael:GetExtentsSize().Y;
        local Position = Vael.PrimaryPart.Position;
        local v308 = Sigil.Height * 0.5 + 3.5 + math.sin(p306 * 1.3) * 0.35;
        local v309 = Position + Vector3.new(0, v308, 0);
        local v310 = CFrame.new(v309) * CFrame.Angles(0, p306 * 0.5, 0) * CFrame.Angles(0.20943951023931956, 0, 0);
        Sigil.Model:PivotTo(v310 * Sigil.Offset);
        local v311 = Sigil.Pulse and (math.clamp(1 - (p306 - Sigil.Pulse) / 0.6, 0, 1) or 0) or 0;
        local v312 = Sigil.Broken and (math.clamp((p306 - Sigil.Broken) / 0.35, 0, 1) or 0) or 0;

        for _, v in ipairs(Sigil.Runes) do
            v.Part.Color = v.Colour:Lerp(Color3_fromRGB_ret16, v311);
        end;

        if math.abs(v312 - Sigil.Fade) > 0.02 then
            Sigil.Fade = v312;

            for _, v in ipairs(Sigil.Parts) do
                v.LocalTransparencyModifier = v312;
            end;
        end;

        if Sigil.Broken and v312 >= 1 then
            Sigil.Model:PivotTo(u5.Origin * CFrame.new(0, -140, 0));
            u5.Sigil = nil;
        end;
    end;

    local Sun = u5.Sun;

    if Sun and Sun.Model.Parent then
        local BossModel = u5.BossModel;

        if BossModel then
            BossModel = BossModel:GetAttribute("CrownLeft");
        end;

        local v313;

        if BossModel then
            local v314 = 1 - BossModel / math.max(u5.Length or 150, 1);
            v313 = math.clamp(v314, 0, 1) or Sun.Progress;
        else
            v313 = Sun.Progress;
        end;

        Sun.Progress = Sun.Progress + (v313 - Sun.Progress) * 0.02;
        local Progress = Sun.Progress;
        local math_clamp_ret = math.clamp(Progress, 0, 1);
        local v315 = u5.Origin * CFrame.new(0, -46 + 37 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)) + math.sin(p306 * 0.6) * 0.4, -82) * CFrame.Angles(0, 3.141592653589793, 0);
        Sun.Model:PivotTo(v315 * Sun.Offset);
        local v316 = 1 - math.clamp((Progress - 0.05) / 0.55, 0, 1);

        if math.abs(v316 - Sun.Shown) > 0.01 then
            Sun.Shown = v316;

            for _, v in ipairs(Sun.Parts) do
                v.LocalTransparencyModifier = v316;
            end;
        end;

        local Grade = Sun.Grade;
        Grade.Brightness = -0.1 * Progress;
        Grade.Contrast = 0.06 * Progress;
        Grade.Saturation = -0.3 * Progress;
        Grade.TintColor = Color3.new(1, 1, 1):Lerp(Color3.fromRGB(214, 202, 255), Progress);
    end;
end;

local function clearDread() -- Line: 994
    -- upvalues: u5 (ref)
    if not u5 then
        return;
    end;

    local v317 = u5.Origin * CFrame.new(0, -140, 0);

    if u5.Sigil and u5.Sigil.Model.Parent then
        u5.Sigil.Model:PivotTo(v317);
    end;

    if u5.Sun then
        u5.Sun.Grade:Destroy();

        if u5.Sun.Model.Parent then
            for _, v in ipairs(u5.Sun.Parts) do
                v.LocalTransparencyModifier = 1;
            end;

            u5.Sun.Model:PivotTo(v317);
        end;
    end;

    if u5.Blight then
        for _, v in ipairs(u5.Blight.Mist) do
            v:Destroy();
        end;
    end;

    for _, v in ipairs(u5.Quiet or {}) do
        if v.Parent then
            v.Enabled = true;
        end;
    end;
end;

local function myRoot() -- Line: 1023
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;
    local v318;

    if Character then
        v318 = Character:FindFirstChild("HumanoidRootPart");
    else
        v318 = Character;
    end;

    if Character and (Character:GetAttribute("Fallen") ~= true and v318) then
        return v318;
    end;

    return nil;
end;

local function touchMode() -- Line: 1032
    local success, result = pcall(function() -- Line: 1033
        return require(game.ReplicatedStorage:WaitForChild("InputMode")).Get();
    end);

    if success and type(result) == "string" then
        return result == "Touch";
    end;

    local UserInputService = game:GetService("UserInputService");

    return UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled;
end;

local function cueFit() -- Line: 1043
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v319 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1920, 1080);
    local v320 = math.min(v319.X / 1920, v319.Y / 1080) / 0.6;

    return math.clamp(v320, 0.6, 1);
end;

local function prompt(p321, p322, p323, p324) -- Line: 1049
    -- upvalues: u5 (ref), touchMode (copy)
    local Prompt = u5.Prompt;

    if not Prompt then
        return;
    end;

    local v325 = touchMode();
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v326 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1920, 1080);
    local v327 = math.min(v326.X / 1920, v326.Y / 1080) / 0.6;
    local math_clamp_ret = math.clamp(v327, 0.6, 1);
    local TweenService = game:GetService("TweenService");
    local UserInputService = game:GetService("UserInputService");
    Prompt.Word.Text = p321;
    Prompt.Echo.Text = p321;

    for _, v in ipairs({ Prompt.Word, Prompt.Echo }) do
        local v328 = v:FindFirstChildOfClass("UIGradient");

        if v328 then
            v328.Color = ColorSequence.new(Color3.fromRGB(255, 250, 238), Color3.fromRGB(226, 206, 160));
        end;
    end;

    Prompt.Key.Text.Text = string.upper(p324 and v325 and "Tap" or p322);
    Prompt.Key.Visible = p324 and v325 and v325 or (UserInputService.KeyboardEnabled or not UserInputService.TouchEnabled);
    Prompt.Position = UDim2.fromScale(0.5, v325 and 0.42 or 0.64);
    local Tap = Prompt:FindFirstChild("Tap");

    if Tap then
        Tap.Visible = p324 == true;
    end;

    local X = Prompt.Word.TextBounds.X;
    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
    GetTextBoundsParams.Text = p321;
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
    Prompt.Visible = true;
    Prompt.Pop.Scale = 1.35 * math_clamp_ret;
    TweenService:Create(Prompt.Pop, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = math_clamp_ret
    }):Play();
    Prompt.Plate.ImageColor3 = Color3.fromRGB(226, 206, 160);
    TweenService:Create(Prompt.Plate, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
        ImageColor3 = Color3.fromRGB(44, 38, 34)
    }):Play();
    Prompt.Echo.TextTransparency = 0.35;
    Prompt.Echo.Scale.Scale = 1;
    TweenService:Create(Prompt.Echo, TweenInfo.new(0.45, Enum.EasingStyle.Quad), {
        TextTransparency = 1
    }):Play();
    TweenService:Create(Prompt.Echo.Scale, TweenInfo.new(0.45, Enum.EasingStyle.Quad), {
        Scale = 1.6
    }):Play();
    u5.PromptUntil = math.max(u5.PromptUntil or 0, p323);
end;

local function gazeCueShow(p329) -- Line: 1097
    -- upvalues: u5 (ref), Color3_fromRGB_ret9 (copy)
    local GazeCue = u5.GazeCue;

    if not GazeCue then
        return;
    end;

    local TweenService = game:GetService("TweenService");
    u5.GazeCueId = p329.Id;
    GazeCue.Word.Text = "DON\'T MOVE";
    GazeCue.Echo.Text = "DON\'T MOVE";

    for _, v in ipairs({ GazeCue.Word, GazeCue.Echo }) do
        local v330 = v:FindFirstChildOfClass("UIGradient");

        if v330 then
            v330.Color = ColorSequence.new(Color3.fromRGB(255, 250, 255), Color3_fromRGB_ret9);
        end;
    end;

    local X = GazeCue.Word.TextBounds.X;
    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
    GetTextBoundsParams.Text = GazeCue.Word.Text;
    GetTextBoundsParams.Font = GazeCue.Word.FontFace;
    GetTextBoundsParams.Size = GazeCue.Word.TextSize;
    GetTextBoundsParams.Width = 1000;
    local GetTextBoundsAsync = game:GetService("TextService").GetTextBoundsAsync;
    local TextService = game:GetService("TextService");
    local success, result = pcall(GetTextBoundsAsync, TextService, GetTextBoundsParams);

    if success and result then
        X = result.X;
    end;

    local math_max_ret = math.max(90, X / 2 + 42);
    GazeCue.Plate.Size = UDim2.fromOffset(math_max_ret * 2, 70);
    GazeCue.Track.Size = UDim2.fromOffset(math_max_ret * 2 - 40, 16);
    GazeCue.Track.Fill.Size = UDim2.new(1, -8, 1, -8);
    GazeCue.Track.Fill.BackgroundColor3 = Color3_fromRGB_ret9;
    GazeCue.Plate.ImageColor3 = Color3.fromRGB(44, 38, 34);
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v331 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1920, 1080);
    local v332 = math.min(v331.X / 1920, v331.Y / 1080) / 0.6;
    u5.GazeFit = math.clamp(v332, 0.6, 1);
    GazeCue.Visible = true;
    GazeCue.Pop.Scale = 1.35 * u5.GazeFit;
    TweenService:Create(GazeCue.Pop, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Scale = u5.GazeFit
    }):Play();
    GazeCue.Echo.TextTransparency = 0.35;
    GazeCue.Echo.Scale.Scale = 1;
    TweenService:Create(GazeCue.Echo, TweenInfo.new(0.45, Enum.EasingStyle.Quad), {
        TextTransparency = 1
    }):Play();
    TweenService:Create(GazeCue.Echo.Scale, TweenInfo.new(0.45, Enum.EasingStyle.Quad), {
        Scale = 1.6
    }):Play();
end;

local function gazeCueStep(p333, p334) -- Line: 1138
    -- upvalues: u5 (ref), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret5 (copy)
    local v335 = u5 and u5.GazeCue;

    if not v335 or u5.GazeCueId ~= p333.Id then
        return;
    end;

    local v336;

    if p333.HitAt <= p334 then
        local v337 = (p334 - p333.HitAt) / math.max(p333.EndAt - p333.HitAt, 0.01);
        v336 = 1 - math.clamp(v337, 0, 1);
        v335.Pop.Scale = (u5.GazeFit or 1) * (math.sin(p334 * 9) * 0.03 + 1);
    else
        v336 = 1;
    end;

    v335.Track.Fill.Size = UDim2.new(v336, v336 * -8, 1, -8);
    v335.Track.Fill.BackgroundColor3 = Color3_fromRGB_ret9:Lerp(Color3_fromRGB_ret5, (1 - v336) * 0.6);
end;

local function gazeCueHide(p338, p339) -- Line: 1152
    -- upvalues: u5 (ref), Color3_fromRGB_ret5 (copy)
    local u340 = u5 and u5.GazeCue;

    if not u340 or u5.GazeCueId ~= p338 then
        return;
    end;

    u5.GazeCueId = nil;

    if not p339 then
        u340.Visible = false;

        return;
    end;

    u340.Plate.ImageColor3 = Color3_fromRGB_ret5;
    u340.Track.Fill.BackgroundColor3 = Color3_fromRGB_ret5;
    task.delay(0.4, function() -- Line: 1161
        -- upvalues: u5 (ref), u340 (copy)
        if u5 and (u5.GazeCue == u340 and u5.GazeCueId == nil) then
            u340.Visible = false;
        end;
    end);
end;

local Color3_fromRGB_ret18 = Color3.fromRGB(255, 214, 120);
local Color3_fromRGB_ret19 = Color3.fromRGB(255, 242, 196);

local function pullTap() -- Line: 1174
    -- upvalues: u5 (ref), LocalPlayer (copy), Color3_fromRGB_ret5 (copy)
    local v341 = u5 and u5.PullRing;
    local RootCrownArena = workspace:FindFirstChild("RootCrownArena");

    if v341 then
        if RootCrownArena then
            RootCrownArena = RootCrownArena:FindFirstChild("Ring" .. tostring(v341));
        end;
    else
        RootCrownArena = v341;
    end;

    if RootCrownArena then
        RootCrownArena = RootCrownArena:FindFirstChild("Post" .. tostring(v341));
    end;

    local u342;

    if RootCrownArena then
        u342 = RootCrownArena:FindFirstChildOfClass("ProximityPrompt");
    else
        u342 = RootCrownArena;
    end;

    if not (u342 and u342.Enabled) then
        return;
    end;

    local v343 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart");
    local Prompt = u5.Prompt;

    if v343 and (v343.Position - RootCrownArena.Position).Magnitude > u342.MaxActivationDistance then
        if Prompt then
            Prompt.Plate.ImageColor3 = Color3_fromRGB_ret5;
            game:GetService("TweenService"):Create(Prompt.Plate, TweenInfo.new(0.4, Enum.EasingStyle.Quad), {
                ImageColor3 = Color3.fromRGB(44, 38, 34)
            }):Play();
        end;

        return;
    end;

    u342:InputHoldBegin();
    task.delay(0.05, function() -- Line: 1193
        -- upvalues: u342 (copy)
        if u342.Parent then
            u342:InputHoldEnd();
        end;
    end);
end;

local function endPull() -- Line: 1200
    -- upvalues: u5 (ref)
    if not u5 then
        return;
    end;

    local v344 = u5.PullRing ~= nil;
    u5.PullRing = nil;
    local v345 = u5.Prompt and u5.Prompt:FindFirstChild("Tap");

    if v345 then
        v345.Visible = false;
    end;

    if v344 and u5.PromptUntil then
        u5.PromptUntil = workspace:GetServerTimeNow();
    end;
end;

local function clearStoneMark() -- Line: 1215
    -- upvalues: u5 (ref)
    local v346 = u5 and u5.StoneMark;

    if not v346 then
        return;
    end;

    u5.StoneMark = nil;

    if v346.Conn then
        v346.Conn:Disconnect();
    end;

    local TweenService = game:GetService("TweenService");

    for _, v in ipairs({ v346.Highlight, v346.Head }) do
        if v and v.Parent then
            TweenService:Create(v, TweenInfo.new(0.25), {
                FillTransparency = 1,
                OutlineTransparency = 1
            }):Play();
            game.Debris:AddItem(v, 0.3);
        end;
    end;

    if v346.Board then
        v346.Board:Destroy();
    end;
end;

local function markStone(p347, p348) -- Line: 1236
    -- upvalues: clearStoneMark (copy), Color3_fromRGB_ret18 (copy), Color3_fromRGB_ret19 (copy), u5 (ref), RunService (copy)
    clearStoneMark();
    local RootCrownArena = workspace:FindFirstChild("RootCrownArena");

    if RootCrownArena then
        RootCrownArena = RootCrownArena:FindFirstChild("Ring" .. tostring(p347));
    end;

    if not RootCrownArena then
        return;
    end;

    local u349 = {
        Start = os.clock(),
        Until = p348
    };
    local Highlight = Instance.new("Highlight");
    Highlight.Name = "PullMark";
    Highlight.Adornee = RootCrownArena;
    Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop;
    Highlight.FillColor = Color3_fromRGB_ret18;
    Highlight.OutlineColor = Color3_fromRGB_ret19;
    Highlight.FillTransparency = 0.6;
    Highlight.OutlineTransparency = 0;
    Highlight.Parent = u5.Folder;
    u349.Highlight = Highlight;
    local v350 = u5.Rigs and u5.Rigs.Serpent;

    if v350 and v350.Parent then
        local v351 = Highlight:Clone();
        v351.Name = "BiteMark";
        v351.Adornee = v350;
        v351.Parent = u5.Folder;
        u349.Head = v351;
    end;

    local v352 = RootCrownArena:FindFirstChild("Post" .. tostring(p347));

    if v352 then
        local BillboardGui = Instance.new("BillboardGui");
        BillboardGui.Name = "PullArrow";
        BillboardGui.Adornee = v352;
        BillboardGui.AlwaysOnTop = true;
        BillboardGui.LightInfluence = 0;
        BillboardGui.Size = UDim2.fromOffset(56, 56);
        BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, 6, 0);
        BillboardGui.Parent = u5.Folder;
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Glow";
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Image = "rbxassetid://105476080005183";
        ImageLabel.ImageColor3 = Color3_fromRGB_ret18;
        ImageLabel.ImageTransparency = 0.45;
        ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
        ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
        ImageLabel.Size = UDim2.fromScale(1.35, 1.35);
        ImageLabel.Rotation = -90;
        ImageLabel.Parent = BillboardGui;
        local v353 = ImageLabel:Clone();
        v353.Name = "Arrow";
        v353.ImageColor3 = Color3_fromRGB_ret19;
        v353.ImageTransparency = 0;
        v353.Size = UDim2.fromScale(1, 1);
        v353.Parent = BillboardGui;
        u349.Board = BillboardGui;
    end;

    u349.Conn = RunService.RenderStepped:Connect(function() -- Line: 1291
        -- upvalues: u349 (copy), Highlight (copy)
        local v354 = os.clock() - u349.Start;
        local v355 = math.sin(v354 * 9) * 0.5 + 0.5;
        Highlight.FillTransparency = v355 * 0.35 + 0.45;

        if u349.Head then
            u349.Head.FillTransparency = v355 * 0.35 + 0.45;
        end;

        if u349.Board then
            local Board = u349.Board;
            local math_sin_ret = math.sin(v354 * 5);
            local v356 = math.abs(math_sin_ret) * 1.2 + 6;
            Board.StudsOffsetWorldSpace = Vector3.new(0, v356, 0);
            u349.Board.Glow.ImageTransparency = v355 * 0.5 + 0.3;
        end;
    end);
    u5.StoneMark = u349;
end;

local u357 = {};

local function sweepChevrons(p358, p359, p360, p361) -- Line: 1308
    -- upvalues: u5 (ref), Color3_fromRGB_ret (copy)
    local v362 = math.abs(p359) / 0.3839724354387525;
    local math_floor_ret = math.floor(v362);
    local math_max_ret = math.max(2, math_floor_ret);
    local v363 = {};

    for i = 1, math_max_ret do
        local v364 = p358 + p359 * (i - 0.5) / math_max_ret;
        local v365 = -math.sin(v364);
        local math_cos_ret = math.cos(v364);
        local v366 = Vector3.new(v365, 0, math_cos_ret) * p360;
        local _ = i;
        local v367 = {};

        for _, v in ipairs(p361) do
            local l_ipairs = ipairs;
            local Tell = u5.Tell;
            local v368 = math.cos(v364) * v;
            local v369 = math.sin(v364) * v;

            for _, v2 in l_ipairs(Tell:Chevron(Vector3.new(v368, 0, v369), v366, 3, Color3_fromRGB_ret, 1, 0.05)) do
                table.insert(v367, v2);
            end;
        end;

        table.insert(v363, {
            Angle = v364,
            Parts = v367
        });
    end;

    return v363;
end;

local function marchChevrons(p370, p371, p372) -- Line: 1325
    -- upvalues: Tells (copy)
    for i, v in ipairs(p370) do
        Tells.SetAlpha(v.Parts, 1 - p372 * (1 - (p371 * 2.6 - i * 0.18) % 1));
    end;
end;

local function clearChevrons(p373) -- Line: 1332
    -- upvalues: Tells (copy)
    for _, v in ipairs(p373) do
        Tells.Clear(v.Parts);
    end;
end;

function u357.Fang(u374) -- Line: 1338
    -- upvalues: u5 (ref), sound (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), Tells (copy), puff (copy), Color3_fromRGB_ret17 (copy)
    local math_atan2_ret = math.atan2(u374.Dir.Z, u374.Dir.X);
    local math_rad_ret = math.rad(u374.Angle);
    u5.Snap = {
        At = u374.HitAt
    };
    local task_delay = task.delay;
    local v375 = u374.HitAt - 0.15 - workspace:GetServerTimeNow();
    local math_max_ret = math.max(0, v375);
    local u376 = "UcBite";
    local u377 = 0.8;
    task_delay(math_max_ret, function() -- Line: 141
        -- upvalues: u5 (ref), sound (ref), u376 (copy), u377 (copy)
        if u5 then
            sound(u376, u377);
        end;
    end);
    local u378 = u5.Tell:Area({
        Inner = 0,
        Linger = 0.32,
        Centre = u374.Origin,
        Outer = u374.Length,
        A0 = math_atan2_ret - math_rad_ret,
        A1 = math_atan2_ret + math_rad_ret,
        Colour = Color3_fromRGB_ret2,
        Edge = Color3_fromRGB_ret,
        Hot = Color3_fromRGB_ret3,
        At = u374.At,
        HitAt = u374.HitAt
    });
    local u379 = {};

    for _, v in ipairs({ 0.35, 0.62, 0.88 }) do
        for _, v2 in ipairs(u5.Tell:Chevron(u374.Origin + u374.Dir * u374.Length * v, u374.Dir, 2.6, Color3_fromRGB_ret, 1, 0.06)) do
            table.insert(u379, v2);
        end;
    end;

    local u380 = false;

    return function(p381) -- Line: 1351
        -- upvalues: u374 (copy), u379 (copy), u380 (ref), Tells (ref), puff (ref), u5 (ref), Color3_fromRGB_ret17 (ref), u378 (copy)
        if p381 < u374.HitAt then
            local math_clamp_ret = math.clamp((p381 - u374.At) / (u374.HitAt - u374.At), 0, 1);

            for i, v in ipairs(u379) do
                local math_ceil_ret = math.ceil(i / 2);
                v.Transparency = 1 - (math_clamp_ret * 0.55 + 0.3) * (1 - (p381 * 3 - math_ceil_ret * 0.25) % 1);
            end;
        elseif not u380 then
            u380 = true;
            Tells.Clear(u379);
            puff("BiteRake", u5.Origin:PointToWorldSpace(u374.Origin + u374.Dir * u374.Length * 0.45 + Vector3.new(0, 1.2, 0)), 2, 1.3);

            for _, v in ipairs({ 0.2, 0.5, 0.8 }) do
                local v382 = u5.Origin:PointToWorldSpace(u374.Origin + u374.Dir * u374.Length * v + Vector3.new(0, 0.6, 0));
                puff("Rubble", v382, 4, 0.9);
                puff("Grit", v382, 6, 1.2, Color3_fromRGB_ret17);
            end;

            puff("Cracks", u5.Origin:PointToWorldSpace(u374.Origin + u374.Dir * 4 + Vector3.new(0, 0.15, 0)), 1, 0.9);
            u5.Shake = {
                Size = 0.5,
                Length = 0.2,
                Until = workspace:GetServerTimeNow() + 0.2
            };
        end;

        return u378(p381);
    end;
end;

function u357.Tail(u383) -- Line: 1376
    -- upvalues: u5 (ref), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), sweepChevrons (copy), tailRig (copy), sound (copy), puff (copy), Tells (copy), LocalPlayer (copy), prompt (copy), marchChevrons (copy), u218 (copy), tailPose (copy), blendPitches (copy), u217 (copy), tailStones (copy), Color3_fromRGB_ret17 (copy)
    local Radius = u5.Radius;
    local StartAngle = u383.StartAngle;
    local u384 = u383.Span * u383.Sweep;
    local u385, u386 = u5.Tell:Area({
        Centre = Vector3.new(0, 0, 0),
        Inner = 0,
        Outer = Radius,
        A0 = math.min(StartAngle, StartAngle + u384),
        A1 = math.max(StartAngle, StartAngle + u384),
        Colour = Color3_fromRGB_ret2,
        Edge = Color3_fromRGB_ret,
        Hot = Color3_fromRGB_ret3,
        At = u383.At,
        HitAt = u383.HitAt,
        Linger = u383.Duration + 0.15
    });
    local u387 = sweepChevrons(StartAngle, u384, u383.Sweep, { Radius * 0.35, Radius * 0.62, Radius * 0.86 });
    local Tell = u5.Tell;
    local v388 = math.cos(StartAngle) * Radius;
    local v389 = math.sin(StartAngle) * Radius;
    local u390 = Tell:Strip(Vector3.new(0, 0, 0), Vector3.new(v388, 0, v389), 0.7, Color3_fromRGB_ret3, 1, 0.07);
    local u391 = tailRig(StartAngle);
    u5.Rear = {
        At = u383.At,
        HitAt = u383.HitAt
    };
    local u392 = u383.HitAt - u383.At;
    local u393 = u392 * 0.4;
    local math_min_ret = math.min(0.22, u392 * 0.25);
    local u394 = u383.HitAt + u383.Duration;
    local u395 = false;
    local u396 = false;
    local u397 = 0;
    local u398 = false;
    local task_delay = task.delay;
    local v399 = u383.At - workspace:GetServerTimeNow();
    local math_max_ret = math.max(0, v399);
    local u400 = "UcCoilDrag";
    local u401 = 0.7;
    task_delay(math_max_ret, function() -- Line: 141
        -- upvalues: u5 (ref), sound (ref), u400 (copy), u401 (copy)
        if u5 then
            sound(u400, u401);
        end;
    end);
    local task_delay2 = task.delay;
    local v402 = u383.HitAt - 0.13 - workspace:GetServerTimeNow();
    local math_max_ret2 = math.max(0, v402);
    local u403 = "UcTailSlam";
    local u404 = 1;
    task_delay2(math_max_ret2, function() -- Line: 141
        -- upvalues: u5 (ref), sound (ref), u403 (copy), u404 (copy)
        if u5 then
            sound(u403, u404);
        end;
    end);
    local task_delay3 = task.delay;
    local v405 = u383.HitAt + 0.04 - workspace:GetServerTimeNow();
    local math_max_ret3 = math.max(0, v405);
    local u406 = "UcTailSweep";
    local u407 = 1;
    task_delay3(math_max_ret3, function() -- Line: 141
        -- upvalues: u5 (ref), sound (ref), u406 (copy), u407 (copy)
        if u5 then
            sound(u406, u407);
        end;
    end);
    local v408 = Radius + 1.5;
    local v409 = math.cos(StartAngle) * v408;
    local v410 = math.sin(StartAngle) * v408;
    local Vector3_new_ret = Vector3.new(v409, 0.5, v410);
    puff("Rubble", u5.Origin:PointToWorldSpace(Vector3_new_ret), 6, 0.8);
    local v411 = Radius + 1.5;
    local v412 = math.cos(StartAngle) * v411;
    local v413 = math.sin(StartAngle) * v411;
    local Vector3_new_ret2 = Vector3.new(v412, 0.5, v413);
    puff("Grit", u5.Origin:PointToWorldSpace(Vector3_new_ret2), 10, 0.8);

    local function done() -- Line: 1395
        -- upvalues: u386 (copy), u387 (copy), Tells (ref), u390 (copy), u391 (copy)
        u386();

        for _, v in ipairs(u387) do
            Tells.Clear(v.Parts);
        end;

        if u390.Parent then
            u390:Destroy();
        end;

        if u391 and u391.Model then
            u391.Model:Destroy();
        end;

        if u391 and u391.Real then
            u391.Real:SetTail(nil, 0);
        end;

        return true;
    end;

    local function jumpCue(p414) -- Line: 1409
        -- upvalues: u398 (ref), LocalPlayer (ref), u5 (ref), Radius (copy), StartAngle (copy), u383 (copy), u384 (copy), prompt (ref)
        if u398 then
            return;
        end;

        local Character = LocalPlayer.Character;
        local v415;

        if Character then
            v415 = Character:FindFirstChild("HumanoidRootPart");
        else
            v415 = Character;
        end;

        if not (Character and (Character:GetAttribute("Fallen") ~= true and v415)) then
            v415 = nil;
        end;

        if not v415 then
            return;
        end;

        local v416 = u5.Origin:PointToObjectSpace(v415.Position);

        if Vector3.new(v416.X, 0, v416.Z).Magnitude > Radius + 2 then
            return;
        end;

        local v417 = (math.atan2(v416.Z, v416.X) - StartAngle) * u383.Sweep % 6.283185307179586;

        if math.abs(u384) + 0.15 < v417 then
            return;
        end;

        local HitAt = u383.HitAt;
        local Duration = u383.Duration;
        local v418 = v417 / math.abs(u384);
        local v419 = HitAt + Duration * math.clamp(v418, 0, 1);

        if v419 - 0.6 <= p414 and p414 <= v419 then
            u398 = true;
            prompt("Jump", "Space", v419 + 0.35);
        end;
    end;

    return function(p420) -- Line: 1433
        -- upvalues: u394 (copy), done (copy), jumpCue (copy), u385 (copy), u383 (copy), marchChevrons (ref), u387 (copy), u390 (copy), StartAngle (copy), u384 (copy), Tells (ref), u5 (ref), Radius (copy), u391 (copy), math_min_ret (copy), u393 (copy), u392 (copy), u218 (ref), tailPose (ref), u395 (ref), puff (ref), blendPitches (ref), u217 (ref), u396 (ref), tailStones (ref), u397 (ref), Color3_fromRGB_ret17 (ref)
        if u394 + 0.85 <= p420 then
            return done();
        end;

        jumpCue(p420);
        u385(p420);

        if p420 < u383.HitAt then
            marchChevrons(u387, p420, math.clamp((p420 - u383.At) / (u383.HitAt - u383.At), 0, 1) * 0.55 + 0.3);
            u390.Transparency = math.sin(p420 * 28) * 0.1 + 0.15;
        else
            local v421 = StartAngle + u384 * math.clamp((p420 - u383.HitAt) / u383.Duration, 0, 1);

            for _, v in ipairs(u387) do
                if (v.Angle - v421) * u383.Sweep <= 0 then
                    Tells.Clear(v.Parts);
                end;
            end;

            marchChevrons(u387, p420, 0.8);

            if p420 < u394 then
                local Origin = u5.Origin;
                local CFrame_lookAt = CFrame.lookAt;
                local v422 = Radius / 2;
                local v423 = math.cos(v421) * v422;
                local v424 = math.sin(v421) * v422;
                local Vector3_new_ret3 = Vector3.new(v423, 0.21, v424);
                local v425 = Radius;
                local v426 = math.cos(v421) * v425;
                local v427 = math.sin(v421) * v425;
                u390.CFrame = Origin * CFrame_lookAt(Vector3_new_ret3, (Vector3.new(v426, 0.21, v427)));
                u390.Size = Vector3.new(0.9, 0.06, Radius);
                u390.Transparency = 0.05;
            elseif u390.Parent then
                u390:Destroy();
            end;
        end;

        if u391 then
            if p420 < u383.HitAt - math_min_ret then
                local math_clamp_ret = math.clamp((p420 - u383.At) / u393, 0, 1);
                local v428 = 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret);
                local math_clamp_ret2 = math.clamp((p420 - u383.At - u393 * 0.5) / (u392 - math_min_ret - u393 * 0.5), 0, 1);
                local v429 = math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2);
                local v430 = math.sin(p420 * 46) * 0.04363323129985824 * v429;
                local v431 = {};

                for i, v in ipairs(u218) do
                    v431[i] = v + (i > 5 and (v430 * (i - 5) / 15 or 0) or 0);
                end;

                u391.Weight = v428;
                tailPose(u391, v431, -8.3 + -25.7 * (1 - v428), StartAngle - u383.Sweep * 0.15707963267948966 * v429);

                if not u395 and v428 > 0.55 then
                    u395 = true;
                    local v432 = StartAngle;
                    local v433 = Radius;
                    local v434 = math.cos(v432) * v433;
                    local v435 = math.sin(v432) * v433;
                    local Vector3_new_ret3 = Vector3.new(v434, 1.5, v435);
                    puff("TailDust", u5.Origin:PointToWorldSpace(Vector3_new_ret3), 2, 1.1);
                    local v436 = StartAngle;
                    local v437 = Radius;
                    local v438 = math.cos(v436) * v437;
                    local v439 = math.sin(v436) * v437;
                    local Vector3_new_ret4 = Vector3.new(v438, 1.5, v439);
                    puff("Rubble", u5.Origin:PointToWorldSpace(Vector3_new_ret4), 8, 0.7);
                end;
            elseif p420 < u383.HitAt then
                local math_clamp_ret = math.clamp((p420 - (u383.HitAt - math_min_ret)) / math_min_ret, 0, 1);
                local v440 = math_clamp_ret * math_clamp_ret;
                u391.Weight = 1;
                tailPose(u391, blendPitches(u218, u217, v440), -8.3, StartAngle - u383.Sweep * 0.15707963267948966 * (1 - v440));
            elseif p420 < u394 then
                local v441 = (p420 - u383.HitAt) / u383.Duration;

                if not u396 then
                    u396 = true;
                    u5.Shake = {
                        Size = 0.7,
                        Length = 0.3,
                        Until = workspace:GetServerTimeNow() + 0.3
                    };

                    for _, v in ipairs({ 5, 13, 21, 29, 37, 45 }) do
                        local v442 = StartAngle;
                        local v443 = math.cos(v442) * v;
                        local v444 = math.sin(v442) * v;
                        local Vector3_new_ret3 = Vector3.new(v443, 1.2, v444);
                        puff("TailDust", u5.Origin:PointToWorldSpace(Vector3_new_ret3), 2, 0.8 + v / 70);
                    end;

                    local v445 = StartAngle;
                    local v446 = math.cos(v445) * 22;
                    local v447 = math.sin(v445) * 22;
                    local Vector3_new_ret3 = Vector3.new(v446, 0.15, v447);
                    puff("Cracks", u5.Origin:PointToWorldSpace(Vector3_new_ret3), 1, 1.3);
                end;

                local v448 = StartAngle + u384 * v441;
                tailStones(u391, u391.Last or StartAngle, v448);
                u391.Last = v448;
                local v449 = u383.Sweep * 0.12217304763960307;
                local v450 = math.min(v441 * 1.6, 1) * 3.141592653589793 * 0.5;
                local u451 = v449 * math.sin(v450);
                tailPose(u391, u217, -8.3, v448, function(p452) -- Line: 1496
                    -- upvalues: u451 (copy)
                    return -u451 * math.clamp((p452 - 5) / 15, 0, 1) ^ 1.4;
                end);

                if u397 <= p420 then
                    u397 = p420 + 0.06;
                    local v453 = v448 + u383.Sweep * 0.05;

                    for _, v in ipairs({ 16, 30, 42 }) do
                        local v454 = math.cos(v453) * v;
                        local v455 = math.sin(v453) * v;
                        local Vector3_new_ret3 = Vector3.new(v454, 0.6, v455);
                        puff("Grit", u5.Origin:PointToWorldSpace(Vector3_new_ret3), 4, 2, Color3_fromRGB_ret17);
                    end;

                    local v456 = 10 + math.random() * 34;
                    local v457 = math.cos(v453) * v456;
                    local v458 = math.sin(v453) * v456;
                    local Vector3_new_ret3 = Vector3.new(v457, 1.2, v458);
                    puff("TailDust", u5.Origin:PointToWorldSpace(Vector3_new_ret3), 1, 0.85);
                    local v459 = 10 + math.random() * 34;
                    local v460 = math.cos(v453) * v459;
                    local v461 = math.sin(v453) * v459;
                    local Vector3_new_ret4 = Vector3.new(v460, 1.2, v461);
                    puff("TailDust", u5.Origin:PointToWorldSpace(Vector3_new_ret4), 1, 0.7);
                    local v462 = 20 + math.random() * 24;
                    local v463 = math.cos(v453) * v462;
                    local v464 = math.sin(v453) * v462;
                    local Vector3_new_ret5 = Vector3.new(v463, 0.6, v464);
                    puff("Rubble", u5.Origin:PointToWorldSpace(Vector3_new_ret5), 2, 1.4);
                end;
            else
                local math_clamp_ret = math.clamp((p420 - u394) / 0.85, 0, 1);
                local math_clamp_ret2 = math.clamp((math_clamp_ret - 0.3) / 0.7, 0, 1);
                u391.Weight = 1 - math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2);
                local math_clamp_ret3 = math.clamp(math_clamp_ret * 2.5, 0, 1);
                local math_clamp_ret4 = math.clamp(math_clamp_ret * 1.6, 0, 1);
                local v465 = blendPitches(u217, u218, math_clamp_ret4 * math_clamp_ret4 * (3 - 2 * math_clamp_ret4) * 0.55);
                local math_clamp_ret5 = math.clamp((math_clamp_ret - 0.25) / 0.75, 0, 1);
                tailPose(u391, v465, -8.3 + -25.7 * (math_clamp_ret5 * math_clamp_ret5 * (3 - 2 * math_clamp_ret5)), StartAngle + u384 + u383.Sweep * (0.15707963267948966 * (1 - (1 - math_clamp_ret3) * (1 - math_clamp_ret3))), function(p466) -- Line: 1514
                    -- upvalues: u383 (ref), math_clamp_ret (copy)
                    local v467 = u383.Sweep * 0.12217304763960307;
                    local math_clamp_ret6 = math.clamp(math_clamp_ret * 2, 0, 1);

                    return -(v467 * (1 - (1 - (1 - math_clamp_ret6) * (1 - math_clamp_ret6)))) * math.clamp((p466 - 5) / 15, 0, 1) ^ 1.4;
                end);
            end;

            return false;
        end;

        local v468;

        if u394 <= p420 then
            v468 = done();
        else
            v468 = false;
        end;

        return v468;
    end;
end;

function u357.Rain(u469) -- Line: 1523
    -- upvalues: u5 (ref), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), kit (copy), Color3_fromRGB_ret7 (copy), sound (copy), serpentMouth (copy), puff (copy), Color3_fromRGB_ret13 (copy), Color3_fromRGB_ret6 (copy)
    local u470 = {};

    for _, v in ipairs(u469.Circles) do
        local v471 = u5.Tell:Circle({
            Linger = 0.25,
            Shock = false,
            Centre = v,
            Radius = u469.Size,
            Colour = Color3_fromRGB_ret2,
            Edge = Color3_fromRGB_ret,
            Hot = Color3_fromRGB_ret3,
            At = u469.At,
            HitAt = u469.HitAt
        });
        table.insert(u470, v471);
    end;

    local v472 = kit("VenomSpeck");
    local u473 = {};
    local u474 = {};
    local u475 = false;

    for i in ipairs(u469.Circles) do
        local CFrame_new_ret = CFrame.new();
        local Ball = Enum.PartType.Ball;
        local Part = Instance.new("Part");
        Part.Anchored = true;
        Part.CanCollide = false;
        Part.CanQuery = false;
        Part.CanTouch = false;
        Part.CastShadow = false;
        Part.Material = Enum.Material.Neon;
        Part.Color = Color3_fromRGB_ret7;
        Part.Size = Vector3.new(1.5, 1.5, 1.5);
        Part.CFrame = CFrame_new_ret;

        if Ball then
            Part.Shape = Ball;
        end;

        Part.Transparency = 1;
        Part.Parent = u5.Folder;
        Part.Material = Enum.Material.Glass;
        local Attachment = Instance.new("Attachment");
        Attachment.Parent = Part;

        if v472 then
            local v476 = v472:Clone();
            v476.Enabled = true;
            v476.Rate = 40;
            v476.Parent = Attachment;
        end;

        u473[i] = {
            Part = Part,
            Delay = (i - 1) / math.max(#u469.Circles, 1) * 0.18
        };
    end;

    local math_max_ret = math.max(u469.At, u469.HitAt - 0.6);
    local task_delay = task.delay;
    local v477 = math_max_ret - 0.05 - workspace:GetServerTimeNow();
    local math_max_ret2 = math.max(0, v477);
    local u478 = "UcVenomSpray";
    local u479 = 0.6;
    task_delay(math_max_ret2, function() -- Line: 141
        -- upvalues: u5 (ref), sound (ref), u478 (copy), u479 (copy)
        if u5 then
            sound(u478, u479);
        end;
    end);
    local task_delay2 = task.delay;
    local v480 = u469.HitAt - 0.1 - workspace:GetServerTimeNow();
    local math_max_ret3 = math.max(0, v480);
    local u481 = "UcVenomDrip";
    local u482 = 0.7;
    task_delay2(math_max_ret3, function() -- Line: 141
        -- upvalues: u5 (ref), sound (ref), u481 (copy), u482 (copy)
        if u5 then
            sound(u481, u482);
        end;
    end);

    return function(p483) -- Line: 1548
        -- upvalues: u470 (copy), u469 (copy), serpentMouth (ref), u473 (copy), math_max_ret (copy), puff (ref), u5 (ref), u475 (ref), u474 (copy), Color3_fromRGB_ret13 (ref), Color3_fromRGB_ret7 (ref), Color3_fromRGB_ret6 (ref)
        for _, v in ipairs(u470) do
            v(p483);
        end;

        if p483 < u469.HitAt then
            local v484 = serpentMouth();

            for i, v in ipairs(u473) do
                local v485 = math_max_ret + v.Delay;

                if v485 <= p483 then
                    local v486 = (p483 - v485) / math.max(u469.HitAt - v485, 0.05);
                    local math_clamp_ret = math.clamp(v486, 0, 1);

                    if not v.From then
                        v.From = v484;
                        puff("VenomSpeck", v484, 4, 1);
                    end;

                    local v487 = u5.Origin:PointToWorldSpace(u469.Circles[i] + Vector3.new(0, 0.6, 0));
                    local v488 = (v.From + v487) / 2 + Vector3.new(0, 16, 0);
                    local v489 = v.From:Lerp(v488, math_clamp_ret);
                    local v490 = v488:Lerp(v487, math_clamp_ret);
                    v.Part.CFrame = CFrame.new(v489:Lerp(v490, math_clamp_ret));
                    v.Part.Transparency = 0.15;
                    v.Part.Size = Vector3.new(1, 1, 1) * (math_clamp_ret * 0.8 + 1.1);
                end;
            end;

            return false;
        end;

        if not u475 then
            u475 = true;

            for _, v in ipairs(u473) do
                v.Part:Destroy();
            end;

            for _, v in ipairs(u469.Circles) do
                local v491 = (v.X * 13.1 + v.Z * 7.7) % 1;

                local function add(p492, p493, p494, p495, p496, p497) -- Line: 1580
                    -- upvalues: u5 (ref), u474 (ref)
                    local Vector3_new_ret = Vector3.new(0.08, p493 * 2, p493 * 2);
                    local v498 = p492 + Vector3.new(0, p495 or 0.08, 0);
                    local v499 = u5.Origin * CFrame.new(v498) * CFrame.Angles(0, 0, 1.5707963267948966);
                    local Cylinder = Enum.PartType.Cylinder;
                    local Part = Instance.new("Part");
                    Part.Anchored = true;
                    Part.CanCollide = false;
                    Part.CanQuery = false;
                    Part.CanTouch = false;
                    Part.CastShadow = false;
                    Part.Material = Enum.Material.Neon;
                    Part.Color = p494;
                    Part.Size = Vector3_new_ret;
                    Part.CFrame = v499;

                    if Cylinder then
                        Part.Shape = Cylinder;
                    end;

                    Part.Transparency = 1;
                    Part.Parent = u5.Folder;
                    Part.Material = p496;
                    table.insert(u474, {
                        Part = Part,
                        Base = p497,
                        Colour = p494
                    });
                end;

                local v500 = u469.Size * 0.9;
                local v501 = Color3_fromRGB_ret13;
                local SmoothPlastic = Enum.Material.SmoothPlastic;
                local Vector3_new_ret = Vector3.new(0.08, v500 * 2, v500 * 2);
                local v502 = u5.Origin * CFrame.new(v + Vector3.new(0, 0.065, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
                local Cylinder = Enum.PartType.Cylinder;
                local Part = Instance.new("Part");
                Part.Anchored = true;
                Part.CanCollide = false;
                Part.CanQuery = false;
                Part.CanTouch = false;
                Part.CastShadow = false;
                Part.Material = Enum.Material.Neon;
                Part.Color = v501;
                Part.Size = Vector3_new_ret;
                Part.CFrame = v502;

                if Cylinder then
                    Part.Shape = Cylinder;
                end;

                Part.Transparency = 1;
                Part.Parent = u5.Folder;
                Part.Material = SmoothPlastic;
                table.insert(u474, {
                    Base = 0.12,
                    Part = Part,
                    Colour = v501
                });
                local v503 = v;

                for i = 1, 6 do
                    local v504 = (i / 6 + v491) * 2 * 3.141592653589793;
                    local v505 = u469.Size * (math.sin(i * 2.3 + v491 * 9) * 0.08 + 0.48);
                    local v506 = math.cos(v504) * v505;
                    local v507 = math.sin(v504) * v505;
                    local v508 = v503 + Vector3.new(v506, 0, v507);
                    local v509 = u469.Size * (math.cos(i * 1.7 + v491 * 5) * 0.06 + 0.42);
                    local v510 = Color3_fromRGB_ret13;
                    local SmoothPlastic2 = Enum.Material.SmoothPlastic;
                    local Vector3_new_ret2 = Vector3.new(0.08, v509 * 2, v509 * 2);
                    local v511 = u5.Origin * CFrame.new(v508 + Vector3.new(0, 0.065, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
                    local Cylinder2 = Enum.PartType.Cylinder;
                    local Part2 = Instance.new("Part");
                    Part2.Anchored = true;
                    Part2.CanCollide = false;
                    Part2.CanQuery = false;
                    Part2.CanTouch = false;
                    Part2.CastShadow = false;
                    Part2.Material = Enum.Material.Neon;
                    Part2.Color = v510;
                    Part2.Size = Vector3_new_ret2;
                    Part2.CFrame = v511;

                    if Cylinder2 then
                        Part2.Shape = Cylinder2;
                    end;

                    Part2.Transparency = 1;
                    Part2.Parent = u5.Folder;
                    Part2.Material = SmoothPlastic2;
                    table.insert(u474, {
                        Base = 0.12,
                        Part = Part2,
                        Colour = v510
                    });
                    local _ = i;
                end;

                for i = 1, 4 do
                    local v512 = (i / 4 + v491 * 1.7) * 2 * 3.141592653589793 + 0.4;
                    local v513 = u469.Size * (i % 2 * 0.12 + 1.12);
                    local v514 = math.cos(v512) * v513;
                    local v515 = math.sin(v512) * v513;
                    local v516 = v503 + Vector3.new(v514, 0, v515);
                    local v517 = (i + math.floor(v491 * 10)) % 3 * 0.15 + 0.3;
                    local v518 = Color3_fromRGB_ret13;
                    local SmoothPlastic2 = Enum.Material.SmoothPlastic;
                    local Vector3_new_ret2 = Vector3.new(0.08, v517 * 2, v517 * 2);
                    local v519 = u5.Origin * CFrame.new(v516 + Vector3.new(0, 0.065, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
                    local Cylinder2 = Enum.PartType.Cylinder;
                    local Part2 = Instance.new("Part");
                    Part2.Anchored = true;
                    Part2.CanCollide = false;
                    Part2.CanQuery = false;
                    Part2.CanTouch = false;
                    Part2.CastShadow = false;
                    Part2.Material = Enum.Material.Neon;
                    Part2.Color = v518;
                    Part2.Size = Vector3_new_ret2;
                    Part2.CFrame = v519;

                    if Cylinder2 then
                        Part2.Shape = Cylinder2;
                    end;

                    Part2.Transparency = 1;
                    Part2.Parent = u5.Folder;
                    Part2.Material = SmoothPlastic2;
                    table.insert(u474, {
                        Base = 0.12,
                        Part = Part2,
                        Colour = v518
                    });
                    local _ = i;
                end;

                local v520 = u469.Size * 0.62;
                local v521 = Color3_fromRGB_ret7;
                local Neon = Enum.Material.Neon;
                local Vector3_new_ret2 = Vector3.new(0.08, v520 * 2, v520 * 2);
                local v522 = u5.Origin * CFrame.new(v503 + Vector3.new(0, 0.08, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
                local Cylinder2 = Enum.PartType.Cylinder;
                local Part2 = Instance.new("Part");
                Part2.Anchored = true;
                Part2.CanCollide = false;
                Part2.CanQuery = false;
                Part2.CanTouch = false;
                Part2.CastShadow = false;
                Part2.Material = Enum.Material.Neon;
                Part2.Color = v521;
                Part2.Size = Vector3_new_ret2;
                Part2.CFrame = v522;

                if Cylinder2 then
                    Part2.Shape = Cylinder2;
                end;

                Part2.Transparency = 1;
                Part2.Parent = u5.Folder;
                Part2.Material = Neon;
                table.insert(u474, {
                    Base = 0.5,
                    Part = Part2,
                    Colour = v521
                });
                local v523 = v491 * 6.28;
                local v524 = u469.Size * 0.18;
                local v525 = math.cos(v523) * v524;
                local v526 = math.sin(v523) * v524;
                local v527 = v503 + Vector3.new(v525, 0, v526);
                local v528 = u469.Size * 0.22;
                local v529 = Color3_fromRGB_ret6:Lerp(Color3_fromRGB_ret7, 0.6);
                local Neon2 = Enum.Material.Neon;
                local Vector3_new_ret3 = Vector3.new(0.08, v528 * 2, v528 * 2);
                local v530 = u5.Origin * CFrame.new(v527 + Vector3.new(0, 0.09, 0)) * CFrame.Angles(0, 0, 1.5707963267948966);
                local Cylinder3 = Enum.PartType.Cylinder;
                local Part3 = Instance.new("Part");
                Part3.Anchored = true;
                Part3.CanCollide = false;
                Part3.CanQuery = false;
                Part3.CanTouch = false;
                Part3.CastShadow = false;
                Part3.Material = Enum.Material.Neon;
                Part3.Color = v529;
                Part3.Size = Vector3_new_ret3;
                Part3.CFrame = v530;

                if Cylinder3 then
                    Part3.Shape = Cylinder3;
                end;

                Part3.Transparency = 1;
                Part3.Parent = u5.Folder;
                Part3.Material = Neon2;
                table.insert(u474, {
                    Base = 0.55,
                    Part = Part3,
                    Colour = v529
                });
                local v531 = u5.Origin:PointToWorldSpace(v503 + Vector3.new(0, 0.5, 0));
                puff("SlimeSplash", v531, 6, 1.1);
                puff("VenomDots", v531, 8, 1);
            end;
        end;

        local v532 = p483 - u469.HitAt;

        if u469.Pool <= v532 then
            for _, v in ipairs(u474) do
                v.Part:Destroy();
            end;

            return true;
        end;

        local math_clamp_ret = math.clamp(v532 - (u469.Pool - 1), 0, 1);
        local math_clamp_ret2 = math.clamp(v532 / 0.25, 0, 1);

        for _, v in ipairs(u474) do
            v.Part.Transparency = v.Base + (1 - v.Base) * math_clamp_ret;
            v.Part.Color = Color3_fromRGB_ret6:Lerp(v.Colour, math_clamp_ret2);
        end;

        return false;
    end;
end;

function u357.Tighten(u533) -- Line: 1618
    -- upvalues: u5 (ref), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), sound (copy), Tells (copy), puff (copy)
    local v534 = u5.Radius - u533.Band;
    local u535 = u5.Tell:Area({
        Centre = Vector3.new(0, 0, 0),
        A0 = 0,
        A1 = 6.283185307179586,
        Linger = 0.4,
        Inner = v534,
        Outer = u5.Radius,
        Colour = Color3_fromRGB_ret2,
        Edge = Color3_fromRGB_ret,
        Hot = Color3_fromRGB_ret3,
        At = u533.At,
        HitAt = u533.HitAt
    });
    local u536 = {};

    for i = 1, 12 do
        local v537 = (i - 0.5) / 12 * 2 * 3.141592653589793;
        local l_ipairs = ipairs;
        local Tell = u5.Tell;
        local v538 = v534 + u533.Band * 0.5;
        local v539 = math.cos(v537) * v538;
        local v540 = math.sin(v537) * v538;
        local Vector3_new_ret = Vector3.new(v539, 0, v540);
        local v541 = math.cos(v537) * 1;
        local v542 = math.sin(v537) * 1;
        local _ = i;

        for _, v in l_ipairs(Tell:Chevron(Vector3_new_ret, -Vector3.new(v541, 0, v542), 2.6, Color3_fromRGB_ret3, 1, 0.06)) do
            table.insert(u536, v);
        end;
    end;

    local task_delay = task.delay;
    local v543 = u533.At - workspace:GetServerTimeNow();
    local math_max_ret = math.max(0, v543);
    local u544 = "UcCoilDrag";
    local u545 = 0.9;
    task_delay(math_max_ret, function() -- Line: 141
        -- upvalues: u5 (ref), sound (ref), u544 (copy), u545 (copy)
        if u5 then
            sound(u544, u545);
        end;
    end);
    local task_delay2 = task.delay;
    local v546 = u533.HitAt - 0.1 - workspace:GetServerTimeNow();
    local math_max_ret2 = math.max(0, v546);
    local u547 = "UcConstrict";
    local u548 = 1;
    task_delay2(math_max_ret2, function() -- Line: 141
        -- upvalues: u5 (ref), sound (ref), u547 (copy), u548 (copy)
        if u5 then
            sound(u547, u548);
        end;
    end);

    return function(p549) -- Line: 1630
        -- upvalues: u533 (copy), Tells (ref), u536 (copy), u5 (ref), puff (ref), u535 (copy)
        if p549 < u533.HitAt then
            local math_clamp_ret = math.clamp((p549 - u533.At) / (u533.HitAt - u533.At), 0, 1);
            Tells.SetAlpha(u536, 1 - (math_clamp_ret * 0.55 + 0.3) * (1 - p549 * 2.4 % 1));
        else
            Tells.Clear(u536);

            if not u533.Shook then
                u533.Shook = true;
                u5.Shake = {
                    Size = 1.1,
                    Length = 0.45,
                    Until = workspace:GetServerTimeNow() + 0.45
                };

                for i = 1, 16 do
                    local v550 = i / 16 * 2 * 3.141592653589793;
                    local v551 = u5.Radius - u533.Band / 2;
                    local v552 = math.cos(v550) * v551;
                    local v553 = math.sin(v550) * v551;
                    local Vector3_new_ret = Vector3.new(v552, 0.6, v553);
                    local v554 = u5.Origin:PointToWorldSpace(Vector3_new_ret);
                    puff("Rubble", v554, 3, 1);
                    puff("TailDust", v554, 1, 0.9);
                    local _ = i;
                end;
            end;
        end;

        return u535(p549);
    end;
end;

function u357.Bolts(u555) -- Line: 1652
    -- upvalues: u5 (ref), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret8 (copy), FX (copy), sound (copy), puff (copy), Color3_fromRGB_ret9 (copy), boltSpot (copy)
    local Tell = u5.Tell;
    local u556 = {};

    for i in ipairs(u555.Shots) do
        u556[i] = Tell:Orb({
            Size = 1.8,
            Shards = 2,
            Spin = 9,
            Trail = true,
            Shell = false,
            Light = false,
            Pulse = false,
            Core = Color3_fromRGB_ret4,
            Glow = Color3_fromRGB_ret8
        });
    end;

    local u557 = Tell:Orb({
        Size = 2.4,
        Shards = 6,
        Rings = 2,
        Spin = 7,
        Light = 14,
        Shell = false,
        Core = Color3_fromRGB_ret4,
        Glow = Color3_fromRGB_ret8
    });
    local u558 = false;
    u5.Popped[u555.Id] = u5.Popped[u555.Id] or {};
    local v559 = u555.At + (u555.HitAt - u555.At) * 0.55;
    local v560 = FX:FindFirstChild("Under") and FX.Under:FindFirstChild("Sounds");

    if v560 then
        v560 = v560:FindFirstChild("VaelVolleyCast");
    end;

    local v561 = v559 - (v560 and v560:GetAttribute("Lead") or 0);
    local task_delay = task.delay;
    local v562 = v561 - workspace:GetServerTimeNow();
    local math_max_ret = math.max(0, v562);
    local u563 = "VaelVolleyCast";
    local u564 = 1;
    task_delay(math_max_ret, function() -- Line: 141
        -- upvalues: u5 (ref), sound (ref), u563 (copy), u564 (copy)
        if u5 then
            sound(u563, u564);
        end;
    end);
    local task_delay2 = task.delay;
    local v565 = v559 - workspace:GetServerTimeNow();
    local math_max_ret2 = math.max(0, v565);
    local u566 = "VaelVolleyFly";
    local u567 = 1;
    task_delay2(math_max_ret2, function() -- Line: 141
        -- upvalues: u5 (ref), sound (ref), u566 (copy), u567 (copy)
        if u5 then
            sound(u566, u567);
        end;
    end);
    local u568 = u5.Origin:PointToWorldSpace(u555.Origin);

    return function(p569) -- Line: 1665
        -- upvalues: u555 (copy), u5 (ref), u568 (copy), u557 (copy), u558 (ref), puff (ref), Color3_fromRGB_ret9 (ref), boltSpot (ref), u556 (copy)
        if p569 >= u555.HitAt then
            if not u558 then
                u558 = true;
                u557:Destroy();
            end;

            local v570 = p569 - u555.HitAt;
            local v571 = false;

            for i, v in ipairs(u555.Shots) do
                local v572 = u556[i];

                if not v572.Gone then
                    local v573 = boltSpot(u555, v, v570);
                    local v574;

                    if Vector3.new(v573.X, 0, v573.Z).Magnitude > u5.Radius + 1 then
                        v574 = v570 > 0.5;
                    else
                        v574 = false;
                    end;

                    if u5.Popped[u555.Id][i] or (v574 or u555.Life < v570) then
                        if u5.Popped[u555.Id][i] then
                            puff("RuneShards", v572.Core.Position, 8, 0.8, Color3_fromRGB_ret9);
                        end;

                        v572.Gone = true;
                        v572:Destroy();
                    else
                        v572:Place(u5.Origin * CFrame.new(v573), p569, 0, 1);
                        v571 = true;
                    end;
                end;
            end;

            return not v571;
        end;

        local math_clamp_ret = math.clamp((p569 - u555.At) / (u555.HitAt - u555.At), 0, 1);
        local Rigs = u5.Rigs;

        if Rigs then
            Rigs = Rigs.Vael;
        end;

        local v575;

        if Rigs and (Rigs.Parent and Rigs.PrimaryPart) then
            local v576 = Rigs:FindFirstChild("Right Arm");

            if v576 then
                v575 = v576.Position - v576.CFrame.UpVector * v576.Size.Y * 0.5;
            else
                v575 = Rigs.PrimaryPart.Position + Vector3.new(0, 2, 0);
            end;
        else
            v575 = nil;
        end;

        local v577 = v575 or u568;

        if math_clamp_ret < 0.55 then
            u557:Place(CFrame.new(v577), p569, 0, math_clamp_ret * 1.1 / 0.55 + 0.3);
        else
            if not u558 then
                u558 = true;
                u557:Destroy();
                puff("RuneShards", v577, 10, 0.8, Color3_fromRGB_ret9);
            end;

            local math_clamp_ret2 = math.clamp((math_clamp_ret - 0.55) / 0.44999999999999996, 0, 1);
            local v578 = math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2);

            for i, v in ipairs(u555.Shots) do
                local v579 = boltSpot(u555, v, 0);
                local v580 = u5.Origin:PointToWorldSpace(v579);
                local v581 = u556[i];
                local CFrame_new = CFrame.new;
                local v582 = v577:Lerp(v580, v578);
                local v583 = math.sin(v578 * 3.141592653589793) * 2.5;
                v581:Place(CFrame_new(v582 + Vector3.new(0, v583, 0)), p569, 0, 1);
            end;
        end;

        return false;
    end;
end;

function u357.Gaze(u584) -- Line: 1712
    -- upvalues: Color3_fromRGB_ret9 (copy), u5 (ref), sound (copy), LocalPlayer (copy), gazeCueShow (copy), gazeCueStep (copy), Color3_fromRGB_ret5 (copy)
    local Target = u584.Target;
    local v585;

    if Target then
        v585 = Target:FindFirstChild("Head");
    else
        v585 = Target;
    end;

    if not v585 then
        return function() -- Line: 1716
            return true;
        end;
    end;

    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Size = UDim2.fromOffset(84, 84);
    BillboardGui.StudsOffset = Vector3.new(0, 3.6, 0);
    BillboardGui.AlwaysOnTop = true;
    BillboardGui.LightInfluence = 0;
    BillboardGui.Adornee = v585;
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Image = "rbxassetid://130281187546402";
    ImageLabel.ImageColor3 = Color3_fromRGB_ret9;
    ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    ImageLabel.Position = UDim2.fromScale(0.5, 0.5);
    ImageLabel.Size = UDim2.fromScale(0.2, 0.2);
    ImageLabel.Parent = BillboardGui;
    BillboardGui.Parent = u5.Folder;
    u5.Gazes[u584.Id] = {
        Gui = BillboardGui,
        Eye = ImageLabel
    };
    local task_delay = task.delay;
    local v586 = u584.At - workspace:GetServerTimeNow();
    local math_max_ret = math.max(0, v586);
    local u587 = "UcGazeLock";
    local u588 = 0.8;
    task_delay(math_max_ret, function() -- Line: 141
        -- upvalues: u5 (ref), sound (ref), u587 (copy), u588 (copy)
        if u5 then
            sound(u587, u588);
        end;
    end);

    if Target == LocalPlayer.Character then
        gazeCueShow(u584);
    end;

    return function(p589) -- Line: 1740
        -- upvalues: u5 (ref), u584 (copy), BillboardGui (copy), gazeCueStep (ref), ImageLabel (copy), Color3_fromRGB_ret9 (ref), Color3_fromRGB_ret5 (ref)
        local v590 = u5.Gazes[u584.Id];

        if not v590 or v590.Done then
            local v591 = u5 and u5.GazeCue;

            if v591 and u5.GazeCueId == u584.Id then
                u5.GazeCueId = nil;
                v591.Visible = false;
            end;

            BillboardGui:Destroy();
            u5.Gazes[u584.Id] = nil;

            return true;
        end;

        gazeCueStep(u584, p589);

        if p589 < u584.HitAt then
            local math_clamp_ret = math.clamp((p589 - u584.At) / (u584.HitAt - u584.At), 0, 1);
            ImageLabel.Size = UDim2.fromScale(math_clamp_ret * 0.7 + 0.3, math_clamp_ret * 0.7 + 0.3);
            ImageLabel.ImageTransparency = 0.6 - math_clamp_ret * 0.6;

            return false;
        end;

        local v592 = math.sin(p589 * 9) * 0.06 + 1;
        ImageLabel.Size = UDim2.fromScale(v592, v592);
        ImageLabel.ImageTransparency = 0;
        ImageLabel.ImageColor3 = Color3_fromRGB_ret9:Lerp(Color3_fromRGB_ret5, math.clamp((p589 - u584.HitAt) / (u584.EndAt - u584.HitAt), 0, 1) * 0.5);

        if u584.EndAt + 0.5 >= p589 then
            return false;
        end;

        local v593 = u5 and u5.GazeCue;

        if v593 and u5.GazeCueId == u584.Id then
            u5.GazeCueId = nil;
            v593.Visible = false;
        end;

        BillboardGui:Destroy();
        u5.Gazes[u584.Id] = nil;

        return true;
    end;
end;

function u357.Lunge(u594) -- Line: 1769
    -- upvalues: u5 (ref), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy), sound (copy), puff (copy), Color3_fromRGB_ret6 (copy)
    local u595 = {};
    local Tell = u5.Tell;
    local v596 = (u594.Finish - u594.Origin) * Vector3.new(1, 0, 1);
    local v597 = v596.Magnitude > 0.01 and v596.Unit or Vector3.new(1, 0, 0);
    local Vector3_new_ret = Vector3.new(-v597.Z, 0, v597.X);
    table.insert(u595, Tell:Strip(u594.Origin, u594.Finish, u594.Width, Color3_fromRGB_ret2, 1, 0));

    for _, v in ipairs({ -1, 1 }) do
        table.insert(u595, Tell:Strip(u594.Origin + Vector3_new_ret * v * u594.Width / 2, u594.Finish + Vector3_new_ret * v * u594.Width / 2, 0.4, Color3_fromRGB_ret, 1, 0.04));
    end;

    for _, v in ipairs({ 0.2, 0.4, 0.6, 0.8 }) do
        for _, v2 in ipairs(Tell:Chevron(u594.Origin:Lerp(u594.Finish, v), v597, math.min(u594.Width * 0.6, 3.4), Color3_fromRGB_ret3, 1, 0.06)) do
            table.insert(u595, v2);
        end;
    end;

    local task_delay = task.delay;
    local v598 = u594.At - workspace:GetServerTimeNow();
    local math_max_ret = math.max(0, v598);
    local u599 = "UcThroatSwell";
    local u600 = 0.6;
    task_delay(math_max_ret, function() -- Line: 141
        -- upvalues: u5 (ref), sound (ref), u599 (copy), u600 (copy)
        if u5 then
            sound(u599, u600);
        end;
    end);
    local task_delay2 = task.delay;
    local v601 = u594.HitAt - 0.15 - workspace:GetServerTimeNow();
    local math_max_ret2 = math.max(0, v601);
    local u602 = "UcBite";
    local u603 = 1;
    task_delay2(math_max_ret2, function() -- Line: 141
        -- upvalues: u5 (ref), sound (ref), u602 (copy), u603 (copy)
        if u5 then
            sound(u602, u603);
        end;
    end);
    u5.Rear = {
        At = u594.At,
        HitAt = u594.HitAt
    };
    local u604 = false;

    return function(p605) -- Line: 1788
        -- upvalues: u594 (copy), u595 (copy), u604 (ref), u5 (ref), puff (ref), Color3_fromRGB_ret6 (ref)
        if p605 < u594.HitAt then
            local At = u594.At;
            local v606 = (p605 - At) / math.max(u594.HitAt - At, 0.01);
            local math_clamp_ret = math.clamp(v606, 0, 1);
            local v607 = math_clamp_ret > 0.7 and math.sin(p605 * 40) * 0.08 or 0;
            local v608 = 0.82 - math_clamp_ret * 0.42 + v607 - 0.15;

            for _, v in ipairs(u595) do
                if v.Parent then
                    v.Transparency = v608;
                end;
            end;

            return false;
        end;

        if not u604 then
            u604 = true;

            for _, v in ipairs({ 0.25, 0.5, 0.75 }) do
                local v609 = u594.Origin:Lerp(u594.Finish, v) + Vector3.new(0, 0.6, 0);
                local v610 = u5.Origin:PointToWorldSpace(v609);
                puff("Rubble", v610, 4, 1);
                puff("TailDust", v610, 1, 1);
            end;
        end;

        local v611 = u595;
        local v612 = (p605 - u594.HitAt) / 0.35;

        if v612 >= 1 then
            for _, v in ipairs(v611) do
                v:Destroy();
            end;

            return true;
        end;

        local v613 = 0.1 + 0.9 * v612;
        local v614 = Color3_fromRGB_ret6;

        for _, v in ipairs(v611) do
            if v.Parent then
                v.Transparency = v613;

                if v614 then
                    v.Color = v614;
                end;
            end;
        end;

        return false;
    end;
end;

local function ownRoot() -- Line: 1805
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;
    local v615;

    if Character then
        v615 = Character:FindFirstChild("HumanoidRootPart");
    else
        v615 = Character;
    end;

    if Character and (Character:GetAttribute("Fallen") ~= true and v615) then
        return v615;
    end;

    return nil;
end;

local function lookFrom(p616, p617) -- Line: 1814
    -- upvalues: u5 (ref)
    return u5.Origin * CFrame.lookAt(p616, p617);
end;

local function playerFrame() -- Line: 1818
    -- upvalues: LocalPlayer (copy), u5 (ref), headAngle (copy), now (copy)
    local Character = LocalPlayer.Character;
    local v618;

    if Character then
        v618 = Character:FindFirstChild("HumanoidRootPart");
    else
        v618 = Character;
    end;

    if not (Character and (Character:GetAttribute("Fallen") ~= true and v618)) then
        v618 = nil;
    end;

    if not v618 then
        return u5.Origin * CFrame.lookAt(u5.Overview, Vector3.new(0, 0, 0));
    end;

    local v619 = u5.Origin:PointToObjectSpace(v618.Position);
    local v620 = v619 + Vector3.new(0, 1.5, 0) + Vector3.new(0, 0, 0);
    local v621 = headAngle(now());
    local HeadRadius = u5.HeadRadius;
    local v622 = math.cos(v621) * HeadRadius;
    local v623 = math.sin(v621) * HeadRadius;
    local v624 = (Vector3.new(v622, 0, v623) - v619) * Vector3.new(1, 0, 1);

    return u5.Origin * CFrame.lookAt(v620 - ((v624.Magnitude > 4 and v624.Unit or Vector3.new(0, 0, -1)) * 0.9781476007338057 - Vector3.new(0, 0.20791169, 0)) * u5.CameraStart, v620);
end;

local function rideEyeLook(p625) -- Line: 1832
    -- upvalues: u5 (ref)
    local Times = u5.Times;
    local math_clamp_ret = math.clamp((p625 - Times.Rise) / (Times.Land - Times.Rise), 0, 1);
    local v626 = 1 - (1 - math_clamp_ret) ^ 2.2;
    local v627 = 92 - v626 * 22;
    local Vector3_new_ret = Vector3.new(6.123233995736766e-17 * v627, v626 * 136 + -150 or 0, 1 * v627);

    return Vector3_new_ret, Vector3.new(4.898587196589413e-16, Vector3_new_ret.Y + 30 + v626 * 30 or 0, 8), math_clamp_ret;
end;

local function introFrame(p628) -- Line: 1841
    -- upvalues: u5 (ref), rideEyeLook (copy), playerFrame (copy)
    local Times = u5.Times;
    local Fov = u5.Fov;

    if p628 < Times.Rise then
        local v629 = (p628 - Times.Push) / math.max(Times.Rise - Times.Push, 0.01);
        local math_clamp_ret = math.clamp(v629, 0, 1);
        local CFrame_lookAt_ret = CFrame.lookAt(u5.LowEye, u5.LowLook);

        if math_clamp_ret < 0.62 then
            local math_clamp_ret2 = math.clamp(math_clamp_ret / 0.62, 0, 1);
            local v630 = math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2);

            return u5.StartCamera:Lerp(CFrame_lookAt_ret, v630) * CFrame.Angles(0, 0, -0.10471975511965978 * v630), Fov + 6 * v630;
        end;

        local v631 = (math_clamp_ret - 0.62) / 0.38;
        local v632 = v631 * v631;
        local v633 = u5.LowEye:Lerp(u5.SweepEye, v632);
        local v634 = u5.LowLook:Lerp(u5.SweepLook, (math.min(1, v632 * 1.4)));

        if u5.SlamAt < p628 then
            v634 = v634 + Vector3.new(0, (p628 - u5.SlamAt) * 70, 0);
        end;

        return CFrame.lookAt(v633, v634) * CFrame.Angles(0, 0, (1 - v632) * -0.10471975511965978), Fov + 6 - v632 * 12;
    end;

    if p628 < Times.Land then
        local v635, v636, v637 = rideEyeLook(p628);
        local v638 = math.sin(v637 * 3.141592653589793) * 0.15707963267948966;

        return u5.Origin * CFrame.lookAt(v635, v636) * CFrame.Angles(0, 0, v638), Fov + 22 - 14 * v637;
    end;

    if p628 < Times.Head then
        local math_clamp_ret = math.clamp((p628 - Times.Land) / (Times.Head - Times.Land), 0, 1);
        local v639 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
        local v640 = (Vector3.new(0, 3, 36)):Lerp(Vector3.new(0, 20, 44), v639);
        local v641 = (Vector3.new(0, 24, 8)):Lerp(Vector3.new(0, 6, -10), v639);

        return u5.Origin * CFrame.lookAt(v640, v641), Fov + 6 * (1 - v639);
    end;

    if p628 >= Times.Settle then
        local math_clamp_ret = math.clamp((p628 - Times.Settle) / (Times.Control - Times.Settle), 0, 1);
        local HeadStart = u5.HeadStart;
        local HeadRadius = u5.HeadRadius;
        local v642 = math.cos(HeadStart) * HeadRadius;
        local v643 = math.sin(HeadStart) * HeadRadius;
        local Vector3_new_ret = Vector3.new(v642, 10, v643);

        return (u5.Origin * CFrame.lookAt(Vector3.new(3, 6.5, 25), Vector3_new_ret)):Lerp(playerFrame(), math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)), Fov;
    end;

    local math_clamp_ret = math.clamp((p628 - Times.Head) / (Times.Settle - Times.Head), 0, 1);
    local math_clamp_ret2 = math.clamp(math_clamp_ret, 0, 1);
    local v644 = math_clamp_ret2 * math_clamp_ret2 * (3 - 2 * math_clamp_ret2);
    local v645 = (Vector3.new(4, 7, 30)):Lerp(Vector3.new(3, 6.5, 25), v644);
    local HeadStart = u5.HeadStart;
    local HeadRadius = u5.HeadRadius;
    local v646 = math.cos(HeadStart) * HeadRadius;
    local v647 = math.sin(HeadStart) * HeadRadius;
    local Vector3_new_ret = Vector3.new(v646, 13 + 3 * v644 or 0, v647);

    return u5.Origin * CFrame.lookAt(v645, Vector3_new_ret), Fov - 4 * (1 - v644) - math.sin(math_clamp_ret * 3.141592653589793) * 12;
end;

local function handCamera() -- Line: 1881
    -- upvalues: u5 (ref), LocalPlayer (copy), playerFrame (copy)
    if u5.Handed then
        return;
    end;

    u5.Handed = true;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v648 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");
    u5.Zoom = u5.Zoom or LocalPlayer.CameraMaxZoomDistance;
    u5.MinZoom = u5.MinZoom or LocalPlayer.CameraMinZoomDistance;
    workspace_CurrentCamera.CFrame = playerFrame();
    workspace_CurrentCamera.FieldOfView = u5.Fov;
    LocalPlayer.CameraMinZoomDistance = u5.CameraStart;
    LocalPlayer.CameraMaxZoomDistance = u5.CameraStart;
    workspace_CurrentCamera.CameraType = Enum.CameraType.Custom;

    if v648 then
        workspace_CurrentCamera.CameraSubject = v648;
    end;

    task.delay(0.15, function() -- Line: 1898
        -- upvalues: u5 (ref), LocalPlayer (ref)
        if u5 then
            LocalPlayer.CameraMinZoomDistance = u5.MinZoom;
            LocalPlayer.CameraMaxZoomDistance = u5.Zoom;
        end;
    end);
end;

local function shakeOffset(p649) -- Line: 1906
    -- upvalues: LocalPlayer (copy), u5 (ref)
    local v650 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");

    if not v650 then
        return;
    end;

    local Shake = u5.Shake;

    if not Shake or p649 >= Shake.Until then
        if v650.CameraOffset ~= Vector3.new(0, 0, 0) then
            v650.CameraOffset = Vector3.new(0, 0, 0);
        end;

        return;
    end;

    local v651 = Shake.Size * (Shake.Until - p649) / Shake.Length;
    local v652 = (math.random() - 0.5) * v651;
    local v653 = (math.random() - 0.5) * v651;
    v650.CameraOffset = Vector3.new(0, 0, 0) + Vector3.new(v652, v653, 0);
end;

local function reportHit(p654, p655) -- Line: 1920
    local Remotes = game.ReplicatedStorage:FindFirstChild("Remotes");

    if Remotes then
        Remotes = Remotes:FindFirstChild("PlayerRequest");
    end;

    if Remotes then
        Remotes:FireServer("PhaseHit", p654, p655);
    end;
end;

local function checkHits(p656) -- Line: 1928
    -- upvalues: u5 (ref), LocalPlayer (copy), RealTimeHits (copy)
    local Checks = u5.Checks;

    if not Checks or #Checks == 0 then
        return;
    end;

    local Character = LocalPlayer.Character;
    local v657;

    if Character then
        v657 = Character:FindFirstChild("HumanoidRootPart");
    else
        v657 = Character;
    end;

    if not (Character and (Character:GetAttribute("Fallen") ~= true and v657)) then
        v657 = nil;
    end;

    if v657 then
        v657 = u5.Origin:PointToObjectSpace(v657.Position);
    end;

    local v658 = {};

    for _, v in ipairs(Checks) do
        local Info = v.Info;

        if v657 then
            local v659;

            if Info.Target == nil then
                v659 = false;
            else
                v659 = Info.Target == LocalPlayer.Character;
            end;

            local v660, v661 = RealTimeHits.Crown(Info, p656, v657, v.Memo, nil, u5.Popped[Info.Id], v659);

            if v660 then
                local Id = Info.Id;
                local Remotes = game.ReplicatedStorage:FindFirstChild("Remotes");

                if Remotes then
                    Remotes = Remotes:FindFirstChild("PlayerRequest");
                end;

                if Remotes then
                    Remotes:FireServer("PhaseHit", Id, v661);
                end;
            end;
        end;

        if not v.Memo.Done and p656 <= RealTimeHits.EndOf(Info) + 0.5 then
            table.insert(v658, v);
        end;
    end;

    u5.Checks = v658;
end;

local function step(p662) -- Line: 1951
    -- upvalues: u5 (ref), checkHits (copy), updateHead (copy), updateDread (copy), Lighting (copy), puff (copy), sound (copy), hud (copy), introFrame (copy), handCamera (copy), shakeOffset (copy), LocalPlayer (copy)
    if not u5 then
        return;
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();
    local success, result = pcall(checkHits, ServerTimeNow);

    if not success then
        warn("[CrownFX] hit check: " .. tostring(result));
    end;

    updateHead(ServerTimeNow);

    if u5.PromptUntil and u5.PromptUntil < ServerTimeNow then
        u5.PromptUntil = nil;

        if u5.Prompt then
            u5.Prompt.Visible = false;
        end;
    end;

    updateDread(ServerTimeNow);
    local v663 = Lighting:FindFirstChildOfClass("Atmosphere");

    if v663 and not u5.AirDone then
        local AirBase = u5.AirBase;

        if not AirBase then
            if math.abs(v663.Density - 0.32) < 0.01 then
                AirBase = v663.Density or nil;
            else
                AirBase = nil;
            end;
        end;

        u5.AirBase = AirBase;

        if u5.AirBase then
            local v664 = (ServerTimeNow - u5.Times.Land) / math.max(u5.Times.Control - u5.Times.Land, 0.1);
            local math_clamp_ret = math.clamp(v664, 0, 1);
            v663.Density = u5.AirBase * (ServerTimeNow < u5.Times.Land and 0.12 or 0.35 + 0.65 * (math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret)));

            if u5.Times.Control <= ServerTimeNow then
                v663.Density = u5.AirBase;
                u5.AirDone = true;
            end;
        end;
    end;

    local v665 = {};

    for _, v in ipairs(u5.Visuals) do
        local success2, result2 = pcall(v, ServerTimeNow);

        if success2 and not result2 then
            table.insert(v665, v);
        elseif not success2 then
            warn("[CrownFX] " .. tostring(result2));
        end;
    end;

    u5.Visuals = v665;

    if not u5.Landed and u5.Times.Land + 0.62 * u5.Pace <= ServerTimeNow then
        u5.Landed = true;

        for _, v in ipairs(u5.Spawns) do
            puff("DustBurst", u5.Origin:PointToWorldSpace(v + Vector3.new(0, 1, 0)), 1, 0.8);
        end;

        u5.Shake = {
            Size = 0.8,
            Length = 0.35,
            Until = workspace:GetServerTimeNow() + 0.35
        };
        sound("UcConstrict", 0.8);
    end;

    if not u5.Risen and u5.Times.Head + 0.35 * u5.Pace <= ServerTimeNow then
        u5.Risen = true;
        u5.Shake = {
            Size = 1.2,
            Length = 0.6,
            Until = workspace:GetServerTimeNow() + 0.6
        };
        sound("UcThroatSwell", 1);
    end;

    if not (u5.Downed or u5.HudAt and ServerTimeNow - u5.HudAt <= 0.5) then
        u5.HudAt = ServerTimeNow;
        pcall(hud, true);
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if ServerTimeNow < u5.Times.Control then
        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;
        local v666, v667 = introFrame(ServerTimeNow);
        local v668 = (not u5.Shake or ServerTimeNow >= u5.Shake.Until) and 0 or u5.Shake.Size * (u5.Shake.Until - ServerTimeNow) / u5.Shake.Length;

        if v668 > 0 then
            v666 = v666 * CFrame.new((math.random() - 0.5) * v668, (math.random() - 0.5) * v668, 0);
        end;

        workspace_CurrentCamera.CFrame = v666;
        workspace_CurrentCamera.FieldOfView = v667;
    elseif u5.Downed then
        workspace_CurrentCamera.CameraType = Enum.CameraType.Scriptable;

        if u5.LastCam then
            workspace_CurrentCamera.CFrame = u5.LastCam;
        end;
    else
        if u5.Handed and workspace_CurrentCamera.CameraType ~= Enum.CameraType.Custom then
            u5.Handed = false;
        end;

        handCamera();
        shakeOffset(ServerTimeNow);
        local Character = LocalPlayer.Character;
        local v669;

        if Character then
            v669 = Character:FindFirstChild("HumanoidRootPart");
        else
            v669 = Character;
        end;

        if not (Character and (Character:GetAttribute("Fallen") ~= true and v669)) then
            v669 = nil;
        end;

        if v669 and v669.Position.Y > u5.Origin.Position.Y - 60 then
            u5.LastCam = workspace_CurrentCamera.CFrame;
        end;
    end;

    if u5.Flash then
        local Flash = u5.Flash;
        local v670 = (ServerTimeNow - Flash.At) / math.max(Flash.Length, 0.01);
        local math_clamp_ret = math.clamp(v670, 0, 1);
        Flash.Frame.BackgroundTransparency = Flash.In and 1 - (1 - Flash.Peak) * math_clamp_ret or Flash.Peak + (1 - Flash.Peak) * math_clamp_ret;
    end;

    if not (u5.Downed or (not LocalPlayer.Character or LocalPlayer.Character:GetAttribute("Fallen") ~= true)) then
        u5.Downed = true;
        local LockControls = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).LockControls;
        local ClientHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
        pcall(LockControls, ClientHandler, true);
    end;
end;

local function ledgeParty() -- Line: 2047
    local v671 = {};

    for _, v in ipairs({ "Players", "Allies" }) do
        local v672 = workspace:FindFirstChild(v);

        for _, v2 in ipairs(v672 and v672:GetChildren() or {}) do
            if v2:IsA("Model") and (v2:FindFirstChild("HumanoidRootPart") and v2:GetAttribute("Dead") ~= true) then
                table.insert(v671, v2);
            end;
        end;
    end;

    return v671;
end;

local function setHidden(p673, p674) -- Line: 2060
    for _, v in ipairs(p673) do
        for _, descendant in ipairs(v:GetDescendants()) do
            if descendant:IsA("BasePart") or descendant:IsA("Decal") then
                descendant.LocalTransparencyModifier = p674 and 1 or 0;
            end;
        end;
    end;
end;

local function flungCopy(p675) -- Line: 2070
    -- upvalues: u5 (ref)
    local Archivable = p675.Archivable;
    p675.Archivable = true;
    local success, result = pcall(p675.Clone, p675);
    p675.Archivable = Archivable;

    if not (success and result) then
        return nil;
    end;

    for _, descendant in ipairs(result:GetDescendants()) do
        if descendant:IsA("Script") or (descendant:IsA("LocalScript") or (descendant:IsA("ModuleScript") or (descendant:IsA("BillboardGui") or (descendant:IsA("Sound") or descendant:IsA("ParticleEmitter"))))) then
            descendant:Destroy();
        elseif descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.LocalTransparencyModifier = 0;
        elseif descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = 0;
        end;
    end;

    local v676 = result:FindFirstChildOfClass("Humanoid");

    if v676 then
        v676.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
        v676.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
    end;

    result.Name = "Flung";
    result.Parent = u5.Folder;

    return result;
end;

local function ledgeShots(p677) -- Line: 2101
    -- upvalues: ledgeParty (copy), u5 (ref)
    local v678 = ledgeParty();
    local v679 = Vector3.new(0, 0, 0);

    for _, v in ipairs(v678) do
        v679 = v679 + v.HumanoidRootPart.Position;
    end;

    local v680 = #v678 > 0 and v679 / #v678 or u5.StartCamera.Position;
    local Boss = p677.Boss;

    if Boss then
        Boss = Boss:FindFirstChild("Head", true);
    end;

    local v681 = Boss and (Boss:IsA("BasePart") and Boss.Position) or v680 + Vector3.new(-20, 15, 0);
    local v682 = (v681 - v680) * Vector3.new(1, 0, 1);
    local v683 = v682.Magnitude > 1 and v682.Unit or Vector3.new(-1, 0, 0);
    local v684 = v683:Cross(Vector3.new(0, 1, 0));
    u5.Party = v678;
    u5.PartyCentre = v680;
    u5.LedgeHead = v681;
    u5.LowEye = v680 - v683 * 20 + v684 * 4 + Vector3.new(0, 3, 0);
    u5.LowLook = v681 + Vector3.new(0, 11, 0);
    u5.SweepEye = v680 - v683 * 16 - v684 * 10 + Vector3.new(0, 7, 0);
    u5.SweepLook = v680 + Vector3.new(0, 3, 0);
    u5.SlamAt = p677.Times.Rise - 0.25;
end;

local function ledgeAnims(p685) -- Line: 2124
    -- upvalues: u5 (ref)
    local Boss = p685.Boss;
    local u686;

    if Boss then
        u686 = Boss:FindFirstChildWhichIsA("Animator", true);
    else
        u686 = Boss;
    end;

    if not u686 then
        return;
    end;

    local function load(p687) -- Line: 2130
        -- upvalues: u686 (copy)
        local Animation = Instance.new("Animation");
        Animation.AnimationId = p687;
        local success, result = pcall(u686.LoadAnimation, u686, Animation);

        if not (success and result) then
            return nil;
        end;

        result.Priority = Enum.AnimationPriority.Action4;
        result.Looped = false;

        return result;
    end;

    local Times = p685.Times;

    if not Boss:FindFirstChild("Coil39") then
        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://77159906357089";
        local success, result = pcall(u686.LoadAnimation, u686, Animation);

        if success and result then
            result.Priority = Enum.AnimationPriority.Action4;
            result.Looped = false;
        else
            result = nil;
        end;

        if result then
            result:Play(0.2);
            task.delay(Times.Land - workspace:GetServerTimeNow() + 0.5, function() -- Line: 2146
                -- upvalues: result (copy)
                result:Stop(0.4);
            end);
        end;

        return;
    end;

    local Animation = Instance.new("Animation");
    Animation.AnimationId = "rbxassetid://72045032891417";
    local success, result = pcall(u686.LoadAnimation, u686, Animation);

    if success and result then
        result.Priority = Enum.AnimationPriority.Action4;
        result.Looped = false;
    else
        result = nil;
    end;

    local v688 = u5.SlamAt - 0.32;

    if result then
        local v689 = v688 - workspace:GetServerTimeNow();
        result:Play(0.2, 1, 0.3 / math.max(v689, 0.4));
    end;

    local task_delay = task.delay;
    local v690 = v688 - workspace:GetServerTimeNow();
    task_delay(math.max(0, v690), function() -- Line: 2158
        -- upvalues: u5 (ref), result (copy)
        if u5 and (result and result.IsPlaying) then
            result:AdjustSpeed(1);
        end;
    end);

    if result then
        task.delay(Times.Land - workspace:GetServerTimeNow() + 0.5, function() -- Line: 2164
            -- upvalues: result (copy)
            result:Stop(0.4);
        end);
    end;
end;

local function ledgeBeats(u691) -- Line: 2170
    -- upvalues: u5 (ref), sound (copy), puff (copy), flash (copy), Color3_fromRGB_ret12 (copy), flungCopy (copy), setHidden (copy), Color3_fromRGB_ret9 (copy), rideEyeLook (copy), toWorld (copy)
    local Times = u691.Times;
    local u692 = false;
    local u693 = {};
    local u694 = false;
    local u695 = false;
    local u696 = false;

    for i, v in ipairs({ 0.25, 0.6, 0.95 }) do
        local u697 = i == 1 and "UcQuillRise" or "UcCoilDrag";
        local task_delay = task.delay;
        local v698 = Times.Push + v - 0.1 - workspace:GetServerTimeNow();
        local math_max_ret = math.max(0, v698);
        local u699 = 0.8;
        task_delay(math_max_ret, function() -- Line: 141
            -- upvalues: u5 (ref), sound (ref), u697 (copy), u699 (copy)
            if u5 then
                sound(u697, u699);
            end;
        end);
        local task_delay2 = task.delay;
        local v700 = Times.Push + v - workspace:GetServerTimeNow();
        task_delay2(math.max(0, v700), function() -- Line: 2177
            -- upvalues: u5 (ref), puff (ref), i (copy)
            if u5 and u5.LedgeHead then
                local LedgeHead = u5.LedgeHead;
                local v701 = (math.random() - 0.5) * 24;
                local v702 = 22 + math.random() * 10;
                local v703 = (math.random() - 0.5) * 24;
                puff("DustFall", LedgeHead + Vector3.new(v701, v702, v703), 5, 0.55);
                u5.Shake = {
                    Length = 0.4,
                    Size = 0.35 + i * 0.15,
                    Until = workspace:GetServerTimeNow() + 0.4
                };
            end;
        end);
    end;

    local task_delay = task.delay;
    local v704 = u5.SlamAt - 0.05 - workspace:GetServerTimeNow();
    local math_max_ret = math.max(0, v704);
    local u705 = "UcTailSlam";
    local u706 = 1.2;
    task_delay(math_max_ret, function() -- Line: 141
        -- upvalues: u5 (ref), sound (ref), u705 (copy), u706 (copy)
        if u5 then
            sound(u705, u706);
        end;
    end);
    table.insert(u5.Visuals, function(p707) -- Line: 2186
        -- upvalues: u696 (ref), u5 (ref), flash (ref), Color3_fromRGB_ret12 (ref), puff (ref), flungCopy (ref), u693 (ref), setHidden (ref), u694 (ref), Times (copy), u695 (ref), u692 (ref), Color3_fromRGB_ret9 (ref), u691 (copy), rideEyeLook (ref), toWorld (ref)
        if not u696 and u5.SlamAt <= p707 then
            u696 = true;
            flash(Color3_fromRGB_ret12, 0.2, 0.3);
            u5.Shake = {
                Size = 1.6,
                Length = 0.45,
                Until = workspace:GetServerTimeNow() + 0.45
            };
            local v708 = u5.PartyCentre - Vector3.new(0, 2.5, 0);
            puff("DustBurst", v708 + Vector3.new(0, 1, 0), 3, 1.8);
            puff("Rubble", v708 + Vector3.new(0, 0.6, 0), 22, 1.2);
            puff("DustRing", v708 + Vector3.new(0, 0.4, 0), 1, 2);

            for i, v in ipairs(u5.Party) do
                local v709 = flungCopy(v);

                if v709 then
                    local Pivot = v:GetPivot();
                    local v710 = math.random() * 2 - 1;
                    local v711 = math.random() * 2 - 1;
                    local v712 = math.random() * 2 - 1;
                    local Vector3_new_ret = Vector3.new(v710, v711, v712);
                    local v713 = {
                        Model = v709,
                        Start = Pivot,
                        Axis = Vector3_new_ret.Magnitude > 0.1 and Vector3_new_ret.Unit or Vector3.new(1, 0, 0),
                        Drift = (Pivot.Position - u5.PartyCentre) * Vector3.new(1, 0, 1),
                        Index = i,
                        Char = v,
                        Spot = v:GetAttribute("CrownSpot")
                    };
                    table.insert(u693, v713);
                end;
            end;

            setHidden(u5.Party, true);
        end;

        if u696 and (not u694 and Times.Land - 0.05 <= p707) then
            u694 = true;
            local v714 = {};

            for _, v in ipairs(u5.Party) do
                if not v:GetAttribute("CrownSpot") then
                    table.insert(v714, v);
                end;
            end;

            setHidden(v714, false);
        end;

        if u696 and (not u695 and Times.Control + 0.3 <= p707) then
            u695 = true;
            setHidden(u5.Party, false);
        end;

        if not u692 and Times.Head + 0.35 * u5.Pace <= p707 then
            u692 = true;
            local HeadStart = u5.HeadStart;
            local HeadRadius = u5.HeadRadius;
            local v715 = math.cos(HeadStart) * HeadRadius;
            local v716 = math.sin(HeadStart) * HeadRadius;
            local Vector3_new_ret = Vector3.new(v715, 1, v716);
            local v717 = u5.Origin:PointToWorldSpace(Vector3_new_ret);
            puff("Rubble", v717, 26, 1.6);
            puff("DustBurst", v717 + Vector3.new(0, 2, 0), 4, 2.4);
            puff("RoofHit", v717 + Vector3.new(0, 4, 0), 10, 1.4);
            flash(Color3_fromRGB_ret9, 0.25, 0.55);
        end;

        local v718 = #u693;

        if Times.Land - 0.08 > p707 then
            for _, v in ipairs(u693) do
                local CFrame_fromAxisAngle_ret = CFrame.fromAxisAngle(v.Axis, 7 * (p707 - u5.SlamAt));

                if p707 < Times.Rise then
                    local v719 = p707 - u5.SlamAt;
                    local v720 = v.Start.Position + Vector3.new(0, 70 * v719, 0) + v.Drift * v719 * 0.8;
                    v.Model:PivotTo(CFrame.new(v720) * CFrame_fromAxisAngle_ret * v.Start.Rotation);
                else
                    local v721, v722 = rideEyeLook(p707);
                    local Unit = (v722 - v721).Unit;
                    local v723 = Unit:Cross(Vector3.new(0, 1, 0));
                    local v724 = v723.Magnitude > 0.05 and v723.Unit or Vector3.new(1, 0, 0);
                    local Unit2 = v724:Cross(Unit).Unit;
                    local v725 = v721 + Unit * (16 + v.Index * 2.5) + v724 * ((v.Index - (v718 + 1) / 2) * 5) + Unit2 * math.sin(p707 * 3 + v.Index) * 1.5;
                    v.Model:PivotTo(CFrame.new(toWorld(v725)) * CFrame_fromAxisAngle_ret * v.Start.Rotation);
                end;
            end;

            return false;
        end;

        local v726 = {};

        for _, v in ipairs(u693) do
            local v727 = v.Spot and u691.Spawns and u691.Spawns[v.Spot];
            local v728 = v.Char.Parent and v.Char:FindFirstChild("HumanoidRootPart");

            if v727 and (v728 and not u695) then
                v.Rest = v.Rest or u5.Origin * CFrame.new(v727 + Vector3.new(0, 3, 0));

                if (v728.Position - v.Rest.Position).Magnitude < 8 then
                    v.Model:Destroy();
                    setHidden({ v.Char }, false);
                else
                    local math_clamp_ret = math.clamp((p707 - Times.Land) / 0.59, 0, 1);
                    local Vector3_new_ret = Vector3.new(v.Axis.X, 0, v.Axis.Z);
                    local CFrame_fromAxisAngle_ret = CFrame.fromAxisAngle(Vector3_new_ret.Magnitude > 0.1 and Vector3_new_ret.Unit or Vector3.new(1, 0, 0), 6.283185307179586 * (1 - (1 - math_clamp_ret) ^ 2));
                    v.Model:PivotTo(CFrame.new(v.Rest.Position + Vector3.new(0, (u691.DropHeight or 34) * (1 - math_clamp_ret * math_clamp_ret), 0)) * v.Rest.Rotation * CFrame_fromAxisAngle_ret);

                    if math_clamp_ret >= 1 and not v.Landed then
                        v.Landed = true;
                        puff("DustRing", v.Rest.Position - Vector3.new(0, 2.6, 0), 1, 1);
                        puff("DustBurst", v.Rest.Position - Vector3.new(0, 2, 0), 2, 0.9);
                    end;

                    table.insert(v726, v);
                end;
            else
                v.Model:Destroy();
            end;
        end;

        u693 = v726;

        return u694 and (u692 and u695) and #u693 == 0;
    end);
end;

local function begin(p729, u730) -- Line: 2280
    -- upvalues: u5 (ref), u1 (copy), Tells (copy), LocalPlayer (copy), pullTap (copy), Color3_fromRGB_ret9 (copy), CrownTimer (copy), ledgeShots (copy), ledgeBeats (copy), buildHead (copy), attachRigs (copy), dreadProps (copy), hud (copy), RunService (copy), step (copy), ledgeAnims (copy), sound (copy), flash (copy)
    if u5 then
        u1.Cleanup();
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "CrownFX";
    Folder.Parent = workspace;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local CFrame2 = workspace_CurrentCamera.CFrame;
    local Boss = u730.Boss;
    local v731;

    if Boss then
        v731 = Boss:FindFirstChild("AimEyes", true);
    else
        v731 = Boss;
    end;

    local v732 = v731 and (v731:IsA("Attachment") and v731.WorldPosition) or Boss and Boss:FindFirstChild("Head", true) and Boss:FindFirstChild("Head", true).Position;
    local v733;

    if v732 then
        local v734 = CFrame2.Position - v732;
        v733 = CFrame.lookAt(v732 + (v734.Magnitude > 1 and v734.Unit or Vector3.new(0, 0, 1)) * 24 + Vector3.new(0, 2, 0), v732 + Vector3.new(0, 3, 0));
    else
        v733 = CFrame2;
    end;

    u5 = {
        Folder = Folder,
        Origin = u730.Origin,
        Times = u730.Times,
        Radius = u730.Radius,
        HeadRadius = u730.HeadRadius,
        HeadHeight = u730.HeadHeight,
        HeadSunk = u730.HeadSunk,
        VaelHeight = u730.VaelHeight,
        HeadStart = u730.HeadAngle,
        CameraZoom = u730.CameraZoom or 20,
        CameraStart = u730.CameraStart or 12.5,
        Overview = u730.Overview,
        Spawns = u730.Spawns,
        StartCamera = CFrame2,
        PushCamera = v733,
        Visuals = {},
        Popped = {},
        Checks = {},
        Gazes = {},
        Fx = p729,
        Fov = workspace_CurrentCamera.FieldOfView,
        Pace = math.max((u730.Times.Control - u730.Times.Push) / 6.3, 0.2),
        Dread = u730.Dread or {},
        Length = u730.Length,
        BossModel = u730.Boss,
        Tell = Tells.new(Folder, u730.Origin)
    };
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "CrownHud";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.DisplayOrder = 20;
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui");
    local HexCueTemplate = game.ReplicatedStorage.Storage.UI:FindFirstChild("HexCueTemplate");

    if HexCueTemplate then
        local v735 = HexCueTemplate:Clone();
        v735.Name = "Prompt";
        v735.Visible = false;
        local TextButton = Instance.new("TextButton");
        TextButton.Name = "Tap";
        TextButton.Text = "";
        TextButton.AutoButtonColor = false;
        TextButton.BackgroundTransparency = 1;
        TextButton.AnchorPoint = Vector2.new(0.5, 0);
        TextButton.Position = UDim2.fromScale(0.5, 0);
        TextButton.Size = UDim2.new(1, 0, 0, 112);
        TextButton.ZIndex = 10;
        TextButton.Visible = false;
        TextButton.Parent = v735;
        TextButton.Activated:Connect(pullTap);
        v735.Parent = ScreenGui;
        u5.Prompt = v735;
        local v736 = HexCueTemplate:Clone();
        v736.Name = "GazeCue";
        v736.Position = UDim2.fromScale(0.5, 0.36);
        v736.Visible = false;
        v736.Key.Visible = false;
        local v737 = v736.Plate:Clone();
        v737.Name = "Track";
        v737.Position = UDim2.new(0.5, 0, 0, 92);
        v737.Size = UDim2.fromOffset(200, 16);
        v737.ImageColor3 = Color3.fromRGB(30, 26, 24);
        local Frame = Instance.new("Frame");
        Frame.Name = "Fill";
        Frame.AnchorPoint = Vector2.new(0, 0.5);
        Frame.Position = UDim2.new(0, 4, 0.5, 0);
        Frame.Size = UDim2.new(1, -8, 1, -8);
        Frame.BorderSizePixel = 0;
        Frame.BackgroundColor3 = Color3_fromRGB_ret9;
        Frame.Parent = v737;
        v737.Parent = v736;
        v736.Parent = ScreenGui;
        u5.GazeCue = v736;
    end;

    u5.Hud = ScreenGui;
    local success, result = pcall(CrownTimer.new, ScreenGui, u730.Boss, u730.Length, u730.Times.Control);

    if success then
        u5.Timer = result;
    else
        warn("[CrownFX] timer: " .. tostring(result));
    end;

    local function guarded(p738, p739, ...) -- Line: 2383
        local success2, result2 = pcall(p739, ...);

        if not success2 then
            warn("[CrownFX] intro " .. p738 .. ": " .. tostring(result2));
        end;

        return success2;
    end;

    if not guarded("shots", ledgeShots, u730) then
        local v740 = CFrame2.Position + CFrame2.LookVector * 16;
        u5.Party = u5.Party or {};
        u5.PartyCentre = u5.PartyCentre or v740;
        u5.LedgeHead = u5.LedgeHead or v740 + Vector3.new(-20, 15, 0);
        u5.LowEye = u5.LowEye or CFrame2.Position;
        u5.LowLook = u5.LowLook or v740;
        u5.SweepEye = u5.SweepEye or CFrame2.Position;
        u5.SweepLook = u5.SweepLook or v740;
        u5.SlamAt = u5.SlamAt or u730.Times.Rise - 0.25;
    end;

    guarded("beats", ledgeBeats, u730);
    guarded("head", buildHead);
    task.spawn(guarded, "rigs", attachRigs, u730);
    task.spawn(guarded, "dread props", dreadProps);
    guarded("hud", hud, true);
    u5.HudAt = workspace:GetServerTimeNow();
    local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui");
    local u741 = PlayerGui and PlayerGui:FindFirstChild("MainUI") and (PlayerGui.MainUI:FindFirstChild("UI") and PlayerGui.MainUI.UI:FindFirstChild("Game")) and PlayerGui.MainUI.UI.Game:FindFirstChild("EncounterNote");

    if u741 and (u741:IsA("GuiObject") and u741.Visible) then
        u741.Visible = false;
        local task_delay = task.delay;
        local v742 = u730.Times.Settle - workspace:GetServerTimeNow();
        task_delay(math.max(0, v742), function() -- Line: 2411
            -- upvalues: u741 (copy)
            u741.Visible = true;
        end);
    end;

    local v743 = PlayerGui and (PlayerGui:FindFirstChild("MainUI") and PlayerGui.MainUI:FindFirstChild("UI")) and PlayerGui.MainUI.UI:FindFirstChild("Game");
    local u744 = v743 and v743:FindFirstChild("Deck") and v743.Deck:FindFirstChild("Vitals");

    if u744 and (u744:IsA("GuiObject") and u744.Visible) then
        u744.Visible = false;
        u5.Vitals = u744;
        local task_delay = task.delay;
        local v745 = u730.Times.Control - workspace:GetServerTimeNow();
        task_delay(math.max(0, v745), function() -- Line: 2420
            -- upvalues: u5 (ref), u744 (copy)
            if u5 and u5.Vitals == u744 then
                u744.Visible = true;
                u5.Vitals = nil;
            end;
        end);
    end;

    local ClientHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
    pcall(ClientHandler.LockControls, ClientHandler, true);
    pcall(ClientHandler.SetStageHold, ClientHandler, true);
    RunService:BindToRenderStep("RootCrownCamera", Enum.RenderPriority.Camera.Value + 2, step);

    if Boss then
        guarded("boss clips", ledgeAnims, u730);
    end;

    local task_delay = task.delay;
    local v746 = u730.Times.Push - workspace:GetServerTimeNow();
    local math_max_ret = math.max(0, v746);
    local u747 = "UcCoilDrag";
    local u748 = 1;
    task_delay(math_max_ret, function() -- Line: 141
        -- upvalues: u5 (ref), sound (ref), u747 (copy), u748 (copy)
        if u5 then
            sound(u747, u748);
        end;
    end);
    local task_delay2 = task.delay;
    local v749 = u730.Times.Rise - 0.1 - workspace:GetServerTimeNow();
    local math_max_ret2 = math.max(0, v749);
    local u750 = "SwallowRush";
    local u751 = 1;
    task_delay2(math_max_ret2, function() -- Line: 141
        -- upvalues: u5 (ref), sound (ref), u750 (copy), u751 (copy)
        if u5 then
            sound(u750, u751);
        end;
    end);
    local task_delay3 = task.delay;
    local v752 = u730.Times.Push + 0.6 - workspace:GetServerTimeNow();
    task_delay3(math.max(0, v752), function() -- Line: 2436
        -- upvalues: u5 (ref)
        if u5 then
            u5.Shake = {
                Size = 0.6,
                Length = 0.6,
                Until = workspace:GetServerTimeNow() + 0.6
            };
        end;
    end);
    local task_delay4 = task.delay;
    local v753 = u730.Times.Rise - workspace:GetServerTimeNow();
    task_delay4(math.max(0, v753), function() -- Line: 2441
        -- upvalues: u5 (ref), flash (ref)
        if u5 then
            flash(Color3.fromRGB(240, 232, 255), 0.2 * u5.Pace, 0.45);
            u5.Shake = {
                Size = 1,
                Length = 0.4,
                Until = workspace:GetServerTimeNow() + 0.4
            };
        end;
    end);
    local task_delay5 = task.delay;
    local v754 = u730.Times.Land - workspace:GetServerTimeNow();
    task_delay5(math.max(0, v754), function() -- Line: 2447
        -- upvalues: u5 (ref), flash (ref)
        if u5 then
            flash(Color3.fromRGB(246, 240, 255), 0.45 * u5.Pace, 0.35);
        end;
    end);
    task.spawn(function() -- Line: 2452
        -- upvalues: u5 (ref), u730 (copy), ClientHandler (copy)
        while u5 and workspace:GetServerTimeNow() < u730.Times.Control do
            task.wait(0.05);
        end;

        if u5 and not u5.Downed then
            pcall(ClientHandler.LockControls, ClientHandler, false);
        end;
    end);
end;

local u755 = 0;

local function leave() -- Line: 2465
    -- upvalues: u1 (copy), LocalPlayer (copy)
    u1.Cleanup();
    local ClientHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
    task.spawn(function() -- Line: 2468
        -- upvalues: ClientHandler (copy), LocalPlayer (ref)
        task.wait(0.2);
        pcall(ClientHandler.RefreshStageCamera, ClientHandler, 0.01);
        task.wait(0.15);
        local UIHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).UIHandler;

        if UIHandler then
            local u756 = false;
            task.spawn(function() -- Line: 344
                -- upvalues: UIHandler (copy), u756 (copy)
                pcall(UIHandler.HandleTransitionFade, UIHandler, u756);
            end);
        end;
    end);
end;

function u1.Handle(p757, p758, p759) -- Line: 2476
    -- upvalues: LocalPlayer (copy), u755 (ref), u1 (copy), begin (copy), u5 (ref), playAt (copy), u357 (copy), drawBlight (copy), puff (copy), sound (copy), Color3_fromRGB_ret5 (copy), markStone (copy), prompt (copy), clearStoneMark (copy)
    if p758 == "Cover" then
        p757.UnderCover = (p757.UnderCover or 0) + 1;
        local UIHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).UIHandler;

        if UIHandler then
            local u760 = true;
            task.spawn(function() -- Line: 344
                -- upvalues: UIHandler (copy), u760 (copy)
                pcall(UIHandler.HandleTransitionFade, UIHandler, u760);
            end);
        end;

        u755 = u755 + 1;
        local u761 = u755;
        task.delay(6, function() -- Line: 2482
            -- upvalues: u755 (ref), u761 (copy), u1 (ref), LocalPlayer (ref)
            if u755 == u761 then
                warn("[CrownFX] no Exit after Cover, lifting");
                u1.Cleanup();
                local ClientHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
                task.spawn(function() -- Line: 2468
                    -- upvalues: ClientHandler (copy), LocalPlayer (ref)
                    task.wait(0.2);
                    pcall(ClientHandler.RefreshStageCamera, ClientHandler, 0.01);
                    task.wait(0.15);
                    local UIHandler2 = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).UIHandler;

                    if UIHandler2 then
                        local u762 = false;
                        task.spawn(function() -- Line: 344
                            -- upvalues: UIHandler2 (copy), u762 (copy)
                            pcall(UIHandler2.HandleTransitionFade, UIHandler2, u762);
                        end);
                    end;
                end);
            end;
        end);

        return;
    end;

    if p758 == "Exit" then
        u755 = u755 + 1;
        u1.Cleanup();
        local ClientHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
        task.spawn(function() -- Line: 2468
            -- upvalues: ClientHandler (copy), LocalPlayer (ref)
            task.wait(0.2);
            pcall(ClientHandler.RefreshStageCamera, ClientHandler, 0.01);
            task.wait(0.15);
            local UIHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler).UIHandler;

            if UIHandler then
                local u763 = false;
                task.spawn(function() -- Line: 344
                    -- upvalues: UIHandler (copy), u763 (copy)
                    pcall(UIHandler.HandleTransitionFade, UIHandler, u763);
                end);
            end;
        end);

        return;
    end;

    if p758 == "Intro" then
        u755 = u755 + 1;
        begin(p757, p759);

        return;
    end;

    if not u5 then
        return;
    end;

    if p758 ~= "Head" then
        if p758 == "Hazard" then
            if type(p759.Id) == "number" and type(p759.HitAt) == "number" then
                table.insert(u5.Checks, {
                    Info = p759,
                    Memo = {}
                });
            end;

            local Rigs = u5.Rigs;

            if Rigs then
                if p759.Kind == "Bolts" then
                    playAt(Rigs.VaelTracks, "VaelBolt", p759.At + (p759.HitAt - p759.At) * 0.55, 0.6);
                elseif p759.Kind == "Gaze" then
                    playAt(Rigs.VaelTracks, "VaelGaze", p759.HitAt, 0.63);
                elseif p759.Kind == "Fang" or p759.Kind == "Lunge" then
                    playAt(Rigs.SerpentTracks, "SerpentBite", p759.HitAt, 0.66);
                elseif p759.Kind == "Rain" then
                    playAt(Rigs.SerpentTracks, "SerpentVenom", math.max(p759.At, p759.HitAt - 0.6), 0.68);
                end;
            end;

            local v764 = u357[p759.Kind];

            if v764 then
                local success, result = pcall(v764, p759);

                if success and result then
                    table.insert(u5.Visuals, result);

                    return;
                end;

                if not success then
                    warn("[CrownFX] draw " .. tostring(p759.Kind) .. ": " .. tostring(result));

                    return;
                end;
            end;
        else
            if p758 == "Blight" then
                drawBlight(p759.Band);

                return;
            end;

            if p758 == "Echo" then
                local Sigil = u5.Sigil;

                if Sigil then
                    Sigil.Pulse = workspace:GetServerTimeNow();
                    puff("RuneShards", Sigil.Model:GetBoundingBox().Position, 10, 1);
                end;

                sound("VaelRuneMark", 0.8);

                return;
            end;

            if p758 == "SigilBreak" then
                local Sigil = u5.Sigil;

                if Sigil and not Sigil.Broken then
                    Sigil.Broken = workspace:GetServerTimeNow();
                    local Position = Sigil.Model:GetBoundingBox().Position;
                    puff("RuneShards", Position, 30, 1.6);
                    puff("HexSmoke", Position, 2, 0.8);
                end;

                sound("VaelDisrupt", 0.8);

                return;
            end;

            if p758 == "Pop" then
                u5.Popped[p759.Id] = u5.Popped[p759.Id] or {};
                u5.Popped[p759.Id][p759.Shot] = true;
                sound("VaelBoltImpact", 0.6);

                return;
            end;

            if p758 == "GazeHit" then
                local u765 = u5 and u5.GazeCue;

                if u765 and u5.GazeCueId == p759.Id then
                    u5.GazeCueId = nil;
                    u765.Plate.ImageColor3 = Color3_fromRGB_ret5;
                    u765.Track.Fill.BackgroundColor3 = Color3_fromRGB_ret5;
                    task.delay(0.4, function() -- Line: 1161
                        -- upvalues: u5 (ref), u765 (copy)
                        if u5 and (u5.GazeCue == u765 and u5.GazeCueId == nil) then
                            u765.Visible = false;
                        end;
                    end);
                end;

                local u766 = u5.Gazes[p759.Id];

                if u766 then
                    u766.Eye.ImageColor3 = Color3_fromRGB_ret5;
                    task.delay(0.35, function() -- Line: 2555
                        -- upvalues: u766 (copy)
                        u766.Done = true;
                    end);
                end;

                sound("UcGazeBeam", 0.7);

                return;
            end;

            if p758 == "GazeClear" then
                local v767 = u5 and u5.GazeCue;

                if v767 and u5.GazeCueId == p759.Id then
                    u5.GazeCueId = nil;
                    v767.Visible = false;
                end;

                local v768 = u5.Gazes[p759.Id];

                if v768 then
                    v768.Done = true;

                    return;
                end;
            else
                if p758 == "Stuck" then
                    u5.Stuck = {
                        At = workspace:GetServerTimeNow(),
                        Until = p759.Until,
                        Finish = p759.Finish
                    };
                    markStone(p759.Ring, p759.Until);
                    u5.PullRing = p759.Ring;
                    prompt("PULL THE STONE", "E", p759.Until, true);
                    u5.Shake = {
                        Size = 0.8,
                        Length = 0.35,
                        Until = workspace:GetServerTimeNow() + 0.35
                    };
                    puff("DustBurst", u5.Origin:PointToWorldSpace(p759.Finish + Vector3.new(0, 1, 0)), 1, 1);

                    return;
                end;

                if p758 == "Drop" then
                    if u5.Stuck then
                        u5.Stuck.Dropped = true;
                    end;

                    if u5 then
                        local v769 = u5.PullRing ~= nil;
                        u5.PullRing = nil;
                        local v770 = u5.Prompt and u5.Prompt:FindFirstChild("Tap");

                        if v770 then
                            v770.Visible = false;
                        end;

                        if v769 and u5.PromptUntil then
                            u5.PromptUntil = workspace:GetServerTimeNow();
                        end;
                    end;

                    clearStoneMark();

                    if u5.Timer then
                        u5.Timer:Drop(p759.Cut);
                    end;

                    local v771 = u5.Rigs and u5.Rigs.SerpentTracks;

                    if v771 then
                        v771 = v771.SerpentHit;
                    end;

                    if v771 then
                        v771.Priority = Enum.AnimationPriority.Action;
                        v771.Looped = false;
                        v771:Play(0.05);
                    end;

                    u5.Shake = {
                        Size = 1.4,
                        Length = 0.55,
                        Until = workspace:GetServerTimeNow() + 0.55
                    };
                    sound("UcBreak", 1);
                    sound("UcHurt", 1);

                    return;
                end;

                if p758 == "Waste" then
                    sound("UcBreak", 0.6);

                    return;
                end;

                if p758 == "Free" then
                    if u5.Stuck and u5.HeadLast then
                        u5.Returning = {
                            At = workspace:GetServerTimeNow(),
                            Offset = u5.HeadLast.Offset,
                            Drop = u5.HeadLast.Drop
                        };
                    end;

                    u5.Stuck = nil;

                    if u5 then
                        local v772 = u5.PullRing ~= nil;
                        u5.PullRing = nil;
                        local v773 = u5.Prompt and u5.Prompt:FindFirstChild("Tap");

                        if v773 then
                            v773.Visible = false;
                        end;

                        if v772 and u5.PromptUntil then
                            u5.PromptUntil = workspace:GetServerTimeNow();
                        end;
                    end;

                    clearStoneMark();

                    return;
                end;

                if p758 == "Hit" then
                    if p759.Hero == LocalPlayer.Character then
                        u5.Shake = {
                            Length = 0.25,
                            Size = p759.Kind == "Lunge" and 0.9 or 0.45,
                            Until = workspace:GetServerTimeNow() + 0.25
                        };

                        return;
                    end;
                elseif p758 == "Callout" then
                    if p757.ActionCallout and p759.Hero then
                        pcall(p757.ActionCallout, p757, p759.Hero, p759.Text, true);

                        return;
                    end;
                elseif p758 == "Collapse" then
                    u5.Collapsed = workspace:GetServerTimeNow();

                    if u5.Timer then
                        u5.Timer:Finish();
                    end;

                    if u5 then
                        local v774 = u5.PullRing ~= nil;
                        u5.PullRing = nil;
                        local v775 = u5.Prompt and u5.Prompt:FindFirstChild("Tap");

                        if v775 then
                            v775.Visible = false;
                        end;

                        if v774 and u5.PromptUntil then
                            u5.PromptUntil = workspace:GetServerTimeNow();
                        end;
                    end;

                    clearStoneMark();
                    u5.Shake = {
                        Size = 1.2,
                        Length = 1,
                        Until = workspace:GetServerTimeNow() + 1
                    };
                    sound("UcHurt", 1);
                    sound("UcCoilDrag", 0.8);

                    for _, v in ipairs(u5.Visuals) do
                        pcall(v, (1 / 0));
                    end;
                end;
            end;
        end;

        return;
    end;

    local v776 = {
        From = p759.From,
        To = p759.To,
        At = p759.At,
        Duration = p759.Duration,
        Linear = p759.Linear == true
    };

    if p759.At > workspace:GetServerTimeNow() + 0.03 then
        u5.NextHead = v776;

        return;
    end;

    u5.HeadMove = v776;
end;

function u1.Cleanup() -- Line: 2619
    -- upvalues: RunService (copy), u5 (ref), LocalPlayer (copy), clearDread (copy), clearStoneMark (copy), hud (copy)
    pcall(function() -- Line: 2620
        -- upvalues: RunService (ref)
        RunService:UnbindFromRenderStep("RootCrownCamera");
    end);
    local v777 = u5 and u5.Fov or 70;

    if u5 then
        if u5.Zoom then
            LocalPlayer.CameraMaxZoomDistance = u5.Zoom;
        end;

        if u5.MinZoom then
            LocalPlayer.CameraMinZoomDistance = u5.MinZoom;
        end;

        local v778 = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid");

        if v778 then
            v778.CameraOffset = Vector3.new(0, 0, 0);
        end;

        if u5.Vitals then
            u5.Vitals.Visible = true;
        end;

        pcall(clearDread);
        pcall(clearStoneMark);

        if u5.Flash then
            u5.Flash.Gui:Destroy();
        end;

        if u5.Rigs and u5.Rigs.Coil then
            u5.Rigs.Coil:Detach();
        end;

        u5.Folder:Destroy();

        if u5.Timer then
            pcall(u5.Timer.Destroy, u5.Timer);
        end;

        if u5.Hud then
            u5.Hud:Destroy();
        end;

        u5 = nil;
    end;

    workspace.CurrentCamera.FieldOfView = v777;
    hud(false);
    local ClientHandler = require(LocalPlayer.PlayerScripts.Handlers.ClientHandler);
    pcall(ClientHandler.SetStageHold, ClientHandler, false);
    pcall(ClientHandler.LockControls, ClientHandler, true);
end;

return u1;