-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {},
    Hover = {}
};
local Beats = v1.Beats;
local u2 = {
    Flare = { "rbxassetid://129731836568155", 0.6 },
    Snuff = { "rbxassetid://139630648786828", 0.9 },
    Gutter = { "rbxassetid://78651335085445", 0.6 },
    Draw = { "rbxassetid://113932670009427", 0.8 },
    Lunge = { "rbxassetid://137212802416961", 0.7 },
    Hum = { "rbxassetid://96604756849275", 0.6 },
    Clink = { "rbxassetid://70466425296128", 0.35 },
    Flutter = { "rbxassetid://136646967176183", 0.4 }
};

local function play(p3, p4, p5, p6) -- Line: 18
    -- upvalues: u2 (copy)
    local v7 = u2[p4];

    if v7 then
        p3:Sound(v7[1], v7[2], p5, p6);
    end;
end;

local function clip(p8, p9, p10, p11) -- Line: 25
    if p8 then
        p8 = p8:FindFirstChildOfClass("Humanoid");
    end;

    if not p8 then
        return nil;
    end;

    local v12 = p8:FindFirstChildOfClass("Animator");

    if not v12 then
        v12 = Instance.new("Animator");
        v12.Parent = p8;
    end;

    local Animation = Instance.new("Animation");
    Animation.AnimationId = p9;
    local v13 = v12:LoadAnimation(Animation);
    v13.Looped = p10 == true;
    v13.Priority = p11 or Enum.AnimationPriority.Action;

    return v13;
end;

local function group(p14) -- Line: 43
    local v15 = {};

    for _, v in p14 do
        table.insert(v15, { v, v.CFrame });
    end;

    return v15;
end;

local function moveGroup(p16, p17, p18) -- Line: 51
    for _, v in p16 do
        v[1].CFrame = p18 * p17:ToObjectSpace(v[2]);
    end;
end;

local function slide(p19, p20) -- Line: 57
    if p19.Mother and p19.MotherBase then
        p19.Mother:PivotTo(p19.MotherBase + p19.MotherDir * p20);
    end;
end;

function v1.Start(p21) -- Line: 63
    -- upvalues: clip (copy), group (copy)
    local u22 = {
        Flare = 0,
        Lure = 0,
        Out = false,
        Lights = {}
    };
    p21.Lamp = u22;
    u22.Mother = p21:Actor("Lampmother");
    local v23 = u22.Mother and u22.Mother:GetPivot();
    u22.MotherBase = v23;

    if u22.MotherBase then
        local Position = p21.Scene.Origin.Position;
        local v24 = Vector3.new(Position.X, u22.MotherBase.Position.Y, Position.Z) - u22.MotherBase.Position;
        local v25 = p21:Target("Lamp");

        if v25 then
            local Position2 = v25:GetPivot().Position;
            v24 = Vector3.new(Position2.X, u22.MotherBase.Position.Y, Position2.Z) - u22.MotherBase.Position;
        end;

        u22.MotherDir = v24.Magnitude > 0 and v24.Unit or Vector3.new(0, 0, 0);
    end;

    local v26 = clip(u22.Mother, "rbxassetid://119594750085691", true, Enum.AnimationPriority.Idle);
    u22.Tracks = { v26 };

    if v26 then
        v26:Play(0);
    end;

    local v27 = p21:Target("Lamp");
    u22.LampParts = v27 and (p21:VisualParts(v27) or {}) or {};

    for _, v in u22.LampParts do
        if v.Name == "Flame" then
            u22.Flame = v;
        end;
    end;

    u22.LampGroup = group(u22.LampParts);
    local v28 = u22.Flame and u22.Flame.CFrame;

    if v28 then
        v27 = v28;
    elseif v27 then
        v27 = v27:GetPivot();
    end;

    u22.LampPivot = v27;
    local v29 = p21:Target("Snuffer");
    u22.SnufferParts = v29 and (p21:VisualParts(v29) or {}) or {};
    u22.SnufferGroup = group(u22.SnufferParts);

    if v29 then
        v29 = v29:FindFirstChild("Mouth");
    end;

    u22.Mouth = v29;
    local Moths = p21.Scene.Set:FindFirstChild("Moths");
    u22.Moths = Moths and (p21:VisualParts(Moths) or {}) or {};
    local Dressing = p21.Scene:FindFirstChild("Dressing");

    for _, v in Dressing and Dressing:GetDescendants() or {} do
        if v:IsA("PointLight") then
            table.insert(u22.Lights, {
                v,
                v.Brightness,
                #u22.Lights * 1.9,
                v.Parent.Name
            });
        end;
    end;

    local v30 = u22.Mother and u22.Mother:FindFirstChild("LureLight", true);
    u22.LureLight = v30;
    u22.LureBase = u22.LureLight and (u22.LureLight.Brightness or 0) or 0;
    p21:Loop("Flicker", function(p31) -- Line: 106
        -- upvalues: u22 (copy)
        for _, v in u22.Lights do
            if v[4] == "LampFlame" then
                local v32 = 0.86 + math.noise(p31 * 6.5, 0.3) * 0.22 + math.noise(p31 * 17, 1.7) * 0.08;
                v[1].Brightness = u22.Out and 0 or v[2] * (v32 + u22.Flare);
            else
                v[1].Brightness = v[2] * (0.93 + math.noise(p31 * 1.4 + v[3], 0.4) * 0.12);
            end;
        end;

        if u22.LureLight then
            u22.LureLight.Brightness = u22.LureBase * (math.sin(p31 * 1.1) * 0.25 + 0.8 + u22.Lure);
        end;
    end);
end;

function v1.Node(p33) -- Line: 121
    if p33.CamTo ~= p33.Home then
        p33:MoveCamera(p33.Home, 0.8);
    end;
end;

function v1.Stop(p34) -- Line: 127
    local Lamp = p34.Lamp;

    if Lamp and Lamp.Tracks then
        for _, v in Lamp.Tracks do
            v:Stop(0);
        end;
    end;
end;

function Beats.Take(p35) -- Line: 136
    -- upvalues: u2 (copy)
    local Lamp = p35.Lamp;
    p35:FocusOn("Lamp", 0.6);
    local Flame = Lamp.Flame;
    local Flare = u2.Flare;

    if Flare then
        p35:Sound(Flare[1], Flare[2], 0.9, Flame);
    end;

    if #Lamp.Moths > 0 then
        p35:Hop(Lamp.Moths, 0.05, 0, 0.3);
        local Flutter = u2.Flutter;

        if Flutter then
            p35:Sound(Flutter[1], Flutter[2], 0.8, nil);
        end;
    end;

    local Position = workspace.CurrentCamera.CFrame.Position;
    p35:Animate(0.6, function(p36) -- Line: 145
        -- upvalues: Lamp (copy), Position (copy)
        Lamp.Flare = 0.7 * p36;

        if Lamp.LampPivot then
            local v37 = Vector3.new(Position.X, Lamp.LampPivot.Position.Y, Position.Z) - Lamp.LampPivot.Position;
            local v38 = v37.Magnitude > 0 and v37.Unit or Vector3.new(0, 0, 0);
            local LampGroup = Lamp.LampGroup;
            local LampPivot = Lamp.LampPivot;
            local v39 = Lamp.LampPivot + Vector3.new(0, 0.35 * p36, 0) + v38 * 0.25 * p36;

            for _, v in LampGroup do
                v[1].CFrame = v39 * LampPivot:ToObjectSpace(v[2]);
            end;
        end;
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local v40 = Lamp.LureLight and Lamp.LureLight.Parent;
    local Draw = u2.Draw;

    if Draw then
        p35:Sound(Draw[1], Draw[2], 0.85, v40);
    end;

    local Hum = u2.Hum;

    if Hum then
        p35:Sound(Hum[1], Hum[2], 0.8, nil);
    end;

    p35:Animate(0.7, function(p41) -- Line: 155
        -- upvalues: Lamp (copy)
        Lamp.Lure = 1.6 * p41;
        local v42 = Lamp;
        local v43 = 1.1 * p41;

        if v42.Mother and v42.MotherBase then
            v42.Mother:PivotTo(v42.MotherBase + v42.MotherDir * v43);
        end;
    end, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
    local Lunge = u2.Lunge;

    if Lunge then
        p35:Sound(Lunge[1], Lunge[2], 0.9, nil);
    end;

    p35:Shake(0.12, 0.4);
    p35:Animate(0.5, function(p44) -- Line: 161
        -- upvalues: Lamp (copy)
        Lamp.Flare = 0.7 * (1 - p44) + 0.2 * p44;
    end);
end;

function Beats.Snuff(p45) -- Line: 166
    -- upvalues: u2 (copy)
    local Lamp = p45.Lamp;
    p45:FocusOn("Lamp", 0.5);
    local u46 = Lamp.Mouth and Lamp.Mouth.CFrame;
    local v47 = Lamp.LampPivot and Lamp.LampPivot.Position + Vector3.new(0, 0.55, 0);

    if u46 and (v47 and #Lamp.SnufferGroup > 0) then
        local CFrame_fromRotationBetweenVectors_ret = CFrame.fromRotationBetweenVectors(u46.LookVector, Vector3.new(0, 1, 0));
        local u48 = CFrame.new(v47) * CFrame_fromRotationBetweenVectors_ret * (u46 - u46.Position);
        local u49 = u48 + Vector3.new(0, 0.5, 0);
        p45:Animate(0.55, function(p50) -- Line: 176
            -- upvalues: Lamp (copy), u46 (copy), u49 (copy)
            local SnufferGroup = Lamp.SnufferGroup;
            local v51 = u46;
            local v52 = u46:Lerp(u49, p50);

            for _, v in SnufferGroup do
                v[1].CFrame = v52 * v51:ToObjectSpace(v[2]);
            end;
        end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
        p45:Animate(0.25, function(p53) -- Line: 179
            -- upvalues: Lamp (copy), u46 (copy), u49 (copy), u48 (copy)
            local SnufferGroup = Lamp.SnufferGroup;
            local v54 = u46;
            local v55 = u49:Lerp(u48, p53);

            for _, v in SnufferGroup do
                v[1].CFrame = v55 * v54:ToObjectSpace(v[2]);
            end;
        end, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    end;

    local Flame = Lamp.Flame;
    local Snuff = u2.Snuff;

    if Snuff then
        p45:Sound(Snuff[1], Snuff[2], 1, Flame);
    end;

    local Flame2 = Lamp.Flame;
    local Gutter = u2.Gutter;

    if Gutter then
        p45:Sound(Gutter[1], Gutter[2], 0.9, Flame2);
    end;

    Lamp.Out = true;

    if Lamp.Flame then
        Lamp.Flame.LocalTransparencyModifier = 1;
    end;

    task.wait(0.35);
    local v56 = Lamp.LureLight and Lamp.LureLight.Parent;
    local Draw = u2.Draw;

    if Draw then
        p45:Sound(Draw[1], Draw[2], 0.75, v56);
    end;

    local Hum = u2.Hum;

    if Hum then
        p45:Sound(Hum[1], Hum[2], 0.7, nil);
    end;

    p45:Animate(0.8, function(p57) -- Line: 192
        -- upvalues: Lamp (copy)
        Lamp.Lure = 2.4 * p57;
        local v58 = Lamp;
        local v59 = 0.9 * p57;

        if v58.Mother and v58.MotherBase then
            v58.Mother:PivotTo(v58.MotherBase + v58.MotherDir * v59);
        end;
    end, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    p45:Shake(0.1, 0.4);
    local Lunge = u2.Lunge;

    if Lunge then
        p45:Sound(Lunge[1], Lunge[2], 0.8, nil);
    end;
end;

function v1.Hover.Lamp(u60) -- Line: 200
    -- upvalues: u2 (copy)
    local Lamp = u60.Lamp;

    if not Lamp or (Lamp.Out or Lamp.Flaring) then
        return false;
    end;

    Lamp.Flaring = true;
    u60:Hop(Lamp.LampParts, 0.05, 0, 0.24);
    local Flame = Lamp.Flame;
    local Flare = u2.Flare;

    if Flare then
        u60:Sound(Flare[1], Flare[2], 1.25, Flame);
    end;

    u60:Spawn(function() -- Line: 208
        -- upvalues: u60 (copy), Lamp (copy)
        u60:Animate(0.35, function(p61) -- Line: 209
            -- upvalues: Lamp (ref)
            Lamp.Flare = math.sin(p61 * 3.141592653589793) * 0.6;
        end);
        Lamp.Flaring = nil;
    end);

    return true;
end;

function v1.Hover.Snuffer(p62) -- Line: 217
    -- upvalues: u2 (copy)
    local Lamp = p62.Lamp;

    if not Lamp or Lamp.Out then
        return false;
    end;

    p62:Hop(Lamp.SnufferParts, 0.05, 0, 0.22);
    local v63 = Lamp.SnufferParts[1];
    local Clink = u2.Clink;

    if Clink then
        p62:Sound(Clink[1], Clink[2], 1.6, v63);
    end;

    return true;
end;

return v1;