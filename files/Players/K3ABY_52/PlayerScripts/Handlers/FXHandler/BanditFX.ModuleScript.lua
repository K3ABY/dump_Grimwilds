-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local Color3_fromRGB_ret = Color3.fromRGB(86, 58, 38);
local Color3_fromRGB_ret2 = Color3.fromRGB(158, 162, 170);
local Color3_fromRGB_ret3 = Color3.fromRGB(150, 40, 34);
local Color3_fromRGB_ret4 = Color3.fromRGB(238, 230, 214);
local Color3_fromRGB_ret5 = Color3.fromRGB(236, 72, 54);
local Color3_fromRGB_ret6 = Color3.fromRGB(120, 24, 20);
local v1 = {
    SkillHooks = {}
};
local SkillHooks = v1.SkillHooks;

local function holder() -- Line: 19
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function rootOf(p2) -- Line: 23
    if p2 then
        p2 = p2:FindFirstChild("HumanoidRootPart");
    end;

    return p2;
end;

local function muzzle(p3) -- Line: 27
    local v4;

    if p3 then
        v4 = p3:FindFirstChild("Bandit Crossbow");
    else
        v4 = p3;
    end;

    if v4 and v4:IsA("Model") then
        return v4:GetBoundingBox().Position;
    end;

    local v5;

    if p3 then
        v5 = p3:FindFirstChild("RightGrip");
    else
        v5 = p3;
    end;

    if v5 and v5:IsA("BasePart") then
        return v5.Position;
    end;

    if p3 then
        p3 = p3:FindFirstChild("HumanoidRootPart");
    end;

    return p3 and p3.Position or nil;
end;

local function aimPoint(p6, p7) -- Line: 41
    local v8;

    if p6 then
        v8 = p6:FindFirstChild("HumanoidRootPart");
    else
        v8 = p6;
    end;

    if not v8 then
        return nil;
    end;

    if p7 == "Feet" then
        return v8.Position - Vector3.new(0, 2.7, 0) + v8.CFrame.LookVector * 0.6;
    end;

    return (p6:FindFirstChild("Torso") or v8).Position;
end;

local function part(p9, p10, p11, p12) -- Line: 51
    local Part = Instance.new("Part");
    Part.Name = p9;
    Part.Size = p10;
    Part.Color = p11;
    Part.Material = p12 or Enum.Material.Wood;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;

    return Part;
end;

local function makeBolt(p13) -- Line: 65
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy)
    local Model = Instance.new("Model");
    Model.Name = "BanditBolt";
    local v14 = p13 and 1.3 or 1.05;
    local Vector3_new_ret = Vector3.new(0.09, 0.09, v14);
    local Part = Instance.new("Part");
    Part.Name = "Shaft";
    Part.Size = Vector3_new_ret;
    Part.Color = Color3_fromRGB_ret;
    Part.Material = Enum.Material.Wood;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Parent = Model;
    local Metal = Enum.Material.Metal;
    local Part2 = Instance.new("Part");
    Part2.Name = "Tip";
    Part2.Size = Vector3.new(0.14, 0.14, 0.24);
    Part2.Color = Color3_fromRGB_ret2;
    Part2.Material = Metal or Enum.Material.Wood;
    Part2.Anchored = true;
    Part2.CanCollide = false;
    Part2.CanQuery = false;
    Part2.CanTouch = false;
    Part2.CastShadow = false;
    Part2.Parent = Model;
    local Fabric = Enum.Material.Fabric;
    local Part3 = Instance.new("Part");
    Part3.Name = "Fletch";
    Part3.Size = Vector3.new(0.22, 0.02, 0.26);
    Part3.Color = Color3_fromRGB_ret3;
    Part3.Material = Fabric or Enum.Material.Wood;
    Part3.Anchored = true;
    Part3.CanCollide = false;
    Part3.CanQuery = false;
    Part3.CanTouch = false;
    Part3.CastShadow = false;
    Part3.Parent = Model;
    local Attachment = Instance.new("Attachment");
    Attachment.Position = Vector3.new(0, 0, v14 / 2);
    Attachment.Parent = Part;
    local Attachment2 = Instance.new("Attachment");
    Attachment2.Position = Vector3.new(0, 0, -v14 / 2);
    Attachment2.Parent = Part;
    local Trail = Instance.new("Trail");
    Trail.Attachment0 = Attachment;
    Trail.Attachment1 = Attachment2;
    Trail.Color = ColorSequence.new(Color3_fromRGB_ret4);
    Trail.Transparency = NumberSequence.new(p13 and 0.2 or 0.45, 1);
    Trail.Lifetime = p13 and 0.22 or 0.12;
    Trail.WidthScale = NumberSequence.new(1, 0);
    Trail.LightEmission = 0.6;
    Trail.FaceCamera = true;
    Trail.Parent = Part;
    Model.PrimaryPart = Part;

    return Model, v14;
end;

local function place(p15, p16, p17) -- Line: 95
    p15.Shaft.CFrame = p17;
    p15.Tip.CFrame = p17 * CFrame.new(0, 0, -p16 / 2 - 0.08);
    p15.Fletch.CFrame = p17 * CFrame.new(0, 0, p16 / 2 - 0.12);
end;

function SkillHooks.XbowBolt(u18, u19, u20, p21) -- Line: 101
    -- upvalues: GameSpeed (copy), muzzle (copy), makeBolt (copy), RunService (copy), TweenService (copy)
    local string_match_ret, v22, u23, v24 = string.match(tostring(p21 or ""), "([%d%.]+)|([%d%.]+)|(%a+)|(%d)");
    local v25 = tonumber(string_match_ret) or 0.4;
    local u26 = tonumber(v22) or 0.12;
    local u27 = v24 == "1";
    GameSpeed.Delay(v25, function() -- Line: 105
        -- upvalues: muzzle (ref), u19 (copy), u20 (copy), u23 (copy), makeBolt (ref), u27 (ref), u18 (copy), RunService (ref), GameSpeed (ref), u26 (ref), TweenService (ref)
        local u28 = muzzle(u19);
        local v29 = u20;
        local v30 = u23;
        local v31;

        if v29 then
            v31 = v29:FindFirstChild("HumanoidRootPart");
        else
            v31 = v29;
        end;

        local u32;

        if v31 then
            if v30 == "Feet" then
                u32 = v31.Position - Vector3.new(0, 2.7, 0) + v31.CFrame.LookVector * 0.6;
            else
                u32 = (v29:FindFirstChild("Torso") or v31).Position;
            end;
        else
            u32 = nil;
        end;

        if not (u28 and u32) then
            return;
        end;

        local u33, u34 = makeBolt(u27);
        local u35 = u32 - u28;

        if u35.Magnitude < 0.1 then
            u33:Destroy();

            return;
        end;

        local CFrame_lookAt_ret = CFrame.lookAt(u28, u32);
        u33.Shaft.CFrame = CFrame_lookAt_ret;
        u33.Tip.CFrame = CFrame_lookAt_ret * CFrame.new(0, 0, -u34 / 2 - 0.08);
        u33.Fletch.CFrame = CFrame_lookAt_ret * CFrame.new(0, 0, u34 / 2 - 0.12);
        u33.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;

        if u27 and u18.CameraShake then
            u18:CameraShake(0.15, 0.15);
        end;

        local u36 = 0;
        local u37 = nil;
        u37 = RunService.Heartbeat:Connect(function(p38) -- Line: 122
            -- upvalues: u36 (ref), GameSpeed (ref), u26 (ref), u20 (ref), u23 (ref), u32 (copy), u28 (copy), u35 (copy), u33 (copy), u34 (copy), u37 (ref), TweenService (ref)
            u36 = u36 + p38 * GameSpeed.Get();
            local v39 = u36 / math.max(u26, 0.01);
            local math_min_ret = math.min(1, v39);
            local v40 = u20;
            local v41 = u23;
            local v42;

            if v40 then
                v42 = v40:FindFirstChild("HumanoidRootPart");
            else
                v42 = v40;
            end;

            local v43;

            if v42 then
                if v41 == "Feet" then
                    v43 = v42.Position - Vector3.new(0, 2.7, 0) + v42.CFrame.LookVector * 0.6;
                else
                    v43 = (v40:FindFirstChild("Torso") or v42).Position;
                end;
            else
                v43 = nil;
            end;

            local v44 = v43 or u32;
            local v45 = u28:Lerp(v44, math_min_ret);
            local v46 = u33;
            local v47 = u34;
            local v48 = CFrame.lookAt(v45, (v44 - u28).Magnitude > 0.1 and v44 and v44 or v45 + u35) * CFrame.new(0, 0, u34 * 0.25 * (math_min_ret - 1));
            v46.Shaft.CFrame = v48;
            v46.Tip.CFrame = v48 * CFrame.new(0, 0, -v47 / 2 - 0.08);
            v46.Fletch.CFrame = v48 * CFrame.new(0, 0, v47 / 2 - 0.12);

            if math_min_ret >= 1 then
                u37:Disconnect();

                if u23 == "Feet" then
                    local v49 = u33;
                    local v50 = u34;
                    local v51 = CFrame.lookAt(v45, v45 + u35.Unit) * CFrame.new(0, 0, u34 * 0.2);
                    v49.Shaft.CFrame = v51;
                    v49.Tip.CFrame = v51 * CFrame.new(0, 0, -v50 / 2 - 0.08);
                    v49.Fletch.CFrame = v51 * CFrame.new(0, 0, v50 / 2 - 0.12);
                    task.delay(1.4, function() -- Line: 133
                        -- upvalues: u33 (ref), TweenService (ref)
                        for _, child in ipairs(u33:GetChildren()) do
                            if child:IsA("BasePart") then
                                TweenService:Create(child, TweenInfo.new(0.3), {
                                    Transparency = 1
                                }):Play();
                            end;
                        end;

                        game.Debris:AddItem(u33, 0.35);
                    end);

                    return;
                end;

                u33:Destroy();
            end;
        end);
        task.delay(5, function() -- Line: 146
            -- upvalues: u37 (ref), u33 (copy), u23 (ref)
            if u37.Connected then
                u37:Disconnect();
            end;

            if u33.Parent and u23 ~= "Feet" then
                u33:Destroy();
            end;
        end);
    end);
end;

function SkillHooks.XbowAimLine(p52, u53, u54, p55) -- Line: 157
    -- upvalues: Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret6 (copy), RunService (copy), muzzle (copy), GameSpeed (copy)
    local v56;

    if u53 then
        v56 = u53:FindFirstChild("HumanoidRootPart");
    else
        v56 = u53;
    end;

    local v57;

    if u54 then
        v57 = u54:FindFirstChild("HumanoidRootPart");
    else
        v57 = u54;
    end;

    if not (v56 and v57) then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    local Attachment2 = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment2.Parent = workspace.Terrain;
    local Beam = Instance.new("Beam");
    Beam.Attachment0 = Attachment;
    Beam.Attachment1 = Attachment2;
    Beam.Color = ColorSequence.new(Color3_fromRGB_ret5, Color3_fromRGB_ret6);
    Beam.LightEmission = 1;
    Beam.Width0 = 0.07;
    Beam.Width1 = 0.05;
    Beam.FaceCamera = true;
    Beam.Segments = 2;
    Beam.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(0.8, 0.35), NumberSequenceKeypoint.new(1, 0.9) });
    Beam.Parent = workspace.Terrain;
    local PointLight = Instance.new("PointLight");
    PointLight.Color = Color3_fromRGB_ret5;
    PointLight.Range = 4;
    PointLight.Brightness = 1.2;
    PointLight.Parent = Attachment2;
    local os_clock_ret = os.clock();
    local u58 = 0;
    local u59 = nil;

    local function finish() -- Line: 184
        -- upvalues: u59 (ref), Beam (copy), PointLight (copy), Attachment (copy), Attachment2 (copy)
        if u59 then
            u59:Disconnect();
            u59 = nil;
        end;

        task.spawn(function() -- Line: 190
            -- upvalues: Beam (ref), PointLight (ref), Attachment (ref), Attachment2 (ref)
            for i = 1, 8 do
                Beam.Transparency = NumberSequence.new(math.min(1, i / 8 + 0.15), 1);
                PointLight.Brightness = (1 - i / 8) * 1.2;
                task.wait(0.03);
                local _ = i;
            end;

            Beam:Destroy();
            Attachment:Destroy();
            Attachment2:Destroy();
        end);
    end;

    u59 = RunService.Heartbeat:Connect(function(p60) -- Line: 201
        -- upvalues: u53 (copy), u54 (copy), os_clock_ret (copy), u59 (ref), Beam (copy), PointLight (copy), Attachment (copy), Attachment2 (copy), muzzle (ref), u58 (ref), GameSpeed (ref)
        local v61 = u53.Parent and u54.Parent and u53:GetAttribute("Windup") == "XbowAimedBolt";

        if not v61 and os.clock() - os_clock_ret > 0.5 or os.clock() - os_clock_ret > 45 then
            if u59 then
                u59:Disconnect();
                u59 = nil;
            end;

            task.spawn(function() -- Line: 190
                -- upvalues: Beam (ref), PointLight (ref), Attachment (ref), Attachment2 (ref)
                for i = 1, 8 do
                    Beam.Transparency = NumberSequence.new(math.min(1, i / 8 + 0.15), 1);
                    PointLight.Brightness = (1 - i / 8) * 1.2;
                    task.wait(0.03);
                    local _ = i;
                end;

                Beam:Destroy();
                Attachment:Destroy();
                Attachment2:Destroy();
            end);

            return;
        end;

        local v62 = muzzle(u53);
        local v63 = u54;
        local v64;

        if v63 then
            v64 = v63:FindFirstChild("HumanoidRootPart");
        else
            v64 = v63;
        end;

        local v65;

        if v64 then
            v65 = (v63:FindFirstChild("Torso") or v64).Position;
        else
            v65 = nil;
        end;

        if v62 and v65 then
            Attachment.WorldPosition = v62;
            Attachment2.WorldPosition = v65;
        end;

        u58 = u58 + p60 * GameSpeed.Get();
        local v66 = math.sin(u58 * 6) * 0.02 + 0.06;
        Beam.Width0 = v66;
        Beam.Width1 = v66 * 0.7;
    end);
end;

return v1;