-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local TweenService = game:GetService("TweenService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local v1 = {};

local function sound(p2, p3) -- Line: 7
    -- upvalues: ReplicatedStorage (copy)
    local Storage = ReplicatedStorage:FindFirstChild("Storage");
    local v4 = Storage and Storage:FindFirstChild("FX") and Storage.FX:FindFirstChild("Sounds");

    if v4 then
        v4 = v4:FindFirstChild(p2);
    end;

    if not v4 then
        return;
    end;

    local u5 = v4:Clone();
    u5.Volume = v4.Volume * (p3 or 1);
    u5.Parent = workspace.CurrentCamera;
    u5.Ended:Once(function() -- Line: 15
        -- upvalues: u5 (copy)
        u5:Destroy();
    end);
    u5:Play();
end;

function v1.LiftDrop() -- Line: 21
    -- upvalues: Players (copy), sound (copy), TweenService (copy)
    local PlayerGui = Players.LocalPlayer:FindFirstChild("PlayerGui");

    if PlayerGui then
        PlayerGui = PlayerGui:FindFirstChild("MainUI");
    end;

    local v6 = PlayerGui and PlayerGui:FindFirstChild("UI") and PlayerGui.UI:FindFirstChild("LiftFade");
    sound("CaveRumble", 0.7);
    sound("OreCrumble", 0.6);

    if not v6 then
        return;
    end;

    v6.BackgroundTransparency = 1;
    v6.Visible = true;
    local v7 = TweenService:Create(v6, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
        BackgroundTransparency = 0
    });
    v7:Play();
    v7.Completed:Wait();
    task.wait(0.45);
    local v8 = TweenService:Create(v6, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        BackgroundTransparency = 1
    });
    v8:Play();
    v8.Completed:Wait();
    v6.Visible = false;
end;

return v1;