-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;

return {
    WarriorForgeEmit = function(p1, p2, p3, p4, p5) -- Line: 13, Name: WarriorForgeEmit
        local shared_vfx = shared.vfx;

        if p2 and shared_vfx then
            local v6 = p2:Clone();

            if p5 and p5 ~= 1 then
                local Model = Instance.new("Model");
                v6.Parent = Model;
                Model.PrimaryPart = v6;
                Model:ScaleTo(p5);
                v6.Parent = nil;
                Model:Destroy();
            end;

            local CFrame2 = v6.CFrame;

            for _, descendant in v6:GetDescendants() do
                if descendant:IsA("BasePart") then
                    local v7 = CFrame2:ToObjectSpace(descendant.CFrame);
                    descendant.Anchored = true;
                    descendant.CanCollide = false;
                    descendant.CanQuery = false;
                    descendant.CanTouch = false;
                    descendant.CFrame = p3 * v7;
                end;
            end;

            v6.Anchored = true;
            v6.CanCollide = false;
            v6.CanQuery = false;
            v6.CanTouch = false;
            v6.CFrame = p3;
            v6.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;
            shared_vfx.emit(v6);
            game.Debris:AddItem(v6, p4 or 4);

            return v6;
        end;
    end,

    SkillHooks = {
        ChargedStrike = function(u8, u9, u10) -- Line: 48, Name: ChargedStrike
            -- upvalues: GameSpeed (copy), FX (copy)
            GameSpeed.Delay(0.86, function() -- Line: 49
                -- upvalues: u9 (copy), u8 (copy), FX (ref), u10 (copy)
                local v11 = u9 and u9:FindFirstChild("HumanoidRootPart");

                if not (v11 and v11.Parent) then
                    return;
                end;

                u8:WarriorForgeEmit(FX.Skills.ChargedStrike.Forge.ChargeStrike, u8:GroundCFrame(v11, { u9, u10 }) * CFrame.new(0, 4.93, 0), 5);
            end);
        end,

        DefensiveStrike = function(u12, u13, u14) -- Line: 55, Name: DefensiveStrike
            -- upvalues: GameSpeed (copy), FX (copy)
            GameSpeed.Delay(0.4, function() -- Line: 56
                -- upvalues: u13 (copy), u12 (copy), u14 (copy), FX (ref)
                local v15 = u13 and u12:BodyPart(u13);

                if not (v15 and u13.Parent) then
                    return;
                end;

                local v16 = u14 and u12:AttackDirection(u14, u13) or (v15.CFrame.LookVector * Vector3.new(1, 0, 1)).Unit;
                u12:WarriorForgeEmit(FX.Skills.DefensiveStrike.Forge.DefensiveStrike, CFrame.lookAt(v15.Position + v16 * 4, v15.Position + v16 * 5), 5);
            end);
        end
    }
};