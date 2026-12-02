-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local u1 = { "rbxassetid://126978246543187", "rbxassetid://98731250318470" };
local u2 = {};
u2.__index = u2;

function u2.new() -- Line: 16
    -- upvalues: u2 (copy), CollectionService (copy)
    local u3 = setmetatable({}, u2);
    u3.Name = "ArcBoltHandler";
    u3.Running = {};
    CollectionService:GetInstanceAddedSignal("GWArcBolts"):Connect(function(p4) -- Line: 20
        -- upvalues: u3 (copy)
        u3:Track(p4);
    end);
    CollectionService:GetInstanceRemovedSignal("GWArcBolts"):Connect(function(p5) -- Line: 23
        -- upvalues: u3 (copy)
        u3.Running[p5] = nil;
    end);

    for _, v in CollectionService:GetTagged("GWArcBolts") do
        task.spawn(u3.Track, u3, v);
    end;

    return u3;
end;

local function worn(p6) -- Line: 32
    local v7 = p6:FindFirstAncestorWhichIsA("Model");

    if not (v7 and (p6:IsDescendantOf(workspace) and v7)) then
        v7 = nil;
    end;

    return v7;
end;

function u2.Currents(p8, p9, p10) -- Line: 38
    -- upvalues: u1 (copy)
    local Random_new_ret = Random.new();
    task.wait(Random_new_ret:NextNumber(1, 4));

    local function setOn(p11, p12) -- Line: 40
        for _, descendant in p11:GetDescendants() do
            if descendant:IsA("Beam") or descendant:IsA("ParticleEmitter") then
                descendant.Enabled = p12;
            end;
        end;
    end;

    while p10() do
        local v13 = p9:FindFirstAncestorWhichIsA("Model");

        if not (v13 and (p9:IsDescendantOf(workspace) and v13)) then
            v13 = nil;
        end;

        local Handle = p9:FindFirstChild("Handle");

        if v13 and Handle then
            local v14 = {};

            for _, child in Handle:GetChildren() do
                if child:IsA("Beam") then
                    table.insert(v14, child);
                end;
            end;

            local Scale = v13:GetScale();
            local v15 = os.clock() + Random_new_ret:NextNumber(1, 2);
            setOn(Handle, true);

            while p10() and os.clock() < v15 do
                for i, v in v14 do
                    local v16 = i == 1 and 1 or -1;
                    v.CurveSize0 = v16 * Random_new_ret:NextNumber(0.05, 0.35) * Scale;
                    v.CurveSize1 = -v16 * Random_new_ret:NextNumber(0.05, 0.35) * Scale;
                    v.Texture = u1[Random_new_ret:NextInteger(1, #u1)];
                    v.Width0 = Random_new_ret:NextNumber(0.14, 0.26) * Scale;
                    v.Width1 = Random_new_ret:NextNumber(0.14, 0.26) * Scale;
                    v.Transparency = NumberSequence.new(Random_new_ret:NextNumber() < 0.15 and 1 or 0);
                end;

                task.wait(Random_new_ret:NextNumber(0.04, 0.08));
            end;

            setOn(Handle, false);
        end;

        task.wait(Random_new_ret:NextNumber(2.5, 6));
    end;
end;

function u2.Sides(p17, u18, u19) -- Line: 77
    local Handle = u18:WaitForChild("Handle", 10);

    if not Handle then
        return;
    end;

    local v20 = {};

    for i = 1, 20 do
        table.clear(v20);
        local _ = i;

        for _, child in Handle:GetChildren() do
            if child:IsA("Attachment") and child:FindFirstChildWhichIsA("ParticleEmitter") then
                table.insert(v20, child);
            end;
        end;

        if #v20 >= 2 or not u19() then
            break;
        end;

        task.wait(0.25);
    end;

    for i, v in v20 do
        task.spawn(function() -- Line: 93
            -- upvalues: i (copy), u19 (copy), u18 (copy), v (copy)
            local Random_new_ret = Random.new();
            task.wait(i == 1 and Random_new_ret:NextNumber(0.5, 2) or Random_new_ret:NextNumber(3, 5));

            while u19() do
                local v21 = u18;
                local v22 = v21:FindFirstAncestorWhichIsA("Model");

                if not (v22 and (v21:IsDescendantOf(workspace) and v22)) then
                    v22 = nil;
                end;

                if v22 then
                    local v23 = Random_new_ret:NextNumber(1, 2);

                    for _, child in v:GetChildren() do
                        if child:IsA("ParticleEmitter") then
                            child.Enabled = true;
                        end;
                    end;

                    local Strike = v:FindFirstChild("Strike");

                    if Strike then
                        task.delay(Random_new_ret:NextNumber(0.1, v23 * 0.5), function() -- Line: 104
                            -- upvalues: Strike (copy)
                            if Strike.Parent then
                                Strike:Emit(1);
                            end;
                        end);
                    end;

                    task.wait(v23);

                    for _, child in v:GetChildren() do
                        if child:IsA("ParticleEmitter") then
                            child.Enabled = false;
                        end;
                    end;
                end;

                task.wait(Random_new_ret:NextNumber(2.5, 6));
            end;
        end);
    end;
end;

function u2.Track(u24, u25) -- Line: 119
    if u24.Running[u25] then
        return;
    end;

    local u26 = {};
    u24.Running[u25] = u26;

    local function alive() -- Line: 123
        -- upvalues: u24 (copy), u25 (copy), u26 (copy)
        local v27;

        if u24.Running[u25] == u26 then
            v27 = u25.Parent ~= nil;
        else
            v27 = false;
        end;

        return v27;
    end;

    if u25:GetAttribute("ArcMode") == "Sides" then
        task.spawn(u24.Sides, u24, u25, alive);

        return;
    end;

    task.spawn(u24.Currents, u24, u25, alive);
end;

return u2.new();