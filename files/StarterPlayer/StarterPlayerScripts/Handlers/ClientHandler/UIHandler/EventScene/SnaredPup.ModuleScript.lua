-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {}
};
local Beats = v1.Beats;
local u2 = {
    Rustle = { "rbxassetid://80777518447737", 1 },
    Snatch = { "rbxassetid://72125438596885", 1 },
    Thud = { "rbxassetid://119191624488054", 0.9 },
    Whoosh = { "rbxassetid://119400532848011", 0.9 }
};

local function play(p3, p4, p5) -- Line: 14
    -- upvalues: u2 (copy)
    local v6 = u2[p4];

    if v6 then
        p3:Sound(v6[1], v6[2], p5);
    end;
end;

local function idle(p7, p8, p9) -- Line: 19
    local v10 = p7:FindFirstChildOfClass("Humanoid");

    if v10 then
        v10 = v10:FindFirstChildOfClass("Animator") or Instance.new("Animator", v10);
    end;

    if not v10 then
        return nil;
    end;

    local Animation = Instance.new("Animation");
    Animation.AnimationId = p8;
    local v11 = v10:LoadAnimation(Animation);
    v11.Looped = true;
    v11:Play(0, 1, p9);

    return v11;
end;

function v1.Start(p12) -- Line: 31
    -- upvalues: idle (copy)
    local v13 = {
        Tracks = {},
        Pups = {}
    };
    p12.Pup = v13;
    v13.Trapper = p12:Actor("Trapper");
    local v14 = v13.Trapper and v13.Trapper:GetPivot();
    v13.TrapperBase = v14;

    if v13.Trapper then
        local Tracks = v13.Tracks;
        local v15 = idle(v13.Trapper, "rbxassetid://104367755887891", 0.7);
        table.insert(Tracks, v15);
    end;

    for i, v in { "PupA", "PupB" } do
        local v16 = p12:Actor(v);

        if v16 then
            local Pups = v13.Pups;
            local v17 = {
                Rig = v16,
                Base = v16:GetPivot()
            };
            table.insert(Pups, v17);
            local Tracks = v13.Tracks;
            local v18 = idle(v16, "rbxassetid://128530498227306", 0.7 + i * 0.1);
            table.insert(Tracks, v18);
        end;
    end;

    v13.Knife = p12:Target("Knife");
    local v19 = v13.Knife and v13.Knife:GetPivot();
    v13.KnifeBase = v19;
end;

function v1.Node(p20) -- Line: 50
    if p20.CamTo ~= p20.Home then
        p20:MoveCamera(p20.Home, 0.8);
    end;
end;

function v1.Stop(p21) -- Line: 54
    for _, v in p21.Pup and p21.Pup.Tracks or {} do
        v:Stop(0);
    end;
end;

function Beats.Free(u22) -- Line: 61
    -- upvalues: u2 (copy)
    local Pup = u22.Pup;
    u22:FocusOn("Pups", 0.5);
    local Rustle = u2.Rustle;

    if Rustle then
        u22:Sound(Rustle[1], Rustle[2], 1.3);
    end;

    for i, v in Pup.Pups do
        u22:Spawn(function() -- Line: 66
            -- upvalues: u22 (copy), i (copy), v (copy)
            u22:Animate(0.7, function(p23) -- Line: 67
                -- upvalues: i (ref), v (ref)
                local v24 = math.sin(p23 * 3.141592653589793 * 4 + i) * 0.25 * (1 - p23);
                v.Rig:PivotTo(v.Base * CFrame.new(0, 0, v24) * CFrame.Angles(0, v24 * 0.4, 0));
            end);
        end);
    end;

    task.wait(0.5);

    if Pup.Trapper and Pup.TrapperBase then
        local v25 = (Pup.Pups[1] and Pup.Pups[1].Base.Position or Pup.TrapperBase.Position) - Pup.TrapperBase.Position;
        local CFrame_lookAt_ret = CFrame.lookAt(Pup.TrapperBase.Position, Pup.TrapperBase.Position + Vector3.new(v25.X, 0, v25.Z));
        u22:Animate(0.5, function(p26) -- Line: 77
            -- upvalues: Pup (copy), CFrame_lookAt_ret (copy)
            Pup.Trapper:PivotTo(Pup.TrapperBase:Lerp(CFrame_lookAt_ret, p26));
        end, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut);
    end;
end;

function Beats.Leash(u27) -- Line: 84
    -- upvalues: u2 (copy)
    local Pup = u27.Pup;
    u27:FocusOn("Trapper", 0.4);

    if Pup.Trapper then
        local Pivot = Pup.Trapper:GetPivot();
        u27:Animate(0.25, function(p28) -- Line: 89
            -- upvalues: Pup (copy), Pivot (copy)
            Pup.Trapper:PivotTo(Pivot * CFrame.new(0, 0, 0.5 * p28) * CFrame.Angles(-0.10471975511965978 * p28, 0, 0));
        end);
    end;

    local Snatch = u2.Snatch;

    if Snatch then
        u27:Sound(Snatch[1], Snatch[2], 0.8);
    end;

    for _, v in Pup.Pups do
        local Pivot = v.Rig:GetPivot();
        local CFrame_new_ret = CFrame.new(v.Base.Position + Vector3.new(0, 0, 0.6));
        u27:Spawn(function() -- Line: 97
            -- upvalues: u27 (copy), v (copy), Pivot (copy), CFrame_new_ret (copy)
            u27:Animate(0.35, function(p29) -- Line: 98
                -- upvalues: v (ref), Pivot (ref), CFrame_new_ret (ref)
                v.Rig:PivotTo(Pivot:Lerp(CFrame_new_ret, p29));
            end, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
        end);
    end;

    task.wait(0.4);
    local Thud = u2.Thud;

    if Thud then
        u27:Sound(Thud[1], Thud[2], 1.1);
    end;

    u27:Shake(0.18, 0.3);
end;

function Beats.Knife(p30) -- Line: 109
    -- upvalues: u2 (copy)
    local Pup = p30.Pup;
    p30:FocusOn("Knife", 0.5);

    if not (Pup.Knife and Pup.KnifeBase) then
        return;
    end;

    local Snatch = u2.Snatch;

    if Snatch then
        p30:Sound(Snatch[1], Snatch[2], 1.2);
    end;

    p30:Animate(0.5, function(p31) -- Line: 114
        -- upvalues: Pup (copy)
        Pup.Knife:PivotTo(Pup.KnifeBase + Vector3.new(0, 1.2 * p31, 0));
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
end;

function Beats.Howl(u32) -- Line: 120
    -- upvalues: u2 (copy)
    local Pup = u32.Pup;
    u32:MoveCamera(u32.Home, 0.35);
    local Whoosh = u2.Whoosh;

    if Whoosh then
        u32:Sound(Whoosh[1], Whoosh[2], 0.7);
    end;

    local v33 = {};

    for _, v in Pup.Pups do
        table.insert(v33, v.Rig);
    end;

    if Pup.Trapper then
        table.insert(v33, Pup.Trapper);
    end;

    for _, v in v33 do
        local Pivot = v:GetPivot();
        local u34 = CFrame.new(Pivot.Position) * CFrame.Angles(0, 2.6179938779914944, 0);
        u32:Spawn(function() -- Line: 130
            -- upvalues: u32 (copy), v (copy), Pivot (copy), u34 (copy)
            u32:Animate(0.45, function(p35) -- Line: 131
                -- upvalues: v (ref), Pivot (ref), u34 (ref)
                v:PivotTo(Pivot:Lerp(u34, p35));
            end, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
        end);
    end;

    task.wait(0.55);
    local Thud = u2.Thud;

    if Thud then
        u32:Sound(Thud[1], Thud[2], 0.7);
    end;

    u32:Shake(0.25, 0.45);
end;

return v1;