-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local u1 = { 0.48, 1.15, 1.7 };
local v2 = {};

local function pierceCFrame(p3, p4, p5) -- Line: 13
    local v6;

    if p5 then
        v6 = p3:BodyPart(p5);
    else
        v6 = p5;
    end;

    if not (v6 and p5.Parent) then
        return nil;
    end;

    if p4 then
        p4 = p4:FindFirstChild("HumanoidRootPart");
    end;

    local v7 = p4 and ((v6.Position - p4.Position) * Vector3.new(1, 0, 1) or Vector3.new(0, 0, 0)) or Vector3.new(0, 0, 0);

    if v7.Magnitude < 0.01 then
        v7 = v6.CFrame.LookVector * Vector3.new(1, 0, 1);
    end;

    return CFrame.lookAt(v6.Position, v6.Position + v7.Unit);
end;

v2.SkillHooks = {
    Backstab = function(u8, u9, u10) -- Line: 25, Name: Backstab
        -- upvalues: GameSpeed (copy), pierceCFrame (copy), FX (copy)
        GameSpeed.Delay(0.88, function() -- Line: 26
            -- upvalues: pierceCFrame (ref), u8 (copy), u9 (copy), u10 (copy), FX (ref)
            local v11 = pierceCFrame(u8, u9, u10);

            if v11 then
                u8:WarriorForgeEmit(FX.Skills.Backstab.Forge.RogueBackstab, v11, 4);
            end;
        end);
    end,

    PinPointedStrikes = function(u12, u13, u14) -- Line: 33, Name: PinPointedStrikes
        -- upvalues: u1 (copy), GameSpeed (copy), pierceCFrame (copy), FX (copy)
        for _, v in u1 do
            GameSpeed.Delay(v, function() -- Line: 35
                -- upvalues: pierceCFrame (ref), u12 (copy), u13 (copy), u14 (copy), FX (ref)
                local v15 = pierceCFrame(u12, u13, u14);

                if v15 then
                    u12:WarriorForgeEmit(FX.Skills.PinPointedStrikes.Forge.PinpointedStrikes, v15 + Vector3.new(0, 0.75, 0) + v15.LookVector * 1, 4);
                end;
            end);
        end;
    end
};

return v2;