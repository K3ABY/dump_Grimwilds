-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local TextService = game:GetService("TextService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local u1 = { "Loading", "TransitionScreen" };
local u2 = { "Game", "SkillPreview", "StatusPreview", "ItemActions" };
local u3 = { "Enemies", "Allies", "Players" };
local TweenInfo_new_ret = TweenInfo.new(0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local TweenInfo_new_ret3 = TweenInfo.new(0.46, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret4 = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local u4 = { "LuaSourceContainer", "Tool", "Sound", "ParticleEmitter", "Beam", "Trail", "Light", "BillboardGui", "SurfaceGui", "ProximityPrompt", "ForceField", "Fire", "Smoke", "Sparkles", "Highlight", "ClickDetector" };
local u5 = {
    Glow = true
};
local u6 = {};
local u7 = nil;
local u8 = nil;

local function smooth(p9) -- Line: 42
    local math_clamp_ret = math.clamp(p9, 0, 1);

    return math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
end;

local function stageClient() -- Line: 47
    local success, result = pcall(require, script.Parent.Parent.ClientHandler);

    if not (success and (type(result) == "table" and result)) then
        result = nil;
    end;

    return result;
end;

local function freshStage(p10, p11) -- Line: 58
    local v12;

    if p10 and p10.GetStageCamera then
        local v13;
        v13, v12 = pcall(p10.GetStageCamera, p10);

        if not (v13 and (typeof(v12) == "CFrame" and v12)) then
            v12 = nil;
        end;
    else
        v12 = nil;
    end;

    if not (v12 or (not p10 or typeof(p10.StageCamera) ~= "CFrame")) then
        v12 = p10.StageCamera;
    end;

    local Map = workspace:FindFirstChild("Map");

    if Map then
        Map = Map:FindFirstChild("CameraPart");
    end;

    local v14 = p11 and p11:GetPivot().Position;

    if not v14 then
        if Map then
            v14 = Map.Position;
        else
            v14 = Map;
        end;
    end;

    if v12 and (v14 and (v12.Position - v14).Magnitude > 250) then
        v12 = nil;
    end;

    if not v12 and Map then
        v12 = Map.CFrame;
    end;

    return v12;
end;

local function refreshWhenInFight(u15, u16) -- Line: 80
    if not (u15 and u15.RefreshStageCamera) then
        return;
    end;

    task.spawn(function() -- Line: 82
        -- upvalues: u15 (copy), u16 (copy)
        local os_clock_ret = os.clock();

        while u15.State ~= "Game" and os.clock() - os_clock_ret < 12 do
            task.wait(0.2);
        end;

        u15:RefreshStageCamera(u16);
    end);
end;

local function fighterGui(p17) -- Line: 91
    -- upvalues: u3 (copy)
    for _, v in ipairs(u3) do
        local v18 = workspace:FindFirstChild(v);

        if v18 and (p17:IsDescendantOf(v18) or p17.Adornee and p17.Adornee:IsDescendantOf(v18)) then
            return true;
        end;
    end;

    return false;
end;

local function stageHold(p19) -- Line: 101
    local success, result = pcall(require, script.Parent.Parent.ClientHandler);

    if not (success and (type(result) == "table" and result)) then
        result = nil;
    end;

    if result and result.SetStageHold then
        result:SetStageHold(p19);
    end;
end;

local function hideHud() -- Line: 108
    -- upvalues: Players (copy), u2 (copy), fighterGui (copy)
    local PlayerGui = Players.LocalPlayer.PlayerGui;
    local MainUI = PlayerGui:FindFirstChild("MainUI");

    if MainUI then
        MainUI = MainUI:FindFirstChild("UI");
    end;

    local v20 = {};

    for _, v in ipairs(u2) do
        local v21;

        if MainUI then
            v21 = MainUI:FindFirstChild(v);
        else
            v21 = MainUI;
        end;

        if v21 and (v21:IsA("GuiObject") and v21.Visible) then
            v21.Visible = false;
            table.insert(v20, v21);
        end;
    end;

    local v22 = {};

    for _, v in ipairs({
        PlayerGui,
        workspace:FindFirstChild("Enemies"),
        workspace:FindFirstChild("Allies"),
        workspace:FindFirstChild("Players")
    }) do
        for _, descendant in ipairs(v:GetDescendants()) do
            if descendant:IsA("BillboardGui") and (descendant.Enabled and (not v22[descendant] and fighterGui(descendant))) then
                v22[descendant] = true;
                descendant.Enabled = false;
                table.insert(v20, descendant);
            end;
        end;
    end;

    return v20;
end;

local function restoreHud(p23) -- Line: 133
    for _, v in ipairs(p23 or {}) do
        if v.Parent then
            if v:IsA("BillboardGui") then
                v.Enabled = true;
            else
                v.Visible = true;
            end;
        end;
    end;
end;

local function showCover() -- Line: 145
    -- upvalues: u8 (ref), Players (copy), u6 (copy)
    if u8 then
        return;
    end;

    local success, result = pcall(require, script.Parent.Parent.ClientHandler);

    if not (success and (type(result) == "table" and result)) then
        result = nil;
    end;

    if result and result.SetStageHold then
        result:SetStageHold(true);
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "SaintsmireCover";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.DisplayOrder = 39;
    ScreenGui.ResetOnSpawn = false;
    local Frame = Instance.new("Frame");
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;
    ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui");
    local u24 = {
        Gui = ScreenGui,
        Frame = Frame
    };
    u8 = u24;
    task.delay(15, function() -- Line: 161
        -- upvalues: u8 (ref), u24 (copy), u6 (ref)
        if u8 == u24 then
            u6.LiftCover();
        end;
    end);
end;

function u6.LiftCover() -- Line: 168
    -- upvalues: u8 (ref), u7 (ref), TweenService (copy)
    local u25 = u8;
    u8 = nil;

    if not u25 then
        return;
    end;

    if not u7 then
        local success, result = pcall(require, script.Parent.Parent.ClientHandler);

        if not (success and (type(result) == "table" and result)) then
            result = nil;
        end;

        if result and result.SetStageHold then
            result:SetStageHold(false);
        end;
    end;

    local v26 = TweenService:Create(u25.Frame, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1
    });
    v26.Completed:Once(function() -- Line: 176
        -- upvalues: u25 (copy)
        u25.Gui:Destroy();
    end);
    v26:Play();
end;

local function shouldStrip(p27) -- Line: 182
    -- upvalues: u4 (copy)
    for _, v in u4 do
        if p27:IsA(v) then
            return true;
        end;
    end;

    return false;
end;

local function collectFades(p28, p29) -- Line: 191
    -- upvalues: u5 (copy)
    for _, descendant in p28:GetDescendants() do
        if not u5[descendant.Name] then
            if descendant:IsA("ImageLabel") or descendant:IsA("ViewportFrame") then
                table.insert(p29, { descendant, "ImageTransparency", descendant.ImageTransparency });
            elseif descendant:IsA("TextLabel") then
                table.insert(p29, { descendant, "TextTransparency", descendant.TextTransparency });
            elseif descendant:IsA("UIStroke") then
                table.insert(p29, { descendant, "Transparency", descendant.Transparency });
            end;

            if descendant:IsA("GuiObject") and descendant.BackgroundTransparency < 1 then
                table.insert(p29, { descendant, "BackgroundTransparency", descendant.BackgroundTransparency });
            end;
        end;
    end;

    return p29;
end;

local function buildPortrait(u30) -- Line: 208
    -- upvalues: u4 (copy)
    if not (u30 and (u30:FindFirstChild("HumanoidRootPart") and u30:FindFirstChild("Head"))) then
        return nil;
    end;

    local Archivable = u30.Archivable;
    u30.Archivable = true;
    local success, result = pcall(function() -- Line: 212
        -- upvalues: u30 (copy)
        return u30:Clone();
    end);
    u30.Archivable = Archivable;

    if not (success and result) then
        return nil;
    end;

    for _, descendant in result:GetDescendants() do
        if descendant.Parent then
            local v31 = descendant;
            local v32 = false;

            for _, v in u4 do
                if v31:IsA(v) then
                    v32 = true;
                    break;
                end;
            end;

            if v32 then
                v31:Destroy();
            end;
        end;
    end;

    for _, descendant in result:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CastShadow = false;
        end;
    end;

    local v33 = result:FindFirstChildOfClass("Humanoid");

    if v33 then
        v33.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
        v33.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
    end;

    result.PrimaryPart = result.HumanoidRootPart;
    result:PivotTo(CFrame.new());

    return result;
end;

local function showPortrait(p34, p35) -- Line: 240
    -- upvalues: buildPortrait (copy)
    local Portrait = p34.Medal.Portrait;
    local v36 = buildPortrait(p35);

    if not v36 then
        return;
    end;

    v36.Parent = Portrait;
    local v37 = v36:FindFirstChild("Head").Position - Vector3.new(0, 0.1, 0);
    local v38 = v37 + v36.HumanoidRootPart.CFrame:VectorToWorldSpace(Vector3.new(1.984589, 0.3, -6.9210844));
    local Camera = Instance.new("Camera");
    Camera.FieldOfView = 16;
    Camera.CFrame = CFrame.lookAt(v38, v37);
    Camera.Parent = Portrait;
    Portrait.CurrentCamera = Camera;
    p34.HasPortrait = true;
end;

local function measure(p39, p40) -- Line: 257
    -- upvalues: TextService (copy)
    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
    GetTextBoundsParams.Text = p40;
    GetTextBoundsParams.Font = p39.Body.FontFace;
    GetTextBoundsParams.Size = p39.Body.TextSize;
    GetTextBoundsParams.Width = 790;
    GetTextBoundsParams.RichText = true;
    local success, result = pcall(function() -- Line: 264
        -- upvalues: TextService (ref), GetTextBoundsParams (copy)
        return TextService:GetTextBoundsAsync(GetTextBoundsParams);
    end);

    if success then
        return math.ceil(result.Y);
    end;

    return math.ceil(#p40 / 55) * 26;
end;

local function layout(p41, p42, p43) -- Line: 273
    -- upvalues: measure (copy), TweenService (copy), TweenInfo_new_ret4 (copy)
    local v44 = measure(p41, p42);
    p41.Body.Size = UDim2.fromOffset(790, v44 + 4);
    local UDim2_fromOffset_ret = UDim2.fromOffset(960, (math.max(150, 46 + v44 + 40)));

    if p43 then
        p41.Box.Size = UDim2_fromOffset_ret;

        return;
    end;

    TweenService:Create(p41.Box, TweenInfo_new_ret4, {
        Size = UDim2_fromOffset_ret
    }):Play();
end;

local function applyAlpha(p45) -- Line: 284
    local Value = p45.Alpha.Value;

    for _, v in p45.Fades do
        v[1][v[2]] = 1 - (1 - v[3]) * Value;
    end;
end;

local function scaleStage(p46) -- Line: 291
    local ViewportSize = workspace.CurrentCamera.ViewportSize;
    local Scale = p46.Scale;
    local math_min_ret = math.min(ViewportSize.X / 1920, ViewportSize.Y / 1080);
    Scale.Scale = math.clamp(math_min_ret, 0.6, 1.25);
end;

local function playType(p47) -- Line: 296
    local os_clock_ret = os.clock();

    if os_clock_ret - p47.LastTick < 0.07 then
        return;
    end;

    p47.LastTick = os_clock_ret;
    p47.Sound.PlaybackSpeed = 0.9 + math.random() * 0.2;
    p47.Sound:Play();
end;

local function finishTyping(p48) -- Line: 304
    p48.Typing = nil;
    p48.Body.MaxVisibleGraphemes = -1;
end;

local function makeGui(p49, p50) -- Line: 309
    -- upvalues: collectFades (copy), showPortrait (copy), RunService (copy), UserInputService (copy), Players (copy)
    local v51 = script.HalvardTalk:Clone();
    local Dialogue = v51.Dialogue;
    local Box = Dialogue.Stage.Box;
    local u52 = {
        LastTick = 0,
        Token = 0,
        Gui = v51,
        Box = Box,
        Body = Box.Body,
        Ribbon = Box.Ribbon,
        Medal = Box.Medal,
        Glow = Box.Glow,
        Scale = Dialogue.Stage.HudScale,
        Sound = Dialogue.Sounds.Type,
        Fades = collectFades(Dialogue, {}),
        Alpha = Instance.new("NumberValue")
    };
    u52.Alpha.Value = 0;
    local Value = u52.Alpha.Value;

    for _, v in u52.Fades do
        v[1][v[2]] = 1 - (1 - v[3]) * Value;
    end;

    u52.Alpha.Changed:Connect(function() -- Line: 329
        -- upvalues: u52 (copy)
        local v53 = u52;
        local Value2 = v53.Alpha.Value;

        for _, v in v53.Fades do
            v[1][v[2]] = 1 - (1 - v[3]) * Value2;
        end;
    end);
    local ViewportSize = workspace.CurrentCamera.ViewportSize;
    local Scale = u52.Scale;
    local math_min_ret = math.min(ViewportSize.X / 1920, ViewportSize.Y / 1080);
    Scale.Scale = math.clamp(math_min_ret, 0.6, 1.25);
    showPortrait(u52, p49);
    local Connections = p50.Connections;
    local PropertyChangedSignal = workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize");
    table.insert(Connections, PropertyChangedSignal:Connect(function() -- Line: 334
        -- upvalues: u52 (copy)
        local ViewportSize2 = workspace.CurrentCamera.ViewportSize;
        local Scale2 = u52.Scale;
        local math_min_ret2 = math.min(ViewportSize2.X / 1920, ViewportSize2.Y / 1080);
        Scale2.Scale = math.clamp(math_min_ret2, 0.6, 1.25);
    end));
    table.insert(p50.Connections, RunService.Heartbeat:Connect(function() -- Line: 337
        -- upvalues: u52 (copy)
        local os_clock_ret = os.clock();
        local v54 = u52.Typing ~= nil;
        local v55 = v54 and (math.sin(os_clock_ret * 7) * 0.5 + 0.5) * 0.12 or (math.sin(os_clock_ret * 1.8) * 0.5 + 0.5) * 0.06;
        u52.Glow.ImageTransparency = 1 - (1 - math.clamp((v54 and 0.58 or 0.7) - v55, 0, 1)) * u52.Alpha.Value;
    end));
    table.insert(p50.Connections, UserInputService.InputBegan:Connect(function(p56) -- Line: 344
        -- upvalues: u52 (copy)
        if u52.Typing and (p56.UserInputType == Enum.UserInputType.MouseButton1 or p56.UserInputType == Enum.UserInputType.Touch) then
            local v57 = u52;
            v57.Typing = nil;
            v57.Body.MaxVisibleGraphemes = -1;
        end;
    end));
    v51.Parent = Players.LocalPlayer:WaitForChild("PlayerGui");

    return u52;
end;

local function openBox(p58, p59) -- Line: 353
    -- upvalues: measure (copy), TweenService (copy), TweenInfo_new_ret (copy), TweenInfo_new_ret3 (copy)
    local v60 = measure(p58, p59);
    p58.Body.Size = UDim2.fromOffset(790, v60 + 4);
    local UDim2_fromOffset_ret = UDim2.fromOffset(960, (math.max(150, 46 + v60 + 40)));
    p58.Box.Size = UDim2_fromOffset_ret;
    p58.Box.Position = UDim2.fromOffset(960, 1070);
    p58.Medal.Pop.Scale = 0.6;
    p58.Ribbon.Position = UDim2.fromOffset(36, -32);
    TweenService:Create(p58.Alpha, TweenInfo_new_ret, {
        Value = 1
    }):Play();
    TweenService:Create(p58.Box, TweenInfo_new_ret, {
        Position = UDim2.fromOffset(960, 1044)
    }):Play();
    TweenService:Create(p58.Medal.Pop, TweenInfo_new_ret3, {
        Scale = 1
    }):Play();
    TweenService:Create(p58.Ribbon, TweenInfo_new_ret, {
        Position = UDim2.fromOffset(70, -32)
    }):Play();
end;

local function say(u61, p62, p63) -- Line: 364
    -- upvalues: openBox (copy), layout (copy), RunService (copy)
    u61.Token = u61.Token + 1;
    local Token = u61.Token;
    local v64;

    if p63 then
        v64 = "<i>" .. p62 .. "</i>" or p62;
    else
        v64 = p62;
    end;

    u61.Ribbon.Visible = not p63;
    local v65;

    if u61.HasPortrait == true then
        v65 = not p63;
    else
        v65 = false;
    end;

    u61.Medal.Portrait.Visible = v65;
    u61.Medal.Crest.Visible = p63 or not u61.HasPortrait;
    u61.Body.TextColor3 = p63 and Color3.fromRGB(196, 186, 166) or Color3.fromRGB(226, 216, 194);

    if u61.Alpha.Value < 0.01 then
        openBox(u61, v64);
    else
        layout(u61, v64);
    end;

    u61.Body.Text = v64;
    u61.Body.MaxVisibleGraphemes = 0;
    local u66 = 0;
    local v67 = " ";
    local u68 = {};

    for _, v in utf8.codes(p62) do
        u66 = u66 + 1;
        local utf8_char_ret = utf8.char(v);

        if utf8_char_ret:match("%S") and v67:match("%s") then
            u68[u66] = true;
        end;

        v67 = utf8_char_ret;
    end;

    u61.Typing = {
        Token = Token
    };
    task.spawn(function() -- Line: 389
        -- upvalues: u61 (copy), Token (copy), u66 (ref), RunService (ref), u68 (copy)
        local v69 = 0;

        while u61.Token == Token and (u61.Typing and v69 < u66) do
            local v70 = 60 * RunService.Heartbeat:Wait();
            local math_floor_ret = math.floor(v70);
            local v71 = v69 + math.max(1, math_floor_ret);
            local math_min_ret = math.min(u66, v71);

            if u61.Token ~= Token or not u61.Typing then
                break;
            end;

            for i = v69 + 1, math_min_ret do
                if u68[i] then
                    local v72 = u61;
                    local os_clock_ret = os.clock();

                    if os_clock_ret - v72.LastTick >= 0.07 then
                        v72.LastTick = os_clock_ret;
                        v72.Sound.PlaybackSpeed = 0.9 + math.random() * 0.2;
                        v72.Sound:Play();
                    end;

                    break;
                end;

                local _ = i;
            end;

            u61.Body.MaxVisibleGraphemes = math_min_ret;
            v69 = math_min_ret;
        end;

        if u61.Token == Token and u61.Typing then
            local v73 = u61;
            v73.Typing = nil;
            v73.Body.MaxVisibleGraphemes = -1;
        end;
    end);
end;

local function closeBox(u74) -- Line: 409
    -- upvalues: TweenService (copy), TweenInfo_new_ret2 (copy)
    u74.Token = u74.Token + 1;
    u74.Typing = nil;
    u74.Body.MaxVisibleGraphemes = -1;
    TweenService:Create(u74.Box, TweenInfo_new_ret2, {
        Position = UDim2.fromOffset(960, 1062)
    }):Play();
    local v75 = TweenService:Create(u74.Alpha, TweenInfo_new_ret2, {
        Value = 0
    });
    v75.Completed:Once(function() -- Line: 414
        -- upvalues: u74 (copy)
        u74.Gui:Destroy();
        u74.Alpha:Destroy();
    end);
    v75:Play();
end;

local function holdCamera(u76, p77, p78) -- Line: 421
    -- upvalues: RunService (copy)
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local Head = p77:FindFirstChild("Head");
    local v79 = p77:FindFirstChild("HumanoidRootPart") or Head;

    if not (Head and v79) then
        return;
    end;

    local v80 = v79.CFrame.LookVector * Vector3.new(1, 0, 1);
    local v81 = v80.Magnitude > 0.1 and v80.Unit or Vector3.new(0, 0, -1);
    local v82 = v81:Cross(Vector3.new(0, 1, 0));
    local Attribute = p77:GetAttribute("Seated");
    local v83 = Head.Position - Vector3.new(0, Attribute and 1.2 or 0.7, 0);
    local CFrame_lookAt_ret = CFrame.lookAt(v83 + (Attribute and v81 * 7 + v82 * 2.6 + Vector3.new(0, 1.1, 0) or v81 * 8.5 + v82 * 3.4 + Vector3.new(0, 1.5, 0)), v83);
    local u84 = p78 and CFrame_lookAt_ret and CFrame_lookAt_ret or workspace_CurrentCamera.CFrame;
    u76.Start = workspace_CurrentCamera.CFrame;
    local os_clock_ret = os.clock();
    workspace_CurrentCamera.CFrame = u84;
    RunService:BindToRenderStep("HalvardTalkCamera", Enum.RenderPriority.Last.Value + 10, function() -- Line: 437
        -- upvalues: u76 (copy), workspace_CurrentCamera (copy), CFrame_lookAt_ret (copy), u84 (copy), os_clock_ret (copy)
        if u76.Releasing then
            local Start = u76.Start;
            local v85 = (os.clock() - u76.Releasing) / 0.6;
            local math_clamp_ret = math.clamp(v85, 0, 1);
            workspace_CurrentCamera.CFrame = CFrame_lookAt_ret:Lerp(Start, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));

            return;
        end;

        local v86 = (os.clock() - os_clock_ret) / 0.9;
        local math_clamp_ret = math.clamp(v86, 0, 1);
        workspace_CurrentCamera.CFrame = u84:Lerp(CFrame_lookAt_ret, math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret));
    end);
end;

local function chapelModel() -- Line: 446
    for _, v in ipairs(game:GetService("CollectionService"):GetTagged("SaintsmireChapel")) do
        if v:IsDescendantOf(workspace.Map) then
            return v;
        end;
    end;

    return nil;
end;

local function burstShot(u87, u88) -- Line: 455
    -- upvalues: chapelModel (copy), restoreHud (copy), RunService (copy), freshStage (copy)
    local u89 = chapelModel();
    local success, result = pcall(require, script.Parent.Parent.ClientHandler);

    if not (success and (type(result) == "table" and result)) then
        result = nil;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if not u89 then
        restoreHud(u88);

        return false;
    end;

    local Pivot = u89:GetPivot();
    local u90 = Pivot * Vector3.new(-14, 8, 30);
    local u91 = Pivot * Vector3.new(25, 4, -8);
    local Unit = (u91 - u90).Unit;
    local os_clock_ret = os.clock();
    local u92 = nil;
    local u93 = nil;
    RunService:BindToRenderStep("SaintsmireBurstCamera", Enum.RenderPriority.Last.Value + 10, function() -- Line: 468
        -- upvalues: os_clock_ret (copy), u90 (copy), Unit (copy), u87 (copy), u91 (copy), workspace_CurrentCamera (copy), u92 (ref), u93 (ref), freshStage (ref), result (copy), u89 (copy), restoreHud (ref), u88 (copy), RunService (ref)
        local v94 = os.clock() - os_clock_ret;
        local CFrame_lookAt_ret = CFrame.lookAt(u90 + Unit * 0.5 * math.min(v94, u87), u91);

        if v94 < u87 then
            workspace_CurrentCamera.CFrame = CFrame_lookAt_ret;

            return;
        end;

        if not u92 then
            u92 = CFrame_lookAt_ret;
            u93 = freshStage(result, u89) or CFrame_lookAt_ret;
            restoreHud(u88);
        end;

        local math_clamp_ret = math.clamp((v94 - u87) / 0.9, 0, 1);
        local v95 = math_clamp_ret * math_clamp_ret * (3 - 2 * math_clamp_ret);
        workspace_CurrentCamera.CFrame = u92:Lerp(u93, v95);

        if v95 >= 1 then
            pcall(function() -- Line: 483
                -- upvalues: RunService (ref)
                RunService:UnbindFromRenderStep("SaintsmireBurstCamera");
            end);
            local u96 = result;

            if u96 then
                if not u96.RefreshStageCamera then
                    return;
                end;

                local u97 = 0.3;
                task.spawn(function() -- Line: 82
                    -- upvalues: u96 (copy), u97 (copy)
                    local os_clock_ret2 = os.clock();

                    while u96.State ~= "Game" and os.clock() - os_clock_ret2 < 12 do
                        task.wait(0.2);
                    end;

                    u96:RefreshStageCamera(u97);
                end);
            end;
        end;
    end);

    return true;
end;

local function cleanup(p98, p99) -- Line: 490
    -- upvalues: closeBox (copy), freshStage (copy), chapelModel (copy), RunService (copy), burstShot (copy), restoreHud (copy), u7 (ref)
    if p98.Cleaned then
        return;
    end;

    p98.Cleaned = true;
    local success, result = pcall(require, script.Parent.Parent.ClientHandler);

    if not (success and (type(result) == "table" and result)) then
        result = nil;
    end;

    if result and result.SetStageHold then
        result:SetStageHold(false);
    end;

    for _, v in ipairs(p98.Connections) do
        v:Disconnect();
    end;

    if p98.Ui then
        closeBox(p98.Ui);
    end;

    local Hidden = p98.Hidden;
    p98.Hidden = nil;
    local success2, result2 = pcall(require, script.Parent.Parent.ClientHandler);

    if not (success2 and (type(result2) == "table" and result2)) then
        result2 = nil;
    end;

    local v100 = freshStage(result2, (chapelModel()));

    if p98.Start and p99 then
        pcall(function() -- Line: 505
            -- upvalues: RunService (ref)
            RunService:UnbindFromRenderStep("HalvardTalkCamera");
        end);

        if not burstShot(p99, Hidden) then
            workspace.CurrentCamera.CFrame = v100 or p98.Start;
        end;
    else
        restoreHud(Hidden);

        if p98.Start then
            p98.Start = v100 or p98.Start;
            p98.Releasing = os.clock();
            task.delay(0.6, function() -- Line: 514
                -- upvalues: RunService (ref), result2 (copy)
                pcall(function() -- Line: 515
                    -- upvalues: RunService (ref)
                    RunService:UnbindFromRenderStep("HalvardTalkCamera");
                end);
                local u101 = result2;

                if u101 then
                    if not u101.RefreshStageCamera then
                        return;
                    end;

                    local u102 = 0.4;
                    task.spawn(function() -- Line: 82
                        -- upvalues: u101 (copy), u102 (copy)
                        local os_clock_ret = os.clock();

                        while u101.State ~= "Game" and os.clock() - os_clock_ret < 12 do
                            task.wait(0.2);
                        end;

                        u101:RefreshStageCamera(u102);
                    end);
                end;
            end);
        else
            pcall(function() -- Line: 519
                -- upvalues: RunService (ref)
                RunService:UnbindFromRenderStep("HalvardTalkCamera");
            end);
        end;
    end;

    if u7 == p98 then
        u7 = nil;
    end;
end;

local function settle(p103) -- Line: 527
    -- upvalues: Players (copy), chapelModel (copy), RunService (copy)
    local os_clock_ret = os.clock();
    local LocalPlayer = Players.LocalPlayer;

    while os.clock() - os_clock_ret < 3 do
        local v104 = chapelModel();
        local HumanoidRootPart = p103:FindFirstChild("HumanoidRootPart");
        local Attribute = p103:GetAttribute("Seated");

        if v104 then
            if HumanoidRootPart then
                HumanoidRootPart = (HumanoidRootPart.Position - v104:GetPivot():PointToWorldSpace(Vector3.new(-23.1, 1.35, 55))).Magnitude < 5;
            end;
        else
            HumanoidRootPart = v104;
        end;

        if Attribute and (HumanoidRootPart and not LocalPlayer.GameplayPaused) then
            break;
        end;

        RunService.RenderStepped:Wait();
    end;

    RunService.RenderStepped:Wait();

    return os.clock() - os_clock_ret;
end;

function u6.HalvardTalk(p105) -- Line: 544
    -- upvalues: u7 (ref), cleanup (copy), u6 (copy), u8 (ref), settle (ref), hideHud (copy), makeGui (copy), holdCamera (copy), RunService (copy), say (copy)
    if u7 then
        cleanup(u7);
    end;

    local v106;

    if p105 then
        v106 = p105.Actor;
    else
        v106 = p105;
    end;

    local os_clock_ret = os.clock();

    while not (v106 and (v106.Parent and v106:FindFirstChild("Head"))) and os.clock() - os_clock_ret < 4 do
        local Allies = workspace:FindFirstChild("Allies");

        for _, v in ipairs(Allies and Allies:GetChildren() or {}) do
            if v:GetAttribute("Halvard") then
                v106 = v;
            end;
        end;

        task.wait(0.1);
    end;

    if not (v106 and (v106.Parent and v106:FindFirstChild("Head"))) then
        u6.LiftCover();

        return;
    end;

    local v107 = {
        Token = p105.Token,
        Connections = {}
    };
    u7 = v107;
    local success, result = pcall(require, script.Parent.Parent.ClientHandler);

    if not (success and (type(result) == "table" and result)) then
        result = nil;
    end;

    if result and result.SetStageHold then
        result:SetStageHold(true);
    end;

    local v108 = u8 ~= nil;
    local v109;

    if v108 then
        v109 = settle(v106);

        if u7 ~= v107 then
            return;
        end;
    else
        v109 = 0;
    end;

    v107.Hidden = hideHud();
    v107.Ui = makeGui(v106, v107);
    holdCamera(v107, v106, v108);

    if v108 then
        RunService.RenderStepped:Wait();
        u6.LiftCover();
    end;

    task.wait((math.max(0.9 - v109, 0)));

    for _, v in ipairs(p105.Lines or {}) do
        if u7 ~= v107 then
            return;
        end;

        say(v107.Ui, v.Text, v.Speaker == "Caption");
        task.wait(#v.Text * 0.045 + 1.4);
    end;
end;

function u6.HalvardTalkEnd(p110, p111) -- Line: 585
    -- upvalues: u7 (ref), cleanup (copy)
    if u7 and u7.Token == p110 then
        cleanup(u7, typeof(p111) == "number" and p111 and p111 or nil);
    end;
end;

function u6.SaintsmireEnter(p112) -- Line: 591
    -- upvalues: TweenService (copy)
    for _, v in ipairs(p112 or {}) do
        task.spawn(function() -- Line: 593
            -- upvalues: v (copy), TweenService (ref)
            local v113 = v.Character and v.Character:FindFirstChild("HumanoidRootPart");

            if not v113 then
                return;
            end;

            v113.CFrame = v.From;
            local v114 = v.Start - workspace:GetServerTimeNow();

            if v114 > 0 then
                task.wait(v114);
            end;

            local v115 = v.Start + v.Duration - workspace:GetServerTimeNow();

            if v115 <= 0.02 or not v113.Parent then
                v113.CFrame = v.To;

                return;
            end;

            TweenService:Create(v113, TweenInfo.new(v115, Enum.EasingStyle.Linear), {
                CFrame = v.To
            }):Play();
        end);
    end;
end;

function u6.SaintsmireFall() -- Line: 609
    -- upvalues: Players (copy), TweenService (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "SaintsmireFall";
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.DisplayOrder = 60;
    ScreenGui.ResetOnSpawn = false;
    local Frame = Instance.new("Frame");
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundColor3 = Color3.new(0, 0, 0);
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;
    ScreenGui.Parent = Players.LocalPlayer:WaitForChild("PlayerGui");
    task.wait(0.15);
    local v116 = TweenService:Create(Frame, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1
    });
    v116:Play();
    v116.Completed:Wait();
    ScreenGui:Destroy();
end;

local function loadingShown() -- Line: 628
    -- upvalues: u8 (ref), Players (copy), u1 (copy)
    if u8 or workspace:GetAttribute("SceneCover") then
        return true;
    end;

    local MainUI = Players.LocalPlayer.PlayerGui:FindFirstChild("MainUI");

    if MainUI then
        MainUI = MainUI:FindFirstChild("UI");
    end;

    for _, v in ipairs(u1) do
        local v117;

        if MainUI then
            v117 = MainUI:FindFirstChild(v);
        else
            v117 = MainUI;
        end;

        if v117 and (v117:IsA("GuiObject") and v117.Visible) then
            return true;
        end;
    end;

    return false;
end;

function u6.Start() -- Line: 641
    -- upvalues: loadingShown (copy), GuiService (copy), showCover (copy), u8 (ref), u7 (ref), u6 (copy)
    task.spawn(function() -- Line: 642
        -- upvalues: loadingShown (ref), GuiService (ref)
        local v118 = nil;

        while true do
            local v119 = loadingShown();

            if v119 == v118 then
                v119 = v118;
            else
                pcall(GuiService.SetGameplayPausedNotificationEnabled, GuiService, not v119);
            end;

            task.wait(0.1);
            v118 = v119;
        end;
    end);

    local function check() -- Line: 653
        -- upvalues: showCover (ref), u8 (ref), u7 (ref), u6 (ref)
        if workspace:GetAttribute("SceneCover") then
            showCover();

            return;
        end;

        if u8 and not u7 then
            u6.LiftCover();
        end;
    end;

    workspace:GetAttributeChangedSignal("SceneCover"):Connect(check);

    if workspace:GetAttribute("SceneCover") then
        showCover();

        return;
    end;

    if u8 and not u7 then
        u6.LiftCover();
    end;
end;

local Color3_fromRGB_ret = Color3.fromRGB(255, 214, 120);

local function repelSound(p120, p121, p122) -- Line: 666
    local v123 = game.ReplicatedStorage.Storage.FX.Sounds:FindFirstChild(p120);

    if not v123 then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.WorldPosition = p121;
    Attachment.Parent = workspace.Terrain;
    local v124 = v123:Clone();
    v124.Volume = v124.Volume * (p122 or 1);
    v124.Parent = Attachment;
    v124:Play();
    game:GetService("Debris"):AddItem(Attachment, math.max(v124.TimeLength, 1) + 1);
end;

local function repelFlash(p125, p126, p127) -- Line: 679
    -- upvalues: Color3_fromRGB_ret (copy), TweenService (copy)
    local Part = Instance.new("Part");
    Part.Name = "SaintsmireRepelFlash";
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Material = Enum.Material.Neon;
    Part.Color = p127 or Color3_fromRGB_ret;
    Part.Transparency = 0.25;
    Part.Shape = Enum.PartType.Cylinder;
    Part.Size = Vector3.new(0.3, 2, 2);
    Part.CFrame = CFrame.lookAt(p125, p125 + p126) * CFrame.Angles(0, 1.5707963267948966, 0);
    Part.Parent = workspace;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = p127 or Color3_fromRGB_ret;
    PointLight.Range = 14;
    PointLight.Brightness = 4;
    PointLight.Parent = Part;
    local TweenInfo_new_ret5 = TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    TweenService:Create(Part, TweenInfo_new_ret5, {
        Size = Vector3.new(0.1, 9, 9),
        Transparency = 1
    }):Play();
    TweenService:Create(PointLight, TweenInfo_new_ret5, {
        Brightness = 0
    }):Play();
    game:GetService("Debris"):AddItem(Part, 0.6);
end;

function u6.SaintsmireRepelled(p128, p129, p130, p131, p132, p133) -- Line: 705
    -- upvalues: repelFlash (copy), repelSound (copy), Players (copy), u6 (copy)
    local v134;

    if typeof(p128) == "Instance" then
        v134 = p128:IsA("Player") and p128.Character;
    else
        v134 = false;
    end;

    if not v134 then
        return;
    end;

    local v135 = typeof(p129) == "Vector3" and p129 and p129 or Vector3.new(0, 0, 1);
    local v136 = v134:FindFirstChild("Torso") or v134:FindFirstChild("HumanoidRootPart");

    if v136 then
        repelFlash(v136.Position - v135 * 1.5, v135, typeof(p133) == "Color3" and p133 and p133 or nil);

        if typeof(p133) == "Color3" then
            repelSound("MawHexCast", v136.Position, 1);
            repelSound("MawHexImpact", v136.Position, 0.7);
        else
            repelSound("PaladinShield", v136.Position, 1);
            repelSound("HolyStrike", v136.Position, 0.6);
        end;
    end;

    if p128 ~= Players.LocalPlayer then
        return;
    end;

    local u137 = v134:FindFirstChildOfClass("Humanoid");
    local HumanoidRootPart = v134:FindFirstChild("HumanoidRootPart");

    if not (u137 and HumanoidRootPart) then
        return;
    end;

    u137:ChangeState(Enum.HumanoidStateType.Physics);
    HumanoidRootPart.AssemblyLinearVelocity = v135 * (p130 or 30) + Vector3.new(0, p131 or 16, 0);
    HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(v135.Z, 0, -v135.X) * 7;
    local u138 = {};
    u6.Throw = u138;
    task.delay(p132 or 1.3, function() -- Line: 729
        -- upvalues: u6 (ref), u138 (copy), u137 (copy)
        if u6.Throw == u138 then
            u6.Throw = nil;

            if u137.Parent then
                u137:ChangeState(Enum.HumanoidStateType.GettingUp);
            end;
        end;
    end);
end;

function u6.SaintsmireRepelEnd() -- Line: 739
    -- upvalues: u6 (copy), Players (copy)
    if not u6.Throw then
        return;
    end;

    u6.Throw = nil;
    local Character = Players.LocalPlayer.Character;
    local v139;

    if Character then
        v139 = Character:FindFirstChildOfClass("Humanoid");
    else
        v139 = Character;
    end;

    if Character then
        Character = Character:FindFirstChild("HumanoidRootPart");
    end;

    if Character then
        Character.AssemblyLinearVelocity = Vector3.new(0, 0, 0);
        Character.AssemblyAngularVelocity = Vector3.new(0, 0, 0);
    end;

    if v139 and v139.Parent then
        v139:ChangeState(Enum.HumanoidStateType.GettingUp);
    end;
end;

return u6;