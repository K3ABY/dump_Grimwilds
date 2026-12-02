-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local UserInputService = game:GetService("UserInputService");
local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TextService = game:GetService("TextService");
local LocalPlayer = Players.LocalPlayer;
local UI = ReplicatedStorage.Storage.UI;
local VillagerData = require(ReplicatedStorage.Data.VillagerData);
local ScreenScale = require(ReplicatedStorage:WaitForChild("ScreenScale"));
local ButtonFX = require(script.Parent.ButtonFX);
local script_Scene = require(script.Scene);
local Color3_fromRGB_ret = Color3.fromRGB(217, 207, 184);
local Color3_fromRGB_ret2 = Color3.fromRGB(160, 152, 136);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 196, 120);
local Color3_fromRGB_ret4 = Color3.fromRGB(250, 240, 218);
local TweenInfo_new_ret = TweenInfo.new(0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local TweenInfo_new_ret3 = TweenInfo.new(0.46, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret4 = TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out);
local TweenInfo_new_ret5 = TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret6 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret7 = TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local u1 = { "LuaSourceContainer", "Tool", "Sound", "ParticleEmitter", "Beam", "Trail", "Light", "BillboardGui", "SurfaceGui", "ProximityPrompt", "ForceField", "Fire", "Smoke", "Sparkles", "Highlight", "ClickDetector" };
local u2 = {
    Glow = true,
    Flash = true,
    Wash = true
};
local u3 = {
    [Enum.KeyCode.One] = 1,
    [Enum.KeyCode.Two] = 2,
    [Enum.KeyCode.Three] = 3,
    [Enum.KeyCode.Four] = 4,
    [Enum.KeyCode.Five] = 5,
    [Enum.KeyCode.Six] = 6
};
local u4 = { "Not now. Something\'s not right.", "Hm. Ask me again in a moment." };
local u5 = {};
u5.__index = u5;

local function shouldStrip(p6) -- Line: 52
    -- upvalues: u1 (copy)
    for _, v in u1 do
        if p6:IsA(v) then
            return true;
        end;
    end;

    return p6.Name == "InteractionPart";
end;

local function collectFades(p7, p8) -- Line: 61
    -- upvalues: u2 (copy)
    for _, descendant in p7:GetDescendants() do
        if not u2[descendant.Name] then
            local Parent = descendant.Parent;

            if not (Parent and u2[Parent.Name]) then
                if descendant:IsA("ImageLabel") or (descendant:IsA("ImageButton") or descendant:IsA("ViewportFrame")) then
                    table.insert(p8, { descendant, "ImageTransparency", descendant.ImageTransparency });
                elseif descendant:IsA("TextLabel") then
                    table.insert(p8, { descendant, "TextTransparency", descendant.TextTransparency });
                elseif descendant:IsA("UIStroke") then
                    table.insert(p8, { descendant, "Transparency", descendant.Transparency });
                end;

                if descendant:IsA("GuiObject") and descendant.BackgroundTransparency < 1 then
                    table.insert(p8, { descendant, "BackgroundTransparency", descendant.BackgroundTransparency });
                end;
            end;
        end;
    end;

    return p8;
end;

local function applyFades(p9, p10) -- Line: 84
    for _, v in p9 do
        v[1][v[2]] = 1 - (1 - v[3]) * p10;
    end;
end;

local function buildPortrait(u11) -- Line: 90
    -- upvalues: u1 (copy)
    if not (u11 and (u11:FindFirstChild("HumanoidRootPart") and u11:FindFirstChild("Head"))) then
        return nil;
    end;

    local Archivable = u11.Archivable;
    u11.Archivable = true;
    local success, result = pcall(function() -- Line: 96
        -- upvalues: u11 (copy)
        return u11:Clone();
    end);
    u11.Archivable = Archivable;

    if not (success and result) then
        return nil;
    end;

    for _, descendant in result:GetDescendants() do
        if descendant.Parent then
            local v12 = descendant;
            local v13;

            for _, v in u1 do
                if v12:IsA(v) then
                    v13 = true;
                    break;
                end;
            end;

            v13 = v12.Name == "InteractionPart";

            if v13 then
                v12:Destroy();
            end;
        end;
    end;

    for _, descendant in result:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.Anchored = true;
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.CastShadow = false;
        end;
    end;

    local v14 = result:FindFirstChildOfClass("Humanoid");

    if v14 then
        v14.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None;
        v14.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff;
    end;

    local HumanoidRootPart = result:FindFirstChild("HumanoidRootPart");

    if not HumanoidRootPart then
        result:Destroy();

        return nil;
    end;

    result.PrimaryPart = HumanoidRootPart;
    result:PivotTo(CFrame.new());
    result.Name = "Speaker";

    return result;
end;

function u5.new(p15) -- Line: 133
    -- upvalues: u5 (copy), ButtonFX (copy), script_Scene (copy), collectFades (copy)
    local u16 = setmetatable({}, u5);
    u16.Handler = p15;
    u16.Frame = p15.MainUI:WaitForChild("Dialogue");
    u16.Stage = u16.Frame.Stage;
    u16.Shade = u16.Frame.Shade;
    u16.Box = u16.Stage.Box;
    u16.Body = u16.Box.Body;
    u16.Options = u16.Box.Options;
    u16.Ribbon = u16.Box.Ribbon;
    u16.Medal = u16.Box.Medal;
    u16.Glow = u16.Box.Glow;
    u16.Sounds = u16.Frame:FindFirstChild("Sounds");
    u16.FX = ButtonFX.new(u16.Sounds);
    u16.Frame.Visible = false;
    u16.IsOpen = false;
    u16.NpcId = nil;
    u16.Source = nil;
    u16.State = {};
    u16.Anchor = nil;
    u16.Prompt = nil;
    u16.Choices = {};
    u16.Rows = {};
    u16.Typing = nil;
    u16.Token = 0;
    u16.Busy = false;
    u16.LastTick = 0;
    u16.OpenedAt = 0;
    u16.Scene = script_Scene.new();
    u16.Fades = {};
    collectFades(u16.Frame, u16.Fades);
    u16.Alpha = Instance.new("NumberValue");
    u16.Alpha.Changed:Connect(function() -- Line: 165
        -- upvalues: u16 (copy)
        u16:ApplyAlpha();
    end);
    u16:ApplyAlpha();
    u16:SetupInput();
    p15.MainUI:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 170
        -- upvalues: u16 (copy)
        u16:Scale();
    end);
    u16:Scale();

    return u16;
end;

function u5.Scale(p17) -- Line: 177
    -- upvalues: ScreenScale (copy)
    local AbsoluteSize = p17.Handler.MainUI.AbsoluteSize;

    if AbsoluteSize.X <= 0 then
        return;
    end;

    local HudScale = p17.Stage.HudScale;
    local Fit = ScreenScale.Fit;
    local Stage = p17.Stage;
    local math_min_ret = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
    HudScale.Scale = Fit(Stage, (math.clamp(math_min_ret, 0.5, 1.25)));
end;

function u5.ApplyAlpha(p18) -- Line: 183
    local Value = p18.Alpha.Value;

    for _, v in p18.Fades do
        v[1][v[2]] = 1 - (1 - v[3]) * Value;
    end;

    for _, v in p18.Rows do
        local v19 = Value * v.Alpha.Value;

        for _, v2 in v.Fades do
            v2[1][v2[2]] = 1 - (1 - v2[3]) * v19;
        end;
    end;

    p18:StepGlow();
end;

function u5.StepGlow(p20) -- Line: 192
    local os_clock_ret = os.clock();
    local v21 = p20.Typing ~= nil;
    local v22 = v21 and (math.sin(os_clock_ret * 7) * 0.5 + 0.5) * 0.12 or (math.sin(os_clock_ret * 1.8) * 0.5 + 0.5) * 0.06;
    p20.Glow.ImageTransparency = 1 - (1 - math.clamp((v21 and 0.58 or 0.7) - v22, 0, 1)) * p20.Alpha.Value;
end;

function u5.Play(p23, p24) -- Line: 200
    if p24 ~= "Type" then
        p23.FX:Play(p24);

        return;
    end;

    local v25 = p23.Sounds and p23.Sounds:FindFirstChild("Type");
    local os_clock_ret = os.clock();

    if not v25 or os_clock_ret - p23.LastTick < 0.07 then
        return;
    end;

    p23.LastTick = os_clock_ret;
    v25.PlaybackSpeed = 0.9 + math.random() * 0.2;
    v25:Play();
end;

function u5.ShowPortrait(p26, p27) -- Line: 213
    -- upvalues: buildPortrait (copy)
    local Portrait = p26.Medal.Portrait;

    for _, child in Portrait:GetChildren() do
        if not child:IsA("UICorner") then
            child:Destroy();
        end;
    end;

    local v28 = buildPortrait(p27);
    p26.Medal.Crest.Visible = v28 == nil;

    if not v28 then
        return;
    end;

    v28.Parent = Portrait;
    local Head = v28:FindFirstChild("Head");
    local v29 = Head and Head.Position - Vector3.new(0, 0.1, 0) or Vector3.new(0, 1.42, 0);
    local Camera = Instance.new("Camera");
    Camera.FieldOfView = 16;
    Camera.CFrame = CFrame.lookAt(v29 + Vector3.new(1.984589, 0.3, -6.9210844), v29);
    Camera.Parent = Portrait;
    Portrait.CurrentCamera = Camera;
end;

function u5.MeasureBody(p30, p31) -- Line: 234
    -- upvalues: TextService (copy)
    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
    GetTextBoundsParams.Text = p31;
    GetTextBoundsParams.Font = p30.Body.FontFace;
    GetTextBoundsParams.Size = p30.Body.TextSize;
    GetTextBoundsParams.Width = 790;
    GetTextBoundsParams.RichText = true;
    local success, result = pcall(function() -- Line: 241
        -- upvalues: TextService (ref), GetTextBoundsParams (copy)
        return TextService:GetTextBoundsAsync(GetTextBoundsParams);
    end);

    if success then
        return math.ceil(result.Y);
    end;

    return math.ceil(#p31 / 55) * 26;
end;

function u5.Layout(p32, p33, p34) -- Line: 250
    -- upvalues: TweenService (copy), TweenInfo_new_ret5 (copy)
    local v35 = p32:MeasureBody(p33);
    local math_max_ret = math.max(150, 46 + v35 + 40);
    p32.Body.Size = UDim2.fromOffset(790, v35 + 4);
    local UDim2_fromOffset_ret = UDim2.fromOffset(960, math_max_ret);

    if p34 then
        p32.Box.Size = UDim2_fromOffset_ret;

        return;
    end;

    TweenService:Create(p32.Box, TweenInfo_new_ret5, {
        Size = UDim2_fromOffset_ret
    }):Play();
end;

function u5.SetupInput(u36) -- Line: 262
    -- upvalues: UserInputService (copy), u3 (copy), RunService (copy), LocalPlayer (copy)
    UserInputService.InputBegan:Connect(function(p37, p38) -- Line: 263
        -- upvalues: u36 (copy), UserInputService (ref), u3 (ref)
        if not u36.IsOpen or (p38 or UserInputService:GetFocusedTextBox()) then
            return;
        end;

        local v39 = u3[p37.KeyCode];

        if v39 then
            if u36.Typing then
                u36:FinishTyping();
            end;

            local v40 = u36.Choices[v39];

            if v40 then
                u36:PressRow(v39);
                u36:Choose(v40);
            end;
        elseif (p37.UserInputType == Enum.UserInputType.MouseButton1 or p37.UserInputType == Enum.UserInputType.Touch) and u36.Typing then
            u36:FinishTyping();
        end;
    end);
    RunService.Heartbeat:Connect(function() -- Line: 281
        -- upvalues: u36 (copy), LocalPlayer (ref)
        if not u36.Frame.Visible then
            return;
        end;

        u36:StepGlow();

        if not (u36.IsOpen and u36.Anchor) then
            return;
        end;

        local Character = LocalPlayer.Character;
        local v41;

        if Character then
            v41 = Character:FindFirstChild("HumanoidRootPart");
        else
            v41 = Character;
        end;

        if Character then
            Character = Character:FindFirstChildOfClass("Humanoid");
        end;

        if Character and (Character.MoveDirection.Magnitude > 0.1 and os.clock() - u36.OpenedAt > 0.35) then
            u36:Close();

            return;
        end;

        if not (u36.Anchor.Parent and (v41 and (v41.Position - u36.Anchor.Position).Magnitude <= 15)) then
            u36:Close();
        end;
    end);
end;

function u5.Lines(p42) -- Line: 298
    local Info = p42.Info;

    return p42.State.Mode and Info.Modes and Info.Modes[p42.State.Mode] or Info;
end;

function u5.Open(p43, p44, p45, p46) -- Line: 304
    -- upvalues: VillagerData (copy), TweenService (copy), TweenInfo_new_ret (copy), TweenInfo_new_ret3 (copy)
    local v47 = VillagerData.Npcs[p44];

    if not (v47 and p45) then
        return;
    end;

    local v48 = p43.IsOpen and p43.NpcId == p44;

    if p43.Prompt and p43.Prompt ~= p45.Prompt then
        p43.Prompt.Enabled = true;
    end;

    p43.NpcId = p44;
    p43.Info = v47;
    p43.Source = p45;
    p43.State = type(p46) == "table" and p46 and p46 or {};
    p43.Prompt = p45.Prompt;
    p43.Anchor = p45.InteractionPart;

    if p43.Prompt then
        p43.Prompt.Enabled = false;
    end;

    p43.Ribbon.NpcName.Text = v47.Name;
    local v49 = p43.State.Mode == "Freed" and "Freed" or (v47.Role or "");
    p43.Ribbon.NpcRole.Text = string.upper(v49);
    p43.Ribbon.Dot.Visible = v49 ~= "";

    if not v48 then
        local Model = p45.Model;

        if v47.Sealed and p43.State.Mode ~= "Freed" or not (Model and (Model:FindFirstChildOfClass("Humanoid") and Model)) then
            Model = nil;
        end;

        p43:ShowPortrait(Model);
        p43.Scene:Begin(Model);
    end;

    local v50 = p43:Lines().Greetings or (v47.Greetings or { "" });
    local v51 = v50[math.random(1, #v50)];
    local v52 = p43:TopicChoices();

    if not p43.IsOpen then
        p43.IsOpen = true;
        p43.OpenedAt = os.clock();
        p43.Frame.Visible = true;
        p43:Scale();
        p43:Layout(v51, true);
        p43.Alpha.Value = 0;
        p43.Box.Position = UDim2.fromOffset(960, 1070);
        p43.Medal.Pop.Scale = 0.6;
        p43.Ribbon.Position = UDim2.fromOffset(36, -32);
        TweenService:Create(p43.Alpha, TweenInfo_new_ret, {
            Value = 1
        }):Play();
        TweenService:Create(p43.Box, TweenInfo_new_ret, {
            Position = UDim2.fromOffset(960, 1044)
        }):Play();
        TweenService:Create(p43.Medal.Pop, TweenInfo_new_ret3, {
            Scale = 1
        }):Play();
        TweenService:Create(p43.Ribbon, TweenInfo_new_ret, {
            Position = UDim2.fromOffset(70, -32)
        }):Play();
        p43:Play("Open");
    end;

    p43:Say(v51, v52);
end;

function u5.TopicChoices(p53) -- Line: 354
    local v54 = p53.State.Hide or {};
    local v55 = {};

    for _, v in p53:Lines().Topics or {} do
        if not v54[v.Id or (v.Action or v.Label)] then
            table.insert(v55, {
                Text = v.Label,
                Sub = v.Sub,
                Topic = v
            });
        end;
    end;

    table.insert(v55, {
        Text = "Farewell",
        Leave = true
    });

    return v55;
end;

function u5.Say(u56, p57, p58) -- Line: 366
    -- upvalues: RunService (copy)
    u56.Token = u56.Token + 1;
    local Token = u56.Token;
    u56:Layout(p57);
    u56.Body.Text = p57;
    u56.Body.MaxVisibleGraphemes = 0;
    u56:SetChoices({});
    local v59 = p57:gsub("<[^>]+>", "");
    local u60 = 0;
    local v61 = " ";
    local u62 = {};

    for _, v in utf8.codes(v59) do
        u60 = u60 + 1;
        local utf8_char_ret = utf8.char(v);

        if utf8_char_ret:match("%S") and v61:match("%s") then
            u62[u60] = true;
        end;

        v61 = utf8_char_ret;
    end;

    u56.Typing = {
        Token = Token,
        Total = u60,
        Choices = p58
    };
    task.spawn(function() -- Line: 387
        -- upvalues: u56 (copy), Token (copy), u60 (copy), RunService (ref), u62 (copy)
        local v63 = 0;

        while u56.Token == Token and v63 < u60 do
            local v64 = 60 * RunService.Heartbeat:Wait();
            local math_floor_ret = math.floor(v64);
            local v65 = v63 + math.max(1, math_floor_ret);
            local math_min_ret = math.min(u60, v65);

            if u56.Token ~= Token or not u56.Typing then
                break;
            end;

            for i = v63 + 1, math_min_ret do
                if u62[i] then
                    u56:Play("Type");
                    break;
                end;

                local _ = i;
            end;

            u56.Body.MaxVisibleGraphemes = math_min_ret;
            v63 = math_min_ret;
        end;

        if u56.Token == Token and (u56.Typing and u56.Typing.Token == Token) then
            u56:FinishTyping();
        end;
    end);
end;

function u5.FinishTyping(p66) -- Line: 407
    local Typing = p66.Typing;

    if not Typing then
        return;
    end;

    p66.Typing = nil;
    p66.Body.MaxVisibleGraphemes = -1;
    p66:SetChoices(Typing.Choices or {}, true);
end;

function u5.ClearRows(p67) -- Line: 415
    for _, v in p67.Rows do
        v.Alpha:Destroy();
    end;

    p67.Rows = {};

    for _, child in p67.Options:GetChildren() do
        if child:IsA("GuiButton") then
            child:Destroy();
        end;
    end;
end;

function u5.StyleRow(p68, p69, p70, p71) -- Line: 427
    -- upvalues: Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy)
    local Body = p69.Body;
    local v72 = p70.Leave or p70.Back;
    p69.Name = "Option" .. p71;
    p69.LayoutOrder = p71;
    p69.Size = UDim2.fromOffset(p69.Size.X.Offset, p70.Sub and 60 or 46);
    Body.Key.Label.Text = tostring(p71);

    if p70.Sub then
        Body.Caption.TextTruncate = Enum.TextTruncate.None;
        Body.Caption.LineHeight = 1.05;
        Body.Caption.Text = string.format("%s\n<font size=\"14\" weight=\"regular\" color=\"#9a917f\">%s</font>", p70.Text, p70.Sub);
    else
        Body.Caption.Text = p70.Text;
    end;

    Body.Caption.TextColor3 = v72 and Color3_fromRGB_ret2 or Color3_fromRGB_ret;
    local Glyph = Body.Glyph;

    if p70.Leave then
        Glyph.Visible = true;

        return v72;
    end;

    if p70.Back then
        Glyph.Visible = true;
        Glyph.Image = "rbxassetid://86904261147792";
        Glyph.Size = UDim2.fromOffset(14, 10);
        Glyph.Rotation = 90;
    end;

    return v72;
end;

function u5.SetChoices(u73, p74, p75) -- Line: 454
    -- upvalues: UI (copy), collectFades (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), TweenService (copy), TweenInfo_new_ret6 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), TweenInfo_new_ret4 (copy)
    u73:ClearRows();
    u73.Choices = p74;

    for i, v in p74 do
        local u76 = UI.DialogueOptionTemplate:Clone();
        local v77 = u73:StyleRow(u76, v, i);
        local Body = u76.Body;
        local u78 = {
            Button = u76,
            Fades = collectFades(u76, {}),
            Alpha = Instance.new("NumberValue")
        };
        u78.Alpha.Value = p75 and 0 or 1;
        u78.Alpha.Changed:Connect(function(p79) -- Line: 463
            -- upvalues: u78 (copy), u73 (copy)
            local v80 = p79 * u73.Alpha.Value;

            for _, v2 in u78.Fades do
                v2[1][v2[2]] = 1 - (1 - v2[3]) * v80;
            end;
        end);
        table.insert(u73.Rows, u78);
        local v81 = u78.Alpha.Value * u73.Alpha.Value;
        local u82 = v;
        local v83 = i;

        for _, v2 in u78.Fades do
            v2[1][v2[2]] = 1 - (1 - v2[3]) * v81;
        end;

        u76.Parent = u73.Options;
        local u84 = v77 and Color3_fromRGB_ret2 or Color3_fromRGB_ret;
        u73.FX:Attach(u76, {
            Scale = 1.02,
            Press = 0.96,
            HoverSound = "Hover",
            PressSound = "Click",
            FlashFrom = 0.55,
            Brighten = 0.4,
            Flash = Body.Flash,
            Frames = { Body.Border, Body.Key },

            OnHover = function(p85) -- Line: 479, Name: OnHover
                -- upvalues: TweenService (ref), Body (copy), TweenInfo_new_ret6 (ref), Color3_fromRGB_ret4 (ref), u84 (copy), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret2 (ref)
                TweenService:Create(Body, TweenInfo_new_ret6, {
                    Position = UDim2.fromOffset(p85 and -6 or 0, 0)
                }):Play();
                TweenService:Create(Body.Wash, TweenInfo_new_ret6, {
                    BackgroundTransparency = p85 and 0 or 1
                }):Play();
                TweenService:Create(Body.Caption, TweenInfo_new_ret6, {
                    TextColor3 = p85 and Color3_fromRGB_ret4 or u84
                }):Play();
                TweenService:Create(Body.Key.Label, TweenInfo_new_ret6, {
                    TextColor3 = p85 and Color3_fromRGB_ret4 or Color3_fromRGB_ret3
                }):Play();
                TweenService:Create(Body.Glyph, TweenInfo_new_ret6, {
                    ImageColor3 = p85 and Color3_fromRGB_ret4 or Color3_fromRGB_ret2
                }):Play();
            end
        });
        u76.Activated:Connect(function() -- Line: 487
            -- upvalues: u73 (copy), u82 (copy)
            u73:Choose(u82);
        end);

        if p75 then
            Body.Position = UDim2.fromOffset(22, 0);
            task.delay((v83 - 1) * 0.05, function() -- Line: 493
                -- upvalues: u76 (copy), TweenService (ref), Body (copy), TweenInfo_new_ret4 (ref), u78 (copy)
                if not u76.Parent then
                    return;
                end;

                TweenService:Create(Body, TweenInfo_new_ret4, {
                    Position = UDim2.fromOffset(0, 0)
                }):Play();
                TweenService:Create(u78.Alpha, TweenInfo_new_ret4, {
                    Value = 1
                }):Play();
            end);
        end;
    end;
end;

function u5.PressRow(p86, p87) -- Line: 502
    -- upvalues: TweenService (copy), TweenInfo_new_ret7 (copy)
    local v88 = p86.Rows[p87];

    if not v88 then
        return;
    end;

    local Body = v88.Button.Body;
    p86:Play("Click");
    Body.Flash.BackgroundTransparency = 0.55;
    TweenService:Create(Body.Flash, TweenInfo_new_ret7, {
        BackgroundTransparency = 1
    }):Play();
end;

function u5.CloseAfter(u89, p90) -- Line: 511
    local Token = u89.Token;
    task.delay(p90, function() -- Line: 513
        -- upvalues: u89 (copy), Token (copy)
        if u89.Token == Token and not u89.Typing then
            u89:Close();

            return;
        end;

        if u89.Token == Token then
            u89:CloseAfter(0.6);
        end;
    end);
end;

function u5.OpenVendor(u91, u92) -- Line: 522
    -- upvalues: LocalPlayer (copy)
    local InventoryHandler = require(LocalPlayer.PlayerScripts.Handlers.InventoryHandler);
    task.spawn(function() -- Line: 524
        -- upvalues: InventoryHandler (copy), u92 (copy), u91 (copy)
        for i = 1, 30 do
            if InventoryHandler.Vendors and InventoryHandler.Vendors[u92] then
                break;
            end;

            task.wait(0.1);
            local _ = i;
        end;

        if InventoryHandler.Vendors and InventoryHandler.Vendors[u92] then
            InventoryHandler.FocusMerchant = u92;
            InventoryHandler:ToggleActiveInventory(u92, true, u91.Handler.ActiveCategories);
        end;
    end);
end;

function u5.Act(p93, u94) -- Line: 536
    -- upvalues: u4 (copy)
    local Source = p93.Source;
    p93.Busy = true;
    p93:SetChoices({});
    local success, result = pcall(function() -- Line: 540
        -- upvalues: Source (copy), u94 (copy)
        return Source:Act(u94.Action);
    end);
    p93.Busy = false;

    if not p93.IsOpen or p93.Source ~= Source then
        return;
    end;

    if not success or type(result) ~= "table" then
        p93:Say(u4[math.random(1, #u4)], p93:TopicChoices());

        return;
    end;

    if type(result.State) == "table" then
        p93.State = result.State;
        p93.Ribbon.NpcRole.Text = string.upper(p93.State.Mode == "Freed" and "Freed" or (p93.Info.Role or ""));

        if p93.State.Mode == "Freed" and p93.Info.Sealed then
            p93:ShowPortrait(Source.Model);
        end;
    end;

    if result.Vendor then
        p93:Close();
        p93:OpenVendor(result.Vendor);

        return;
    end;

    local v95 = type(result.Text) == "string" and (result.Text or "") or "";

    if not result.Close then
        p93:Say(v95, p93:TopicChoices());

        return;
    end;

    p93:Say(v95, {});
    p93:CloseAfter(2.2);
end;

function u5.Choose(p96, p97) -- Line: 571
    if not p96.IsOpen or p96.Busy then
        return;
    end;

    if p97.Leave then
        p96:Say(p96:Lines().Farewell or (p96.Info.Farewell or ""), {});
        p96:CloseAfter(1.8);

        return;
    end;

    if p97.Topic and p97.Topic.Action then
        p96:Act(p97.Topic);

        return;
    end;

    if p97.Topic then
        p96:Say(p97.Topic.Text or "", p96:TopicChoices());
    end;
end;

function u5.Close(u98, p99) -- Line: 583
    -- upvalues: TweenService (copy), TweenInfo_new_ret2 (copy)
    if not u98.IsOpen then
        return;
    end;

    u98.IsOpen = false;
    u98.Scene:End(p99);
    u98.Token = u98.Token + 1;
    u98.Typing = nil;
    u98.Body.MaxVisibleGraphemes = -1;

    if u98.Prompt and u98.Prompt.Parent then
        u98.Prompt.Enabled = true;
    end;

    u98.Prompt = nil;
    u98.Anchor = nil;
    u98.NpcId = nil;
    u98.Source = nil;
    u98:Play("Close");
    TweenService:Create(u98.Box, TweenInfo_new_ret2, {
        Position = UDim2.fromOffset(960, 1062)
    }):Play();
    local v100 = TweenService:Create(u98.Alpha, TweenInfo_new_ret2, {
        Value = 0
    });
    v100.Completed:Once(function() -- Line: 600
        -- upvalues: u98 (copy)
        if not u98.IsOpen then
            u98.Frame.Visible = false;
            u98:ClearRows();
            u98:ShowPortrait(nil);
        end;
    end);
    v100:Play();
end;

return u5;