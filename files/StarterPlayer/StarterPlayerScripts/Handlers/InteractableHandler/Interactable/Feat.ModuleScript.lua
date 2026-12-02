-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local InputMode = require(game:GetService("ReplicatedStorage"):WaitForChild("InputMode"));
local UserInputService = game:GetService("UserInputService");
local ContextActionService = game:GetService("ContextActionService");
local RunService = game:GetService("RunService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local LocalPlayer = Players.LocalPlayer;
local GatherNode = require(script.Parent.GatherNode);
local Data = GatherNode.Data;
local AmbienceHandler = require(LocalPlayer.PlayerScripts:WaitForChild("Handlers"):WaitForChild("AmbienceHandler"));
local GameFolder = ReplicatedStorage:WaitForChild("GameFolder");
local u1 = setmetatable({}, GatherNode);
u1.__index = u1;
local u2 = {
    Enum.UserInputType.MouseButton1,
    Enum.KeyCode.Space,
    Enum.KeyCode.E,
    Enum.KeyCode.ButtonX,
    Enum.KeyCode.ButtonA,
    Enum.KeyCode.ButtonR2
};
local u3 = {
    [Enum.KeyCode.ButtonB] = true,
    [Enum.KeyCode.W] = true,
    [Enum.KeyCode.A] = true,
    [Enum.KeyCode.S] = true,
    [Enum.KeyCode.D] = true,
    [Enum.KeyCode.Up] = true,
    [Enum.KeyCode.Down] = true,
    [Enum.KeyCode.Left] = true,
    [Enum.KeyCode.Right] = true
};
local Color3_fromRGB_ret = Color3.fromRGB(239, 230, 210);
local Color3_fromRGB_ret2 = Color3.fromRGB(240, 178, 122);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 214, 120);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 236, 190);
Color3.fromRGB(150, 30, 34);
local Color3_fromRGB_ret5 = Color3.fromRGB(214, 70, 58);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 120, 96);
local Color3_fromRGB_ret7 = Color3.fromRGB(214, 204, 180);
local TweenInfo_new_ret = TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local u4 = {
    Lift = "The Cairn Stone",
    Wrestle = "Arm Wrestle",
    Run = "Run the Rim"
};
local u5 = {
    Lift = "Hold to heave, keep it in the band",
    Wrestle = "Click when the needle hits red"
};
local u6 = {
    Wrestle = "Press %s when the needle hits red"
};

local function feats() -- Line: 43
    -- upvalues: Data (copy), GameFolder (copy)
    local v7 = Data.Kinds[GameFolder:GetAttribute("GatherKind") or ""] or Data.Kinds.RedCairn;

    if v7 then
        v7 = v7.Feats;
    end;

    return v7;
end;

local function formatClock(p8) -- Line: 48
    local math_max_ret = math.max(0, p8);

    return string.format("%d:%02d", math.floor(math_max_ret / 60), (math.floor(math_max_ret % 60)));
end;

function u1.new(u9) -- Line: 53
    -- upvalues: GatherNode (copy), u1 (copy)
    local v10 = GatherNode.new(u9);
    local u11 = setmetatable(v10, u1);
    u11.Name = "Feat";
    u11.Kind = u9:GetAttribute("FeatKind") or "Lift";
    u11.StoneBase = {};
    local Stone = u9:FindFirstChild("Stone");

    if Stone then
        for _, descendant in Stone:GetDescendants() do
            if descendant:IsA("BasePart") then
                u11.StoneBase[descendant] = descendant.CFrame;
            end;
        end;
    end;

    u11.ShoulderBase = {};

    for _, v in { "FeatDone", "FeatBusy" } do
        u11.Connects["Attr" .. v] = u9:GetAttributeChangedSignal(v):Connect(function() -- Line: 68
            -- upvalues: u11 (copy), v (copy), u9 (copy)
            u11:RefreshPrompt();

            if v == "FeatBusy" and not u9:GetAttribute("FeatBusy") then
                u11:ResetPose();
            end;
        end);
    end;

    u11.Connects.Progress = u9:GetAttributeChangedSignal("FeatProgress"):Connect(function() -- Line: 75
        -- upvalues: u11 (copy)
        u11:ShowProgress();
    end);
    u11:RefreshPrompt();

    return u11;
end;

function u1.Info(p12) -- Line: 82
    -- upvalues: Data (copy), GameFolder (copy)
    local v13 = Data.Kinds[GameFolder:GetAttribute("GatherKind") or ""] or Data.Kinds.RedCairn;

    if v13 then
        v13 = v13.Feats;
    end;

    if v13 then
        v13 = v13[p12.Kind];
    end;

    return v13;
end;

function u1.CanPrompt(p14) -- Line: 87
    -- upvalues: GatherNode (copy)
    local v15 = GatherNode.CanPrompt(p14) and not p14.Model:GetAttribute("FeatDone") and not p14.Model:GetAttribute("FeatBusy");

    return v15;
end;

function u1.GetPromptText(p16) -- Line: 91
    local v17 = p16:Info();

    return v17 and v17.Prompt or "Try";
end;

function u1.Frame(p18) -- Line: 96
    local v19 = p18:GatherUI();
    local v20;

    if v19 then
        v20 = v19.Stage:FindFirstChild("Feat");
    else
        v20 = v19;
    end;

    return v20, v19;
end;

function u1.Report(u21, u22, u23) -- Line: 101
    task.spawn(function() -- Line: 102
        -- upvalues: u21 (copy), u22 (copy), u23 (copy)
        u21.InteractableHandler.InteractRequest:InvokeServer("Action", u21.Model, u22, u23);
    end);
end;

function u1.Word(u24, p25, p26) -- Line: 107
    -- upvalues: Color3_fromRGB_ret (copy), TweenService (copy), TweenInfo_new_ret (copy)
    local v27 = u24:Frame();

    if not v27 then
        return;
    end;

    local Word = v27.Word;
    u24.WordToken = (u24.WordToken or 0) + 1;
    local WordToken = u24.WordToken;
    Word.Text = p25;
    Word.TextColor3 = p26 or Color3_fromRGB_ret;
    Word.Visible = true;
    Word.TextTransparency = 0;
    Word.UIStroke.Transparency = 0;
    Word.Pop.Scale = 0.6;
    TweenService:Create(Word.Pop, TweenInfo_new_ret, {
        Scale = 1
    }):Play();
    task.delay(0.7, function() -- Line: 120
        -- upvalues: u24 (copy), WordToken (copy), TweenService (ref), Word (copy)
        if u24.WordToken ~= WordToken then
            return;
        end;

        TweenService:Create(Word, TweenInfo.new(0.35), {
            TextTransparency = 1
        }):Play();
        TweenService:Create(Word.UIStroke, TweenInfo.new(0.35), {
            Transparency = 1
        }):Play();
    end);
end;

function u1.Shake(p28, u29, u30, u31) -- Line: 127
    task.spawn(function() -- Line: 128
        -- upvalues: u29 (copy), u30 (copy), u31 (copy)
        for i = 1, 6 do
            local v32 = 1 - i / 7;
            u29.Position = u30 + UDim2.fromOffset(math.random(-u31, u31) * v32, math.random(-2, 2) * v32);
            task.wait(0.04);
            local _ = i;
        end;

        u29.Position = u30;
    end);
end;

function u1.Interact(u33) -- Line: 138
    -- upvalues: u4 (copy), InputMode (copy), u6 (copy), u5 (copy), TweenService (copy), TweenInfo_new_ret (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret2 (copy), AmbienceHandler (copy), ContextActionService (copy), u2 (copy), UserInputService (copy), u3 (copy), RunService (copy)
    if u33.Kind == "Run" then
        return;
    end;

    local u34 = u33:Frame();
    local u35 = u33:Info();

    if not (u34 and u35) then
        u33:Report("Stop");

        return;
    end;

    u33:Client():LockControls(true);
    u33:SetBusy(true);
    local u36 = {
        LastReport = 0,
        Held = false,
        Over = false,
        Kind = u33.Kind,
        Info = u35,
        Started = os.clock()
    };
    u33.Game = u36;
    u34.Title.Text = u4[u33.Kind];
    u34.Stop.Label.Text = InputMode.IsGamepad() and `Stop ({InputMode.ButtonName(Enum.KeyCode.ButtonB)})` or "Stop";
    u34.Hint.Text = InputMode.IsGamepad() and u6[u33.Kind] and string.format(u6[u33.Kind], InputMode.ButtonName(Enum.KeyCode.ButtonA)) or (u5[u33.Kind] or "");
    u34.Hint.Visible = true;
    u34.Word.Visible = false;
    u34.Lift.Visible = u33.Kind == "Lift";
    u34.Wrestle.Visible = u33.Kind == "Wrestle";
    u34.Visible = true;
    u34.Pop.Scale = 0.85;
    TweenService:Create(u34.Pop, TweenInfo_new_ret, {
        Scale = 1
    }):Play();

    if u33.Kind == "Lift" then
        u36.Needle = 0.08;
        u36.Velocity = 0;
        u36.Band = 0.55;
        u36.BandDir = 1;
        u36.BandSpeed = (u35.BandSpeed[1] + u35.BandSpeed[2]) / 2;
        u36.Turn = os.clock() + 1;
        u36.Grip = 0;
        u34.Lift.Gauge.Well.Band.Size = UDim2.new(1, 0, u35.Band, 0);
    else
        u36.Tug = 0.5;
        u36.LastTap = 0;
        u36.LastWarn = 0;
        u36.Needle = 0;
        u36.SpinMult = 1;
        u36.Dir = 1;
        u36.ZoneAt = nil;
        u36.TrackHome = u34.Wrestle.Track.Position;
        local Dial = u34.Wrestle.Dial;
        Dial.Needle.Rotation = 0;
        Dial.Zone.Visible = false;
        Dial.Face.ImageColor3 = Color3_fromRGB_ret7;
    end;

    local function press(p37) -- Line: 183
        -- upvalues: u36 (copy), u33 (copy), u35 (copy), Color3_fromRGB_ret2 (ref), AmbienceHandler (ref), u34 (copy), TweenService (ref)
        if u36.Over then
            return;
        end;

        u36.Held = p37;

        if u33.Kind == "Lift" or not p37 then
            return;
        end;

        local os_clock_ret = os.clock();
        u36.LastTap = os_clock_ret;

        if not u36.ZoneAt or math.abs(u36.ZoneAt) > u35.Zone / 2 + u35.Slack then
            u36.Tug = math.max(0, u36.Tug - u35.OffBeat);

            if os_clock_ret - u36.LastWarn > 0.6 then
                u36.LastWarn = os_clock_ret;
                u33:Word("Missed", Color3_fromRGB_ret2);
            end;

            AmbienceHandler:PlaySound("SkillCheckMissed", true);

            return;
        end;

        u36.Tug = math.min(1, u36.Tug + u35.Hit);
        u36.SpinMult = math.min(u35.SpinMax, u36.SpinMult * (1 + u35.SpinUp));
        u36.Dir = -u36.Dir;
        u36.ZoneAt = nil;
        local Knob = u34.Wrestle.Track.Knob;
        Knob.Size = UDim2.fromOffset(64, 64);
        TweenService:Create(Knob, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(54, 54)
        }):Play();
        AmbienceHandler:PlaySound("SkillCheckHit", true);

        if u36.Tug >= 1 then
            local Track = u34.Wrestle.Track;
            Track.Ours.Size = UDim2.new(1, -82, 1, -32);
            Track.Theirs.Size = UDim2.new(0, 0, 1, -32);
            Knob.Position = UDim2.new(1, -42, 0.5, 0);
            u33:End(true);
        end;
    end;

    ContextActionService:BindActionAtPriority("CairnFeat", function() -- Line: 215
        return Enum.ContextActionResult.Sink;
    end, false, Enum.ContextActionPriority.High.Value + 50, table.unpack(u2));
    local u38 = {};

    for _, v in u2 do
        u38[v] = true;
    end;

    local function isHold(p39) -- Line: 222
        -- upvalues: u38 (copy)
        return u38[p39.UserInputType] or u38[p39.KeyCode] or p39.UserInputType == Enum.UserInputType.Touch;
    end;

    u33.Connects.HitDown = UserInputService.InputBegan:Connect(function(p40) -- Line: 225
        -- upvalues: UserInputService (ref), u38 (copy), press (copy)
        if UserInputService:GetFocusedTextBox() or not (u38[p40.UserInputType] or u38[p40.KeyCode]) and p40.UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        press(true);
    end);
    u33.Connects.HitUp = UserInputService.InputEnded:Connect(function(p41) -- Line: 229
        -- upvalues: u38 (copy), press (copy)
        if u38[p41.UserInputType] or u38[p41.KeyCode] or p41.UserInputType == Enum.UserInputType.Touch then
            press(false);
        end;
    end);
    u33.Connects.StopButton = u34.Stop.Activated:Connect(function() -- Line: 234
        -- upvalues: u33 (copy)
        u33:GiveUp();
    end);
    u33.Connects.StopKeys = UserInputService.InputBegan:Connect(function(p42, p43) -- Line: 237
        -- upvalues: u3 (ref), u33 (copy)
        if p43 then
            return;
        end;

        if u3[p42.KeyCode] then
            u33:GiveUp();
        end;
    end);
    u33.Connects.Step = RunService.RenderStepped:Connect(function(p44) -- Line: 243
        -- upvalues: u33 (copy)
        u33:Step((math.min(p44, 0.05)));
    end);
end;

function u1.GiveUp(p45) -- Line: 248
    local Game = p45.Game;

    if not Game or Game.Over then
        return;
    end;

    Game.Over = true;
    p45:Report("Stop");
end;

function u1.Step(p46, p47) -- Line: 255
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret5 (copy)
    local Game = p46.Game;

    if not Game or Game.Over then
        return;
    end;

    local v48 = p46:Frame();

    if not v48 then
        return;
    end;

    local Info = Game.Info;
    local os_clock_ret = os.clock();
    local v49;

    if Game.Kind == "Lift" then
        Game.Velocity = math.clamp(Game.Velocity + (Game.Held and Info.Rise or -Info.Fall) * p47, -Info.MaxSpeed, Info.MaxSpeed);
        Game.Needle = Game.Needle + Game.Velocity * p47;

        if Game.Needle <= 0 then
            Game.Needle = 0;
            Game.Velocity = math.max(Game.Velocity, 0);
        elseif Game.Needle >= 1 then
            Game.Needle = 1;
            Game.Velocity = math.min(Game.Velocity, 0);
        end;

        local v50 = Info.Band / 2;

        if Game.Turn <= os_clock_ret then
            local v51 = Info.TurnEvery or { 0.7, 1.5 };
            Game.Turn = os_clock_ret + v51[1] + math.random() * (v51[2] - v51[1]);
            Game.BandDir = math.random() < 0.5 and -1 or 1;
            Game.BandSpeed = Info.BandSpeed[1] + math.random() * (Info.BandSpeed[2] - Info.BandSpeed[1]);
        end;

        Game.Band = Game.Band + Game.BandDir * Game.BandSpeed * p47;

        if Game.Band < v50 + 0.04 then
            Game.Band = v50 + 0.04;
            Game.BandDir = 1;
        elseif Game.Band > 1 - v50 - 0.02 then
            Game.Band = 1 - v50 - 0.02;
            Game.BandDir = -1;
        end;

        local v52 = math.abs(Game.Needle - Game.Band) <= v50;
        Game.Grip = math.clamp(Game.Grip + (v52 and Info.Fill or -Info.Drain) * p47, 0, 1);
        local Well = v48.Lift.Gauge.Well;
        Well.Band.Position = UDim2.new(0, 0, 1 - Game.Band, 0);
        Well.Band.BackgroundColor3 = v52 and Color3_fromRGB_ret3 or Color3_fromRGB_ret2;
        Well.Band.BackgroundTransparency = v52 and 0.35 or 0.55;
        Well.Needle.Position = UDim2.new(0.5, 0, 1 - Game.Needle, 0);
        Well.Needle.BackgroundColor3 = v52 and Color3_fromRGB_ret4 or Color3_fromRGB_ret;
        v48.Lift.Grip.Fill.Size = UDim2.new(1, -12, Game.Grip, -46 * Game.Grip);
        v49 = Game.Grip;

        if Game.Grip >= 1 then
            p46:End(true);

            return;
        end;
    else
        Game.Tug = math.clamp(Game.Tug - Info.Pull * p47, 0, 1);
        local Track = v48.Wrestle.Track;
        Track.Ours.Size = UDim2.new(Game.Tug, -82 * Game.Tug, 1, -32);
        Track.Theirs.Size = UDim2.new(1 - Game.Tug, -82 * (1 - Game.Tug), 1, -32);
        Track.Knob.Position = UDim2.new(Game.Tug, 40 - 82 * Game.Tug, 0.5, 0);
        local v53 = Info.Spin * Game.SpinMult;
        Game.Needle = (Game.Needle + Game.Dir * v53 * p47) % 360;
        local v54 = Info.Zone / 2 + Info.Slack;

        if Game.ZoneAt then
            Game.ZoneAt = Game.ZoneAt - v53 * p47;

            if Game.ZoneAt < -v54 then
                Game.ZoneAt = nil;
                Game.Tug = math.max(0, Game.Tug - Info.Miss);

                if os_clock_ret - Game.LastWarn > 0.6 then
                    Game.LastWarn = os_clock_ret;
                    p46:Word("Too slow", Color3_fromRGB_ret2);
                end;
            end;
        else
            Game.ZoneAt = Info.Ahead[1] + math.random() * (Info.Ahead[2] - Info.Ahead[1]);
            Game.ZoneAngle = (Game.Needle + Game.Dir * Game.ZoneAt) % 360;
        end;

        local Dial = v48.Wrestle.Dial;
        Dial.Needle.Rotation = Game.Needle;
        Dial.Zone.Visible = Game.ZoneAt ~= nil;

        if Game.ZoneAt then
            Dial.Zone.Rotation = Game.ZoneAngle;
            Dial.Zone.ImageColor3 = math.abs(Game.ZoneAt) <= v54 and Color3_fromRGB_ret6 or Color3_fromRGB_ret5;
        end;

        v49 = Game.Tug;

        if Game.Tug >= 1 then
            p46:End(true);

            return;
        end;

        if Game.Tug <= 0 then
            p46:End(false);

            return;
        end;
    end;

    if os_clock_ret - Game.Started > Info.Time then
        p46:End(false);

        return;
    end;

    if os_clock_ret - Game.LastReport >= 0.1 then
        Game.LastReport = os_clock_ret;
        p46:Report("Progress", v49);
    end;
end;

function u1.End(p55, p56) -- Line: 352
    local Game = p55.Game;

    if not Game or Game.Over then
        return;
    end;

    Game.Over = true;
    p55:Report("Result", p56 and "Won" or "Lost");
end;

function u1.Close(u57) -- Line: 359
    -- upvalues: ContextActionService (copy), TweenService (copy), TweenInfo_new_ret2 (copy)
    local Game = u57.Game;
    u57.Game = nil;

    for _, v in { "HitDown", "HitUp", "StopButton", "StopKeys", "Step" } do
        u57:ClearConnect(v);
    end;

    ContextActionService:UnbindAction("CairnFeat");
    local u58 = u57:Frame();
    local v59 = u58 and u58.Wrestle:FindFirstChild("Dial") and u58.Wrestle.Dial.Zone;

    if v59 then
        v59.Visible = false;
    end;

    if u58 and Game then
        local v60 = TweenService:Create(u58.Pop, TweenInfo_new_ret2, {
            Scale = 0.85
        });
        v60.Completed:Connect(function() -- Line: 373
            -- upvalues: u57 (copy), u58 (copy)
            if not u57.Game then
                u58.Visible = false;
            end;
        end);
        v60:Play();
    end;

    if Game then
        u57:Client():LockControls(false);
    end;

    u57:SetBusy(false);
end;

function u1.FeatResult(u61, p62, p63) -- Line: 386
    -- upvalues: LocalPlayer (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret5 (copy), AmbienceHandler (copy)
    if u61.Kind == "Lift" then
        u61:DropStone(p63);
    end;

    if p62 ~= LocalPlayer then
        return;
    end;

    if u61.Kind == "Run" then
        u61:StopRun();
    end;

    local v64 = u61:Frame();

    if u61.Game and v64 then
        u61:Word(p63 and (u61.Kind == "Lift" and "Lifted" or "Pinned") or "Beaten", p63 and Color3_fromRGB_ret3 or Color3_fromRGB_ret5);
        task.delay(0.6, function() -- Line: 397
            -- upvalues: u61 (copy)
            u61:Close();
        end);
    else
        u61:Close();
    end;

    if p63 then
        AmbienceHandler:PlaySound("SkillCheckHit", true);
    end;
end;

function u1.ShowProgress(p65) -- Line: 408
    -- upvalues: TweenService (copy)
    local Attribute = p65.Model:GetAttribute("FeatProgress");

    if p65.Kind ~= "Lift" then
        if p65.Kind == "Wrestle" then
            p65:Pose(Attribute);

            return;
        end;

        if p65.Kind == "Run" and p65.RunFrame then
            p65.RunFrame.Lap.Fill.Size = UDim2.new(Attribute or 0, (Attribute or 0) > 0 and -8 * (Attribute or 0) or 0, 1, -8);
        end;

        return;
    end;

    if not Attribute then
        return;
    end;

    local v66 = 2.8 * Attribute;

    for i, v in p65.StoneBase do
        if i.Parent then
            TweenService:Create(i, TweenInfo.new(0.14, Enum.EasingStyle.Quad), {
                CFrame = v + Vector3.new(0, v66, 0)
            }):Play();
        end;
    end;
end;

function u1.DropStone(p67, u68) -- Line: 425
    -- upvalues: TweenService (copy), GatherNode (copy)
    local v69 = u68 and 3.4 or 0;

    for i, v in p67.StoneBase do
        if i.Parent then
            local v70 = TweenService:Create(i, TweenInfo.new(u68 and 0.25 or 0.05, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                CFrame = v + Vector3.new(0, v69, 0)
            });
            v70:Play();
            v70.Completed:Connect(function() -- Line: 431
                -- upvalues: u68 (copy), i (copy), TweenService (ref), v (copy)
                task.delay(u68 and 0.35 or 0, function() -- Line: 432
                    -- upvalues: i (ref), TweenService (ref), v (ref)
                    if i.Parent then
                        TweenService:Create(i, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                            CFrame = v
                        }):Play();
                    end;
                end);
            end);
        end;
    end;

    local u71 = p67.InteractionPart and p67.InteractionPart.Position;

    if u71 then
        task.delay(u68 and 0.82 or 0.22, function() -- Line: 442
            -- upvalues: GatherNode (ref), u71 (copy), u68 (copy)
            GatherNode.Emit("Combat.DodgeDust", u71 - Vector3.new(0, 2, 0), u68 and 2 or 1.2);
            GatherNode.Sound("Sounds.BluntThud", u71, u68 and 1 or 0.7, 0.8);
        end);
    end;
end;

function u1.Wrestlers(p72) -- Line: 449
    -- upvalues: Players (copy)
    local v73 = {};
    local WrestleThane = p72.Model:FindFirstChild("WrestleThane");

    if WrestleThane then
        table.insert(v73, {
            Sign = -1,
            Model = WrestleThane
        });
    end;

    local Attribute = p72.Model:GetAttribute("FeatBusy");

    if Attribute then
        Attribute = Players:GetPlayerByUserId(Attribute);
    end;

    if Attribute and Attribute.Character then
        table.insert(v73, {
            Sign = 1,
            Model = Attribute.Character
        });
    end;

    return v73;
end;

function u1.Pose(p74, p75) -- Line: 463
    if not p75 then
        p74:ResetPose();

        return;
    end;

    local v76 = (p75 - 0.5) * 2;

    for _, v in p74:Wrestlers() do
        local Torso = v.Model:FindFirstChild("Torso");

        if Torso then
            Torso = Torso:FindFirstChild("Right Shoulder");
        end;

        if Torso then
            if not p74.ShoulderBase[Torso] then
                p74.ShoulderBase[Torso] = Torso.C0;
            end;

            local v77 = 0.6632251157578453 * v76 * v.Sign;
            Torso.C0 = p74.ShoulderBase[Torso] * CFrame.Angles(0, 0, 1.0821041362364843) * CFrame.Angles(v77, 0, 0);
        end;
    end;
end;

function u1.ResetPose(p78) -- Line: 483
    for i, v in p78.ShoulderBase do
        if i.Parent then
            i.C0 = v;
        end;
    end;

    table.clear(p78.ShoulderBase);
end;

function u1.RunStarted(p79, u80) -- Line: 492
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), RunService (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret (copy), AmbienceHandler (copy)
    local u81 = p79:GatherUI();

    if u81 then
        u81 = u81.Stage:FindFirstChild("RimRun");
    end;

    if not u81 then
        return;
    end;

    p79.RunFrame = u81;
    u81.Visible = true;
    u81.Lap.Fill.Size = UDim2.new(0, 0, 1, -8);
    u81.Pop.Scale = 0.85;
    TweenService:Create(u81.Pop, TweenInfo_new_ret, {
        Scale = 1
    }):Play();
    p79:ClearConnect("RunClock");
    local u82 = false;
    p79.Connects.RunClock = RunService.RenderStepped:Connect(function() -- Line: 503
        -- upvalues: u80 (copy), u81 (copy), Color3_fromRGB_ret5 (ref), Color3_fromRGB_ret (ref), u82 (ref), AmbienceHandler (ref)
        local v83 = u80 - workspace:GetServerTimeNow();
        local Clock = u81.Clock;
        local math_ceil_ret = math.ceil(v83);
        local math_max_ret = math.max(0, math_ceil_ret);
        Clock.Text = string.format("%d:%02d", math.floor(math_max_ret / 60), (math.floor(math_max_ret % 60)));
        u81.Clock.TextColor3 = v83 <= 8 and Color3_fromRGB_ret5 or Color3_fromRGB_ret;

        if v83 <= 8 and not u82 then
            u82 = true;
            AmbienceHandler:PlaySound("SkillCheckMissed", true);
        end;
    end);
end;

function u1.StopRun(u84) -- Line: 514
    -- upvalues: TweenService (copy), TweenInfo_new_ret2 (copy)
    u84:ClearConnect("RunClock");
    local RunFrame = u84.RunFrame;
    u84.RunFrame = nil;

    if RunFrame then
        local v85 = TweenService:Create(RunFrame.Pop, TweenInfo_new_ret2, {
            Scale = 0.85
        });
        v85.Completed:Connect(function() -- Line: 520
            -- upvalues: u84 (copy), RunFrame (copy)
            if not u84.RunFrame then
                RunFrame.Visible = false;
            end;
        end);
        v85:Play();
    end;
end;

function u1.Destroy(p86) -- Line: 529
    -- upvalues: GatherNode (copy)
    if p86.Game then
        p86:Close();
    end;

    p86:StopRun();
    p86:ResetPose();
    GatherNode.Destroy(p86);
end;

return u1;