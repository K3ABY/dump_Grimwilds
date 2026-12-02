-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local ContextActionService = game:GetService("ContextActionService");
local CollectionService = game:GetService("CollectionService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local Debris = game:GetService("Debris");
local u1 = {};
u1.__index = u1;
local Color3_fromRGB_ret = Color3.fromRGB(201, 192, 168);
local Color3_fromRGB_ret2 = Color3.fromRGB(196, 222, 240);
local Color3_fromRGB_ret3 = Color3.fromRGB(236, 246, 255);
local Color3_fromRGB_ret4 = Color3.fromRGB(120, 150, 176);
local Color3_fromRGB_ret5 = Color3.fromRGB(196, 210, 224);
local Color3_fromRGB_ret6 = Color3.fromRGB(226, 178, 112);
local TweenInfo_new_ret = TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local u2 = {
    Missed = "He saw it coming",
    TooSlow = "Too slow",
    Early = "Too early",
    Late = "Too late",
    Same = "He knew that one"
};

local function sound(p3, p4, p5) -- Line: 34
    -- upvalues: ReplicatedStorage (copy), Debris (copy)
    local Storage = ReplicatedStorage:FindFirstChild("Storage");

    if Storage then
        Storage = Storage.FX.Sounds:FindFirstChild(p3);
    end;

    if not Storage then
        return;
    end;

    local v6 = Storage:Clone();
    v6.Volume = p4 or v6.Volume;
    v6.PlaybackSpeed = p5 or 1;
    v6.Parent = workspace.CurrentCamera;
    v6:Play();
    Debris:AddItem(v6, 4);
end;

local function remote() -- Line: 46
    -- upvalues: ReplicatedStorage (copy)
    local Remotes = ReplicatedStorage:FindFirstChild("Remotes");

    if Remotes then
        Remotes = Remotes:FindFirstChild("PlayerRequest");
    end;

    return Remotes;
end;

local function headOf(p7) -- Line: 51
    if p7 then
        p7 = p7:FindFirstChild("Head") or p7.PrimaryPart;
    end;

    return p7;
end;

function u1.new(p8) -- Line: 55
    -- upvalues: u1 (copy), Players (copy), RunService (copy)
    local u9 = setmetatable({}, u1);
    u9.Ui = p8;
    u9.Player = Players.LocalPlayer;
    u9.State = nil;
    u9.Marks = {};
    u9.Built = nil;
    RunService.Heartbeat:Connect(function() -- Line: 62
        -- upvalues: u9 (copy)
        u9:StepFeint();
        u9:StepMarks();
    end);

    return u9;
end;

function u1.Build(p10) -- Line: 69
    if p10.Built and p10.Built.Gui.Parent then
        return p10.Built;
    end;

    local FeintUI = script:FindFirstChild("FeintUI");

    if not FeintUI then
        return nil;
    end;

    local v11 = FeintUI:Clone();
    v11.Enabled = false;
    v11.Parent = p10.Player:WaitForChild("PlayerGui");
    local Stage = v11.Stage;
    local Dial = Stage.Dial;
    p10.Built = {
        Gui = v11,
        Stage = Stage,
        Fit = Stage.Fit,
        Dial = Dial,
        Pop = Dial.Pop,
        Zone = Dial.Zone,
        Needle = Dial.Needle,
        Eye = Dial.Eye,
        Ring = Dial.Ring,
        Title = Stage.Title,
        Hint = Stage.Hint,
        Word = Stage.Word,
        WordPop = Stage.Word.Pop
    };

    return p10.Built;
end;

function u1.Show(u12, p13) -- Line: 82
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), TweenInfo_new_ret3 (copy)
    local u14 = u12:Build();

    if not u14 then
        return;
    end;

    if not p13 then
        task.delay(0.9, function() -- Line: 90
            -- upvalues: u12 (copy), TweenService (ref), u14 (copy), TweenInfo_new_ret3 (ref)
            if not u12.State then
                local v15 = TweenService:Create(u14.Pop, TweenInfo_new_ret3, {
                    Scale = 0.85
                });
                v15.Completed:Connect(function() -- Line: 93
                    -- upvalues: u12 (ref), u14 (ref)
                    if not u12.State then
                        u14.Gui.Enabled = false;
                    end;
                end);
                v15:Play();
            end;
        end);

        return;
    end;

    u14.Gui.Enabled = true;
    u14.Pop.Scale = 0.85;
    TweenService:Create(u14.Pop, TweenInfo_new_ret, {
        Scale = 1
    }):Play();
end;

function u1.Word(p16, p17, p18) -- Line: 104
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy)
    local Built = p16.Built;

    if not Built then
        return;
    end;

    Built.Word.Text = p17;
    Built.Word.TextColor3 = p18;
    Built.Word.TextTransparency = 0;
    local v19 = Built.Word:FindFirstChildOfClass("UIStroke");

    if v19 then
        v19.Transparency = 0;
        TweenService:Create(v19, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, 0.5), {
            Transparency = 1
        }):Play();
    end;

    Built.WordPop.Scale = 0.6;
    TweenService:Create(Built.WordPop, TweenInfo_new_ret, {
        Scale = 1
    }):Play();
    TweenService:Create(Built.Word, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In, 0, false, 0.5), {
        TextTransparency = 1
    }):Play();
end;

function u1.Bind(u20, p21) -- Line: 120
    -- upvalues: ContextActionService (copy)
    if not p21 or u20.Bound then
        if not p21 and u20.Bound then
            u20.Bound = false;
            ContextActionService:UnbindAction("ForesightFeint");
        end;

        return;
    end;

    u20.Bound = true;
    ContextActionService:BindActionAtPriority("ForesightFeint", function(p22, p23) -- Line: 123
        -- upvalues: u20 (copy)
        if p23 == Enum.UserInputState.Begin then
            u20:Press();
        end;

        return Enum.ContextActionResult.Sink;
    end, true, Enum.ContextActionPriority.High.Value + 30, Enum.KeyCode.Space, Enum.KeyCode.ButtonA, Enum.UserInputType.MouseButton1);
    ContextActionService:SetTitle("ForesightFeint", "Read");
    ContextActionService:SetPosition("ForesightFeint", UDim2.new(1, -170, 1, -150));
end;

function u1.Press(p24) -- Line: 137
    -- upvalues: ReplicatedStorage (copy)
    local State = p24.State;

    if not (State and (State.Stage == "Dial" and not State.Pressed)) then
        return;
    end;

    local ServerTimeNow = workspace:GetServerTimeNow();

    if ServerTimeNow < State.Start - 0.05 then
        return;
    end;

    State.Pressed = true;
    local Remotes = ReplicatedStorage:FindFirstChild("Remotes");

    if Remotes then
        Remotes = Remotes:FindFirstChild("PlayerRequest");
    end;

    if Remotes then
        Remotes:FireServer("FeintPress", State.Id, (math.max(0, (ServerTimeNow - State.Start) / State.Period)));
    end;
end;

function u1.Grab(p25, p26) -- Line: 149
    -- upvalues: ReplicatedStorage (copy)
    local State = p25.State;

    if not State then
        return false;
    end;

    if State.Stage == "Eye" and not State.Sent then
        State.Sent = true;
        local Remotes = ReplicatedStorage:FindFirstChild("Remotes");

        if Remotes then
            Remotes = Remotes:FindFirstChild("PlayerRequest");
        end;

        if Remotes then
            Remotes:FireServer("FeintSwitch", State.Id, p26, workspace:GetServerTimeNow());
        end;
    end;

    return true;
end;

function u1.Update(p27, p28) -- Line: 162
    -- upvalues: Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret (copy), sound (copy), Color3_fromRGB_ret3 (copy), u2 (copy), Color3_fromRGB_ret6 (copy)
    if type(p28) ~= "table" then
        return;
    end;

    local v29 = p27:Build();

    if not v29 then
        return;
    end;

    if p28.Stage ~= "Dial" then
        if not p27.State or p27.State.Id ~= p28.Id then
            return;
        end;

        if p28.Stage ~= "Eye" then
            if p28.Stage ~= "Refused" then
                if p28.Stage == "Outwit" or p28.Stage == "Fail" then
                    local v30 = p28.Stage == "Outwit";
                    p27:Bind(false);
                    p27.State = nil;

                    if v30 then
                        p27:Word("Outwitted!", Color3_fromRGB_ret3);
                        sound("MarkTick", 1.3, 2.2);
                    else
                        p27:Word(u2[p28.Reason] or "He saw it coming", Color3_fromRGB_ret6);
                        sound("MarkTick", 1, 0.6);
                    end;

                    v29.Title.Text = v30 and "Outwitted" or "Foreseen";
                    v29.Title.TextColor3 = v30 and Color3_fromRGB_ret3 or Color3_fromRGB_ret6;
                    v29.Ring.ImageColor3 = Color3_fromRGB_ret5;
                    p27:Show(false);
                end;

                return;
            end;

            sound("MarkTick", 0.8, 0.8);
            p27.State.Sent = false;

            return;
        end;

        local State = p27.State;
        State.Stage = "Eye";
        State.SnapAt = p28.SnapAt;
        State.Window = p28.Window;
        State.EyeFrom = workspace:GetServerTimeNow();
        p27:Bind(false);
        p27:Word("Read him", Color3_fromRGB_ret2);
        v29.Zone.Visible = false;
        v29.Needle.Visible = false;
        v29.Eye.Visible = true;
        v29.Title.Text = "Wait for it";
        v29.Title.TextColor3 = Color3_fromRGB_ret;

        return;
    end;

    p27.State = {
        Stage = "Dial",
        Id = p28.Id,
        Start = p28.Start,
        Period = p28.Period,
        Centre = (p28.From + p28.To) / 2,
        Half = (p28.To - p28.From) / 2,
        Original = p28.Original
    };
    v29.Zone.Visible = true;
    v29.Needle.Visible = true;
    v29.Zone.Rotation = p27.State.Centre * 360;
    v29.Zone.ImageColor3 = Color3_fromRGB_ret4;
    v29.Needle.Rotation = 0;
    v29.Eye.Visible = false;
    v29.Eye.Size = UDim2.fromScale(0.42, 0.42);
    v29.Eye.ImageColor3 = Color3_fromRGB_ret2;
    v29.Ring.ImageColor3 = Color3_fromRGB_ret5;
    v29.Title.Text = "He Reads You";
    v29.Title.TextColor3 = Color3_fromRGB_ret;
    p27:Bind(true);
    p27:Show(true);
    sound("MarkTick", 1.1, 1.6);
end;

function u1.StepFeint(p31) -- Line: 218
    -- upvalues: UserInputService (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), sound (copy), TweenService (copy), TweenInfo_new_ret2 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret5 (copy)
    local State = p31.State;
    local Built = p31.Built;

    if not (State and Built) then
        return;
    end;

    Built.Fit.Scale = math.clamp(workspace.CurrentCamera.ViewportSize.Y / 1080, 0.55, 1.4);
    local ServerTimeNow = workspace:GetServerTimeNow();
    local v32 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled;
    local v33 = UserInputService:GetLastInputType() == Enum.UserInputType.Gamepad1;

    if State.Stage ~= "Dial" then
        if State.Stage == "Eye" then
            local v34 = State.SnapAt or ServerTimeNow;
            local v35 = State.EyeFrom or ServerTimeNow;
            local math_max_ret = math.max(0.05, v34 - v35);

            if ServerTimeNow < v34 then
                Built.Hint.Text = "Switch skills when his eye shuts";
                local math_clamp_ret = math.clamp((ServerTimeNow - v35) / math_max_ret, 0, 1);
                Built.Eye.Size = UDim2.fromScale(0.42, (1 - math_clamp_ret * 0.55 * math_clamp_ret) * 0.42);

                return;
            end;

            local v36 = ServerTimeNow <= v34 + (State.Window or 0.45);

            if not State.Snapped then
                State.Snapped = true;
                sound("MarkTick", 1.4, 2.6);
                Built.Eye.Size = UDim2.fromScale(0.42, 0.0336);
                Built.Eye.ImageColor3 = Color3_fromRGB_ret3;
                Built.Ring.ImageColor3 = Color3_fromRGB_ret3;
                Built.Pop.Scale = 1.12;
                TweenService:Create(Built.Pop, TweenInfo_new_ret2, {
                    Scale = 1
                }):Play();
            end;

            Built.Title.Text = v36 and "NOW" or "Foreseen";
            Built.Title.TextColor3 = v36 and Color3_fromRGB_ret3 or Color3_fromRGB_ret6;
            Built.Hint.Text = v36 and "Pick a different skill" or "Too late";

            if not v36 then
                Built.Ring.ImageColor3 = Color3_fromRGB_ret5;
            end;
        end;

        return;
    end;

    Built.Hint.Text = v32 and "Tap in the frost" or (v33 and "Press A in the frost" or "Press Space in the frost");
    local math_clamp_ret = math.clamp((ServerTimeNow - State.Start) / State.Period, 0, 1.05);
    Built.Needle.Rotation = math_clamp_ret * 360;
    local v37 = math.abs(math_clamp_ret - State.Centre) <= State.Half + 0.016666666666666666;
    Built.Zone.ImageColor3 = v37 and Color3_fromRGB_ret3 or Color3_fromRGB_ret4;
end;

function u1.Readers(p38) -- Line: 261
    -- upvalues: CollectionService (copy)
    local v39 = {};

    for _, v in CollectionService:GetTagged("Foresight") do
        local Attribute = v:GetAttribute("ForesightId");

        if Attribute and v:IsDescendantOf(workspace) then
            v39[Attribute] = v;
        end;
    end;

    return v39;
end;

function u1.Mark(p40, p41, p42) -- Line: 272
    -- upvalues: Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), TweenService (copy), TweenInfo_new_ret (copy)
    local v43 = p40.Marks[p41];

    if v43 and (v43.Reader == p42 and v43.Beam.Parent) then
        return v43;
    end;

    if v43 then
        p40:Unmark(p41);
    end;

    local v44;

    if p42 then
        v44 = p42:FindFirstChild("Head") or p42.PrimaryPart;
    else
        v44 = p42;
    end;

    local v45;

    if p41 then
        v45 = p41:FindFirstChild("Head") or p41.PrimaryPart;
    else
        v45 = p41;
    end;

    local ReadMark = script:FindFirstChild("ReadMark");

    if not (v44 and (v45 and ReadMark)) then
        return nil;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "ForesightFrom";
    Attachment.Parent = v44;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "ForesightTo";
    Attachment2.Position = Vector3.new(0, 0.4, 0);
    Attachment2.Parent = v45;
    local Beam = Instance.new("Beam");
    Beam.Name = "ForesightSight";
    Beam.Attachment0 = Attachment;
    Beam.Attachment1 = Attachment2;
    Beam.Color = ColorSequence.new(Color3_fromRGB_ret3, Color3_fromRGB_ret2);
    Beam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(0.5, 0.75), NumberSequenceKeypoint.new(1, 0.3) });
    Beam.LightEmission = 0.6;
    Beam.LightInfluence = 0;
    Beam.Width0 = 0.16;
    Beam.Width1 = 0.08;
    Beam.FaceCamera = true;
    Beam.Segments = 12;
    Beam.Parent = Attachment;
    local v46 = ReadMark:Clone();
    v46.Adornee = v45;
    v46.Parent = p40.Player:WaitForChild("PlayerGui");
    local Holder = v46.Holder;
    Holder.Grow.Scale = 0.4;
    TweenService:Create(Holder.Grow, TweenInfo_new_ret, {
        Scale = 1
    }):Play();
    local v47 = {
        Reader = p42,
        A0 = Attachment,
        A1 = Attachment2,
        Beam = Beam,
        Board = v46,
        Eye = Holder.Eye,
        Born = os.clock()
    };
    p40.Marks[p41] = v47;

    return v47;
end;

function u1.Unmark(p48, p49) -- Line: 312
    local v50 = p48.Marks[p49];

    if not v50 then
        return;
    end;

    p48.Marks[p49] = nil;

    for _, v in {
        v50.Beam,
        v50.A0,
        v50.A1,
        v50.Board
    } do
        if v then
            v:Destroy();
        end;
    end;
end;

function u1.StepMarks(p51) -- Line: 323
    -- upvalues: Players (copy)
    local v52 = p51:Readers();
    local v53 = {};

    for _, v in Players:GetPlayers() do
        local Character = v.Character;
        local v54;

        if Character then
            v54 = Character:GetAttribute("ForesightRead");
        else
            v54 = Character;
        end;

        if v54 then
            v54 = v52[v54];
        end;

        if Character and v54 then
            v53[Character] = true;
            local v55 = p51:Mark(Character, v54);

            if v55 then
                local v56 = (os.clock() - v55.Born) * 4;
                local v57 = math.sin(v56) * 0.5 + 0.5;
                v55.Eye.ImageTransparency = v57 * 0.25;
            end;
        end;
    end;

    for i in pairs(p51.Marks) do
        if not v53[i] then
            p51:Unmark(i);
        end;
    end;
end;

return u1;