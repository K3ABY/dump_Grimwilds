-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local ContentProvider = game:GetService("ContentProvider");
local TeleportService = game:GetService("TeleportService");
local LocalPlayer = Players.LocalPlayer;
local u1 = { "More Dread, better spoils.", "Night fights end at camp.", "Every run draws an omen.", "Class levels earn skill points.", "Rest at a crossroads to save the run.", "Dropped? Rejoin from Grimwilds.", "Optional bosses guard trophy vows.", "Keep some gold for the trader." };
local u2 = {
    Done = Color3.fromRGB(214, 204, 180),
    Lit = Color3.fromRGB(255, 196, 120),
    Dim = Color3.fromRGB(70, 66, 60),
    DimGlyph = Color3.fromRGB(90, 84, 76),
    White = Color3.new(1, 1, 1)
};
local TweenInfo_new_ret = TweenInfo.new(0.85, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
local u3 = {
    Glow = true,
    Light = true,
    FlameGlow = true
};

local function tween(p4, p5, p6) -- Line: 33
    -- upvalues: TweenService (copy)
    local v7 = TweenService:Create(p4, p5, p6);
    v7:Play();

    return v7;
end;

local u8 = {};
u8.__index = u8;
local u9 = nil;

function u8.Get() -- Line: 44
    -- upvalues: u9 (ref), LocalPlayer (copy), TeleportService (copy), u8 (copy)
    if u9 and u9.Gui.Parent then
        return u9;
    end;

    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
    local LoadingScreen = PlayerGui:FindFirstChild("LoadingScreen");
    local v10 = false;

    if not LoadingScreen then
        local v11;
        v11, LoadingScreen = pcall(function() -- Line: 52
            -- upvalues: TeleportService (ref)
            return TeleportService:GetArrivingTeleportGui();
        end);

        if v11 and (LoadingScreen and LoadingScreen:FindFirstChild("Wall")) then
            v10 = true;
        else
            LoadingScreen = script.Parent:WaitForChild("LoadingScreen"):Clone();
            LoadingScreen:SetAttribute("Step", 0);
        end;
    end;

    local LoadingScreen2 = script.Parent:FindFirstChild("LoadingScreen");

    if LoadingScreen2 and LoadingScreen2 ~= LoadingScreen then
        LoadingScreen2:Destroy();
    end;

    LoadingScreen.Name = "LoadingScreen";
    LoadingScreen.ResetOnSpawn = false;
    LoadingScreen.DisplayOrder = 1000;
    LoadingScreen.IgnoreGuiInset = true;
    LoadingScreen.Parent = PlayerGui;
    local u12 = setmetatable({}, u8);
    u9 = u12;
    u12.Gui = LoadingScreen;
    u12.Arrived = v10;
    u12.Wall = LoadingScreen.Wall;
    u12.Stage = u12.Wall.Stage;
    u12.Road = u12.Stage.Road;
    u12.Logo = u12.Stage:FindFirstChild("Logo");

    if u12.Logo and not u12.Logo:FindFirstChild("Base") then
        u12.Logo = nil;
    end;

    u12.Step = LoadingScreen:GetAttribute("Step") or 0;
    u12.Ambient = {};
    local Enabled = LoadingScreen.Enabled;

    if Enabled then
        if u12.Wall.Position.Y.Scale > -0.5 then
            Enabled = u12.Wall.Position.Y.Scale < 0.5;
        else
            Enabled = false;
        end;
    end;

    u12.Showing = Enabled;
    u12:Scale();
    LoadingScreen:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 88
        -- upvalues: u12 (copy)
        u12:Scale();
    end);

    if not v10 then
        u12:Reveal();
    end;

    u12:RenderSteps(false);

    return u12;
end;

function u8.Scale(p13) -- Line: 98
    local AbsoluteSize = p13.Gui.AbsoluteSize;

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        return;
    end;

    p13.Stage.HudScale.Scale = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
end;

function u8.Reveal(u14) -- Line: 104
    -- upvalues: u3 (copy), ContentProvider (copy), TweenService (copy)
    local u15 = {};

    for _, child in u14.Wall.Scene:GetChildren() do
        if child:IsA("ImageLabel") and child.ImageTransparency == 0 then
            table.insert(u15, child);
        end;
    end;

    local u16 = {};

    if u14.Logo then
        for _, child in u14.Logo:GetChildren() do
            if child:IsA("ImageLabel") and not u3[child.Name] then
                table.insert(u15, child);
                u16[child] = child:GetAttribute("Rest") or 0;
            end;
        end;

        u14.LogoShownAt = (1 / 0);
    end;

    for _, v in u15 do
        v.ImageTransparency = 1;
    end;

    task.spawn(function() -- Line: 124
        -- upvalues: ContentProvider (ref), u14 (copy), u15 (copy), u16 (copy), TweenService (ref)
        pcall(function() -- Line: 125
            -- upvalues: ContentProvider (ref), u14 (ref)
            ContentProvider:PreloadAsync({ u14.Gui });
        end);
        u14.LogoShownAt = os.clock();

        for _, v in u15 do
            TweenService:Create(v, TweenInfo.new(0.8, Enum.EasingStyle.Quad), {
                ImageTransparency = u16[v] or 0
            }):Play();
        end;
    end);
end;

function u8.StartAmbient(u17) -- Line: 135
    -- upvalues: TweenService (copy), u1 (copy)
    if #u17.Ambient > 0 then
        return;
    end;

    local Scene = u17.Wall.Scene;

    local function loop(p18, p19, p20, p21) -- Line: 138
        -- upvalues: u17 (copy), TweenService (ref)
        local Ambient = u17.Ambient;
        local v22 = TweenService:Create(p18, TweenInfo.new(p19, p21 or Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), p20);
        v22:Play();
        table.insert(Ambient, v22);
    end;

    Scene.Near.Size = UDim2.fromScale(1, 1);
    Scene.Mid.Size = UDim2.fromScale(1, 1);
    local Near = Scene.Near;
    local v23 = {
        Size = UDim2.fromScale(1.08, 1.08)
    };
    local Ambient = u17.Ambient;
    local v24 = TweenService:Create(Near, TweenInfo.new(14, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), v23);
    v24:Play();
    table.insert(Ambient, v24);
    local Mid = Scene.Mid;
    local v25 = {
        Size = UDim2.fromScale(1.04, 1.04)
    };
    local Ambient2 = u17.Ambient;
    local v26 = TweenService:Create(Mid, TweenInfo.new(14, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), v25);
    v26:Play();
    table.insert(Ambient2, v26);
    local Mist = Scene.Mist;
    local v27 = {
        Position = UDim2.fromScale(0.55, 0.68)
    };
    local Ambient3 = u17.Ambient;
    local v28 = TweenService:Create(Mist, TweenInfo.new(20, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), v27);
    v28:Play();
    table.insert(Ambient3, v28);
    local Ambient4 = u17.Ambient;
    local v29 = TweenService:Create(Scene.Lantern, TweenInfo.new(2.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        ImageTransparency = 0.62
    });
    v29:Play();
    table.insert(Ambient4, v29);
    local Ambient5 = u17.Ambient;
    local v30 = TweenService:Create(u17.Stage.Halo, TweenInfo.new(3.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
        ImageTransparency = 0.9
    });
    v30:Play();
    table.insert(Ambient5, v30);

    for _, v in { u17.Wall.EdgeTop, u17.Wall.EdgeBottom } do
        v.Smoke1.Position = UDim2.fromOffset(0, -60);
        v.Smoke2.Position = UDim2.fromOffset(0, 40);
        local Ambient6 = u17.Ambient;
        local v31 = TweenService:Create(v.Smoke1, TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
            Position = UDim2.fromOffset(-420, -60)
        });
        v31:Play();
        table.insert(Ambient6, v31);
        local Ambient7 = u17.Ambient;
        local v32 = TweenService:Create(v.Smoke2, TweenInfo.new(2.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {
            Position = UDim2.fromOffset(-300, 40)
        });
        v32:Play();
        table.insert(Ambient7, v32);
    end;

    if u17.Logo then
        local u33 = {};
        u17.LogoToken = u33;
        task.spawn(function() -- Line: 157
            -- upvalues: u17 (copy), u33 (copy)
            u17:AnimateLogo(u33);
        end);
    end;

    local u34 = {};
    u17.TipToken = u34;
    task.spawn(function() -- Line: 163
        -- upvalues: u1 (ref), u17 (copy), u34 (copy), TweenService (ref)
        local math_random_ret = math.random(#u1);
        local Text = u17.Stage.Tip.Text;

        while u17.TipToken == u34 do
            Text.Text = u1[math_random_ret];
            TweenService:Create(Text, TweenInfo.new(0.5), {
                TextTransparency = 0
            }):Play();
            TweenService:Create(Text.UIStroke, TweenInfo.new(0.5), {
                Transparency = 0.2
            }):Play();
            task.wait(6);

            if u17.TipToken ~= u34 then
                break;
            end;

            TweenService:Create(Text, TweenInfo.new(0.4), {
                TextTransparency = 1
            }):Play();
            TweenService:Create(Text.UIStroke, TweenInfo.new(0.4), {
                Transparency = 1
            }):Play();
            task.wait(0.45);
            math_random_ret = math_random_ret % #u1 + 1;
        end;
    end);
end;

function u8.StopAmbient(p35) -- Line: 180
    for _, v in p35.Ambient do
        v:Cancel();
    end;

    p35.Ambient = {};
    p35.TipToken = nil;
    p35.LogoToken = nil;
end;

function u8.AnimateLogo(p36, p37) -- Line: 189
    local Logo = p36.Logo;
    local v38 = {};

    for _, child in Logo:GetChildren() do
        if string.match(child.Name, "^Flame%d") then
            local v39 = { child, child:GetAttribute("Phase") or 0, child:GetAttribute("Fps") or 9 };
            table.insert(v38, v39);
        end;
    end;

    while p36.LogoToken == p37 and Logo.Parent do
        local os_clock_ret = os.clock();
        local math_clamp_ret = math.clamp((os_clock_ret - (p36.LogoShownAt or 0)) / 0.8, 0, 1);

        for _, v in v38 do
            v[1].ImageRectOffset = Vector2.new(math.floor((os_clock_ret + v[2]) * v[3]) % 4 * 11, 0);
        end;

        local v40 = math.noise(os_clock_ret * 3.1, 0.5) * 0.5 + math.noise(os_clock_ret * 9.7, 2.3) * 0.2;
        Logo.Light.ImageTransparency = 1 - (1 - math.clamp(0.22 - v40 * 0.5, 0, 0.7)) * math_clamp_ret;
        local FlameGlow = Logo.FlameGlow;
        local v41 = 0.2 - math.noise(os_clock_ret * 6.3, 4.1) * 0.5;
        FlameGlow.ImageTransparency = 1 - (1 - math.clamp(v41, 0, 0.6)) * math_clamp_ret;
        Logo.Glow.ImageTransparency = 1 - (0.92 - (math.sin(os_clock_ret * 1.4) * 0.5 + 0.5) * 0.14) * math_clamp_ret;
        task.wait(0.03333333333333333);
    end;
end;

function u8.RenderSteps(p42, p43) -- Line: 211
    -- upvalues: TweenService (copy), u2 (copy)
    local math_clamp_ret = math.clamp(p42.Step, 0, 4);
    local Lit = p42.Road.Lit;
    local v44 = math.min(math_clamp_ret, 3) * 120;

    if p43 then
        TweenService:Create(Lit, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.fromOffset(v44, 60)
        }):Play();
    else
        Lit.Size = UDim2.fromOffset(v44, 60);
    end;

    if p42.AuraTween then
        p42.AuraTween:Cancel();
        p42.AuraTween = nil;
    end;

    for i = 1, 4 do
        local v45 = p42.Road["Node" .. i];
        local v46 = i <= math_clamp_ret;
        local v47 = i == math_clamp_ret + 1;
        v45.Ring.ImageColor3 = v46 and u2.Done or (v47 and u2.Lit or u2.Dim);
        v45.Glyph.ImageColor3 = (v46 or v47) and u2.White or u2.DimGlyph;
        v45.Aura.ImageTransparency = v47 and 0.45 or 1;
        local v48;

        if v47 then
            local v49 = TweenService:Create(v45.Aura, TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                ImageTransparency = 0.8
            });
            v49:Play();
            p42.AuraTween = v49;

            if p43 then
                v45.Pop.Scale = 0.6;
                TweenService:Create(v45.Pop, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    Scale = 1
                }):Play();
                v48 = i;
            else
                v48 = i;
            end;
        else
            v48 = i;
        end;
    end;
end;

function u8.SetStep(p50, p51, p52) -- Line: 241
    if p52 then
        p50.Stage.Status.Text = p52;
    end;

    if p51 and p50.Step < p51 then
        p50.Step = p51;
        p50.Gui:SetAttribute("Step", p51);
        p50:RenderSteps(true);
    end;
end;

function u8.Show(p53, p54, p55, p56, p57) -- Line: 252
    -- upvalues: TweenInfo_new_ret (copy), TweenService (copy)
    p53.HideToken = nil;
    p53.CancelToken = nil;

    if p54 then
        p53.Stage.Eyebrow.Label.Text = p54;
    end;

    if p55 then
        p53.Stage.Status.Text = p55;
    end;

    if p57 then
        p53.Step = p57;
        p53.Gui:SetAttribute("Step", p57);
        p53:RenderSteps(false);
    end;

    p53.Gui.Enabled = true;
    p53:StartAmbient();

    if p53.Showing then
        return;
    end;

    p53.Showing = true;

    if p53.MoveTween then
        p53.MoveTween:Cancel();
        p53.MoveTween = nil;
    end;

    if not p56 then
        p53.Wall.Position = UDim2.fromScale(0, 0);
        p53.RiseEnds = nil;

        return;
    end;

    p53:PlaySound("RiseSound");
    p53.Wall.Position = UDim2.fromScale(0, 1.32);
    local v58 = TweenService:Create(p53.Wall, TweenInfo_new_ret, {
        Position = UDim2.fromScale(0, 0)
    });
    v58:Play();
    p53.MoveTween = v58;
    p53.RiseEnds = os.clock() + TweenInfo_new_ret.Time;
end;

function u8.Hide(u59) -- Line: 285
    -- upvalues: TweenInfo_new_ret (copy), TweenService (copy)
    if not u59.Showing then
        return;
    end;

    u59.Showing = false;
    u59.CancelToken = nil;
    u59.RiseEnds = nil;
    local u60 = {};
    u59.HideToken = u60;

    if u59.MoveTween then
        u59.MoveTween:Cancel();
    end;

    u59:PlaySound("LiftSound");
    local v61 = TweenService:Create(u59.Wall, TweenInfo_new_ret, {
        Position = UDim2.fromScale(0, -1.32)
    });
    v61:Play();
    u59.MoveTween = v61;
    task.delay(TweenInfo_new_ret.Time, function() -- Line: 297
        -- upvalues: u59 (copy), u60 (copy)
        if u59.HideToken ~= u60 then
            return;
        end;

        u59.Gui.Enabled = false;
        u59:StopAmbient();
    end);
end;

function u8.PlaySound(p62, p63) -- Line: 304
    local v64 = p62.Gui:FindFirstChild(p63);

    if not (v64 and v64:IsA("Sound")) then
        return;
    end;

    p62.SoundAt = p62.SoundAt or {};
    local os_clock_ret = os.clock();
    local v65 = p62.SoundAt[p63];

    if v65 and os_clock_ret - v65 < 0.35 then
        return;
    end;

    p62.SoundAt[p63] = os_clock_ret;
    local Attribute = v64:GetAttribute("BaseVolume");

    if not Attribute then
        Attribute = v64.Volume;
        v64:SetAttribute("BaseVolume", Attribute);
    end;

    if v65 and os_clock_ret - v65 < 5 then
        Attribute = Attribute * 0.55 or Attribute;
    end;

    v64.Volume = Attribute;
    v64.PlaybackSpeed = 0.94 + math.random() * 0.12;
    v64:Play();
end;

function u8.Cancel(u66, p67) -- Line: 322
    if not u66.Showing then
        return;
    end;

    if p67 then
        u66.Stage.Status.Text = p67;
    end;

    local u68 = {};
    u66.CancelToken = u68;
    local v69 = (u66.RiseEnds or 0) - os.clock();
    local v70 = math.max(v69, 0) + 0.7;
    task.delay(v70, function() -- Line: 330
        -- upvalues: u66 (copy), u68 (copy)
        if u66.CancelToken ~= u68 then
            return;
        end;

        u66:Hide();
    end);
end;

function u8.SetTeleportGui(u71) -- Line: 336
    -- upvalues: TeleportService (copy)
    local function apply() -- Line: 337
        -- upvalues: TeleportService (ref), u71 (copy)
        pcall(function() -- Line: 338
            -- upvalues: TeleportService (ref), u71 (ref)
            TeleportService:SetTeleportGui(u71.Gui);
        end);
    end;

    pcall(function() -- Line: 338
        -- upvalues: TeleportService (ref), u71 (copy)
        TeleportService:SetTeleportGui(u71.Gui);
    end);
    local v72 = (u71.RiseEnds or 0) - os.clock();

    if v72 > 0 then
        task.delay(v72 + 0.05, function() -- Line: 345
            -- upvalues: u71 (copy), TeleportService (ref)
            if u71.Showing then
                pcall(function() -- Line: 338
                    -- upvalues: TeleportService (ref), u71 (ref)
                    TeleportService:SetTeleportGui(u71.Gui);
                end);
            end;
        end);
    end;
end;

return u8;