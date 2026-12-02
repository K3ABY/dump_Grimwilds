-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local EffectData = require(ReplicatedStorage.Data.EffectData);
local v1 = {};
local u2 = {
    Physical = {
        Label = "PHYSICAL",
        Icon = "rbxassetid://87442519474224",
        Colour = Color3.fromRGB(255, 90, 82)
    },
    Magic = {
        Label = "MAGIC",
        Icon = "rbxassetid://85121622202893",
        Colour = Color3.fromRGB(176, 160, 255)
    },
    Holy = {
        Label = "HOLY",
        Icon = "rbxassetid://116809505800892",
        Colour = Color3.fromRGB(255, 222, 140)
    }
};
local Color3_fromRGB_ret = Color3.fromRGB(150, 142, 124);
local Color3_fromRGB_ret2 = Color3.fromRGB(168, 160, 144);
local Color3_fromRGB_ret3 = Color3.fromRGB(226, 216, 190);
local Color3_new_ret = Color3.new(1, 1, 1);

local function stanceColour(p3) -- Line: 16
    -- upvalues: EffectData (copy), Color3_new_ret (copy), Color3_fromRGB_ret3 (copy)
    local success, result = pcall(EffectData.Get, "Aspect" .. p3);

    if success then
        if type(result) == "table" then
            success = result.Colour;
        else
            success = false;
        end;
    end;

    return typeof(success) == "Color3" and success:Lerp(Color3_new_ret, 0.3) or Color3_fromRGB_ret3;
end;

function v1.Fill(p4, p5) -- Line: 22
    -- upvalues: EffectData (copy), Color3_new_ret (copy), Color3_fromRGB_ret3 (copy), u2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local Scales = p4:FindFirstChild("Scales");
    local ScaleRule = p4:FindFirstChild("ScaleRule");

    if not Scales then
        return;
    end;

    local v6 = p5 or {};

    for _, child in Scales:GetChildren() do
        if child.Name == "Row" then
            child:Destroy();
        end;
    end;

    for i, v in ipairs(v6) do
        local v7 = Scales.RowTemplate:Clone();
        v7.Name = "Row";
        v7.Visible = true;
        v7.LayoutOrder = i;
        v7.Stance.Visible = v.Label ~= nil;
        v7.Stance.Text = v.Label or "";
        local Stance = v7.Stance;
        local v8;

        if v.Label then
            local success, result = pcall(EffectData.Get, "Aspect" .. v.Label);

            if success then
                if type(result) == "table" then
                    success = result.Colour;
                else
                    success = false;
                end;
            end;

            v8 = typeof(success) == "Color3" and success:Lerp(Color3_new_ret, 0.3) or Color3_fromRGB_ret3 or Color3_fromRGB_ret3;
        else
            v8 = Color3_fromRGB_ret3;
        end;

        Stance.TextColor3 = v8;

        for i2, v2 in ipairs(v.Parts or {}) do
            local v9 = u2[v2.Type] or u2.Physical;
            local v10 = v7.ChipTemplate:Clone();
            v10.Name = "Chip";
            v10.Visible = true;
            v10.LayoutOrder = i2;
            v10.Well.ImageColor3 = v9.Colour:Lerp(Color3_fromRGB_ret, 0.55);
            v10.Inner.Icon.Image = v9.Icon;
            v10.Inner.Icon.ImageColor3 = v9.Colour;
            v10.Inner.Kind.Text = v9.Label;
            v10.Inner.Kind.TextColor3 = v9.Colour:Lerp(Color3_fromRGB_ret2, 0.3);
            v10.Inner.Value.Text = math.round((v2.Share or 0) * 100) .. "%";
            v10.Inner.Value.TextColor3 = v9.Colour;
            v10.Parent = v7;
        end;

        v7.Parent = Scales;
    end;

    local v11 = #v6 > 0;
    Scales.Visible = v11;

    if ScaleRule then
        ScaleRule.Visible = v11;
    end;
end;

return v1;