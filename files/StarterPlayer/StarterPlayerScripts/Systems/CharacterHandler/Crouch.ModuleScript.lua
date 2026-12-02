-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local ContextActionService = game:GetService("ContextActionService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local PadNav = require(ReplicatedStorage:WaitForChild("PadNav"));
local u1 = {
    Active = false,
    Speed = 8
};
local u2 = {
    Game = true,
    Event = true,
    Loading = true
};
local u3 = {};
local u4 = nil;
local u5 = false;

local function allowed(p6) -- Line: 22
    -- upvalues: PadNav (copy), u2 (copy)
    if PadNav.Covered() then
        return false;
    end;

    local Character = p6.Character;

    if Character and Character:GetAttribute("CanCrouch") == true then
        return true;
    end;

    local Attribute = p6:GetAttribute("MoveState");
    local v7;

    if Attribute == nil then
        v7 = false;
    else
        v7 = not u2[Attribute];
    end;

    return v7;
end;

local function play(p8) -- Line: 34
    -- upvalues: u4 (ref), u3 (copy)
    if u4 == p8 then
        return;
    end;

    u4 = p8;

    for i, v in pairs(u3) do
        if i == p8 then
            v:Play(0.2);
        else
            v:Stop(0.2);
        end;
    end;
end;

local function set(p9) -- Line: 46
    -- upvalues: u1 (copy), play (copy), ReplicatedStorage (copy)
    if u1.Active == p9 then
        return;
    end;

    u1.Active = p9;

    if not p9 then
        play(nil);
    end;

    local v10 = ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("PlayerRequest");

    if v10 then
        v10:FireServer("SetCrouch", p9);
    end;
end;

local function onToggle(p11, p12) -- Line: 58
    -- upvalues: set (copy), u1 (copy)
    if p12 == Enum.UserInputState.Begin then
        set(not u1.Active);
    end;

    return Enum.ContextActionResult.Sink;
end;

local function load(p13) -- Line: 65
    -- upvalues: u3 (copy), u4 (ref), u1 (copy)
    table.clear(u3);
    u4 = nil;
    u1.Active = false;
    local Humanoid = p13:WaitForChild("Humanoid", 10);

    if Humanoid then
        Humanoid = Humanoid:WaitForChild("Animator", 10);
    end;

    if not Humanoid then
        return;
    end;

    for i, v in pairs({
        Idle = "rbxassetid://103822577379767",
        Walk = "rbxassetid://89798725983978"
    }) do
        local Animation = Instance.new("Animation");
        Animation.AnimationId = v;
        local success, result = pcall(Humanoid.LoadAnimation, Humanoid, Animation);

        if success then
            result.Priority = Enum.AnimationPriority.Action;
            result.Looped = true;
            u3[i] = result;
        end;
    end;
end;

local function bind(p14) -- Line: 84
    -- upvalues: u5 (ref), ContextActionService (copy), onToggle (copy)
    if u5 == p14 then
        return;
    end;

    u5 = p14;

    if p14 then
        ContextActionService:BindActionAtPriority("CrouchToggle", onToggle, true, Enum.ContextActionPriority.High.Value + 10, Enum.KeyCode.C, Enum.KeyCode.ButtonR3);
        ContextActionService:SetTitle("CrouchToggle", "Crouch");
        ContextActionService:SetPosition("CrouchToggle", UDim2.new(1, -170, 1, -150));
        local Button = ContextActionService:GetButton("CrouchToggle");

        if Button then
            Button = Button:FindFirstChild("ActionTitle");
        end;

        if Button and Button:IsA("TextLabel") then
            Button.TextWrapped = false;
            Button.TextScaled = true;
            Button:SetAttribute("NoFit", true);
        end;
    else
        ContextActionService:UnbindAction("CrouchToggle");
    end;
end;

function u1.Start() -- Line: 103
    -- upvalues: Players (copy), load (copy), RunService (copy), PadNav (copy), u2 (copy), bind (copy), u1 (copy), play (copy), ReplicatedStorage (copy), u3 (copy)
    local LocalPlayer = Players.LocalPlayer;
    LocalPlayer.CharacterAdded:Connect(load);

    if LocalPlayer.Character then
        task.spawn(load, LocalPlayer.Character);
    end;

    RunService.Heartbeat:Connect(function() -- Line: 109
        -- upvalues: LocalPlayer (copy), PadNav (ref), u2 (ref), bind (ref), u1 (ref), play (ref), ReplicatedStorage (ref), u3 (ref)
        local v15 = LocalPlayer;
        local v16;

        if PadNav.Covered() then
            v16 = false;
        else
            local Character = v15.Character;

            if Character and Character:GetAttribute("CanCrouch") == true then
                v16 = true;
            else
                local Attribute = v15:GetAttribute("MoveState");

                if Attribute == nil then
                    v16 = false;
                else
                    v16 = not u2[Attribute];
                end;
            end;
        end;

        bind(v16);
        local Character = LocalPlayer.Character;
        local v17;

        if Character then
            v17 = Character:FindFirstChildOfClass("Humanoid");
        else
            v17 = Character;
        end;

        if u1.Active and not (v16 and (v17 and (v17.Health > 0 and not v17.Jump))) and u1.Active ~= false then
            u1.Active = false;
            play(nil);
            local v18 = ReplicatedStorage:FindFirstChild("Remotes") and ReplicatedStorage.Remotes:FindFirstChild("PlayerRequest");

            if v18 then
                v18:FireServer("SetCrouch", false);
            end;
        end;

        if not (u1.Active and v17) then
            return;
        end;

        local v19 = v17.MoveDirection.Magnitude > 0.1;
        play(v19 and "Walk" or "Idle");
        local Walk = u3.Walk;

        if Walk and v19 then
            local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart");
            local v20 = HumanoidRootPart and Vector3.new(HumanoidRootPart.AssemblyLinearVelocity.X, 0, HumanoidRootPart.AssemblyLinearVelocity.Z).Magnitude or u1.Speed;
            Walk:AdjustSpeed((math.clamp(v20 / u1.Speed, 0.4, 1.4)));
        end;
    end);
end;

return u1;