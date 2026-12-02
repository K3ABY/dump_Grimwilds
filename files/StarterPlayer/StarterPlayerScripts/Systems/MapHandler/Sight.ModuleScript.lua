-- Decompiled with Potassium's decompiler.

local v1 = {};
local u2 = { "FogStart", "FogEnd", "FogColor" };

function v1.Start() -- Line: 11
    -- upvalues: u2 (copy)
    local Players = game:GetService("Players");
    local RunService = game:GetService("RunService");
    local Lighting = game:GetService("Lighting");
    local LocalPlayer = Players.LocalPlayer;
    local u3 = {};
    local u4 = {};

    for _, v in u2 do
        u3[v] = Lighting[v];
        Lighting:GetPropertyChangedSignal(v):Connect(function() -- Line: 21
            -- upvalues: Lighting (copy), v (copy), u4 (copy), u3 (copy)
            local v5 = Lighting[v];

            if v5 ~= u4[v] then
                u3[v] = v5;
            end;
        end);
    end;

    local Folder = Instance.new("Folder");
    Folder.Name = "SightHeldAtmosphere";
    Folder.Parent = game:GetService("ReplicatedStorage");
    local u6 = false;
    local u7 = false;
    local u8 = {};
    local u9 = nil;

    local function hold(p10) -- Line: 38
        -- upvalues: u7 (ref), Lighting (copy), u8 (copy), Folder (copy)
        if u7 and (p10:IsA("Atmosphere") and p10.Parent == Lighting) then
            u8[p10] = true;
            p10.Parent = Folder;
        end;
    end;

    local function release() -- Line: 45
        -- upvalues: u8 (copy), Folder (copy), Lighting (copy)
        for i in u8 do
            if i.Parent == Folder then
                i.Parent = Lighting;
            end;

            u8[i] = nil;
        end;
    end;

    Lighting.ChildAdded:Connect(function(p11) -- Line: 54
        -- upvalues: hold (copy)
        task.defer(hold, p11);
    end);

    local function write(p12, p13) -- Line: 58
        -- upvalues: u4 (copy), Lighting (copy)
        u4[p12] = p13;
        Lighting[p12] = p13;
    end;

    local u14 = {};
    local u15 = {};
    local u16 = (-1 / 0);

    local function scan() -- Line: 67
        -- upvalues: u14 (copy), RunService (copy), u15 (copy)
        table.clear(u14);

        for _, v in { workspace:FindFirstChild("Map"), workspace } do
            if v and (v ~= workspace or RunService:IsStudio()) then
                for _, child in v:GetChildren() do
                    if child:IsA("Model") and type(child:GetAttribute("SightLimit")) == "number" then
                        table.insert(u14, child);
                    end;
                end;
            end;
        end;

        for i, v in u15 do
            if not i.Parent then
                v.Connection:Disconnect();
                u15[i] = nil;
            end;
        end;
    end;

    local u17 = {};
    local u18 = {};
    local u19 = 0;
    local u20 = -1;
    local u21 = 0;

    local function scaled(p22, p23) -- Line: 93
        local v24 = {};

        for _, v in p22.Keypoints do
            table.insert(v24, NumberSequenceKeypoint.new(v.Time, 1 - (1 - v.Value) * p23));
        end;

        return NumberSequence.new(v24);
    end;

    local function shade(p25) -- Line: 101
        -- upvalues: scaled (copy), u17 (copy), u19 (ref)
        p25.Transparency = scaled(u17[p25], u19);
    end;

    local function wake(u26, p27) -- Line: 105
        -- upvalues: u18 (copy), u17 (copy), scaled (copy), u19 (ref)
        if u26:IsA("ParticleEmitter") and u26:GetAttribute("ClientMist") then
            u18[p27] = true;

            if not u17[u26] then
                u17[u26] = u26.Transparency;
                u26.Destroying:Connect(function() -- Line: 110
                    -- upvalues: u17 (ref), u26 (copy)
                    u17[u26] = nil;
                end);
            end;

            u26.Transparency = scaled(u17[u26], u19);
            u26.Enabled = true;
        end;
    end;

    local u28 = false;

    local function tickMist(p29, p30) -- Line: 120
        -- upvalues: u28 (ref), u17 (copy), u19 (ref), u21 (ref), u20 (ref), scaled (copy)
        if p30 and (not u28 or p29 > 0.4) then
            for i in u17 do
                if i.Parent then
                    i:Clear();
                end;
            end;
        end;

        u28 = p30;

        if p30 then
            local v31 = u19 + math.min(p29, 0.1) / 8;
            u19 = math.min(1, v31);
        else
            u19 = 0;
        end;

        u21 = u21 + p29;

        if u19 ~= u20 and (u21 >= 0.2 or (u19 == 0 or u19 == 1)) then
            u21 = 0;
            u20 = u19;

            for i in u17 do
                if i.Parent then
                    i.Transparency = scaled(u17[i], u19);
                end;
            end;
        end;
    end;

    local function wakeMap(u32) -- Line: 146
        -- upvalues: wake (copy)
        u32.DescendantAdded:Connect(function(p33) -- Line: 147
            -- upvalues: wake (ref), u32 (copy)
            wake(p33, u32);
        end);

        for _, descendant in u32:GetDescendants() do
            wake(descendant, u32);
        end;
    end;

    local function watch(p34, u35) -- Line: 155
        -- upvalues: u16 (ref), wakeMap (copy)
        p34.ChildAdded:Connect(function(p36) -- Line: 156
            -- upvalues: u16 (ref), u35 (copy), wakeMap (ref)
            u16 = (-1 / 0);

            if u35 then
                wakeMap(p36);
            end;
        end);

        if u35 then
            for _, child in p34:GetChildren() do
                wakeMap(child);
            end;
        end;
    end;

    local u37 = false;
    workspace.ChildAdded:Connect(function(p38) -- Line: 156
        -- upvalues: u16 (ref), u37 (copy), wakeMap (copy)
        u16 = (-1 / 0);

        if u37 then
            wakeMap(p38);
        end;
    end);
    local Map = workspace:FindFirstChild("Map");

    if Map then
        watch(Map, true);
    end;

    workspace.ChildAdded:Connect(function(p39) -- Line: 173
        -- upvalues: watch (copy)
        if p39.Name == "Map" then
            watch(p39, true);
        end;
    end);

    local function contains(p40, p41, p42) -- Line: 179
        -- upvalues: u15 (copy)
        local u43 = u15[p40];

        if not u43 then
            u43 = {
                Dirty = true,
                Checked = (-1 / 0),
                Searched = (-1 / 0)
            };
            u43.Connection = p40.DescendantAdded:Connect(function() -- Line: 183
                -- upvalues: u43 (ref)
                u43.Dirty = true;
            end);
            u15[p40] = u43;
        end;

        local os_clock_ret = os.clock();
        local Anchor = u43.Anchor;

        if not (Anchor and (Anchor.Parent and Anchor:IsDescendantOf(p40))) and os_clock_ret - u43.Searched > 0.5 then
            u43.Searched = os_clock_ret;
            Anchor = p40.PrimaryPart or p40:FindFirstChildWhichIsA("BasePart", true);
            u43.Anchor = Anchor;
            u43.Dirty = true;
        end;

        local Mark = u43.Mark;

        if Anchor and Anchor.Parent then
            Mark = Anchor.CFrame;
        end;

        if u43.Mark ~= Mark or u43.Dirty and os_clock_ret - u43.Checked > 0.5 then
            local BoundingBox, v44 = p40:GetBoundingBox();
            u43.Mark = Mark;
            u43.CFrame = BoundingBox;
            u43.Half = v44 / 2;
            u43.Dirty = false;
            u43.Checked = os_clock_ret;
        end;

        local v45 = u43.CFrame:PointToObjectSpace(p41);
        local v46;

        if math.abs(v45.X) <= u43.Half.X + p42 and math.abs(v45.Y) <= u43.Half.Y + p42 then
            v46 = math.abs(v45.Z) <= u43.Half.Z + p42;
        else
            v46 = false;
        end;

        return v46;
    end;

    local function viewPoint() -- Line: 212
        -- upvalues: LocalPlayer (copy)
        local Character = LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("HumanoidRootPart") or Character:FindFirstChild("Torso");
        end;

        return Character and Character.Position or workspace.CurrentCamera.CFrame.Position;
    end;

    RunService.RenderStepped:Connect(function(p47) -- Line: 218
        -- upvalues: u16 (ref), scan (copy), LocalPlayer (copy), u14 (copy), u7 (ref), Lighting (copy), u8 (copy), Folder (copy), contains (copy), u18 (copy), tickMist (copy), u6 (ref), u9 (ref), u4 (copy), u2 (ref), u3 (copy)
        local os_clock_ret = os.clock();

        if os_clock_ret - u16 > 0.25 then
            u16 = os_clock_ret;
            scan();
        end;

        local Character = LocalPlayer.Character;

        if Character then
            Character = Character:FindFirstChild("HumanoidRootPart") or Character:FindFirstChild("Torso");
        end;

        local v48 = Character and Character.Position or workspace.CurrentCamera.CFrame.Position;
        local Position = workspace.CurrentCamera.CFrame.Position;
        local v49 = false;

        for _, v in u14 do
            if v.Parent and v.Parent.Name == "Map" then
                v49 = true;
            end;
        end;

        if v49 and not u7 then
            u7 = true;

            for _, child in Lighting:GetChildren() do
                if u7 and (child:IsA("Atmosphere") and child.Parent == Lighting) then
                    u8[child] = true;
                    child.Parent = Folder;
                end;
            end;
        elseif u7 and not v49 then
            u7 = false;

            for i in u8 do
                if i.Parent == Folder then
                    i.Parent = Lighting;
                end;

                u8[i] = nil;
            end;
        end;

        local v50 = nil;

        for _, v in u14 do
            if v.Parent and (contains(v, v48, 12) and contains(v, Position, 80)) then
                v50 = v;
                break;
            end;
        end;

        local v51 = v50 ~= nil;

        if not v51 then
            for i in u18 do
                if i.Parent then
                    if i:IsA("Model") and contains(i, v48, 12) then
                        v51 = true;
                        break;
                    end;
                else
                    u18[i] = nil;
                end;
            end;
        end;

        tickMist(p47, v51);

        if not v50 then
            if u6 then
                u6 = false;
                u9 = nil;

                for _, v in u2 do
                    local v52 = u3[v];
                    u4[v] = v52;
                    Lighting[v] = v52;
                end;
            end;

            return;
        end;

        local SightZones = v50:FindFirstChild("SightZones");
        local v53 = v50;

        for _, v in SightZones and SightZones:GetChildren() or {} do
            if v:IsA("BasePart") then
                local v54 = v.CFrame:PointToObjectSpace(v48);
                local v55 = v.Size / 2;

                if math.abs(v54.X) <= v55.X and (math.abs(v54.Y) <= v55.Y and math.abs(v54.Z) <= v55.Z) then
                    v53 = v;
                    break;
                end;
            end;
        end;

        local v56 = v53:GetAttribute("SightLimit") or v50:GetAttribute("SightLimit");

        if not u6 then
            u6 = true;
            u9 = v56 * 6;
        end;

        u9 = u9 + (v56 - u9) * math.min(1, p47 * 3);
        local v57 = v53:GetAttribute("SightStart") or v50:GetAttribute("SightStart");
        local v58 = v53:GetAttribute("SightColor") or v50:GetAttribute("SightColor");
        local v59 = u9;
        u4.FogEnd = v59;
        Lighting.FogEnd = v59;
        local v60 = type(v57) == "number" and math.min(v57, u9) or u9 * 0.15;
        u4.FogStart = v60;
        Lighting.FogStart = v60;
        local v61 = typeof(v58) == "Color3" and v58 and v58 or Color3.new(0, 0, 0);
        u4.FogColor = v61;
        Lighting.FogColor = v61;
    end);
end;

return v1;