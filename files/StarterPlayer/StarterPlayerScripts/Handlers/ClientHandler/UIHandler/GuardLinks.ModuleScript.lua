-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local u1 = {};
u1.__index = u1;
u1.Idle = 0.3;
u1.Aiming = 0.65;
u1.Focus = 1;
u1.Sag = 1.4;
u1.Fade = 7;
u1.Scan = 0.2;

local function rootOf(p2) -- Line: 14
    if p2 then
        p2 = p2:FindFirstChild("HumanoidRootPart");
    end;

    return p2;
end;

local function standing(p3) -- Line: 18
    local v4;

    if p3 == nil or p3.Parent == nil then
        v4 = false;
    else
        v4 = not p3:GetAttribute("Dead") and (p3:GetAttribute("Health") or 1) > 0;
    end;

    return v4;
end;

function u1.new(p5) -- Line: 22
    -- upvalues: u1 (copy), RunService (copy)
    local u6 = setmetatable({}, u1);
    u6.Handler = p5;
    u6.Links = {};
    u6.Clock = 0;
    u6.Loop = RunService.Heartbeat:Connect(function(p7) -- Line: 27
        -- upvalues: u6 (copy)
        u6:Step(p7);
    end);

    return u6;
end;

function u1.Kit(p8) -- Line: 33
    -- upvalues: ReplicatedStorage (copy)
    local Storage = ReplicatedStorage:FindFirstChild("Storage");

    if Storage then
        Storage = Storage:FindFirstChild("FX");
    end;

    if Storage then
        Storage = Storage:FindFirstChild("GuardLink");
    end;

    return Storage;
end;

function u1.Wanted(p9) -- Line: 39
    local v10 = {};

    for i in p9.Handler.CombatCards or {} do
        local v11;

        if typeof(i) == "Instance" then
            v11 = i:FindFirstChild("CoverLink");
        else
            v11 = false;
        end;

        local v12 = v11 and v11:IsA("ObjectValue") and v11.Value;

        if v12 and v12 ~= i then
            local v13;

            if i == nil or i.Parent == nil then
                v13 = false;
            else
                v13 = not i:GetAttribute("Dead") and (i:GetAttribute("Health") or 1) > 0;
            end;

            if v13 then
                local v14;

                if v12 == nil or v12.Parent == nil then
                    v14 = false;
                else
                    v14 = not v12:GetAttribute("Dead") and (v12:GetAttribute("Health") or 1) > 0;
                end;

                if v14 then
                    v10[i] = v12;
                end;
            end;
        end;
    end;

    return v10;
end;

function u1.Build(p15, p16, p17) -- Line: 51
    -- upvalues: u1 (copy)
    local v18 = p15:Kit();

    if p16 then
        p16 = p16:FindFirstChild("HumanoidRootPart");
    end;

    local v19;

    if p17 then
        v19 = p17:FindFirstChild("HumanoidRootPart");
    else
        v19 = p17;
    end;

    if not (v18 and (p16 and v19)) then
        return nil;
    end;

    local CFrame_fromMatrix_ret = CFrame.fromMatrix(Vector3.new(0, 0, 0), Vector3.new(0, -1, 0), Vector3.new(1, 0, 0));
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "GuardLinkWard";
    Attachment.CFrame = CFrame_fromMatrix_ret;
    Attachment.Parent = p16;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Name = "GuardLinkGuard";
    Attachment2.CFrame = CFrame_fromMatrix_ret;
    Attachment2.Parent = v19;
    local v20 = {
        Shown = 0,
        Guard = p17,
        Ends = { Attachment, Attachment2 },
        Beams = {}
    };

    for _, child in v18:GetChildren() do
        if child:IsA("Beam") then
            local v21 = child:Clone();
            v21.Attachment0 = Attachment;
            v21.Attachment1 = Attachment2;
            v21.CurveSize0 = u1.Sag;
            v21.CurveSize1 = -u1.Sag;
            v21.Parent = p16;
            table.insert(v20.Beams, {
                Beam = v21,
                Base = child.Transparency.Keypoints
            });
        end;
    end;

    for _, child in v18:GetChildren() do
        if child:IsA("ParticleEmitter") then
            local v22 = child;

            for _, v in v20.Ends do
                local v23 = v22:Clone();
                v23.Parent = v;
                table.insert(v20.Beams, {
                    Glint = v23,
                    Rate = v22.Rate
                });
            end;
        end;
    end;

    return v20;
end;

function u1.Paint(p24, p25) -- Line: 90
    local Shown = p25.Shown;

    for _, v in p25.Beams do
        if v.Beam then
            local v26 = v;
            local v27 = {};

            for _, v2 in v.Base do
                table.insert(v27, NumberSequenceKeypoint.new(v2.Time, 1 - (1 - v2.Value) * Shown));
            end;

            v26.Beam.Transparency = NumberSequence.new(v27);
            v26.Beam.Enabled = Shown > 0.02;
        elseif v.Glint then
            v.Glint.Rate = v.Rate * Shown;
        end;
    end;
end;

function u1.Drop(p28, p29) -- Line: 106
    local v30 = p28.Links[p29];

    if not v30 then
        return;
    end;

    p28.Links[p29] = nil;

    for _, v in v30.Beams do
        if v.Beam then
            v.Beam:Destroy();
        elseif v.Glint then
            v.Glint:Destroy();
        end;
    end;

    for _, v in v30.Ends do
        v:Destroy();
    end;
end;

function u1.Sync(p31) -- Line: 122
    local v32 = p31:Wanted();

    for i, v in p31.Links do
        if v32[i] ~= v.Guard or not (v.Ends[1].Parent and v.Ends[2].Parent) then
            p31:Drop(i);
        end;
    end;

    for i, v in v32 do
        if not p31.Links[i] then
            local v33 = p31:Build(i, v);

            if v33 then
                p31.Links[i] = v33;
                p31:Paint(v33);
            end;
        end;
    end;
end;

function u1.Goal(p34, p35, p36) -- Line: 140
    -- upvalues: u1 (copy)
    local Handler = p34.Handler;
    local v37 = Handler.SplashMarks and Handler.SplashMarks:Hovered();

    if v37 == p35 or (v37 == p36 or (Handler.HoveredAlly == p35 or Handler.HoveredAlly == p36)) then
        return u1.Focus;
    end;

    local Selected = Handler.Selected;

    if Selected then
        if Handler.Selected.Selection == nil then
            Selected = false;
        else
            Selected = Handler:CanPick();
        end;
    end;

    if Selected then
        return u1.Aiming;
    end;

    return u1.Idle;
end;

function u1.Step(p38, p39) -- Line: 153
    -- upvalues: u1 (copy)
    p38.Clock = p38.Clock + p39;

    if p38.Clock >= u1.Scan then
        p38.Clock = 0;
        p38:Sync();
    end;

    if not next(p38.Links) then
        return;
    end;

    local math_min_ret = math.min(1, p39 * u1.Fade);

    for i, v in p38.Links do
        local v40 = p38:Goal(i, v.Guard);

        if math.abs(v40 - v.Shown) > 0.005 then
            v.Shown = v.Shown + (v40 - v.Shown) * math_min_ret;
            p38:Paint(v);
        end;
    end;
end;

function u1.Clear(p41) -- Line: 170
    for i in p41.Links do
        p41:Drop(i);
    end;
end;

return u1;