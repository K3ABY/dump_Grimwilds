-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local Random_new_ret = Random.new();
local Color3_fromRGB_ret = Color3.fromRGB(255, 150, 60);
local Color3_fromRGB_ret2 = Color3.fromRGB(170, 228, 96);
local v1 = {};

local function skills(p2) -- Line: 14
    -- upvalues: FX (copy)
    return FX.Skills:FindFirstChild(p2);
end;

function v1.GoblinSkullBolt(u3, p4, p5, p6) -- Line: 18
    -- upvalues: FX (copy), Color3_fromRGB_ret (copy)
    local GoblinSkullBolt = FX.Skills:FindFirstChild("GoblinSkullBolt");
    local u7 = u3:BodyPart(p5);
    local _, v8 = u3:StaffHead(p4);

    if not (GoblinSkullBolt and (u7 and v8)) then
        return;
    end;

    local Impact = GoblinSkullBolt:FindFirstChild("Impact");
    u3:FlyBolt(v8.Position, function() -- Line: 24
        -- upvalues: u7 (copy)
        return u7.Position;
    end, p6 or 0.32, GoblinSkullBolt:FindFirstChild("Projectile"), "rbxassetid://116771627401470", Color3_fromRGB_ret, 0.8, 0.9, function(p9) -- Line: 26
        -- upvalues: Impact (copy), u3 (copy)
        if Impact then
            u3:TriggerEmitters(u3:PlaceEffect(Impact, workspace.Terrain, CFrame.new(p9)));
        end;

        u3:CameraShake(0.14, 0.15);
    end);
end;

function v1.GoblinMendStream(u10, u11, u12) -- Line: 34
    -- upvalues: FX (copy), GameSpeed (copy), Random_new_ret (copy), Color3_fromRGB_ret2 (copy)
    local GoblinMend = FX.Skills:FindFirstChild("GoblinMend");

    if GoblinMend then
        GoblinMend = GoblinMend:FindFirstChild("Mote");
    end;

    if not GoblinMend then
        return;
    end;

    for i = 0, 4 do
        GameSpeed.Delay(i * 0.18, function() -- Line: 39
            -- upvalues: u10 (copy), u11 (copy), u12 (copy), Random_new_ret (ref), GoblinMend (copy), Color3_fromRGB_ret2 (ref)
            local _, v13 = u10:StaffHead(u11);
            local u14 = u10:BodyPart(u12);

            if not (v13 and u14) then
                return;
            end;

            local v15 = Random_new_ret:NextNumber(-0.5, 0.5);
            local v16 = Random_new_ret:NextNumber(-0.8, 0.8);
            local Vector3_new_ret = Vector3.new(v15, v16, Random_new_ret:NextNumber(-0.5, 0.5));
            u10:FlyBolt(v13.Position, function() -- Line: 44
                -- upvalues: u14 (copy), Vector3_new_ret (copy)
                return u14.Position + Vector3_new_ret;
            end, 0.55, GoblinMend, "rbxassetid://116771627401470", Color3_fromRGB_ret2, 0.3, Random_new_ret:NextNumber(1.2, 2.2));
        end);
        local _ = i;
    end;
end;

local RunService = game:GetService("RunService");
local TweenService = game:GetService("TweenService");
local Debris = game:GetService("Debris");
local Color3_fromRGB_ret3 = Color3.fromRGB(214, 172, 74);
local Color3_fromRGB_ret4 = Color3.fromRGB(150, 110, 36);

local function coinFolder() -- Line: 59
    return workspace:FindFirstChild("IgnoreFolder") or workspace;
end;

local function makeCoin(p17) -- Line: 63
    -- upvalues: Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret3 (copy)
    local Part = Instance.new("Part");
    Part.Name = "SwindlerCoin";
    Part.Shape = Enum.PartType.Cylinder;
    Part.Size = Vector3.new(0.07, 0.34, 0.34);
    Part.Color = p17 % 3 == 0 and Color3_fromRGB_ret4 or Color3_fromRGB_ret3;
    Part.Material = Enum.Material.Metal;
    Part.Anchored = true;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Parent = workspace:FindFirstChild("IgnoreFolder") or workspace;

    return Part;
end;

local function feetY(p18, p19) -- Line: 79
    local v20 = nil;

    for _, v in { "Left Leg", "Right Leg" } do
        local v21;

        if p18 then
            v21 = p18:FindFirstChild(v);
        else
            v21 = p18;
        end;

        if v21 then
            local v22 = v21.Position.Y - v21.Size.Y / 2;

            if v20 then
                v20 = math.min(v20, v22) or v22;
            else
                v20 = v22;
            end;
        end;
    end;

    return v20 or p19;
end;

local function tumble(u23, p24, p25, u26, u27) -- Line: 91
    -- upvalues: Random_new_ret (copy), GameSpeed (copy), RunService (copy), TweenService (copy), Debris (copy)
    local u28 = p24;
    local u29 = p25;
    local v30 = Random_new_ret:NextNumber(-14, 14);
    local v31 = Random_new_ret:NextNumber(-14, 14);
    local Vector3_new_ret = Vector3.new(v30, v31, Random_new_ret:NextNumber(-14, 14));
    local v32 = Random_new_ret:NextNumber(0, 6);
    local v33 = Random_new_ret:NextNumber(0, 6);
    local Vector3_new_ret2 = Vector3.new(v32, v33, Random_new_ret:NextNumber(0, 6));
    local u34 = 0;
    local u35 = false;
    local u36 = GameSpeed.Clock();
    local u37 = nil;
    u37 = RunService.Heartbeat:Connect(function(p38) -- Line: 100
        -- upvalues: u23 (copy), u37 (ref), GameSpeed (ref), u35 (ref), u29 (ref), u28 (ref), Vector3_new_ret2 (ref), Vector3_new_ret (ref), u26 (copy), u34 (ref), u36 (copy), u27 (copy), TweenService (ref), Debris (ref)
        if not u23.Parent then
            u37:Disconnect();

            return;
        end;

        local v39 = math.min(p38, 0.05) * GameSpeed.Get();

        if not u35 then
            u29 = u29 + Vector3.new(0, -60 * v39, 0);
            u28 = u28 + u29 * v39;
            Vector3_new_ret2 = Vector3_new_ret2 + Vector3_new_ret * v39;

            if u28.Y <= u26 + 0.04 and u29.Y < 0 then
                u28 = Vector3.new(u28.X, u26 + 0.04, u28.Z);
                u34 = u34 + 1;

                if u34 >= 2 or math.abs(u29.Y) < 4 then
                    u35 = true;
                    Vector3_new_ret2 = Vector3.new(0, Vector3_new_ret2.Y, 1.5707963267948966);
                else
                    u29 = Vector3.new(u29.X * 0.45, -u29.Y * 0.32, u29.Z * 0.45);
                    Vector3_new_ret = Vector3_new_ret * 0.5;
                end;
            end;

            u23.CFrame = CFrame.new(u28) * CFrame.Angles(0, Vector3_new_ret2.Y, 0) * CFrame.Angles(Vector3_new_ret2.X, 0, Vector3_new_ret2.Z);
        end;

        if u27 <= GameSpeed.Clock() - u36 then
            u37:Disconnect();
            TweenService:Create(u23, GameSpeed.TweenInfo(0.45), {
                Transparency = 1
            }):Play();
            Debris:AddItem(u23, 0.6);
        end;
    end);
end;

function v1.SwindlerCoinSpill(p40, p41, p42, p43) -- Line: 131
    -- upvalues: feetY (copy), makeCoin (copy), Random_new_ret (copy), tumble (copy)
    local v44;

    if p41 then
        v44 = p41:FindFirstChild("Sack_Sack");
    else
        v44 = p41;
    end;

    local v45 = p40:BodyPart(p41);
    local v46 = v44 and v44.Position;

    if not v46 then
        if v45 then
            v46 = v45.Position;
        else
            v46 = v45;
        end;
    end;

    if not v46 then
        return;
    end;

    local v47 = feetY(p41, v46.Y - 2.4);
    local v48 = p43 or 1;

    for i = 1, p42 or 4 do
        local v49 = makeCoin(i);
        local v50 = Random_new_ret:NextNumber(-0.3, 0.3);
        local v51 = Random_new_ret:NextNumber(0, 0.3);
        local v52 = v46 + Vector3.new(v50, v51, Random_new_ret:NextNumber(-0.3, 0.3));
        v49.CFrame = CFrame.new(v52);
        local v53 = Random_new_ret:NextNumber(-1, 1);
        local Vector3_new_ret = Vector3.new(v53, 0, Random_new_ret:NextNumber(-1, 1));
        local v54 = (Vector3_new_ret.Magnitude < 0.1 and Vector3.new(1, 0, 0) or Vector3_new_ret).Unit * Random_new_ret:NextNumber(3, 6) * v48;
        local v55 = Random_new_ret:NextNumber(9, 14) * math.sqrt(v48);
        tumble(v49, v52, v54 + Vector3.new(0, v55, 0), v47, Random_new_ret:NextNumber(1.4, 2));
        local _ = i;
    end;

    p40:PlaySFX("SwindlerCoins", v44 or v45);
end;

function v1.SwindlerCoinToss(u56, u57, p58, p59, p60) -- Line: 152
    -- upvalues: feetY (copy), GameSpeed (copy), makeCoin (copy), Random_new_ret (copy), RunService (copy), tumble (copy)
    local u61 = u56:BodyPart(p58);

    if not (u57 and u61) then
        return;
    end;

    local u62 = feetY(p58, u61.Position.Y - 3);
    local u63 = p60 or 0.32;
    GameSpeed.Delay(p59 or 0.5, function() -- Line: 157
        -- upvalues: u57 (copy), u61 (copy), makeCoin (ref), Random_new_ret (ref), GameSpeed (ref), RunService (ref), u63 (copy), tumble (ref), u62 (copy), u56 (copy)
        local v64 = u57:FindFirstChild("Left Arm");

        if not (v64 and u61.Parent) then
            return;
        end;

        local Position = (v64.CFrame * CFrame.new(0, -v64.Size.Y / 2, 0)).Position;

        for i = 1, 9 do
            local u65 = makeCoin(i);
            u65.CFrame = CFrame.new(Position);
            local v66 = Random_new_ret:NextNumber(-0.6, 0.6);
            local v67 = Random_new_ret:NextNumber(-0.5, 0.7);
            local Vector3_new_ret = Vector3.new(v66, v67, Random_new_ret:NextNumber(-0.6, 0.6));
            local u68 = Random_new_ret:NextNumber(1.2, 2.4);
            local u69 = Random_new_ret:NextNumber(10, 20);
            GameSpeed.Delay((i - 1) * 0.015, function() -- Line: 167
                -- upvalues: GameSpeed (ref), RunService (ref), u65 (copy), u63 (ref), u61 (ref), Position (copy), Vector3_new_ret (copy), u68 (copy), u69 (copy), Random_new_ret (ref), tumble (ref), u62 (ref)
                local u70 = GameSpeed.Clock();
                local u71 = nil;
                u71 = RunService.Heartbeat:Connect(function() -- Line: 170
                    -- upvalues: u65 (ref), u71 (ref), GameSpeed (ref), u70 (copy), u63 (ref), u61 (ref), Position (ref), Vector3_new_ret (ref), u68 (ref), u69 (ref), Random_new_ret (ref), tumble (ref), u62 (ref)
                    if not u65.Parent then
                        u71:Disconnect();

                        return;
                    end;

                    local v72 = (GameSpeed.Clock() - u70) / u63;
                    local math_clamp_ret = math.clamp(v72, 0, 1);
                    local v73 = (u61.Parent and u61.Position or Position) + Vector3_new_ret;
                    local v74 = Position:Lerp(v73, math_clamp_ret) + Vector3.new(0, u68 * 4 * math_clamp_ret * (1 - math_clamp_ret), 0);
                    u65.CFrame = CFrame.new(v74) * CFrame.Angles(math_clamp_ret * u69, math_clamp_ret * u69 * 0.7, 0);

                    if math_clamp_ret >= 1 then
                        u71:Disconnect();
                        local v75 = (v73 - Position) * Vector3.new(1, 0, 1);
                        local v76 = v75.Magnitude > 0.01 and v75.Unit or Vector3.new(0, 0, 1);
                        local v77 = Random_new_ret:NextNumber(-1, 1);
                        local v78 = Vector3.new(v77, 0, Random_new_ret:NextNumber(-1, 1)) * 3 - v76 * Random_new_ret:NextNumber(1, 3);
                        local v79 = Random_new_ret:NextNumber(4, 8);
                        tumble(u65, v74, v78 + Vector3.new(0, v79, 0), u62, Random_new_ret:NextNumber(1.3, 1.9));
                    end;
                end);
            end);
            local _ = i;
        end;

        GameSpeed.Delay(u63, function() -- Line: 189
            -- upvalues: u61 (ref), u56 (ref)
            if u61.Parent then
                u56:PlaySFX("SwindlerCoins", u61);
            end;
        end);
    end);
end;

function v1.SwindlerSackBurst(u80, p81) -- Line: 197
    -- upvalues: GameSpeed (copy)
    u80:SwindlerCoinSpill(p81, 14, 1.4);
    local u82 = u80:BodyPart(p81);
    GameSpeed.Delay(0.8, function() -- Line: 200
        -- upvalues: u82 (copy), u80 (copy)
        if u82 and u82.Parent then
            u80:PlaySFX("SwindlerSnatch", u82);
        end;
    end);
end;

return v1;