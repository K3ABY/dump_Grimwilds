-- Decompiled with Potassium's decompiler.

local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local v1 = {};
local v2 = {};
v1.SkillHooks = v2;

local function template(p3) -- Line: 22
    -- upvalues: FX (copy)
    local HeartTwins = FX.Skills:FindFirstChild("HeartTwins");

    if HeartTwins then
        HeartTwins = HeartTwins.Forge:FindFirstChild(p3);
    end;

    return HeartTwins;
end;

local function who(p4) -- Line: 27
    return p4 and p4.Name:find("Sorrel") and "Sorrel" or "Sable";
end;

local function bossScale(u5) -- Line: 31
    local success, result = pcall(function() -- Line: 32
        -- upvalues: u5 (copy)
        return u5:GetExtentsSize();
    end);

    return not success and 2 or math.clamp(result.Y / 5.5, 1.5, 6);
end;

local function headPosition(p6) -- Line: 41
    local Head = p6:FindFirstChild("Head");

    if Head and Head:IsA("BasePart") then
        return Head.Position;
    end;

    local Position = p6:GetPivot().Position;
    local v7 = p6:GetExtentsSize().Y * 0.35;

    return Position + Vector3.new(0, v7, 0);
end;

local function cameraPosition() -- Line: 50
    local workspace_CurrentCamera = workspace.CurrentCamera;

    return workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 20, 40);
end;

local function alive(p8) -- Line: 55
    local v9 = p8 and p8.Parent and p8:FindFirstChild("HumanoidRootPart");

    return v9;
end;

local function inFront(p10) -- Line: 59
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v11 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 20, 40);

    return CFrame.lookAt(p10 + (v11 - p10).Unit * 3, v11);
end;

local function heroCentre(p12) -- Line: 64
    local v13 = Vector3.new(0, 0, 0);
    local v14 = 0;

    for _, v in ipairs(game.Players:GetPlayers()) do
        local v15 = v.Character and v.Character:FindFirstChild("HumanoidRootPart");

        if v15 then
            v13 = v13 + v15.Position;
            v14 = v14 + 1;
        end;
    end;

    if v14 > 0 then
        p12 = v13 / v14 or p12;
    end;

    return p12;
end;

function v1.TwinsEmit(p16, p17, p18, p19) -- Line: 76
    -- upvalues: FX (copy)
    local HeartTwins = FX.Skills:FindFirstChild("HeartTwins");

    if HeartTwins then
        HeartTwins = HeartTwins.Forge:FindFirstChild(p17);
    end;

    return p16:WarriorForgeEmit(HeartTwins, p18, 4, p19);
end;

function v1.TwinsOnBody(p20, p21, p22, p23) -- Line: 80
    local v24 = p20:BodyPart(p22);

    if v24 then
        local workspace_CurrentCamera = workspace.CurrentCamera;

        return p20:TwinsEmit(p21, CFrame.lookAt(v24.Position, workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 20, 40)), p23);
    end;
end;

local function rake(u25, u26, u27, p28) -- Line: 86
    -- upvalues: GameSpeed (copy)
    GameSpeed.Delay(p28, function() -- Line: 87
        -- upvalues: u26 (copy), u27 (copy), u25 (copy)
        local v29 = u26;
        local v30 = v29 and v29.Parent and v29:FindFirstChild("HumanoidRootPart");

        if v30 then
            local v31 = u27;
            local v32 = v31 and v31.Parent and v31:FindFirstChild("HumanoidRootPart");

            if v32 then
                local v33 = u26;
                u25:TwinsOnBody((v33 and v33.Name:find("Sorrel") and "Sorrel" or "Sable") .. "Rake", u27, 1);
                u25:HitStop({ u26, u27 }, 0.05);
                u25:CameraShake(0.22, 0.2);
            end;
        end;
    end);
end;

function v2.SorrelTalon(u34, u35, u36) -- Line: 95
    -- upvalues: GameSpeed (copy)
    GameSpeed.Delay(0.45, function() -- Line: 87
        -- upvalues: u35 (copy), u36 (copy), u34 (copy)
        local v37 = u35;
        local v38 = v37 and v37.Parent and v37:FindFirstChild("HumanoidRootPart");

        if v38 then
            local v39 = u36;
            local v40 = v39 and v39.Parent and v39:FindFirstChild("HumanoidRootPart");

            if v40 then
                local v41 = u35;
                u34:TwinsOnBody((v41 and v41.Name:find("Sorrel") and "Sorrel" or "Sable") .. "Rake", u36, 1);
                u34:HitStop({ u35, u36 }, 0.05);
                u34:CameraShake(0.22, 0.2);
            end;
        end;
    end);
end;

v2.SableTalons = v2.SorrelTalon;

function v2.SorrelTalonExtra(u42, u43, u44) -- Line: 99
    -- upvalues: GameSpeed (copy)
    GameSpeed.Delay(0.35, function() -- Line: 87
        -- upvalues: u43 (copy), u44 (copy), u42 (copy)
        local v45 = u43;
        local v46 = v45 and v45.Parent and v45:FindFirstChild("HumanoidRootPart");

        if v46 then
            local v47 = u44;
            local v48 = v47 and v47.Parent and v47:FindFirstChild("HumanoidRootPart");

            if v48 then
                local v49 = u43;
                u42:TwinsOnBody((v49 and v49.Name:find("Sorrel") and "Sorrel" or "Sable") .. "Rake", u44, 1);
                u42:HitStop({ u43, u44 }, 0.05);
                u42:CameraShake(0.22, 0.2);
            end;
        end;
    end);
end;

v2.SableTalonsExtra = v2.SorrelTalonExtra;

local function gale(u50, u51, p52, p53) -- Line: 104
    -- upvalues: GameSpeed (copy)
    if p53 == "Cast" then
        GameSpeed.Delay(1.05, function() -- Line: 106
            -- upvalues: u51 (copy), u50 (copy)
            local v54 = u51;
            local v55 = v54 and v54.Parent and v54:FindFirstChild("HumanoidRootPart");

            if not v55 then
                return;
            end;

            local v56 = u51;
            local v57 = (v56 and v56.Name:find("Sorrel") and "Sorrel" or "Sable") .. "GaleCast";
            local v58 = u50:GroundCFrame(v55, { u51 });
            local u59 = u51;
            local success, result = pcall(function() -- Line: 32
                -- upvalues: u59 (copy)
                return u59:GetExtentsSize();
            end);
            u50:TwinsEmit(v57, v58, not success and 2 or math.clamp(result.Y / 5.5, 1.5, 6));
            u50:CameraShake(0.3, 0.35);
        end);

        return;
    end;

    if p53 == "Buffet" then
        local v60 = p52 and p52.Parent and p52:FindFirstChild("HumanoidRootPart");

        if v60 then
            u50:TwinsOnBody((u51 and u51.Name:find("Sorrel") and "Sorrel" or "Sable") .. "Buffet", p52, 1);
        end;
    end;
end;

v2.SorrelSweep = gale;
v2.SableGale = gale;

function v2.SorrelSorrowcry(u61, u62, p63, p64) -- Line: 119
    -- upvalues: GameSpeed (copy), heroCentre (copy)
    if p64 == "Cast" then
        GameSpeed.Delay(1.1, function() -- Line: 121
            -- upvalues: u62 (copy), heroCentre (ref), u61 (copy)
            local v65 = u62;
            local v66 = v65 and v65.Parent and v65:FindFirstChild("HumanoidRootPart");

            if not v66 then
                return;
            end;

            local v67 = u62;
            local Head = v67:FindFirstChild("Head");
            local v68;

            if Head and Head:IsA("BasePart") then
                v68 = Head.Position;
            else
                local Position = v67:GetPivot().Position;
                local v69 = v67:GetExtentsSize().Y * 0.35;
                v68 = Position + Vector3.new(0, v69, 0);
            end;

            local v70 = heroCentre(v68 + u62:GetPivot().LookVector * 30);
            local CFrame_lookAt_ret = CFrame.lookAt(v68, v70);
            local u71 = u62;
            local success, result = pcall(function() -- Line: 32
                -- upvalues: u71 (copy)
                return u71:GetExtentsSize();
            end);
            u61:TwinsEmit("SorrelCry", CFrame_lookAt_ret, (not success and 2 or math.clamp(result.Y / 5.5, 1.5, 6)) * 0.5);
            u61:CameraShake(0.35, 0.5);
        end);

        return;
    end;

    if p64 == "Buffet" then
        local v72 = p63 and p63.Parent and p63:FindFirstChild("HumanoidRootPart");

        if v72 then
            u61:TwinsOnBody("SorrelCryHit", p63, 1);
        end;
    end;
end;

function v2.SorrelSorrowcall(u73, u74) -- Line: 133
    -- upvalues: GameSpeed (copy)
    GameSpeed.Delay(0.35, function() -- Line: 134
        -- upvalues: u74 (copy), u73 (copy)
        local v75 = u74;
        local v76 = v75 and v75.Parent and v75:FindFirstChild("HumanoidRootPart");

        if not v76 then
            return;
        end;

        local Position = v76.Position;
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v77 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 20, 40);
        local CFrame_lookAt_ret = CFrame.lookAt(Position + (v77 - Position).Unit * 3, v77);
        local u78 = u74;
        local success, result = pcall(function() -- Line: 32
            -- upvalues: u78 (copy)
            return u78:GetExtentsSize();
        end);
        u73:TwinsEmit("SorrelCall", CFrame_lookAt_ret, not success and 2 or math.clamp(result.Y / 5.5, 1.5, 6));
    end);
end;

function v2.SorrelLucid(u79, u80, p81, p82) -- Line: 141
    -- upvalues: GameSpeed (copy)
    if p82 ~= "Ward" then
        GameSpeed.Delay(0.4, function() -- Line: 148
            -- upvalues: u80 (copy), u79 (copy)
            local v83 = u80;
            local v84 = v83 and v83.Parent and v83:FindFirstChild("HumanoidRootPart");

            if not v84 then
                return;
            end;

            local v85 = u80;
            local Head = v85:FindFirstChild("Head");
            local v86;

            if Head and Head:IsA("BasePart") then
                v86 = Head.Position;
            else
                local Position = v85:GetPivot().Position;
                local v87 = v85:GetExtentsSize().Y * 0.35;
                v86 = Position + Vector3.new(0, v87, 0);
            end;

            local workspace_CurrentCamera = workspace.CurrentCamera;
            local v88 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 20, 40);
            local CFrame_lookAt_ret = CFrame.lookAt(v86 + (v88 - v86).Unit * 3, v88);
            local u89 = u80;
            local success, result = pcall(function() -- Line: 32
                -- upvalues: u89 (copy)
                return u89:GetExtentsSize();
            end);
            u79:TwinsEmit("SorrelLucid", CFrame_lookAt_ret, not success and 2 or math.clamp(result.Y / 5.5, 1.5, 6));
            local v90 = u80;
            local Head2 = v90:FindFirstChild("Head");
            local v91;

            if Head2 and Head2:IsA("BasePart") then
                v91 = Head2.Position;
            else
                local Position = v90:GetPivot().Position;
                local v92 = v90:GetExtentsSize().Y * 0.35;
                v91 = Position + Vector3.new(0, v92, 0);
            end;

            u79:FlashLight(v91, 30, 2, 0.5);
        end);

        return;
    end;

    local v93 = p81 and p81.Parent and p81:FindFirstChild("HumanoidRootPart");

    if v93 then
        u79:TwinsOnBody("SorrelWard", p81, 1);
    end;
end;

function v2.SableStoop(p94, u95) -- Line: 156
    local v96 = u95 and u95.Parent and u95:FindFirstChild("HumanoidRootPart");

    if not v96 then
        return;
    end;

    local v97 = p94:GroundCFrame(v96, { u95 });
    local success, result = pcall(function() -- Line: 32
        -- upvalues: u95 (copy)
        return u95:GetExtentsSize();
    end);
    p94:TwinsEmit("SableStoopRise", v97, not success and 2 or math.clamp(result.Y / 5.5, 1.5, 6));
    p94:CameraShake(0.25, 0.3);
end;

function v2.SableDive(u98, u99, u100) -- Line: 163
    -- upvalues: GameSpeed (copy)
    GameSpeed.Delay(0.4, function() -- Line: 164
        -- upvalues: u100 (copy), u98 (copy), u99 (copy)
        local v101 = u100;
        local v102 = v101 and v101.Parent and v101:FindFirstChild("HumanoidRootPart");

        if not v102 then
            return;
        end;

        u98:TwinsEmit("SableDive", u98:GroundCFrame(v102, { u99, u100 }), 1.6);
        u98:HitStop({ u99, u100 }, 0.08);
        u98:CameraShake(0.5, 0.4);
        u98:FlashLight(v102.Position, 18, 3, 0.35);
    end);
end;

function v2.SableRot(u103, p104, u105) -- Line: 174
    -- upvalues: GameSpeed (copy)
    GameSpeed.Delay(0.45, function() -- Line: 175
        -- upvalues: u105 (copy), u103 (copy)
        local v106 = u105;
        local v107 = v106 and v106.Parent and v106:FindFirstChild("HumanoidRootPart");

        if not v107 then
            return;
        end;

        u103:TwinsOnBody("SableRotCoin", u105, 1);
    end);
end;

function v2.SableMurder(u108, u109) -- Line: 181
    -- upvalues: GameSpeed (copy)
    GameSpeed.Delay(0.35, function() -- Line: 182
        -- upvalues: u109 (copy), u108 (copy)
        local v110 = u109;
        local v111 = v110 and v110.Parent and v110:FindFirstChild("HumanoidRootPart");

        if not v111 then
            return;
        end;

        local Position = v111.Position;
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v112 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 20, 40);
        local CFrame_lookAt_ret = CFrame.lookAt(Position + (v112 - Position).Unit * 3, v112);
        local u113 = u109;
        local success, result = pcall(function() -- Line: 32
            -- upvalues: u113 (copy)
            return u113:GetExtentsSize();
        end);
        u108:TwinsEmit("SableMurder", CFrame_lookAt_ret, not success and 2 or math.clamp(result.Y / 5.5, 1.5, 6));
        u108:CameraShake(0.3, 0.5);
    end);
end;

local function read(u114, u115) -- Line: 190
    -- upvalues: GameSpeed (copy)
    GameSpeed.Delay(0.25, function() -- Line: 191
        -- upvalues: u115 (copy), u114 (copy)
        local v116 = u115;
        local v117 = v116 and v116.Parent and v116:FindFirstChild("HumanoidRootPart");

        if not v117 then
            return;
        end;

        local v118 = u115;
        local Head = v118:FindFirstChild("Head");
        local v119;

        if Head and Head:IsA("BasePart") then
            v119 = Head.Position;
        else
            local Position = v118:GetPivot().Position;
            local v120 = v118:GetExtentsSize().Y * 0.35;
            v119 = Position + Vector3.new(0, v120, 0);
        end;

        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v121 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 20, 40);
        local u122 = u115;
        local success, result = pcall(function() -- Line: 32
            -- upvalues: u122 (copy)
            return u122:GetExtentsSize();
        end);
        local v123 = (not success and 2 or math.clamp(result.Y / 5.5, 1.5, 6)) * 0.32;
        local v124 = v119 + (v121 - v119).Unit * 3 + Vector3.new(0, 4 * v123, 0);
        u114:TwinsEmit("SableRead", CFrame.lookAt(v124, v121), v123);
    end);
end;

v2.SableCalledIt = read;
v2.SablePlan = read;

local function overHead(p125, p126) -- Line: 203
    local Head = p125:FindFirstChild("Head");
    local v127;

    if Head and Head:IsA("BasePart") then
        v127 = Head.Position;
    else
        local Position = p125:GetPivot().Position;
        local v128 = p125:GetExtentsSize().Y * 0.35;
        v127 = Position + Vector3.new(0, v128, 0);
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v129 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 20, 40);

    return CFrame.lookAt(v127 + (v129 - v127).Unit * 3 + Vector3.new(0, p126, 0), v129);
end;

function v2.SorrelSickness(p130, u131) -- Line: 209
    local v132 = u131 and u131.Parent and u131:FindFirstChild("HumanoidRootPart");

    if not v132 then
        return;
    end;

    local Position = v132.Position;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v133 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 20, 40);
    local CFrame_lookAt_ret = CFrame.lookAt(Position + (v133 - Position).Unit * 3, v133);
    local success, result = pcall(function() -- Line: 32
        -- upvalues: u131 (copy)
        return u131:GetExtentsSize();
    end);
    p130:TwinsEmit("SorrelSickness", CFrame_lookAt_ret, (not success and 2 or math.clamp(result.Y / 5.5, 1.5, 6)) * 0.8);
end;

function v2.SablePerfect(p134, u135) -- Line: 215
    local v136 = u135 and u135.Parent and u135:FindFirstChild("HumanoidRootPart");

    if not v136 then
        return;
    end;

    local success, result = pcall(function() -- Line: 32
        -- upvalues: u135 (copy)
        return u135:GetExtentsSize();
    end);
    local v137 = (not success and 2 or math.clamp(result.Y / 5.5, 1.5, 6)) * 0.28;
    local Head = u135:FindFirstChild("Head");
    local v138;

    if Head and Head:IsA("BasePart") then
        v138 = Head.Position;
    else
        local Position = u135:GetPivot().Position;
        local v139 = u135:GetExtentsSize().Y * 0.35;
        v138 = Position + Vector3.new(0, v139, 0);
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v140 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 20, 40);
    p134:TwinsEmit("SablePerfect", CFrame.lookAt(v138 + (v140 - v138).Unit * 3 + Vector3.new(0, 3 * v137, 0), v140), v137);
    p134:CameraShake(0.2, 0.4);
end;

function v2.SableUnforeseen(p141, u142) -- Line: 222
    local v143 = u142 and u142.Parent and u142:FindFirstChild("HumanoidRootPart");

    if not v143 then
        return;
    end;

    local success, result = pcall(function() -- Line: 32
        -- upvalues: u142 (copy)
        return u142:GetExtentsSize();
    end);
    local v144 = not success and 2 or math.clamp(result.Y / 5.5, 1.5, 6);
    local Head = u142:FindFirstChild("Head");
    local v145;

    if Head and Head:IsA("BasePart") then
        v145 = Head.Position;
    else
        local Position = u142:GetPivot().Position;
        local v146 = u142:GetExtentsSize().Y * 0.35;
        v145 = Position + Vector3.new(0, v146, 0);
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v147 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 20, 40);
    p141:TwinsEmit("SableUnforeseen", CFrame.lookAt(v145 + (v147 - v145).Unit * 3 + Vector3.new(0, 0, 0), v147), v144 * 0.5);
    p141:TwinsEmit("SableCrash", p141:GroundCFrame(v143, { u142 }), v144);
    p141:CameraShake(0.45, 0.5);
end;

function v2.SableCheckmate(p148, u149, p150, p151) -- Line: 231
    if p151 == "Hit" then
        local v152 = p150 and p150.Parent and p150:FindFirstChild("HumanoidRootPart");

        if v152 then
            p148:TwinsOnBody("SableCheckmateHit", p150, 1.1);
            p148:HitStop({ p150 }, 0.08);
        end;

        return;
    end;

    local v153 = u149 and u149.Parent and u149:FindFirstChild("HumanoidRootPart");

    if not v153 then
        return;
    end;

    local Position = v153.Position;
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v154 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 20, 40);
    local CFrame_lookAt_ret = CFrame.lookAt(Position + (v154 - Position).Unit * 3, v154);
    local success, result = pcall(function() -- Line: 32
        -- upvalues: u149 (copy)
        return u149:GetExtentsSize();
    end);
    p148:TwinsEmit("SableCheckmate", CFrame_lookAt_ret, (not success and 2 or math.clamp(result.Y / 5.5, 1.5, 6)) * 0.8);
    p148:CameraShake(0.4, 0.5);
    p148:FlashLight(v153.Position, 30, 3, 0.5);
end;

function v2.SableCrownFall(p155, u156) -- Line: 246
    local v157 = u156 and u156.Parent and u156:FindFirstChild("HumanoidRootPart");

    if not v157 then
        return;
    end;

    local success, result = pcall(function() -- Line: 32
        -- upvalues: u156 (copy)
        return u156:GetExtentsSize();
    end);
    local v158 = (not success and 2 or math.clamp(result.Y / 5.5, 1.5, 6)) * 0.6;
    local Head = u156:FindFirstChild("Head");
    local v159;

    if Head and Head:IsA("BasePart") then
        v159 = Head.Position;
    else
        local Position = u156:GetPivot().Position;
        local v160 = u156:GetExtentsSize().Y * 0.35;
        v159 = Position + Vector3.new(0, v160, 0);
    end;

    local workspace_CurrentCamera = workspace.CurrentCamera;
    local v161 = workspace_CurrentCamera and workspace_CurrentCamera.CFrame.Position or Vector3.new(0, 20, 40);
    p155:TwinsEmit("SableCrownFall", CFrame.lookAt(v159 + (v161 - v159).Unit * 3 + Vector3.new(0, 1.5 * v158, 0), v161), v158);
end;

function v2.SableCrash(p162, u163) -- Line: 252
    local v164 = u163 and u163.Parent and u163:FindFirstChild("HumanoidRootPart");

    if not v164 then
        return;
    end;

    local v165 = p162:GroundCFrame(v164, { u163 });
    local success, result = pcall(function() -- Line: 32
        -- upvalues: u163 (copy)
        return u163:GetExtentsSize();
    end);
    p162:TwinsEmit("SableCrash", v165, not success and 2 or math.clamp(result.Y / 5.5, 1.5, 6));
    p162:CameraShake(0.35, 0.35);
end;

local function restage(p166, u167) -- Line: 259
    task.delay(p166, function() -- Line: 260
        -- upvalues: u167 (copy)
        local success, result = pcall(require, script.Parent.Parent.ClientHandler);

        if success and result then
            result:RefreshStageCamera(u167);
        end;
    end);
end;

function v2.SableAway() -- Line: 268
    local u168 = 0.8;
    task.delay(0.2, function() -- Line: 260
        -- upvalues: u168 (copy)
        local success, result = pcall(require, script.Parent.Parent.ClientHandler);

        if success and result then
            result:RefreshStageCamera(u168);
        end;
    end);
end;

function v2.SableFlyIn() -- Line: 272
    local u169 = 1.4;
    task.delay(0, function() -- Line: 260
        -- upvalues: u169 (copy)
        local success, result = pcall(require, script.Parent.Parent.ClientHandler);

        if success and result then
            result:RefreshStageCamera(u169);
        end;
    end);
end;

return v1;