-- Decompiled with Potassium's decompiler.

local u1 = {
    Leader = { 0, 0, 36, 28 },
    Officer = { 40, 0, 36, 36 }
};
local u4 = {
    Sheet = "rbxassetid://122193249719126",
    Marks = u1,

    Size = function(p2) -- Line: 12, Name: Size
        -- upvalues: u1 (copy)
        local v3 = u1[p2];

        if v3 then
            return Vector2.new(v3[3] / 2, v3[4] / 2);
        end;

        return nil;
    end
};

function u4.Apply(p5, p6) -- Line: 18
    -- upvalues: u1 (copy), u4 (copy)
    local v7 = u1[p6];

    if not p5 then
        return nil;
    end;

    if not v7 then
        p5.Visible = false;

        return nil;
    end;

    local v8 = u4.Size(p6);
    p5.Image = "rbxassetid://122193249719126";
    p5.ImageRectOffset = Vector2.new(v7[1], v7[2]);
    p5.ImageRectSize = Vector2.new(v7[3], v7[4]);
    p5.ResampleMode = Enum.ResamplerMode.Pixelated;
    p5.ScaleType = Enum.ScaleType.Stretch;
    p5.Size = UDim2.fromOffset(v8.X, v8.Y);
    p5.Visible = true;

    return v8;
end;

return u4;