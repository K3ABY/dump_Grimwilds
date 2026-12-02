-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local RunService = game:GetService("RunService");
local LocalPlayer = game:GetService("Players").LocalPlayer;
local GatherNode = require(script.Parent.GatherNode);
local Data = GatherNode.Data;
local u1 = setmetatable({}, GatherNode);
u1.__index = u1;
local Color3_fromRGB_ret = Color3.fromRGB(255, 214, 120);
local Color3_fromRGB_ret2 = Color3.fromRGB(150, 236, 214);
local Color3_fromRGB_ret3 = Color3.fromRGB(232, 96, 82);
local u2 = {
    Plug = true,
    Hoard = true,
    Bait = true,
    Seam = true,
    Strongbox = true,
    Roost = true,
    Ladder = true,
    Anchor = true,
    Lockbox = true,
    Burrow = true,
    Nest = true,
    Wheel = true,
    Ward = true,
    Vane = true,
    Rod = true,
    Chest = true,
    Draw = true,
    Key = true,
    Piece = true,
    Deadfall = true,
    IronKey = true
};

local function gatherActive() -- Line: 18
    local GameFolder = game.ReplicatedStorage:FindFirstChild("GameFolder");

    if GameFolder then
        GameFolder = GameFolder:GetAttribute("GatherActive") == true;
    end;

    return GameFolder;
end;

local function info() -- Line: 23
    -- upvalues: Data (copy)
    local GameFolder = game.ReplicatedStorage:FindFirstChild("GameFolder");

    if GameFolder then
        GameFolder = GameFolder:GetAttribute("GatherKind");
    end;

    if GameFolder == "Grotto" then
        return Data.For("Grotto").Secrets;
    end;

    if GameFolder == "Stormbreak" then
        return Data.For("Stormbreak").Puzzle;
    end;

    if GameFolder == "Hedgewood" then
        return Data.For("Hedgewood").Stealth;
    end;

    return Data.RootmawSecrets;
end;

function u1.new(p3) -- Line: 36
    -- upvalues: GatherNode (copy), u1 (copy), info (copy), LocalPlayer (copy)
    local v4 = GatherNode.new(p3);
    local u5 = setmetatable(v4, u1);
    u5.Name = "Secret";
    u5.Kind = p3:GetAttribute("Kind");
    u5.InteractSound = false;
    local v6 = info()[u5.Kind];

    if u5.Prompt then
        u5.Prompt.HoldDuration = v6 and v6.Hold or 0;
        u5.Prompt.RequiresLineOfSight = false;
    end;

    u5.Parts = {};

    for _, descendant in p3:GetDescendants() do
        if descendant:IsA("BasePart") and descendant.Name ~= "InteractionPart" then
            table.insert(u5.Parts, descendant);
        end;
    end;

    for _, v in { "Pulled", "Done", "Draught", "Sealed", "Broken", "Baited", "Taken", "Open", "Down", "State", "Wake", "Chalk", "Order", "Lit", "Facing", "Carrier", "Locked" } do
        u5.Connects["Watch" .. v] = p3:GetAttributeChangedSignal(v):Connect(function() -- Line: 53
            -- upvalues: u5 (copy), v (copy)
            u5:Refresh(v);
        end);
    end;

    if u5.Kind == "Vane" then
        u5.Connects.WatchStormVane = LocalPlayer:GetAttributeChangedSignal("StormVane"):Connect(function() -- Line: 58
            -- upvalues: u5 (copy)
            u5:RefreshPrompt();
        end);
    end;

    local v7 = u5["Setup" .. tostring(u5.Kind)];

    if v7 then
        v7(u5);
    end;

    u5:RefreshPrompt();

    return u5;
end;

function u1.Data(p8) -- Line: 70
    -- upvalues: info (copy)
    return info()[p8.Kind];
end;

function u1.RefreshPrompt(p9) -- Line: 76
    -- upvalues: GatherNode (copy)
    local v10 = p9:Data();

    if p9.Prompt and (v10 and v10.Hold) then
        p9.Prompt.HoldDuration = v10.Hold;
    end;

    GatherNode.RefreshPrompt(p9);
end;

function u1.GetPromptText(p11) -- Line: 84
    -- upvalues: LocalPlayer (copy)
    local v12 = p11:Data();

    return p11.Kind == "Rod" and (v12 and p11.Model:GetAttribute("Carrier") == LocalPlayer.UserId) and (v12.DropPrompt or "Set It Down") or (v12 and v12.Prompt or "Search");
end;

function u1.CanPrompt(p13) -- Line: 92
    -- upvalues: u2 (copy), GatherNode (copy), LocalPlayer (copy)
    if not (u2[p13.Kind] and GatherNode.CanPrompt(p13)) then
        return false;
    end;

    local Model = p13.Model;

    if Model:GetAttribute("Sealed") or Model:GetAttribute("Broken") then
        return false;
    end;

    if p13.Kind == "Plug" then
        local v14 = not Model:GetAttribute("Pulled") and not Model:GetAttribute("Done");

        return v14;
    end;

    if p13.Kind == "Seam" then
        return Model:GetAttribute("Draught") == true;
    end;

    if p13.Kind == "Bait" then
        return not Model:GetAttribute("Baited");
    end;

    if p13.Kind == "Vane" then
        local Attribute = LocalPlayer:GetAttribute("StormVane");
        local v15;

        if Attribute == true or Attribute == "Low" then
            v15 = not Model:GetAttribute("Lit");
        else
            v15 = false;
        end;

        return v15;
    end;

    if p13.Kind ~= "Rod" then
        return p13.Kind ~= "Chest" and true or not Model:GetAttribute("Taken");
    end;

    local Attribute = Model:GetAttribute("Carrier");
    local v16 = not Model:GetAttribute("Locked") and (Attribute == nil and true or Attribute == LocalPlayer.UserId);

    return v16;
end;

function u1.Interact(u17) -- Line: 114
    u17:SetBusy(true);
    task.delay(0.6, function() -- Line: 116
        -- upvalues: u17 (copy)
        u17:SetBusy(false);
    end);
end;

function u1.UI(p18) -- Line: 121
    return p18:GatherUI();
end;

function u1.Say(p19, p20, p21, p22) -- Line: 125
    local v23 = p19:UI();

    if v23 and p19.InteractionPart then
        v23:Callout(p19.InteractionPart.Position + Vector3.new(0, p22 or 3, 0), p20, p21);
    end;
end;

function u1.Need(p24, p25) -- Line: 132
    -- upvalues: Color3_fromRGB_ret3 (copy), GatherNode (copy)
    p24:Say(p25, Color3_fromRGB_ret3);
    GatherNode.Sound("Sounds.Whiff", p24.InteractionPart.Position, 0.5);
end;

function u1.Find(p26, p27) -- Line: 137
    local v28 = {};

    for _, v in p26.Parts do
        if string.sub(v.Name, -#p27) == p27 then
            table.insert(v28, v);
        end;
    end;

    return v28;
end;

function u1.Fade(p29, p30, p31, p32) -- Line: 147
    -- upvalues: TweenService (copy)
    for _, v in p30 do
        if v.Parent then
            TweenService:Create(v, TweenInfo.new(p32 or 0.6), {
                Transparency = p31
            }):Play();
        end;
    end;
end;

function u1.Refresh(p33, p34) -- Line: 155
    p33:RefreshPrompt();
    local v35 = p33["On" .. tostring(p33.Kind) .. tostring(p34)];

    if v35 then
        v35(p33);
    end;
end;

function u1.SetupPlug(u36) -- Line: 163
    -- upvalues: RunService (copy)
    u36.Sap = u36:Find("_Sap");
    u36.SapColour = {};

    for _, v in u36.Sap do
        u36.SapColour[v] = v.Color;
    end;

    u36.Bung = {};

    for _, v in u36:Find("_Bung") do
        table.insert(u36.Bung, v);
    end;

    for _, v in u36:Find("_Rope") do
        table.insert(u36.Bung, v);
    end;

    u36.BungHome = {};

    for _, v in u36.Bung do
        u36.BungHome[v] = v.CFrame;
    end;

    u36.Light = u36.Model:FindFirstChild("Glow", true);
    u36.Chalk = u36.Model:FindFirstChild("Chalk", true);
    u36:OnPlugChalk();
    u36.Connects.Pulse = RunService.Heartbeat:Connect(function() -- Line: 183
        -- upvalues: u36 (copy)
        u36:PulsePlug();
    end);
end;

function u1.PulsePlug(p37) -- Line: 188
    local Model = p37.Model;
    local Attribute = Model:GetAttribute("Order");
    local v38 = 0;

    if Attribute and not (Model:GetAttribute("Done") or Model:GetAttribute("Pulled")) then
        local GameFolder = game.ReplicatedStorage:FindFirstChild("GameFolder");

        if GameFolder then
            GameFolder = GameFolder:GetAttribute("GatherActive") == true;
        end;

        if GameFolder then
            local v39 = os.clock() % 3.8000000000000003;
            local v40 = math.floor(v39 / 0.8) + 1;

            if v39 < 2.4000000000000004 and v40 == Attribute then
                v38 = math.sin((v39 - (v40 - 1) * 0.8) / 0.8 * 3.141592653589793);
            end;
        end;
    end;

    local v41 = Model:GetAttribute("Done") and -0.6 or v38;

    for i, v in p37.SapColour do
        if i.Parent then
            if v41 >= 0 then
                i.Color = v:Lerp(Color3.fromRGB(220, 255, 244), v41 * 0.75);
            else
                i.Color = v:Lerp(Color3.fromRGB(40, 60, 56), -v41);
            end;
        end;
    end;

    if p37.Light then
        p37.Light.Brightness = math.max(0, v41 * 2.2 + 0.4);
    end;
end;

function u1.OnPlugOrder(p42) -- Line: 218
    p42:OnPlugChalk();
end;

function u1.OnPlugPulled(p43) -- Line: 222
    -- upvalues: TweenService (copy)
    local Attribute = p43.Model:GetAttribute("Pulled");
    local v44 = p43.InteractionPart and p43.InteractionPart.CFrame;

    for _, v in p43.Bung do
        local v45 = p43.BungHome[v];

        if Attribute and v44 then
            v45 = v45 + v44.LookVector * 1.6 - Vector3.new(0, 0.4, 0);
        end;

        TweenService:Create(v, TweenInfo.new(Attribute and 0.25 or 0.5, Attribute and Enum.EasingStyle.Back or Enum.EasingStyle.Quad), {
            CFrame = v45
        }):Play();
    end;
end;

function u1.OnPlugChalk(p46) -- Line: 235
    if p46.Chalk then
        local Mark = p46.Chalk:FindFirstChild("Mark", true);
        local Attribute = p46.Model:GetAttribute("Order");

        if Mark and Attribute then
            Mark.Text = ({ "I", "II", "III" })[Attribute] or Mark.Text;
        end;

        for _, descendant in p46.Chalk:GetDescendants() do
            if descendant:IsA("SurfaceGui") then
                descendant.Enabled = p46.Model:GetAttribute("Chalk") == true;
            end;
        end;

        if p46.Chalk:IsA("SurfaceGui") then
            p46.Chalk.Enabled = p46.Model:GetAttribute("Chalk") == true;
        end;
    end;
end;

function u1.Pulled(p47) -- Line: 253
    -- upvalues: GatherNode (copy), Color3_fromRGB_ret2 (copy)
    local Position = p47.InteractionPart.Position;
    GatherNode.Sound("Sounds.WardStonePry", Position, 0.8, 1.1);
    GatherNode.Emit("Combat.DodgeDust", Position - Vector3.new(0, 0.5, 0), 0.5);
    p47:Say("The stopper gives", Color3_fromRGB_ret2);
end;

function u1.Spurt(p48) -- Line: 260
    -- upvalues: GatherNode (copy), Color3_fromRGB_ret3 (copy)
    local Position = p48.InteractionPart.Position;
    GatherNode.Sound("Sounds.ThrallResinSplat", Position, 0.9);
    GatherNode.Emit("Combat.DodgeDust", Position, 1);
    p48:Say("Sap spurts!", Color3_fromRGB_ret3);
    local v49 = p48:UI();

    if v49 and v49.Kick then
        v49:Kick(0.35, 0.5);
    end;
end;

function u1.SetupGrate(p50) -- Line: 271
    p50.Home = p50.Model:GetPivot();
    p50:OnGrateOpen();
end;

function u1.OnGrateOpen(u51) -- Line: 276
    -- upvalues: GatherNode (copy), TweenService (copy)
    if not u51.Model:GetAttribute("Open") then
        return;
    end;

    local CFrameValue = Instance.new("CFrameValue");
    CFrameValue.Value = u51.Model:GetPivot();
    CFrameValue.Changed:Connect(function(p52) -- Line: 280
        -- upvalues: u51 (copy)
        if u51.Model.Parent then
            u51.Model:PivotTo(p52);
        end;
    end);
    GatherNode.Sound("Sounds.BarkCollapse", u51.InteractionPart.Position, 0.8, 0.8);
    local v53 = TweenService:Create(CFrameValue, TweenInfo.new(4.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        Value = u51.Home - Vector3.new(0, 7.5, 0)
    });
    v53:Play();
    v53.Completed:Connect(function() -- Line: 288
        -- upvalues: CFrameValue (copy)
        CFrameValue:Destroy();
    end);
end;

function u1.SetupMother(p54) -- Line: 293
    p54.Creature = p54.Model:FindFirstChild("Creature");
    local v55 = p54.Creature and p54.Creature:GetPivot();
    p54.Home = v55;
    p54.Lure = {};

    if p54.Creature then
        for _, descendant in p54.Creature:GetDescendants() do
            if descendant:IsA("BasePart") and (descendant.Name == "LureBulb" or descendant.Name == "Lure") then
                table.insert(p54.Lure, {
                    Part = descendant,
                    Colour = descendant.Color
                });
            end;
        end;
    end;

    p54:OnMotherWake();
end;

function u1.OnMotherWake(p56) -- Line: 307
    local v57 = (p56.Model:GetAttribute("Wake") or 0) / 100;

    for _, v in p56.Lure do
        if v.Part.Parent then
            v.Part.Color = v.Colour:Lerp(Color3.fromRGB(255, 120, 96), v57 * 0.8);
        end;
    end;
end;

function u1.OnMotherBaited(u58) -- Line: 316
    -- upvalues: TweenService (copy), Color3_fromRGB_ret2 (copy)
    if not (u58.Creature and u58.Home) then
        return;
    end;

    local Attribute = u58.Model:GetAttribute("Baited");
    local Home = u58.Home;

    if Attribute then
        local BaitSpot = u58.Model:FindFirstChild("BaitSpot", true);

        if BaitSpot then
            local CFrame_lookAt_ret = CFrame.lookAt(u58.Home.Position, (Vector3.new(BaitSpot.Position.X, u58.Home.Position.Y, BaitSpot.Position.Z)));
            Home = CFrame_lookAt_ret.Rotation + Vector3.new(BaitSpot.Position.X, u58.Home.Position.Y, BaitSpot.Position.Z) - CFrame_lookAt_ret.LookVector * 2;
        end;
    end;

    local CFrameValue = Instance.new("CFrameValue");
    CFrameValue.Value = u58.Creature:GetPivot();
    CFrameValue.Changed:Connect(function(p59) -- Line: 329
        -- upvalues: u58 (copy)
        if u58.Creature.Parent then
            u58.Creature:PivotTo(p59);
        end;
    end);
    local v60 = TweenService:Create(CFrameValue, TweenInfo.new(2.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
        Value = Home
    });
    v60:Play();
    v60.Completed:Connect(function() -- Line: 336
        -- upvalues: CFrameValue (copy)
        CFrameValue:Destroy();
    end);

    if Attribute then
        u58:Say("She uncoils for the bait", Color3_fromRGB_ret2, 6);
    end;
end;

function u1.Stirs(p61, p62) -- Line: 344
    -- upvalues: GatherNode (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret3 (copy)
    local v63 = p61.Creature and p61.Creature:GetPivot().Position or p61.InteractionPart.Position;
    GatherNode.Sound("Sounds.CaveRumble", v63, p62 == 1 and 0.35 or 0.6, 1.2);
    p61:Say(p62 == 1 and "She stirs..." or "She\'s waking!", p62 == 1 and Color3_fromRGB_ret or Color3_fromRGB_ret3, 6);
end;

function u1.Woke(p64) -- Line: 350
    -- upvalues: GatherNode (copy), Color3_fromRGB_ret3 (copy)
    local v65 = p64.Creature and p64.Creature:GetPivot().Position or p64.InteractionPart.Position;
    GatherNode.Sound("Sounds.CaveWakes", v65, 0.9);
    GatherNode.Emit("Combat.DodgeDust", v65, 3);
    p64:Say("The Brood-Mother wakes!", Color3_fromRGB_ret3, 7);
    local v66 = p64:UI();

    if v66 and v66.Kick then
        v66:Kick(0.9, 1);
    end;
end;

function u1.Taken(p67) -- Line: 361
    -- upvalues: GatherNode (copy), Color3_fromRGB_ret (copy)
    local Position = p67.InteractionPart.Position;
    GatherNode.Sound("Sounds.SwindlerCoins", Position, 0.7);
    GatherNode.Emit("Combat.DodgeDust", Position, 1.2);
    p67:FadeSpent(0.1);
    p67:Say("Her hoard", Color3_fromRGB_ret);
end;

function u1.SetupBait(p68) -- Line: 369
    p68.Bulb = p68:Find("_Bulb");
    p68:OnBaitBaited();
end;

function u1.OnBaitBaited(p69) -- Line: 374
    local v70 = p69.Model:GetAttribute("Baited") == true;
    p69:Fade(p69.Bulb, v70 and 0 or 1, v70 and 0.3 or 0.8);
    local BulbLight = p69.Model:FindFirstChild("BulbLight", true);

    if BulbLight then
        BulbLight.Enabled = v70;
    end;
end;

function u1.Baited(p71) -- Line: 383
    -- upvalues: GatherNode (copy)
    GatherNode.Sound("Sounds.HerbPull", p71.InteractionPart.Position, 1.2, 1.2);
end;

function u1.SetupSeam(p72) -- Line: 387
    p72.Cracks = p72:Find("_Crack");
    p72.Rock = {};

    for _, v in p72.Parts do
        if not string.find(v.Name, "_Crack") then
            table.insert(p72.Rock, v);
        end;
    end;

    p72:OnSeamDraught();
end;

function u1.OnSeamDraught(u73) -- Line: 398
    -- upvalues: GatherNode (copy)
    local v74;

    if u73.Model:GetAttribute("Draught") == true then
        v74 = not u73.Model:GetAttribute("Broken");
    else
        v74 = false;
    end;

    for _, v in u73.Cracks do
        v.Transparency = v74 and 0 or 1;
    end;

    if v74 and not u73.DustLoop then
        u73.DustLoop = true;
        task.spawn(function() -- Line: 405
            -- upvalues: u73 (copy), GatherNode (ref)
            while u73.Model and (u73.Model.Parent and (u73.Model:GetAttribute("Draught") and not u73.Model:GetAttribute("Broken"))) do
                local GameFolder = game.ReplicatedStorage:FindFirstChild("GameFolder");

                if GameFolder then
                    GameFolder = GameFolder:GetAttribute("GatherActive") == true;
                end;

                if GameFolder and u73.InteractionPart then
                    local Emit = GatherNode.Emit;
                    local Position = u73.InteractionPart.Position;
                    local v75 = math.random() - 0.5;
                    local v76 = math.random() * 2;
                    local v77 = math.random() - 0.5;
                    Emit("Combat.DodgeDust", Position + Vector3.new(v75, v76, v77), 0.25);
                end;

                task.wait(1.4 + math.random() * 0.8);
            end;
        end);
    end;
end;

function u1.Broken(p78) -- Line: 416
    -- upvalues: GatherNode (copy), TweenService (copy), Color3_fromRGB_ret (copy)
    local Position = p78.InteractionPart.Position;
    GatherNode.Sound("Sounds.WallCollapse", Position, 0.8);
    GatherNode.Sound("Sounds.PickImpact2", Position, 0.9);
    GatherNode.Emit("Combat.DodgeDust", Position, 3);
    local LookVector = p78.InteractionPart.CFrame.LookVector;

    for _, v in p78.Parts do
        TweenService:Create(v, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Transparency = 1,
            CFrame = v.CFrame + LookVector * 1.5 - Vector3.new(0, 3, 0)
        }):Play();
        v.CanCollide = false;
    end;

    p78:Say("The seam gives way", Color3_fromRGB_ret);
    local v79 = p78:UI();

    if v79 and v79.Kick then
        v79:Kick(0.7, 0.8);
    end;
end;

function u1.Opened(p80) -- Line: 433
    -- upvalues: GatherNode (copy), Color3_fromRGB_ret (copy)
    local Position = p80.InteractionPart.Position;
    GatherNode.Sound("Sounds.CacheOpen", Position, 0.8);
    GatherNode.Emit("Combat.DodgeDust", Position, 1);
    p80:Say("Delver\'s Brew", Color3_fromRGB_ret);
end;

function u1.Dusted(p81) -- Line: 440
    -- upvalues: GatherNode (copy), Color3_fromRGB_ret (copy)
    local Position = p81.InteractionPart.Position;
    GatherNode.Sound("Sounds.MercyMotes", Position, 0.8);
    GatherNode.Emit("Combat.DodgeDust", Position, 1.4);
    p81:Say("Mothdust", Color3_fromRGB_ret);
end;

function u1.SetupVine(p82) -- Line: 447
    p82.Home = {};

    for _, v in p82.Parts do
        if not v:IsA("TrussPart") then
            p82.Home[v] = {
                CFrame = v.CFrame,
                Transparency = v.Transparency
            };
            v.Transparency = 1;
        end;
    end;

    p82:OnVineDown();
end;

function u1.OnVineDown(p83) -- Line: 458
    -- upvalues: TweenService (copy), GatherNode (copy)
    if not p83.Model:GetAttribute("Down") then
        return;
    end;

    for i, v in p83.Home do
        i.CFrame = v.CFrame + Vector3.new(0, 8, 0);
        TweenService:Create(i, TweenInfo.new(1.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            CFrame = v.CFrame,
            Transparency = v.Transparency
        }):Play();
    end;

    GatherNode.Sound("Sounds.BarkCollapse", p83.InteractionPart.Position, 0.5, 1.3);
end;

function u1.SetupMoth(u84) -- Line: 467
    -- upvalues: RunService (copy)
    u84.Body = u84.Model:FindFirstChild("Body", true) or u84.Model.PrimaryPart;
    u84.Wings = {
        L = u84:Find("_WingL"),
        R = u84:Find("_WingR")
    };
    u84.Glows = {
        L = u84:Find("_GlowL"),
        R = u84:Find("_GlowR")
    };
    local Pivot = u84.Model:GetPivot();
    u84.Rel = {};

    for _, v in u84.Parts do
        u84.Rel[v] = Pivot:ToObjectSpace(v.CFrame);
        u84.Rel[v] = {
            CFrame = u84.Rel[v],
            Transparency = v.Transparency
        };
    end;

    u84.Position = Pivot.Position;
    u84.Heading = Pivot.LookVector;
    u84.Shown = 0;
    u84.Connects.Fly = RunService.RenderStepped:Connect(function(p85) -- Line: 480
        -- upvalues: u84 (copy)
        u84:StepMoth(p85);
    end);
    u84:OnMothState();
end;

function u1.OnMothState(p86) -- Line: 486
    -- upvalues: info (copy), GatherNode (copy)
    local Attribute = p86.Model:GetAttribute("State");
    local Attribute2 = p86.Model:GetAttribute("Target");

    if Attribute == "Hidden" or not Attribute2 then
        p86.Flight = nil;

        return;
    end;

    local Position = p86.Position;

    if p86.Shown <= 0 then
        Position = Attribute2 + Vector3.new(0, 10, 0);
    end;

    p86.Flight = {
        From = Position,
        To = Attribute2,
        Start = os.clock(),
        Time = Attribute == "Gone" and 3 or info().Moth.Fly,
        State = Attribute
    };

    if Attribute ~= "Hidden" then
        GatherNode.Sound("Sounds.WingLift", Position, 0.25, 1.8);
    end;
end;

function u1.StepMoth(p87, p88) -- Line: 503
    local Attribute = p87.Model:GetAttribute("State");
    local v89;

    if Attribute == "Hidden" then
        v89 = false;
    else
        v89 = Attribute ~= nil;
    end;

    local Flight = p87.Flight;
    local os_clock_ret = os.clock();
    local v90 = false;

    if Flight then
        local math_clamp_ret = math.clamp((os_clock_ret - Flight.Start) / Flight.Time, 0, 1);
        local v91 = math.sin(math_clamp_ret * 3.141592653589793) * 3;
        local v92 = Flight.From:Lerp(Flight.To, math_clamp_ret * math_clamp_ret * (3 - math_clamp_ret * 2));
        local v93 = v91 + math.sin(os_clock_ret * 9) * 0.25;
        local v94 = v92 + Vector3.new(0, v93, 0);

        if math_clamp_ret < 1 then
            v90 = true;
            local v95 = v94 - p87.Position;

            if v95.Magnitude > 0.01 then
                p87.Heading = v95.Unit;
            end;
        end;

        p87.Position = v94;

        if Attribute == "Gone" and math_clamp_ret >= 1 then
            v89 = false;
        end;
    end;

    if not v90 then
        local v96 = Flight and Flight.To or p87.Position;
        local v97 = math.sin(os_clock_ret * 1.7) * 0.25 + 0.35;
        p87.Position = v96 + Vector3.new(0, v97, 0);
    end;

    p87.Shown = math.clamp(p87.Shown + (v89 and p88 * 2 or -p88 * 1.2), 0, 1);
    local Vector3_new_ret = Vector3.new(p87.Heading.X, 0, p87.Heading.Z);
    local CFrame_lookAt_ret = CFrame.lookAt(p87.Position, p87.Position + (Vector3_new_ret.Magnitude < 0.05 and Vector3.new(0, 0, -1) or Vector3_new_ret));
    local v98 = v90 and math.sin(os_clock_ret * 26) * 0.9 or math.sin(os_clock_ret * 5) * 0.35 + 0.2;

    for i, v in p87.Rel do
        if i.Parent then
            local CFrame2 = v.CFrame;
            local v99 = (table.find(p87.Wings.L, i) or table.find(p87.Glows.L, i)) and 1 or ((table.find(p87.Wings.R, i) or table.find(p87.Glows.R, i)) and -1 or 0);

            if v99 ~= 0 then
                CFrame2 = CFrame.Angles(0, 0, v99 * v98) * CFrame2;
            end;

            i.CFrame = CFrame_lookAt_ret * CFrame2;
            i.Transparency = 1 - (1 - v.Transparency) * p87.Shown;
        end;
    end;

    local MothLight = p87.Model:FindFirstChild("MothLight", true);

    if MothLight then
        MothLight.Brightness = 1.6 * p87.Shown;
        MothLight.Enabled = p87.Shown > 0.02;
    end;
end;

local u100 = {
    Teal = Color3_fromRGB_ret2,
    Gold = Color3_fromRGB_ret,
    Red = Color3_fromRGB_ret3
};

function u1.Cue(p101, p102, p103, p104) -- Line: 561
    -- upvalues: GatherNode (copy), u100 (copy), Color3_fromRGB_ret (copy)
    local v105 = p101.InteractionPart and p101.InteractionPart.Position;

    if not v105 then
        return;
    end;

    if p104 then
        GatherNode.Sound(p104, v105, 0.8);
    end;

    GatherNode.Emit("Combat.DodgeDust", v105, 0.8);

    if p102 then
        p101:Say(p102, u100[p103] or Color3_fromRGB_ret);
    end;
end;

function u1.OnVaneFacing(p106) -- Line: 573
    -- upvalues: GatherNode (copy)
    if p106.InteractionPart then
        GatherNode.Sound("Sounds.StormVaneTurn", p106.InteractionPart.Position, 0.5);
    end;
end;

function u1.Fizzle(p107) -- Line: 579
    -- upvalues: GatherNode (copy)
    if not p107.InteractionPart then
        return;
    end;

    GatherNode.Emit("Combat.DodgeDust", p107.InteractionPart.Position, 0.5);
    local v108 = p107:UI();

    if v108 and v108.Kick then
        v108:Kick(0.25, 0.3);
    end;
end;

function u1.SetupAnchor(p109) -- Line: 589
    p109.Chalk = p109.Model:FindFirstChild("Chalk", true);
    p109:OnAnchorChalk();
end;

function u1.OnAnchorChalk(p110) -- Line: 594
    if not p110.Chalk then
        return;
    end;

    local v111 = p110.Model:GetAttribute("Chalk") == true;

    for _, descendant in p110.Chalk:GetDescendants() do
        if descendant:IsA("SurfaceGui") then
            descendant.Enabled = v111;
        end;
    end;
end;

function u1.Destroy(p112) -- Line: 604
    -- upvalues: GatherNode (copy)
    GatherNode.Destroy(p112);
end;

return u1;