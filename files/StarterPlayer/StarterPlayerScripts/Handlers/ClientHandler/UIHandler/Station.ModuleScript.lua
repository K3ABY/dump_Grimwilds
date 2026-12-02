-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local _ = Players.LocalPlayer;
local ButtonFX = require(script.Parent.ButtonFX);
local UI = ReplicatedStorage.Storage.UI;
local ScreenScale = require(ReplicatedStorage:WaitForChild("ScreenScale"));
local Color3_new_ret = Color3.new(1, 1, 1);
local u1 = {
    Idle = Color3.fromRGB(150, 142, 124),
    Amber = Color3.fromRGB(255, 196, 120),
    Ivory = Color3.fromRGB(244, 234, 210),
    Muted = Color3.fromRGB(148, 141, 126),
    Body = Color3.fromRGB(214, 203, 178),
    Red = Color3.fromRGB(255, 138, 122),
    Under = Color3.fromRGB(255, 184, 80),
    Armed = Color3.fromRGB(255, 96, 64)
};
local u2 = {
    Helmet = "rbxassetid://106585904765130",
    Neck = "rbxassetid://70544265590173",
    Back = "rbxassetid://110918704132035",
    Waist = "rbxassetid://82256923275226",
    Ring = "rbxassetid://133394543074637",
    Earring = "rbxassetid://83127640060706",
    Legs = "rbxassetid://98826240512881",
    Potion = "rbxassetid://118963889061740",
    Boots = "rbxassetid://121941068442913",
    Faith = "rbxassetid://76831919448684",
    Dagger = "rbxassetid://78313436531879",
    Staff = "rbxassetid://110206098677598",
    Sword = "rbxassetid://115991272979754",
    Shield = "rbxassetid://84927873599356",
    Chest = "rbxassetid://79460536644773",
    Fist = "rbxassetid://100186803268526",
    Str = "rbxassetid://103528054958762",
    Crit = "rbxassetid://135310091423972",
    Dex = "rbxassetid://110438731158988",
    Eye = "rbxassetid://80921965131940",
    Hp = "rbxassetid://122772733853943",
    Wall = "rbxassetid://85032248155345",
    Dodge = "rbxassetid://76876616037629",
    Regen = "rbxassetid://84101369913409",
    Mend = "rbxassetid://102450203434022",
    Mana = "rbxassetid://73549928335339",
    Int = "rbxassetid://105429355389589",
    Star = "rbxassetid://113829711181625",
    Title = "rbxassetid://80208947611742",
    Material = "rbxassetid://102048177757354"
};
local TweenInfo_new_ret = TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local u3 = {};
u3.__index = u3;

local function rgbOf(p4) -- Line: 64
    -- upvalues: Color3_new_ret (copy)
    if type(p4) == "table" then
        return Color3.fromRGB(p4[1] or 255, p4[2] or 255, p4[3] or 255);
    end;

    return Color3_new_ret;
end;

function u3.new(p5) -- Line: 71
    -- upvalues: u3 (copy), ButtonFX (copy)
    local v6 = setmetatable({}, u3);
    v6.Ui = p5;
    v6.Root = p5.MainUI.UI:WaitForChild("Station");
    v6.Stage = v6.Root.Stage;
    v6.Panel = v6.Stage.Panel;
    v6.Main = v6.Panel.Main;
    v6.Fx = ButtonFX.new(p5.MainUI.UI.Camp.Sounds);
    v6.Tiles = {};
    v6.Payload = nil;
    v6.Pick = nil;
    v6.Armed = false;
    v6.ArmToken = 0;
    v6.Busy = false;
    v6:Bind();

    return v6;
end;

function u3.Bind(u7) -- Line: 89
    -- upvalues: UserInputService (copy)
    local Leave = u7.Main.Leave;
    local Confirm = u7.Main.Confirm;
    u7.Fx:Attach(Leave, {
        Scale = 1.04,
        Press = 0.95,
        Frames = { Leave.Border }
    });
    local v8 = u7.Fx:Gilded(Confirm);
    u7.Fx:Attach(Confirm, {
        Scale = 1.04,
        Press = 0.95,
        HoverSound = "GildHover",
        Frames = { Confirm.Border },
        OnHover = v8
    });
    Leave.Activated:Connect(function() -- Line: 95
        -- upvalues: u7 (copy)
        u7:Close();
    end);
    u7.Root.Dim.Activated:Connect(function() -- Line: 98
        -- upvalues: u7 (copy)
        u7:Close();
    end);
    Confirm.Activated:Connect(function() -- Line: 101
        -- upvalues: u7 (copy)
        u7:Confirm();
    end);
    UserInputService.InputBegan:Connect(function(p9) -- Line: 104
        -- upvalues: u7 (copy)
        if p9.KeyCode == Enum.KeyCode.Escape and u7.Root.Visible then
            u7:Close();
        end;
    end);
    local View = u7.Panel.Side.View;
    local Camera = Instance.new("Camera");
    Camera.FieldOfView = 30;
    Camera.Parent = View;
    View.CurrentCamera = Camera;
    u7.Ui.MainUI:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 114
        -- upvalues: u7 (copy)
        u7:Scale();
    end);
    u7:Scale();
end;

function u3.Scale(p10) -- Line: 120
    -- upvalues: ScreenScale (copy)
    local AbsoluteSize = p10.Ui.MainUI.AbsoluteSize;

    if AbsoluteSize.X <= 0 then
        return;
    end;

    local HudScale = p10.Stage.HudScale;
    local Fit = ScreenScale.Fit;
    local Stage = p10.Stage;
    local math_min_ret = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
    HudScale.Scale = Fit(Stage, (math.clamp(math_min_ret, 0.5, 1.25)));
end;

function u3.ShowModel(p11, p12) -- Line: 126
    local View = p11.Panel.Side.View;

    for _, child in View:GetChildren() do
        if child:IsA("Model") then
            child:Destroy();
        end;
    end;

    local v13 = nil;

    for _, child in workspace.Interactables:GetChildren() do
        if child:GetAttribute("Station") == p12 then
            v13 = child;
        end;
    end;

    if not v13 then
        return;
    end;

    v13.Archivable = true;
    local v14 = v13:Clone();

    for _, descendant in v14:GetDescendants() do
        if descendant:IsA("ProximityPrompt") or descendant.Name == "InteractionPart" then
            descendant:Destroy();
        end;
    end;

    v14:PivotTo(CFrame.Angles(0, -0.4363323129985824, 0));
    v14.Parent = View;
    local BoundingBox, v15 = v14:GetBoundingBox();
    local CurrentCamera = View.CurrentCamera;
    local v16 = v15.Magnitude / 2;
    local math_rad_ret = math.rad(CurrentCamera.FieldOfView / 2);
    local v17 = v16 / math.tan(math_rad_ret) * 1.02;
    local v18 = BoundingBox.Position + Vector3.new(0, v15.Y * 0.06, 0);
    CurrentCamera.CFrame = CFrame.lookAt(v18 - Vector3.new(0, -0.25881904, 0.9659258) * v17, v18);
end;

function u3.Open(p19, p20) -- Line: 156
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy)
    if type(p20) ~= "table" or type(p20.Options) ~= "table" then
        return;
    end;

    p19.Payload = p20;
    p19.Pick = nil;
    p19.Busy = false;
    p19:Disarm();
    p19.Main.Eyebrow.Text = string.upper(p20.Eyebrow or "");
    p19.Main.Heading.Text = p20.Heading or "";
    p19.Main.Confirm.Title.Text = p20.Verb or "Use";
    local Uses = p19.Panel.Side.Uses;

    for _, child in Uses.Pips:GetChildren() do
        if child:IsA("ImageLabel") then
            child:Destroy();
        end;
    end;

    local v21;

    if type(p20.Total) == "number" then
        v21 = p20.Total > 0;
    else
        v21 = false;
    end;

    Uses.Visible = v21;

    if Uses.Visible then
        for i = 1, p20.Total do
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.BackgroundTransparency = 1;
            ImageLabel.Size = UDim2.fromOffset(22, 22);
            ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
            ImageLabel.Image = i <= (p20.Left or 0) and "rbxassetid://137197610213180" or "rbxassetid://114508756436017";
            ImageLabel.LayoutOrder = i;
            ImageLabel.ZIndex = 32;
            ImageLabel.Parent = Uses.Pips;
            local _ = i;
        end;

        Uses.Label.Text = `{p20.Left or 0} left`;
    end;

    p19:ShowModel(p20.Id);
    p19:RenderOptions();
    p19.Panel.Done.Visible = false;
    p19.Root.Visible = true;
    p19.Panel.Pop.Scale = 0.94;
    TweenService:Create(p19.Panel.Pop, TweenInfo_new_ret, {
        Scale = 1
    }):Play();
    p19.Fx:Play("Click");
end;

function u3.RenderOptions(u22) -- Line: 194
    -- upvalues: UI (copy), u2 (copy), Color3_new_ret (copy), u1 (copy)
    for _, v in u22.Tiles do
        v:Destroy();
    end;

    u22.Tiles = {};
    local Options = u22.Payload.Options;
    local math_max_ret = math.max(#Options, 1);
    local math_floor_ret = math.floor((940 - (math_max_ret - 1) * 18) / math_max_ret);
    local math_min_ret = math.min(300, math_floor_ret);

    for i, v in Options do
        local v23 = UI.StationOptionTemplate:Clone();
        v23.Name = tostring(v.Key);
        v23.LayoutOrder = i;
        local v24 = v.Lines ~= nil;
        local v25;

        if type(v.Effect) == "string" then
            v25 = v.Effect ~= "";
        else
            v25 = false;
        end;

        v23.Size = UDim2.fromOffset(math_min_ret, (v24 and (#v.Lines * 46 + 250 or 320) or 320) + (v24 and v25 and 58 or 0));
        local Body = v23.Body;
        Body.Sock.Glyph.Image = u2[v.Glyph] or "rbxassetid://113829711181625";
        local Glyph = Body.Sock.Glyph;
        local Tint = v.Tint;
        local v26;

        if type(Tint) == "table" then
            v26 = Color3.fromRGB(Tint[1] or 255, Tint[2] or 255, Tint[3] or 255);
        else
            v26 = Color3_new_ret;
        end;

        Glyph.ImageColor3 = v26;
        Body.NameLabel.Text = v.Name or "";
        Body.Effect.Text = v.Effect or "";
        Body.Effect.Visible = v25;
        Body.Lines.Visible = v24;
        Body.Lines.Position = UDim2.new(0, 14, 0, v25 and 262 or 204);
        local u27 = v;

        for i2, v2 in v.Lines or {} do
            local v28 = UI.StationLineTemplate:Clone();
            v28.LayoutOrder = i2;
            v28.Glyph.Image = u2[v2.Glyph] or "rbxassetid://113829711181625";
            v28.Label.Text = v2.Label or "";
            v28.Value.Text = v2.Text or `{v2.From} <font color="#a8e08a">→ {v2.To}</font>`;
            v28.Parent = Body.Lines;
        end;

        Body.Foot.Text = u27.Foot or "";
        Body.Foot.TextColor3 = u27.Off and u1.Red or u1.Muted;
        v23.Parent = u22.Main.Options;
        u22:StyleTile(v23, u27);
        u22.Fx:Attach(v23, {
            Scale = 1.03,
            Press = 0.97,
            Frames = { Body.Frame },
            Flash = Body.Flash
        });
        v23.Activated:Connect(function() -- Line: 230
            -- upvalues: u27 (copy), u22 (copy)
            if u27.Off or u22.Busy then
                u22.Fx:Play("Denied");

                return;
            end;

            u22.Pick = u27.Key;
            u22:Disarm();

            for _, v2 in u22.Tiles do
                u22:StyleTile(v2, u22:OptionFor(v2.Name));
            end;
        end);
        table.insert(u22.Tiles, v23);
    end;

    u22:RenderConfirm();
end;

function u3.OptionFor(p29, p30) -- Line: 246
    for _, v in p29.Payload and p29.Payload.Options or {} do
        if tostring(v.Key) == p30 then
            return v;
        end;
    end;
end;

function u3.StyleTile(p31, p32, p33) -- Line: 254
    -- upvalues: u1 (copy)
    if not p33 then
        return;
    end;

    local Body = p32.Body;
    local v34;

    if p31.Pick == nil then
        v34 = false;
    else
        v34 = tostring(p31.Pick) == p32.Name;
    end;

    local Frame = Body.Frame;
    local v35 = v34 and u1.Amber or u1.Idle;
    Frame:SetAttribute("Base", v35);
    Frame.ImageColor3 = v35;
    Body.Glow.ImageTransparency = v34 and 0.8 or 1;
    Body.NameLabel.TextColor3 = v34 and u1.Amber or (p33.Off and u1.Muted or u1.Ivory);
    Body.Effect.TextColor3 = p33.Off and u1.Muted or u1.Body;
    Body.Dim.BackgroundTransparency = p33.Off and 0.45 or 1;
    Body.Position = UDim2.fromOffset(0, v34 and -8 or 0);
    p31:RenderConfirm();
end;

function u3.RenderConfirm(p36) -- Line: 270
    -- upvalues: u1 (copy)
    local Confirm = p36.Main.Confirm;
    local v37;

    if p36.Pick == nil then
        v37 = false;
    else
        v37 = not p36.Busy;
    end;

    Confirm:SetAttribute("Disabled", not v37);
    Confirm.Title.TextTransparency = v37 and 0 or 0.45;
    Confirm.Title.Text = p36.Armed and "Confirm" or (p36.Payload and (p36.Payload.Verb or "Use") or "Use");
    Confirm.Fill.Under.ImageColor3 = p36.Armed and u1.Armed or u1.Under;
    p36.Main.Note.Text = p36.Pick == nil and (p36.Payload and p36.Payload.Hint or "") or "";
end;

function u3.Disarm(p38) -- Line: 280
    p38.Armed = false;
    p38.ArmToken = p38.ArmToken + 1;
end;

function u3.Confirm(u39) -- Line: 285
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy)
    if u39.Pick == nil or (u39.Busy or not u39.Payload) then
        return;
    end;

    if not u39.Armed then
        u39.Armed = true;
        u39.ArmToken = u39.ArmToken + 1;
        local ArmToken = u39.ArmToken;
        u39:RenderConfirm();
        task.delay(3, function() -- Line: 292
            -- upvalues: u39 (copy), ArmToken (copy)
            if u39.ArmToken == ArmToken and u39.Armed then
                u39.Armed = false;
                u39:RenderConfirm();
            end;
        end);

        return;
    end;

    u39:Disarm();
    u39.Busy = true;
    u39:RenderConfirm();
    local v40, v41 = u39.Ui.PlayerClient.RequestPlayer:InvokeServer("UseStation", {
        Station = u39.Payload.Id,
        Choice = u39.Pick
    });
    u39.Busy = false;

    if not v40 then
        u39.Fx:Play("Denied");
        u39:RenderConfirm();

        return;
    end;

    u39.Fx:Play("Stamp");
    local Done = u39.Panel.Done;
    Done.Title.Text = u39.Payload.Done or "";
    Done.Sub.Text = type(v41) == "string" and v41 and v41 or "";
    Done.Visible = true;
    Done.Pop.Scale = 0.7;
    TweenService:Create(Done.Pop, TweenInfo_new_ret, {
        Scale = 1
    }):Play();

    for _, v in u39.Tiles do
        v.Visible = false;
    end;

    u39.Main.Leave.Visible = false;
    u39.Main.Confirm.Visible = false;
    local Payload = u39.Payload;
    task.delay(1.4, function() -- Line: 324
        -- upvalues: u39 (copy), Payload (copy)
        if u39.Payload == Payload then
            u39:Close();
        end;
    end);
end;

function u3.Close(p42) -- Line: 331
    if not p42.Root.Visible then
        return;
    end;

    p42:Disarm();
    p42.Payload = nil;
    p42.Pick = nil;
    p42.Root.Visible = false;
    p42.Panel.Done.Visible = false;
    p42.Main.Leave.Visible = true;
    p42.Main.Confirm.Visible = true;

    for _, v in p42.Tiles do
        v:Destroy();
    end;

    p42.Tiles = {};

    for _, child in p42.Panel.Side.View:GetChildren() do
        if child:IsA("Model") then
            child:Destroy();
        end;
    end;
end;

function u3.OnState(p43, p44) -- Line: 351
    if p44 ~= "Camp" then
        p43:Close();
    end;
end;

return u3;