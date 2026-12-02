-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local Lighting = game:GetService("Lighting");
local LocalPlayer = Players.LocalPlayer;
local u1 = 0;
local u2 = nil;
local u3 = nil;
local u4 = 0;
local u5 = nil;

local function ensure() -- Line: 16
    -- upvalues: u2 (ref), Lighting (copy), u3 (ref)
    if not (u2 and u2.Parent) then
        u2 = Instance.new("ColorCorrectionEffect");
        u2.Name = "RingTrip";
        u2.Parent = Lighting;
    end;

    if not (u3 and u3.Parent) then
        u3 = Instance.new("BlurEffect");
        u3.Name = "RingTripBlur";
        u3.Size = 0;
        u3.Parent = Lighting;
    end;
end;

local function fade(p6, p7) -- Line: 30
    -- upvalues: CollectionService (copy)
    for _, v in ipairs(CollectionService:GetTagged(p6)) do
        for _, descendant in ipairs(v:GetDescendants()) do
            if descendant:IsA("BasePart") then
                descendant.LocalTransparencyModifier = p7;
            end;
        end;
    end;
end;

local function reset(p8) -- Line: 40
    for _, descendant in ipairs(p8:GetDescendants()) do
        if descendant:IsA("BasePart") then
            descendant.LocalTransparencyModifier = 0;
        end;
    end;
end;

CollectionService:GetInstanceRemovedSignal("RingHost"):Connect(reset);
CollectionService:GetInstanceRemovedSignal("RingPhantom"):Connect(reset);
RunService:BindToRenderStep("RingTrip", Enum.RenderPriority.Camera.Value + 2, function(p9) -- Line: 50
    -- upvalues: LocalPlayer (copy), u1 (ref), u2 (ref), Lighting (copy), u3 (ref), u5 (ref), u4 (ref), fade (copy)
    local v10 = LocalPlayer:GetAttribute("Tripping") == true;
    u1 = u1 + ((v10 and 1 or 0) - u1) * math.min(p9 * 2.2, 1);

    if not v10 and u1 < 0.01 then
        u1 = 0;
    end;

    local os_clock_ret = os.clock();

    if u1 > 0 then
        if not (u2 and u2.Parent) then
            u2 = Instance.new("ColorCorrectionEffect");
            u2.Name = "RingTrip";
            u2.Parent = Lighting;
        end;

        if not (u3 and u3.Parent) then
            u3 = Instance.new("BlurEffect");
            u3.Name = "RingTripBlur";
            u3.Size = 0;
            u3.Parent = Lighting;
        end;

        u2.Enabled = true;
        u3.Enabled = true;
        u2.TintColor = Color3.new(1, 1, 1):Lerp(Color3.fromHSV(os_clock_ret * 0.11 % 1, 0.42, 1), u1);
        u2.Saturation = (math.sin(os_clock_ret * 1.7) * 0.2 + 0.55) * u1;
        u2.Contrast = u1 * 0.12;
        u2.Brightness = math.sin(os_clock_ret * 0.8) * 0.03 * u1;
        u3.Size = (math.sin(os_clock_ret * 2.3) * 1.5 + 2.5) * u1;
    elseif u2 then
        u2.Enabled = false;
        u3.Enabled = false;
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;

    if workspace_CurrentCamera and u1 > 0 then
        local v11 = math.sin(os_clock_ret * 0.9) * 0.035 * u1;

        if u5 and workspace_CurrentCamera.CFrame == u5 then
            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * CFrame.Angles(0, 0, v11 - u4);
        else
            workspace_CurrentCamera.CFrame = workspace_CurrentCamera.CFrame * CFrame.Angles(0, 0, v11);
        end;

        u4 = v11;
        u5 = workspace_CurrentCamera.CFrame;
    else
        u4 = 0;
        u5 = nil;
    end;

    fade("RingHost", (1 - u1) * 0.82);
    fade("RingPhantom", (1 - u1) * 0.6);
end);