-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local LocalPlayer = Players.LocalPlayer;
local u1 = {};
u1.__index = u1;
local u2 = { "Skybolt", "Larder", "Chimes", "Clutch", "Braces", "Holdouts" };
local Color3_fromRGB_ret = Color3.fromRGB(150, 142, 124);
local Color3_fromRGB_ret2 = Color3.fromRGB(226, 178, 112);
local Color3_fromRGB_ret3 = Color3.fromRGB(150, 142, 124);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 255, 255);
local Color3_fromRGB_ret5 = Color3.fromRGB(70, 64, 60);
local Color3_fromRGB_ret6 = Color3.fromRGB(255, 206, 120);
local TweenInfo_new_ret = TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);

function u1.new(p3) -- Line: 19
    -- upvalues: u1 (copy), LocalPlayer (copy), u2 (copy)
    local u4 = setmetatable({}, u1);
    u4.Gather = p3;
    u4.Root = p3.Stage:WaitForChild("Heart");
    u4.Row = u4.Root.Row;
    u4.Falls = u4.Root.Falls;
    u4.GameFolder = p3.GameFolder;
    u4.Connects = {};
    u4.Seen = {};

    local function refresh() -- Line: 28
        -- upvalues: u4 (copy)
        u4:Refresh();
    end;

    for _, v in { "GatherKind", "GatherActive", "HeartProgress" } do
        local Connects = u4.Connects;
        local AttributeChangedSignal = u4.GameFolder:GetAttributeChangedSignal(v);
        table.insert(Connects, AttributeChangedSignal:Connect(refresh));
    end;

    local Connects = u4.Connects;
    local AttributeChangedSignal = LocalPlayer:GetAttributeChangedSignal("HeartFalls");
    table.insert(Connects, AttributeChangedSignal:Connect(refresh));

    for _, v in u2 do
        local v5 = u4.Row:FindFirstChild(v);

        if v5 then
            v5.MouseEnter:Connect(function() -- Line: 38
                -- upvalues: u4 (copy), v (copy)
                u4:ShowTag(v, true);
            end);
            v5.MouseLeave:Connect(function() -- Line: 41
                -- upvalues: u4 (copy), v (copy)
                u4:ShowTag(v, false);
            end);
            v5.Activated:Connect(function() -- Line: 44
                -- upvalues: u4 (copy), v (copy)
                u4:ShowTag(v, true, 2);
            end);
        end;
    end;

    u4:Refresh();

    return u4;
end;

function u1.Active(p6) -- Line: 53
    local v7;

    if p6.GameFolder:GetAttribute("GatherKind") == "HeartTree" then
        v7 = p6.GameFolder:GetAttribute("HeartProgress") ~= nil;
    else
        v7 = false;
    end;

    return v7;
end;

function u1.Parse(p8) -- Line: 57
    local v9 = {};

    for i, v, v2 in string.gmatch(p8.GameFolder:GetAttribute("HeartProgress") or "", "(%a+)=(%d+)/(%d+)") do
        v9[i] = { tonumber(v), (tonumber(v2)) };
    end;

    return v9;
end;

function u1.ShowTag(u10, p11, p12, p13) -- Line: 65
    -- upvalues: u2 (copy)
    local v14 = u10.Row:FindFirstChild(p11);
    local u15;

    if v14 then
        u15 = v14:FindFirstChild("Tag");
    else
        u15 = v14;
    end;

    if not u15 then
        return;
    end;

    for _, v in u2 do
        local v16 = u10.Row:FindFirstChild(v);

        if v16 and (v16 ~= v14 and v16:FindFirstChild("Tag")) then
            v16.Tag.Visible = false;
        end;
    end;

    local u17 = {};
    u10.TagToken = u17;
    u15.Visible = p12;

    if p12 and p13 then
        task.delay(p13, function() -- Line: 79
            -- upvalues: u10 (copy), u17 (copy), u15 (copy)
            if u10.TagToken == u17 then
                u15.Visible = false;
            end;
        end);
    end;
end;

function u1.Pop(p18, p19) -- Line: 87
    -- upvalues: TweenService (copy), TweenInfo_new_ret (copy)
    p19.Size = UDim2.fromOffset(21.6, 21.6);
    TweenService:Create(p19, TweenInfo_new_ret, {
        Size = UDim2.fromOffset(12, 12)
    }):Play();
end;

function u1.Refresh(p20) -- Line: 92
    -- upvalues: u2 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy), TweenService (copy), TweenInfo_new_ret2 (copy), LocalPlayer (copy)
    local v21 = p20:Active();
    p20.Root.Visible = v21;

    if not v21 then
        table.clear(p20.Seen);

        return;
    end;

    local v22 = p20:Parse();

    for _, v in u2 do
        local v23 = p20.Row:FindFirstChild(v);
        local v24 = v22[v];

        if v23 and v24 then
            local math_min_ret = math.min(v24[1], v24[2]);
            local v25 = v24[2];
            local v26 = v25 <= math_min_ret;
            local v27 = p20.Seen[v];

            for i = 1, 4 do
                local v28 = v23.Pips:FindFirstChild("Pip" .. i);
                local v29;

                if v28 then
                    v28.Visible = i <= v25;
                    v28.ImageColor3 = i <= math_min_ret and Color3_fromRGB_ret6 or Color3_fromRGB_ret5;

                    if v27 and (i <= math_min_ret and v27 < i) then
                        p20:Pop(v28);
                        v29 = i;
                    else
                        v29 = i;
                    end;
                else
                    v29 = i;
                end;
            end;

            v23.Ring.ImageColor3 = v26 and Color3_fromRGB_ret2 or Color3_fromRGB_ret;
            v23.Icon.ImageColor3 = math_min_ret > 0 and Color3_fromRGB_ret4 or Color3_fromRGB_ret3;
            v23.Check.Visible = v26;

            if v26 and not v23.Glow.Visible then
                v23.Glow.Visible = true;

                if v27 then
                    v23.Glow.ImageTransparency = 0;
                    TweenService:Create(v23.Glow, TweenInfo_new_ret2, {
                        ImageTransparency = 0.3
                    }):Play();
                else
                    v23.Glow.ImageTransparency = 0.3;
                end;
            elseif not v26 then
                v23.Glow.Visible = false;
            end;

            p20.Seen[v] = math_min_ret;
        end;
    end;

    local Count = p20.Falls.Count;
    local v30 = LocalPlayer:GetAttribute("HeartFalls") or 0;
    Count.Text = tostring(v30);
end;

function u1.OnState(p31, p32) -- Line: 137
    p31:Refresh();
end;

return u1;