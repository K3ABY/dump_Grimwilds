-- Decompiled with Potassium's decompiler.

local os_clock = os.clock;

local function DiscretePulse(p1, p2, p3, p4, p5, p6, p7) -- Line: 5
    local v8 = p3 / (2 * p4) - math.abs((p1 - p5 * p2 + 0.5 * p3) / p4);

    return math.clamp(v8, p6, p7);
end;

local function NoiseBetween(p9, p10, p11, p12, p13) -- Line: 9
    return p12 + (p13 - p12) * (math.noise(p9, p10, p11) + 0.5);
end;

local function CubicBezier(p14, p15, p16, p17, p18) -- Line: 13
    return p14 * (1 - p18) ^ 3 + p15 * 3 * p18 * (1 - p18) ^ 2 + p16 * 3 * (1 - p18) * p18 ^ 2 + p17 * p18 ^ 3;
end;

local Part = Instance.new("Part");
Part.TopSurface = 0;
Part.BottomSurface = 0;
Part.Anchored = true;
Part.CanCollide = false;
Part.CanQuery = false;
Part.CanTouch = false;
Part.Shape = "Cylinder";
Part.Name = "BoltPart";
Part.Material = Enum.Material.Neon;
Part.Color = Color3.new(1, 1, 1);
Part.Transparency = 1;
local u19 = CFrame.lookAt(Vector3.new(), Vector3.new(1, 0, 0)):Inverse();
local u20 = {};
local u21 = {};
u21.__index = u21;

function u21.new(p22, p23, p24) -- Line: 34
    -- upvalues: u21 (copy), Part (copy), u19 (copy), os_clock (copy), u20 (copy)
    local v25 = setmetatable({}, u21);
    v25.Enabled = true;
    v25.Attachment0 = p22;
    v25.Attachment1 = p23;
    v25.CurveSize0 = 0;
    v25.CurveSize1 = 0;
    v25.MinRadius = 0;
    v25.MaxRadius = 2.4;
    v25.Frequency = 1;
    v25.AnimationSpeed = 7;
    v25.Thickness = 1;
    v25.MinThicknessMultiplier = 0.2;
    v25.MaxThicknessMultiplier = 1;
    v25.MinTransparency = 0;
    v25.MaxTransparency = 1;
    v25.PulseSpeed = 2;
    v25.PulseLength = 1000000;
    v25.FadeLength = 0.2;
    v25.ContractFrom = 0.5;
    v25.Color = Color3.new(1, 1, 1);
    v25.ColorOffsetSpeed = 3;
    v25.Parts = {};
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local WorldPosition = p22.WorldPosition;
    local v26 = p22.WorldPosition + p22.WorldAxis * v25.CurveSize0;
    local v27 = p23.WorldPosition - p23.WorldAxis * v25.CurveSize1;
    local WorldPosition2 = p23.WorldPosition;
    local v28 = p24 or 30;
    local v29 = WorldPosition;
    local v30 = v29;
    local v31 = v29;
    v29 = v30;
    v31 = v30;

    for i = 1, v28 do
        local v32 = i / v28;
        local v33 = WorldPosition * (1 - v32) ^ 3 + v26 * 3 * v32 * (1 - v32) ^ 2 + v27 * 3 * (1 - v32) * v32 ^ 2 + WorldPosition2 * v32 ^ 3;
        local v34;

        if i == v28 then
            v34 = v33;
        else
            v34 = CFrame.lookAt(v29, v33).Position or v33;
        end;

        local v35 = Part:Clone();
        v35.Size = Vector3.new((v34 - v30).Magnitude, 0, 0);
        v35.CFrame = CFrame.lookAt(0.5 * (v30 + v34), v34) * u19;
        v35.Parent = workspace_CurrentCamera;
        v35.Locked = true;
        v35.CastShadow = false;
        v25.Parts[i] = v35;
        v29 = v33;
        v30 = v34;
        local _ = i;
    end;

    v25.PartsHidden = false;
    v25.DisabledTransparency = 1;
    v25.StartT = os_clock();
    v25.RanNum = math.random() * 100;
    v25.RefIndex = #u20 + 1;
    u20[v25.RefIndex] = v25;

    return v25;
end;

function u21.Destroy(p36) -- Line: 87
    -- upvalues: u20 (copy)
    u20[p36.RefIndex] = nil;

    for i = 1, #p36.Parts do
        p36.Parts[i]:Destroy();
        local v37;

        if i % 100 == 0 then
            task.wait();
            v37 = i;
        else
            v37 = i;
        end;
    end;
end;

game:GetService("RunService").Heartbeat:Connect(function() -- Line: 101
    -- upvalues: u20 (copy), os_clock (copy), u19 (copy)
    for _, v in pairs(u20) do
        if v.Enabled == true then
            v.PartsHidden = false;
            local v38 = 1 - v.MaxTransparency;
            local v39 = 1 - v.MinTransparency;
            local MinRadius = v.MinRadius;
            local MaxRadius = v.MaxRadius;
            local Thickness = v.Thickness;
            local Parts = v.Parts;
            local v40 = #Parts;
            local RanNum = v.RanNum;
            local StartT = v.StartT;
            local AnimationSpeed = v.AnimationSpeed;
            local Frequency = v.Frequency;
            local MinThicknessMultiplier = v.MinThicknessMultiplier;
            local MaxThicknessMultiplier = v.MaxThicknessMultiplier;
            local Attachment0 = v.Attachment0;
            local Attachment1 = v.Attachment1;
            local WorldPosition = Attachment0.WorldPosition;
            local v41 = Attachment0.WorldPosition + Attachment0.WorldAxis * v.CurveSize0;
            local v42 = Attachment1.WorldPosition - Attachment1.WorldAxis * v.CurveSize1;
            local WorldPosition2 = Attachment1.WorldPosition;
            local v43 = os_clock() - StartT;
            local PulseLength = v.PulseLength;
            local PulseSpeed = v.PulseSpeed;
            local FadeLength = v.FadeLength;
            local Color = v.Color;
            local ColorOffsetSpeed = v.ColorOffsetSpeed;
            local v44 = 1 - v.ContractFrom;

            if v43 < (PulseLength + 1) / PulseSpeed then
                local v45 = WorldPosition;
                local v46 = v45;
                local v47 = v45;
                v45 = v46;
                v47 = v46;

                for i = 1, v40 do
                    local v48 = Parts[i];
                    local v49 = i / v40;
                    local v50 = PulseLength / (2 * FadeLength) - math.abs((v49 - v43 * PulseSpeed + 0.5 * PulseLength) / FadeLength);
                    local math_clamp_ret = math.clamp(v50, v38, v39);
                    local v51 = WorldPosition * (1 - v49) ^ 3 + v41 * 3 * v49 * (1 - v49) ^ 2 + v42 * 3 * (1 - v49) * v49 ^ 2 + WorldPosition2 * v49 ^ 3;
                    local v52 = -v43;
                    local v53 = AnimationSpeed * v52 + Frequency * 10 * v49 - 0.2 + RanNum * 4;
                    local v54 = 5 * (AnimationSpeed * 0.01 * v52 / 10 + Frequency * v49) + RanNum * 4;
                    local v55 = 0 + 0.6283185307179586 * (math.noise(5 * v53, 1.5, 1 * v54) + 0.5) + (0 + 5.654866776461628 * (math.noise(0.5 * v53, 1.5, 0.1 * v54) + 0.5));
                    local v56 = (MinRadius + (MaxRadius - MinRadius) * (math.noise(3.4, v54, v53) + 0.5)) * math.exp((v49 - 0.5) ^ 10 * -5000);
                    local v57 = MinThicknessMultiplier + (MaxThicknessMultiplier - MinThicknessMultiplier) * (math.noise(2.3, v54, v53) + 0.5);
                    local v58;

                    if i == v40 then
                        v58 = v51;
                    else
                        local v59 = CFrame.new(v45, v51) * CFrame.Angles(0, 0, v55);
                        local CFrame_Angles = CFrame.Angles;
                        local v60 = 6.123233995736766e-17 + 0.9999999999999999 * (math.noise(v54, v53, 2.7) + 0.5);
                        local math_clamp_ret2 = math.clamp(v60, -1, 1);
                        v58 = (v59 * CFrame_Angles(math.acos(math_clamp_ret2), 0, 0) * CFrame.new(0, 0, -v56)).Position or v51;
                    end;

                    if v44 < math_clamp_ret then
                        v48.Size = Vector3.new((v58 - v46).Magnitude, Thickness * v57 * math_clamp_ret, Thickness * v57 * math_clamp_ret);
                        v48.CFrame = CFrame.lookAt(0.5 * (v46 + v58), v58) * u19;
                        v48.Transparency = 1 - math_clamp_ret;
                    elseif v44 - 1 / (v40 * FadeLength) < math_clamp_ret then
                        local v61 = (1 - (math_clamp_ret - (v44 - 1 / (v40 * FadeLength))) * v40 * FadeLength) * (v49 < v43 * PulseSpeed - 0.5 * PulseLength and 1 or -1);
                        local v62 = (1 - math.abs(v61)) * (v58 - v46).Magnitude;
                        v48.Size = Vector3.new(v62, Thickness * v57 * math_clamp_ret, Thickness * v57 * math_clamp_ret);
                        v48.CFrame = CFrame.lookAt(v46 + (v58 - v46) * (math.max(0, v61) + (1 - math.abs(v61)) * 0.5), v58) * u19;
                        v48.Transparency = 1 - math_clamp_ret;
                    else
                        v48.Transparency = 1;
                    end;

                    local v63;

                    if typeof(Color) == "Color3" then
                        v48.Color = Color;
                        v63 = i;
                    else
                        local v64 = (RanNum + v49 - v43 * ColorOffsetSpeed) % 1;
                        local Keypoints = Color.Keypoints;
                        v63 = i;

                        for i2 = 1, #Keypoints - 1 do
                            if Keypoints[i2].Time < v64 and v64 < Keypoints[i2 + 1].Time then
                                v48.Color = Keypoints[i2].Value:Lerp(Keypoints[i2 + 1].Value, (v64 - Keypoints[i2].Time) / (Keypoints[i2 + 1].Time - Keypoints[i2].Time));
                                break;
                            end;

                            local _ = i2;
                        end;
                    end;

                    v45 = v51;
                    v46 = v58;
                end;
            else
                v:Destroy();
            end;
        elseif v.PartsHidden == false then
            v.PartsHidden = true;
            local DisabledTransparency = v.DisabledTransparency;
            local v65 = v;

            for i = 1, #v.Parts do
                v65.Parts[i].Transparency = DisabledTransparency;
                local _ = i;
            end;
        end;
    end;
end);

return u21;