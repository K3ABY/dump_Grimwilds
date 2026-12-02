-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {}
};
local Beats = v1.Beats;
local u2 = {
    Creak = { "rbxassetid://130227939296126", 0.7 },
    Splash = { "rbxassetid://110385681577265", 1 },
    Thud = { "rbxassetid://119191624488054", 0.9 },
    Whoosh = { "rbxassetid://119400532848011", 0.9 },
    Rustle = { "rbxassetid://80777518447737", 1 },
    Draw = { "rbxassetid://72125438596885", 1.2 },
    Pouch = { "rbxassetid://85275364470167", 0.9 }
};
local Color3_fromRGB_ret = Color3.fromRGB(58, 46, 34);

local function play(p3, p4, p5, p6) -- Line: 19
    -- upvalues: u2 (copy)
    local v7 = u2[p4];

    if v7 then
        p3:Sound(v7[1], v7[2], p5, p6);
    end;
end;

local function clip(p8, p9, p10, p11) -- Line: 26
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

local function setFade(p14, p15) -- Line: 46
    for _, descendant in p14:GetDescendants() do
        if descendant:IsA("BasePart") or descendant:IsA("Decal") then
            descendant.LocalTransparencyModifier = p15;
        end;
    end;
end;

local function splash(u16, u17, u18) -- Line: 54
    -- upvalues: Color3_fromRGB_ret (copy)
    u16:Spawn(function() -- Line: 55
        -- upvalues: u18 (copy), Color3_fromRGB_ret (ref), u17 (copy), u16 (copy)
        local u19 = {};

        for i = 1, u18 or 10 do
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = Enum.Material.Mud;
            Part.Color = Color3_fromRGB_ret;
            Part.Shape = Enum.PartType.Ball;
            local v20 = 0.12 + math.random() * 0.16;
            Part.Size = Vector3.new(v20, v20, v20);
            Part.Position = u17;
            Part.Parent = u16.Scene;
            local v21 = math.random() * 3.141592653589793 * 2;
            local v22 = {
                Part = Part
            };
            local math_cos_ret = math.cos(v21);
            local math_sin_ret = math.sin(v21);
            v22.Dir = Vector3.new(math_cos_ret, 0, math_sin_ret) * (0.8 + math.random() * 1.4);
            v22.Up = 2 + math.random() * 2.5;
            u19[i] = v22;
            local _ = i;
        end;

        u16:Animate(0.6, function(p23) -- Line: 74
            -- upvalues: u19 (copy), u17 (ref)
            for _, v in u19 do
                v.Part.Position = u17 + v.Dir * p23 + Vector3.new(0, v.Up * p23 - 6 * p23 * p23, 0);
            end;
        end, Enum.EasingStyle.Linear);

        for _, v in u19 do
            v.Part:Destroy();
        end;
    end);
end;

local function turn(p24, u25, u26, u27, u28, p29) -- Line: 85
    if not (u25 and u26) then
        return;
    end;

    p24:Animate(p29 or 0.4, function(p30) -- Line: 87
        -- upvalues: u25 (copy), u26 (copy), u28 (copy), u27 (copy)
        u25:PivotTo(u26 * CFrame.new(0, 0, -(u28 or 0) * p30) * CFrame.Angles(0, math.rad(u27) * p30, 0));
    end);
end;

function v1.Start(p31) -- Line: 92
    -- upvalues: clip (copy)
    local u32 = {};
    p31.Peddler = u32;
    u32.Peddler = p31:Actor("Peddler");
    local v33 = u32.Peddler and u32.Peddler:GetPivot();
    u32.PeddlerBase = v33;
    u32.BladeA = p31:Actor("BladeA");
    u32.BladeB = p31:Actor("BladeB");
    local v34 = u32.BladeA and u32.BladeA:GetPivot();
    u32.BaseA = v34;
    local v35 = u32.BladeB and u32.BladeB:GetPivot();
    u32.BaseB = v35;
    u32.Tracks = {};

    for _, v in {
        { u32.Peddler, "rbxassetid://119676418504812", 0.7 },
        { u32.BladeA, "rbxassetid://119676418504812", 0.8 },
        { u32.BladeB, "rbxassetid://119676418504812", 0.9 }
    } do
        local v36 = clip(v[1], v[2], true, Enum.AnimationPriority.Idle);

        if v36 then
            v36:Play(0, 1, v[3]);
            table.insert(u32.Tracks, v36);
        end;
    end;

    u32.Cart = p31.Scene.Set:FindFirstChild("Cart");
    local v37 = u32.Cart and u32.Cart:GetPivot();
    u32.CartBase = v37;
    local v38 = p31:Target("Wheel");
    local v39 = v38 and (v38:FindFirstChild("Hit") and v38.Hit.Position) or u32.CartBase and u32.CartBase.Position;
    u32.WheelAt = v39;
    local v40 = p31:Target("Goods");

    if v40 then
        v40 = v40:FindFirstChild("GoodsSack");
    end;

    u32.Goods = v40;
    local v41 = u32.Goods and u32.Goods:GetPivot();
    u32.GoodsBase = v41;
    local LanternKey = p31.Scene.Dressing:FindFirstChild("LanternKey");

    if LanternKey then
        LanternKey = LanternKey:FindFirstChildWhichIsA("Light");
    end;

    u32.Lantern = LanternKey;
    u32.LanternBase = u32.Lantern and (u32.Lantern.Brightness or 1) or 1;
    p31:Loop("Peddler", function(p42) -- Line: 119
        -- upvalues: u32 (copy)
        if u32.Lantern then
            u32.Lantern.Brightness = u32.LanternBase * (0.85 + math.noise(p42 * 7, 0.4) * 0.3);
        end;
    end);
end;

function v1.Node(p43) -- Line: 126
    if p43.CamTo ~= p43.Home then
        p43:MoveCamera(p43.Home, 0.8);
    end;
end;

function v1.Stop(p44) -- Line: 132
    local Peddler = p44.Peddler;

    for _, v in Peddler and Peddler.Tracks or {} do
        v:Stop(0);
    end;
end;

function Beats.Push(u45) -- Line: 139
    -- upvalues: u2 (copy), Color3_fromRGB_ret (copy)
    local Peddler = u45.Peddler;
    u45:FocusOn("Wheel", 0.6);

    if not (Peddler.Cart and Peddler.CartBase) then
        return;
    end;

    local Creak = u2.Creak;

    if Creak then
        u45:Sound(Creak[1], Creak[2], 0.8, nil);
    end;

    u45:Animate(0.7, function(p46) -- Line: 144
        -- upvalues: Peddler (copy)
        local v47 = math.sin(p46 * 3.141592653589793 * 4) * 0.035 * (1 - p46);
        Peddler.Cart:PivotTo(Peddler.CartBase * CFrame.Angles(v47, 0, v47 * 0.5));
    end);
    local u48 = CFrame.new(Peddler.CartBase.Position + Vector3.new(0, 0.32, 0)) * CFrame.fromOrientation(0, select(2, Peddler.CartBase:ToOrientation()), 0);
    local Splash = u2.Splash;

    if Splash then
        u45:Sound(Splash[1], Splash[2], 0.8, nil);
    end;

    local u49 = Peddler.WheelAt - Vector3.new(0, 1.1, 0);
    local u50 = 14;
    u45:Spawn(function() -- Line: 55
        -- upvalues: u50 (copy), Color3_fromRGB_ret (ref), u49 (copy), u45 (copy)
        local u51 = {};

        for i = 1, u50 or 10 do
            local Part = Instance.new("Part");
            Part.Anchored = true;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Material = Enum.Material.Mud;
            Part.Color = Color3_fromRGB_ret;
            Part.Shape = Enum.PartType.Ball;
            local v52 = 0.12 + math.random() * 0.16;
            Part.Size = Vector3.new(v52, v52, v52);
            Part.Position = u49;
            Part.Parent = u45.Scene;
            local v53 = math.random() * 3.141592653589793 * 2;
            local v54 = {
                Part = Part
            };
            local math_cos_ret = math.cos(v53);
            local math_sin_ret = math.sin(v53);
            v54.Dir = Vector3.new(math_cos_ret, 0, math_sin_ret) * (0.8 + math.random() * 1.4);
            v54.Up = 2 + math.random() * 2.5;
            u51[i] = v54;
            local _ = i;
        end;

        u45:Animate(0.6, function(p55) -- Line: 74
            -- upvalues: u51 (copy), u49 (ref)
            for _, v in u51 do
                v.Part.Position = u49 + v.Dir * p55 + Vector3.new(0, v.Up * p55 - 6 * p55 * p55, 0);
            end;
        end, Enum.EasingStyle.Linear);

        for _, v in u51 do
            v.Part:Destroy();
        end;
    end);
    u45:Animate(0.35, function(p56) -- Line: 151
        -- upvalues: Peddler (copy), u48 (copy)
        local Cart = Peddler.Cart;
        local v57 = Peddler.CartBase:Lerp(u48, p56);
        local v58 = math.sin(p56 * 3.141592653589793) * 0.25;
        Cart:PivotTo(v57 + Vector3.new(0, v58, 0));
    end, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
    u45:Shake(0.15, 0.25);
    task.wait(0.2);
    u45:FocusOn("Peddler", 0.5);

    if Peddler.Peddler and Peddler.PeddlerBase then
        u45:Animate(0.4, function(p59) -- Line: 158
            -- upvalues: Peddler (copy)
            local Peddler2 = Peddler.Peddler;
            local PeddlerBase = Peddler.PeddlerBase;
            local v60 = math.sin(p59 * 3.141592653589793) * 0.5;
            Peddler2:PivotTo(PeddlerBase + Vector3.new(0, v60, 0));
        end);
    end;
end;

function Beats.Bandits(p61) -- Line: 164
    -- upvalues: u2 (copy), turn (copy)
    local Peddler = p61.Peddler;
    local Rustle = u2.Rustle;

    if Rustle then
        p61:Sound(Rustle[1], Rustle[2], 0.8, nil);
    end;

    p61:MoveCamera(p61.Home, 0.35);
    local Draw = u2.Draw;

    if Draw then
        p61:Sound(Draw[1], Draw[2], 1, nil);
    end;

    p61:Spawn(turn, p61, Peddler.BladeA, Peddler.BaseA, 70, 0.6, 0.45);
    local BladeB = Peddler.BladeB;
    local BaseB = Peddler.BaseB;

    if BladeB and BaseB then
        local u62 = 0.6;
        local u63 = 55;
        p61:Animate(0.45, function(p64) -- Line: 87
            -- upvalues: BladeB (copy), BaseB (copy), u62 (copy), u63 (copy)
            BladeB:PivotTo(BaseB * CFrame.new(0, 0, -(u62 or 0) * p64) * CFrame.Angles(0, math.rad(u63) * p64, 0));
        end);
    end;

    p61:Shake(0.2, 0.3);
    local Thud = u2.Thud;

    if Thud then
        p61:Sound(Thud[1], Thud[2], 0.9, nil);
    end;
end;

function Beats.Rob(u65) -- Line: 175
    -- upvalues: u2 (copy), setFade (copy), turn (copy)
    local Peddler = u65.Peddler;
    u65:FocusOn("Goods", 0.5);
    local Pouch = u2.Pouch;

    if Pouch then
        u65:Sound(Pouch[1], Pouch[2], 0.9, nil);
    end;

    if Peddler.Peddler and Peddler.PeddlerBase then
        local u66 = Peddler.PeddlerBase * CFrame.new(1.6, 0, 2.8);
        u65:Spawn(function() -- Line: 181
            -- upvalues: u65 (copy), Peddler (copy), u66 (copy), setFade (ref)
            u65:Animate(0.6, function(p67) -- Line: 182
                -- upvalues: Peddler (ref), u66 (ref), setFade (ref)
                Peddler.Peddler:PivotTo(Peddler.PeddlerBase:Lerp(u66, p67));
                setFade(Peddler.Peddler, (math.clamp((p67 - 0.5) / 0.5, 0, 1)));
            end);
        end);
    end;

    task.wait(0.35);
    u65:MoveCamera(u65.Home, 0.4);
    local Draw = u2.Draw;

    if Draw then
        u65:Sound(Draw[1], Draw[2], 1.1, nil);
    end;

    u65:Spawn(turn, u65, Peddler.BladeA, Peddler.BaseA, 25, 0.5, 0.35);
    local BladeB = Peddler.BladeB;
    local BaseB = Peddler.BaseB;

    if BladeB then
        if not BaseB then
            return;
        end;

        local u68 = 0.5;
        local u69 = 30;
        u65:Animate(0.35, function(p70) -- Line: 87
            -- upvalues: BladeB (copy), BaseB (copy), u68 (copy), u69 (copy)
            BladeB:PivotTo(BaseB * CFrame.new(0, 0, -(u68 or 0) * p70) * CFrame.Angles(0, math.rad(u69) * p70, 0));
        end);
    end;
end;

function Beats.Ambush(u71) -- Line: 195
    -- upvalues: u2 (copy), setFade (copy)
    local Peddler = u71.Peddler;
    local Whoosh = u2.Whoosh;

    if Whoosh then
        u71:Sound(Whoosh[1], Whoosh[2], 1.1, nil);
    end;

    u71:MoveCamera(u71.Home, 0.3);

    for _, v in { Peddler.BladeA, Peddler.BladeB } do
        if v then
            local Pivot = v:GetPivot();
            local u72 = (u71.Home.Position - Pivot.Position) * Vector3.new(1, 0, 1);
            u71:Spawn(function() -- Line: 203
                -- upvalues: u71 (copy), v (copy), Pivot (copy), u72 (copy), setFade (ref)
                u71:Animate(0.75, function(p73) -- Line: 204
                    -- upvalues: v (ref), Pivot (ref), u72 (ref), setFade (ref)
                    local v74 = Pivot + u72.Unit * 6 * p73;
                    local v75 = math.sin(p73 * 3.141592653589793) * 0.9;
                    v:PivotTo(v74 + Vector3.new(0, v75, 0));
                    setFade(v, (math.clamp((p73 - 0.65) / 0.35, 0, 1)));
                end, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
            end);
        end;
    end;

    task.wait(0.75);
    local Thud = u2.Thud;

    if Thud then
        u71:Sound(Thud[1], Thud[2], 0.8, nil);
    end;

    u71:Shake(0.3, 0.5);
end;

local u76 = {};

local function once(u77, u78) -- Line: 219
    -- upvalues: u76 (copy)
    if u76[u77] then
        return true;
    end;

    u76[u77] = true;
    task.spawn(function() -- Line: 222
        -- upvalues: u78 (copy), u76 (ref), u77 (copy)
        pcall(u78);
        u76[u77] = nil;
    end);

    return true;
end;

local function glance(u79, u80, u81) -- Line: 229
    -- upvalues: u76 (copy)
    if not u80 then
        return;
    end;

    local function u83() -- Line: 231
        -- upvalues: u80 (copy), u79 (copy), u81 (copy)
        local Pivot = u80:GetPivot();
        u79:Animate(0.45, function(p82) -- Line: 233
            -- upvalues: u80 (ref), Pivot (copy), u81 (ref)
            u80:PivotTo(Pivot * CFrame.Angles(0, math.rad(u81) * math.sin(p82 * 3.141592653589793), 0));
        end);
        u80:PivotTo(Pivot);
    end;

    if u76[u80] then
        return;
    end;

    u76[u80] = true;
    task.spawn(function() -- Line: 222
        -- upvalues: u83 (copy), u76 (ref), u80 (copy)
        pcall(u83);
        u76[u80] = nil;
    end);
end;

v1.Hover = {
    Wheel = function(u84) -- Line: 242, Name: Wheel
        -- upvalues: u2 (copy), u76 (copy)
        local Peddler = u84.Peddler;

        if Peddler and Peddler.Cart then
            local Creak = u2.Creak;

            if Creak then
                u84:Sound(Creak[1], Creak[2], 1.15, nil);
            end;

            local Cart = Peddler.Cart;

            local function u87() -- Line: 246
                -- upvalues: Peddler (copy), u84 (copy)
                local Pivot = Peddler.Cart:GetPivot();
                u84:Animate(0.45, function(p85) -- Line: 248
                    -- upvalues: Peddler (ref), Pivot (copy)
                    local v86 = math.sin(p85 * 3.141592653589793 * 3) * 0.02 * (1 - p85);
                    Peddler.Cart:PivotTo(Pivot * CFrame.Angles(v86, 0, v86 * 0.5));
                end);
                Peddler.Cart:PivotTo(Pivot);
            end;

            if u76[Cart] then
                return true;
            end;

            u76[Cart] = true;
            task.spawn(function() -- Line: 222
                -- upvalues: u87 (copy), u76 (ref), Cart (copy)
                pcall(u87);
                u76[Cart] = nil;
            end);

            return true;
        end;
    end,

    Goods = function(u88) -- Line: 256, Name: Goods
        -- upvalues: u2 (copy), u76 (copy)
        local Peddler = u88.Peddler;

        if Peddler and Peddler.Goods then
            local Pouch = u2.Pouch;

            if Pouch then
                u88:Sound(Pouch[1], Pouch[2], 1.15, nil);
            end;

            local Goods = Peddler.Goods;

            local function u90() -- Line: 260
                -- upvalues: Peddler (copy), u88 (copy)
                local Pivot = Peddler.Goods:GetPivot();
                u88:Animate(0.4, function(p89) -- Line: 262
                    -- upvalues: Peddler (ref), Pivot (copy)
                    Peddler.Goods:PivotTo(Pivot * CFrame.Angles(0, 0, math.sin(p89 * 3.141592653589793 * 2) * 0.05 * (1 - p89)));
                end);
                Peddler.Goods:PivotTo(Pivot);
            end;

            if u76[Goods] then
                return true;
            end;

            u76[Goods] = true;
            task.spawn(function() -- Line: 222
                -- upvalues: u90 (copy), u76 (ref), Goods (copy)
                pcall(u90);
                u76[Goods] = nil;
            end);

            return true;
        end;
    end,

    Blades = function(u91) -- Line: 269, Name: Blades
        -- upvalues: u2 (copy), u76 (copy)
        local Peddler = u91.Peddler;

        if Peddler then
            local Rustle = u2.Rustle;

            if Rustle then
                u91:Sound(Rustle[1], Rustle[2], 1.1, nil);
            end;

            local BladeA = Peddler.BladeA;

            if BladeA then
                local u92 = 14;

                local function u94() -- Line: 231
                    -- upvalues: BladeA (copy), u91 (copy), u92 (copy)
                    local Pivot = BladeA:GetPivot();
                    u91:Animate(0.45, function(p93) -- Line: 233
                        -- upvalues: BladeA (ref), Pivot (copy), u92 (ref)
                        BladeA:PivotTo(Pivot * CFrame.Angles(0, math.rad(u92) * math.sin(p93 * 3.141592653589793), 0));
                    end);
                    BladeA:PivotTo(Pivot);
                end;

                if not u76[BladeA] then
                    u76[BladeA] = true;
                    task.spawn(function() -- Line: 222
                        -- upvalues: u94 (copy), u76 (ref), BladeA (copy)
                        pcall(u94);
                        u76[BladeA] = nil;
                    end);
                end;
            end;

            local BladeB = Peddler.BladeB;

            if BladeB then
                local u95 = 18;

                local function u97() -- Line: 231
                    -- upvalues: BladeB (copy), u91 (copy), u95 (copy)
                    local Pivot = BladeB:GetPivot();
                    u91:Animate(0.45, function(p96) -- Line: 233
                        -- upvalues: BladeB (ref), Pivot (copy), u95 (ref)
                        BladeB:PivotTo(Pivot * CFrame.Angles(0, math.rad(u95) * math.sin(p96 * 3.141592653589793), 0));
                    end);
                    BladeB:PivotTo(Pivot);
                end;

                if not u76[BladeB] then
                    u76[BladeB] = true;
                    task.spawn(function() -- Line: 222
                        -- upvalues: u97 (copy), u76 (ref), BladeB (copy)
                        pcall(u97);
                        u76[BladeB] = nil;
                    end);
                end;
            end;

            return true;
        end;
    end
};

return v1;