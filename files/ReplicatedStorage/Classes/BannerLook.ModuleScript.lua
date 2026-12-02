-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local HttpService = game:GetService("HttpService");
local BannerData = require(ReplicatedStorage.Data.BannerData);
local ClassData = require(ReplicatedStorage.Data.ClassData);
local Color3_fromRGB_ret = Color3.fromRGB(176, 28, 22);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 128, 64);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 226, 170);
local Color3_fromRGB_ret4 = Color3.fromRGB(255, 150, 70);
local Color3_fromRGB_ret5 = Color3.fromRGB(255, 246, 220);
local Color3_fromRGB_ret6 = Color3.fromRGB(244, 234, 210);
local Color3_new_ret = Color3.new(1, 1, 1);
local u1 = {
    Sun = {
        Color3.fromRGB(170, 36, 18),
        Color3.fromRGB(255, 84, 28),
        Color3.fromRGB(255, 150, 48),
        Color3.fromRGB(255, 226, 150)
    },
    Eternal = {
        Color3.fromRGB(36, 84, 210),
        Color3.fromRGB(64, 150, 255),
        Color3.fromRGB(120, 204, 255),
        Color3.fromRGB(206, 242, 255)
    },
    Lich = {
        Color3.fromRGB(18, 120, 60),
        Color3.fromRGB(60, 235, 120),
        Color3.fromRGB(170, 255, 195),
        Color3.fromRGB(236, 255, 240)
    }
};
local u2 = {
    L = Vector2.new(41.5, 55),
    LH = Vector2.new(41.5, 55),
    T = Vector2.new(30, 46),
    E = Vector2.new(28, 40)
};
local u3 = {
    L = Vector2.new(84, 150),
    LH = Vector2.new(84, 172),
    T = Vector2.new(60, 126),
    E = Vector2.new(56, 100)
};
local u4 = {
    Spots = {
        L = {
            Patterns = "L",
            Socket = true,
            Size = Vector2.new(84, 150),
            Pattern = Vector2.new(4, 18)
        },
        LH = {
            Patterns = "LH",
            Socket = true,
            Size = Vector2.new(84, 172),
            Pattern = Vector2.new(4, 18)
        },
        T = {
            Size = Vector2.new(60, 126),
            Slice = Rect.new(0, 14, 60, 108)
        },
        E = {
            Patterns = "E",
            Size = Vector2.new(56, 100),
            Pattern = Vector2.new(1, 7)
        }
    },
    Moods = {
        Victory = Color3_new_ret,
        Retreat = Color3.fromRGB(209, 205, 200),
        Fallen = Color3.fromRGB(150, 128, 120)
    }
};
local u5 = {
    Pyre = {
        Dir = -1,
        Count = 6,
        Sway = 1.5,
        Colours = {
            Color3.fromRGB(255, 232, 180),
            Color3.fromRGB(255, 168, 72),
            Color3.fromRGB(232, 92, 34),
            Color3.fromRGB(168, 36, 20)
        },
        Life = { 1.6, 2.6 },
        Travel = { 0.16, 0.26 },
        Start = { 0.8, 0.97 }
    },
    Molten = {
        Dir = -1,
        Count = 7,
        Sway = 1.2,
        Colours = {
            Color3.fromRGB(255, 232, 180),
            Color3.fromRGB(255, 168, 72),
            Color3.fromRGB(232, 92, 34),
            Color3.fromRGB(168, 36, 20)
        },
        Life = { 1.8, 2.8 },
        Travel = { 0.18, 0.3 },
        Start = { 0.82, 0.98 }
    },
    Sun = {
        Dir = 1,
        Count = 5,
        Sway = 1,
        Colours = { Color3.fromRGB(255, 240, 160), Color3.fromRGB(255, 168, 72), Color3.fromRGB(168, 36, 20) },
        Life = { 1.2, 2 },
        Travel = { 0.06, 0.1 },
        Start = { 0.86, 0.96 }
    },
    Eternal = {
        Dir = -1,
        Count = 7,
        Sway = 1.6,
        Colours = {
            Color3.fromRGB(255, 255, 255),
            Color3.fromRGB(220, 244, 255),
            Color3.fromRGB(140, 200, 255),
            Color3.fromRGB(64, 130, 230)
        },
        Life = { 1.8, 2.8 },
        Travel = { 0.16, 0.28 },
        Start = { 0.8, 0.97 }
    },
    Eclipse = {
        Dir = -1,
        Count = 10,
        Sway = 2,
        Colours = {
            Color3.fromRGB(255, 255, 255),
            Color3.fromRGB(236, 222, 255),
            Color3.fromRGB(190, 150, 255),
            Color3.fromRGB(130, 80, 220)
        },
        Life = { 2, 3.2 },
        Travel = { 0.2, 0.36 },
        Start = { 0.78, 0.98 }
    },
    Sundered = {
        Dir = -1,
        Count = 7,
        Sway = 1.4,
        Colours = {
            Color3.fromRGB(255, 255, 232),
            Color3.fromRGB(255, 238, 164),
            Color3.fromRGB(255, 204, 92),
            Color3.fromRGB(244, 146, 40)
        },
        Life = { 1.8, 2.8 },
        Travel = { 0.18, 0.3 },
        Start = { 0.8, 0.97 }
    },
    BloodMoon = {
        Dir = -1,
        Count = 6,
        Sway = 2,
        Colours = {
            Color3.fromRGB(255, 206, 170),
            Color3.fromRGB(255, 120, 84),
            Color3.fromRGB(214, 52, 42),
            Color3.fromRGB(150, 22, 26)
        },
        Life = { 2, 3.2 },
        Travel = { 0.14, 0.26 },
        Start = { 0.8, 0.97 }
    },
    Starless = {
        Dir = 1,
        Count = 6,
        Sway = 0.8,
        Colours = {
            Color3.fromRGB(255, 255, 255),
            Color3.fromRGB(214, 230, 250),
            Color3.fromRGB(150, 176, 214),
            Color3.fromRGB(70, 82, 130)
        },
        Life = { 2, 3.2 },
        Travel = { 0.12, 0.22 },
        Start = { 0.5, 0.8 }
    },
    ShadowHeir = {
        Dir = -1,
        Count = 8,
        Sway = 2.2,
        Colours = {
            Color3.fromRGB(240, 228, 255),
            Color3.fromRGB(204, 168, 255),
            Color3.fromRGB(146, 88, 226),
            Color3.fromRGB(84, 34, 146)
        },
        Life = { 2.2, 3.4 },
        Travel = { 0.16, 0.3 },
        Start = { 0.8, 0.97 }
    },
    StolenLight = {
        Dir = -1,
        Count = 8,
        Sway = 1.2,
        Colours = {
            Color3.fromRGB(255, 252, 236),
            Color3.fromRGB(255, 238, 178),
            Color3.fromRGB(246, 200, 96),
            Color3.fromRGB(204, 148, 52)
        },
        Life = { 1.8, 3 },
        Travel = { 0.2, 0.34 },
        Start = { 0.8, 0.97 }
    },
    LastVow = {
        Dir = -1,
        Count = 7,
        Sway = 1.6,
        Colours = {
            Color3.fromRGB(255, 246, 210),
            Color3.fromRGB(255, 222, 132),
            Color3.fromRGB(228, 176, 70),
            Color3.fromRGB(236, 104, 80)
        },
        Life = { 2, 3.2 },
        Travel = { 0.16, 0.28 },
        Start = { 0.8, 0.97 }
    }
};
local u6 = {
    Pyre = {
        Glow = "Pulse",
        Flame = true,
        Top = true
    },
    Molten = {
        Glow = "Rise"
    },
    Sun = {
        Glow = "Glint",
        Corona = true
    },
    Eternal = {
        Glow = "Glint",
        Corona = true,
        Top = true,
        Flame = true
    },
    Eclipse = {
        Glow = "Pulse",
        Corona = true,
        Flame = true,
        Colour = Color3.fromRGB(190, 150, 255)
    },
    Soul = {
        Glow = "Pulse",
        Colour = Color3.fromRGB(150, 238, 226)
    },
    Sundered = {
        Glow = "Pulse",
        Corona = true,
        Top = true,
        Flame = true,
        Colour = Color3.fromRGB(255, 214, 120)
    },
    BloodMoon = {
        Glow = "Pulse",
        Corona = true,
        Top = true,
        Flame = true,
        Colour = Color3.fromRGB(255, 90, 70)
    },
    Starless = {
        Glow = "Glint",
        Corona = true,
        Top = true,
        Flame = true
    },
    ShadowHeir = {
        Glow = "Pulse",
        Corona = true,
        Top = true,
        Flame = true,
        Colour = Color3.fromRGB(170, 110, 255)
    },
    StolenLight = {
        Glow = "Pulse",
        Corona = true,
        Top = true,
        Flame = true,
        Colour = Color3.fromRGB(255, 200, 96)
    },
    LastVow = {
        Glow = "Pulse",
        Corona = true,
        Top = true,
        Flame = true,
        Colour = Color3.fromRGB(255, 222, 132)
    },
    Lich = {
        Glow = "Glint",
        Edge = true
    }
};
local u7 = nil;
local u8 = {};
local u9 = {};
local u10 = nil;

local function bandColour(p11) -- Line: 83
    -- upvalues: Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy)
    local v12 = Color3_fromRGB_ret:Lerp(Color3_fromRGB_ret2, p11);
    local math_max_ret = math.max(0, (p11 - 0.55) / 0.45);

    return Color3.new(math.clamp(v12.R + (Color3_fromRGB_ret3.R - Color3_fromRGB_ret2.R) * math_max_ret, 0, 1), math.clamp(v12.G + (Color3_fromRGB_ret3.G - Color3_fromRGB_ret2.G) * math_max_ret, 0, 1), (math.clamp(v12.B + (Color3_fromRGB_ret3.B - Color3_fromRGB_ret2.B) * math_max_ret, 0, 1)));
end;

local function bandSequence() -- Line: 93
    -- upvalues: u7 (ref), Color3_fromRGB_ret (copy), bandColour (copy)
    if not u7 then
        u7 = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3_fromRGB_ret),
            ColorSequenceKeypoint.new(0.35, Color3_fromRGB_ret),
            ColorSequenceKeypoint.new(0.4325, bandColour(0.55)),
            ColorSequenceKeypoint.new(0.5, bandColour(1)),
            ColorSequenceKeypoint.new(0.5675, bandColour(0.55)),
            ColorSequenceKeypoint.new(0.65, Color3_fromRGB_ret),
            ColorSequenceKeypoint.new(1, Color3_fromRGB_ret)
        });
    end;

    return u7;
end;

local NumberSequence_new_ret = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 1),
    NumberSequenceKeypoint.new(0.26, 1),
    NumberSequenceKeypoint.new(0.36, 0.7),
    NumberSequenceKeypoint.new(0.45, 0.3),
    NumberSequenceKeypoint.new(0.5, 0),
    NumberSequenceKeypoint.new(0.52, 1),
    NumberSequenceKeypoint.new(1, 1)
});

local function crawlColourSequence(p13) -- Line: 118
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, p13[1]),
        ColorSequenceKeypoint.new(0.3, p13[1]),
        ColorSequenceKeypoint.new(0.4, p13[2]),
        ColorSequenceKeypoint.new(0.47, p13[3]),
        ColorSequenceKeypoint.new(0.5, p13[4]),
        ColorSequenceKeypoint.new(1, p13[4])
    });
end;

local function alphaOf(p14) -- Line: 129
    if not p14 then
        return 1;
    end;

    local Attribute = p14:GetAttribute("Alpha");

    if Attribute == nil then
        Attribute = p14:FindFirstChild("BannerTrimGlow");

        if Attribute then
            Attribute = Attribute:GetAttribute("Alpha");
        end;
    end;

    return Attribute or 1;
end;

local function spriteRect(p15, p16) -- Line: 141
    -- upvalues: BannerData (copy)
    local v17 = BannerData.Sprites[p16];

    if not v17 then
        return false;
    end;

    p15.Image = BannerData.Sheets[v17[1]];
    p15.ImageRectOffset = Vector2.new(v17[2], v17[3]);
    p15.ImageRectSize = Vector2.new(v17[4], v17[5]);

    return true;
end;

local function stepMotes(p18, p19) -- Line: 152
    -- upvalues: u2 (copy), u3 (copy)
    local Holder = p18.Holder;
    local v20;

    if Holder then
        local Attribute = Holder:GetAttribute("Alpha");

        if Attribute == nil then
            Attribute = Holder:FindFirstChild("BannerTrimGlow");

            if Attribute then
                Attribute = Attribute:GetAttribute("Alpha");
            end;
        end;

        v20 = Attribute or 1;
    else
        v20 = 1;
    end;

    local Spec = p18.Spec;

    for _, v in p18.Motes do
        local v21 = (p19 - v.T0) / v.Life;

        if v21 >= 1 or v21 < 0 then
            v.Life = Spec.Life[1] + math.random() * (Spec.Life[2] - Spec.Life[1]);
            local v22;

            if v.Fresh then
                v22 = p19 - math.random() * v.Life or p19;
            else
                v22 = p19;
            end;

            v.T0 = v22;
            v.Fresh = nil;
            v.X = v.Lane or 0.06 + math.random() * 0.88;
            v.Y = Spec.Start[1] + math.random() * (Spec.Start[2] - Spec.Start[1]);
            v.Travel = Spec.Travel[1] + math.random() * (Spec.Travel[2] - Spec.Travel[1]);
            v.Phase = math.random() * 3.141592653589793 * 2;

            if Spec.Orbit then
                local v23 = Spec.Orbit.Radius or { 20, 26 };
                v.Radius = v23[1] + math.random() * (v23[2] - v23[1]);
            end;

            v21 = (p19 - v.T0) / v.Life;
        end;

        local math_sin_ret = math.sin(3.141592653589793 * v21);

        if Spec.Blink then
            local math_sin_ret2 = math.sin(v21 * 3.141592653589793 * 4 + v.Phase);
            math_sin_ret = math.max(0, math_sin_ret2) ^ 1.2;
        end;

        local v24 = v.Y + (Spec.Dir or 0) * v21 * v.Travel;

        if Spec.Dir == 0 then
            v24 = v.Y + math.sin(v21 * 3.141592653589793 * 2 + v.Phase) * 0.03;
        end;

        local v25 = math.sin(v21 * 3.141592653589793 * 2 + v.Phase) * (Spec.Sway or 1) * p18.Pixel;

        if Spec.Orbit then
            local v26 = p18.Spot or "L";
            local v27 = u2[v26] or u2.L;
            local v28 = u3[v26] or u3.L;
            local v29 = (v.Radius or 22) * v28.X / 84;
            local v30 = v.Phase + v21 * (Spec.Orbit.Turn or 0.4) * 3.141592653589793 * 2;
            v.Frame.Position = UDim2.new((v27.X + math.cos(v30) * v29) / v28.X, 0, (v27.Y + math.sin(v30) * v29 * 0.92) / v28.Y, 0);
        else
            v.Frame.Position = UDim2.new(v.X, math.floor(v25 / p18.Scale + 0.5) * p18.Scale, math.clamp(v24, 0, 1), 0);
        end;

        local Colours = Spec.Colours;
        local math_clamp_ret = math.clamp(v21 * (#Colours - 1), 0, #Colours - 1);
        local math_floor_ret = math.floor(math_clamp_ret);
        local math_min_ret = math.min(#Colours - 1, math_floor_ret);
        v.Frame.BackgroundColor3 = #Colours > 1 and Colours[math_min_ret + 1]:Lerp(Colours[math_min_ret + 2], math_clamp_ret - math_min_ret) or Colours[1];
        v.Frame.BackgroundTransparency = 1 - math.clamp(math_sin_ret * 1.3, 0, 1) * v20;

        if v.Trail then
            v.Trail.BackgroundColor3 = Colours[#Colours];
            v.Trail.BackgroundTransparency = 1 - math.clamp(math_sin_ret * 0.6, 0, 1) * v20;
        end;
    end;
end;

local u31 = 0;

local function guiSeen(p32, p33) -- Line: 208
    if p32.AbsoluteSize.X < 1 then
        return false;
    end;

    local v34 = p32;

    while p32 do
        if p32:IsA("LayerCollector") then
            if not p32.Enabled then
                return false;
            end;

            if p32:IsA("ScreenGui") then
                if p33 then
                    p33 = p33.ViewportSize;
                end;

                local AbsolutePosition = v34.AbsolutePosition;
                local AbsoluteSize = v34.AbsoluteSize;

                return not (p33 and (AbsolutePosition.X > p33.X or (AbsolutePosition.Y > p33.Y or (AbsolutePosition.X + AbsoluteSize.X < 0 or AbsolutePosition.Y + AbsoluteSize.Y < -60))));
            end;

            local v35 = p32.Adornee or p32.Parent;
            local v36 = nil;

            if v35 and v35:IsA("BasePart") then
                v36 = v35.Position;
            elseif v35 and v35:IsA("Attachment") then
                v36 = v35.WorldPosition;
            end;

            if v36 and p33 then
                local v37 = (1 / 0);

                if p32:IsA("SurfaceGui") then
                    v37 = math.min(p32.MaxDistance > 0 and p32.MaxDistance or 90, 90);
                elseif p32:IsA("BillboardGui") and p32.MaxDistance > 0 then
                    v37 = p32.MaxDistance;
                end;

                local v38 = v36 - p33.CFrame.Position;

                if v37 < v38.Magnitude then
                    return false;
                end;

                if v38:Dot(p33.CFrame.LookVector) < -12 then
                    return false;
                end;
            end;

            return true;
        end;

        if p32:IsA("GuiObject") and not p32.Visible then
            return false;
        end;

        p32 = p32.Parent;
    end;

    return false;
end;

local function step() -- Line: 248
    -- upvalues: u31 (ref), u8 (copy), guiSeen (copy), BannerData (copy), u9 (copy), stepMotes (copy), u10 (ref)
    local os_clock_ret = os.clock();

    if os_clock_ret - u31 < 0.03333333333333333 then
        return;
    end;

    u31 = os_clock_ret;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v39 = os_clock_ret % 3.6 / 3.6 * 1.7 - 0.35;
    local v40 = 0.14 - math.cos(os_clock_ret / 4.8 * 3.141592653589793 * 2) * 0.14;
    local v41 = math.sin(os_clock_ret / 1.6 * 3.141592653589793 * 2) * 0.5 + 0.5;
    local math_floor_ret = math.floor(os_clock_ret * 10);
    local v42 = false;

    for i, v in u8 do
        if i.Parent and i:IsDescendantOf(game) then
            v42 = true;

            if i.Visible then
                if (v.SeenAt or 0) <= os_clock_ret then
                    v.SeenAt = os_clock_ret + 0.2;
                    v.Seen = guiSeen(i, workspace_CurrentCamera);
                end;

                if v.Seen then
                    local Holder = v.Holder;
                    local v43;

                    if Holder then
                        local Attribute = Holder:GetAttribute("Alpha");

                        if Attribute == nil then
                            Attribute = Holder:FindFirstChild("BannerTrimGlow");

                            if Attribute then
                                Attribute = Attribute:GetAttribute("Alpha");
                            end;
                        end;

                        v43 = Attribute or 1;
                    else
                        v43 = 1;
                    end;

                    if v.Mode == "Band" then
                        v.Gradient.Offset = Vector2.new(0, v.Rise and 0.5 - v39 or v39 - 0.5);
                        i.ImageTransparency = 1 - (1 - v40) * v43;
                    elseif v.Mode == "Pulse" then
                        i.ImageTransparency = 1 - (v41 * 0.6 + 0.35) * v43;
                    elseif v.Mode == "Glint" then
                        local v44 = (os_clock_ret + v.Phase) % 4.2;
                        local v45 = v44 < 2.6 and math.floor(v44 / 2.6 * 40) / 40 * 1.1 - 0.55 or 1;
                        v.Gradient.Offset = Vector2.new(0, v45);
                        i.ImageTransparency = 1 - v43;
                    elseif v.Mode == "Flicker" then
                        if v.Next <= os_clock_ret then
                            local Flicker = v.Flicker;
                            v.Level = Flicker[1] + math.random() * (Flicker[2] - Flicker[1]);
                            v.Next = os_clock_ret + v.Hold[1] + math.random() * (v.Hold[2] - v.Hold[1]);
                        end;

                        i.ImageTransparency = 1 - v.Level * v43;
                    elseif v.Mode == "Flip" then
                        local Frames = v.Frames;
                        local v46;

                        if v.Rate then
                            v46 = math.floor(os_clock_ret * v.Rate) or math_floor_ret;
                        else
                            v46 = math_floor_ret;
                        end;

                        local v47 = Frames[v46 % #Frames + 1];

                        if v.Current ~= v47 then
                            v.Current = v47;

                            if v.Resolve then
                                v.Resolve(i, v47);
                            else
                                local v48 = BannerData.Sprites[v47];

                                if v48 then
                                    i.Image = BannerData.Sheets[v48[1]];
                                    i.ImageRectOffset = Vector2.new(v48[2], v48[3]);
                                    i.ImageRectSize = Vector2.new(v48[4], v48[5]);
                                end;
                            end;
                        end;

                        if not v.Fixed then
                            i.ImageTransparency = 1 - v43;
                        end;
                    elseif v.Mode == "Breathe" then
                        local v49 = math.sin((os_clock_ret + v.Phase) / v.Period * 3.141592653589793 * 2) * 0.5 + 0.5;
                        i.ImageTransparency = 1 - (v.Min + (v.Max - v.Min) * v49) * v43;
                    end;
                end;
            end;
        else
            u8[i] = nil;
        end;
    end;

    for i, v in u9 do
        if i.Parent and i:IsDescendantOf(game) then
            v42 = true;

            if v.Frame.Visible then
                stepMotes(v, os_clock_ret);
            end;
        else
            u9[i] = nil;
        end;
    end;

    if not v42 and u10 then
        u10:Disconnect();
        u10 = nil;
    end;
end;

local function ensureStep() -- Line: 328
    -- upvalues: u10 (ref), RunService (copy), step (copy)
    if not u10 then
        u10 = RunService.Heartbeat:Connect(step);
    end;
end;

function u4.AnimateGlow(p50, p51) -- Line: 334
    -- upvalues: bandSequence (copy), Color3_new_ret (copy), u8 (copy), u10 (ref), RunService (copy), step (copy)
    local Band = p50:FindFirstChild("Band");

    if not Band then
        Band = Instance.new("UIGradient");
        Band.Name = "Band";
        Band.Parent = p50;
    end;

    Band.Rotation = 90;
    Band.Color = bandSequence();
    Band.Transparency = NumberSequence.new(0);
    Band.Offset = Vector2.zero;
    p50.ImageColor3 = Color3_new_ret;
    u8[p50] = {
        Mode = "Band",
        Gradient = Band,
        Rise = p51 == true,
        Holder = p50.Parent
    };

    if not u10 then
        u10 = RunService.Heartbeat:Connect(step);
    end;
end;

local function animatePulse(p52, p53) -- Line: 350
    -- upvalues: Color3_new_ret (copy), Color3_fromRGB_ret4 (copy), u8 (copy), u10 (ref), RunService (copy), step (copy)
    local Band = p52:FindFirstChild("Band");

    if not Band then
        Band = Instance.new("UIGradient");
        Band.Name = "Band";
        Band.Parent = p52;
    end;

    Band.Rotation = 0;
    Band.Color = ColorSequence.new(Color3_new_ret);
    Band.Transparency = NumberSequence.new(0);
    Band.Offset = Vector2.zero;
    p52.ImageColor3 = p53 or Color3_fromRGB_ret4;
    u8[p52] = {
        Mode = "Pulse",
        Gradient = Band,
        Holder = p52.Parent
    };

    if not u10 then
        u10 = RunService.Heartbeat:Connect(step);
    end;
end;

local function animateGlint(p54, p55) -- Line: 366
    -- upvalues: crawlColourSequence (copy), u1 (copy), NumberSequence_new_ret (copy), Color3_new_ret (copy), u8 (copy), u10 (ref), RunService (copy), step (copy)
    local Band = p54:FindFirstChild("Band");

    if not Band then
        Band = Instance.new("UIGradient");
        Band.Name = "Band";
        Band.Parent = p54;
    end;

    Band.Rotation = 90;
    Band.Color = crawlColourSequence(u1[p55] or u1.Sun);
    Band.Transparency = NumberSequence_new_ret;
    Band.Offset = Vector2.new(0, 1);
    p54.ImageColor3 = Color3_new_ret;
    u8[p54] = {
        Mode = "Glint",
        Gradient = Band,
        Holder = p54.Parent,
        Phase = math.random() * 4.2
    };

    if not u10 then
        u10 = RunService.Heartbeat:Connect(step);
    end;
end;

local function animateFlip(p56, p57, p58) -- Line: 382
    -- upvalues: u8 (copy), u10 (ref), RunService (copy), step (copy)
    u8[p56] = {
        Mode = "Flip",
        Frames = p57,
        Holder = p56.Parent,
        Rate = p58
    };

    if not u10 then
        u10 = RunService.Heartbeat:Connect(step);
    end;
end;

function u4.Animate(p59, p60) -- Line: 387
    -- upvalues: u8 (copy), u10 (ref), RunService (copy), step (copy)
    if not p60 or #(p60.Frames or { 1 }) == 0 then
        u8[p59] = nil;

        return;
    end;

    local v61 = {
        Mode = p60.Mode,
        Holder = p60.Holder or p59.Parent
    };

    if p60.Mode == "Flip" then
        v61.Frames = p60.Frames;
        v61.Rate = p60.Rate;
        v61.Resolve = p60.Resolve;
        v61.Fixed = p60.Fixed;
        local v62 = u8[p59];

        if v62 and v62.Frames == p60.Frames then
            v61.Current = v62.Current;
        end;
    elseif p60.Mode == "Breathe" then
        v61.Period = p60.Period or 4.8;
        v61.Min = p60.Min or 0.35;
        v61.Max = p60.Max or 0.95;
        v61.Phase = p60.Phase or 0;
    else
        if p60.Mode ~= "Flicker" then
            u8[p59] = nil;

            return;
        end;

        v61.Flicker = p60.Flicker or { 0.35, 1 };
        v61.Hold = p60.Hold or { 0.06, 0.16 };
        v61.Level = 1;
        v61.Next = 0;
    end;

    u8[p59] = v61;

    if not u10 then
        u10 = RunService.Heartbeat:Connect(step);
    end;
end;

function u4.StopGlow(p63) -- Line: 420
    -- upvalues: u8 (copy)
    u8[p63] = nil;
    local Band = p63:FindFirstChild("Band");

    if Band then
        Band:Destroy();
    end;
end;

function u4.Sprite(p64, p65) -- Line: 428
    -- upvalues: BannerData (copy)
    if p65 then
        p65 = BannerData.Sprites[p65];
    end;

    if not p65 then
        p64.Image = "";

        return false;
    end;

    p64.Image = BannerData.Sheets[p65[1]];
    p64.ImageRectOffset = Vector2.new(p65[2], p65[3]);
    p64.ImageRectSize = Vector2.new(p65[4], p65[5]);
    p64.ResampleMode = Enum.ResamplerMode.Pixelated;

    return true;
end;

function u4.SpriteSize(p66) -- Line: 441
    -- upvalues: BannerData (copy)
    local v67 = BannerData.Sprites[p66];

    return v67 and Vector2.new(v67[4], v67[5]) or Vector2.zero;
end;

local function scaled(p68, p69) -- Line: 446
    return Color3.new(p68.R * p69, p68.G * p69, p68.B * p69);
end;

local function multiply(p70, p71) -- Line: 450
    return Color3.new(p70.R * p71.R, p70.G * p71.G, p70.B * p71.B);
end;

function u4.ClassColour(p72) -- Line: 454
    -- upvalues: ClassData (copy)
    local v73 = ClassData[p72];

    return v73 and v73.Colour or Color3.fromRGB(232, 112, 95);
end;

function u4.DyeColour(p74, p75) -- Line: 459
    -- upvalues: BannerData (copy), scaled (copy), u4 (copy)
    local v76 = BannerData.Get("Dye", p74 and p74.Dye or "Class");

    if not v76 or v76.Id == "Class" then
        return scaled(u4.ClassColour(p75), 0.69);
    end;

    if v76.Fade then
        return v76.Fade[1]:Lerp(v76.Fade[2], 0.5), v76.Fade;
    end;

    return v76.Colour;
end;

function u4.AccentColour(p77, p78) -- Line: 470
    -- upvalues: BannerData (copy), scaled (copy), u4 (copy)
    local v79 = p77 and (p77.Accent or "Shade") or "Shade";

    if v79 ~= "Shade" then
        local v80 = BannerData.Get("Accent", v79);

        if v80 and v80.Colour then
            return v80.Colour;
        end;
    end;

    return scaled(u4.DyeColour(p77, p78), 0.5);
end;

local function layer(p81, p82, p83) -- Line: 481
    local v84 = p81:FindFirstChild(p82);

    if not v84 then
        v84 = Instance.new("ImageLabel");
        v84.Name = p82;
        v84.BackgroundTransparency = 1;
        v84.BorderSizePixel = 0;
        v84.Parent = p81;
    end;

    v84.ZIndex = p83;
    v84.Visible = true;

    return v84;
end;

local function hide(p85, p86) -- Line: 495
    -- upvalues: u4 (copy)
    local v87 = p85:FindFirstChild(p86);

    if v87 then
        v87.Visible = false;

        if v87:IsA("ImageLabel") then
            u4.StopGlow(v87);
        end;
    end;
end;

local function fadeSequence(p88) -- Line: 505
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, p88[1]),
        ColorSequenceKeypoint.new(0.08, p88[1]),
        ColorSequenceKeypoint.new(0.92, p88[2]),
        ColorSequenceKeypoint.new(1, p88[2])
    });
end;

local function spriteOffset(p89, p90) -- Line: 514
    -- upvalues: BannerData (copy)
    local v91 = BannerData.Sprites[p90];

    return p89.Pattern + Vector2.new(v91 and (v91[6] or 0) or 0, v91 and v91[7] or 0);
end;

local function place(p92, p93, p94, p95, p96, p97, p98) -- Line: 519
    p92.AnchorPoint = Vector2.zero;

    if not (p93.Slice and p95) then
        p92.ScaleType = Enum.ScaleType.Stretch;
        local v99 = p97 or p93.Size;
        p92.Size = UDim2.fromOffset(v99.X * p94, v99.Y * p94);
        p92.Position = UDim2.fromOffset((p96 and (p96.X or 0) or 0) * p94, (p96 and p96.Y or 0) * p94);

        return;
    end;

    p92.ScaleType = Enum.ScaleType.Slice;
    p92.SliceCenter = p93.Slice;
    p92.SliceScale = p94;
    p92.Size = p98 and UDim2.fromScale(1, 1) or UDim2.fromOffset(p93.Size.X * p94, p95 * p94);
    p92.Position = UDim2.fromOffset(0, 0);
end;

local function placeOverlay(p100, p101, p102, p103, p104) -- Line: 535
    -- upvalues: BannerData (copy)
    local v105 = BannerData.Sprites[p103];
    local Vector2_new_ret = Vector2.new(v105[4], v105[5]);
    local v106 = v105[6] or 0;
    local v107 = v105[7] or 0;
    p100.ScaleType = Enum.ScaleType.Stretch;
    p100.Size = UDim2.fromOffset(Vector2_new_ret.X * p102, Vector2_new_ret.Y * p102);

    if p104 then
        p100.AnchorPoint = Vector2.new(0, 1);
        p100.Position = UDim2.new(0, v106 * p102, 1, -(p101.Size.Y - v107 - Vector2_new_ret.Y) * p102);

        return;
    end;

    p100.AnchorPoint = Vector2.zero;
    p100.Position = UDim2.fromOffset(v106 * p102, v107 * p102);
end;

local function frameNames(p108) -- Line: 550
    -- upvalues: BannerData (copy)
    local v109 = 1;
    local v110 = {};

    while BannerData.Sprites[p108 .. v109] do
        table.insert(v110, p108 .. v109);
        v109 = v109 + 1;
    end;

    return v110;
end;

local function flipLayer(p111, p112, p113, p114, p115, p116, p117, p118, p119) -- Line: 560
    -- upvalues: u4 (copy), Color3_new_ret (copy), BannerData (copy), placeOverlay (copy), u8 (copy), u10 (ref), RunService (copy), step (copy)
    if #p116 == 0 then
        local v120 = p111:FindFirstChild(p112);

        if v120 then
            v120.Visible = false;

            if v120:IsA("ImageLabel") then
                u4.StopGlow(v120);
            end;
        end;

        return;
    end;

    local v121 = p111:FindFirstChild(p112);

    if not v121 then
        v121 = Instance.new("ImageLabel");
        v121.Name = p112;
        v121.BackgroundTransparency = 1;
        v121.BorderSizePixel = 0;
        v121.Parent = p111;
    end;

    v121.ZIndex = p113;
    v121.Visible = true;
    v121.ResampleMode = Enum.ResamplerMode.Pixelated;
    v121.ImageColor3 = Color3_new_ret;
    local v122 = BannerData.Sprites[p116[1]];

    if v122 then
        v121.Image = BannerData.Sheets[v122[1]];
        v121.ImageRectOffset = Vector2.new(v122[2], v122[3]);
        v121.ImageRectSize = Vector2.new(v122[4], v122[5]);
    end;

    placeOverlay(v121, p114, p115, p116[1], p117);

    if p118 then
        u8[v121] = {
            Mode = "Flip",
            Frames = p116,
            Holder = v121.Parent,
            Rate = p119
        };

        if not u10 then
            u10 = RunService.Heartbeat:Connect(step);
        end;
    else
        u8[v121] = nil;
        v121.ImageTransparency = 0;
    end;
end;

local function clearMotes(p123, p124) -- Line: 578
    -- upvalues: u9 (copy)
    local v125 = p123:FindFirstChild(p124);

    if v125 then
        u9[v125] = nil;
        v125:Destroy();
    end;
end;

local function motes(p126, p127, p128, p129, p130, p131) -- Line: 586
    -- upvalues: u9 (copy), u10 (ref), RunService (copy), step (copy)
    local v132 = p126:FindFirstChild(p127);

    if v132 and v132:GetAttribute("Spec") ~= p128.Key then
        u9[v132] = nil;
        v132:Destroy();
        v132 = nil;
    end;

    local v133 = p128.Count or 6;

    if p130 == "T" or p130 == "E" then
        local math_ceil_ret = math.ceil(v133 * (p128.SmallShare or 0.5));
        v133 = math.max(2, math_ceil_ret);
    end;

    if not v132 then
        v132 = Instance.new("Frame");
        v132.Name = p127;
        v132.BackgroundTransparency = 1;
        v132.BorderSizePixel = 0;
        v132.Size = UDim2.fromScale(1, 1);
        v132:SetAttribute("Spec", p128.Key);
        v132.Parent = p126;
        local math_floor_ret = math.floor(p129 + 0.5);
        local v134 = math.max(1, math_floor_ret) * (p128.Size or 1);
        local v135 = {};

        for i = 1, v133 do
            local Frame = Instance.new("Frame");
            Frame.Name = "Mote";
            Frame.BorderSizePixel = 0;
            Frame.Size = UDim2.fromOffset(v134, v134);
            Frame.BackgroundTransparency = 1;
            Frame.Parent = v132;
            local v136 = {
                T0 = 0,
                Life = 0.01,
                Fresh = true,
                Frame = Frame
            };
            v136.Lane = p128.Lanes and p128.Lanes[i];

            if p128.Trail then
                local Frame2 = Instance.new("Frame");
                Frame2.Name = "Trail";
                Frame2.BorderSizePixel = 0;
                Frame2.Size = UDim2.fromOffset(v134, v134 * 2);
                local v137;

                if p128.Dir == 1 then
                    v137 = -v134 * 2 or v134;
                else
                    v137 = v134;
                end;

                Frame2.Position = UDim2.fromOffset(0, v137);
                Frame2.BackgroundTransparency = 1;
                Frame2.Parent = Frame;
                v136.Trail = Frame2;
            end;

            table.insert(v135, v136);
            local _ = i;
        end;

        u9[v132] = {
            Holder = p126,
            Frame = v132,
            Motes = v135,
            Spec = p128,
            Scale = p129,
            Pixel = p129,
            Spot = p130
        };
    end;

    v132.ZIndex = p131;

    for _, child in v132:GetChildren() do
        child.ZIndex = p131;

        for _, child2 in child:GetChildren() do
            child2.ZIndex = p131;
        end;
    end;

    v132.Visible = true;

    if not u10 then
        u10 = RunService.Heartbeat:Connect(step);
    end;
end;

function u4.AuraSpec(p138) -- Line: 640
    -- upvalues: BannerData (copy)
    if p138 then
        if p138 == "None" then
            p138 = false;
        else
            p138 = BannerData.Get("Aura", p138);
        end;
    end;

    if not (p138 and p138.Motes) then
        return nil;
    end;

    local table_clone_ret = table.clone(p138.Motes);
    table_clone_ret.Key = "Aura:" .. p138.Id;

    return table_clone_ret;
end;

function u4.Compose(p139, p140, p141) -- Line: 650
    -- upvalues: BannerData (copy), u4 (copy), Color3_new_ret (copy), place (copy), fadeSequence (copy), u8 (copy), flipLayer (copy), frameNames (copy), u6 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret (copy), animatePulse (copy), animateGlint (copy), u5 (copy), motes (copy), u9 (copy), u10 (ref), RunService (copy), step (copy)
    local v142 = p141 or {};
    local v143 = p140 or BannerData.Default;
    local v144 = v142.Spot or "L";
    local v145 = u4.Spots[v144];
    local v146 = v142.Scale or 2;
    local v147 = v142.Mood or "Victory";
    local v148 = v142.Tint or (u4.Moods[v147] or Color3_new_ret);
    local v149 = v142.ZIndex or (p139.ZIndex or 1);
    local Height = v142.Height;
    local v150;

    if v144 == "E" then
        v150 = v147 == "Fallen";
    else
        v150 = false;
    end;

    local v151 = v143.End or "Swallow";
    local v152 = v143.Trim or "Brass";
    local v153 = BannerData.Get("Trim", v152);
    local v154 = v145.Slice and (Height or v145.Size.Y) or v145.Size.Y;
    local v155;

    if v142.Fill == true then
        v155 = v145.Slice ~= nil;
    else
        v155 = false;
    end;

    local v156 = v142.Animate ~= false;
    local v157 = v150 and "Torn" or v151;

    if not v155 then
        p139.Size = UDim2.fromOffset(v145.Size.X * v146, v154 * v146);
    end;

    local BannerCloth = p139:FindFirstChild("BannerCloth");

    if not BannerCloth then
        BannerCloth = Instance.new("ImageLabel");
        BannerCloth.Name = "BannerCloth";
        BannerCloth.BackgroundTransparency = 1;
        BannerCloth.BorderSizePixel = 0;
        BannerCloth.Parent = p139;
    end;

    BannerCloth.ZIndex = v149;
    BannerCloth.Visible = true;
    u4.Sprite(BannerCloth, "Cloth_" .. v144 .. "_" .. v157);
    place(BannerCloth, v145, v146, v145.Slice and v154, nil, nil, v155);
    local v158, v159 = u4.DyeColour(v143, v142.ClassName);
    local Fade = BannerCloth:FindFirstChild("Fade");

    if v159 then
        if not Fade then
            Fade = Instance.new("UIGradient");
            Fade.Name = "Fade";
            Fade.Rotation = 90;
            Fade.Parent = BannerCloth;
        end;

        Fade.Color = fadeSequence(v159);
        BannerCloth.ImageColor3 = v148;
    else
        if Fade then
            Fade:Destroy();
        end;

        BannerCloth.ImageColor3 = Color3.new(v158.R * v148.R, v158.G * v148.G, v158.B * v148.B);
    end;

    local v160 = v143.Pattern or "None";

    if v145.Patterns and (v160 ~= "None" and v142.Patterns ~= false) then
        local v161 = "_" .. v157;
        local v162 = "Pattern_" .. v145.Patterns .. "_" .. v160 .. v161;
        local v163 = BannerData.Get("Pattern", v160);
        local BannerPattern = p139:FindFirstChild("BannerPattern");

        if not BannerPattern then
            BannerPattern = Instance.new("ImageLabel");
            BannerPattern.Name = "BannerPattern";
            BannerPattern.BackgroundTransparency = 1;
            BannerPattern.BorderSizePixel = 0;
            BannerPattern.Parent = p139;
        end;

        BannerPattern.ZIndex = v149 + 1;
        BannerPattern.Visible = true;
        u4.Sprite(BannerPattern, v162);
        local v164 = BannerData.Sprites[v162];
        place(BannerPattern, v145, v146, nil, v145.Pattern + Vector2.new(v164 and (v164[6] or 0) or 0, v164 and v164[7] or 0), u4.SpriteSize(v162));
        local v165;

        if v163 and (v163.Untinted and v148) then
            v165 = v148;
        else
            local v166 = u4.AccentColour(v143, v142.ClassName);
            v165 = Color3.new(v166.R * v148.R, v166.G * v148.G, v166.B * v148.B);
        end;

        BannerPattern.ImageColor3 = v165;
        local v167 = "PatternGlow_" .. v145.Patterns .. "_" .. v160 .. v161;

        if v163 and (v163.Glow and BannerData.Sprites[v167]) then
            local BannerPatternGlow = p139:FindFirstChild("BannerPatternGlow");

            if not BannerPatternGlow then
                BannerPatternGlow = Instance.new("ImageLabel");
                BannerPatternGlow.Name = "BannerPatternGlow";
                BannerPatternGlow.BackgroundTransparency = 1;
                BannerPatternGlow.BorderSizePixel = 0;
                BannerPatternGlow.Parent = p139;
            end;

            BannerPatternGlow.ZIndex = v149 + 2;
            BannerPatternGlow.Visible = true;
            u4.Sprite(BannerPatternGlow, v167);
            local v168 = BannerData.Sprites[v167];
            place(BannerPatternGlow, v145, v146, nil, v145.Pattern + Vector2.new(v168 and (v168[6] or 0) or 0, v168 and v168[7] or 0), u4.SpriteSize(v167));
            BannerPatternGlow.ImageColor3 = Color3_new_ret;

            if v163.Anim and v156 then
                u4.Animate(BannerPatternGlow, {
                    Mode = "Breathe",
                    Period = 4.2,
                    Min = 0.2,
                    Max = 1,
                    Holder = p139
                });
            else
                u8[BannerPatternGlow] = nil;
                BannerPatternGlow.ImageTransparency = 0;
            end;
        else
            local BannerPatternGlow = p139:FindFirstChild("BannerPatternGlow");

            if BannerPatternGlow then
                BannerPatternGlow.Visible = false;

                if BannerPatternGlow:IsA("ImageLabel") then
                    u4.StopGlow(BannerPatternGlow);
                end;
            end;
        end;

        local v169 = v145.Patterns == "LH" and "L" or v145.Patterns;

        if v163 and (v163.Anim == "Chains" and not v150) then
            flipLayer(p139, "BannerPatternChain", v149 + 2, v145, v146, frameNames("PatternChain_" .. v169 .. "_" .. v160 .. "_"), false, v156, 6.470588235294118);
            flipLayer(p139, "BannerPatternFire", v149 + 2, v145, v146, frameNames("PatternFire_" .. v169 .. "_" .. v160 .. "_"), false, v156, 6.470588235294118);
        else
            local BannerPatternChain = p139:FindFirstChild("BannerPatternChain");

            if BannerPatternChain then
                BannerPatternChain.Visible = false;

                if BannerPatternChain:IsA("ImageLabel") then
                    u4.StopGlow(BannerPatternChain);
                end;
            end;

            local BannerPatternFire = p139:FindFirstChild("BannerPatternFire");

            if BannerPatternFire then
                BannerPatternFire.Visible = false;

                if BannerPatternFire:IsA("ImageLabel") then
                    u4.StopGlow(BannerPatternFire);
                end;
            end;
        end;
    else
        local BannerPattern = p139:FindFirstChild("BannerPattern");

        if BannerPattern then
            BannerPattern.Visible = false;

            if BannerPattern:IsA("ImageLabel") then
                u4.StopGlow(BannerPattern);
            end;
        end;

        local BannerPatternGlow = p139:FindFirstChild("BannerPatternGlow");

        if BannerPatternGlow then
            BannerPatternGlow.Visible = false;

            if BannerPatternGlow:IsA("ImageLabel") then
                u4.StopGlow(BannerPatternGlow);
            end;
        end;

        local BannerPatternChain = p139:FindFirstChild("BannerPatternChain");

        if BannerPatternChain then
            BannerPatternChain.Visible = false;

            if BannerPatternChain:IsA("ImageLabel") then
                u4.StopGlow(BannerPatternChain);
            end;
        end;

        local BannerPatternFire = p139:FindFirstChild("BannerPatternFire");

        if BannerPatternFire then
            BannerPatternFire.Visible = false;

            if BannerPatternFire:IsA("ImageLabel") then
                u4.StopGlow(BannerPatternFire);
            end;
        end;
    end;

    local BannerTrim = p139:FindFirstChild("BannerTrim");

    if not BannerTrim then
        BannerTrim = Instance.new("ImageLabel");
        BannerTrim.Name = "BannerTrim";
        BannerTrim.BackgroundTransparency = 1;
        BannerTrim.BorderSizePixel = 0;
        BannerTrim.Parent = p139;
    end;

    BannerTrim.ZIndex = v149 + 3;
    BannerTrim.Visible = true;
    local v170 = "Trim_" .. v144 .. "_" .. v152 .. "_" .. v157;

    if not BannerData.Sprites[v170] then
        v170 = "Trim_" .. v144 .. "_Brass_" .. v157;
    end;

    u4.Sprite(BannerTrim, v170);
    place(BannerTrim, v145, v146, v145.Slice and v154, nil, nil, v155);
    BannerTrim.ImageColor3 = v142.TrimTint or Color3_new_ret;
    local v171;

    if v153 then
        v171 = v153.Anim;
    else
        v171 = v153;
    end;

    local v172 = v171 and (u6[v171] or {}) or {};
    local Glow = v172.Glow;
    local v173 = "TrimGlow_" .. v144 .. "_" .. v152 .. "_" .. v157;

    if Glow == "Glint" then
        v173 = "TrimGlint_" .. v144 .. "_" .. v152 .. "_" .. v157;
    end;

    if v153 and (v153.Glow or v171) and BannerData.Sprites[v173] then
        local BannerTrimGlow = p139:FindFirstChild("BannerTrimGlow");

        if not BannerTrimGlow then
            BannerTrimGlow = Instance.new("ImageLabel");
            BannerTrimGlow.Name = "BannerTrimGlow";
            BannerTrimGlow.BackgroundTransparency = 1;
            BannerTrimGlow.BorderSizePixel = 0;
            BannerTrimGlow.Parent = p139;
        end;

        BannerTrimGlow.ZIndex = v149 + 4;
        BannerTrimGlow.Visible = true;
        u4.Sprite(BannerTrimGlow, v173);
        place(BannerTrimGlow, v145, v146, v145.Slice and v154, nil, nil, v155);

        if v156 then
            if Glow == "Pulse" then
                animatePulse(BannerTrimGlow, v172.Colour);
            elseif Glow == "Glint" then
                animateGlint(BannerTrimGlow, v171);
            else
                u4.AnimateGlow(BannerTrimGlow, v171 == "Molten");
            end;
        else
            u4.StopGlow(BannerTrimGlow);
            BannerTrimGlow.ImageColor3 = Glow == "Glint" and Color3_fromRGB_ret5 or Glow == "Pulse" and (v172.Colour or Color3_fromRGB_ret4) or Color3_fromRGB_ret;
            BannerTrimGlow.ImageTransparency = Glow == "Glint" and 1 or 0;
        end;
    else
        local BannerTrimGlow = p139:FindFirstChild("BannerTrimGlow");

        if BannerTrimGlow then
            BannerTrimGlow.Visible = false;

            if BannerTrimGlow:IsA("ImageLabel") then
                u4.StopGlow(BannerTrimGlow);
            end;
        end;
    end;

    if v172.Flame and not v150 then
        flipLayer(p139, "BannerTrimFlame", v149 + 5, v145, v146, frameNames("TrimFlame_" .. v144 .. "_" .. v152 .. "_" .. v157 .. "_"), v144 == "T", v156);
    else
        local BannerTrimFlame = p139:FindFirstChild("BannerTrimFlame");

        if BannerTrimFlame then
            BannerTrimFlame.Visible = false;

            if BannerTrimFlame:IsA("ImageLabel") then
                u4.StopGlow(BannerTrimFlame);
            end;
        end;
    end;

    if v172.Top and v145.Socket then
        flipLayer(p139, "BannerTrimTop", v149 + 5, v145, v146, frameNames("TrimTop_L_" .. v152 .. "_"), false, v156);
    else
        local BannerTrimTop = p139:FindFirstChild("BannerTrimTop");

        if BannerTrimTop then
            BannerTrimTop.Visible = false;

            if BannerTrimTop:IsA("ImageLabel") then
                u4.StopGlow(BannerTrimTop);
            end;
        end;
    end;

    if v172.Corona and v145.Socket then
        flipLayer(p139, "BannerTrimCorona", v149 + 2, v145, v146, frameNames("TrimCorona_L_" .. v152 .. "_"), false, v156);
    else
        local BannerTrimCorona = p139:FindFirstChild("BannerTrimCorona");

        if BannerTrimCorona then
            BannerTrimCorona.Visible = false;

            if BannerTrimCorona:IsA("ImageLabel") then
                u4.StopGlow(BannerTrimCorona);
            end;
        end;
    end;

    if v172.Edge and not v150 then
        flipLayer(p139, "BannerTrimEdge", v149 - 1, v145, v146, frameNames("TrimEdge_" .. v144 .. "_" .. v152 .. "_" .. v157 .. "_"), false, v156, 16.842105263157894);
    else
        local BannerTrimEdge = p139:FindFirstChild("BannerTrimEdge");

        if BannerTrimEdge then
            BannerTrimEdge.Visible = false;

            if BannerTrimEdge:IsA("ImageLabel") then
                u4.StopGlow(BannerTrimEdge);
            end;
        end;
    end;

    local v174;

    if v171 then
        v174 = u5[v171];
    else
        v174 = v171;
    end;

    if v174 and (v156 and (not v150 and v142.Motes ~= false)) then
        v174.Key = "Trim:" .. v171;
        motes(p139, "BannerMotes", v174, v146, v144, v149 + 6);
    else
        local BannerMotes = p139:FindFirstChild("BannerMotes");

        if BannerMotes then
            u9[BannerMotes] = nil;
            BannerMotes:Destroy();
        end;
    end;

    local v175 = v142.AuraSpec or u4.AuraSpec(v143.Aura);

    if v175 and (v156 and v142.Aura ~= false) then
        motes(p139, "BannerAura", v175, v146, v144, v149 + 6);
    else
        local BannerAura = p139:FindFirstChild("BannerAura");

        if BannerAura then
            u9[BannerAura] = nil;
            BannerAura:Destroy();
        end;
    end;

    if v142.Cord ~= nil or p139:FindFirstChild("BannerCord") then
        u4.Cord(p139, v142.Cord, {
            Spot = v144,
            Scale = v146,
            ZIndex = v149 + 6,
            Tint = v148
        });
    end;

    local Aura = v143.Aura;

    if Aura then
        if v143.Aura == "None" then
            Aura = false;
        else
            Aura = BannerData.Get("Aura", v143.Aura);
        end;
    end;

    if Aura then
        Aura = Aura.Corona;
    end;

    local v176;

    if Aura then
        v176 = "AuraCorona_" .. v144 .. "_" .. Aura.Sprite .. "_" .. v157;
    else
        v176 = Aura;
    end;

    if v176 and (BannerData.Sprites[v176] and v142.Aura ~= false) then
        local BannerAuraCorona = p139:FindFirstChild("BannerAuraCorona");

        if not BannerAuraCorona then
            BannerAuraCorona = Instance.new("ImageLabel");
            BannerAuraCorona.Name = "BannerAuraCorona";
            BannerAuraCorona.BackgroundTransparency = 1;
            BannerAuraCorona.BorderSizePixel = 0;
            BannerAuraCorona.Parent = p139;
        end;

        BannerAuraCorona.ZIndex = v149 - 1;
        BannerAuraCorona.Visible = true;
        u4.Sprite(BannerAuraCorona, v176);
        BannerAuraCorona.AnchorPoint = Vector2.zero;

        if v145.Slice then
            BannerAuraCorona.ScaleType = Enum.ScaleType.Slice;
            BannerAuraCorona.SliceCenter = Rect.new(v145.Slice.Min.X + 5, v145.Slice.Min.Y + 5, v145.Slice.Max.X + 5, v145.Slice.Max.Y + 5);
            BannerAuraCorona.SliceScale = v146;
            BannerAuraCorona.Size = v155 and UDim2.new(1, 10 * v146, 1, 10 * v146) or UDim2.fromOffset((v145.Size.X + 10) * v146, (v154 + 10) * v146);
        else
            BannerAuraCorona.ScaleType = Enum.ScaleType.Stretch;
            BannerAuraCorona.Size = UDim2.fromOffset((v145.Size.X + 10) * v146, (v145.Size.Y + 10) * v146);
        end;

        BannerAuraCorona.Position = UDim2.fromOffset(-5 * v146, -5 * v146);
        BannerAuraCorona.ImageColor3 = v148;

        if not v156 then
            u8[BannerAuraCorona] = nil;
            BannerAuraCorona.ImageTransparency = 0.3;

            return p139;
        end;

        u8[BannerAuraCorona] = {
            Mode = "Flicker",
            Level = 1,
            Next = 0,
            Flicker = Aura.Flicker or { 0.35, 1 },
            Hold = Aura.Hold or { 0.06, 0.16 },
            Holder = p139
        };

        if not u10 then
            u10 = RunService.Heartbeat:Connect(step);

            return p139;
        end;
    else
        local BannerAuraCorona = p139:FindFirstChild("BannerAuraCorona");

        if BannerAuraCorona then
            BannerAuraCorona.Visible = false;

            if BannerAuraCorona:IsA("ImageLabel") then
                u4.StopGlow(BannerAuraCorona);
            end;
        end;
    end;

    return p139;
end;

function u4.Nudge(p177, p178) -- Line: 837
    local Attribute = p177:GetAttribute("SigilHome");

    if typeof(Attribute) ~= "UDim2" then
        if not p178 then
            return;
        end;

        Attribute = p177.Position;
        p177:SetAttribute("SigilHome", Attribute);
    end;

    if not p178 then
        p177.Position = Attribute;

        return;
    end;

    local ImageRectSize = p177.ImageRectSize;

    if ImageRectSize.X <= 0 or ImageRectSize.Y <= 0 then
        ImageRectSize = Vector2.new(16, 16);
    end;

    local Size = p177.Size;
    local v179 = p178[1] / ImageRectSize.X;
    local v180 = p178[2] / ImageRectSize.Y;
    p177.Position = Attribute + UDim2.new(Size.X.Scale * v179, Size.X.Offset * v179, Size.Y.Scale * v180, Size.Y.Offset * v180);
end;

function u4.Sigil(p181, p182, p183, p184) -- Line: 857
    -- upvalues: BannerData (copy), frameNames (copy), u8 (copy), ClassData (copy), Color3_new_ret (copy), u4 (copy), Color3_fromRGB_ret6 (copy)
    local v185 = p182 and p182.Sigil or "Crest";
    local SigilFlame = p181:FindFirstChild("SigilFlame");
    local v186;

    if v185 == "Crest" then
        v186 = nil;
    else
        v186 = BannerData.Get("Sigil", v185) or nil;
    end;

    local v187 = v186 and (v186.Flame and BannerData.Sprites["Sigil_" .. v185]) and (frameNames("SigilFlame_" .. v185 .. "_") or {}) or {};

    if SigilFlame and #v187 == 0 then
        SigilFlame.Visible = false;
        u8[SigilFlame] = nil;
    end;

    if v185 == "Crest" or not BannerData.Sprites["Sigil_" .. v185] then
        p181.Image = p184 or (ClassData[p183] and ClassData[p183].Glyph or "");
        p181.ImageRectOffset = Vector2.zero;
        p181.ImageRectSize = Vector2.zero;
        p181.ImageColor3 = Color3_new_ret;
        u4.Nudge(p181, nil);

        return false;
    end;

    u4.Sprite(p181, "Sigil_" .. v185);
    u4.Nudge(p181, BannerData.SigilNudge and BannerData.SigilNudge[v185]);
    p181.ImageColor3 = v186 and (v186.Untinted and Color3_new_ret) or Color3_fromRGB_ret6;

    if #v187 > 0 then
        if not SigilFlame then
            SigilFlame = Instance.new("ImageLabel");
            SigilFlame.Name = "SigilFlame";
            SigilFlame.BackgroundTransparency = 1;
            SigilFlame.BorderSizePixel = 0;
            SigilFlame.Size = UDim2.fromScale(1, 1);
            SigilFlame.ResampleMode = Enum.ResamplerMode.Pixelated;
            SigilFlame.Parent = p181;
        end;

        SigilFlame.ZIndex = p181.ZIndex;
        SigilFlame.Visible = true;
        local v188 = BannerData.Sprites[v187[1]];

        if v188 then
            SigilFlame.Image = BannerData.Sheets[v188[1]];
            SigilFlame.ImageRectOffset = Vector2.new(v188[2], v188[3]);
            SigilFlame.ImageRectSize = Vector2.new(v188[4], v188[5]);
        end;

        u4.Animate(SigilFlame, {
            Mode = "Flip",
            Rate = 5.555555555555555,
            Frames = v187,
            Holder = p181
        });
    end;

    return true;
end;

function u4.Charm(p189, p190) -- Line: 895
    -- upvalues: u4 (copy), Color3_new_ret (copy), BannerData (copy), u8 (copy)
    local v191 = p190 and p190.Charm or "None";
    local CharmGlow = p189:FindFirstChild("CharmGlow");
    local v192 = "CharmGlow_" .. v191;

    if v191 == "None" then
        p189.Visible = false;

        return false;
    end;

    p189.Visible = u4.Sprite(p189, "Charm_" .. v191);
    p189.ImageColor3 = Color3_new_ret;

    if p189.Visible and BannerData.Sprites[v192] then
        if not CharmGlow then
            CharmGlow = Instance.new("ImageLabel");
            CharmGlow.Name = "CharmGlow";
            CharmGlow.BackgroundTransparency = 1;
            CharmGlow.BorderSizePixel = 0;
            CharmGlow.Size = UDim2.fromScale(1, 1);
            CharmGlow.Parent = p189;
        end;

        CharmGlow.ZIndex = p189.ZIndex;
        CharmGlow.Visible = true;
        u4.Sprite(CharmGlow, v192);
        u4.Animate(CharmGlow, {
            Mode = "Breathe",
            Period = 2.8,
            Min = 0.2,
            Max = 1,
            Holder = p189
        });
    elseif CharmGlow then
        CharmGlow.Visible = false;
        u8[CharmGlow] = nil;
    end;

    return p189.Visible;
end;

function u4.CharmY(p193, p194) -- Line: 925
    -- upvalues: BannerData (copy)
    return BannerData.CharmY["Cloth_" .. p193 .. "_" .. (p194 and p194.End or "Swallow")] or 0;
end;

function u4.Tassels(p195) -- Line: 929
    local v196 = p195 and (p195.End or "Swallow") or "Swallow";

    return (v196 == "Swallow" or v196 == "Triple") and "Corners" or (v196 == "Point" and (p195.Charm or "None") == "None" and "Middle" or nil);
end;

function u4.Pieces(p197, p198, p199, p200) -- Line: 940
    -- upvalues: u8 (copy), Color3_new_ret (copy), u4 (copy)
    local v201 = p200 or {};
    local v202 = p197:FindFirstChild(p198);

    if not p199 or #p199 == 0 then
        if v202 then
            v202.Visible = false;

            for _, child in v202:GetChildren() do
                u8[child] = nil;
            end;
        end;

        return false;
    end;

    local v203 = v201.Scale or 2;
    local v204 = v201.ZIndex or (p197.ZIndex or 1);
    local v205 = v201.Origin or Vector2.zero;

    if not v202 then
        v202 = Instance.new("Frame");
        v202.Name = p198;
        v202.BackgroundTransparency = 1;
        v202.BorderSizePixel = 0;
        v202.Size = UDim2.fromScale(1, 1);
        v202.Parent = p197;
    end;

    v202.ZIndex = v204;
    v202.Visible = true;

    for i, v in p199 do
        local v206 = v202:FindFirstChild("Part" .. i);

        if not v206 then
            v206 = Instance.new("ImageLabel");
            v206.Name = "Part" .. i;
            v206.BackgroundTransparency = 1;
            v206.BorderSizePixel = 0;
            v206.ResampleMode = Enum.ResamplerMode.Pixelated;
            v206.Parent = v202;
        end;

        v206.Image = v.Image;
        v206.ImageRectOffset = v.Offset;
        v206.ImageRectSize = v.Size;
        v206.Size = UDim2.fromOffset(v.Size.X * v203, v.Size.Y * v203);
        v206.Position = UDim2.fromOffset(v205.X + v.At.X * v203, v205.Y + v.At.Y * v203);
        v206.ImageColor3 = v.Colour or Color3_new_ret;
        v206.ZIndex = v204 + (v.Z or 0);
        v206.Visible = true;

        if v.Breathe then
            u4.Animate(v206, {
                Mode = "Breathe",
                Period = v.Breathe.Period,
                Min = v.Breathe.Min,
                Max = v.Breathe.Max,
                Phase = v.Breathe.Phase,
                Holder = v201.Holder or p197
            });
        elseif v.Frames then
            u4.Animate(v206, {
                Mode = "Flip",
                Fixed = true,
                Frames = v.Frames,
                Rate = v.Rate,
                Resolve = v.Resolve,
                Holder = v201.Holder or p197
            });
            v206.ImageTransparency = v.Transparency or 0;
        else
            u8[v206] = nil;
            v206.ImageTransparency = v.Transparency or 0;
        end;
    end;

    for _, child in v202:GetChildren() do
        local v207 = tonumber(string.match(child.Name, "^Part(%d+)$"));

        if v207 and #p199 < v207 then
            child.Visible = false;
            u8[child] = nil;
        end;
    end;

    return true;
end;

u4.CordSheet = "rbxassetid://80596690668110";
u4.CordSprites = {
    Cord_E_Dye = { 85, 30, 58, 23, 0, -1 },
    Cord_E_Hi = { 145, 30, 58, 23, 0, -1 },
    Cord_E_Ink = { 0, 60, 58, 23, 0, -1 },
    Cord_E_Tag = { 60, 60, 58, 23, 0, -1 },
    Cord_L_Dye = { 0, 0, 83, 28, 0, 8 },
    Cord_L_Hi = { 85, 0, 83, 28, 0, 8 },
    Cord_L_Ink = { 170, 0, 83, 28, 0, 8 },
    Cord_L_Tag = { 0, 30, 83, 28, 0, 8 },
    Cord_T_Dye = { 120, 60, 59, 13, 0, -1 },
    Cord_T_Hi = { 181, 60, 59, 13, 0, -1 },
    Cord_T_Ink = { 0, 85, 59, 13, 0, -1 },
    Cord_T_Tag = { 61, 85, 59, 13, 0, -1 },
    Mini5_Anvil = { 239, 85, 5, 5 },
    Mini5_Bell = { 246, 85, 5, 5 },
    Mini5_Boss = { 0, 100, 5, 5 },
    Mini5_Chalice = { 7, 100, 5, 5 },
    Mini5_Crown = { 14, 100, 5, 5 },
    Mini5_Flag = { 21, 100, 5, 5 },
    Mini5_Flame = { 28, 100, 5, 5 },
    Mini5_Keep = { 35, 100, 5, 5 },
    Mini5_Key = { 42, 100, 5, 5 },
    Mini5_Lantern = { 49, 100, 5, 5 },
    Mini5_Moon = { 56, 100, 5, 5 },
    Mini5_Skull = { 63, 100, 5, 5 },
    Mini5_Star = { 70, 100, 5, 5 },
    Mini7_Anvil = { 122, 85, 7, 7 },
    Mini7_Bell = { 131, 85, 7, 7 },
    Mini7_Boss = { 140, 85, 7, 7 },
    Mini7_Chalice = { 149, 85, 7, 7 },
    Mini7_Crown = { 158, 85, 7, 7 },
    Mini7_Flag = { 167, 85, 7, 7 },
    Mini7_Flame = { 176, 85, 7, 7 },
    Mini7_Keep = { 185, 85, 7, 7 },
    Mini7_Key = { 194, 85, 7, 7 },
    Mini7_Lantern = { 203, 85, 7, 7 },
    Mini7_Moon = { 212, 85, 7, 7 },
    Mini7_Skull = { 221, 85, 7, 7 },
    Mini7_Star = { 230, 85, 7, 7 },
    Mini7_Moonslip = { 80, 98, 7, 7 },
    Mini5_Moonslip = { 90, 100, 5, 5 }
};
u4.CordSpots = {
    L = {
        Art = "L",
        MiniSize = 7,
        Mini = Vector2.new(38, 25)
    },
    LH = {
        Art = "L",
        MiniSize = 7,
        Mini = Vector2.new(38, 25)
    },
    T = {
        Art = "T",
        Shift = 5
    },
    E = {
        Art = "E",
        MiniSize = 5,
        Mini = Vector2.new(25, 13)
    }
};
local u208 = {};

function u4.CordInfo(p209) -- Line: 1025
    -- upvalues: u208 (copy), HttpService (copy), u4 (copy)
    if type(p209) == "string" then
        if p209 == "" then
            return nil;
        end;

        local v210 = u208[p209];

        if v210 == nil then
            local success, result = pcall(HttpService.JSONDecode, HttpService, p209);
            v210 = success and u4.CordInfo(result) or false;
            u208[p209] = v210;
        end;

        return v210 or nil;
    end;

    if type(p209) ~= "table" then
        return nil;
    end;

    if typeof(p209.Dye) == "Color3" and typeof(p209.Tag) == "Color3" then
        return p209;
    end;

    local function colour(p211) -- Line: 1038
        if type(p211) == "table" and (type(p211[1]) == "number" and (type(p211[2]) == "number" and type(p211[3]) == "number")) then
            return Color3.fromRGB(math.clamp(p211[1], 0, 255), math.clamp(p211[2], 0, 255), (math.clamp(p211[3], 0, 255)));
        end;

        return nil;
    end;

    local v212 = colour(p209.D);
    local v213 = colour(p209.T);

    return v212 and v213 and {
        Dye = v212,
        Tag = v213,
        Sigil = type(p209.S) == "string" and (p209.S or "Boss") or "Boss"
    } or nil;
end;

function u4.Cord(p214, p215, p216) -- Line: 1047
    -- upvalues: u4 (copy), Color3_new_ret (copy)
    local v217 = p216 or {};
    local v218 = u4.CordInfo(p215);
    local v219 = u4.CordSpots[v217.Spot or "L"];
    local BannerCord = p214:FindFirstChild("BannerCord");

    if not (v218 and v219) then
        if BannerCord then
            BannerCord.Visible = false;
        end;

        return false;
    end;

    local v220 = v217.Scale or 2;
    local v221 = v217.ZIndex or (p214.ZIndex or 1);
    local v222 = v217.Tint or Color3_new_ret;

    if not BannerCord then
        BannerCord = Instance.new("Frame");
        BannerCord.Name = "BannerCord";
        BannerCord.BackgroundTransparency = 1;
        BannerCord.BorderSizePixel = 0;
        BannerCord.Size = UDim2.fromScale(1, 1);
        BannerCord.Parent = p214;
    end;

    BannerCord.ZIndex = v221;
    BannerCord.Visible = true;
    local v223 = {
        {
            "Dye",
            "Cord_" .. v219.Art .. "_Dye",
            v218.Dye,
            0
        },
        {
            "Tag",
            "Cord_" .. v219.Art .. "_Tag",
            v218.Tag,
            0
        },
        {
            "Hi",
            "Cord_" .. v219.Art .. "_Hi",
            Color3_new_ret,
            0.62
        },
        {
            "Ink",
            "Cord_" .. v219.Art .. "_Ink",
            Color3_new_ret,
            0
        }
    };

    if v219.Mini then
        local v224 = "Mini" .. v219.MiniSize .. "_" .. v218.Sigil;

        if not u4.CordSprites[v224] then
            v224 = "Mini" .. v219.MiniSize .. "_Boss";
        end;

        table.insert(v223, {
            "Mini",
            v224,
            Color3_new_ret,
            0
        });
    end;

    local v225 = {};

    for _, v in v223 do
        local v226 = v[1];
        local v227 = v[3];
        local v228 = v[4];
        local v229 = u4.CordSprites[v[2]];
        local v230 = BannerCord:FindFirstChild(v226);

        if v229 then
            v225[v226] = true;

            if not v230 then
                v230 = Instance.new("ImageLabel");
                v230.Name = v226;
                v230.BackgroundTransparency = 1;
                v230.BorderSizePixel = 0;
                v230.ResampleMode = Enum.ResamplerMode.Pixelated;
                v230.Image = u4.CordSheet;
                v230.Parent = BannerCord;
            end;

            local v231 = v226 == "Mini" and v219.Mini or Vector2.new(v229[5] or 0, v229[6] or 0);
            v230.ImageRectOffset = Vector2.new(v229[1], v229[2]);
            v230.ImageRectSize = Vector2.new(v229[3], v229[4]);
            v230.Size = UDim2.fromOffset(v229[3] * v220, v229[4] * v220);
            v230.Position = UDim2.fromOffset(v231.X * v220, (v231.Y + (v219.Shift or 0)) * v220);
            v230.ImageColor3 = Color3.new(v227.R * v222.R, v227.G * v222.G, v227.B * v222.B);
            v230.ImageTransparency = v228;
            v230.ZIndex = v221;
            v230.Visible = true;
        end;
    end;

    for _, child in BannerCord:GetChildren() do
        if child:IsA("ImageLabel") and not v225[child.Name] then
            child.Visible = false;
        end;
    end;

    return true;
end;

return u4;