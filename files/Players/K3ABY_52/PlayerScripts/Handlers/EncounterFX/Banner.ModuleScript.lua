-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local v1 = {};
local u2 = {};
local u3 = false;
local TweenInfo_new_ret = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local TweenInfo_new_ret3 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local TweenInfo_new_ret4 = TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret5 = TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local u4 = 0;
local TweenInfo_new_ret6 = TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
local TweenInfo_new_ret7 = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local u5 = nil;

local function findTemplate() -- Line: 19
    -- upvalues: Players (copy)
    local v6 = Players.LocalPlayer:FindFirstChildOfClass("PlayerGui");

    if not v6 then
        return nil;
    end;

    for _, descendant in v6:GetDescendants() do
        if descendant.Name == "WaveBanner" and descendant:IsA("GuiObject") then
            return descendant;
        end;
    end;

    return nil;
end;

local function getBanner() -- Line: 30
    -- upvalues: findTemplate (copy)
    local v7 = findTemplate();

    if not v7 then
        return nil, nil;
    end;

    local EventBanner = v7.Parent:FindFirstChild("EventBanner");

    if not EventBanner then
        EventBanner = v7:Clone();
        EventBanner.Name = "EventBanner";
        EventBanner.Visible = false;
        EventBanner.Parent = v7.Parent;
    end;

    return EventBanner, v7;
end;

local function heraldShowing(p8) -- Line: 43
    local v9 = p8.Parent and p8.Parent:FindFirstChild("TurnHerald");
    local v10;

    if v9 == nil then
        v10 = false;
    else
        v10 = v9.Visible;
    end;

    return v10;
end;

local function waitClear(p11) -- Line: 48
    local v12 = os.clock() + 8;

    while true do
        if not p11.Visible then
            local v13 = p11.Parent and p11.Parent:FindFirstChild("TurnHerald");
            local v14;

            if v13 == nil then
                v14 = false;
            else
                v14 = v13.Visible;
            end;

            if not v14 then
                break;
            end;
        end;

        if os.clock() >= v12 then
            break;
        end;

        task.wait(0.1);
    end;
end;

local function show(p15) -- Line: 55
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy)
    local Group = p15.Group;
    Group.GroupTransparency = 1;
    Group.Size = UDim2.new(1.08, 0, 1.08, 0);
    p15.Visible = true;
    TweenService:Create(Group, TweenInfo_new_ret, {
        GroupTransparency = 0,
        Size = UDim2.new(1, 0, 1, 0)
    }):Play();
end;

local function hide(p16, p17) -- Line: 63
    -- upvalues: TweenService (copy)
    local v18 = TweenService:Create(p16.Group, p17, {
        GroupTransparency = 1
    });
    v18:Play();
    v18.Completed:Wait();
    p16.Visible = false;
end;

local function clearPin(p19) -- Line: 70
    -- upvalues: u4 (ref)
    u4 = u4 + 1;
    p19.Visible = false;
    p19:SetAttribute("Pinned", nil);
end;

local function watchFight(u20) -- Line: 76
    -- upvalues: u5 (ref), TweenService (copy), TweenInfo_new_ret6 (copy), TweenInfo_new_ret7 (copy), u4 (ref)
    if u5 == u20 then
        return;
    end;

    u5 = u20;
    local Parent = u20.Parent.Parent;
    local TargetPreview = u20.Parent:FindFirstChild("TargetPreview");

    if TargetPreview then
        TargetPreview:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 82
            -- upvalues: u20 (copy), TargetPreview (copy), TweenService (ref), TweenInfo_new_ret6 (ref), TweenInfo_new_ret7 (ref)
            if u20:GetAttribute("Pinned") == nil then
                return;
            end;

            local Visible = TargetPreview.Visible;
            TweenService:Create(u20.Group, Visible and TweenInfo_new_ret6 or TweenInfo_new_ret7, {
                GroupTransparency = Visible and 1 or 0,
                Position = UDim2.fromOffset(0, Visible and 18 or 0)
            }):Play();
        end);
    end;

    for _, v in { "Loading", "Voting", "Camp", "Gather" } do
        local u21 = Parent:FindFirstChild(v);

        if u21 then
            u21:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 91
                -- upvalues: u21 (copy), u20 (copy), u4 (ref)
                if u21.Visible then
                    local v22 = u20;
                    u4 = u4 + 1;
                    v22.Visible = false;
                    v22:SetAttribute("Pinned", nil);
                end;
            end);
        end;
    end;
end;

local function pin(p23, p24) -- Line: 100
    -- upvalues: watchFight (copy), u4 (ref), TweenService (copy), TweenInfo_new_ret4 (copy), TweenInfo_new_ret5 (copy)
    local v25 = p24.Parent and p24.Parent:FindFirstChild("EncounterNote");

    if not v25 or p23.Pin == false then
        return;
    end;

    watchFight(v25);
    local Group = v25.Group;
    Group.Eyebrow.Text = string.upper(p23.Eyebrow or "");
    Group.Eyebrow.Visible = (p23.Eyebrow or "") ~= "";
    Group.Eyebrow.TextColor3 = p23.Colour or p24.Group.Eyebrow.TextColor3;
    Group.Title.Text = p23.Title or "";
    Group.Flavour.Text = p23.Flavour or "";
    Group.Flavour.Visible = (p23.Flavour or "") ~= "";
    u4 = u4 + 1;
    v25:SetAttribute("Pinned", p23.Title or "");
    Group.GroupTransparency = 1;
    Group.Position = UDim2.fromOffset(-14, 0);
    v25.Visible = true;
    local TargetPreview = v25.Parent:FindFirstChild("TargetPreview");

    if not (TargetPreview and TargetPreview.Visible) then
        TweenService:Create(Group, TweenInfo_new_ret4, {
            GroupTransparency = 0,
            Position = UDim2.fromOffset(0, 0)
        }):Play();
    end;

    local TopRule = Group:FindFirstChild("TopRule");

    if TopRule then
        local BackgroundColor3 = TopRule.BackgroundColor3;
        TopRule.BackgroundColor3 = Color3.fromRGB(255, 214, 140);
        TweenService:Create(TopRule, TweenInfo_new_ret5, {
            BackgroundColor3 = BackgroundColor3
        }):Play();
    end;
end;

local function play(p26) -- Line: 128
    -- upvalues: findTemplate (copy), pin (copy), waitClear (copy), show (copy), TweenInfo_new_ret3 (copy), TweenService (copy), TweenInfo_new_ret2 (copy)
    local v27 = findTemplate();
    local v28;

    if v27 then
        v28 = v27.Parent:FindFirstChild("EventBanner");

        if not v28 then
            v28 = v27:Clone();
            v28.Name = "EventBanner";
            v28.Visible = false;
            v28.Parent = v27.Parent;
        end;
    else
        v28 = nil;
        v27 = nil;
    end;

    if not v28 then
        return;
    end;

    if p26.Quiet then
        pin(p26, v27);

        return;
    end;

    waitClear(v27);
    local Group = v28.Group;
    Group.Eyebrow.Text = string.upper(p26.Eyebrow or "");
    Group.Title.Text = p26.Title or "";
    Group.Flavour.Text = p26.Flavour or "";
    local v29;

    if p26.Flavour == nil then
        v29 = false;
    else
        v29 = p26.Flavour ~= "";
    end;

    Group.Flavour.Visible = v29;
    Group.Eyebrow.TextColor3 = p26.Colour or v27.Group.Eyebrow.TextColor3;
    show(v28);
    local v30 = p26.Hold or 3.2;

    while v30 > 0 do
        task.wait(0.1);
        v30 = v30 - 0.1;
        local v31 = v27.Parent and v27.Parent:FindFirstChild("TurnHerald");
        local v32;

        if v31 == nil then
            v32 = false;
        else
            v32 = v31.Visible;
        end;

        if v32 or v27.Visible then
            local v33 = TweenService:Create(v28.Group, TweenInfo_new_ret3, {
                GroupTransparency = 1
            });
            v33:Play();
            v33.Completed:Wait();
            v28.Visible = false;
            waitClear(v27);
            v30 = math.max(v30, 1.2);
            show(v28);
        end;
    end;

    pin(p26, v27);
    local v34 = TweenService:Create(v28.Group, TweenInfo_new_ret2, {
        GroupTransparency = 1
    });
    v34:Play();
    v34.Completed:Wait();
    v28.Visible = false;
end;

function v1.Show(p35) -- Line: 158
    -- upvalues: u2 (copy), u3 (ref), play (copy)
    p35.At = os.clock() + (p35.Delay or 0);
    table.insert(u2, p35);

    if u3 then
        return;
    end;

    u3 = true;
    task.spawn(function() -- Line: 163
        -- upvalues: u2 (ref), play (ref), u3 (ref)
        while #u2 > 0 do
            local table_remove_ret = table.remove(u2, 1);
            local v36 = (table_remove_ret.At or 0) - os.clock();

            if v36 > 0 then
                task.wait(v36);
            end;

            local success, result = pcall(play, table_remove_ret);

            if not success then
                warn("[EncounterFX] banner failed: " .. tostring(result));
            end;
        end;

        u3 = false;
    end);
end;

return v1;