-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = { 0, 1, 2, 1, 3, 5, 4, 5, 3, 1, 2, 1, 0 };
local u2 = {
    Color3.fromRGB(255, 244, 214),
    Color3.fromRGB(255, 196, 96),
    Color3.fromRGB(232, 120, 46),
    Color3.fromRGB(150, 52, 30)
};
local Color3_fromRGB_ret = Color3.fromRGB(255, 240, 204);
local Color3_fromRGB_ret2 = Color3.fromRGB(120, 72, 32);
local u3 = {};
local u4 = nil;
local u5 = 0;
local v6 = {
    EmberRamp = u2
};

local function isShown(p7) -- Line: 22
    while p7 and not p7:IsA("LayerCollector") do
        if p7:IsA("GuiObject") and not p7.Visible then
            return false;
        end;

        p7 = p7.Parent;
    end;

    local v8;

    if p7 == nil then
        v8 = false;
    else
        v8 = p7.Enabled;
    end;

    return v8;
end;

local function rampAt(p9, p10) -- Line: 33
    local v11 = math.floor(p10 * #p9) + 1;

    return p9[math.clamp(v11, 1, #p9)];
end;

local function quarter(p12) -- Line: 37
    local v13 = math.clamp(p12, 0, 1) * 4;

    return math.round(v13) / 4;
end;

local function range(p14, p15, p16) -- Line: 41
    if p14 then
        p15 = p14[1] or p15;
    end;

    if p14 then
        p16 = p14[2] or p16;
    end;

    return p15 + math.random() * (p16 - p15);
end;

local function step(p17) -- Line: 47
    -- upvalues: u5 (ref), u3 (copy), isShown (copy), u4 (ref)
    u5 = u5 + p17;

    if u5 < 0.03333333333333333 then
        return;
    end;

    local math_min_ret = math.min(u5, 0.25);
    u5 = 0;
    local os_clock_ret = os.clock();

    for i = #u3, 1, -1 do
        local v18 = u3[i];
        local v19;

        if v18.Dead or not v18.Root.Parent then
            table.remove(u3, i);

            if v18.Cleanup then
                v18.Cleanup(v18);
                v19 = i;
            else
                v19 = i;
            end;
        else
            if v18.CheckAt <= os_clock_ret then
                v18.CheckAt = os_clock_ret + 0.25;
                v18.Shown = isShown(v18.Root);
            end;

            local v20 = v18.Shown and (not v18.Active or v18.Active());
            v18.Hot = v18.Hot + ((v20 and (v18.Target or 0) or 0) - v18.Hot) * math.min(1, math_min_ret * 6);

            if v20 or v18.Live then
                v18.Update(v18, os_clock_ret, math_min_ret, v20);
                v19 = i;
            else
                v19 = i;
            end;
        end;
    end;

    if #u3 == 0 and u4 then
        u4:Disconnect();
        u4 = nil;
    end;
end;

local function add(u21) -- Line: 78
    -- upvalues: u3 (copy), u4 (ref), RunService (copy), step (copy)
    u21.CheckAt = 0;
    u21.Shown = false;
    u21.Hot = 0;
    u21.Target = 0;
    u21.Seed = math.random() * 100;
    table.insert(u3, u21);

    if not u4 then
        u4 = RunService.Heartbeat:Connect(step);
    end;

    return {
        Item = u21,

        SetHot = function(p22) -- Line: 90, Name: SetHot
            -- upvalues: u21 (copy)
            u21.Target = p22 and 1 or 0;
        end,

        Stop = function() -- Line: 93, Name: Stop
            -- upvalues: u21 (copy)
            u21.Dead = true;
        end
    };
end;

local function pixel(p23, p24) -- Line: 99
    local Frame = Instance.new("Frame");
    Frame.Name = "Mote";
    Frame.BorderSizePixel = 0;
    Frame.BackgroundTransparency = 1;
    Frame.ZIndex = p24;
    Frame.Parent = p23;

    return Frame;
end;

function v6.Breath(u25, p26) -- Line: 109
    -- upvalues: add (copy)
    local u27 = p26 or {};
    local u28 = u27.Low or 0.6;
    local u29 = u27.High or 0.08;

    return add({
        Root = u25,
        Active = u27.Active,

        Update = function(p30, p31) -- Line: 116, Name: Update
            -- upvalues: u25 (copy), u28 (copy), u29 (copy), u27 (ref)
            local v32 = p31 + p30.Seed;
            local v33 = math.sin(v32 * 1.6) * 0.22 + 0.45 + 0.3 * math.noise(v32 * 0.9, p30.Seed) + p30.Hot * 0.5;
            local math_noise_ret = math.noise(v32 * 8.5, p30.Seed + 3);

            if math_noise_ret > 0.25 then
                v33 = v33 + (math_noise_ret - 0.25) * (0.5 + p30.Hot);
            end;

            u25.ImageTransparency = u28 + (u29 - u28) * math.clamp(v33, 0, 1);

            if u27.Colour and u27.HotColour then
                u25.ImageColor3 = u27.Colour:Lerp(u27.HotColour, p30.Hot);
            end;
        end
    });
end;

function v6.Embers(u34, p35) -- Line: 131
    -- upvalues: u2 (copy), add (copy)
    local u36 = p35 or {};
    local u37 = u36.Ramp or u2;
    local u38 = u36.Grid or 2;
    local u39 = u36.Limit or 24;
    local u40 = u36.Sizes or { 2, 2, 3 };
    local u41 = {};
    local u42 = {};
    local u43 = 0;

    return add({
        Live = true,
        Root = u34,
        Active = u36.Active,

        Cleanup = function() -- Line: 144, Name: Cleanup
            -- upvalues: u41 (copy), u42 (copy)
            for _, v in u41 do
                v.Frame:Destroy();
            end;

            for _, v in u42 do
                v:Destroy();
            end;
        end,

        Update = function(p44, p45, p46, p47) -- Line: 152, Name: Update
            -- upvalues: u43 (ref), u36 (ref), u41 (copy), u39 (copy), u42 (copy), u34 (copy), u40 (copy), u38 (copy), u37 (copy)
            if p47 then
                u43 = u43 + p46 * ((u36.Rate or 2) + p44.Hot * ((u36.HotRate or 8) - (u36.Rate or 2)));
            end;

            while u43 >= 1 and #u41 < u39 do
                u43 = u43 - 1;
                local table_remove_ret = table.remove(u42);

                if not table_remove_ret then
                    local v48 = u36.ZIndex or u34.ZIndex;
                    table_remove_ret = Instance.new("Frame");
                    table_remove_ret.Name = "Mote";
                    table_remove_ret.BorderSizePixel = 0;
                    table_remove_ret.BackgroundTransparency = 1;
                    table_remove_ret.ZIndex = v48;
                    table_remove_ret.Parent = u34;
                end;

                local v49 = u40[math.random(#u40)];
                local UDim2_fromOffset = UDim2.fromOffset;
                local v50;

                if math.random() < 0.3 then
                    v50 = v49 * 2 or v49;
                else
                    v50 = v49;
                end;

                table_remove_ret.Size = UDim2_fromOffset(v49, v50);
                local v51 = {
                    Dx = 0,
                    Age = 0,
                    Frame = table_remove_ret,
                    X = 0.5 + (math.random() + math.random() + math.random() - 1.5) / 1.5 * (u36.Spread or 0.42),
                    Dy = -(u36.Inset or 3)
                };
                local Speed = u36.Speed;
                local v52 = Speed and (Speed[1] or 16) or 16;
                local v53 = Speed and Speed[2] or 30;
                v51.Speed = v52 + math.random() * (v53 - v52);
                local Life = u36.Life;
                local v54 = Life and (Life[1] or 1) or 1;
                local v55 = Life and Life[2] or 2;
                v51.Life = v54 + math.random() * (v55 - v54);
                v51.Seed = math.random() * 10;
                table.insert(u41, v51);
            end;

            u43 = math.min(u43, 1);

            for i = #u41, 1, -1 do
                local v56 = u41[i];
                v56.Age = v56.Age + p46;
                local v57 = v56.Age / v56.Life;
                local v58;

                if v57 >= 1 then
                    v56.Frame.BackgroundTransparency = 1;
                    table.insert(u42, v56.Frame);
                    table.remove(u41, i);
                    v58 = i;
                else
                    v56.Dy = v56.Dy - v56.Speed * p46;
                    v56.Dx = v56.Dx + math.sin(p45 * 2.4 + v56.Seed) * 6 * p46;
                    local v59 = math.sin(p45 * 18 + v56.Seed * 5) * 0.35 + 0.65;
                    v56.Frame.Position = UDim2.new(v56.X, math.floor(v56.Dx / u38) * u38, 1, math.floor(v56.Dy / u38) * u38);
                    local Frame = v56.Frame;
                    local v60 = u37;
                    local v61 = math.floor((0.15 + v57 * 0.8) * #v60) + 1;
                    Frame.BackgroundColor3 = v60[math.clamp(v61, 1, #v60)];
                    local Frame2 = v56.Frame;
                    local v62 = math.clamp((1 - v57) * v59, 0, 1) * 4;
                    Frame2.BackgroundTransparency = 1 - math.round(v62) / 4;
                    v58 = i;
                end;
            end;
        end
    });
end;

function v6.Fuse(u63, p64) -- Line: 195
    -- upvalues: u2 (copy), add (copy)
    local u65 = p64 or {};
    local u66 = u65.Ramp or u2;
    local u67 = u65.Inset or 5;
    local u68 = u65.Margin or 8;
    local u69 = u65.Run or 1.3;
    local u70 = u65.Rest or 0.5;
    local u71 = u65.ZIndex or u63.ZIndex;
    local Frame = Instance.new("Frame");
    Frame.Name = "Mote";
    Frame.BorderSizePixel = 0;
    Frame.BackgroundTransparency = 1;
    Frame.ZIndex = u71 + 1;
    Frame.Parent = u63;
    Frame.Size = UDim2.fromOffset(4, 3);
    Frame.AnchorPoint = Vector2.new(0.5, 1);
    Frame.BackgroundColor3 = u66[1];
    local u72 = {};
    local u73 = {};
    local u74 = {};
    local u75 = nil;

    local function place(p76, p77, p78, p79) -- Line: 211
        -- upvalues: u68 (copy)
        p76.Position = UDim2.new(p77, math.round(u68 - 2 * u68 * p77 + p78), 1, (math.round(p79)));
    end;

    local v100 = add({
        Live = true,
        Root = u63,
        Active = u65.Active,

        Cleanup = function() -- Line: 218, Name: Cleanup
            -- upvalues: Frame (copy), u72 (copy), u73 (copy), u74 (copy)
            Frame:Destroy();

            for _, v in { u72, u73 } do
                for _, v2 in v do
                    v2.Frame:Destroy();
                end;
            end;

            for _, v in u74 do
                v:Destroy();
            end;
        end,

        Update = function(p80, p81, p82, p83) -- Line: 229, Name: Update
            -- upvalues: u75 (ref), Frame (copy), u69 (copy), u67 (copy), u68 (copy), u72 (copy), u74 (copy), u63 (copy), u71 (copy), u65 (ref), u73 (copy), u70 (copy), u66 (copy)
            if p83 and (p80.Target > 0 and not u75) then
                u75 = 0;
            end;

            Frame.BackgroundTransparency = 1;

            if u75 then
                u75 = u75 + p82;

                if u75 < u69 then
                    local v84 = u75 / u69;
                    Frame.BackgroundTransparency = 0;
                    Frame.Position = UDim2.new(v84, math.round(u68 - 2 * u68 * v84 + 0), 1, (math.round(-u67 + 1)));

                    if #u72 < 60 then
                        local table_remove_ret = table.remove(u74);

                        if not table_remove_ret then
                            table_remove_ret = Instance.new("Frame");
                            table_remove_ret.Name = "Mote";
                            table_remove_ret.BorderSizePixel = 0;
                            table_remove_ret.BackgroundTransparency = 1;
                            table_remove_ret.ZIndex = u71;
                            table_remove_ret.Parent = u63;
                        end;

                        table_remove_ret.Size = UDim2.fromOffset(2, 2);
                        table_remove_ret.AnchorPoint = Vector2.new(0.5, 1);
                        local v85 = -u67 + (math.random() < 0.3 and -1 or 0);
                        table_remove_ret.Position = UDim2.new(v84, math.round(u68 - 2 * u68 * v84 + 0), 1, (math.round(v85)));
                        table.insert(u72, {
                            Age = 0,
                            Frame = table_remove_ret
                        });
                    end;

                    if math.random() < p82 * (u65.SparkRate or 9) then
                        local table_remove_ret = table.remove(u74);

                        if not table_remove_ret then
                            table_remove_ret = Instance.new("Frame");
                            table_remove_ret.Name = "Mote";
                            table_remove_ret.BorderSizePixel = 0;
                            table_remove_ret.BackgroundTransparency = 1;
                            table_remove_ret.ZIndex = u71 + 1;
                            table_remove_ret.Parent = u63;
                        end;

                        table_remove_ret.Size = UDim2.fromOffset(2, 2);
                        table_remove_ret.AnchorPoint = Vector2.new(0.5, 1);
                        local v86 = {
                            Dx = 0,
                            Age = 0,
                            Frame = table_remove_ret,
                            P = v84,
                            Dy = -u67,
                            Vx = (math.random() - 0.3) * 40,
                            Vy = -(50 + math.random() * 50),
                            Life = 0.35 + math.random() * 0.3
                        };
                        table.insert(u73, v86);
                    end;
                elseif u75 >= u69 + u70 then
                    u75 = p83 and p80.Target > 0 and 0 or nil;
                end;
            end;

            for i = #u72, 1, -1 do
                local v87 = u72[i];
                v87.Age = v87.Age + p82 / (u65.Cool or 0.9);
                local v88;

                if v87.Age >= 1 then
                    v87.Frame.BackgroundTransparency = 1;
                    table.insert(u74, v87.Frame);
                    table.remove(u72, i);
                    v88 = i;
                else
                    local Frame2 = v87.Frame;
                    local v89 = u66;
                    local v90 = math.floor(v87.Age * #v89) + 1;
                    Frame2.BackgroundColor3 = v89[math.clamp(v90, 1, #v89)];
                    local Frame3 = v87.Frame;
                    local v91 = math.clamp(1 - v87.Age, 0, 1) * 4;
                    Frame3.BackgroundTransparency = 1 - math.round(v91) / 4;
                    v88 = i;
                end;
            end;

            for i = #u73, 1, -1 do
                local v92 = u73[i];
                v92.Age = v92.Age + p82;
                local v93;

                if v92.Age >= v92.Life then
                    v92.Frame.BackgroundTransparency = 1;
                    table.insert(u74, v92.Frame);
                    table.remove(u73, i);
                    v93 = i;
                else
                    v92.Vy = v92.Vy + 160 * p82;
                    v92.Dx = v92.Dx + v92.Vx * p82;
                    v92.Dy = v92.Dy + v92.Vy * p82;
                    local Frame2 = v92.Frame;
                    local P = v92.P;
                    local v94 = math.floor(v92.Dx / 2) * 2;
                    local v95 = math.floor(v92.Dy / 2) * 2;
                    Frame2.Position = UDim2.new(P, math.round(u68 - 2 * u68 * P + v94), 1, (math.round(v95)));
                    local v96 = v92.Age / v92.Life;
                    local Frame3 = v92.Frame;
                    local v97 = u66;
                    local v98 = math.floor(v96 * 0.8 * #v97) + 1;
                    Frame3.BackgroundColor3 = v97[math.clamp(v98, 1, #v97)];
                    local Frame4 = v92.Frame;
                    local v99 = math.clamp(1 - v96, 0, 1) * 4;
                    Frame4.BackgroundTransparency = 1 - math.round(v99) / 4;
                    v93 = i;
                end;
            end;
        end
    });

    function v100.Fire() -- Line: 288
        -- upvalues: u75 (ref)
        u75 = u75 or 0;
    end;

    return v100;
end;

function v6.Rail(p101, p102) -- Line: 294
    -- upvalues: Color3_fromRGB_ret (copy), add (copy)
    local u103 = p102 or {};
    local u104 = p101:FindFirstChild("Catch") or Instance.new("ImageLabel");
    u104.Name = "Catch";
    u104.BackgroundTransparency = 1;
    u104.BorderSizePixel = 0;
    u104.Image = p101.Image;
    u104.ScaleType = p101.ScaleType;
    u104.SliceCenter = p101.SliceCenter;
    u104.SliceScale = p101.SliceScale;
    u104.ResampleMode = p101.ResampleMode;
    u104.Size = UDim2.fromScale(1, 1);
    u104.ZIndex = p101.ZIndex + 1;
    u104.ImageColor3 = u103.Colour or Color3_fromRGB_ret;
    u104.ImageTransparency = 1;
    u104.Parent = p101;
    local u105 = u104:FindFirstChildOfClass("UIGradient") or Instance.new("UIGradient");
    u105.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.43, 1),
        NumberSequenceKeypoint.new(0.49, 0.1),
        NumberSequenceKeypoint.new(0.51, 0.1),
        NumberSequenceKeypoint.new(0.57, 1),
        NumberSequenceKeypoint.new(1, 1)
    });
    u105.Parent = u104;
    local u106 = u103.Period or 0.9;
    local u107 = nil;
    local u108 = os.clock() + (u103.Every or (1 / 0));

    return add({
        Root = p101,
        Active = u103.Active,

        Cleanup = function() -- Line: 326, Name: Cleanup
            -- upvalues: u104 (copy)
            u104:Destroy();
        end,

        Update = function(p109, p110, p111) -- Line: 329, Name: Update
            -- upvalues: u107 (ref), u108 (ref), u103 (ref), u106 (copy), u104 (copy), u105 (copy)
            if not (u107 or p109.Target <= 0 and u108 > p110) then
                u107 = 0;
                u108 = p110 + (u103.Every or (1 / 0));
            end;

            if u107 then
                u107 = u107 + p111 * (1 + p109.Hot * 0.6);
                local v112 = u107 / u106;

                if v112 >= 1 then
                    u107 = p109.Target > 0 and -0.7 or nil;
                    u104.ImageTransparency = 1;

                    return;
                end;

                if v112 >= 0 then
                    u104.ImageTransparency = 0;
                    u105.Offset = Vector2.new(-0.62 + 1.24 * v112, 0);
                end;
            end;
        end
    });
end;

function v6.Runes(p113, p114) -- Line: 349
    -- upvalues: u1 (copy), Color3_fromRGB_ret2 (copy), add (copy), u2 (copy)
    local u115 = p114 or {};
    local v116 = u115.Count or #u1;
    local v117 = u115.Size or 12;
    local Frame = Instance.new("Frame");
    Frame.Name = "Sigils";
    Frame.BackgroundTransparency = 1;
    Frame.AnchorPoint = Vector2.new(0.5, 1);
    Frame.Position = UDim2.new(0.5, 0, 1, -(u115.Inset or 2));
    Frame.Size = UDim2.new(1, -(u115.Margin or 16), 0, v117);
    Frame.ZIndex = u115.ZIndex or p113.ZIndex;
    Frame.Parent = p113;
    local UIListLayout = Instance.new("UIListLayout");
    UIListLayout.FillDirection = Enum.FillDirection.Horizontal;
    UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center;
    UIListLayout.HorizontalFlex = Enum.UIFlexAlignment.SpaceEvenly;
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder;
    UIListLayout.Parent = Frame;
    local u118 = {};

    for i = 1, v116 do
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = "Sigil";
        ImageLabel.LayoutOrder = i;
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Size = UDim2.fromOffset(v117, v117);
        ImageLabel.Image = "rbxassetid://88679086450320";
        ImageLabel.ImageRectSize = Vector2.new(24, 24);
        ImageLabel.ImageRectOffset = Vector2.new(u1[(i - 1) % #u1 + 1] * 24, 0);
        ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated;
        ImageLabel.ImageColor3 = u115.Base or Color3_fromRGB_ret2;
        ImageLabel.ImageTransparency = 0.7;
        ImageLabel.ZIndex = Frame.ZIndex;
        ImageLabel.Parent = Frame;
        table.insert(u118, ImageLabel);
        local _ = i;
    end;

    local u119 = u115.Every or 4.5;
    local u120 = u115.Step or 0.09;
    local u121 = u119 - 0.6;

    return add({
        Root = p113,
        Active = u115.Active,

        Cleanup = function() -- Line: 390, Name: Cleanup
            -- upvalues: Frame (copy)
            Frame:Destroy();
        end,

        Update = function(p122, p123, p124) -- Line: 393, Name: Update
            -- upvalues: u121 (ref), u119 (copy), u118 (copy), u120 (copy), u2 (ref), u115 (ref), Color3_fromRGB_ret2 (ref)
            u121 = u121 + p124;

            if u119 <= u121 then
                u121 = 0;
            end;

            for i, v in u118 do
                local v125 = u121 - (i - 1) * u120;
                local v126 = v125 > 0 and math.max(0, 1 - v125 / 0.6) or 0;
                local v127 = p122.Hot * (math.sin(p123 * 5 + i) * 0.25 + 0.55);
                local math_max_ret = math.max(v126, v127);
                local v128 = math.clamp(math_max_ret, 0, 1) * 4;
                local v129 = math.round(v128) / 4;
                v.ImageColor3 = v129 > 0.7 and u2[1] or v129 > 0 and u2[2] or (u115.Base or Color3_fromRGB_ret2);
                v.ImageTransparency = v129 > 0 and 1 - v129 or 0.7;
            end;
        end
    });
end;

return v6;