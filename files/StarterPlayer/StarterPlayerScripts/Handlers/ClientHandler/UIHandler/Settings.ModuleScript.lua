-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local SoundService = game:GetService("SoundService");
local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local ContextActionService = game:GetService("ContextActionService");
local ButtonFX = require(script.Parent.ButtonFX);
local SettingsData = require(ReplicatedStorage.Data.SettingsData);
local ScreenScale = require(ReplicatedStorage:WaitForChild("ScreenScale"));
local InputMode = require(ReplicatedStorage:WaitForChild("InputMode"));
local PadNav = require(ReplicatedStorage:WaitForChild("PadNav"));
local LocalPlayer = Players.LocalPlayer;
local Color3_fromRGB_ret = Color3.fromRGB(214, 205, 184);
local Color3_fromRGB_ret2 = Color3.fromRGB(150, 142, 124);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 196, 120);
local Color3_fromRGB_ret4 = Color3.fromRGB(232, 220, 192);
local Color3_fromRGB_ret5 = Color3.fromRGB(244, 234, 210);
local Color3_fromRGB_ret6 = Color3.fromRGB(168, 160, 144);
local Color3_fromRGB_ret7 = Color3.fromRGB(232, 186, 105);
local Color3_fromRGB_ret8 = Color3.fromRGB(201, 192, 168);
local Color3_fromRGB_ret9 = Color3.fromRGB(232, 112, 95);
local Color3_fromRGB_ret10 = Color3.fromRGB(52, 38, 20);
local Color3_fromRGB_ret11 = Color3.fromRGB(16, 15, 18);
local TweenInfo_new_ret = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local u1 = {
    Music = "Music",
    Effects = "Effects",
    Interface = "Interface"
};
local u2 = {};
u2.__index = u2;

local function setBase(p3, p4) -- Line: 37
    p3:SetAttribute("Base", p4);
    p3.ImageColor3 = p4;
end;

function u2.new(p5) -- Line: 42
    -- upvalues: u2 (copy), ButtonFX (copy), ReplicatedStorage (copy), SettingsData (copy), InputMode (copy), ScreenScale (copy)
    local u6 = setmetatable({}, u2);
    u6.Handler = p5;
    u6.Root = p5.MainUI.UI;
    u6.Corner = u6.Root:WaitForChild("SettingsButton");
    u6.Button = u6.Corner:WaitForChild("Button");
    u6.Panel = u6.Root:WaitForChild("SettingsPanel");
    u6.Stage = u6.Panel:WaitForChild("Stage");
    u6.Tabs = u6.Stage:FindFirstChild("Tabs", true);
    u6.Pages = u6.Stage:FindFirstChild("Pages", true);
    u6.Sounds = u6.Panel:WaitForChild("Sounds");
    u6.Fx = ButtonFX.new(u6.Sounds);
    u6.Remote = ReplicatedStorage:WaitForChild("Remotes"):WaitForChild("RequestPlayer");
    u6.Tab = "Sound";
    u6.Values = SettingsData.Defaults();
    u6.Loaded = false;
    u6.SaveToken = 0;
    u6.Pending = false;
    u6.Armed = false;
    u6.ArmToken = 0;
    u6.Dragging = nil;
    u6:SetupSounds();
    u6:SetupButton();
    u6:SetupPanel();
    u6:Scale();
    p5.MainUI:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 67
        -- upvalues: u6 (copy)
        u6:Scale();
    end);
    u6.Root.DescendantAdded:Connect(function(p7) -- Line: 70
        -- upvalues: u6 (copy), InputMode (ref)
        if u6:IsHint(p7) then
            local v8;

            if p7.Name == "KeyWell" then
                v8 = p7.Parent and p7.Parent:FindFirstChild("Key");
            else
                v8 = false;
            end;

            local v9;

            if u6.Values.KeyHints == "On" and InputMode.Get() == "KeyboardMouse" then
                local v10 = v8 and v8:IsA("TextLabel") and v8.Text == "";
                v9 = not v10;
            else
                v9 = false;
            end;

            p7.Visible = v9;
        end;
    end);
    ScreenScale.OnInputChanged(function() -- Line: 76
        -- upvalues: u6 (copy)
        u6:Apply();
    end);
    InputMode.OnChanged(function() -- Line: 79
        -- upvalues: u6 (copy)
        u6:Apply();
    end);
    u6:Apply();
    u6:Render();
    task.spawn(function() -- Line: 84
        -- upvalues: u6 (copy)
        u6:Load();
    end);

    return u6;
end;

function u2.Play(p11, p12) -- Line: 90
    p11.Fx:Play(p12);
end;

function u2.SetupSounds(p13) -- Line: 94
    -- upvalues: SoundService (copy), LocalPlayer (copy)
    local Effects = SoundService:WaitForChild("Effects");
    local u14 = SoundService:FindFirstChild("Interface") or Effects;
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");

    local function assign(p15) -- Line: 98
        -- upvalues: PlayerGui (copy), u14 (copy), Effects (copy)
        if p15:IsA("Sound") and p15.SoundGroup == nil then
            p15.SoundGroup = p15:IsDescendantOf(PlayerGui) and u14 or Effects;
        end;
    end;

    for _, v in { workspace, PlayerGui, SoundService } do
        for _, descendant in v:GetDescendants() do
            if descendant:IsA("Sound") and descendant.SoundGroup == nil then
                descendant.SoundGroup = descendant:IsDescendantOf(PlayerGui) and u14 and u14 or Effects;
            end;
        end;

        v.DescendantAdded:Connect(assign);
    end;
end;

function u2.SetupButton(u16) -- Line: 111
    -- upvalues: ContextActionService (copy)
    local Button = u16.Button;
    u16.Fx:Attach(Button, {
        Scale = 1.08,
        Frames = { Button.Border }
    });
    Button.Activated:Connect(function() -- Line: 114
        -- upvalues: u16 (copy)
        u16:Toggle(not u16.Panel.Visible);
    end);
    ContextActionService:BindActionAtPriority("GrimwildsSettings", function(p17, p18) -- Line: 117
        -- upvalues: u16 (copy)
        if p18 ~= Enum.UserInputState.Begin then
            return Enum.ContextActionResult.Pass;
        end;

        u16:Toggle(not u16.Panel.Visible);

        return Enum.ContextActionResult.Sink;
    end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.O);
end;

function u2.Row(p19, p20) -- Line: 126
    return p19.Pages[p20.Tab][p20.Id];
end;

function u2.SetupPanel(u21) -- Line: 130
    -- upvalues: SettingsData (copy), UserInputService (copy)
    local Fx = u21.Fx;
    local Close = u21.Stage:FindFirstChild("Close", true);
    Fx:Attach(Close, {
        Scale = 1.04,
        Frames = { Close.Border }
    });
    Close.Activated:Connect(function() -- Line: 134
        -- upvalues: u21 (copy)
        u21:Toggle(false);
    end);

    for _, v in SettingsData.Tabs do
        local v22 = u21.Tabs[v];
        v22.Activated:Connect(function() -- Line: 139
            -- upvalues: u21 (copy), v (copy)
            u21:SetTab(v);
        end);
        Fx:Attach(v22, {
            Scale = 1.03,
            Frames = { v22.Frame }
        });
    end;

    for _, v in SettingsData.Options do
        local v23 = u21:Row(v);
        v23.Visible = not v.Lobby;

        if v.Kind == "Slider" then
            u21:SetupSlider(v, v23);
        else
            local u24 = v;

            for _, v2 in v.Choices do
                local v25 = v23.Choices[v2];
                v25.Activated:Connect(function() -- Line: 152
                    -- upvalues: u21 (copy), u24 (copy), v2 (copy)
                    if u21.Values[u24.Id] ~= v2 then
                        u21:Play("Tab");
                        u21:Set(u24.Id, v2);
                    end;
                end);
                Fx:Attach(v25, {
                    Scale = 1.06,
                    Press = 0.94
                });
            end;
        end;
    end;

    local Reset = u21.Stage.Reset;
    Fx:Attach(Reset, {
        Scale = 1.04,
        Frames = { Reset.Border }
    });
    Reset.Activated:Connect(function() -- Line: 164
        -- upvalues: u21 (copy)
        u21:Reset();
    end);
    UserInputService.InputChanged:Connect(function(p26) -- Line: 167
        -- upvalues: u21 (copy)
        if u21.Dragging and (p26.UserInputType == Enum.UserInputType.MouseMovement or p26.UserInputType == Enum.UserInputType.Touch) then
            u21:Drag(p26.Position.X);
        end;
    end);
    UserInputService.InputEnded:Connect(function(p27) -- Line: 172
        -- upvalues: u21 (copy)
        if u21.Dragging and (p27.UserInputType == Enum.UserInputType.MouseButton1 or p27.UserInputType == Enum.UserInputType.Touch) then
            local v28 = u21:Row(u21.Dragging);
            u21.Dragging = nil;
            u21:Play("Click");

            if not v28:GetAttribute("Hovered") then
                u21:LightKnob(v28, false);
            end;
        end;
    end);
end;

function u2.LightKnob(p29, p30, p31) -- Line: 184
    -- upvalues: TweenService (copy), TweenInfo_new_ret2 (copy), TweenInfo_new_ret3 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret5 (copy)
    local Knob = p30.Track.Knob;
    TweenService:Create(Knob.Pop, TweenInfo_new_ret2, {
        Scale = p31 and 1.2 or 1
    }):Play();
    TweenService:Create(Knob, TweenInfo_new_ret3, {
        ImageColor3 = p31 and Color3_fromRGB_ret3 or Color3_fromRGB_ret4
    }):Play();
    TweenService:Create(p30.Label, TweenInfo_new_ret3, {
        TextColor3 = p31 and Color3.new(1, 1, 1) or Color3_fromRGB_ret5
    }):Play();
end;

function u2.SetupSlider(u32, u33, u34) -- Line: 191
    local Hit = u34.Track.Hit;
    Hit.MouseEnter:Connect(function() -- Line: 193
        -- upvalues: u34 (copy), u32 (copy)
        u34:SetAttribute("Hovered", true);
        u32:Play("Hover");
        u32:LightKnob(u34, true);
    end);
    Hit.MouseLeave:Connect(function() -- Line: 198
        -- upvalues: u34 (copy), u32 (copy), u33 (copy)
        u34:SetAttribute("Hovered", false);

        if u32.Dragging ~= u33 then
            u32:LightKnob(u34, false);
        end;
    end);
    Hit.MouseButton1Down:Connect(function(p35) -- Line: 204
        -- upvalues: u32 (copy), u33 (copy), u34 (copy)
        u32.Dragging = u33;
        u32:Play("Click");
        u32:LightKnob(u34, true);
        u32:Drag(p35);
    end);
end;

function u2.Drag(p36, p37) -- Line: 212
    local Dragging = p36.Dragging;

    if not Dragging then
        return;
    end;

    local Track = p36:Row(Dragging).Track;
    local v38 = (p37 - Track.AbsolutePosition.X) / math.max(Track.AbsoluteSize.X, 1);
    local math_clamp_ret = math.clamp(v38, 0, 1);
    p36:Set(Dragging.Id, Dragging.Min + math_clamp_ret * (Dragging.Max - Dragging.Min));
end;

function u2.PadOptions(u39) -- Line: 220
    -- upvalues: SettingsData (copy), PadNav (copy)
    local Tabs = SettingsData.Tabs;

    for _, v in SettingsData.Options do
        local u40 = u39.Pages:FindFirstChild(v.Tab);

        if u40 then
            u40 = u40:FindFirstChild(v.Id);
        end;

        local v41 = u40 and u40:FindFirstChild("Track") and u40.Track:FindFirstChild("Hit");

        if v.Kind == "Slider" and v41 then
            PadNav.Slider(v41, function(p42) -- Line: 227
                -- upvalues: u39 (copy), v (copy)
                u39:Set(v.Id, (u39.Values[v.Id] or v.Default) + p42 * v.Step);
            end);
            v41.SelectionGained:Connect(function() -- Line: 230
                -- upvalues: u39 (copy), u40 (copy)
                u39:LightKnob(u40, true);
            end);
            v41.SelectionLost:Connect(function() -- Line: 233
                -- upvalues: u39 (copy), u40 (copy)
                u39:LightKnob(u40, false);
            end);
        end;
    end;

    return {
        Default = function() -- Line: 239, Name: Default
            -- upvalues: u39 (copy)
            return u39.Tabs:FindFirstChild(u39.Tab);
        end,

        Tabs = function(p43) -- Line: 242, Name: Tabs
            -- upvalues: Tabs (copy), u39 (copy), PadNav (ref)
            local v44 = Tabs[((table.find(Tabs, u39.Tab) or 1) - 1 + p43) % #Tabs + 1];
            u39:SetTab(v44);
            PadNav.Select(u39.Tabs:FindFirstChild(v44));
        end
    };
end;

function u2.SetTab(p45, p46) -- Line: 251
    -- upvalues: TweenService (copy), TweenInfo_new_ret3 (copy)
    if p45.Tab == p46 then
        return;
    end;

    p45.Tab = p46;
    p45:Play("Tab");
    p45:Render();
    local v47 = p45.Pages[p46];
    v47.Position = UDim2.fromOffset(0, 8);
    TweenService:Create(v47, TweenInfo_new_ret3, {
        Position = UDim2.fromOffset(0, 0)
    }):Play();
end;

function u2.Set(p48, p49, p50) -- Line: 261
    -- upvalues: SettingsData (copy)
    local v51 = SettingsData.ById[p49];

    if not v51 then
        return;
    end;

    local v52 = SettingsData.Value(v51, p50);

    if p48.Values[p49] == v52 then
        return;
    end;

    p48.Values[p49] = v52;

    if v51.Kind == "Slider" and p48.Panel.Visible then
        p48:Play("Tick");
    end;

    p48:Disarm();
    p48:Apply();
    p48:RenderRow(v51);
    p48:QueueSave();
end;

function u2.IsHint(p53, p54) -- Line: 276
    if not p54:IsA("GuiObject") then
        return false;
    end;

    if p54:GetAttribute("KeyHint") == true then
        return true;
    end;

    if p54.Name == "CloseKey" or (p54.Name == "Keycap" or p54.Name == "KeyWell") then
        return true;
    end;

    if p54.Name == "Key" and p54:FindFirstChild("Letter") then
        return true;
    end;

    if p54.Name == "Keys" and (p54.Parent ~= nil and p54.Parent.Name == "Foot") then
        return true;
    end;

    local v55;

    if p54.Name == "Key" and p54.Parent ~= nil then
        if p54.Parent:FindFirstChild("KeyWell") == nil then
            if p54.Parent.Parent == nil then
                v55 = false;
            else
                v55 = p54.Parent.Parent.Name == "Commands";
            end;
        else
            v55 = true;
        end;
    else
        v55 = false;
    end;

    return v55;
end;

function u2.HintText(p56, p57, p58) -- Line: 285
    local Attribute = p57:GetAttribute("PlainText");
    local Attribute2 = p57:GetAttribute("KeyText");

    if type(Attribute) == "string" and (type(Attribute2) == "string" and (p57:IsA("TextLabel") or p57:IsA("TextButton"))) then
        if p58 then
            Attribute = Attribute2 or Attribute;
        end;

        p57.Text = Attribute;
    end;
end;

function u2.Apply(p59) -- Line: 293
    -- upvalues: SettingsData (copy), LocalPlayer (copy), SoundService (copy), u1 (copy), InputMode (copy)
    local Values = p59.Values;
    SettingsData.Publish(LocalPlayer, Values);
    local v60 = Values.Master / 100;
    SoundService:SetAttribute("MasterVolume", v60);

    for i, v in u1 do
        local v61 = SoundService:FindFirstChild(v);

        if v61 then
            local v62 = Values[i] / 100;

            if v61:GetAttribute("Setting") ~= v62 then
                v61:SetAttribute("Setting", v62);
            end;

            v61.Volume = v62 * v60;
        end;
    end;

    if p59.AppliedHud ~= Values.HudSize then
        p59.AppliedHud = Values.HudSize;
        p59.Handler:ScaleCombatHud();
    end;

    local v63;

    if Values.KeyHints == "On" then
        v63 = InputMode.Get() == "KeyboardMouse";
    else
        v63 = false;
    end;

    for _, descendant in p59.Root:GetDescendants() do
        if p59:IsHint(descendant) then
            local v64;

            if descendant.Name == "KeyWell" then
                v64 = descendant.Parent and descendant.Parent:FindFirstChild("Key");
            else
                v64 = false;
            end;

            local v65;

            if v63 then
                local v66 = v64 and v64:IsA("TextLabel") and v64.Text == "";
                v65 = not v66;
            else
                v65 = v63;
            end;

            descendant.Visible = v65;
        end;

        p59:HintText(descendant, v63);
    end;
end;

function u2.Load(p67) -- Line: 322
    -- upvalues: LocalPlayer (copy), SettingsData (copy)
    for i = 1, 20 do
        if not LocalPlayer:GetAttribute("DataLoaded") then
            LocalPlayer:GetAttributeChangedSignal("DataLoaded"):Wait();
        end;

        local v68, v69 = p67.Remote:InvokeServer("GetSettings");

        if v68 and type(v69) == "table" then
            if p67.Pending then
                return;
            end;

            p67.Loaded = true;
            p67.Values = SettingsData.Clean(v69);
            p67:Apply();
            p67:Render();

            return;
        end;

        task.wait(1);
        local _ = i;
    end;
end;

function u2.QueueSave(u70) -- Line: 340
    u70.Pending = true;
    u70.SaveToken = u70.SaveToken + 1;
    local SaveToken = u70.SaveToken;
    task.delay(1.2, function() -- Line: 344
        -- upvalues: u70 (copy), SaveToken (copy)
        if u70.SaveToken == SaveToken then
            u70:Save();
        end;
    end);
end;

function u2.Save(u71) -- Line: 351
    if not u71.Pending then
        return;
    end;

    u71.Pending = false;
    local table_clone_ret = table.clone(u71.Values);
    task.spawn(function() -- Line: 355
        -- upvalues: u71 (copy), table_clone_ret (copy)
        if not u71.Remote:InvokeServer("SaveSettings", table_clone_ret) then
            u71:QueueSave();
        end;
    end);
end;

function u2.Disarm(p72) -- Line: 363
    -- upvalues: Color3_fromRGB_ret8 (copy)
    if not p72.Armed then
        return;
    end;

    p72.Armed = false;
    p72.ArmToken = p72.ArmToken + 1;
    local Caption = p72.Stage.Reset.Caption;
    Caption.Text = "Reset to defaults";
    Caption.TextColor3 = Color3_fromRGB_ret8;
end;

function u2.Reset(u73) -- Line: 372
    -- upvalues: Color3_fromRGB_ret9 (copy), SettingsData (copy)
    if u73.Armed then
        u73:Disarm();
        u73.Values = SettingsData.Defaults();
        u73:Apply();
        u73:Render();
        u73:Play("Wear");
        u73:QueueSave();

        return;
    end;

    u73.Armed = true;
    u73.ArmToken = u73.ArmToken + 1;
    local ArmToken = u73.ArmToken;
    local Caption = u73.Stage.Reset.Caption;
    Caption.Text = "Confirm reset?";
    Caption.TextColor3 = Color3_fromRGB_ret9;
    u73:Play("Arm");
    task.delay(3, function() -- Line: 381
        -- upvalues: u73 (copy), ArmToken (copy)
        if u73.ArmToken == ArmToken then
            u73:Disarm();
        end;
    end);
end;

function u2.Toggle(p74, p75) -- Line: 396
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret (copy)
    if p74.Panel.Visible == p75 then
        return;
    end;

    p74.Panel.Visible = p75;
    p74:Play(p75 and "Open" or "Close");
    TweenService:Create(p74.Button.Icon, TweenInfo_new_ret, {
        ImageColor3 = p75 and Color3_fromRGB_ret3 or Color3_fromRGB_ret
    }):Play();
    p74.Dragging = nil;
    p74:Disarm();

    if p75 then
        p74:Render();

        return;
    end;

    if p74.Pending then
        p74.SaveToken = p74.SaveToken + 1;
        p74:Save();
    end;
end;

function u2.RenderRow(p76, p77) -- Line: 411
    -- upvalues: Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy)
    local v78 = p76:Row(p77);
    local v79 = p76.Values[p77.Id];

    if p77.Kind ~= "Slider" then
        for _, v in p77.Choices do
            local v80 = v78.Choices[v];
            local v81 = v79 == v;
            v80.Plate.Visible = v81;
            v80.Glow.ImageTransparency = v81 and 0.72 or 1;
            v80.Label.TextColor3 = v81 and Color3_fromRGB_ret5 or Color3_fromRGB_ret6;
        end;

        return;
    end;

    local v82 = (v79 - p77.Min) / (p77.Max - p77.Min);
    local Track = v78.Track;
    Track.Holder.Fill.Size = UDim2.fromScale(v82, 1);
    Track.Knob.Position = UDim2.fromScale(v82, 0.5);
    Track.Glow.Position = UDim2.fromScale(v82, 0.5);
    v78.Value.Text = v79 .. "%";
end;

function u2.Render(p83) -- Line: 432
    -- upvalues: SettingsData (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy)
    for _, v in SettingsData.Tabs do
        local v84 = p83.Tabs[v];
        local v85 = p83.Tab == v;
        local Frame = v84.Frame;
        local v86 = v85 and Color3_fromRGB_ret7 or Color3_fromRGB_ret2;
        Frame:SetAttribute("Base", v86);
        Frame.ImageColor3 = v86;
        v84.Fill.BackgroundColor3 = v85 and Color3_fromRGB_ret10 or Color3_fromRGB_ret11;
        v84.Label.TextColor3 = v85 and Color3_fromRGB_ret5 or Color3_fromRGB_ret6;
        v84.Glyph.ImageColor3 = v85 and Color3_fromRGB_ret7 or Color3_fromRGB_ret6;
        v84.Glow.ImageTransparency = v85 and 0.74 or 1;
        v84.Pointer.ImageTransparency = v85 and 0 or 1;
        p83.Pages[v].Visible = v85;
    end;

    for _, v in SettingsData.Options do
        p83:RenderRow(v);
    end;
end;

function u2.Scale(p87) -- Line: 449
    -- upvalues: ScreenScale (copy)
    local AbsoluteSize = p87.Handler.MainUI.AbsoluteSize;

    if AbsoluteSize.X <= 0 or AbsoluteSize.Y <= 0 then
        return;
    end;

    local math_min_ret = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
    local math_clamp_ret = math.clamp(math_min_ret, 0.6, 1.25);
    p87.Corner.HudScale.Scale = math_clamp_ret;
    p87.Corner.Position = UDim2.new(1, -math.floor(math_clamp_ret * 22), 0, (math.floor(math_clamp_ret * 12)));
    p87.Stage.HudScale.Scale = ScreenScale.Fit(p87.Stage, math_clamp_ret);
end;

return u2;