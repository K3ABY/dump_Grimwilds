-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Debris = game:GetService("Debris");
local u1 = {};

local function playAt(p2, p3) -- Line: 7
    -- upvalues: ReplicatedStorage (copy), Debris (copy)
    local v4 = ReplicatedStorage:FindFirstChild("Storage") and ReplicatedStorage.Storage:FindFirstChild("FX") and ReplicatedStorage.Storage.FX:FindFirstChild("Sounds");

    if v4 then
        v4 = v4:FindFirstChild(p2);
    end;

    if not v4 then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p3;
    local v5 = v4:Clone();
    v5.PlaybackSpeed = 0.95 + math.random() * 0.1;
    v5.Parent = Attachment;
    v5:Play();
    Debris:AddItem(Attachment, 4);
end;

function u1.ClucksworthBump(p6, p7, p8, p9, p10) -- Line: 21
    -- upvalues: playAt (copy), Players (copy), u1 (copy)
    local v11;

    if typeof(p6) == "Instance" then
        v11 = p6:IsA("Player") and p6.Character;
    else
        v11 = false;
    end;

    if not v11 then
        return;
    end;

    local v12 = typeof(p7) == "Vector3" and p7 and p7 or Vector3.new(0, 0, 1);
    local v13 = v11:FindFirstChild("Torso") or v11:FindFirstChild("HumanoidRootPart");

    if v13 then
        playAt("BluntThud", v13.Position);
    end;

    if p6 ~= Players.LocalPlayer then
        return;
    end;

    local u14 = v11:FindFirstChildOfClass("Humanoid");
    local HumanoidRootPart = v11:FindFirstChild("HumanoidRootPart");

    if not (u14 and HumanoidRootPart) then
        return;
    end;

    u14:ChangeState(Enum.HumanoidStateType.Physics);
    HumanoidRootPart.AssemblyLinearVelocity = v12 * (p8 or 50) + Vector3.new(0, p9 or 24, 0);
    HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(v12.Z, 0, -v12.X) * 8;
    local u15 = {};
    u1.Throw = u15;
    task.delay(p10 or 1.4, function() -- Line: 38
        -- upvalues: u1 (ref), u15 (copy), u14 (copy)
        if u1.Throw == u15 then
            u1.Throw = nil;

            if u14.Parent then
                u14:ChangeState(Enum.HumanoidStateType.GettingUp);
            end;
        end;
    end);
end;

return u1;