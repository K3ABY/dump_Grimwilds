-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TextService = game:GetService("TextService");
local DreadRelicData = require(game.ReplicatedStorage.Data.DreadRelicData);
local u1 = {
    Tint = {
        SealLit = Color3.fromRGB(240, 118, 75),
        SealDim = Color3.fromRGB(90, 44, 44),
        NumLit = Color3.fromRGB(26, 8, 6),
        NumDim = Color3.fromRGB(201, 184, 174),
        TextLit = Color3.fromRGB(255, 184, 150),
        TextDim = Color3.fromRGB(111, 101, 96),
        GlyphBone = Color3.fromRGB(193, 185, 162),
        GlyphEmber = Color3.fromRGB(246, 189, 164),
        Wax = Color3.fromRGB(176, 40, 35)
    }
};
local Font_new_ret = Font.new("rbxassetid://12187606624", Enum.FontWeight.Regular);
local Font_new_ret2 = Font.new("rbxassetid://12187606624", Enum.FontWeight.Regular, Enum.FontStyle.Italic);
local u2 = {};

function u1.Dread() -- Line: 23
    -- upvalues: RunService (copy)
    if RunService:IsStudio() then
        local Attribute = workspace:GetAttribute("ForceDread");

        if type(Attribute) == "number" then
            return Attribute;
        end;
    end;

    local GameFolder = game.ReplicatedStorage:FindFirstChild("GameFolder");

    return GameFolder and tonumber(GameFolder:GetAttribute("Dread")) or 0;
end;

function u1.Get(p3) -- Line: 34
    -- upvalues: DreadRelicData (copy)
    local v4 = DreadRelicData.Get(p3);

    if v4 then
        return v4, DreadRelicData.Card(p3) or {};
    end;

    return nil;
end;

function u1.Glyph(p5) -- Line: 40
    -- upvalues: DreadRelicData (copy)
    local v6 = DreadRelicData.Card(p5);

    return v6 and v6.Glyph or "";
end;

function u1.Stamp(p7) -- Line: 45
    -- upvalues: DreadRelicData (copy)
    local v8 = DreadRelicData.Card(p7);

    return v8 and (v8.Stamp or v8.Glyph or "") or "";
end;

function u1.Name(p9) -- Line: 50
    -- upvalues: DreadRelicData (copy)
    local v10 = DreadRelicData.Get(p9);

    return v10 and v10.Name or "";
end;

function u1.Width(p11, p12, p13) -- Line: 55
    -- upvalues: u2 (copy), TextService (copy)
    local v14 = p11 .. "|" .. p12.Style.Name .. "|" .. p13;

    if u2[v14] then
        return u2[v14];
    end;

    local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
    GetTextBoundsParams.Text = p11;
    GetTextBoundsParams.Font = p12;
    GetTextBoundsParams.Size = p13;
    GetTextBoundsParams.Width = 2000;
    local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
    local v15 = success and result.X or #p11 * p13 * 0.5;
    u2[v14] = v15;

    return v15;
end;

function u1.Step(p16, p17, p18, p19, p20) -- Line: 71
    -- upvalues: u1 (copy), Font_new_ret (copy), Font_new_ret2 (copy)
    if not p16 then
        return;
    end;

    p16.Band.Visible = p19;
    p16.Seal.ImageColor3 = p19 and u1.Tint.SealLit or u1.Tint.SealDim;
    p16.Seal.Glow.Visible = p19;
    p16.Seal.Num.Text = tostring(p17);
    p16.Seal.Num.TextColor3 = p19 and u1.Tint.NumLit or u1.Tint.NumDim;
    p16.Text.Text = p18;
    p16.Text.FontFace = p19 and Font_new_ret or Font_new_ret2;
    p16.Text.TextColor3 = p19 and u1.Tint.TextLit or u1.Tint.TextDim;
    local v21;

    if p20 == true then
        v21 = not p19;
    else
        v21 = false;
    end;

    p16.Lock.Visible = v21;
    local Offset = p16.Size.X.Offset;
    local v22 = u1.Width(p18, p16.Text.FontFace, p16.Text.TextSize);
    local math_min_ret = math.min(v22, Offset - 48 - (v21 and 16 or 0));

    if p16:GetAttribute("Align") ~= "Right" then
        p16.Text.Position = UDim2.fromOffset(42, 0);
        p16.Text.Size = UDim2.new(1, -48, 1, 0);
        p16.Seal.Position = UDim2.fromOffset(0, 0);
        p16.Lock.Position = UDim2.fromOffset(math_min_ret + 42 + 6, 11);
        p16.Band.Position = UDim2.fromOffset(0, 0);
        p16.Band.Size = UDim2.fromScale(1, 1);

        return;
    end;

    local v23 = v21 and 16 or 0;
    p16.Text.Position = UDim2.new(0, 0, 0, 0);
    p16.Text.Size = UDim2.new(1, -v23, 1, 0);
    p16.Seal.Position = UDim2.new(1, -v23 - math_min_ret - 42, 0, 0);
    p16.Lock.Position = UDim2.new(1, -10, 0, 11);
    p16.Band.Position = UDim2.new(1, -v23 - math_min_ret - 48, 0, 0);
    p16.Band.Size = UDim2.new(0, math_min_ret + 48 + v23, 1, 0);
end;

function u1.Steps(p24, p25, p26, p27) -- Line: 103
    -- upvalues: u1 (copy)
    local v28, v29 = u1.Get(p25);

    if not v28 then
        return;
    end;

    local v30 = p26 or u1.Dread();

    for i, v in ipairs(v28.Steps) do
        local v31 = p24:FindFirstChild("Step" .. i);

        if v31 then
            v31.Visible = true;
            u1.Step(v31, v.Dread, v29.Steps and v29.Steps[i] or v.Text, v.Dread <= v30, p27);
        end;
    end;
end;

function u1.Fill(p32, p33, p34) -- Line: 116
    -- upvalues: u1 (copy)
    local v35 = p34 or {};
    local v36, v37 = u1.Get(p33);
    local v38 = v35.Sealed == true and true or v36 == nil;
    p32.Back.Visible = v38;

    for _, v in { "Tag", "Socket", "Seal", "Title", "TitleShadow", "Effect", "Price", "Steps" } do
        local v39 = p32:FindFirstChild(v);

        if v39 then
            v39.Visible = not v38;
        end;
    end;

    if v38 then
        p32.Back.Hint.Text = v35.Hint or (v37 and v37.Hint or "A Dread event");

        return;
    end;

    p32.Title.Text = v36.Name;
    p32.TitleShadow.Text = v36.Name;
    p32.Effect.Text = v37.Effect or v36.Effect;
    p32.Price.Text.Text = v37.Price or v36.Price;
    p32.Socket.Glyph.Image = v37.Glyph or "";
    u1.Steps(p32.Steps, p33, v35.Dread, v35.Lock);
end;

function u1.SetShade(p40, p41) -- Line: 139
    p40.Shade.BackgroundTransparency = 1 - (p41 or 0);
end;

return u1;