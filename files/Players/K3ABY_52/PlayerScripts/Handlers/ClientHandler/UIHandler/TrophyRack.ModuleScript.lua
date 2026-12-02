-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local ButtonFX = require(script.Parent.ButtonFX);
local ScreenScale = require(ReplicatedStorage:WaitForChild("ScreenScale"));
local Storage = ReplicatedStorage.Storage;
local u1 = {
    Idle = Color3.fromRGB(150, 142, 124),
    Bone = Color3.fromRGB(201, 192, 168),
    Amber = Color3.fromRGB(226, 178, 112),
    Hot = Color3.fromRGB(255, 196, 120),
    Ivory = Color3.fromRGB(244, 234, 210),
    Ink = Color3.fromRGB(44, 32, 22),
    Dim = Color3.fromRGB(62, 54, 44),
    Locked = Color3.fromRGB(70, 64, 56),
    Under = Color3.fromRGB(255, 184, 80)
};
local TweenInfo_new_ret = TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local u2 = {};
u2.__index = u2;

function u2.new(p3) -- Line: 29
    -- upvalues: u2 (copy), ButtonFX (copy)
    local v4 = setmetatable({}, u2);
    v4.Ui = p3;
    v4.Root = p3.MainUI.UI:WaitForChild("TrophyRack");
    v4.Stage = v4.Root.Stage;
    v4.Panel = v4.Stage.Panel;
    v4.Bar = v4.Panel.Bar;
    v4.Fx = ButtonFX.new(p3.MainUI.UI.Camp.Sounds);
    v4.Hangers = {};
    v4.Picks = {};
    v4.Focus = nil;
    v4.Payload = nil;
    v4.Busy = false;
    v4:Bind();

    return v4;
end;

function u2.Bind(u5) -- Line: 46
    -- upvalues: UserInputService (copy)
    local Leave = u5.Bar.Leave;
    local Confirm = u5.Bar.Confirm;
    u5.Fx:Attach(Leave, {
        Scale = 1.04,
        Press = 0.95,
        Frames = { Leave.Border }
    });
    local v6 = u5.Fx:Gilded(Confirm);
    u5.Fx:Attach(Confirm, {
        Scale = 1.04,
        Press = 0.95,
        HoverSound = "GildHover",
        Frames = { Confirm.Border },
        OnHover = v6
    });
    Leave.Activated:Connect(function() -- Line: 52
        -- upvalues: u5 (copy)
        u5:Close();
    end);
    u5.Root.Dim.Activated:Connect(function() -- Line: 55
        -- upvalues: u5 (copy)
        u5:Close();
    end);
    Confirm.Activated:Connect(function() -- Line: 58
        -- upvalues: u5 (copy)
        u5:Confirm();
    end);
    UserInputService.InputBegan:Connect(function(p7) -- Line: 61
        -- upvalues: u5 (copy)
        if p7.KeyCode == Enum.KeyCode.Escape and u5.Root.Visible then
            u5:Close();
        end;
    end);
    u5.Ui.MainUI:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() -- Line: 66
        -- upvalues: u5 (copy)
        u5:Scale();
    end);
    u5:Scale();

    for i = 1, 3 do
        local v8 = u5.Panel.Beams:FindFirstChild("Row" .. i);
        local v9;

        if v8 then
            u5:BindScroll(v8);
            v9 = i;
        else
            v9 = i;
        end;
    end;
end;

function u2.UiScale(p10) -- Line: 78
    return math.max(p10.Stage.HudScale.Scale * p10.Panel.Pop.Scale, 0.01);
end;

function u2.ScrollRange(p11, p12) -- Line: 82
    return math.max(p12.AbsoluteCanvasSize.X - p12.AbsoluteWindowSize.X, 0);
end;

function u2.UpdateThumb(p13, p14) -- Line: 86
    local Hangers = p14.Hangers;
    local Thumb = p14.Thumb;
    local v15 = p13:ScrollRange(Hangers);
    Thumb.Visible = v15 > 1;

    if not Thumb.Visible then
        return;
    end;

    local Offset = Hangers.Position.X.Offset;
    local v16 = p14.AbsoluteSize.X / p13:UiScale() - Offset - 10;
    local v17 = v16 * (Hangers.AbsoluteWindowSize.X / math.max(Hangers.AbsoluteCanvasSize.X, 1));
    local math_clamp_ret = math.clamp(v17, 70, v16);
    local math_clamp_ret2 = math.clamp(Hangers.CanvasPosition.X / v15, 0, 1);
    Thumb.Size = UDim2.fromOffset(math_clamp_ret, Thumb.Size.Y.Offset);
    Thumb.Position = UDim2.fromOffset(Offset + (v16 - math_clamp_ret) * math_clamp_ret2, Thumb.Position.Y.Offset);
end;

function u2.BindScroll(u18, u19) -- Line: 100
    -- upvalues: u1 (copy), UserInputService (copy)
    local Hangers = u19.Hangers;
    local Thumb = u19.Thumb;

    local function v20() -- Line: 102
        -- upvalues: u18 (copy), u19 (copy)
        u18:UpdateThumb(u19);
    end;

    Hangers:GetPropertyChangedSignal("CanvasPosition"):Connect(v20);
    Hangers:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(v20);
    Hangers:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(v20);

    local function nudge(p21) -- Line: 108
        -- upvalues: u18 (copy), Hangers (copy)
        local v22 = u18:ScrollRange(Hangers);

        if v22 <= 1 then
            return;
        end;

        Hangers.CanvasPosition = Vector2.new(math.clamp(Hangers.CanvasPosition.X + p21 * 160, 0, v22), 0);
    end;

    Hangers.MouseWheelForward:Connect(function() -- Line: 113
        -- upvalues: u18 (copy), Hangers (copy)
        local v23 = u18:ScrollRange(Hangers);

        if v23 <= 1 then
            return;
        end;

        Hangers.CanvasPosition = Vector2.new(math.clamp(Hangers.CanvasPosition.X + -160, 0, v23), 0);
    end);
    Hangers.MouseWheelBackward:Connect(function() -- Line: 116
        -- upvalues: u18 (copy), Hangers (copy)
        local v24 = u18:ScrollRange(Hangers);

        if v24 <= 1 then
            return;
        end;

        Hangers.CanvasPosition = Vector2.new(math.clamp(Hangers.CanvasPosition.X + 160, 0, v24), 0);
    end);
    local u25 = false;
    local u26 = 0;
    Thumb.InputBegan:Connect(function(p27) -- Line: 120
        -- upvalues: u25 (ref), u26 (ref), Thumb (copy), u1 (ref)
        if p27.UserInputType == Enum.UserInputType.MouseButton1 or p27.UserInputType == Enum.UserInputType.Touch then
            u25 = true;
            u26 = p27.Position.X;
            Thumb.ImageColor3 = u1.Hot;
        end;
    end);
    UserInputService.InputChanged:Connect(function(p28) -- Line: 127
        -- upvalues: u25 (ref), u18 (copy), Hangers (copy), u19 (copy), Thumb (copy), u26 (ref)
        if not u25 then
            return;
        end;

        if p28.UserInputType ~= Enum.UserInputType.MouseMovement and p28.UserInputType ~= Enum.UserInputType.Touch then
            return;
        end;

        local v29 = u18:ScrollRange(Hangers);
        local v30 = u19.AbsoluteSize.X / u18:UiScale() - Hangers.Position.X.Offset - 10 - Thumb.Size.X.Offset;

        if v29 <= 1 or v30 <= 0 then
            return;
        end;

        local v31 = (p28.Position.X - u26) / u18:UiScale();
        u26 = p28.Position.X;
        Hangers.CanvasPosition = Vector2.new(math.clamp(Hangers.CanvasPosition.X + v31 / v30 * v29, 0, v29), 0);
    end);
    UserInputService.InputEnded:Connect(function(p32) -- Line: 137
        -- upvalues: u25 (ref), Thumb (copy), u1 (ref)
        if u25 and (p32.UserInputType == Enum.UserInputType.MouseButton1 or p32.UserInputType == Enum.UserInputType.Touch) then
            u25 = false;
            Thumb.ImageColor3 = u1.Amber;
        end;
    end);
end;

function u2.Scale(p33) -- Line: 145
    -- upvalues: ScreenScale (copy)
    local AbsoluteSize = p33.Ui.MainUI.AbsoluteSize;

    if AbsoluteSize.X <= 0 then
        return;
    end;

    local HudScale = p33.Stage.HudScale;
    local Fit = ScreenScale.Fit;
    local Stage = p33.Stage;
    local math_min_ret = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
    HudScale.Scale = Fit(Stage, (math.clamp(math_min_ret, 0.5, 1.25)));
end;

function u2.Show(p34, p35, p36, p37) -- Line: 151
    -- upvalues: Storage (copy)
    for _, child in p35:GetChildren() do
        if child:IsA("Model") then
            child:Destroy();
        end;
    end;

    local Trophies = Storage:FindFirstChild("Trophies");

    if Trophies then
        Trophies = Trophies:FindFirstChild(p36);
    end;

    if not Trophies then
        return;
    end;

    local v38 = Trophies:Clone();
    v38:PivotTo(CFrame.Angles(0, math.rad(p37 or -14), 0));
    v38.Parent = p35;
    local BoundingBox, v39 = v38:GetBoundingBox();
    local v40 = p35.CurrentCamera or p35:FindFirstChildOfClass("Camera");

    if not v40 then
        v40 = Instance.new("Camera");
        v40.FieldOfView = 30;
        v40.Parent = p35;
    end;

    p35.CurrentCamera = v40;
    local v41 = v39.Y / 2;
    local v42 = v39.X / 2 / math.max(p35.AbsoluteSize.Y > 0 and p35.AbsoluteSize.X / p35.AbsoluteSize.Y or 1.3, 0.5);
    local math_max_ret = math.max(v41, v42, v39.Z / 2);
    local math_rad_ret = math.rad(v40.FieldOfView / 2);
    local v43 = math_max_ret / math.tan(math_rad_ret) * 1.08 + v39.Z / 2;
    v40.CFrame = CFrame.lookAt(BoundingBox.Position - Vector3.new(0, -0.17364818, 0.9848077) * v43, BoundingBox.Position);
end;

function u2.Trophy(p44, p45) -- Line: 177
    for _, v in p44.Payload and p44.Payload.Trophies or {} do
        if v.Id == p45 then
            return v;
        end;
    end;
end;

function u2.Open(p46, p47) -- Line: 185
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy)
    if type(p47) ~= "table" or type(p47.Trophies) ~= "table" then
        return;
    end;

    p46.Payload = p47;
    p46.Busy = false;
    p46.Picks = {};
    local Mounted = p47.Mounted;

    if Mounted and Mounted.Mine then
        for _, v in Mounted.Hooks or {} do
            local v48 = p46:Trophy(v.Id);

            if v48 and (v48.Rank >= 1 and #p46.Picks < (p47.Hooks or 1)) then
                table.insert(p46.Picks, v.Id);
            end;
        end;
    end;

    p46.Focus = p46.Picks[1];

    if not p46.Focus then
        for _, v in p47.Trophies do
            if v.Rank >= 1 then
                p46.Focus = v.Id;
                break;
            end;
        end;
    end;

    p46.Focus = p46.Focus or p47.Trophies[1].Id;
    p46.Panel.Heading.Text = (p47.Hooks or 1) >= 2 and "Hang two trophies" or "Hang a trophy";
    p46:Build();
    p46.Panel.Done.Visible = false;
    p46.Panel.Beams.Visible = true;
    p46.Bar.Visible = true;
    p46.Root.Visible = true;
    p46.Panel.Pop.Scale = 0.94;
    TweenService:Create(p46.Panel.Pop, TweenInfo_new_ret, {
        Scale = 1
    }):Play();
    p46.Fx:Play("Click");
    p46:Refresh();
end;

function u2.Build(u49) -- Line: 221
    -- upvalues: Storage (copy), u1 (copy)
    for _, v in u49.Hangers do
        v:Destroy();
    end;

    u49.Hangers = {};
    local u50 = {};

    for i, v in u49.Payload.Zones or {} do
        local v51 = u49.Panel.Beams:FindFirstChild("Row" .. i);

        if v51 then
            v51.Visible = true;
            v51.Zone.Label.Text = string.upper(v.Name);
            u50[v.Id] = v51;
        end;
    end;

    for i = 1, 3 do
        local v52 = u49.Panel.Beams:FindFirstChild("Row" .. i);
        local v53;

        if v52 then
            v52.Hangers.CanvasPosition = Vector2.zero;
            v53 = i;
        else
            v53 = i;
        end;
    end;

    for i = #(u49.Payload.Zones or {}) + 1, 3 do
        local v54 = u49.Panel.Beams:FindFirstChild("Row" .. i);
        local v55;

        if v54 then
            v54.Visible = false;
            v55 = i;
        else
            v55 = i;
        end;
    end;

    for i, v in u49.Payload.Trophies do
        local v56 = u50[v.Zone];

        if v56 then
            local v57 = Storage.UI.TrophyHangTemplate:Clone();
            v57.Name = v.Id;
            v57.LayoutOrder = i;
            v57.Parent = v56.Hangers;
            local v58 = v.Rank >= 1;
            local Body = v57.Body;
            Body.Lock.Visible = not v58;
            Body.View.ImageColor3 = v58 and Color3.new(1, 1, 1) or u1.Locked;
            Body.View.ImageTransparency = v58 and 0 or 0.3;
            Body.Tag.Label.Text = v58 and string.upper(v.Perk) or `{math.min(v.Kills[1] or 0, 5)} / 5 KILLS`;
            Body.Tag.ImageColor3 = v58 and u1.Bone or u1.Idle;
            Body.Rivets["R" .. 1].ImageColor3 = v.Rank >= 1 and u1.Amber or u1.Dim;
            Body.Rivets["R" .. 2].ImageColor3 = v.Rank >= 2 and u1.Amber or u1.Dim;
            Body.Rivets["R" .. 3].ImageColor3 = v.Rank >= 3 and u1.Amber or u1.Dim;
            u49:Show(Body.View, v.Id, -14);
            u49.Fx:Attach(v57, {
                Scale = 1.04,
                Press = 0.96,
                Flash = Body.Flash
            });
            v57.Activated:Connect(function() -- Line: 266
                -- upvalues: u49 (copy), v (copy)
                u49:Press(v);
            end);
            u49.Hangers[v.Id] = v57;
        end;
    end;

    task.defer(function() -- Line: 272
        -- upvalues: u50 (copy), u49 (copy)
        for _, v in u50 do
            u49:UpdateThumb(v);
        end;

        u49:Reveal(u49.Picks[1] or u49.Focus);
    end);
end;

function u2.Reveal(p59, p60) -- Line: 280
    if p60 then
        p60 = p59.Hangers[p60];
    end;

    local v61;

    if p60 then
        v61 = p60.Parent;
    else
        v61 = p60;
    end;

    if not (v61 and v61:IsA("ScrollingFrame")) then
        return;
    end;

    local v62 = p59:ScrollRange(v61);

    if v62 <= 1 then
        return;
    end;

    local v63 = (p60.AbsolutePosition.X - v61.AbsolutePosition.X) / p59:UiScale() + v61.CanvasPosition.X;
    local v64 = v61.AbsoluteWindowSize.X / p59:UiScale();
    local v65 = v63 + p60.AbsoluteSize.X / p59:UiScale();
    local X = v61.CanvasPosition.X;

    if v63 < X then
        X = v63 - 12;
    elseif X + v64 < v65 then
        X = v65 - v64 + 12;
    end;

    v61.CanvasPosition = Vector2.new(math.clamp(X, 0, v62), 0);
end;

function u2.Press(p66, p67) -- Line: 298
    if p66.Busy then
        return;
    end;

    p66.Focus = p67.Id;

    if p67.Rank >= 1 then
        local table_find_ret = table.find(p66.Picks, p67.Id);
        local v68 = p66.Payload.Hooks or 1;

        if table_find_ret then
            table.remove(p66.Picks, table_find_ret);
        elseif #p66.Picks < v68 then
            table.insert(p66.Picks, p67.Id);
        else
            p66.Picks[#p66.Picks] = p67.Id;
        end;
    end;

    p66:Refresh();
end;

function u2.Refresh(p69) -- Line: 315
    -- upvalues: u1 (copy), TweenService (copy), TweenInfo_new_ret2 (copy)
    local Payload = p69.Payload;

    if not Payload then
        return;
    end;

    for i, v in p69.Hangers do
        local table_find_ret = table.find(p69.Picks, i);
        local v70 = i == p69.Focus;
        local Body = v.Body;
        local v71;

        if table_find_ret == nil then
            v71 = false;
        else
            v71 = (Payload.Hooks or 1) >= 2;
        end;

        Body.Order.Visible = v71;
        Body.Order.Number.Text = tostring(table_find_ret or "");
        Body.Glow.ImageTransparency = table_find_ret and 0.55 or (v70 and 0.82 or 1);
        Body.Tag.ImageColor3 = table_find_ret and u1.Hot or (p69:Trophy(i).Rank >= 1 and u1.Bone or u1.Idle);
        Body.Tag.Label.TextColor3 = table_find_ret and u1.Hot or (p69:Trophy(i).Rank >= 1 and u1.Ivory or u1.Idle);
        TweenService:Create(Body, TweenInfo_new_ret2, {
            Position = UDim2.fromOffset(0, table_find_ret and -8 or 0)
        }):Play();
    end;

    local Sockets = p69.Panel.Hooks.Sockets;

    for i = 1, 2 do
        local v72 = Sockets["Hook" .. i];
        v72.Visible = i <= (Payload.Hooks or 1);
        local v73 = p69.Picks[i];
        local v74;

        if v73 then
            p69:Show(v72.View, v73, -10);
            v74 = i;
        else
            v74 = i;

            for _, child in v72.View:GetChildren() do
                if child:IsA("Model") then
                    child:Destroy();
                end;
            end;
        end;
    end;

    p69.Panel.Hooks.Label.Text = `HOOKS  {#p69.Picks} / {Payload.Hooks or 1}`;
    local v75 = p69:Trophy(p69.Focus);
    local Bar = p69.Bar;

    if v75 then
        local math_max_ret = math.max(v75.Rank, 1);
        Bar.TrophyName.Text = v75.Name;
        Bar.Perk.Text = string.upper(v75.Perk);
        Bar.Line.Text = v75.Texts[math_max_ret] or "";
        Bar.Line.TextColor3 = v75.Rank >= 1 and u1.Ivory or u1.Idle;
        p69:Show(Bar.View, v75.Id, -18);

        for i = 1, 3 do
            local v76 = Bar.Ranks["Rank" .. i];
            local v77 = Payload.Need and (Payload.Need[i] or {
                Kills = 5,
                Dread = 0
            }) or {
                Kills = 5,
                Dread = 0
            };
            local math_min_ret = math.min(v75.Kills[i] or 0, v77.Kills);
            local v78 = i <= v75.Rank;
            v76.Rivet.ImageColor3 = v78 and u1.Amber or u1.Dim;
            v76.Numeral.TextColor3 = v78 and u1.Amber or u1.Idle;
            v76.Value.Text = v75.Shorts and (v75.Shorts[i] or "") or "";
            v76.Value.TextColor3 = v78 and u1.Ivory or u1.Idle;
            local v79 = v77.Dread > 0 and (` at Dread {v77.Dread}` or "") or "";
            local Need = v76.Need;
            local v80;

            if v78 then
                v80 = i == 3 and (v75.Third or "") or "";
            else
                v80 = `{math_min_ret} / {v77.Kills} kills{v79}`;
            end;

            Need.Text = v80;
            local _ = i;
        end;
    end;

    local Mounted = Payload.Mounted;
    Bar.By.Text = Mounted and (Mounted.Mine and "Hung by you" or (`Hung by {Mounted.By}` or "")) or "";
    local v81;

    if #p69.Picks > 0 then
        v81 = not p69.Busy;
    else
        v81 = false;
    end;

    Bar.Confirm:SetAttribute("Disabled", not v81);
    Bar.Confirm.Title.TextTransparency = v81 and 0 or 0.45;
    Bar.Confirm.Title.Text = "Hang";
end;

function u2.Confirm(u82) -- Line: 375
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy)
    if u82.Busy or (not u82.Payload or #u82.Picks == 0) then
        u82.Fx:Play("Denied");

        return;
    end;

    u82.Busy = true;
    u82:Refresh();
    local table_clone_ret = table.clone(u82.Picks);
    local v83 = u82.Ui.PlayerClient.RequestPlayer:InvokeServer("UseStation", {
        Station = "TrophyRack",
        Choice = table_clone_ret
    });
    u82.Busy = false;

    if not v83 then
        u82.Fx:Play("Denied");
        u82:Refresh();

        return;
    end;

    u82.Fx:Play("Stamp");
    local v84 = {};

    for _, v in table_clone_ret do
        local v85 = u82:Trophy(v);
        local v86;

        if v85 then
            v86 = v85.Name or v;
        else
            v86 = v;
        end;

        table.insert(v84, v86);
    end;

    local Done = u82.Panel.Done;
    Done.Title.Text = "Hung";
    Done.Sub.Text = table.concat(v84, " and ");
    Done.Visible = true;
    Done.Pop.Scale = 0.7;
    TweenService:Create(Done.Pop, TweenInfo_new_ret, {
        Scale = 1
    }):Play();
    u82.Panel.Beams.Visible = false;
    u82.Bar.Visible = false;
    local Payload = u82.Payload;
    task.delay(1.4, function() -- Line: 405
        -- upvalues: u82 (copy), Payload (copy)
        if u82.Payload == Payload then
            u82:Close();
        end;
    end);
end;

function u2.Close(p87) -- Line: 412
    if not p87.Root.Visible then
        return;
    end;

    p87.Root.Visible = false;
    p87.Payload = nil;
    p87.Busy = false;

    for _, v in p87.Hangers do
        v:Destroy();
    end;

    p87.Hangers = {};
end;

function u2.OnState(p88, p89) -- Line: 423
    if p89 ~= "Camp" then
        p88:Close();
    end;
end;

return u2;