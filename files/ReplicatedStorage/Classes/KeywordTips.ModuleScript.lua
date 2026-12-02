-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local GuiService = game:GetService("GuiService");
local UserInputService = game:GetService("UserInputService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local EffectData = require(ReplicatedStorage.Data.EffectData);
local UI = ReplicatedStorage:WaitForChild("Storage"):WaitForChild("UI");
local u1 = {};
local u2 = {
    Buff = Color3.fromRGB(143, 206, 150),
    Debuff = Color3.fromRGB(236, 124, 104),
    Effect = Color3.fromRGB(201, 192, 168),
    Rhythm = Color3.fromRGB(122, 168, 236)
};
local u3 = {
    Buff = "BUFF",
    Debuff = "DEBUFF",
    Effect = "EFFECT",
    Rhythm = "RHYTHM"
};
local u4 = nil;
local u5 = {};
local u6 = nil;
local u7 = nil;
local u8 = nil;
local u9 = nil;
local u10 = nil;
local u11 = nil;
local u12 = false;
local u13 = 0;

local function colourKey(p14) -- Line: 29
    return string.format("%d,%d,%d", math.round(p14.R * 255), math.round(p14.G * 255), (math.round(p14.B * 255)));
end;

local u15 = nil;
local u16 = nil;

local function buildIndex() -- Line: 36
    -- upvalues: u4 (ref), EffectData (copy)
    u4 = {};

    for i, v in EffectData do
        if type(v) == "table" and (v.Label and typeof(v.Colour) == "Color3") then
            local Colour = v.Colour;
            u4[v.Label .. "|" .. string.format("%d,%d,%d", math.round(Colour.R * 255), math.round(Colour.G * 255), (math.round(Colour.B * 255)))] = i;
        end;
    end;
end;

local function buildMarks() -- Line: 45
    -- upvalues: u15 (ref), EffectData (copy), u16 (ref), ReplicatedStorage (copy)
    u15 = {};

    for _, v in EffectData do
        if type(v) == "table" and (v.Label and (v.Short and typeof(v.Colour) == "Color3")) then
            local v17 = {
                Label = v.Label
            };
            local Colour = v.Colour;
            v17.Tag = string.format("<font color=\"rgb(%s)\"><b>%s</b></font>", string.format("%d,%d,%d", math.round(Colour.R * 255), math.round(Colour.G * 255), (math.round(Colour.B * 255))), v.Label);
            table.insert(u15, v17);
        end;
    end;

    table.sort(u15, function(p18, p19) -- Line: 52
        return #p18.Label > #p19.Label;
    end);
    u16 = {};
    local v20 = {};

    for _, v in u15 do
        v20[v.Label] = true;
    end;

    local success, result = pcall(require, ReplicatedStorage.Data.ActionData);

    if not success or type(result) ~= "table" then
        return;
    end;

    local v21 = {};

    for _, v in result do
        local v22;

        if type(v) == "table" then
            v22 = v.Name;
        else
            v22 = false;
        end;

        if type(v22) == "string" and not (v20[v22] or v21[v22]) then
            for _, v2 in u15 do
                local string_find_ret, v23 = string.find(v22, v2.Label, 1, true);

                if string_find_ret and (string_find_ret == 1 or not string.find(string.sub(v22, string_find_ret - 1, string_find_ret - 1), "[%w\']")) and not string.find(string.sub(v22, v23 + 1, v23 + 1), "%w") then
                    v21[v22] = true;
                    table.insert(u16, v22);
                    break;
                end;
            end;
        end;
    end;

    table.sort(u16, function(p24, p25) -- Line: 78
        return #p24 > #p25;
    end);
end;

function u1.Mark(p26) -- Line: 83
    -- upvalues: u15 (ref), buildMarks (copy), u16 (ref)
    if type(p26) ~= "string" or p26 == "" then
        return p26;
    end;

    if not u15 then
        buildMarks();
    end;

    local v27 = #p26;
    local v28 = 1;
    local v29 = 0;
    local v30 = {};

    while true do
        local v31;

        while true do
            if v28 > v27 then
                return table.concat(v30);
            end;

            v31 = string.sub(p26, v28, v28);

            if v31 ~= "<" then
                break;
            end;

            local v32 = string.find(p26, ">", v28, true) or v27;
            local string_sub_ret = string.sub(p26, v28, v32);

            if string.sub(string_sub_ret, 1, 5) == "<font" then
                v29 = v29 + 1;
            elseif string_sub_ret == "</font>" then
                v29 = math.max(0, v29 - 1);
            end;

            table.insert(v30, string_sub_ret);
            v28 = v32 + 1;
        end;

        local v33 = nil;
        local v34 = nil;

        if v29 == 0 and (v28 == 1 or not string.find(string.sub(p26, v28 - 1, v28 - 1), "[%w\']")) then
            for _, v in u16 do
                local v35 = #v;

                if string.sub(p26, v28, v28 + v35 - 1) == v and not string.find(string.sub(p26, v28 + v35, v28 + v35), "%w") then
                    v34 = v;
                    break;
                end;
            end;
        end;

        if v29 == 0 and not (v34 or v28 ~= 1 and string.find(string.sub(p26, v28 - 1, v28 - 1), "[%w\']")) then
            for _, v in u15 do
                local v36 = #v.Label;

                if string.sub(p26, v28, v28 + v36 - 1) == v.Label and not string.find(string.sub(p26, v28 + v36, v28 + v36), "%w") then
                    v33 = v;
                    break;
                end;
            end;
        end;

        if v34 then
            table.insert(v30, v34);
            v28 = v28 + #v34;
        elseif v33 then
            table.insert(v30, v33.Tag);
            v28 = v28 + #v33.Label;
        else
            table.insert(v30, v31);
            v28 = v28 + 1;
        end;
    end;
end;

local function effectiveScale(p37) -- Line: 142
    local v38 = 1;

    while p37 and not p37:IsA("LayerCollector") do
        for _, child in p37:GetChildren() do
            if child:IsA("UIScale") then
                v38 = v38 * child.Scale;
            end;
        end;

        p37 = p37.Parent;
    end;

    return v38;
end;

local function tokenize(p39) -- Line: 156
    -- upvalues: u4 (ref), buildIndex (copy)
    local v40, v41;

    if u4 then
        v40 = 1;
        v41 = {};
    else
        buildIndex();
        v40 = 1;
        v41 = {};
    end;

    while true do
        local string_find_ret, v42, v43, v44, v45, v46 = string.find(p39, "<font color=\"rgb%((%d+),(%d+),(%d+)%)\"><b>(.-)</b></font>", v40);
        local v47 = string_find_ret and string_find_ret - 1 or #p39;

        if v40 <= v47 then
            local v48 = {
                Bold = false,
                Text = string.gsub(string.sub(p39, v40, v47), "<[^>]->", "")
            };
            table.insert(v41, v48);
        end;

        if not string_find_ret then
            break;
        end;

        local v49 = {
            Bold = true,
            Text = v46,
            Key = u4[v46 .. "|" .. v43 .. "," .. v44 .. "," .. v45],
            Colour = Color3.fromRGB(tonumber(v43), tonumber(v44), (tonumber(v45)))
        };
        table.insert(v41, v49);
        v40 = v42 + 1;
    end;

    local v50 = {};
    local v51 = {};

    for _, v in v41 do
        local v52 = v;
        local v53 = 1;

        while v53 <= #v52.Text do
            local string_find_ret = string.find(v52.Text, "[ \n]", v53);
            local string_sub_ret = string.sub(v52.Text, v53, (string_find_ret or #v52.Text + 1) - 1);

            if string_sub_ret ~= "" then
                table.insert(v51, {
                    Text = string_sub_ret,
                    Bold = v52.Bold,
                    Key = v52.Key,
                    Colour = v52.Colour
                });
            end;

            if not string_find_ret then
                break;
            end;

            if #v51 > 0 then
                local v54 = {
                    Pieces = v51,
                    Break = string.sub(v52.Text, string_find_ret, string_find_ret) == "\n"
                };
                table.insert(v50, v54);
                v51 = {};
            elseif string.sub(v52.Text, string_find_ret, string_find_ret) == "\n" and #v50 > 0 then
                v50[#v50].Break = true;
            end;

            v53 = string_find_ret + 1;
        end;
    end;

    if #v51 > 0 then
        table.insert(v50, {
            Pieces = v51
        });
    end;

    return v50;
end;

local function richOf(p55, p56) -- Line: 205
    local v57 = {};

    for i = 1, p56 or #p55 do
        local v58 = p55[i];
        table.insert(v57, v58.Bold and "<b>" .. v58.Text .. "</b>" or v58.Text);
        local _ = i;
    end;

    return table.concat(v57);
end;

local function cardGui() -- Line: 214
    -- upvalues: u7 (ref), Players (copy), u6 (ref), UI (copy), u12 (ref), u13 (ref), u1 (copy)
    if u7 and u7.Parent then
        return u7;
    end;

    local LocalPlayer = Players.LocalPlayer;
    u6 = Instance.new("ScreenGui");
    u6.Name = "KeywordTips";
    u6.IgnoreGuiInset = true;
    u6.DisplayOrder = 60;
    u6.ResetOnSpawn = false;
    u6.ZIndexBehavior = Enum.ZIndexBehavior.Sibling;
    u7 = UI:WaitForChild("KeywordCardTemplate"):Clone();
    u7.Name = "Card";
    u7.Visible = false;
    u7.Parent = u6;
    u7.MouseEnter:Connect(function() -- Line: 229
        -- upvalues: u12 (ref), u13 (ref)
        u12 = true;
        u13 = u13 + 1;
    end);
    u7.MouseLeave:Connect(function() -- Line: 233
        -- upvalues: u12 (ref), u1 (ref)
        u12 = false;
        u1.ScheduleHide();
    end);
    u6.Parent = LocalPlayer:WaitForChild("PlayerGui");

    return u7;
end;

local function placeCard(p59, p60) -- Line: 241
    -- upvalues: cardGui (copy), u6 (ref), effectiveScale (copy), GuiService (copy)
    local v61 = cardGui();
    local AbsoluteSize = u6.AbsoluteSize;
    local math_min_ret = math.min(AbsoluteSize.X / 1920, AbsoluteSize.Y / 1080);
    local math_clamp_ret = math.clamp(math_min_ret, 0.6, 1.25);
    local v62 = effectiveScale(p59);
    local math_max_ret = math.max(v62, math_clamp_ret);
    v61.CardScale.Scale = math_max_ret;
    local GuiInset = GuiService:GetGuiInset();
    local v63 = p60 or p59;
    local AbsolutePosition = v63.AbsolutePosition;
    local AbsoluteSize2 = v61.AbsoluteSize;
    local v64 = math_max_ret * 10;
    local v65 = AbsolutePosition.X + v63.AbsoluteSize.X + v64;

    if v65 + AbsoluteSize2.X > AbsoluteSize.X - 6 then
        v65 = AbsolutePosition.X - v64 - AbsoluteSize2.X;
    end;

    if v65 < 6 then
        local X = p59.AbsolutePosition.X;
        local math_max_ret2 = math.max(6, AbsoluteSize.X - AbsoluteSize2.X - 6);
        v65 = math.clamp(X, 6, math_max_ret2);
    end;

    local v66 = p59.AbsolutePosition.Y - math_max_ret * 12;
    local v67 = 6 - GuiInset.Y;
    local math_max_ret2 = math.max(6 - GuiInset.Y, AbsoluteSize.Y - GuiInset.Y - AbsoluteSize2.Y - 6);
    local math_clamp_ret2 = math.clamp(v66, v67, math_max_ret2);
    v61.Position = UDim2.fromOffset(math.floor(v65), (math.floor(math_clamp_ret2 + GuiInset.Y)));
end;

function u1.Show(p68, u69, u70, p71) -- Line: 264
    -- upvalues: EffectData (copy), u13 (ref), cardGui (copy), u2 (copy), u3 (copy), u8 (ref), u9 (ref), u10 (ref), placeCard (copy)
    local v72 = EffectData[p68];

    if not v72 then
        return;
    end;

    u13 = u13 + 1;
    local u73 = cardGui();
    local v74 = v72.Colour or u2.Effect;
    local v75 = v72.Kind or "Effect";
    u73.Head.NameLabel.Text = v72.Label or p68;
    u73.Head.NameLabel.TextColor3 = v74;
    u73.Head.Socket.Icon.Image = v72.Icon and "rbxassetid://" .. tostring(v72.Icon) or "";
    u73.Head.Socket.Icon.ImageColor3 = Color3.new(1, 1, 1);
    u73.Head.Kind.Label.Text = u3[v75] or "EFFECT";
    u73.Head.Kind.Label.TextColor3 = u2[v75] or u2.Effect;
    u73.Rule.Text = EffectData.FormatShort(p68);
    u8 = p68;
    u9 = u69;
    u10 = p71;
    u73.Visible = true;
    placeCard(u69, u70);
    task.defer(function() -- Line: 283
        -- upvalues: u9 (ref), u69 (copy), u73 (copy), placeCard (ref), u70 (copy)
        if u9 == u69 and u73.Visible then
            placeCard(u69, u70);
        end;
    end);
end;

function u1.Hide() -- Line: 290
    -- upvalues: u13 (ref), u8 (ref), u9 (ref), u10 (ref), u12 (ref), u11 (ref), u7 (ref)
    u13 = u13 + 1;
    u8 = nil;
    u9 = nil;
    u10 = nil;
    u12 = false;
    u11 = nil;

    if u7 then
        u7.Visible = false;
    end;
end;

function u1.ScheduleHide() -- Line: 300
    -- upvalues: u13 (ref), u11 (ref), u12 (ref), u1 (copy)
    u13 = u13 + 1;
    local u76 = u13;
    task.delay(0.14, function() -- Line: 303
        -- upvalues: u76 (copy), u13 (ref), u11 (ref), u12 (ref), u1 (ref)
        if u76 == u13 and not (u11 or u12) then
            u1.Hide();
        end;
    end);
end;

function u1.IsHovering() -- Line: 310
    -- upvalues: u12 (ref), u11 (ref)
    return u12 or u11 ~= nil;
end;

function u1.IsShownFor(p77) -- Line: 314
    -- upvalues: u10 (ref)
    local v78;

    if u10 == nil then
        v78 = false;
    else
        v78 = u10 == p77;
    end;

    return v78;
end;

local function clearHits(p79) -- Line: 318
    local KeywordHits = p79:FindFirstChild("KeywordHits");

    if KeywordHits then
        KeywordHits:Destroy();
    end;
end;

local function layout(u80, u81) -- Line: 325
    -- upvalues: u10 (ref), u1 (copy), tokenize (copy), effectiveScale (copy), richOf (copy), u9 (ref), u7 (ref)
    u81.Token = u81.Token + 1;
    local Token = u81.Token;
    u81.Drawn = u80.AbsoluteSize.X;
    local KeywordHits = u80:FindFirstChild("KeywordHits");

    if KeywordHits then
        KeywordHits:Destroy();
    end;

    if u10 == u80 then
        u1.Hide();
    end;

    if not (u80.Visible and (u80.Text ~= "" and u80.RichText)) then
        return;
    end;

    local u82 = tokenize(u80.Text);
    local v83 = false;

    for _, v in u82 do
        for _, v2 in v.Pieces do
            if v2.Key then
                v83 = true;
            end;
        end;
    end;

    if not v83 then
        return;
    end;

    task.spawn(function() -- Line: 348
        -- upvalues: u80 (copy), effectiveScale (ref), u82 (copy), richOf (ref), Token (copy), u81 (copy), u9 (ref), u7 (ref), u1 (ref)
        local FontFace = u80.FontFace;
        local TextSize = u80.TextSize;
        local u84 = effectiveScale(u80);

        if u84 <= 0 or u80.AbsoluteSize.X <= 0 then
            return;
        end;

        local v85 = u80:FindFirstChildOfClass("UIPadding");
        local v86 = v85 and (v85.PaddingLeft.Offset or 0) or 0;
        local v87 = v85 and v85.PaddingTop.Offset or 0;
        local v88 = u80.AbsoluteSize.X / u84 - v86 - (v85 and (v85.PaddingRight.Offset or 0) or 0);
        local v89 = TextSize * u80.LineHeight;
        local TextLabel = Instance.new("TextLabel");
        TextLabel.Name = "KeywordProbe";
        TextLabel.Visible = false;
        TextLabel.BackgroundTransparency = 1;
        TextLabel.TextTransparency = 1;
        TextLabel.FontFace = FontFace;
        TextLabel.TextSize = TextSize;
        TextLabel.LineHeight = u80.LineHeight;
        TextLabel.RichText = true;
        TextLabel.TextWrapped = true;
        TextLabel.Size = UDim2.fromOffset(v88, 1);
        TextLabel.Parent = u80;

        local function bounds(p90) -- Line: 373
            -- upvalues: TextLabel (copy), u84 (copy)
            TextLabel.Text = p90;

            return TextLabel.TextBounds / u84;
        end;

        local v91 = "";
        local v92 = nil;
        local v93 = 0;
        local u94 = {};
        local u95 = {};

        for i, v in u82 do
            local v96 = richOf(v.Pieces);
            v91 = i == 1 and v96 and v96 or v91 .. (u82[i - 1].Break and "\n" or " ") .. v96;
            TextLabel.Text = v91;
            local Y = (TextLabel.TextBounds / u84).Y;

            if v92 and v92 + 0.5 < Y then
                v93 = v93 + 1;
                u94[v93] = i;
            elseif i == 1 then
                u94[0] = 1;
            end;

            u95[i] = v93;
            v92 = Y;
        end;

        local function lineText(p97, p98) -- Line: 395
            -- upvalues: u94 (copy), u95 (copy), richOf (ref), u82 (ref)
            local v99 = {};
            local v100 = u94[p97];

            if not v100 then
                return "";
            end;

            for i = v100, p98 do
                if u95[i] ~= p97 then
                    break;
                end;

                table.insert(v99, richOf(u82[i].Pieces));
                local _ = i;
            end;

            return table.concat(v99, " ");
        end;

        local v101 = {};
        local v102 = {};

        for i, v in u82 do
            local v103 = u95[i];
            local v104 = v;
            local v105 = i;

            for i2, v2 in v.Pieces do
                if v2.Key then
                    local v106 = lineText(v103, v105 - 1);
                    local v107 = richOf(v104.Pieces, i2 - 1);
                    local v108 = "<b>" .. v2.Text .. "</b>";
                    local v109 = (v106 == "" and "" or (v106 .. " " or "")) .. v107;
                    TextLabel.Text = v108;
                    local X = (TextLabel.TextBounds / u84).X;
                    local v110;

                    if v109 == "" then
                        v110 = 0;
                    else
                        TextLabel.Text = v109 .. v108;
                        v110 = (TextLabel.TextBounds / u84).X - X or 0;
                    end;

                    table.insert(v101, {
                        Key = v2.Key,
                        Colour = v2.Colour,
                        X = v110,
                        Line = v103,
                        Width = X
                    });
                end;
            end;
        end;

        local TextXAlignment = u80.TextXAlignment;

        if TextXAlignment ~= Enum.TextXAlignment.Left then
            for _, v in v101 do
                local v111 = v102[v.Line];

                if not v111 then
                    TextLabel.Text = lineText(v.Line, #u82);
                    v111 = (TextLabel.TextBounds / u84).X;
                    v102[v.Line] = v111;
                end;

                local v112 = v88 - v111;
                v.X = v.X + (TextXAlignment == Enum.TextXAlignment.Right and v112 and v112 or v112 / 2);
            end;
        end;

        TextLabel:Destroy();

        if Token ~= u81.Token or not u80.Parent then
            return;
        end;

        local v113 = v93 + 1;
        local v114 = u80.TextBounds.Y / u84;

        if v114 <= 0 or math.round(v114 / v89) ~= v113 then
            return;
        end;

        local v115 = v114 / v113;

        if u80.TextYAlignment == Enum.TextYAlignment.Center then
            v87 = (u80.AbsoluteSize.Y / u84 - v113 * v115) / 2;
        elseif u80.TextYAlignment == Enum.TextYAlignment.Bottom then
            v87 = u80.AbsoluteSize.Y / u84 - v113 * v115;
        end;

        local Frame = Instance.new("Frame");
        Frame.Name = "KeywordHits";
        Frame.BackgroundTransparency = 1;
        Frame.Size = UDim2.fromScale(1, 1);
        Frame.ZIndex = u80.ZIndex + 1;

        for _, v in v101 do
            local TextButton = Instance.new("TextButton");
            TextButton.Name = v.Key;
            TextButton.Text = "";
            TextButton.AutoButtonColor = false;
            TextButton.BackgroundTransparency = 1;
            TextButton.ZIndex = u80.ZIndex + 2;
            TextButton.Position = UDim2.fromOffset(v86 + v.X - 2, v87 + v.Line * v115);
            TextButton.Size = UDim2.fromOffset(v.Width + 4, v115);
            local Frame2 = Instance.new("Frame");
            Frame2.Name = "Dots";
            Frame2.BackgroundTransparency = 1;
            Frame2.Position = UDim2.new(0, 2, 1, -2);
            Frame2.Size = UDim2.fromOffset(v.Width, 2);
            Frame2.ZIndex = TextButton.ZIndex;
            local math_floor_ret = math.floor((v.Width - 2) / 4);
            local math_max_ret = math.max(1, math_floor_ret);
            local v116 = math.max(0, v.Width - 2) / math_max_ret;
            local u117 = v;

            for i = 0, math_max_ret do
                local Frame3 = Instance.new("Frame");
                Frame3.BorderSizePixel = 0;
                Frame3.BackgroundColor3 = u117.Colour;
                Frame3.BackgroundTransparency = 0.15;
                Frame3.Position = UDim2.fromOffset(math.round(i * v116), 0);
                Frame3.Size = UDim2.fromOffset(2, 2);
                Frame3.ZIndex = TextButton.ZIndex;
                Frame3.Parent = Frame2;
                local _ = i;
            end;

            Frame2.Parent = TextButton;
            TextButton.Activated:Connect(function(p118) -- Line: 487
                -- upvalues: u9 (ref), TextButton (copy), u7 (ref), u1 (ref), u117 (copy), u81 (ref), u80 (ref)
                if p118 and p118.UserInputType ~= Enum.UserInputType.Touch then
                    return;
                end;

                if u9 == TextButton and (u7 and u7.Visible) then
                    u1.Hide();

                    return;
                end;

                u1.Show(u117.Key, TextButton, u81.Anchor, u80);
            end);
            TextButton.Parent = Frame;
        end;

        Frame.Parent = u80;
    end);
end;

function u1.Bind(u119, p120) -- Line: 503
    -- upvalues: u5 (copy), layout (copy), effectiveScale (copy), u1 (copy)
    local v121 = p120 or {};
    local v122 = u5[u119];

    if v122 then
        v122.Anchor = v121.Anchor or v122.Anchor;
        v122.OnHover = v121.OnHover or v122.OnHover;
        layout(u119, v122);

        return;
    end;

    local u123 = {
        Token = 0,
        Anchor = v121.Anchor,
        OnHover = v121.OnHover,
        Connections = {}
    };
    u5[u119] = u123;
    local u124 = false;

    local function refresh() -- Line: 515
        -- upvalues: u124 (ref), u5 (ref), u119 (copy), u123 (ref), layout (ref)
        if u124 then
            return;
        end;

        u124 = true;
        task.defer(function() -- Line: 520
            -- upvalues: u124 (ref), u5 (ref), u119 (ref), u123 (ref), layout (ref)
            u124 = false;

            if u5[u119] == u123 then
                layout(u119, u123);
            end;
        end);
    end;

    local Connections = u123.Connections;
    local PropertyChangedSignal = u119:GetPropertyChangedSignal("Text");
    table.insert(Connections, PropertyChangedSignal:Connect(refresh));

    local function designWidth() -- Line: 528
        -- upvalues: effectiveScale (ref), u119 (copy)
        local v125 = effectiveScale(u119);

        return v125 > 0 and u119.AbsoluteSize.X / v125 or 0;
    end;

    local v126 = effectiveScale(u119);
    local u127 = v126 > 0 and (u119.AbsoluteSize.X / v126 or 0) or 0;
    local u128 = 0;
    local Connections2 = u123.Connections;
    local PropertyChangedSignal2 = u119:GetPropertyChangedSignal("AbsoluteSize");
    table.insert(Connections2, PropertyChangedSignal2:Connect(function() -- Line: 534
        -- upvalues: effectiveScale (ref), u119 (copy), u127 (ref), u124 (ref), u5 (ref), u123 (ref), layout (ref), u128 (ref)
        local v129 = effectiveScale(u119);
        local v130 = v129 > 0 and u119.AbsoluteSize.X / v129 or 0;

        if math.abs(v130 - u127) <= 0.5 then
            u128 = u128 + 1;
            local u131 = u128;
            task.delay(0.25, function() -- Line: 543
                -- upvalues: u131 (copy), u128 (ref), u5 (ref), u119 (ref), u123 (ref), u124 (ref), layout (ref)
                if u131 ~= u128 or u5[u119] ~= u123 then
                    return;
                end;

                if not u124 and math.abs(u119.AbsoluteSize.X - (u123.Drawn or -1)) > 0.5 then
                    if u124 then
                        return;
                    end;

                    u124 = true;
                    task.defer(function() -- Line: 520
                        -- upvalues: u124 (ref), u5 (ref), u119 (ref), u123 (ref), layout (ref)
                        u124 = false;

                        if u5[u119] == u123 then
                            layout(u119, u123);
                        end;
                    end);
                end;
            end);

            return;
        end;

        u127 = v130;

        if u124 then
            return;
        end;

        u124 = true;
        task.defer(function() -- Line: 520
            -- upvalues: u124 (ref), u5 (ref), u119 (ref), u123 (ref), layout (ref)
            u124 = false;

            if u5[u119] == u123 then
                layout(u119, u123);
            end;
        end);
    end));
    local Connections3 = u123.Connections;
    local PropertyChangedSignal3 = u119:GetPropertyChangedSignal("TextSize");
    table.insert(Connections3, PropertyChangedSignal3:Connect(refresh));
    table.insert(u123.Connections, u119.Destroying:Connect(function() -- Line: 553
        -- upvalues: u1 (ref), u119 (copy)
        u1.Unbind(u119);
    end));

    if not u124 then
        u124 = true;
        task.defer(function() -- Line: 520
            -- upvalues: u124 (ref), u5 (ref), u119 (copy), u123 (ref), layout (ref)
            u124 = false;

            if u5[u119] == u123 then
                layout(u119, u123);
            end;
        end);
    end;
end;

function u1.Unbind(p132) -- Line: 559
    -- upvalues: u5 (copy), u10 (ref), u1 (copy)
    local v133 = u5[p132];

    if not v133 then
        return;
    end;

    u5[p132] = nil;
    v133.Token = v133.Token + 1;

    for _, v in v133.Connections do
        v:Disconnect();
    end;

    if u10 == p132 then
        u1.Hide();
    end;

    local KeywordHits = p132:FindFirstChild("KeywordHits");

    if KeywordHits then
        KeywordHits:Destroy();
    end;
end;

local function shownOnScreen(p134) -- Line: 575
    while p134 do
        if p134:IsA("GuiObject") then
            if not p134.Visible then
                return false;
            end;
        elseif p134:IsA("LayerCollector") then
            return p134.Enabled;
        end;

        p134 = p134.Parent;
    end;

    return false;
end;

local function hitAt(p135) -- Line: 590
    -- upvalues: u5 (copy), shownOnScreen (copy)
    for i, v in u5 do
        local v136 = i.Parent and i:FindFirstChild("KeywordHits");

        if v136 and shownOnScreen(i) then
            local v137 = i;
            local v138 = v;

            for _, child in v136:GetChildren() do
                local AbsolutePosition = child.AbsolutePosition;
                local AbsoluteSize = child.AbsoluteSize;

                if p135.X >= AbsolutePosition.X and (p135.Y >= AbsolutePosition.Y and (p135.X <= AbsolutePosition.X + AbsoluteSize.X and p135.Y <= AbsolutePosition.Y + AbsoluteSize.Y)) then
                    return child, v138, v137;
                end;
            end;
        end;
    end;

    return nil;
end;

local function setHovered(p139, p140, p141) -- Line: 605
    -- upvalues: u11 (ref), u1 (copy)
    if p139 == (u11 and u11.Hit) then
        return;
    end;

    local v142 = u11;
    u11 = p139 and ({
        Hit = p139,
        Binding = p140
    } or nil) or nil;

    if v142 and v142.Binding.OnHover then
        v142.Binding.OnHover(false);
    end;

    if p139 then
        u1.Show(p139.Name, p139, p140.Anchor, p141);

        if p140.OnHover then
            p140.OnHover(true);
        end;
    else
        u1.ScheduleHide();
    end;
end;

UserInputService.InputChanged:Connect(function(p143) -- Line: 624
    -- upvalues: u5 (copy), UserInputService (copy), GuiService (copy), setHovered (copy), hitAt (copy)
    if p143.UserInputType ~= Enum.UserInputType.MouseMovement then
        return;
    end;

    if not next(u5) then
        return;
    end;

    setHovered(hitAt(UserInputService:GetMouseLocation() - GuiService:GetGuiInset()));
end);
UserInputService.InputBegan:Connect(function(p144) -- Line: 635
    -- upvalues: u7 (ref), u9 (ref), u1 (copy)
    if p144.UserInputType ~= Enum.UserInputType.Touch or not (u7 and u7.Visible) then
        return;
    end;

    local Vector2_new_ret = Vector2.new(p144.Position.X, p144.Position.Y);

    local function inside(p145) -- Line: 640
        -- upvalues: Vector2_new_ret (copy)
        if not p145 then
            return false;
        end;

        local AbsolutePosition = p145.AbsolutePosition;
        local AbsoluteSize = p145.AbsoluteSize;
        local v146;

        if Vector2_new_ret.X >= AbsolutePosition.X and (Vector2_new_ret.Y >= AbsolutePosition.Y and Vector2_new_ret.X <= AbsolutePosition.X + AbsoluteSize.X) then
            v146 = Vector2_new_ret.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
        else
            v146 = false;
        end;

        return v146;
    end;

    local v147 = u7;
    local v148;

    if v147 then
        local AbsolutePosition = v147.AbsolutePosition;
        local AbsoluteSize = v147.AbsoluteSize;

        if Vector2_new_ret.X >= AbsolutePosition.X and (Vector2_new_ret.Y >= AbsolutePosition.Y and Vector2_new_ret.X <= AbsolutePosition.X + AbsoluteSize.X) then
            v148 = Vector2_new_ret.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
        else
            v148 = false;
        end;
    else
        v148 = false;
    end;

    if not v148 then
        local v149 = u9;
        local v150;

        if v149 then
            local AbsolutePosition = v149.AbsolutePosition;
            local AbsoluteSize = v149.AbsoluteSize;

            if Vector2_new_ret.X >= AbsolutePosition.X and (Vector2_new_ret.Y >= AbsolutePosition.Y and Vector2_new_ret.X <= AbsolutePosition.X + AbsoluteSize.X) then
                v150 = Vector2_new_ret.Y <= AbsolutePosition.Y + AbsoluteSize.Y;
            else
                v150 = false;
            end;
        else
            v150 = false;
        end;

        if not v150 then
            u1.Hide();
        end;
    end;
end);

return u1;