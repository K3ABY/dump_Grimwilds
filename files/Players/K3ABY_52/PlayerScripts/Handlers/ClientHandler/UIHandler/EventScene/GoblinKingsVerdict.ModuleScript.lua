-- Decompiled with Potassium's decompiler.

local v1 = {
    Beats = {}
};
local Beats = v1.Beats;
local u2 = {
    Pouch = { "rbxassetid://85275364470167", 0.9 },
    Thud = { "rbxassetid://119191624488054", 0.9 },
    Whoosh = { "rbxassetid://119400532848011", 0.9 },
    Rustle = { "rbxassetid://80777518447737", 1 }
};

local function play(p3, p4, p5) -- Line: 13
    -- upvalues: u2 (copy)
    local v6 = u2[p4];

    if v6 then
        p3:Sound(v6[1], v6[2], p5);
    end;
end;

function v1.Start(p7) -- Line: 18
    local u8 = {};
    p7.Verdict = u8;
    u8.King = p7:Actor("King");
    local v9 = u8.King and u8.King:GetPivot();
    u8.KingBase = v9;
    local v10 = u8.King and u8.King:FindFirstChildOfClass("Humanoid");

    if v10 then
        v10 = v10:FindFirstChildOfClass("Animator") or Instance.new("Animator", v10);
    end;

    if v10 then
        local Animation = Instance.new("Animation");
        Animation.AnimationId = "rbxassetid://117403306246947";
        u8.Cower = v10:LoadAnimation(Animation);
        u8.Cower.Looped = true;
        u8.Cower:Play(0, 1, 0.8);
    end;

    u8.Banner = p7.Scene.Set:FindFirstChild("Banner");
    local v11 = u8.Banner and u8.Banner:GetPivot();
    u8.BannerBase = v11;
    u8.Crown = {};

    for _, v in u8.King and (u8.King:GetChildren() or {}) or {} do
        if v:IsA("BasePart") and v.Name:match("^Head_") then
            table.insert(u8.Crown, v);
        end;
    end;

    p7:Loop("Verdict", function(p12) -- Line: 35
        -- upvalues: u8 (copy)
        if u8.King and (u8.KingBase and not u8.Done) then
            u8.King:PivotTo(u8.KingBase * CFrame.new(math.sin(p12 * 22) * 0.03, 0, 0));
        end;
    end);
end;

function v1.Node(p13) -- Line: 42
    if p13.CamTo ~= p13.Home then
        p13:MoveCamera(p13.Home, 0.8);
    end;
end;

function v1.Stop(p14) -- Line: 46
    local Verdict = p14.Verdict;

    if Verdict and Verdict.Cower then
        Verdict.Cower:Stop(0);
    end;
end;

function Beats.Spare(p15) -- Line: 52
    -- upvalues: u2 (copy)
    local Verdict = p15.Verdict;
    Verdict.Done = true;
    p15:FocusOn("Banner", 0.5);
    local Pouch = u2.Pouch;

    if Pouch then
        p15:Sound(Pouch[1], Pouch[2], 1.1);
    end;

    if Verdict.Banner and Verdict.BannerBase then
        p15:Animate(0.6, function(p16) -- Line: 58
            -- upvalues: Verdict (copy)
            local Banner = Verdict.Banner;
            local v17 = Verdict.BannerBase * CFrame.Angles(-0.24434609527920614 * p16, 0, 0);
            local v18 = math.sin(p16 * 3.141592653589793) * 0.3;
            Banner:PivotTo(v17 + Vector3.new(0, v18, -0.6 * p16));
        end, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
    end;
end;

function Beats.Finish(u19) -- Line: 65
    -- upvalues: u2 (copy)
    local Verdict = u19.Verdict;
    Verdict.Done = true;
    u19:FocusOn("King", 0.35);
    local Whoosh = u2.Whoosh;

    if Whoosh then
        u19:Sound(Whoosh[1], Whoosh[2], 1);
    end;

    task.wait(0.25);
    local Thud = u2.Thud;

    if Thud then
        u19:Sound(Thud[1], Thud[2], 0.8);
    end;

    u19:Shake(0.35, 0.4);

    for _, v in Verdict.Crown do
        local _ = v.CFrame;
        u19:Spawn(function() -- Line: 75
            -- upvalues: u19 (copy), v (copy)
            u19:Animate(0.6, function(p20) -- Line: 76
                -- upvalues: v (ref)
                v.LocalTransparencyModifier = p20;
            end);
        end);
    end;

    if Verdict.King and Verdict.KingBase then
        u19:Animate(0.5, function(p21) -- Line: 82
            -- upvalues: Verdict (copy)
            Verdict.King:PivotTo(Verdict.KingBase * CFrame.Angles(-1.3962634015954636 * p21, 0, 0) + Vector3.new(0, -1.2 * p21, 0));
        end, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
    end;
end;

function Beats.Horn(p22) -- Line: 89
    -- upvalues: u2 (copy)
    p22:FocusOn("Doors", 0.4);
    local Thud = u2.Thud;

    if Thud then
        p22:Sound(Thud[1], Thud[2], 0.6);
    end;

    p22:Shake(0.3, 0.5);
end;

return v1;