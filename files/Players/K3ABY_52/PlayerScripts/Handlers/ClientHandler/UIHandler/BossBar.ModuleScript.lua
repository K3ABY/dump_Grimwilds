-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local HttpService = game:GetService("HttpService");
local u1 = { Color3.fromRGB(196, 150, 255), Color3.fromRGB(40, 22, 70) };
local Color3_fromRGB_ret = Color3.fromRGB(70, 56, 96);
local Color3_fromRGB_ret2 = Color3.fromRGB(178, 124, 255);
local Color3_fromRGB_ret3 = Color3.fromRGB(150, 236, 206);
local Color3_fromRGB_ret4 = Color3.fromRGB(242, 213, 140);
local Color3_fromRGB_ret5 = Color3.fromRGB(198, 166, 238);
local Color3_fromRGB_ret6 = Color3.fromRGB(46, 38, 58);
local Color3_fromRGB_ret7 = Color3.fromRGB(96, 62, 156);
local Color3_fromRGB_ret8 = Color3.fromRGB(240, 226, 255);
local Color3_fromRGB_ret9 = Color3.fromRGB(90, 80, 104);
local Color3_fromRGB_ret10 = Color3.fromRGB(58, 50, 34);
local u2 = { 18, 78, 138 };
local u3 = { 48, 108, 138 };
local Color3_fromRGB_ret11 = Color3.fromRGB(255, 150, 160);
local u4 = { Color3.fromRGB(224, 104, 93), Color3.fromRGB(125, 38, 34) };
local u5 = { Color3.fromRGB(232, 214, 255), Color3.fromRGB(112, 70, 188) };
local u6 = { Color3.fromRGB(250, 236, 190), Color3.fromRGB(178, 120, 44) };
local u7 = {
    Shade = 14,
    Drift = -8,
    Light = 26
};
local u8 = {
    Serpent = { "Serpent" },
    Vael = { "Vael" },
    Sun = { "Vael" },
    House = { "House" },
    Grove = { "Monarch", "Colossus" },
    Pair = { "PairLeft", "PairRight" }
};
local u9 = { {
        Left = "The Tithe-Keeper",
        Right = "Chasmjaw"
    } };
local u10 = { Color3.fromRGB(214, 170, 255), Color3.fromRGB(86, 40, 140) };
local Color3_fromRGB_ret12 = Color3.fromRGB(240, 214, 255);
local u11 = {
    Undercoil = true,
    ["Magister Vael"] = true,
    ["The Black Sun"] = true,
    ["Hollow Monarch"] = true,
    ["Blightroot Colossus"] = true
};
local Color3_fromRGB_ret13 = Color3.fromRGB(150, 156, 164);
local Color3_fromRGB_ret14 = Color3.fromRGB(214, 204, 176);
local Color3_fromRGB_ret15 = Color3.fromRGB(122, 150, 146);
local Color3_fromRGB_ret16 = Color3.fromRGB(150, 236, 206);
local Color3_fromRGB_ret17 = Color3.fromRGB(226, 178, 112);
local Color3_fromRGB_ret18 = Color3.fromRGB(112, 106, 98);
local Color3_fromRGB_ret19 = Color3.fromRGB(40, 36, 34);
local Color3_fromRGB_ret20 = Color3.fromRGB(60, 52, 44);
local u12 = { Color3.fromRGB(246, 238, 255), Color3.fromRGB(150, 112, 206) };
local Color3_fromRGB_ret21 = Color3.fromRGB(255, 246, 255);
local Color3_fromRGB_ret22 = Color3.fromRGB(198, 180, 224);
local u13 = require(ReplicatedStorage.Data.BestiaryData).Mobs or {};
local success, result = pcall(require, ReplicatedStorage.Data.DomainData);
local success2, result2 = pcall(require, ReplicatedStorage.Data.ActionData);
local u14 = {
    Guard = 0,
    Strikes = 1,
    Break = 2,
    NoGuard = 3
};
local Color3_fromRGB_ret23 = Color3.fromRGB(176, 120, 214);
local Color3_fromRGB_ret24 = Color3.fromRGB(64, 56, 52);
local Color3_fromRGB_ret25 = Color3.fromRGB(201, 192, 168);
local Color3_fromRGB_ret26 = Color3.fromRGB(226, 178, 112);
local Color3_fromRGB_ret27 = Color3.fromRGB(176, 120, 214);
local Color3_fromRGB_ret28 = Color3.fromRGB(255, 176, 74);
local Color3_fromRGB_ret29 = Color3.fromRGB(236, 70, 60);
local Color3_fromRGB_ret30 = Color3.fromRGB(255, 236, 214);
local u15 = {
    KeeperTitheRite = "<b>Guard</b> to refuse it, or Daze, Freeze or Bind him first. Unpaid, it leaves you Owing.",
    KeeperCollectDebt = "Hits from <b>%d</b> different heroes knock it loose, and so does a Daze, Freeze or Bind.",
    ChasmDrag = "Hits from <b>%d</b> different heroes tear them free, and so does a Daze, Freeze or Bind.",
    ChasmBiteThrough = "It bites through Guard. <b>Don\'t Guard</b> while its bit glows.",
    ChasmDrop = "It drops on the loudest hero who isn\'t Guarding. <b>Guard</b>."
};
local u16 = {
    KeeperCollectDebt = "<b>One hit</b> knocks it loose, and so does a Daze, Freeze or Bind.",
    ChasmDrag = "<b>One hit</b> tears them free, and so does a Daze, Freeze or Bind."
};

local function tagText(p17) -- Line: 85
    local v18 = "";
    local Attribute = p17:GetAttribute("Level");

    if Attribute then
        v18 = v18 .. `<font family="rbxasset://fonts/families/BuilderSans.json" weight="700" size="15" color="#a89e8b">  LV {Attribute}</font>`;
    end;

    local Attribute2 = p17:GetAttribute("Tag");

    if type(Attribute2) == "string" and Attribute2 ~= "" then
        local Attribute3 = p17:GetAttribute("TagColour");
        v18 = v18 .. `<font family="rbxasset://fonts/families/BuilderSans.json" weight="700" size="15" color="#{typeof(Attribute3) == "Color3" and (Attribute3:Lerp(Color3.new(1, 1, 1), 0.45):ToHex() or "e2b270") or "e2b270"}">  {Attribute2}</font>`;
    end;

    return v18;
end;

local function tellText(p19) -- Line: 100
    local v20;

    if p19 then
        v20 = p19:GetAttribute("Tag");
    else
        v20 = p19;
    end;

    if type(v20) ~= "string" or v20 == "" then
        return "";
    end;

    local Attribute = p19:GetAttribute("TagColour");

    return `<font family="rbxasset://fonts/families/BuilderSans.json" weight="700" size="15" color="#{typeof(Attribute) == "Color3" and (Attribute:Lerp(Color3.new(1, 1, 1), 0.45):ToHex() or "e2b270") or "e2b270"}">   {v20}</font>`;
end;

local function setTitle(p21, p22, p23) -- Line: 110
    -- upvalues: tellText (copy)
    p21.RichText = true;
    local v24 = p21.Parent and p21.Parent:FindFirstChild("Tell");

    if not v24 then
        p21.Text = p22 .. tellText(p23);

        return;
    end;

    p21.Text = p22;
    v24.RichText = true;
    v24.Text = tellText(p23);
end;

local function hasEffect(p25, p26) -- Line: 122
    -- upvalues: HttpService (copy)
    if p25 then
        p25 = p25:GetAttribute("Effects");
    end;

    if type(p25) ~= "string" or p25 == "" then
        return false;
    end;

    local success3, result3 = pcall(HttpService.JSONDecode, HttpService, p25);

    if success3 then
        if type(result3) == "table" then
            success3 = result3[p26] ~= nil;
        else
            success3 = false;
        end;
    end;

    return success3;
end;

local function titleWidth(p27) -- Line: 131
    local v28 = p27.AbsoluteSize.X / math.max(p27.Size.X.Offset, 1);

    return v28 <= 0 and 0 or p27.TextBounds.X / v28;
end;

local function stampDread(p29, p30, p31, p32) -- Line: 139
    local DreadMark = p29:FindFirstChild("DreadMark");

    if not DreadMark then
        return 0;
    end;

    if p31 then
        p31 = p31:GetAttribute("DreadTier");
    end;

    local v33;

    if type(p31) == "number" then
        v33 = p31 > 0;
    else
        v33 = false;
    end;

    DreadMark.Visible = v33;

    if not v33 then
        return 0;
    end;

    DreadMark.Num.Text = tostring(p31);
    local v34 = p30.AbsoluteSize.X / math.max(p30.Size.X.Offset, 1);
    local v35 = v34 <= 0 and 0 or p30.TextBounds.X / v34;
    local Offset = p30.Position.X.Offset;
    DreadMark.Position = UDim2.fromOffset(p32 and math.round(Offset - v35 - 44) or math.round(Offset + v35 + 10), p30.Position.Y.Offset - 2);

    return 44;
end;

local function findHouseBoss() -- Line: 153
    -- upvalues: u13 (copy), u11 (copy)
    local Enemies = workspace:FindFirstChild("Enemies");
    local v36 = -1;
    local v37 = nil;

    for _, v in ipairs(Enemies and Enemies:GetChildren() or {}) do
        local Attribute = v:GetAttribute("Name");
        local v38;

        if Attribute then
            v38 = u13[Attribute];
        else
            v38 = Attribute;
        end;

        if v:IsA("Model") and (v38 and (v38.Boss == true and not (u11[Attribute] or (v:GetAttribute("Dead") or (v:GetAttribute("BossBarSkip") or (v:GetAttribute("Health") or 0) <= 0))))) then
            local v39 = v:GetAttribute("MaxHealth") or 0;

            if v36 < v39 then
                v37 = v;
                v36 = v39;
            end;
        end;
    end;

    return v37;
end;

local u40 = {};
u40.__index = u40;

local function find(p41, p42) -- Line: 172
    local Enemies = workspace:FindFirstChild("Enemies");

    for _, v in ipairs(Enemies and Enemies:GetChildren() or {}) do
        if v:IsA("Model") and (v:GetAttribute("Name") == p42 and not v:GetAttribute("Dead")) then
            return v;
        end;
    end;

    return nil;
end;

local function ratio(p43) -- Line: 182
    local v44 = p43:GetAttribute("Health") or 0;
    local v45 = p43:GetAttribute("MaxHealth") or 1;
    local v46 = v44 / math.max(v45, 1);

    return math.clamp(v46, 0, 1), v44, v45;
end;

local function gradient(p47, p48) -- Line: 188
    local v49 = p47:FindFirstChildOfClass("UIGradient");

    if v49 then
        v49.Color = ColorSequence.new(p48[1], p48[2]);
    end;
end;

function u40.new(p50) -- Line: 195
    -- upvalues: u40 (copy), Players (copy), RunService (copy)
    local u51 = setmetatable({}, u40);
    u51.Handler = p50;
    u51.Mode = nil;
    u51.Shown = {};
    u51.StatusStamp = {};
    u51.StatusChar = {};
    u51.HitChars = {};
    u51.Bound = {};
    u51.HiddenCards = {};
    u51.FlowColours = {};
    u51.PairSeen = {};
    u51.IntentChars = {};
    u51.IntentBound = {};
    u51.ScaleShown = 0;
    task.spawn(function() -- Line: 210
        -- upvalues: Players (ref), u51 (copy), RunService (ref)
        local MainUI = Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainUI", 30);

        if MainUI then
            MainUI = MainUI:WaitForChild("UI", 10);
        end;

        if MainUI then
            MainUI = MainUI:WaitForChild("Game", 10);
        end;

        local v52;

        if MainUI then
            v52 = MainUI:WaitForChild("Deck", 10);
        else
            v52 = MainUI;
        end;

        local v53;

        if v52 then
            v53 = v52:WaitForChild("Vitals", 10);
        else
            v53 = v52;
        end;

        local v54;

        if v53 then
            v54 = v53:WaitForChild("BossBar", 10);
        else
            v54 = v53;
        end;

        u51.Root = v54;
        local v55;

        if MainUI then
            v55 = MainUI:FindFirstChild("Foes");
        else
            v55 = MainUI;
        end;

        u51.Foes = v55;
        local v56;

        if MainUI then
            v56 = MainUI:FindFirstChild("Party");
        else
            v56 = MainUI;
        end;

        u51.Party = v56;
        u51.GameFrame = MainUI;
        u51.Deck = v52;
        u51.Vitals = v53;

        if not u51.Root then
            return;
        end;

        local Pet = v53:FindFirstChild("Pet");

        if Pet then
            Pet = Pet.Position;
        end;

        u51.PetHome = Pet;
        local u57 = 0;
        RunService.Heartbeat:Connect(function() -- Line: 229
            -- upvalues: u57 (ref), u51 (ref)
            local os_clock_ret = os.clock();

            if os_clock_ret - u57 >= 0.1 then
                u57 = os_clock_ret;
                u51:Update();
            end;

            u51:Animate(os_clock_ret);
        end);
    end);

    return u51;
end;

function u40.SetFill(u58, p59, u60, u61, p62) -- Line: 241
    -- upvalues: TweenService (copy)
    local Window = p59:FindFirstChild("Window");
    local v63;

    if Window then
        v63 = Window:FindFirstChild("Fill");
    else
        v63 = Window;
    end;

    if Window then
        Window = Window:FindFirstChild("Chip");
    end;

    if not (v63 and Window) then
        return;
    end;

    local v64 = u58.Shown[u60];
    u58.Shown[u60] = u61;

    if v64 == u61 then
        return;
    end;

    if v64 == nil then
        v63.Size = UDim2.fromScale(u61, 1);
        Window.Size = UDim2.fromScale(u61, 1);

        return;
    end;

    local IntroUntil = u58.IntroUntil;

    if IntroUntil then
        if os.clock() < u58.IntroUntil then
            IntroUntil = v64 < u61;
        else
            IntroUntil = false;
        end;
    end;

    TweenService:Create(v63, TweenInfo.new(p62 or (IntroUntil and 0.9 or 0.22), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.fromScale(u61, 1)
    }):Play();

    if u61 >= v64 then
        Window.Size = UDim2.fromScale(u61, 1);

        return;
    end;

    u58:Impact(v63);
    task.delay(0.5, function() -- Line: 262
        -- upvalues: u58 (copy), u60 (copy), u61 (copy), TweenService (ref), Window (copy)
        if u58.Shown[u60] == u61 then
            TweenService:Create(Window, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                Size = UDim2.fromScale(u61, 1)
            }):Play();
        end;
    end);
end;

function u40.Value(p65, p66, p67, p68) -- Line: 272
    local Value = p66:FindFirstChild("Value");

    if Value then
        local v69;

        if p67 > 0 then
            local math_round_ret = math.round(p67);
            v69 = math.max(1, math_round_ret) or 0;
        else
            v69 = 0;
        end;

        Value.Text = v69 .. " / " .. math.round(p68);
    end;
end;

function u40.UpdateSerpent(p70, p71) -- Line: 280
    -- upvalues: Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), tellText (copy), stampDread (copy), Color3_fromRGB_ret10 (copy)
    local Serpent = p70.Root.Serpent;
    local v72 = p71:GetAttribute("Health") or 0;
    local v73 = p71:GetAttribute("MaxHealth") or 1;
    local v74 = v72 / math.max(v73, 1);
    p70:SetFill(Serpent, "Serpent", (math.clamp(v74, 0, 1)));
    p70:Value(Serpent, v72, v73);
    local Attribute = p71:GetAttribute("Glowing");
    local v75;

    if Attribute then
        v75 = p71:GetAttribute("AimRing" .. Attribute);
    else
        v75 = Attribute;
    end;

    Serpent.Eye.ImageColor3 = Attribute and Color3_fromRGB_ret4 or Color3_fromRGB_ret3;
    local Attribute2 = Serpent.Title:GetAttribute("Base");

    if type(Attribute2) ~= "string" then
        Attribute2 = Serpent.Title.Text;
        Serpent.Title:SetAttribute("Base", Attribute2);
    end;

    local Title = Serpent.Title;
    Title.RichText = true;
    local v76 = Title.Parent and Title.Parent:FindFirstChild("Tell");

    if v76 then
        Title.Text = Attribute2;
        v76.RichText = true;
        v76.Text = tellText(p71);
    else
        Title.Text = Attribute2 .. tellText(p71);
    end;

    stampDread(Serpent, Serpent.Title, p71, false);
    local Pips = Serpent:FindFirstChild("Pips");

    if Pips then
        local v77;

        if Attribute == nil then
            v77 = false;
        else
            v77 = Attribute ~= "Throat";
        end;

        Pips.Visible = v77;
        local math_floor_ret = math.floor((v75 or 0) * 8 + 0.001);

        for i = 1, 8 do
            local v78 = Pips:FindFirstChild("Pip" .. i);
            local v79;

            if v78 then
                v78.ImageColor3 = i <= math_floor_ret and Color3_fromRGB_ret4 or Color3_fromRGB_ret10;
                v79 = i;
            else
                v79 = i;
            end;
        end;
    end;

    p70.HitChars.Serpent = p71;
    p70:BindHit(Serpent:FindFirstChild("Hit"), "Serpent");
end;

function u40.UpdateSigil(p80, p81, p82) -- Line: 311
    -- upvalues: Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret10 (copy)
    local Sigil = p81:FindFirstChild("Sigil");

    if not Sigil then
        return;
    end;

    local Attribute = p82:GetAttribute("SigilMax");
    local Attribute2 = p82:GetAttribute("SigilMarks");
    local v83;

    if type(Attribute) == "number" then
        v83 = type(Attribute2) == "number";
    else
        v83 = false;
    end;

    Sigil.Visible = v83;

    if not Sigil.Visible then
        return;
    end;

    for i = 1, 2 do
        local v84 = i <= Attribute;
        local v85 = i <= Attribute2;
        local v86 = Sigil:FindFirstChild("Socket" .. i);
        local v87 = Sigil:FindFirstChild("Gem" .. i);
        local v88 = Sigil:FindFirstChild("Glyph" .. i);

        if v86 then
            v86.Visible = v84;
        end;

        if v87 then
            v87.Visible = v84;
            v87.ImageColor3 = v85 and Color3_fromRGB_ret7 or Color3_fromRGB_ret6;
        end;

        local v89;

        if v88 then
            v88.Visible = v84;
            v88.ImageColor3 = v85 and Color3_fromRGB_ret8 or Color3_fromRGB_ret9;
            v88.ImageTransparency = v85 and 0 or 0.55;
            v89 = i;
        else
            v89 = i;
        end;
    end;

    local Pips = Sigil.Pips;
    local v90;

    if Attribute2 > 0 then
        v90 = Sigil:FindFirstChild("Gem" .. math.min(Attribute2, 2));
    else
        v90 = false;
    end;

    Pips.Visible = v90 ~= nil;

    if v90 then
        Pips.Position = UDim2.fromOffset(v90.Position.X.Offset + v90.Size.X.Offset / 2, v90.Position.Y.Offset + v90.Size.Y.Offset / 2);
        local Attribute3 = p82:GetAttribute("AimRingSigil");
        local v91;

        if type(Attribute3) == "number" then
            local v92 = math.clamp(Attribute3, 0, 1) * 12 - 0.001;
            v91 = math.ceil(v92) or 0;
        else
            v91 = 0;
        end;

        for i = 1, 12 do
            local v93 = Pips:FindFirstChild("Pip" .. i);
            local v94;

            if v93 then
                v93.ImageColor3 = i <= v91 and Color3_fromRGB_ret3 or Color3_fromRGB_ret10;
                v94 = i;
            else
                v94 = i;
            end;
        end;
    end;
end;

function u40.TintEcho(p95, p96) -- Line: 357
    -- upvalues: Color3_fromRGB_ret (copy)
    local Vael = p95.Root.Vael;

    if p96 == (p95.EchoTinted == true) then
        return;
    end;

    p95.EchoTinted = p96;

    for _, v in { "Hood", "Antler", "Mask" } do
        local v97 = Vael:FindFirstChild(v);

        if v97 then
            if p96 then
                v97:SetAttribute("EchoBase", v97.ImageColor3);
                v97.ImageColor3 = v97.ImageColor3:Lerp(Color3_fromRGB_ret, 0.7);
            else
                local Attribute = v97:GetAttribute("EchoBase");

                if typeof(Attribute) == "Color3" then
                    v97.ImageColor3 = Attribute;
                end;
            end;
        end;
    end;
end;

function u40.UpdateSun(p98, p99) -- Line: 379
    -- upvalues: u1 (copy), Color3_fromRGB_ret2 (copy), u2 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret10 (copy), stampDread (copy)
    local Vael = p98.Root.Vael;
    local v100 = p99:GetAttribute("SunFed") == true;
    p98:TintEcho(true);
    local v101 = p99:GetAttribute("Health") or 0;
    local v102 = p99:GetAttribute("MaxHealth") or 1;
    local v103 = v101 / math.max(v102, 1);
    local math_clamp_ret = math.clamp(v103, 0, 1);

    if v100 then
        v101 = p99:GetAttribute("Shield") or 0;
        v102 = p99:GetAttribute("ShieldMax") or 1;
        local v104 = v101 / math.max(v102, 1);
        math_clamp_ret = math.clamp(v104, 0, 1);
    end;

    p98:SetFill(Vael, "Vael", math_clamp_ret);
    p98:Value(Vael, v101, v102);
    local Window = Vael.Window;
    local v105 = u1;
    local v106 = Window.Fill:FindFirstChildOfClass("UIGradient");

    if v106 then
        v106.Color = ColorSequence.new(v105[1], v105[2]);
    end;

    Window.Hatch.Visible = false;
    Vael.Seal.Visible = false;
    Vael.SealGlyph.Visible = false;
    Vael.Shackle.Visible = false;
    Vael.Stub.Visible = false;
    Vael.ShackleBroken.Visible = true;
    Vael.Slit.ImageColor3 = Color3_fromRGB_ret2;

    for i = 1, 3 do
        local v107 = Vael:FindFirstChild("Gem" .. i);
        local v108 = Vael:FindFirstChild("Socket" .. i);

        if v107 then
            v107.Visible = false;
        end;

        local v109;

        if v108 then
            v108.Visible = false;
            v109 = i;
        else
            v109 = i;
        end;
    end;

    local Ritual = Vael:FindFirstChild("Ritual");

    if Ritual then
        Ritual.Visible = true;

        for i = 1, 3 do
            local v110 = i;

            for _, v in { "Gem", "Socket" } do
                local v111 = Ritual:FindFirstChild(v .. v110);

                if v111 then
                    v111.Position = UDim2.fromOffset(u2[v110], v111.Position.Y.Offset);
                end;
            end;
        end;

        local Sigil = Ritual:FindFirstChild("Sigil");

        if Sigil then
            Sigil.Visible = false;
        end;

        local v112 = p99:GetAttribute("Knots") or "";
        local v113 = tostring(v112);
        local v114 = -1;
        local v115 = nil;

        for i = 1, 3 do
            local v116 = i <= #v113;
            local v117 = string.sub(v113, i, i) == "1";
            local v118 = Ritual:FindFirstChild("Gem" .. i);
            local v119 = Ritual:FindFirstChild("Socket" .. i);

            if v119 then
                v119.Visible = v116;
            end;

            if v118 then
                v118.Visible = v116;
                v118.ImageColor3 = v117 and Color3_fromRGB_ret2 or Color3_fromRGB_ret6;
            end;

            local Attribute = p99:GetAttribute("AimRingKnot" .. i);
            local v120;

            if v117 and (v118 and (type(Attribute) == "number" and v114 < Attribute)) then
                v115 = v118;
                v114 = Attribute;
                v120 = i;
            else
                v120 = i;
            end;
        end;

        local Pips = Ritual.Pips;
        local v121;

        if v115 == nil then
            v121 = false;
        else
            v121 = v114 > 0;
        end;

        Pips.Visible = v121;

        if v115 then
            Pips.Position = UDim2.fromOffset(v115.Position.X.Offset + v115.Size.X.Offset / 2, v115.Position.Y.Offset + v115.Size.Y.Offset / 2);
            local v122 = math.clamp(v114, 0, 1) * 12 - 0.001;
            local math_ceil_ret = math.ceil(v122);

            for i = 1, 12 do
                local v123 = Pips:FindFirstChild("Pip" .. i);
                local v124;

                if v123 then
                    v123.ImageColor3 = i <= math_ceil_ret and Color3_fromRGB_ret3 or Color3_fromRGB_ret10;
                    v124 = i;
                else
                    v124 = i;
                end;
            end;
        end;

        local v125 = p99:GetAttribute("Totality") or 0;
        Ritual.Rounds.Count.Text = tostring(v125);
        Ritual.Rounds.Count.TextColor3 = v125 <= 1 and Color3.fromRGB(255, 150, 160) or Color3.fromRGB(232, 222, 198);
    end;

    local Title = Vael.Title;
    local v126 = v100 and "Magister Vael" or "The Black Sun";
    Title.RichText = true;
    local v127 = Title.Parent and Title.Parent:FindFirstChild("Tell");

    if v127 then
        Title.Text = v126;
        v127.RichText = true;
        v127.Text = "";
    else
        Title.Text = v126 .. "";
    end;

    stampDread(Vael, Vael.Title, p99, false);
    p98.HitChars.Vael = p99;
    p98:BindHit(Vael:FindFirstChild("Hit"), "Vael");
end;

function u40.UpdateVael(p128, p129) -- Line: 466
    -- upvalues: u6 (copy), u5 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), u3 (copy), Color3_fromRGB_ret11 (copy), tellText (copy), stampDread (copy)
    local Vael = p128.Root.Vael;
    p128:TintEcho(false);
    local v130 = p129:GetAttribute("Health") or 0;
    local v131 = p129:GetAttribute("MaxHealth") or 1;
    local v132 = v130 / math.max(v131, 1);
    local math_clamp_ret = math.clamp(v132, 0, 1);
    p128:SetFill(Vael, "Vael", math_clamp_ret);
    p128:Value(Vael, v130, v131);
    local v133 = p129:GetAttribute("Unbound") == true;
    local Attribute = p129:GetAttribute("Ward");
    local Window = Vael.Window;
    local v134 = v133 and u6 or u5;
    local v135 = Window.Fill:FindFirstChildOfClass("UIGradient");

    if v135 then
        v135.Color = ColorSequence.new(v134[1], v134[2]);
    end;

    Window.Hatch.Visible = typeof(Attribute) == "number";

    if typeof(Attribute) == "number" then
        Window.Hatch.Size = UDim2.fromScale(math.min(Attribute, math_clamp_ret), 1);
    end;

    Vael.Seal.Visible = typeof(Attribute) == "number";
    Vael.SealGlyph.Visible = Vael.Seal.Visible;
    Vael.Shackle.Visible = not v133;
    Vael.Stub.Visible = not v133;
    Vael.ShackleBroken.Visible = v133;
    Vael.Slit.ImageColor3 = v133 and Color3_fromRGB_ret4 or Color3.fromRGB(176, 132, 255);
    local v136 = v133 and (p129:GetAttribute("Rebind") or 0) or 0;
    local Attribute2 = p129:GetAttribute("Walls");
    local v137 = not v133 and type(Attribute2) == "number";

    for i = 1, 3 do
        local v138 = Vael:FindFirstChild("Gem" .. i);

        if v138 then
            v138.ImageColor3 = i <= v136 and (v133 and Color3_fromRGB_ret4 or Color3_fromRGB_ret5) or Color3_fromRGB_ret6;
            v138.Visible = not v137;
        end;

        local v139 = Vael:FindFirstChild("Socket" .. i);
        local v140;

        if v139 then
            v139.Visible = not v137;
            v140 = i;
        else
            v140 = i;
        end;
    end;

    local Ritual = Vael:FindFirstChild("Ritual");

    if Ritual then
        Ritual.Visible = v137;

        if v137 then
            local v141 = os.clock() * 7;
            local v142 = (math.sin(v141) + 1) / 2;

            for i = 1, 3 do
                local v143 = Ritual:FindFirstChild("Gem" .. i);
                local v144 = Ritual:FindFirstChild("Socket" .. i);
                local v145 = i <= 2;
                local v146 = u3[i];

                if v144 then
                    v144.Visible = v145;
                    v144.Position = UDim2.fromOffset(v146, v144.Position.Y.Offset);
                end;

                local v147;

                if v143 then
                    v143.Visible = v145;
                    v143.Position = UDim2.fromOffset(v146, v143.Position.Y.Offset);
                    v143.ImageColor3 = i <= Attribute2 and (Attribute2 == 1 and Color3_fromRGB_ret11:Lerp(Color3_fromRGB_ret5, v142 * 0.5) or Color3_fromRGB_ret5) or Color3_fromRGB_ret6;
                    v147 = i;
                else
                    v147 = i;
                end;
            end;

            Ritual.Pips.Visible = false;
            local v148 = p129:GetAttribute("InsideRounds") or 5;
            Ritual.Rounds.Count.Text = tostring(v148);
            Ritual.Rounds.Count.TextColor3 = v148 <= 1 and Color3.fromRGB(255, 150, 160) or Color3.fromRGB(232, 222, 198);
            p128:UpdateSigil(Ritual, p129);
        end;
    end;

    local Title = Vael.Title;
    local v149 = v133 and "Magister Vael · Unbound" or "Magister Vael";
    Title.RichText = true;
    local v150 = Title.Parent and Title.Parent:FindFirstChild("Tell");

    if v150 then
        Title.Text = v149;
        v150.RichText = true;
        v150.Text = tellText(p129);
    else
        Title.Text = v149 .. tellText(p129);
    end;

    stampDread(Vael, Vael.Title, p129, false);
    p128.HitChars.Vael = p129;
    p128:BindHit(Vael:FindFirstChild("Hit"), "Vael");
end;

function u40.UpdateHouse(p151, p152) -- Line: 533
    -- upvalues: tagText (copy), stampDread (copy), u13 (copy), Color3_fromRGB_ret15 (copy), Color3_fromRGB_ret13 (copy), Color3_fromRGB_ret16 (copy), Color3_fromRGB_ret14 (copy), Color3_fromRGB_ret17 (copy)
    local House = p151.Root.House;
    local v153 = p152:GetAttribute("Name") or "";
    local v154 = p152:GetAttribute("Health") or 0;
    local v155 = p152:GetAttribute("MaxHealth") or 1;
    local v156 = v154 / math.max(v155, 1);
    local math_clamp_ret = math.clamp(v156, 0, 1);
    p151:SetFill(House, "House", math_clamp_ret);
    p151:SetWard(House.Window, p152, math_clamp_ret, v155, false);
    p151:HealthLabel(House.Value, p152, v154, v155);
    House.Title.Text = v153 .. tagText(p152);
    stampDread(House, House.Title, p152, false);
    local v157 = u13[v153];

    if v157 then
        v157 = v157.Zone == "HollowBelow";
    end;

    local v158 = v157 and Color3_fromRGB_ret15 or Color3_fromRGB_ret13;

    for _, child in House:GetChildren() do
        if child:IsA("ImageLabel") then
            if child.Name == "Trim" then
                child.ImageColor3 = v157 and Color3_fromRGB_ret16 or Color3_fromRGB_ret14;
            elseif child.Name == "Crown" then
                child.ImageColor3 = p151:DomainColour() or Color3_fromRGB_ret17;
            else
                child.ImageColor3 = v158;
            end;
        end;
    end;

    p151.HitChars.House = p152;
    p151:BindHit(House.Hit, "House");
    p151:RenderStatuses(House.Statuses, p152, "House");
    p151:HideCard(p152);
    p151:HideOverhead(p152);
end;

function u40.PaintSide(p159, p160, p161) -- Line: 563
    -- upvalues: Color3_fromRGB_ret18 (copy)
    for _, descendant in p160:GetDescendants() do
        if descendant:IsA("ImageLabel") then
            local Attribute = descendant:GetAttribute("Base");

            if typeof(Attribute) == "Color3" then
                if p161 then
                    Attribute = Attribute:Lerp(Color3_fromRGB_ret18, 0.6) or Attribute;
                end;

                descendant.ImageColor3 = Attribute;
            end;
        end;
    end;
end;

function u40.DimGlows(p162, p163) -- Line: 574
    -- upvalues: Color3_fromRGB_ret19 (copy)
    for _, v in { "Eye", "Glow", "Blight" } do
        local v164 = p163:FindFirstChild(v);

        if v164 then
            v164.ImageColor3 = Color3_fromRGB_ret19;
        end;
    end;
end;

function u40.UpdateGroveSide(p165, p166, p167, p168, p169, p170) -- Line: 583
    -- upvalues: HttpService (copy), tagText (copy), stampDread (copy)
    local Window = p166.Window;
    p165:PaintSide(p166, p167 == nil);
    Window.Crack.Visible = p167 == nil;

    if not p167 then
        p165:SetFill(p166, p168, 0);
        Window.Ward.Visible = false;
        Window.Plates.Visible = false;
        p166.Value.Text = "";
        p166.Title.Text = p170;
        p166.Title.TextTransparency = 0.45;
        local _ = p166.Title;
        local DreadMark = p166:FindFirstChild("DreadMark");

        if DreadMark then
            DreadMark.Visible = false;
        end;

        p165:DimGlows(p166);
        p165.HitChars[p168] = nil;
        p165:RenderStatuses(p166.Statuses, nil, p168);

        return;
    end;

    p166.Title.TextTransparency = 0;
    local v171 = p167:GetAttribute("Health") or 0;
    local v172 = p167:GetAttribute("MaxHealth") or 1;
    local v173 = v171 / math.max(v172, 1);
    local math_clamp_ret = math.clamp(v173, 0, 1);
    local v174 = p167:GetAttribute("GroveDormant") == true;
    p165:SetFill(p166, p168, v174 and 0 or math_clamp_ret, p165.Shown[p168] == 0 and 1.4 or nil);
    p165:SetWard(Window, p167, math_clamp_ret, v172, p169);
    local Plates = Window.Plates;
    local v175;

    if p167 then
        v175 = p167:GetAttribute("Effects");
    else
        v175 = p167;
    end;

    local v176;

    if type(v175) == "string" and v175 ~= "" then
        local v177;
        v176, v177 = pcall(HttpService.JSONDecode, HttpService, v175);

        if v176 then
            if type(v177) == "table" then
                v176 = v177.Barkward ~= nil;
            else
                v176 = false;
            end;
        end;
    else
        v176 = false;
    end;

    Plates.Visible = v176;

    if v174 then
        p166.Value.Text = "";
        p165:DimGlows(p166);
    else
        p165:HealthLabel(p166.Value, p167, v171, v172);
    end;

    p166.Title.Text = p170 .. tagText(p167);
    local v178 = stampDread(p166, p166.Title, p167, p169);
    local Statuses = p166:FindFirstChild("Statuses");

    if Statuses then
        local Offset = p166.Title.Position.X.Offset;
        local Title = p166.Title;
        local v179 = Title.AbsoluteSize.X / math.max(Title.Size.X.Offset, 1);
        local v180 = (v179 <= 0 and 0 or Title.TextBounds.X / v179) + v178;
        Statuses.Position = UDim2.fromOffset(p169 and math.round(Offset - v180 - 10) or math.round(Offset + v180 + 10), -36);
    end;

    p165.HitChars[p168] = p167;
    p165:BindHit(p166.Hit, p168);
    p165:RenderStatuses(p166.Statuses, p167, p168);
    p165:HideCard(p167);
    p165:HideOverhead(p167);
end;

function u40.UpdateGrove(p181, p182, p183) -- Line: 628
    -- upvalues: u12 (copy), u4 (copy), Color3_fromRGB_ret21 (copy), Color3_fromRGB_ret22 (copy), Color3_fromRGB_ret20 (copy)
    local Grove = p181.Root.Grove;
    p181:UpdateGroveSide(Grove.Monarch, p182, "Monarch", false, "Hollow Monarch");
    p181:UpdateGroveSide(Grove.Colossus, p183, "Colossus", true, "Blightroot Colossus");
    local v184;

    if p182 == nil then
        v184 = false;
    else
        v184 = p183 == nil;
    end;

    if p182 then
        local v185 = v184 and u12 or u4;
        local v186 = Grove.Monarch.Window.Fill:FindFirstChildOfClass("UIGradient");

        if v186 then
            v186.Color = ColorSequence.new(v185[1], v185[2]);
        end;

        if v184 and p182:GetAttribute("GroveDormant") ~= true then
            Grove.Monarch.Glow.ImageColor3 = Color3_fromRGB_ret21;
            Grove.Monarch.Eye.ImageColor3 = Color3_fromRGB_ret22;
        end;
    end;

    Grove.Colossus.Roots.Visible = false;
    local v187;

    if p183 and p183:GetAttribute("Rearing") == true then
        v187 = p183:GetAttribute("Topple") or nil;
    else
        v187 = nil;
    end;

    local Topple = Grove.Colossus.Topple;
    Topple.Visible = typeof(v187) == "number";

    if typeof(v187) == "number" then
        Topple.Fill.Size = UDim2.new(math.clamp(v187, 0, 1), 0, 1, -2);
    end;

    Grove.Seed.ImageColor3 = p181:DomainColour() or Color3_fromRGB_ret20;
end;

function u40.FindPair(p188) -- Line: 650
    -- upvalues: u9 (copy), find (copy)
    for _, v in u9 do
        local v189 = find(nil, v.Left);
        local v190 = find(nil, v.Right);

        if v189 then
            p188.PairSeen[v.Left] = true;
        end;

        if v190 then
            p188.PairSeen[v.Right] = true;
        end;

        if (v189 or v190) and (p188.PairSeen[v.Left] and p188.PairSeen[v.Right]) then
            return v, v189, v190;
        end;
    end;

    return nil;
end;

function u40.PairArt(p191, p192) -- Line: 666
    local v193 = p192:GetAttribute("Art") or 1;

    if p191.PairArtShown == v193 then
        return;
    end;

    p191.PairArtShown = v193;

    for _, v in { p192.Left, p192.Right } do
        local v194 = v;

        for _, v2 in { "Head", "Glow" } do
            local v195 = v194:FindFirstChild(v2);
            local v196;

            if v195 then
                v196 = v195:GetAttribute("Option" .. v193);
            else
                v196 = v195;
            end;

            if type(v196) == "string" then
                v195.Image = v196;
            end;

            local v197;

            if v195 then
                v197 = v195:GetAttribute("Frame" .. v193);
            else
                v197 = v195;
            end;

            if typeof(v197) == "Rect" then
                v195.Position = UDim2.fromOffset(v197.Min.X, v197.Min.Y);
                v195.Size = UDim2.fromOffset(v197.Width, v197.Height);
            end;
        end;
    end;
end;

function u40.UpdatePairSide(p198, p199, p200, p201, p202, p203) -- Line: 688
    -- upvalues: tagText (copy), stampDread (copy)
    local Window = p199.Window;
    p198:PaintSide(p199, p200 == nil);
    Window.Crack.Visible = p200 == nil;

    if not p200 then
        p198:SetFill(p199, p201, 0);
        Window.Ward.Visible = false;
        p199.Value.Text = "";
        p199.Title.Text = p203;
        p199.Title.TextTransparency = 0.45;
        local _ = p199.Title;
        local DreadMark = p199:FindFirstChild("DreadMark");

        if DreadMark then
            DreadMark.Visible = false;
        end;

        p198:DimGlows(p199);
        p198.HitChars[p201] = nil;
        p198:RenderStatuses(p199.Statuses, nil, p201);

        return;
    end;

    p199.Title.TextTransparency = 0;
    local v204 = p200:GetAttribute("Health") or 0;
    local v205 = p200:GetAttribute("MaxHealth") or 1;
    local v206 = v204 / math.max(v205, 1);
    local math_clamp_ret = math.clamp(v206, 0, 1);
    p198:SetFill(p199, p201, math_clamp_ret);
    p198:SetWard(Window, p200, math_clamp_ret, v205, p202);
    p198:HealthLabel(p199.Value, p200, v204, v205);
    p199.Title.Text = p203 .. tagText(p200);
    local v207 = stampDread(p199, p199.Title, p200, p202);
    local Statuses = p199:FindFirstChild("Statuses");

    if Statuses then
        local Offset = p199.Title.Position.X.Offset;
        local Title = p199.Title;
        local v208 = Title.AbsoluteSize.X / math.max(Title.Size.X.Offset, 1);
        local v209 = (v208 <= 0 and 0 or Title.TextBounds.X / v208) + v207;
        Statuses.Position = UDim2.fromOffset(p202 and math.round(Offset - v209 - 10) or math.round(Offset + v209 + 10), -36);
    end;

    p198.HitChars[p201] = p200;
    p198:BindHit(p199.Hit, p201);
    p198:RenderStatuses(p199.Statuses, p200, p201);
    p198:HideCard(p200);
    p198:HideOverhead(p200);
end;

function u40.UpdatePair(p210, p211, p212, p213) -- Line: 724
    -- upvalues: u4 (copy), HttpService (copy), Color3_fromRGB_ret12 (copy), u10 (copy)
    local Pair = p210.Root.Pair;
    p210:PairArt(Pair);
    p210:UpdatePairSide(Pair.Left, p212, "PairLeft", false, p211.Left);
    p210:UpdatePairSide(Pair.Right, p213, "PairRight", true, p211.Right);

    if p212 then
        local v214 = u4;
        local v215 = Pair.Left.Window.Fill:FindFirstChildOfClass("UIGradient");

        if v215 then
            v215.Color = ColorSequence.new(v214[1], v214[2]);
        end;

        local v216;

        if p212 then
            v216 = p212:GetAttribute("Effects");
        else
            v216 = p212;
        end;

        local v217;

        if type(v216) == "string" and v216 ~= "" then
            local v218;
            v217, v218 = pcall(HttpService.JSONDecode, HttpService, v216);

            if v217 then
                if type(v218) == "table" then
                    v217 = v218.TitheTaken ~= nil;
                else
                    v217 = false;
                end;
            end;
        else
            v217 = false;
        end;

        if v217 then
            Pair.Left.Glow.ImageColor3 = Color3_fromRGB_ret12;
        else
            local v219;

            if p212 then
                v219 = p212:GetAttribute("Effects");
            else
                v219 = p212;
            end;

            local v220;

            if type(v219) == "string" and v219 ~= "" then
                local v221;
                v220, v221 = pcall(HttpService.JSONDecode, HttpService, v219);

                if v220 then
                    if type(v221) == "table" then
                        v220 = v221.AltarBroken ~= nil;
                    else
                        v220 = false;
                    end;
                end;
            else
                v220 = false;
            end;

            if v220 then
                Pair.Left.Glow.ImageColor3 = Color3_fromRGB_ret12;
            end;
        end;
    end;

    if p213 then
        local v222;

        if p212 == nil or p213:GetAttribute("Unleashed") == true then
            v222 = true;
        else
            local v223;

            if p213 then
                v223 = p213:GetAttribute("Effects");
            else
                v223 = p213;
            end;

            if type(v223) == "string" and v223 ~= "" then
                local v224;
                v222, v224 = pcall(HttpService.JSONDecode, HttpService, v223);

                if v222 then
                    if type(v224) == "table" then
                        v222 = v224.Unleashed ~= nil;
                    else
                        v222 = false;
                    end;
                end;
            else
                v222 = false;
            end;
        end;

        local v225 = v222 and u10 or u4;
        local v226 = Pair.Right.Window.Fill:FindFirstChildOfClass("UIGradient");

        if v226 then
            v226.Color = ColorSequence.new(v225[1], v225[2]);
        end;

        if v222 then
            Pair.Right.Glow.ImageColor3 = Color3_fromRGB_ret12;
        end;
    end;

    p210:UpdateIntent(p212, p213);
end;

function u40.Dock(p227, p228) -- Line: 745
    local Vitals = p227.Vitals;

    if not Vitals then
        return;
    end;

    local LintelFront = Vitals:FindFirstChild("LintelFront");

    if LintelFront then
        LintelFront.Visible = p228;
    end;

    local Lintel = Vitals:FindFirstChild("Lintel");

    if Lintel then
        Lintel.Visible = not p228;
    end;

    local Pet = Vitals:FindFirstChild("Pet");

    if Pet and p227.PetHome then
        Pet.Position = p228 and p227.PetHome + UDim2.fromOffset(0, -90) or p227.PetHome;
    end;

    p227.Handler:PlaceDeckHint(Vitals.Parent);
end;

function u40.Flow(p229, p230, p231) -- Line: 765
    -- upvalues: u7 (copy)
    local Flow = p230:FindFirstChild("Flow");

    if not Flow then
        return;
    end;

    local v232 = p230:FindFirstChildOfClass("UIGradient");

    if v232 and p229.FlowColours[p230] ~= v232.Color then
        p229.FlowColours[p230] = v232.Color;
        local Keypoints = v232.Color.Keypoints;
        local Value = Keypoints[#Keypoints].Value;
        local v233 = Keypoints[1].Value:Lerp(Color3.new(1, 1, 1), 0.55);
        Flow.Shade.ImageColor3 = Color3.new(Value.R * 0.45, Value.G * 0.45, Value.B * 0.45);
        Flow.Drift.ImageColor3 = v233;
        Flow.Light.ImageColor3 = v233;
    end;

    local v234 = p230.AnchorPoint.X > 0.5;

    for i, v in u7 do
        local v235 = Flow:FindFirstChild(i);

        if v235 then
            local math_round_ret = math.round(p231 * v % 240);
            v235.Position = UDim2.fromOffset(v234 and math_round_ret - 240 or -math_round_ret, 0);
        end;
    end;
end;

function u40.Impact(p236, p237) -- Line: 790
    -- upvalues: TweenService (copy)
    local Flash = p237:FindFirstChild("Flash");

    if Flash then
        Flash.BackgroundTransparency = 0.2;
        TweenService:Create(Flash, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 1
        }):Play();
    end;
end;

function u40.GroupFor(p238, p239) -- Line: 798
    if p239 == "Monarch" or p239 == "Colossus" then
        return p238.Root.Grove[p239];
    end;

    if p239 ~= "PairLeft" and p239 ~= "PairRight" then
        return p238.Root:FindFirstChild(p239);
    end;

    local Pair = p238.Root:FindFirstChild("Pair");

    if Pair then
        Pair = Pair[p239 == "PairLeft" and "Left" or "Right"];
    end;

    return Pair;
end;

function u40.StartIntro(p240, p241) -- Line: 809
    -- upvalues: u8 (copy)
    p240.Intro = {
        Start = os.clock()
    };
    p240.IntroUntil = os.clock() + 1.75;

    for _, v in u8[p241] or {} do
        local v242 = p240:GroupFor(v);

        if v242 then
            v242 = v242:FindFirstChild("Window");
        end;

        if v242 then
            v242.Fill.Size = UDim2.fromScale(0, 1);
            v242.Chip.Size = UDim2.fromScale(0, 1);
            p240.Shown[v] = 0;
        end;
    end;

    local Sounds = p240.Root:FindFirstChild("Sounds");

    if Sounds then
        Sounds = Sounds:FindFirstChild("Thud");
    end;

    if Sounds then
        Sounds:Play();
    end;
end;

function u40.Animate(p243, p244) -- Line: 828
    -- upvalues: u8 (copy)
    if not (p243.Root and p243.Mode) then
        return;
    end;

    if p243.Intro and p244 - p243.Intro.Start >= 1.75 then
        p243.Intro = nil;
    end;

    local v245 = math.sin(p244 * 6) * 0.5 + 0.5;
    p243:AnimateScale(p244);

    for _, v in u8[p243.Mode] or {} do
        local v246 = p243:GroupFor(v);
        local v247 = v246 and v246:FindFirstChild("Window") and v246.Window:FindFirstChild("Fill");

        if v247 then
            p243:Flow(v247, p244);
            local Pulse = v247:FindFirstChild("Pulse");

            if Pulse then
                local v248 = p243.Shown[v] or 1;
                Pulse.BackgroundTransparency = v248 > 0 and (v248 < 0.3 and not p243.Intro) and (1 - v245 * 0.4 or 1) or 1;
            end;
        end;
    end;
end;

function u40.RenderStatuses(p249, p250, p251, p252) -- Line: 851
    local v253;

    if p250 then
        v253 = p250:FindFirstChild("Status");
    else
        v253 = p250;
    end;

    if not v253 then
        return;
    end;

    local v254 = p251 and (p251:GetAttribute("Effects") or "") or "";

    if p249.StatusChar[p252] == p251 and p249.StatusStamp[p252] == v254 then
        return;
    end;

    p249.StatusChar[p252] = p251;
    p249.StatusStamp[p252] = v254;

    if p251 and (p249.Handler and p249.Handler.RenderStatus) then
        p249.Handler:RenderStatus(p250, p251);

        return;
    end;

    for _, child in v253:GetChildren() do
        if child:IsA("GuiButton") then
            child:Destroy();
        end;
    end;
end;

function u40.SetWard(p255, p256, p257, p258, p259, p260) -- Line: 873
    if p256 then
        p256 = p256:FindFirstChild("Ward");
    end;

    if not p256 then
        return;
    end;

    local v261 = (p255.Handler and (p255.Handler.GetWard and p255.Handler:GetWard(p257)) or 0) / math.max(p259, 1);
    local math_max_ret = math.max(1 - p258, 0);
    local math_clamp_ret = math.clamp(v261, 0, math_max_ret);
    p256.Visible = math_clamp_ret > 0.001;
    p256.AnchorPoint = Vector2.new(p260 and 1 or 0, 0);

    if p260 then
        p258 = 1 - p258 or p258;
    end;

    p256.Position = UDim2.fromScale(p258, 0);
    p256.Size = UDim2.fromScale(math_clamp_ret, 1);
end;

function u40.HealthLabel(p262, p263, p264, p265, p266) -- Line: 886
    if not p263 then
        return;
    end;

    if p262.Handler and p262.Handler.HealthText then
        p263.Text = p262.Handler:HealthText(p265, p266, p264);

        return;
    end;

    p263.Text = math.round(p265) .. " / " .. math.round(p266);
end;

function u40.DomainColour(p267) -- Line: 897
    -- upvalues: ReplicatedStorage (copy), success (copy), result (copy)
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");

    if GameFolder then
        GameFolder = GameFolder:GetAttribute("Domain");
    end;

    local v268 = success;

    if v268 then
        if type(result) == "table" then
            v268 = result.Kinds;
        else
            v268 = false;
        end;
    end;

    if GameFolder then
        if v268 then
            v268 = v268[GameFolder];
        end;
    else
        v268 = GameFolder;
    end;

    return v268 and v268.Colour or nil;
end;

function u40.BindHit(u269, p270, u271) -- Line: 905
    if not p270 then
        return;
    end;

    u269.HitButtons = u269.HitButtons or {};
    u269.HitButtons[u271] = p270;

    if u269.Bound[p270] then
        return;
    end;

    u269.Bound[p270] = true;
    p270.Selectable = false;
    local Handler = u269.Handler;
    p270.Activated:Connect(function() -- Line: 917
        -- upvalues: u269 (copy), u271 (copy), Handler (copy)
        local v272 = u269.HitChars[u271];

        if not (v272 and Handler) then
            return;
        end;

        local v273 = Handler.CombatCards and Handler.CombatCards[v272];

        if v273 then
            v273 = v273:GetAttribute("FoeOrder");
        end;

        if v273 and Handler:TargetFoe(v273) then
            return;
        end;

        Handler:TargetInfo(true, v272);
    end);
    p270.MouseEnter:Connect(function() -- Line: 929
        -- upvalues: u269 (copy), u271 (copy), Handler (copy)
        local v274 = u269.HitChars[u271];

        if not (v274 and (Handler and Handler.PlayerClient)) then
            return;
        end;

        Handler:PlayTargetHover(v274);
        Handler.HoveredFoe = v274;
        Handler.PlayerClient.MouseSelection = false;
        Handler.PlayerClient.SelectionHighlight.Adornee = v274;
        Handler:RefreshTargetHighlights();
    end);
    p270.MouseLeave:Connect(function() -- Line: 940
        -- upvalues: Handler (copy), u269 (copy), u271 (copy)
        if not (Handler and Handler.PlayerClient) then
            return;
        end;

        if Handler.HoveredFoe == u269.HitChars[u271] then
            Handler.HoveredFoe = nil;
        end;

        Handler.PlayerClient.MouseSelection = true;
        Handler.PlayerClient.SelectionHighlight.Adornee = nil;
        Handler:RefreshTargetHighlights();
    end);
end;

local function hasLanterns() -- Line: 953
    local Enemies = workspace:FindFirstChild("Enemies");

    for _, v in ipairs(Enemies and Enemies:GetChildren() or {}) do
        if v:GetAttribute("Lanternbound") == true and (v:GetAttribute("Health") or 0) > 0 then
            return true;
        end;
    end;

    return false;
end;

function u40.HideCard(p275, p276) -- Line: 963
    local v277 = p275.Handler and p275.Handler.CombatCards and p275.Handler.CombatCards[p276];

    if v277 and v277.Visible then
        v277.Visible = false;
        p275.HiddenCards[v277] = true;
    end;
end;

function u40.RestoreCards(p278) -- Line: 971
    for i in p278.HiddenCards do
        if i.Parent then
            i.Visible = true;
        end;
    end;

    p278.HiddenCards = {};
end;

function u40.HideOverhead(p279, p280) -- Line: 980
    if p280 then
        p280 = p280:FindFirstChild("HumanoidRootPart");
    end;

    if p280 then
        p280 = p280:FindFirstChild("OverheadUI");
    end;

    if p280 and p280.Enabled then
        p280.Enabled = false;
    end;
end;

function u40.IntentTimeText(p281, p282) -- Line: 988
    local v283 = p282:GetAttribute("IntentTurns") or 0;
    local Attribute = p282:GetAttribute("Intent");
    local v284;

    if v283 <= 0 then
        v284 = "READY";
    elseif Attribute == "KeeperTitheRite" then
        v284 = v283 == 1 and "NEXT ROUND" or "IN " .. v283 .. " ROUNDS";
    else
        v284 = v283 == 1 and "NEXT TURN" or "IN " .. v283 .. " TURNS";
    end;

    local Attribute2 = p282:GetAttribute("IntentTarget");

    if type(Attribute2) == "string" and Attribute2 ~= "" then
        v284 = v284 .. "  ·  ON " .. string.upper(Attribute2);
    end;

    return v284;
end;

function u40.IntentLine(p285, p286) -- Line: 1006
    -- upvalues: u16 (copy), u15 (copy)
    local Attribute = p286:GetAttribute("Intent");
    local v287 = p286:GetAttribute("IntentNeed") or 1;

    if u16[Attribute] and v287 <= 1 then
        return u16[Attribute];
    end;

    local v288 = u15[Attribute] or "";

    if v288:find("%%d") then
        return string.format(v288, v287);
    end;

    return v288;
end;

function u40.IntentPreview(p289) -- Line: 1019
    local Handler = p289.Handler;
    local v290 = Handler and Handler.MainUI and Handler.MainUI.UI;

    if v290 then
        v290 = v290:FindFirstChild("StatusPreview");
    end;

    return v290;
end;

function u40.ShowIntentPreview(p291, p292, p293, p294, p295, u296) -- Line: 1025
    -- upvalues: Color3_fromRGB_ret23 (copy), Color3_fromRGB_ret26 (copy)
    local Handler = p291.Handler;
    local u297 = p291:IntentPreview();

    if not (u297 and u297:FindFirstChild("Body")) then
        return;
    end;

    local Body = u297.Body;
    local Head = Body.Head;
    local Color3_new_ret = Color3.new(1, 1, 1);
    local v298;

    if type(p294) == "string" then
        v298 = p294 ~= "";
    else
        v298 = false;
    end;

    Head.Info.Title.Text = p292;
    Head.Info.Title.TextColor3 = Color3_fromRGB_ret23:Lerp(Color3_new_ret, 0.35);
    Head.Info.Kind.Text = p293 or "";
    Head.Info.Kind.TextColor3 = Color3_fromRGB_ret26;
    u297.Band.BackgroundColor3 = Color3_fromRGB_ret23;
    u297.TopLine.BackgroundColor3 = Color3_fromRGB_ret23;
    Head.Socket.ImageColor3 = Color3_fromRGB_ret23:Lerp(Color3_new_ret, 0.45);
    Head.Socket.Icon.Image = v298 and p294 and p294 or "";
    Head.Socket.Icon.Visible = v298;
    Head.Socket.Monogram.Visible = not v298;
    Head.Socket.Monogram.Text = Handler.GetSkillMonogram and (Handler:GetSkillMonogram(p292) or "") or "";
    Body.Facts.Visible = false;
    Body.Description.Text = p295 or "";
    Handler.StatusPreviewEffect = "Intent";
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v299 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1920, 1080);
    local Scale = u297.Scale;
    local math_min_ret = math.min(v299.X / 1920, v299.Y / 1080);
    Scale.Scale = math.clamp(math_min_ret, 0.62, 1.15);
    u297.Visible = true;

    local function place() -- Line: 1053
        -- upvalues: Handler (copy), u297 (copy), u296 (copy)
        if Handler.SizeSkillPreview then
            Handler:SizeSkillPreview(u297);
        end;

        if Handler.PositionPreview then
            Handler:PositionPreview(u297, u296);
        end;
    end;

    if Handler.SizeSkillPreview then
        Handler:SizeSkillPreview(u297);
    end;

    if Handler.PositionPreview then
        Handler:PositionPreview(u297, u296);
    end;

    task.defer(function() -- Line: 1062
        -- upvalues: u297 (copy), Handler (copy), u296 (copy)
        if u297.Visible and Handler.StatusPreviewEffect == "Intent" then
            if Handler.SizeSkillPreview then
                Handler:SizeSkillPreview(u297);
            end;

            if Handler.PositionPreview then
                Handler:PositionPreview(u297, u296);
            end;
        end;
    end);
end;

function u40.HideIntentPreview(p300) -- Line: 1069
    local Handler = p300.Handler;

    if Handler and (Handler.StatusPreviewEffect == "Intent" and Handler.HideStatusPreview) then
        Handler:HideStatusPreview();
    end;
end;

function u40.IntentInfo(p301, p302) -- Line: 1076
    -- upvalues: success2 (copy), result2 (copy)
    if p302.Name == "ScaleLeft" or p302.Name == "ScaleRight" then
        return "Tithe Scales", p301.ScaleGapText, nil, "Every hit tips the scales toward the boss it lands on. If they tip, the pair gains a Tithe.";
    end;

    local v303 = p301.IntentChars[p302];
    local v304;

    if v303 then
        v304 = v303:GetAttribute("Intent");
    else
        v304 = v303;
    end;

    if not v304 then
        return nil;
    end;

    local v305 = success2 and result2[v304];

    if v305 then
        v304 = v305.Name or v304;
    end;

    local v306 = p301:IntentTimeText(v303);

    if v305 then
        v305 = v305.Image;
    end;

    return v304, v306, v305, p301:IntentLine(v303);
end;

function u40.BindIntent(u307, u308) -- Line: 1089
    if u307.IntentBound[u308] then
        return;
    end;

    u307.IntentBound[u308] = true;
    u308.MouseEnter:Connect(function() -- Line: 1094, Name: show
        -- upvalues: u307 (copy), u308 (copy)
        local v309, v310, v311, v312 = u307:IntentInfo(u308);

        if v309 then
            u307:ShowIntentPreview(v309, v310, v311, v312, u308);
        end;
    end);
    u308.MouseLeave:Connect(function() -- Line: 1101
        -- upvalues: u307 (copy)
        u307:HideIntentPreview();
    end);
    u308.Activated:Connect(function() -- Line: 1104
        -- upvalues: u307 (copy), u308 (copy)
        local v313 = u307:IntentPreview();

        if v313 and (v313.Visible and u307.Handler.StatusPreviewEffect == "Intent") then
            u307:HideIntentPreview();

            return;
        end;

        local v314, v315, v316, v317 = u307:IntentInfo(u308);

        if v314 then
            u307:ShowIntentPreview(v314, v315, v316, v317, u308);
        end;
    end);
end;

function u40.UpdateTag(p318, p319, p320) -- Line: 1114
    -- upvalues: success2 (copy), result2 (copy), Color3_fromRGB_ret23 (copy), Color3_fromRGB_ret24 (copy), u14 (copy), Color3_fromRGB_ret26 (copy), Color3_fromRGB_ret25 (copy)
    local v321;

    if p320 then
        v321 = p320:GetAttribute("Intent");
    else
        v321 = p320;
    end;

    p318.IntentChars[p319] = p320;
    p318:BindIntent(p319);

    if p319.Visible ~= (v321 ~= nil) then
        p319.Visible = v321 ~= nil;

        if not v321 then
            p318:HideIntentPreview();
        end;
    end;

    if not v321 then
        return;
    end;

    local v322 = success2 and result2[v321];
    p319.Icon.Image = v322 and v322.Image or "";
    local v323 = p320:GetAttribute("IntentTurns") or 0;
    local v324 = p319.Pips:FindFirstChild("Pip" .. 1);

    if v324 then
        v324.ImageColor3 = v323 >= 1 and Color3_fromRGB_ret23 or Color3_fromRGB_ret24;
    end;

    local v325 = p319.Pips:FindFirstChild("Pip" .. 2);

    if v325 then
        v325.ImageColor3 = v323 >= 2 and Color3_fromRGB_ret23 or Color3_fromRGB_ret24;
    end;

    local v326 = p319.Pips:FindFirstChild("Pip" .. 3);

    if v326 then
        v326.ImageColor3 = v323 >= 3 and Color3_fromRGB_ret23 or Color3_fromRGB_ret24;
    end;

    local Attribute = p320:GetAttribute("IntentAnswer");
    local v327 = u14[Attribute];
    local v328 = Attribute == "Strikes";
    local v329;

    if v328 then
        local v330 = p320:GetAttribute("IntentNeed") or 1;
        v329 = math.clamp(v330, 1, 4) or 1;
    else
        v329 = 1;
    end;

    local v331 = p320:GetAttribute("IntentStruck") or 0;

    for i = 1, 4 do
        local v332 = p319.Answer:FindFirstChild("Glyph" .. i);
        local v333;

        if v332 then
            local v334;

            if v327 == nil then
                v334 = false;
            else
                v334 = i <= v329;
            end;

            v332.Visible = v334;

            if v328 then
                v332.ImageRectOffset = Vector2.new(15, 0);
                v332.ImageRectSize = Vector2.new(6, 11);
                v332.Size = UDim2.fromOffset(12, 22);
            else
                v332.ImageRectOffset = Vector2.new((v327 or 0) * 12, 0);
                v332.ImageRectSize = Vector2.new(12, 11);
                v332.Size = UDim2.fromOffset(24, 22);
            end;

            v332.ImageColor3 = v328 and i <= v331 and Color3_fromRGB_ret26 or Color3_fromRGB_ret25;
            v333 = i;
        else
            v333 = i;
        end;
    end;
end;

function u40.UpdateIntent(p335, p336, p337) -- Line: 1159
    local Intent = p335.Root:FindFirstChild("Intent");

    if not Intent then
        return;
    end;

    p335:UpdateTag(Intent.Left, p336);
    p335:UpdateTag(Intent.Right, p337);
    local v338 = p336 or p337;
    local v339;

    if v338 then
        v339 = v338:GetAttribute("TitheScale");
    else
        v339 = v338;
    end;

    local v340 = v338 and (v338:GetAttribute("TitheScaleTips") or 0) or 0;

    for _, v in { "ScaleLeft", "ScaleRight" } do
        local v341 = Intent:FindFirstChild(v);

        if v341 then
            p335:BindIntent(v341);
            v341.Visible = type(v339) == "number";
        end;
    end;

    if type(v339) ~= "number" then
        p335.ScaleTarget = 0;
        p335.ScaleTips = nil;

        return;
    end;

    if p335.ScaleTips and p335.ScaleTips < v340 then
        p335.ScaleTipUntil = os.clock() + 0.9;
        p335.ScaleTipSide = (p335.ScaleShown or 0) >= 0 and 1 or -1;
    end;

    p335.ScaleTips = v340;
    p335.ScaleTarget = v339;
    local Attribute = v338:GetAttribute("TitheScaleGap");
    p335.ScaleGapText = Attribute and "TIPS AT " .. math.round(Attribute) .. "% APART" or "";
end;

function u40.AnimateScale(p342, p343) -- Line: 1191
    -- upvalues: Color3_fromRGB_ret27 (copy), Color3_fromRGB_ret28 (copy), Color3_fromRGB_ret24 (copy), Color3_fromRGB_ret30 (copy), Color3_fromRGB_ret29 (copy), Color3_fromRGB_ret25 (copy)
    local Intent = p342.Root:FindFirstChild("Intent");
    local v344;

    if Intent then
        v344 = Intent:FindFirstChild("ScaleLeft");
    else
        v344 = Intent;
    end;

    if Intent then
        Intent = Intent:FindFirstChild("ScaleRight");
    end;

    local v345 = p342.ScaleClock or p343;
    p342.ScaleClock = p343;

    if not (v344 and (Intent and v344.Visible)) then
        return;
    end;

    local math_min_ret = math.min(p343 - v345, 0.1);
    local v346 = p342.ScaleShown or 0;
    local v347 = v346 + ((p342.ScaleTarget or 0) - v346) * math.min(1, math_min_ret * 6);
    p342.ScaleShown = v347;
    local v348 = p342.ScaleTipUntil and p343 < p342.ScaleTipUntil;
    local v349 = math.abs(v347) * 4;
    local math_round_ret = math.round(v349);
    local math_clamp_ret = math.clamp(math_round_ret, 0, 4);
    local v350 = math.abs(v347) >= 0.75;
    local v351 = v347 >= 0 and 1 or -1;

    for _, v in {
        { v344, 1, Color3_fromRGB_ret27 },
        { Intent, -1, Color3_fromRGB_ret28 }
    } do
        local v352 = v[1];
        local v353 = v[2];
        local v354 = v[3];
        local Pips = v352:FindFirstChild("Pips");

        for i = 1, 4 do
            local v355;

            if Pips then
                v355 = Pips:FindFirstChild("Pip" .. i);
            else
                v355 = Pips;
            end;

            local v356;

            if v355 then
                local v357 = Color3_fromRGB_ret24;

                if v348 then
                    v357 = p342.ScaleTipSide == v353 and Color3_fromRGB_ret30 or Color3_fromRGB_ret24;
                elseif v351 == v353 and i <= math_clamp_ret then
                    if v350 then
                        v357 = Color3_fromRGB_ret29 or v354;
                    else
                        v357 = v354;
                    end;
                end;

                v355.ImageColor3 = v357;
                v356 = i;
            else
                v356 = i;
            end;
        end;

        local Icon = v352:FindFirstChild("Icon");

        if Icon then
            local v358;

            if v351 == v353 and math_clamp_ret > 0 then
                if v350 then
                    v354 = Color3_fromRGB_ret29 or v354;
                end;

                v358 = v354:Lerp(Color3_fromRGB_ret25, 0.35) or Color3_fromRGB_ret25;
            else
                v358 = Color3_fromRGB_ret25;
            end;

            Icon.ImageColor3 = v358;
        end;
    end;
end;

function u40.Update(p359) -- Line: 1230
    -- upvalues: find (copy), findHouseBoss (copy), hasLanterns (copy)
    local v360 = find(nil, "Undercoil");
    local v361 = find(nil, "Magister Vael");
    local v362 = find(nil, "The Black Sun");
    local v363 = find(nil, "Hollow Monarch");
    local v364 = find(nil, "Blightroot Colossus");
    local v365 = nil;
    local v366 = nil;
    local v367, v368, v369;

    if p359.Root:FindFirstChild("Pair") then
        v367, v368, v369 = p359:FindPair();
    else
        v369 = nil;
        v367 = nil;
        v368 = nil;
    end;

    local v370;

    if v361 then
        v370 = v361:GetAttribute("SunFed") == true;
    else
        v370 = v361;
    end;

    if v362 or v370 then
        v366 = "Sun";
    elseif v361 and (v360 and (v360:GetAttribute("Swallowed") or v360:GetAttribute("Unbound"))) or v361 and not v360 then
        v366 = "Vael";
    elseif v360 and not v360:GetAttribute("Unbound") then
        v366 = "Serpent";
    elseif v363 or v364 then
        v366 = "Grove";
    elseif v367 then
        v366 = "Pair";
    else
        v365 = findHouseBoss();

        if v365 then
            v366 = "House";
        end;
    end;

    if v366 ~= p359.Mode then
        local Mode = p359.Mode;
        p359.Mode = v366;
        p359.Root.Visible = v366 ~= nil;
        p359.Root.Serpent.Visible = v366 == "Serpent";
        p359.Root.Vael.Visible = v366 == "Vael" and true or v366 == "Sun";
        p359.Root.House.Visible = v366 == "House";
        p359.Root.Grove.Visible = v366 == "Grove";

        if p359.Root:FindFirstChild("Pair") then
            p359.Root.Pair.Visible = v366 == "Pair";
        end;

        local Intent = p359.Root:FindFirstChild("Intent");

        if Intent then
            Intent.Visible = v366 == "Pair";
        end;

        p359.IntentChars = {};
        p359:HideIntentPreview();
        p359:RestoreCards();
        p359.Shown = {};
        p359.StatusStamp = {};
        p359.StatusChar = {};
        p359.HitChars = {};
        p359:Dock(v366 ~= nil);

        if v366 == nil then
            p359.Intro = nil;
            p359.IntroUntil = nil;
            p359.PairSeen = {};
        elseif Mode == nil then
            p359:StartIntro(v366);
        end;
    end;

    local v371 = (v366 == "Serpent" or v366 == "Vael") and true or v366 == "Sun";
    local v372;

    if v371 then
        v372 = hasLanterns();
    else
        v372 = v371;
    end;

    if p359.Foes then
        local v373 = not v371 or v372;

        if p359.Foes.Visible ~= v373 then
            p359.Foes.Visible = v373;
        end;
    end;

    if v372 then
        for _, v in ipairs({ v360, v361, v362 }) do
            p359:HideCard(v);
        end;
    end;

    if v360 then
        p359:HideOverhead(v360);
    end;

    if v361 then
        p359:HideOverhead(v361);
    end;

    if v362 then
        p359:HideOverhead(v362);
    end;

    if v366 == "Serpent" then
        p359:UpdateSerpent(v360);
        p359:RenderStatuses(p359.Root.Serpent:FindFirstChild("Statuses"), v360, "Serpent");

        return;
    end;

    if v366 == "Vael" then
        p359:UpdateVael(v361);
        p359:RenderStatuses(p359.Root.Vael:FindFirstChild("Statuses"), v361, "Vael");

        return;
    end;

    if v366 == "Sun" then
        local v374 = v362 or v361;
        p359:UpdateSun(v374);
        p359:RenderStatuses(p359.Root.Vael:FindFirstChild("Statuses"), v374, "Vael");

        return;
    end;

    if v366 == "Grove" then
        p359:UpdateGrove(v363, v364);

        return;
    end;

    if v366 == "Pair" then
        p359:UpdatePair(v367, v368, v369);

        return;
    end;

    if v366 == "House" then
        p359:UpdateHouse(v365);
    end;
end;

return u40;