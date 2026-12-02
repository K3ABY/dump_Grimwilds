-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local Debris = game:GetService("Debris");
local LocalPlayer = Players.LocalPlayer;
local GatherData = require(ReplicatedStorage.Data.GatherData);
local script_Parent = require(script.Parent);
local FX = ReplicatedStorage.Storage.FX;
local GameFolder = ReplicatedStorage:WaitForChild("GameFolder");
local u1 = setmetatable({}, script_Parent);
u1.__index = u1;
u1.Data = GatherData;
local u2 = { "Hidden", "Dormant", "Depleted", "Taken", "Woken" };

function u1.new(p3) -- Line: 17
    -- upvalues: script_Parent (copy), u1 (copy), u2 (copy), GameFolder (copy)
    local v4 = script_Parent.new(p3);
    local u5 = setmetatable(v4, u1);
    u5.Busy = false;
    u5.InteractSound = false;

    if u5.Prompt then
        u5.Prompt.RequiresLineOfSight = false;
        u5.Prompt.HoldDuration = 0;
    end;

    for _, v in u2 do
        u5.Connects["Block" .. v] = p3:GetAttributeChangedSignal(v):Connect(function() -- Line: 26
            -- upvalues: u5 (copy)
            u5:RefreshPrompt();
        end);
    end;

    u5.Connects.GatherActive = GameFolder:GetAttributeChangedSignal("GatherActive"):Connect(function() -- Line: 30
        -- upvalues: u5 (copy)
        u5:RefreshPrompt();
    end);

    return u5;
end;

function u1.Blocked(p6) -- Line: 36
    -- upvalues: u2 (copy)
    for _, v in u2 do
        if p6.Model:GetAttribute(v) then
            return true;
        end;
    end;

    return false;
end;

function u1.CanPrompt(p7) -- Line: 45
    -- upvalues: GameFolder (copy)
    local v8;

    if GameFolder:GetAttribute("GatherActive") == true then
        v8 = not p7.Busy and not p7:Blocked();
    else
        v8 = false;
    end;

    return v8;
end;

function u1.RefreshPrompt(p9) -- Line: 49
    if p9.Prompt then
        p9.Prompt.Enabled = p9:CanPrompt();
    end;
end;

function u1.SetBusy(p10, p11) -- Line: 55
    p10.Busy = p11 and true or false;
    p10:RefreshPrompt();
end;

function u1.Client(p12) -- Line: 60
    -- upvalues: LocalPlayer (copy)
    return require(LocalPlayer.PlayerScripts:WaitForChild("Handlers"):WaitForChild("ClientHandler"));
end;

function u1.GatherUI(p13) -- Line: 64
    local v14 = p13:Client();

    return v14.UIHandler and v14.UIHandler.Gather;
end;

function u1.FindFX(p15) -- Line: 69
    -- upvalues: FX (copy)
    local v16 = FX;

    for _, v in string.split(p15, ".") do
        if v16 then
            v16 = v16:FindFirstChild(v);
        end;
    end;

    return v16;
end;

function u1.Emit(p17, p18, p19) -- Line: 77
    -- upvalues: u1 (copy), Debris (copy)
    local v20 = u1.FindFX(p17);

    if not (v20 and v20:IsA("Attachment")) then
        return nil;
    end;

    local v21 = v20:Clone();
    v21.Parent = workspace.Terrain;
    v21.WorldPosition = p18;
    local v22 = 0;

    for _, descendant in v21:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            local Attribute = descendant:GetAttribute("EmitCount");

            if Attribute then
                local math_round_ret = math.round(Attribute * (p19 or 1));
                descendant:Emit((math.max(1, math_round_ret)));
            else
                descendant.Enabled = true;
                task.delay(0.35, function() -- Line: 91
                    -- upvalues: descendant (copy)
                    descendant.Enabled = false;
                end);
            end;

            v22 = math.max(v22, descendant.Lifetime.Max);
        elseif descendant:IsA("Sound") then
            descendant:Play();
        end;
    end;

    Debris:AddItem(v21, v22 + 1);

    return v21;
end;

function u1.Sound(p23, p24, p25, p26) -- Line: 104
    -- upvalues: u1 (copy), Debris (copy)
    local v27 = u1.FindFX(p23);

    if not (v27 and v27:IsA("Sound")) then
        return nil;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p24;
    local v28 = v27:Clone();

    if p25 then
        v28.Volume = p25;
    end;

    if p26 then
        v28.PlaybackSpeed = p26;
    end;

    v28.Parent = Attachment;
    v28:Play();
    Debris:AddItem(Attachment, (v28.TimeLength > 0 and (v28.TimeLength or 6) or 6) / math.max(v28.PlaybackSpeed, 0.1) + 1);

    return v28;
end;

function u1.FadeSpent(p29, p30) -- Line: 124
    local TweenService = game:GetService("TweenService");

    for _, descendant in p29.Model:GetDescendants() do
        if descendant:IsA("BasePart") and descendant:GetAttribute("Spent") then
            task.delay((p30 or 0) + math.random() * 0.15, function() -- Line: 128
                -- upvalues: descendant (copy), TweenService (copy)
                if descendant.Parent then
                    TweenService:Create(descendant, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Transparency = 1
                    }):Play();
                end;
            end);
        elseif descendant:IsA("Light") then
            TweenService:Create(descendant, TweenInfo.new(0.6), {
                Brightness = 0
            }):Play();
        end;
    end;
end;

return u1;