-- Decompiled with Potassium's decompiler.

local CollectionService = game:GetService("CollectionService");
local u1 = {};
u1.__index = u1;

function u1.new() -- Line: 8
    -- upvalues: u1 (copy), CollectionService (copy)
    local u2 = setmetatable({}, u1);
    u2.Name = "RaceRigHandler";
    u2.Connects = {};
    u2.Rigs = {};
    u2.Pending = {};
    u2.Connects.Added = CollectionService:GetInstanceAddedSignal("GWRaceRig"):Connect(function(p3) -- Line: 16
        -- upvalues: u2 (copy)
        u2:Track(p3);
    end);
    u2.Connects.Removed = CollectionService:GetInstanceRemovedSignal("GWRaceRig"):Connect(function(p4) -- Line: 19
        -- upvalues: u2 (copy)
        u2:Untrack(p4);
    end);

    for _, v in CollectionService:GetTagged("GWRaceRig") do
        task.spawn(u2.Track, u2, v);
    end;

    return u2;
end;

function u1.Track(u5, u6) -- Line: 29
    if u5.Rigs[u6] then
        return;
    end;

    if not u6:IsDescendantOf(workspace) then
        if not u5.Pending[u6] and u6:IsDescendantOf(game) then
            u5.Pending[u6] = u6.AncestryChanged:Connect(function() -- Line: 33
                -- upvalues: u6 (copy), u5 (copy)
                if u6:IsDescendantOf(workspace) or not u6:IsDescendantOf(game) then
                    u5.Pending[u6]:Disconnect();
                    u5.Pending[u6] = nil;
                    u5:Track(u6);
                end;
            end);
        end;

        return;
    end;

    local AnimationController = u6:WaitForChild("AnimationController", 5);

    if AnimationController then
        AnimationController = AnimationController:WaitForChild("Animator", 5);
    end;

    local Animations = u6:WaitForChild("Animations", 5);

    if not (AnimationController and (Animations and (not u5.Rigs[u6] and u6:IsDescendantOf(workspace)))) then
        return;
    end;

    local v7 = {
        Tracks = {},
        Loops = {},
        Connects = {}
    };
    u5.Rigs[u6] = v7;

    for _, child in Animations:GetChildren() do
        if child:IsA("Animation") then
            local success, result = pcall(AnimationController.LoadAnimation, AnimationController, child);

            if success then
                local v8 = child:GetAttribute("Looped") == true;
                result.Looped = v8;
                v7.Tracks[child.Name] = result;
                v7.Loops[child.Name] = v8;
            end;
        end;
    end;

    v7.Connects.Ancestry = u6.AncestryChanged:Connect(function() -- Line: 60
        -- upvalues: u6 (copy), u5 (copy)
        if not u6:IsDescendantOf(workspace) then
            u5:Untrack(u6);
            u5:Track(u6);
        end;
    end);
    u5:Play(u6, u6:GetAttribute("RestClip") or "Idle");

    if u6:GetAttribute("IdleHonk") then
        task.spawn(u5.HonkLoop, u5, u6, v7);
    end;
end;

function u1.HonkLoop(p9, u10, p11) -- Line: 72
    while p9.Rigs[u10] == p11 do
        task.wait((75 + math.random() * 105) * (u10:GetAttribute("HonkScale") or 1));

        if p9.Rigs[u10] ~= p11 then
            return;
        end;

        local v12 = u10.PrimaryPart or u10:FindFirstChild("Handle");
        local u13;

        if v12 then
            u13 = v12:FindFirstChild("Honk");
        else
            u13 = v12;
        end;

        local LocalPlayer = game:GetService("Players").LocalPlayer;
        local v14;

        if LocalPlayer == nil then
            v14 = false;
        else
            v14 = LocalPlayer:GetAttribute("SettingFlock") == "On";
        end;

        if u13 and (not v14 and v12.LocalTransparencyModifier < 1) then
            local u15 = false;

            local function honk() -- Line: 82
                -- upvalues: u15 (ref), u10 (copy), u13 (copy)
                if u15 then
                    return;
                end;

                u15 = true;
                local Attribute = u10:GetAttribute("HonkLoud");

                if type(Attribute) == "number" and Attribute > 1 then
                    local v16 = u13:GetAttribute("BaseVolume") or u13.Volume;
                    u13:SetAttribute("BaseVolume", v16);
                    local v17 = v16 * (1 + math.random() * (Attribute - 1));
                    u13.Volume = math.min(10, v17);
                end;

                u13:Play();
            end;

            local v18 = p9:Play(u10, "Caw", 0.15);

            if v18 then
                local u19 = v18:GetMarkerReachedSignal("Caw"):Connect(honk);
                task.delay(0.4, function() -- Line: 96
                    -- upvalues: u19 (copy), honk (copy)
                    u19:Disconnect();
                    honk();
                end);
            else
                honk();
            end;
        end;
    end;
end;

function u1.Untrack(p20, p21) -- Line: 107
    if p20.Pending[p21] then
        p20.Pending[p21]:Disconnect();
        p20.Pending[p21] = nil;
    end;

    local v22 = p20.Rigs[p21];

    if not v22 then
        return;
    end;

    p20.Rigs[p21] = nil;

    for _, v in v22.Connects do
        v:Disconnect();
    end;

    for _, v in v22.Tracks do
        v:Stop(0);
        v:Destroy();
    end;
end;

function u1.RigOf(p23, p24) -- Line: 124
    -- upvalues: CollectionService (copy)
    if not p24 then
        return nil;
    end;

    for _, child in p24:GetChildren() do
        if CollectionService:HasTag(child, "GWRaceRig") then
            return child;
        end;
    end;

    return nil;
end;

function u1.Play(p25, p26, p27, p28) -- Line: 134
    local v29 = p25.Rigs[p26];
    local v30;

    if v29 then
        v30 = v29.Tracks[p27];
    else
        v30 = v29;
    end;

    if not v30 then
        return nil;
    end;

    local v31 = p28 or 0.25;

    if v29.Loops[p27] then
        p26:SetAttribute("RestClip", p27);

        for i, v in v29.Tracks do
            if i ~= p27 and (v29.Loops[i] and v.IsPlaying) then
                v:Stop(v31);
            end;
        end;

        if v30.IsPlaying then
            return v30;
        end;
    end;

    v30:Play(v31);

    return v30;
end;

return u1.new();