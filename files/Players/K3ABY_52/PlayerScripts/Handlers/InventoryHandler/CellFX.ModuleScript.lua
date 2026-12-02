-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Color3_fromRGB_ret = Color3.fromRGB(255, 120, 44);
local Color3_fromRGB_ret2 = Color3.fromRGB(170, 130, 255);
local u1 = { Color3.fromRGB(255, 226, 170), Color3.fromRGB(255, 196, 120), Color3.fromRGB(255, 160, 80) };
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 208, 138);
local u2 = { "I", "II", "III", "IV", "V", "VI" };
local Font_new_ret = Font.new("rbxasset://fonts/families/GrenzeGotisch.json", Enum.FontWeight.Bold);
local u3 = {};
local u4 = setmetatable({}, {
    __mode = "k"
});
local u5 = nil;
local u6 = 0;
local u7 = 0;

local function make(p8, p9, p10) -- Line: 23
    local Instance_new_ret = Instance.new(p8);

    for i, v in p9 do
        Instance_new_ret[i] = v;
    end;

    Instance_new_ret.Parent = p10;

    return Instance_new_ret;
end;

local function place(p11, p12, p13, p14, p15) -- Line: 32
    local v16 = p11 and p11.Position or UDim2.new();
    local v17 = p11 and p11.Size or UDim2.fromScale(1, 1);

    return UDim2.new(v16.X.Scale + v17.X.Scale * p12, v16.X.Offset + v17.X.Offset * p12, v16.Y.Scale + v17.Y.Scale * p13, v16.Y.Offset + v17.Y.Offset * p13), UDim2.new(v17.X.Scale * p14, v17.X.Offset * p14, v17.Y.Scale * p15, v17.Y.Offset * p15);
end;

local function shown(p18) -- Line: 38
    while p18 and not p18:IsA("LayerCollector") do
        if p18:IsA("GuiObject") and not p18.Visible then
            return false;
        end;

        p18 = p18.Parent;
    end;

    local v19;

    if p18 == nil then
        v19 = false;
    else
        v19 = p18.Enabled;
    end;

    return v19;
end;

local function spark(p20) -- Line: 49
    -- upvalues: u7 (ref), u1 (copy), TweenService (copy)
    if u7 >= 16 then
        return;
    end;

    u7 = u7 + 1;
    local math_random_ret = math.random(2, 3);
    local v21 = {
        Name = "Spark",
        BorderSizePixel = 0,
        BackgroundColor3 = u1[math.random(#u1)],
        Size = UDim2.fromOffset(math_random_ret, math_random_ret),
        Position = UDim2.new(math.random(8, 92) / 100, 0, 1, -math.random(2, 8)),
        ZIndex = p20.ZIndex
    };
    local Frame = Instance.new("Frame");

    for i, v in v21 do
        Frame[i] = v;
    end;

    Frame.Parent = p20;
    local v22 = math.random(120, 200) / 100;
    TweenService:Create(Frame, TweenInfo.new(v22, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1,
        Position = Frame.Position + UDim2.fromOffset(math.random(-6, 6), -math.random(24, 44))
    }):Play();
    task.delay(v22, function() -- Line: 68
        -- upvalues: u7 (ref), Frame (copy)
        u7 = u7 - 1;
        Frame:Destroy();
    end);
end;

local function step(p23) -- Line: 74
    -- upvalues: u6 (ref), u4 (copy), shown (copy), spark (copy), u5 (ref)
    u6 = u6 + p23;

    if u6 < 0.03333333333333333 then
        return;
    end;

    local v24 = u6;
    u6 = 0;
    local v25 = false;

    for i, v in u4 do
        v25 = true;

        if i.Parent then
            if shown(i) then
                v.Clock = v.Clock + v24;
                local v26 = v.Clock + v.Phase;

                if v.Glow and v.Glow.Parent then
                    v.Glow.ImageTransparency = 0.42 - math.sin(v26 * 2.1) * 0.12;

                    if v.Clock >= v.Next then
                        v.Next = v.Clock + 0.28 + math.random() * 0.4;
                        spark(v.Box);
                    end;
                end;

                if v.Bloom and v.Bloom.Parent then
                    v.Bloom.ImageTransparency = 0.82 - math.sin(v26 * 1.7) * 0.08;
                end;
            end;
        else
            u4[i] = nil;
        end;
    end;

    if not v25 and u5 then
        u5:Disconnect();
        u5 = nil;
    end;
end;

local function clearTemper(p27, p28) -- Line: 110
    local TemperFX = p27:FindFirstChild("TemperFX");

    if TemperFX then
        TemperFX:Destroy();
    end;

    local TierMark = p27:FindFirstChild("TierMark");

    if TierMark then
        TierMark:Destroy();
    end;

    if p28 then
        p28.Box = nil;
        p28.Glow = nil;
    end;
end;

local function clearDread(p29, p30) -- Line: 125
    for _, v in { "DreadBloom", "DreadFrame", "DreadSeam" } do
        local v31 = p29:FindFirstChild(v);

        if v31 then
            v31:Destroy();
        end;
    end;

    if p30 then
        p30.Seam = nil;
        p30.Bloom = nil;
    end;
end;

function u3.Clear(p32) -- Line: 138
    -- upvalues: u4 (copy), clearDread (copy)
    local v33 = u4[p32];
    local TemperFX = p32:FindFirstChild("TemperFX");

    if TemperFX then
        TemperFX:Destroy();
    end;

    local TierMark = p32:FindFirstChild("TierMark");

    if TierMark then
        TierMark:Destroy();
    end;

    if v33 then
        v33.Box = nil;
        v33.Glow = nil;
    end;

    clearDread(p32, u4[p32]);
    u4[p32] = nil;
end;

function u3.Apply(p34, p35, p36) -- Line: 144
    -- upvalues: u3 (copy), u4 (copy), place (copy), Color3_fromRGB_ret (copy), Font_new_ret (copy), Color3_fromRGB_ret3 (copy), u2 (copy), Color3_fromRGB_ret2 (copy), clearDread (copy), u5 (ref), RunService (copy), step (copy)
    local v37;

    if p35 == nil then
        v37 = false;
    else
        v37 = p35.Tempered == true;
    end;

    local v38;

    if p35 == nil or type(p35.DreadAffix) ~= "string" then
        v38 = false;
    else
        v38 = p35.DreadAffix ~= "";
    end;

    if not (v37 or v38) then
        u3.Clear(p34);

        return;
    end;

    local Socket = p34:FindFirstChild("Socket");
    local v39 = Socket and (Socket.ZIndex or 11) or 11;
    local v40 = u4[p34];

    if not v40 then
        v40 = {
            Clock = 0,
            Next = math.random() * 0.5,
            Phase = math.random() * 6
        };
        u4[p34] = v40;
    end;

    if v37 and not v40.Glow then
        local v41 = {
            Name = "TemperFX",
            BackgroundTransparency = 1,
            ClipsDescendants = true,
            ZIndex = v39 + 1
        };
        local Frame = Instance.new("Frame");

        for i, v in v41 do
            Frame[i] = v;
        end;

        Frame.Parent = p34;
        local v42, v43 = place(Socket, 0.125, 0.1375, 0.75, 0.725);
        Frame.Position = v42;
        Frame.Size = v43;
        v40.Box = Frame;
        local v44 = {
            Name = "Glow",
            BackgroundTransparency = 1,
            Image = "rbxassetid://133481358746904",
            ImageTransparency = 0.42,
            ImageColor3 = Color3_fromRGB_ret,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 1),
            Size = UDim2.fromScale(1.5, 1.2),
            ZIndex = v39 + 1
        };
        local ImageLabel = Instance.new("ImageLabel");

        for i, v in v44 do
            ImageLabel[i] = v;
        end;

        ImageLabel.Parent = Frame;
        v40.Glow = ImageLabel;
    elseif not v37 then
        local TemperFX = p34:FindFirstChild("TemperFX");

        if TemperFX then
            TemperFX:Destroy();
        end;

        local TierMark = p34:FindFirstChild("TierMark");

        if TierMark then
            TierMark:Destroy();
        end;

        if v40 then
            v40.Box = nil;
            v40.Glow = nil;
        end;
    end;

    if v37 then
        local TierMark = p34:FindFirstChild("TierMark");

        if not TierMark then
            local v45 = {
                Name = "TierMark",
                BackgroundTransparency = 1,
                TextStrokeTransparency = 0.2,
                TextSize = 20,
                TextScaled = true,
                ZIndex = 14,
                FontFace = Font_new_ret,
                TextColor3 = Color3_fromRGB_ret3,
                TextStrokeColor3 = Color3.fromRGB(30, 12, 4),
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top
            };
            TierMark = Instance.new("TextLabel");

            for i, v in v45 do
                TierMark[i] = v;
            end;

            TierMark.Parent = p34;
        end;

        if not TierMark:FindFirstChild("Cap") then
            local UITextSizeConstraint = Instance.new("UITextSizeConstraint");

            for i, v in {
                Name = "Cap",
                MaxTextSize = 20
            } do
                UITextSizeConstraint[i] = v;
            end;

            UITextSizeConstraint.Parent = TierMark;
        end;

        local v46, v47 = place(Socket, 0.1125, 0.1, 0.425, 0.275);
        TierMark.Position = v46;
        TierMark.Size = v47;
        TierMark.Text = u2[p36] or tostring(p36);
    end;

    if v38 then
        if Socket then
            Socket.ImageTransparency = 1;
        end;

        if not v40.Bloom then
            local v48, v49 = place(Socket, -0.28125, -0.28125, 1.5625, 1.5625);
            local v50, v51 = place(Socket, 0, 0, 1, 1);
            local v52 = {
                Name = "DreadBloom",
                BackgroundTransparency = 1,
                Image = "rbxassetid://133481358746904",
                ImageTransparency = 0.82,
                ImageColor3 = Color3_fromRGB_ret2,
                Position = v48,
                Size = v49,
                ZIndex = v39
            };
            local ImageLabel = Instance.new("ImageLabel");

            for i, v in v52 do
                ImageLabel[i] = v;
            end;

            ImageLabel.Parent = p34;
            v40.Bloom = ImageLabel;
            local v53 = {
                Name = "DreadFrame",
                BackgroundTransparency = 1,
                Image = "rbxassetid://73902843779579",
                ResampleMode = Enum.ResamplerMode.Default,
                Position = v50,
                Size = v51,
                ZIndex = v39
            };
            local ImageLabel2 = Instance.new("ImageLabel");

            for i, v in v53 do
                ImageLabel2[i] = v;
            end;

            ImageLabel2.Parent = p34;
        end;
    else
        clearDread(p34, v40);
    end;

    if not u5 then
        u5 = RunService.Heartbeat:Connect(step);
    end;
end;

return u3;