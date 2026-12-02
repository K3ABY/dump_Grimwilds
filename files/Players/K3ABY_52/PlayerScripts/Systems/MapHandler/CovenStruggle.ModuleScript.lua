-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local ContextActionService = game:GetService("ContextActionService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local Debris = game:GetService("Debris");
local v1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(239, 230, 210);
local Color3_fromRGB_ret2 = Color3.fromRGB(240, 178, 122);
Color3.fromRGB(214, 204, 180);
local Color3_fromRGB_ret3 = Color3.fromRGB(214, 70, 58);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 120, 96);
local Color3_fromRGB_ret5 = Color3.fromRGB(150, 255, 90);
local Color3_fromRGB_ret6 = Color3.fromRGB(228, 58, 44);
local Color3_fromRGB_ret7 = Color3.fromRGB(11, 10, 12);
local Font_new_ret = Font.new("rbxasset://fonts/families/GrenzeGotisch.json", Enum.FontWeight.Heavy);
local TweenInfo_new_ret = TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local Color3_fromRGB_ret8 = Color3.fromRGB(140, 255, 70);
local Color3_new_ret = Color3.new(1, 1, 1);
local Color3_fromRGB_ret9 = Color3.fromRGB(215, 210, 200);

local function sound(p2, p3, p4) -- Line: 29
    -- upvalues: ReplicatedStorage (copy), Debris (copy)
    local v5 = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild(p2);

    if not v5 then
        return;
    end;

    local v6 = v5:Clone();
    v6.Volume = p3 or v6.Volume;
    v6.PlaybackSpeed = p4 or 1;
    v6.Parent = workspace.CurrentCamera;
    v6:Play();
    Debris:AddItem(v6, 4);
end;

local function ambience(p7) -- Line: 40
    -- upvalues: Players (copy)
    local success, result = pcall(function() -- Line: 41
        -- upvalues: Players (ref)
        return require(Players.LocalPlayer.PlayerScripts:WaitForChild("Handlers"):WaitForChild("AmbienceHandler"));
    end);

    if not (success and (result and result.PlaySound)) then
        return false;
    end;

    pcall(result.PlaySound, result, p7, true);

    return true;
end;

local function find(p8, p9) -- Line: 51
    for _, v in p9 do
        if p8 then
            p8 = p8:FindFirstChild(v);
        end;
    end;

    return p8;
end;

local function template(p10) -- Line: 59
    local PlayerGui = p10:FindFirstChild("PlayerGui");

    for _, v in { "MainUI", "UI", "Gather", "Stage", "Feat" } do
        if PlayerGui then
            PlayerGui = PlayerGui:FindFirstChild(v);
        end;
    end;

    if not PlayerGui then
        PlayerGui = p10:FindFirstChild("PlayerScripts");

        for _, v in { "Handlers", "ClientHandler", "UIHandler", "MainUI", "UI", "Gather", "Stage", "Feat" } do
            if PlayerGui then
                PlayerGui = PlayerGui:FindFirstChild(v);
            end;
        end;
    end;

    return PlayerGui;
end;

local function build(p11) -- Line: 63
    -- upvalues: template (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret9 (copy)
    local v12 = template(p11);

    if not v12 then
        return nil;
    end;

    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "WardenStruggle";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.DisplayOrder = 40;
    ScreenGui.Enabled = false;
    ScreenGui.Parent = p11:WaitForChild("PlayerGui");
    local Frame = Instance.new("Frame");
    Frame.Size = UDim2.fromScale(1, 1);
    Frame.BackgroundColor3 = Color3_fromRGB_ret7;
    Frame.BackgroundTransparency = 1;
    Frame.BorderSizePixel = 0;
    Frame.Parent = ScreenGui;
    local UIGradient = Instance.new("UIGradient");
    UIGradient.Rotation = 90;
    UIGradient.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.45, 0.85), NumberSequenceKeypoint.new(1, 0.25) });
    UIGradient.Parent = Frame;
    local v13 = v12:Clone();
    v13.Name = "Struggle";
    v13.AnchorPoint = Vector2.new(0.5, 0.4035714285714286);
    v13.Position = UDim2.fromScale(0.5, 0.64);
    v13.Visible = true;
    v13.Parent = ScreenGui;

    for _, v in { "Lift", "Stop" } do
        local v14 = v13:FindFirstChild(v);

        if v14 then
            v14:Destroy();
        end;
    end;

    local UIScale = Instance.new("UIScale");
    UIScale.Name = "Fit";
    UIScale.Parent = v13;
    local Wrestle = v13.Wrestle;
    Wrestle.Visible = true;
    v13.Title.Text = "Break Free";
    v13.Hint.Text = "Press Space when the needle hits red";
    v13.Word.Text = "";
    v13.Word.TextTransparency = 1;
    Wrestle.Track:Destroy();
    v13.Title.Position = UDim2.fromOffset(0, 346);
    v13.Title.TextSize = 40;
    v13.Title.TextColor3 = Color3.new(1, 1, 1);
    local UIGradient2 = Instance.new("UIGradient");
    UIGradient2.Name = "Fill";
    UIGradient2.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3_fromRGB_ret5),
        ColorSequenceKeypoint.new(0.499, Color3_fromRGB_ret5),
        ColorSequenceKeypoint.new(0.501, Color3_fromRGB_ret),
        ColorSequenceKeypoint.new(1, Color3_fromRGB_ret)
    });
    UIGradient2.Offset = Vector2.new(-0.5, 0);
    UIGradient2.Parent = v13.Title;
    v13.Hint.Position = UDim2.fromOffset(0, 392);
    v13.Word.Position = UDim2.fromOffset(300, 92);
    local Dial = Wrestle.Dial;
    Dial.Zone.Visible = false;
    Dial.Needle.Rotation = 0;
    Dial.Needle.ImageColor3 = Color3_fromRGB_ret8;
    Dial.Face.Image = "rbxassetid://83675205563438";
    Dial.Face.ImageColor3 = Color3_fromRGB_ret9;
    Dial.Face.ResampleMode = Enum.ResamplerMode.Pixelated;
    local Frame2 = Instance.new("Frame");
    Frame2.Name = "Great";
    Frame2.AnchorPoint = Vector2.new(0.5, 0.5);
    Frame2.Position = UDim2.fromScale(0.5, 0.5);
    Frame2.Size = UDim2.fromScale(1, 1);
    Frame2.BackgroundTransparency = 1;
    Frame2.ZIndex = Dial.Zone.ZIndex + 1;
    Frame2.Visible = false;
    Frame2.Parent = Dial;
    local Frame3 = Instance.new("Frame");
    Frame3.AnchorPoint = Vector2.new(0.5, 0);
    Frame3.Position = UDim2.new(0.5, 0, 0, 6);
    Frame3.Size = UDim2.fromOffset(4, 22);
    Frame3.BackgroundColor3 = Color3_fromRGB_ret;
    Frame3.BorderSizePixel = 0;
    Frame3.ZIndex = Frame2.ZIndex;
    Frame3.Parent = Frame2;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret7;
    UIStroke.Thickness = 1.5;
    UIStroke.Parent = Frame3;

    return {
        Gui = ScreenGui,
        Shade = Frame,
        Feat = v13,
        Fit = UIScale,
        Pop = v13:FindFirstChild("Pop"),
        Dial = Dial,
        Great = Frame2,
        Word = v13.Word,
        WordPop = v13.Word:FindFirstChild("Pop"),
        Hint = v13.Hint
    };
end;

local function banner(p15, p16, p17, p18) -- Line: 148
    -- upvalues: Font_new_ret (copy), Color3_fromRGB_ret7 (copy), TweenService (copy), TweenInfo_new_ret (copy), Debris (copy)
    local ScreenGui = Instance.new("ScreenGui");
    ScreenGui.Name = "WardenStruggleNote";
    ScreenGui.ResetOnSpawn = false;
    ScreenGui.IgnoreGuiInset = true;
    ScreenGui.DisplayOrder = 41;
    ScreenGui.Parent = p15:WaitForChild("PlayerGui");
    local TextLabel = Instance.new("TextLabel");
    TextLabel.AnchorPoint = Vector2.new(0.5, 0.5);
    TextLabel.Position = UDim2.fromScale(0.5, 0.32);
    TextLabel.Size = UDim2.fromOffset(800, 64);
    TextLabel.BackgroundTransparency = 1;
    TextLabel.FontFace = Font_new_ret;
    TextLabel.Text = p16;
    TextLabel.TextColor3 = p17;
    TextLabel.TextSize = 50;
    TextLabel.TextTransparency = 1;
    TextLabel.Parent = ScreenGui;
    local UIStroke = Instance.new("UIStroke");
    UIStroke.Color = Color3_fromRGB_ret7;
    UIStroke.Thickness = 3;
    UIStroke.Transparency = 1;
    UIStroke.Parent = TextLabel;
    local UIScale = Instance.new("UIScale");
    UIScale.Scale = math.clamp(workspace.CurrentCamera.ViewportSize.Y / 1080, 0.6, 1.4) * 0.85;
    UIScale.Parent = TextLabel;
    TweenService:Create(TextLabel, TweenInfo.new(0.25), {
        TextTransparency = 0
    }):Play();
    TweenService:Create(UIStroke, TweenInfo.new(0.25), {
        Transparency = 0
    }):Play();
    TweenService:Create(UIScale, TweenInfo_new_ret, {
        Scale = UIScale.Scale / 0.85
    }):Play();
    task.delay(p18, function() -- Line: 177
        -- upvalues: TweenService (ref), TextLabel (copy), UIStroke (copy)
        TweenService:Create(TextLabel, TweenInfo.new(0.6), {
            TextTransparency = 1
        }):Play();
        TweenService:Create(UIStroke, TweenInfo.new(0.6), {
            Transparency = 1
        }):Play();
    end);
    Debris:AddItem(ScreenGui, p18 + 0.8);
end;

function v1.Start() -- Line: 184
    -- upvalues: Players (copy), ReplicatedStorage (copy), TweenService (copy), TweenInfo_new_ret (copy), RunService (copy), Debris (copy), banner (copy), Color3_fromRGB_ret5 (copy), ContextActionService (copy), Color3_fromRGB_ret6 (copy), build (copy), TweenInfo_new_ret2 (copy), UserInputService (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), Color3_new_ret (copy), Color3_fromRGB_ret9 (copy)
    local LocalPlayer = Players.LocalPlayer;
    local u19 = nil;
    local u20 = false;
    local u21 = nil;
    local u22 = {};
    local u23 = nil;
    local u24 = false;
    local u25 = nil;
    local u26 = {};
    local u27 = false;
    local u28 = 0;
    local u29 = false;

    local function standUp(u30) -- Line: 198
        local u31 = u30:FindFirstChildOfClass("Humanoid");

        if not u31 then
            return;
        end;

        task.spawn(function() -- Line: 201
            -- upvalues: u31 (copy), u30 (copy)
            for i = 1, 15 do
                if not (u31.Parent and (not u30:GetAttribute("Carried") and u30:GetAttribute("Thrown") == nil)) then
                    return;
                end;

                local State = u31:GetState();

                if not (State == Enum.HumanoidStateType.Physics or (State == Enum.HumanoidStateType.PlatformStanding or State == Enum.HumanoidStateType.FallingDown) or State == Enum.HumanoidStateType.Ragdoll or u31.PlatformStand) then
                    return;
                end;

                u31.PlatformStand = false;
                u31:ChangeState(Enum.HumanoidStateType.GettingUp);
                task.wait(0.2);
                local _ = i;
            end;
        end);
    end;

    local function fraction(p32) -- Line: 214
        -- upvalues: u21 (ref)
        return u21 and (p32 - u21.Start) / u21.Period or 0;
    end;

    local function onPress(p33, p34) -- Line: 218
        -- upvalues: u21 (ref), u22 (copy), ReplicatedStorage (ref)
        if p34 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Sink;
        end;

        if u21 and not u22[u21.Id] then
            local ServerTimeNow = workspace:GetServerTimeNow();

            if u21.Start - 0.05 <= ServerTimeNow then
                u22[u21.Id] = true;
                local Remotes = ReplicatedStorage:FindFirstChild("Remotes");

                if Remotes then
                    Remotes = Remotes:FindFirstChild("PlayerRequest");
                end;

                if Remotes then
                    Remotes:FireServer("WardenStruggle", u21.Id, (math.max(0, u21 and (ServerTimeNow - u21.Start) / u21.Period or 0)));
                end;
            end;
        end;

        return Enum.ContextActionResult.Sink;
    end;

    local function word(p35, p36) -- Line: 236
        -- upvalues: u19 (ref), TweenService (ref), TweenInfo_new_ret (ref)
        if not u19 then
            return;
        end;

        u19.Word.Text = p35;
        u19.Word.TextColor3 = p36;
        u19.Word.TextTransparency = 0;
        local v37 = u19.Word:FindFirstChildOfClass("UIStroke");

        if v37 then
            v37.Transparency = 0;
            TweenService:Create(v37, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, 0.35), {
                Transparency = 1
            }):Play();
        end;

        if u19.WordPop then
            u19.WordPop.Scale = 0.6;
            TweenService:Create(u19.WordPop, TweenInfo_new_ret, {
                Scale = 1
            }):Play();
        end;

        TweenService:Create(u19.Word, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, 0.35), {
            TextTransparency = 1
        }):Play();
    end;

    local function knobPop() -- Line: 253
        -- upvalues: u19 (ref), TweenService (ref)
        local v38 = u19 and u19.Dial;

        if v38 then
            v38.Size = UDim2.fromOffset(240, 240);
            TweenService:Create(v38, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.fromOffset(222, 222)
            }):Play();
        end;
    end;

    RunService.RenderStepped:Connect(function(p39) -- Line: 261
        -- upvalues: LocalPlayer (copy), u29 (ref), u25 (ref), ReplicatedStorage (ref), Debris (ref), banner (ref), Color3_fromRGB_ret5 (ref), u20 (ref), ContextActionService (ref), onPress (copy), u24 (ref), Color3_fromRGB_ret6 (ref), u19 (ref), build (ref), u27 (ref), u28 (ref), u21 (ref), u23 (ref), u22 (copy), u26 (copy), TweenService (ref), TweenInfo_new_ret (ref), TweenInfo_new_ret2 (ref), UserInputService (ref), word (copy), knobPop (copy), Players (ref), Color3_fromRGB_ret (ref), Color3_fromRGB_ret2 (ref), Color3_fromRGB_ret4 (ref), Color3_fromRGB_ret3 (ref), Color3_new_ret (ref), Color3_fromRGB_ret9 (ref)
        local Character = LocalPlayer.Character;
        local v40;

        if Character == nil or Character:GetAttribute("Carried") ~= true then
            v40 = false;
        else
            v40 = Character:GetAttribute("StruggleProgress") ~= nil;
        end;

        local v41;

        if v40 then
            v41 = Character:GetAttribute("StruggleSealed") == true;
        else
            v41 = v40;
        end;

        local ServerTimeNow = workspace:GetServerTimeNow();
        local v42;

        if Character == nil then
            v42 = false;
        else
            v42 = Character:GetAttribute("Carried") == true;
        end;

        local u43 = u29 and (not v42 and (Character and (Character:GetAttribute("Thrown") == nil and Character:GetAttribute("Fallen") ~= true))) and Character:FindFirstChildOfClass("Humanoid");

        if u43 then
            task.spawn(function() -- Line: 201
                -- upvalues: u43 (copy), Character (copy)
                for i = 1, 15 do
                    if not (u43.Parent and (not Character:GetAttribute("Carried") and Character:GetAttribute("Thrown") == nil)) then
                        return;
                    end;

                    local State = u43:GetState();

                    if not (State == Enum.HumanoidStateType.Physics or (State == Enum.HumanoidStateType.PlatformStanding or State == Enum.HumanoidStateType.FallingDown) or State == Enum.HumanoidStateType.Ragdoll or u43.PlatformStand) then
                        return;
                    end;

                    u43.PlatformStand = false;
                    u43:ChangeState(Enum.HumanoidStateType.GettingUp);
                    task.wait(0.2);
                    local _ = i;
                end;
            end);
        end;

        u29 = v42;

        if Character then
            local Attribute = Character:GetAttribute("UnseenUntil");

            if type(Attribute) == "number" and (ServerTimeNow < Attribute and u25 ~= Attribute) then
                u25 = Attribute;
                local CovenWake = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("CovenWake");

                if CovenWake then
                    local v44 = CovenWake:Clone();
                    v44.Volume = 0.9;
                    v44.PlaybackSpeed = 1.2;
                    v44.Parent = workspace.CurrentCamera;
                    v44:Play();
                    Debris:AddItem(v44, 4);
                end;

                banner(LocalPlayer, "Torn Free  ·  Unseen for 3 seconds", Color3_fromRGB_ret5, 2.6);
            end;
        end;

        local v45;

        if v40 then
            v45 = not v41;
        else
            v45 = v40;
        end;

        if v45 and not u20 then
            u20 = true;
            ContextActionService:BindActionAtPriority("WardenStruggle", onPress, true, Enum.ContextActionPriority.High.Value + 20, Enum.KeyCode.Space, Enum.KeyCode.ButtonA, Enum.UserInputType.MouseButton1);
            ContextActionService:SetTitle("WardenStruggle", "Struggle");
            ContextActionService:SetPosition("WardenStruggle", UDim2.new(1, -170, 1, -150));
        elseif not v45 and u20 then
            u20 = false;
            ContextActionService:UnbindAction("WardenStruggle");
        end;

        if v41 and not u24 then
            u24 = true;
            banner(LocalPlayer, "Your fate is sealed", Color3_fromRGB_ret6, 2.4);
        elseif not v40 then
            u24 = false;
        end;

        if not u19 then
            if not v45 then
                return;
            end;

            u19 = build(LocalPlayer);

            if not u19 then
                return;
            end;
        end;

        if v45 ~= u27 then
            u27 = v45;

            if v45 then
                u19.Gui.Enabled = true;
                u28 = 0;
                u21 = nil;
                u23 = nil;
                table.clear(u22);
                table.clear(u26);

                if u19.Pop then
                    u19.Pop.Scale = 0.85;
                    TweenService:Create(u19.Pop, TweenInfo_new_ret, {
                        Scale = 1
                    }):Play();
                end;

                TweenService:Create(u19.Shade, TweenInfo.new(0.3), {
                    BackgroundTransparency = 0
                }):Play();
            else
                u21 = nil;
                TweenService:Create(u19.Shade, TweenInfo_new_ret2, {
                    BackgroundTransparency = 1
                }):Play();

                if u19.Pop then
                    local v46 = TweenService:Create(u19.Pop, TweenInfo_new_ret2, {
                        Scale = 0.85
                    });
                    v46.Completed:Connect(function() -- Line: 319
                        -- upvalues: u27 (ref), u19 (ref)
                        if not u27 then
                            u19.Gui.Enabled = false;
                        end;
                    end);
                    v46:Play();
                else
                    u19.Gui.Enabled = false;
                end;
            end;
        end;

        if not v45 then
            return;
        end;

        u19.Fit.Scale = math.clamp(workspace.CurrentCamera.ViewportSize.Y / 1080, 0.55, 1.4) * 0.62;
        local v47 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled;
        local v48 = UserInputService:GetLastInputType() == Enum.UserInputType.Gamepad1;
        u19.Hint.Text = v47 and "Tap when the needle hits red" or (v48 and "Press A when the needle hits red" or "Press Space when the needle hits red");
        local v49 = (Character:GetAttribute("StruggleProgress") or 0) / 100;
        u28 = u28 + (math.clamp(v49, 0, 1) - u28) * math.min(1, p39 * 10);
        local X = u19.Feat.Title.AbsoluteSize.X;
        local v50 = X > 0 and (1 - u19.Feat.Title.TextBounds.X / math.max(X, 1)) / 2 or 0;
        u19.Feat.Title.Fill.Offset = Vector2.new(v50 + u28 * (1 - 2 * v50) - 0.5, 0);
        local Attribute = Character:GetAttribute("StruggleId");

        if Attribute and (not u21 or u21.Id ~= Attribute) and not u22[Attribute] then
            local v51 = Character:GetAttribute("StruggleFrom") or 0.5;
            local v52 = Character:GetAttribute("StruggleTo") or 0.58;
            u21 = {
                Id = Attribute,
                Start = Character:GetAttribute("StruggleStart") or ServerTimeNow,
                Period = Character:GetAttribute("StrugglePeriod") or 1,
                Centre = (v51 + v52) / 2,
                Half = (v52 - v51) / 2
            };
            u19.Dial.Zone.Rotation = u21.Centre * 360;
            u19.Great.Rotation = u21.Centre * 360;

            if not u26[Attribute] then
                u26[Attribute] = true;
                local MarkTick = ReplicatedStorage.Storage.FX.Sounds:FindFirstChild("MarkTick");

                if MarkTick then
                    local v53 = MarkTick:Clone();
                    v53.Volume = 1.1;
                    v53.PlaybackSpeed = 1.4;
                    v53.Parent = workspace.CurrentCamera;
                    v53:Play();
                    Debris:AddItem(v53, 4);
                end;
            end;
        end;

        local Attribute2 = Character:GetAttribute("StruggleResult");

        if Attribute2 and Attribute2 ~= u23 then
            u23 = Attribute2;
            local string_match_ret, v54 = string.match(Attribute2, "^(%a+):(%d+)$");

            if string_match_ret == "Great" then
                word("Great", Color3_fromRGB_ret5);
                knobPop();
                local success, result = pcall(function() -- Line: 41
                    -- upvalues: Players (ref)
                    return require(Players.LocalPlayer.PlayerScripts:WaitForChild("Handlers"):WaitForChild("AmbienceHandler"));
                end);

                if success and (result and result.PlaySound) then
                    pcall(result.PlaySound, result, "SkillCheckHit", true);
                end;
            elseif string_match_ret == "Good" then
                word("Clean", Color3_fromRGB_ret);
                knobPop();
                local success, result = pcall(function() -- Line: 41
                    -- upvalues: Players (ref)
                    return require(Players.LocalPlayer.PlayerScripts:WaitForChild("Handlers"):WaitForChild("AmbienceHandler"));
                end);

                if success and (result and result.PlaySound) then
                    pcall(result.PlaySound, result, "SkillCheckHit", true);
                end;
            elseif string_match_ret == "Miss" then
                word(u22[tonumber(v54)] and "Missed" or "Too slow", Color3_fromRGB_ret2);
                local success, result = pcall(function() -- Line: 41
                    -- upvalues: Players (ref)
                    return require(Players.LocalPlayer.PlayerScripts:WaitForChild("Handlers"):WaitForChild("AmbienceHandler"));
                end);

                if success and (result and result.PlaySound) then
                    pcall(result.PlaySound, result, "SkillCheckMissed", true);
                end;
            end;

            if u21 and tostring(u21.Id) == v54 then
                u21 = nil;
            end;
        end;

        local Dial = u19.Dial;
        Dial.Zone.Visible = u21 ~= nil;
        u19.Great.Visible = u21 ~= nil;

        if u21 then
            local math_clamp_ret = math.clamp(u21 and ((ServerTimeNow - u21.Start) / u21.Period or 0) or 0, 0, 1.05);
            Dial.Needle.Rotation = math_clamp_ret * 360;
            local v55 = math.abs(math_clamp_ret - u21.Centre) <= u21.Half + 0.016666666666666666;
            Dial.Zone.ImageColor3 = v55 and Color3_fromRGB_ret4 or Color3_fromRGB_ret3;
            Dial.Face.ImageColor3 = ServerTimeNow < u21.Start and Color3_new_ret or Color3_fromRGB_ret9;
        end;
    end);
end;

return v1;