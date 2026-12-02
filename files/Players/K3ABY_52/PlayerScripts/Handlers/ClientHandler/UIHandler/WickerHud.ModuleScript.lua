-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local TextService = game:GetService("TextService");
local HttpService = game:GetService("HttpService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local FunctionUtils = require(ReplicatedStorage.Classes.FunctionUtils);
local LocalPlayer = Players.LocalPlayer;
local Storage = ReplicatedStorage.Storage;
local u1 = {
    Lit = Color3.fromRGB(232, 255, 214),
    Spent = Color3.fromRGB(148, 141, 126),
    Nameless = Color3.fromRGB(150, 156, 140),
    NamelessHeader = Color3.fromRGB(38, 40, 35)
};
local Font_new_ret = Font.new("rbxassetid://12187606624", Enum.FontWeight.Bold, Enum.FontStyle.Italic);
local u2 = {
    Tags = setmetatable({}, {
        __mode = "k"
    }),
    TagKeys = setmetatable({}, {
        __mode = "k"
    }),
    Count = 0
};

local function tween(p3, p4, p5, p6, p7, p8) -- Line: 30
    -- upvalues: TweenService (copy)
    local v9 = TweenService:Create(p3, TweenInfo.new(p4, p6 or Enum.EasingStyle.Quad, p7 or Enum.EasingDirection.Out, 0, false, p8 or 0), p5);
    v9:Play();

    return v9;
end;

local function decodeEffects(p10) -- Line: 36
    -- upvalues: HttpService (copy)
    local Attribute = p10:GetAttribute("Effects");

    if not Attribute or Attribute == "" then
        return {};
    end;

    local success, result = pcall(function() -- Line: 39
        -- upvalues: HttpService (ref), Attribute (copy)
        return HttpService:JSONDecode(Attribute);
    end);

    return success and result and result or {};
end;

function u2.Possessive(p11) -- Line: 45
    if string.lower((string.sub(p11, -1))) == "s" then
        return p11 .. "\'";
    end;

    return p11 .. "\'s";
end;

function u2.FoeName(p12, p13) -- Line: 52
    -- upvalues: u2 (copy)
    if p12 then
        p12 = p12:GetAttribute("BoundTo");
    end;

    if type(p12) == "string" then
        return u2.Possessive(p12) .. " Effigy";
    end;

    return p13;
end;

function u2.FitName(p14) -- Line: 60
    local v15 = utf8.len(p14.Text) or #p14.Text;
    local v16;

    if v15 <= 19 then
        v16 = 16;
    else
        local math_floor_ret = math.floor(304 / v15);
        v16 = math.clamp(math_floor_ret, 11, 16);
    end;

    p14.TextSize = v16;
end;

function u2.Layout(p17) -- Line: 65
    local Candle = p17:FindFirstChild("Candle");
    local Attribute = p17:GetAttribute("CandleShown");

    if not Candle or Attribute == nil then
        return;
    end;

    local v18 = p17:GetAttribute("Compact") == true;
    local v19 = v18 and 66 or 90;

    if Attribute then
        v19 = v19 + 26 or v19;
    end;

    Candle.Visible = Attribute;
    Candle.Position = UDim2.fromOffset(6, v18 and 62 or 90);
    p17:SetAttribute("BaseHeight", v19);
    p17.Back.Size = UDim2.fromOffset(262, v19);
    p17.Defeated.Size = UDim2.fromOffset(262, v19);
    p17.Frame.Size = UDim2.fromOffset(272, v19 + 10);
    p17.Gems.Size = UDim2.fromOffset(272, v19 + 10);
    p17.Status.Position = UDim2.new(p17.Status.Position.X.Scale, p17.Status.Position.X.Offset, 0, v19 + 4);
    p17.Arrow.Position = UDim2.new(p17.Arrow.Position.X.Scale, p17.Arrow.Position.X.Offset, 0, (math.round(v19 / 2)));
    local TurnHalo = p17:FindFirstChild("TurnHalo");

    if TurnHalo then
        TurnHalo.Size = UDim2.fromOffset(294, v19 + 32);
    end;
end;

function u2.SyncCandle(p20, p21, p22) -- Line: 87
    -- upvalues: TweenService (copy), u1 (copy)
    local Candle = p22:FindFirstChild("Candle");

    if not Candle then
        return;
    end;

    local Attribute = p21:GetAttribute("CandleState");
    local v23 = Attribute == "Lit" and true or Attribute == "Spent";
    local Attribute2 = p22:GetAttribute("CandleShown");
    p22:SetAttribute("CandleShown", v23);

    if Attribute2 ~= v23 then
        p20:FitCombatCard(p22);
    end;

    if not v23 then
        return;
    end;

    local v24 = p21:GetAttribute("CandleMax") or 3;
    local math_max_ret = math.max(v24, 1);
    local v25;

    if Attribute == "Lit" then
        local v26 = p21:GetAttribute("Candle") or math_max_ret;
        v25 = math.clamp(v26, 0, math_max_ret) or 0;
    else
        v25 = 0;
    end;

    local Fill = Candle.Back.Fill;
    local Attribute3 = p22:GetAttribute("CandleLeft");
    p22:SetAttribute("CandleLeft", v25);
    local v27 = v25 / math_max_ret;
    local v28 = {
        Size = UDim2.fromScale(v27, 1)
    };
    TweenService:Create(Fill, TweenInfo.new(0.45, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v28):Play();
    local v29;

    if Attribute == "Lit" then
        v29 = v25 > 0;
    else
        v29 = false;
    end;

    Candle.Flame.Visible = v29;
    local Flame = Candle.Flame;
    local v30 = {
        Position = UDim2.new(0, math.round(234 * v27) + 8, 0.5, 0)
    };
    TweenService:Create(Flame, TweenInfo.new(0.45, Enum.EasingStyle.Quint or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), v30):Play();
    Candle.Value.Text = Attribute == "Lit" and (v25 == 1 and "1 TURN" or (`{v25} TURNS` or "SPENT")) or "SPENT";
    Candle.Value.TextColor3 = Attribute == "Lit" and u1.Lit or u1.Spent;
    Candle.Label.TextColor3 = Attribute == "Lit" and u1.Lit or u1.Spent;

    if Attribute3 and v25 < Attribute3 then
        Candle.Back.Flash.BackgroundTransparency = 0.2;
        TweenService:Create(Candle.Back.Flash, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            BackgroundTransparency = 1
        }):Play();
    end;
end;

function u2.SyncNameless(p31, p32, p33, p34) -- Line: 116
    -- upvalues: decodeEffects (copy), u1 (copy), TweenService (copy)
    local Nameless = p33.Header:FindFirstChild("Nameless");

    if not Nameless then
        return;
    end;

    local v35 = decodeEffects(p32).Nameless ~= nil;

    if p33:GetAttribute("BaseGems") == nil then
        p33:SetAttribute("BaseGems", p33.Gems.ImageColor3);
        p33:SetAttribute("BaseHeader", p33.Header.BackgroundColor3);
    end;

    local v36 = p33:GetAttribute("IsNameless") == true;
    p33:SetAttribute("IsNameless", v35);
    Nameless.Visible = v35;
    p33.Header.NameLabel.Visible = not v35;
    p33.Gems.ImageColor3 = v35 and u1.Nameless or p33:GetAttribute("BaseGems");
    p33.Header.BackgroundColor3 = v35 and u1.NamelessHeader or p33:GetAttribute("BaseHeader");
    local v37 = v35 and (not v36 and Nameless:FindFirstChild("Pop"));

    if v37 then
        v37.Scale = 1.25;
        TweenService:Create(v37, TweenInfo.new(0.35, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0), {
            Scale = 1
        }):Play();
    end;
end;

function u2.SyncEffigyCard(p38, p39, p40) -- Line: 139
    -- upvalues: u2 (copy), Players (copy)
    local Attribute = p39:GetAttribute("BoundTo");
    local Bound = p40.Header:FindFirstChild("Bound");

    if type(Attribute) ~= "string" then
        if Bound then
            Bound.Visible = false;
        end;

        return;
    end;

    p40.Header.NameLabel.Text = u2.FoeName(p39, p40.Header.NameLabel.Text);
    u2.FitName(p40.Header.NameLabel);

    if Bound then
        Bound.Visible = true;
        local v41 = Players:FindFirstChild(Attribute);

        if v41 and p38.DressSeal then
            p38:DressSeal(Bound.Seal, v41);
        end;
    end;
end;

function u2.TagWidth(p42) -- Line: 159
    -- upvalues: Font_new_ret (copy), TextService (copy)
    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
    GetTextBoundsParams.Text = p42;
    GetTextBoundsParams.Font = Font_new_ret;
    GetTextBoundsParams.Size = 17;
    GetTextBoundsParams.Width = 1000;
    local success, result = pcall(function() -- Line: 165
        -- upvalues: TextService (ref), GetTextBoundsParams (copy)
        return TextService:GetTextBoundsAsync(GetTextBoundsParams);
    end);
    local v43 = math.ceil(success and result.X or #p42 * 8) + 64 + 14;

    return math.clamp(v43, 136, 280);
end;

function u2.DropTag(p44, p45) -- Line: 172
    -- upvalues: u2 (copy), TweenService (copy)
    local u46 = u2.Tags[p45];

    if not u46 then
        return;
    end;

    u2.Tags[p45] = nil;
    local v47 = u2.TagKeys[p45];

    if v47 then
        u2.TagKeys[p45] = nil;
        p44:ClearConnect(v47, true);
    end;

    local Tag = u46:FindFirstChild("Tag");

    if Tag then
        local v48 = {
            Rotation = 14,
            Position = Tag.Position + UDim2.fromOffset(0, 30)
        };
        TweenService:Create(Tag, TweenInfo.new(0.5, Enum.EasingStyle.Quad or Enum.EasingStyle.Quad, Enum.EasingDirection.In or Enum.EasingDirection.Out, 0, false, 0), v48):Play();

        for _, descendant in Tag:GetDescendants() do
            if descendant:IsA("ImageLabel") then
                TweenService:Create(descendant, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.05), {
                    ImageTransparency = 1
                }):Play();
            elseif descendant:IsA("TextLabel") then
                TweenService:Create(descendant, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.05), {
                    TextTransparency = 1
                }):Play();
            end;
        end;
    end;

    task.delay(0.55, function() -- Line: 192
        -- upvalues: u46 (copy)
        u46:Destroy();
    end);
end;

function u2.TrackEffigy(u49, u50) -- Line: 197
    -- upvalues: u2 (copy), Storage (copy), LocalPlayer (copy), TweenService (copy), FunctionUtils (copy)
    local Attribute = u50:GetAttribute("BoundTo");

    if type(Attribute) ~= "string" or u2.Tags[u50] then
        return;
    end;

    if (u50:GetAttribute("Health") or 1) <= 0 then
        return;
    end;

    local EffigyTagTemplate = Storage.UI:FindFirstChild("EffigyTagTemplate");
    local Head = u50:FindFirstChild("Head");
    local v51 = Head and Head:FindFirstChild("HeadTop") or (Head or u50:FindFirstChild("HumanoidRootPart"));

    if not (EffigyTagTemplate and v51) then
        return;
    end;

    local u52 = EffigyTagTemplate:Clone();
    u52.Name = "EffigyTag";
    u52.Adornee = v51;
    u2.Tags[u50] = u52;
    local Tag = u52.Tag;
    Tag.NameLabel.Text = Attribute;
    task.spawn(function() -- Line: 211
        -- upvalues: u2 (ref), Attribute (copy), u52 (copy)
        local v53 = u2.TagWidth(Attribute);

        if not u52.Parent then
            return;
        end;

        u52.Size = UDim2.fromOffset(v53, u52.Size.Y.Offset);
    end);
    u52.Parent = LocalPlayer:WaitForChild("PlayerGui");
    local Position = Tag.Position;
    Tag.Position = Position - UDim2.fromOffset(0, 18);

    for _, descendant in Tag:GetDescendants() do
        if descendant:IsA("ImageLabel") then
            local ImageTransparency = descendant.ImageTransparency;
            descendant.ImageTransparency = 1;
            TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.45), {
                ImageTransparency = ImageTransparency
            }):Play();
        elseif descendant:IsA("TextLabel") then
            descendant.TextTransparency = 1;
            TweenService:Create(descendant, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false, 0.45), {
                TextTransparency = 0
            }):Play();
        end;
    end;

    TweenService:Create(Tag, TweenInfo.new(0.55, Enum.EasingStyle.Back or Enum.EasingStyle.Quad, Enum.EasingDirection.Out or Enum.EasingDirection.Out, 0, false, 0.45), {
        Position = Position
    }):Play();
    local v54 = u2;
    v54.Count = v54.Count + 1;
    local v55 = "WickerTag" .. u2.Count .. "_";
    u2.TagKeys[u50] = v55;

    local function check() -- Line: 233
        -- upvalues: u50 (copy), u2 (ref), u49 (copy)
        if not (u50.Parent and ((u50:GetAttribute("Health") or 1) > 0 and not u50:GetAttribute("Dead"))) then
            u2.DropTag(u49, u50);
        end;
    end;

    FunctionUtils:SetupConnect(u49, v55 .. "Health", u50:GetAttributeChangedSignal("Health"):Connect(check));
    FunctionUtils:SetupConnect(u49, v55 .. "Dead", u50:GetAttributeChangedSignal("Dead"):Connect(check));
    FunctionUtils:SetupConnect(u49, v55 .. "Gone", u50.AncestryChanged:Connect(check));
end;

function u2.Bind(u56, u57, u58, u59, p60) -- Line: 243
    -- upvalues: u2 (copy), FunctionUtils (copy)
    if u59 == "Foe" then
        if u57:GetAttribute("CandleState") ~= nil then
            u2.SyncCandle(u56, u57, u58);

            for _, v in { "CandleState", "Candle", "CandleMax" } do
                FunctionUtils:SetupConnect(u56, p60 .. "Wicker" .. v, u57:GetAttributeChangedSignal(v):Connect(function() -- Line: 248
                    -- upvalues: u2 (ref), u56 (copy), u57 (copy), u58 (copy)
                    u2.SyncCandle(u56, u57, u58);
                end));
            end;
        end;

        if u57:GetAttribute("BoundTo") ~= nil then
            u2.SyncEffigyCard(u56, u57, u58);
            u2.TrackEffigy(u56, u57);
        end;
    elseif u59 == "Self" or u59 == "Party" then
        u2.SyncNameless(u56, u57, u58, u59);
        FunctionUtils:SetupConnect(u56, p60 .. "WickerNameless", u57:GetAttributeChangedSignal("Effects"):Connect(function() -- Line: 259
            -- upvalues: u2 (ref), u56 (copy), u57 (copy), u58 (copy), u59 (copy)
            u2.SyncNameless(u56, u57, u58, u59);
        end));
    end;
end;

return u2;