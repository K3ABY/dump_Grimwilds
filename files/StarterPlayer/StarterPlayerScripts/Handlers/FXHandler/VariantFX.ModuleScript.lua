-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local Debris = game:GetService("Debris");
local TweenService = game:GetService("TweenService");
local GameSpeed = require(game.ReplicatedStorage.Classes.GameSpeed);
local FX = game.ReplicatedStorage.Storage.FX;
local Vector2_new_ret = Vector2.new(0.124, 0.106);
local Vector2_new_ret2 = Vector2.new(0.202, 0.0805);
local u1 = { "VariantAffixes", "VariantAffixes2" };
local VariantData = require(game.ReplicatedStorage.Data.VariantData);
local v2 = {};

local function kit(p3) -- Line: 19
    -- upvalues: FX (copy)
    local Variants = FX:FindFirstChild("Variants");

    if Variants then
        Variants = Variants:FindFirstChild(p3);
    end;

    return Variants;
end;

local function findDeep(p4, p5, p6) -- Line: 24
    for _, descendant in ipairs(p4:GetDescendants()) do
        if descendant.Name == p5 and (not p6 or descendant:IsA(p6)) then
            return descendant;
        end;
    end;
end;

local function rootOf(p7) -- Line: 32
    return p7:FindFirstChild("HumanoidRootPart") or p7.PrimaryPart;
end;

local function bodyOf(p8) -- Line: 36
    return p8:FindFirstChild("Torso") or (p8:FindFirstChild("Body") or p8:FindFirstChild("MainBody") or (p8:FindFirstChild("HumanoidRootPart") or p8.PrimaryPart));
end;

local function headOf(p9) -- Line: 40
    -- upvalues: findDeep (copy)
    return p9:FindFirstChild("GWHead") or p9:FindFirstChild("Head") or (findDeep(p9, "Skull", "BasePart") or findDeep(p9, "Head", "BasePart"));
end;

local function surfaceParts(p10, p11) -- Line: 44
    if p10:FindFirstChild("Torso") and p10:FindFirstChild("Left Arm") then
        local v12 = {};

        for _, v in ipairs({ "Torso", "Left Arm", "Right Arm" }) do
            local v13 = p10:FindFirstChild(v);

            if v13 then
                table.insert(v12, v13);
            end;
        end;

        local v14 = p10:FindFirstChild("GWHead") or p10:FindFirstChild("Head");

        if v14 then
            table.insert(v12, v14);
        end;

        return v12;
    end;

    local v15 = {};

    for _, descendant in ipairs(p10:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant ~= p11 and descendant.Transparency < 0.5) then
            table.insert(v15, descendant);
        end;
    end;

    table.sort(v15, function(p16, p17) -- Line: 65
        return p16.Size.X * p16.Size.Y * p16.Size.Z > p17.Size.X * p17.Size.Y * p17.Size.Z;
    end);
    local v18 = {};

    for i = 1, math.min(3, #v15) do
        table.insert(v18, v15[i]);
        local _ = i;
    end;

    return v18;
end;

local function terrainAttachment(p19) -- Line: 75
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p19;

    return Attachment;
end;

local function track(p20, p21) -- Line: 82
    p21.Archivable = false;
    table.insert(p20.Made, p21);

    return p21;
end;

local function extents(p22, p23) -- Line: 88
    local v24 = Vector3.new(inf, inf, inf);
    local v25 = -v24;

    for _, descendant in ipairs(p22:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Transparency < 1 and descendant ~= p23) then
            local v26 = descendant.Size / 2;
            local v27 = descendant;

            for _, v in ipairs({ Vector3.new(1, 1, 1), Vector3.new(-1, -1, -1) }) do
                local v28 = p23.CFrame:PointToObjectSpace((v27.CFrame * CFrame.new(v26 * v)).Position);
                v24 = v24:Min(v28);
                v25 = v25:Max(v28);
            end;
        end;
    end;

    if v24.X == (1 / 0) then
        return Vector3.new(-1, -2.5, -1), Vector3.new(1, 2, 1);
    end;

    return v24, v25;
end;

local function cloneInto(p29, p30, p31, p32, p33) -- Line: 107
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "Variant" .. p30.Name;
    Attachment.CFrame = p30.CFrame;

    if p32 then
        Attachment.Position = p32;
    end;

    for _, child in ipairs(p30:GetChildren()) do
        local v34 = child:Clone();

        if p33 and (v34:IsA("ParticleEmitter") and v34:GetAttribute("Scale")) then
            local v35 = {};

            for _, v in ipairs(v34.Size.Keypoints) do
                table.insert(v35, NumberSequenceKeypoint.new(v.Time, v.Value * p33, v.Envelope * p33));
            end;

            v34.Size = NumberSequence.new(v35);
        end;

        v34.Parent = Attachment;
    end;

    Attachment.Parent = p31;
    Attachment.Archivable = false;
    table.insert(p29.Made, Attachment);

    return Attachment;
end;

local function glowIris(p36, p37, p38, p39) -- Line: 130
    -- upvalues: Vector2_new_ret (copy), Vector2_new_ret2 (copy)
    local v40 = nil;

    for _, child in ipairs(p37:GetChildren()) do
        if child:IsA("Decal") and child.Name:match("Iris$") then
            v40 = child;
        end;
    end;

    if not v40 then
        return false;
    end;

    local v41 = {};

    for _, child in ipairs(p37:GetChildren()) do
        if child:IsA("Decal") and (child.Name:match("Highlights$") or (child.Name:match("Lines$") or child.Name:match("Lashes$"))) then
            table.insert(v41, child);
        end;
    end;

    local u42 = p37.Size / 2;
    local v43 = u42.X / 0.6;
    local v44 = u42.Y / 0.6;
    local v45 = Vector2_new_ret.X / 3 * v43;
    local v46 = p37:IsA("MeshPart") and p37.Name ~= "GWHead";

    for _, v in ipairs({ -1, 1 }) do
        local v47 = v;

        for i = 1, 3 do
            local v48 = v47 * (Vector2_new_ret2.X - Vector2_new_ret.X / 2 + (i - 0.5) * Vector2_new_ret.X / 3) * v43;
            local v49;

            if v46 then
                local math_max_ret = math.max(u42.X * u42.X - v48 * v48, 0);
                v49 = -math.sqrt(math_max_ret) or -u42.Z;
            else
                v49 = -u42.Z;
            end;

            local v50 = v46 and (Vector3.new(v48, 0, v49).Unit or Vector3.new(0, 0, -1)) or Vector3.new(0, 0, -1);
            local v51 = Vector3.new(v48, Vector2_new_ret2.Y * v44, v49) + v50 * -0.0035;
            local CFrame_lookAt_ret = CFrame.lookAt(v51, v51 + v50);
            local math_max_ret = math.max(-v50.Z, 0.2);
            local Part = Instance.new("Part");
            Part.Name = "VariantEyeStrip";
            Part.Size = Vector3.new(v45 / math_max_ret * 1.04, Vector2_new_ret.Y * v44, 0.01);
            Part.Transparency = 1;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Massless = true;
            Part.CFrame = p37.CFrame * CFrame_lookAt_ret;
            local Weld = Instance.new("Weld");
            Weld.Part0 = p37;
            Weld.Part1 = Part;
            Weld.C0 = CFrame_lookAt_ret;
            Weld.Parent = Part;

            local function uv(p52, p53) -- Line: 173
                -- upvalues: CFrame_lookAt_ret (copy), Part (copy), u42 (copy)
                local v54 = CFrame_lookAt_ret * Vector3.new((0.5 - p52) * Part.Size.X, (0.5 - p53) * Part.Size.Y, -Part.Size.Z / 2);

                return (u42.X - v54.X) / (2 * u42.X), (u42.Y - v54.Y) / (2 * u42.Y);
            end;

            local v55 = CFrame_lookAt_ret * Vector3.new(0.5 * Part.Size.X, 0.5 * Part.Size.Y, -Part.Size.Z / 2);
            local v56 = (u42.X - v55.X) / (2 * u42.X);
            local v57 = (u42.Y - v55.Y) / (2 * u42.Y);
            local v58 = CFrame_lookAt_ret * Vector3.new(-0.5 * Part.Size.X, 0.5 * Part.Size.Y, -Part.Size.Z / 2);
            local v59 = (u42.X - v58.X) / (2 * u42.X);
            local _ = (u42.Y - v58.Y) / (2 * u42.Y);
            local v60 = CFrame_lookAt_ret * Vector3.new(0.5 * Part.Size.X, -0.5 * Part.Size.Y, -Part.Size.Z / 2);
            local _ = (u42.X - v60.X) / (2 * u42.X);
            local v61 = (u42.Y - v60.Y) / (2 * u42.Y);
            local UDim2_fromScale_ret = UDim2.fromScale(1 / (v59 - v56), 1 / (v61 - v57));
            local UDim2_fromScale_ret2 = UDim2.fromScale(-v56 / (v59 - v56), -v57 / (v61 - v57));
            local _ = i;

            for _, v3 in ipairs({
                {
                    "VariantEyeGlow",
                    0,
                    p39,
                    { v40 },
                    p38
                },
                {
                    "VariantEyeOver",
                    0.001,
                    nil,
                    v41,
                    nil
                }
            }) do
                local SurfaceGui = Instance.new("SurfaceGui");
                SurfaceGui.Name = v3[1];
                SurfaceGui.Face = Enum.NormalId.Front;
                SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud;
                SurfaceGui.PixelsPerStud = 600;
                SurfaceGui.LightInfluence = v3[3] and 0 or 1;
                SurfaceGui.Brightness = v3[3] or 1;
                SurfaceGui.ZOffset = v3[2];
                SurfaceGui.ClipsDescendants = true;
                local v62 = v3;

                for _, v4 in ipairs(v3[4]) do
                    local ImageLabel = Instance.new("ImageLabel");
                    ImageLabel.BackgroundTransparency = 1;
                    ImageLabel.Size = UDim2_fromScale_ret;
                    ImageLabel.Position = UDim2_fromScale_ret2;
                    ImageLabel.Image = v4.Texture;
                    ImageLabel.ImageColor3 = v62[5] or v4.Color3;
                    ImageLabel.ImageTransparency = v4.Transparency;
                    ImageLabel.ZIndex = v4.ZIndex;
                    ImageLabel.Parent = SurfaceGui;
                end;

                SurfaceGui.Parent = Part;
            end;

            Part.Parent = p37;
            Part.Archivable = false;
            table.insert(p36.Made, Part);
            table.insert(p36.EyeStrips, Part);
        end;
    end;

    return true;
end;

function v2.VariantEyes(p63, p64, p65, p66) -- Line: 213
    -- upvalues: glowIris (copy), findDeep (copy)
    for _, v in ipairs(p64.EyeStrips) do
        v:Destroy();
    end;

    p64.EyeStrips = {};
    local Head = p64.Head;

    if Head then
        glowIris(p64, Head, p65, p66);
    end;

    for _, descendant in ipairs(p64.Model:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Name:match("_Eye$") or descendant.Name:match("_EyeGlow$")) then
            descendant.Color = descendant.Name:match("Glow$") and p65 and p65 or p65:Lerp(Color3.new(0, 0, 0), 0.2);
            descendant.Material = Enum.Material.Neon;
        end;
    end;

    local Eyes = p64.Kit:FindFirstChild("Eyes");

    if Eyes and not p64.EyeGlints then
        p64.EyeGlints = true;

        for _, v in ipairs({ "LeftEye", "RightEye", "EyeL", "EyeR" }) do
            local v67 = findDeep(p64.Model, v, "Attachment");

            if v67 then
                local Parent = v67.Parent;
                local Position = v67.Position;
                local Attachment = Instance.new("Attachment");
                Attachment.Name = "Variant" .. Eyes.Name;
                Attachment.CFrame = Eyes.CFrame;

                if Position then
                    Attachment.Position = Position;
                end;

                for _, child in ipairs(Eyes:GetChildren()) do
                    child:Clone().Parent = Attachment;
                end;

                Attachment.Parent = Parent;
                Attachment.Archivable = false;
                table.insert(p64.Made, Attachment);
            end;
        end;
    end;
end;

function v2.VariantAnchors(p68, p69) -- Line: 240
    -- upvalues: extents (copy), findDeep (copy)
    local Model = p69.Model;
    local v70, v71 = extents(Model, p69.Root);
    local v72 = v71 - v70;
    p69.Low = v70;
    p69.High = v71;
    p69.Size = v72;
    p69.Centre = (v71 + v70) / 2;
    p69.Tall = v72.Y > math.max(v72.X, v72.Z);
    local v73 = math.max(v72.X, v72.Z) / 3;
    p69.Footprint = math.clamp(v73, 0.8, 2);
    local v74 = (math.max(v72.X * v72.Y * v72.Z, 1) ^ 0.3333333333333333 / 4.7) ^ 0.6;
    p69.Scale = math.clamp(v74, 0.75, 1.4);
    p69.Body = Model:FindFirstChild("Torso") or (Model:FindFirstChild("Body") or Model:FindFirstChild("MainBody") or (Model:FindFirstChild("HumanoidRootPart") or Model.PrimaryPart));
    p69.Head = Model:FindFirstChild("GWHead") or Model:FindFirstChild("Head") or (findDeep(Model, "Skull", "BasePart") or findDeep(Model, "Head", "BasePart"));
    local v75 = findDeep(Model, "Mouth", "Attachment");
    p69.MouthParent = nil;
    p69.MouthPosition = nil;

    if not v75 then
        if p69.Head then
            local Size = p69.Head.Size;
            p69.MouthParent = p69.Head;
            p69.MouthPosition = Vector3.new(0, -Size.Y * 0.3, -Size.Z * 0.5);
        end;

        return;
    end;

    local Position = v75.Position;
    p69.MouthParent = v75.Parent;
    p69.MouthPosition = Position;
end;

function v2.VariantSeals(p76, p77) -- Line: 262
    local Seal = p77.Kit:FindFirstChild("Seal");

    if not Seal then
        return;
    end;

    local v78 = p77.Model:GetAttribute("WardCharges") or 2;
    p77.Seals = p77.Seals or {};

    while v78 < #p77.Seals do
        local table_remove_ret = table.remove(p77.Seals);
        local TellBreak = p77.Kit:FindFirstChild("TellBreak");

        if TellBreak and table_remove_ret.Parent then
            p76:VariantBurst(TellBreak, table_remove_ret.WorldPosition);
        end;

        local TellAbsorb = p77.Kit:FindFirstChild("TellAbsorb");

        if TellAbsorb and p77.Body then
            p76:VariantBurst(TellAbsorb, p77.Body.Position);
        end;

        table_remove_ret:Destroy();
    end;

    while #p77.Seals < v78 do
        local Seals = p77.Seals;
        local Root = p77.Root;
        local Attachment = Instance.new("Attachment");
        Attachment.Name = "Variant" .. Seal.Name;
        Attachment.CFrame = Seal.CFrame;

        for _, child in ipairs(Seal:GetChildren()) do
            child:Clone().Parent = Attachment;
        end;

        Attachment.Parent = Root;
        Attachment.Archivable = false;
        table.insert(p77.Made, Attachment);
        table.insert(Seals, Attachment);
    end;

    p76:VariantPlaceSeals(p77);
end;

function v2.VariantPlaceSeals(p79, p80) -- Line: 287
    local v81 = #p80.Seals;

    if v81 == 0 then
        return;
    end;

    local Low = p80.Low;
    local High = p80.High;
    local Centre = p80.Centre;

    for i, v in ipairs(p80.Seals) do
        local v82 = p80.Spin + (i - 1) * (6.283185307179586 / v81);
        local v83 = math.sin(v82 * 2) * 0.06;

        if p80.Tall then
            local v84 = math.max(High.X - Low.X, High.Z - Low.Z) / 2 + 0.55;
            local v85 = Centre.X + math.sin(v82) * v84;
            local v86 = Low.Y + (High.Y - Low.Y) * 0.45 + v83;
            local v87 = Centre.Z + math.cos(v82) * v84;
            v.Position = Vector3.new(v85, v86, v87);
        else
            local v88 = Centre.Z - (High.Z - Low.Z) * 0.12;
            local v89 = Centre.X + math.sin(v82) * 0.65;
            local v90 = High.Y + 0.45 + v83;
            local v91 = v88 + math.cos(v82) * 0.65;
            v.Position = Vector3.new(v89, v90, v91);
        end;
    end;
end;

function v2.VariantBurst(p92, p93, p94, p95) -- Line: 306
    -- upvalues: Debris (copy), GameSpeed (copy)
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = p94;

    if p95 then
        Attachment.WorldCFrame = CFrame.lookAt(p94, p95);
    end;

    for _, child in ipairs(p93:GetChildren()) do
        child:Clone().Parent = Attachment;
    end;

    p92:TriggerEmitters(Attachment);
    Debris:AddItem(Attachment, GameSpeed.Time(p93:GetAttribute("Lifetime") or 2));

    return Attachment;
end;

function v2.VariantEnraged(p96, p97, p98) -- Line: 319
    if p97.Enraged or not p97.Model:GetAttribute("Enraged") then
        return;
    end;

    p97.Enraged = true;

    for _, v in ipairs(p97.Made) do
        for _, v3 in ipairs(v:IsA("ParticleEmitter") and { v } or v:GetDescendants()) do
            if v3:IsA("ParticleEmitter") and v3:GetAttribute("WhenEnraged") ~= nil then
                v3.Enabled = v3:GetAttribute("WhenEnraged");
            end;
        end;
    end;

    local Attribute = p97.Kit:GetAttribute("EyeColour");

    if Attribute then
        p96:VariantEyes(p97, Attribute, p97.Kit:GetAttribute("EyeBrightness") or 4);
    end;

    local TellEnrage = p97.Kit:FindFirstChild("TellEnrage");

    if TellEnrage and (p98 and p97.Body) then
        p96:VariantBurst(TellEnrage, p97.Body.Position);
    end;
end;

function v2.VariantApply(u99, u100, u101) -- Line: 341
    -- upvalues: u1 (copy), VariantData (copy), FX (copy), cloneInto (copy), surfaceParts (copy)
    local v102 = u101 == true and 1 or u101;
    local u103 = u101 and (u1[v102] or "Variants") or "Variants";

    if not u103 then
        return;
    end;

    u99[u103] = u99[u103] or {};
    local v104 = u99[u103][u100];

    if v104 then
        u99:VariantClear(v104);
    end;

    local Attribute = u100:GetAttribute("Variant");

    if u101 then
        Attribute = VariantData.AffixList(u100:GetAttribute("DreadAffix"))[v102];
    end;

    local v105;

    if type(Attribute) == "string" then
        local v106;

        if u101 then
            v106 = "Dread" .. Attribute or Attribute;
        else
            v106 = Attribute;
        end;

        v105 = FX:FindFirstChild("Variants");

        if v105 then
            v105 = v105:FindFirstChild(v106);
        end;
    else
        v105 = false;
    end;

    local v107 = u100:FindFirstChild("HumanoidRootPart") or u100.PrimaryPart;

    if not (v105 and (v107 and not u100:GetAttribute("Dead"))) then
        return;
    end;

    local u108 = {
        Model = u100,
        Kit = v105,
        Root = v107,
        Made = {},
        EyeStrips = {},
        Connections = {},
        Spin = math.random() * 3.141592653589793 * 2,
        Store = u103,
        Affix = u101 and Attribute and Attribute or nil
    };
    u99[u103][u100] = u108;
    u99:VariantAnchors(u108);

    for _, child in ipairs(v105:GetChildren()) do
        local Name = child.Name;

        if child:IsA("Attachment") and not (Name:match("^Tell") or (Name == "Seal" or Name == "Eyes")) then
            if Name == "Mouth" and u108.MouthParent then
                local MouthParent = u108.MouthParent;
                local MouthPosition = u108.MouthPosition;
                local Attachment = Instance.new("Attachment");
                Attachment.Name = "Variant" .. child.Name;
                Attachment.CFrame = child.CFrame;

                if MouthPosition then
                    Attachment.Position = MouthPosition;
                end;

                for _, child2 in ipairs(child:GetChildren()) do
                    child2:Clone().Parent = Attachment;
                end;

                Attachment.Parent = MouthParent;
                Attachment.Archivable = false;
                table.insert(u108.Made, Attachment);
                u99:VariantCarriers(u108, Attachment);
            elseif Name == "Front" then
                local Vector3_new_ret = Vector3.new(u108.Centre.X, u108.Low.Y + u108.Size.Y * 0.45, u108.Low.Z - 0.35);
                local Attachment = Instance.new("Attachment");
                Attachment.Name = "Variant" .. child.Name;
                Attachment.CFrame = child.CFrame;

                if Vector3_new_ret then
                    Attachment.Position = Vector3_new_ret;
                end;

                for _, child2 in ipairs(child:GetChildren()) do
                    child2:Clone().Parent = Attachment;
                end;

                Attachment.Parent = v107;
                Attachment.Archivable = false;
                table.insert(u108.Made, Attachment);
                u99:VariantCarriers(u108, Attachment);
            elseif Name == "Feet" then
                local Centre = u108.Centre;
                u99:VariantCarriers(u108, (cloneInto(u108, child, v107, Vector3.new(Centre.X, u108.Low.Y + 0.12, Centre.Z), u108.Footprint)));
            elseif Name == "Shoulder" or Name == "Over" then
                local v109, v110 = u99:VariantPerch(u108, Name, child);

                if v109 then
                    local v111 = cloneInto(u108, child, v109, v109.CFrame:PointToObjectSpace(v110), u108.Scale);
                    v111.WorldCFrame = CFrame.new(v110);
                    u108[Name .. "Anchor"] = v111;
                end;
            elseif Name == "Pips" then
                u99:VariantPipsSetup(u108, child);
            elseif Name == "Head" and u108.Head then
                local Head = u108.Head;
                local Vector3_new_ret = Vector3.new(0, u108.Head.Size.Y * 0.35, 0);
                local Attachment = Instance.new("Attachment");
                Attachment.Name = "Variant" .. child.Name;
                Attachment.CFrame = child.CFrame;

                if Vector3_new_ret then
                    Attachment.Position = Vector3_new_ret;
                end;

                for _, child2 in ipairs(child:GetChildren()) do
                    child2:Clone().Parent = Attachment;
                end;

                Attachment.Parent = Head;
                Attachment.Archivable = false;
                table.insert(u108.Made, Attachment);
            elseif Name == "Ring" then
                local v112 = child:GetAttribute("Count") or 3;
                local v113 = math.max(u108.Size.X, u108.Size.Z) / 2 * (u108.Tall and 1 or 0.55) + 0.9;
                local v114 = child;

                for i = 1, v112 do
                    local v115 = (i - 1) * (6.283185307179586 / v112) + 0.4;
                    local v116 = u108.Centre.X + math.sin(v115) * v113;
                    local v117 = u108.Low.Y + u108.Size.Y * 0.5;
                    local v118 = u108.Centre.Z + math.cos(v115) * v113;
                    local Vector3_new_ret = Vector3.new(v116, v117, v118);
                    local Attachment = Instance.new("Attachment");
                    Attachment.Name = "Variant" .. v114.Name;
                    Attachment.CFrame = v114.CFrame;

                    if Vector3_new_ret then
                        Attachment.Position = Vector3_new_ret;
                    end;

                    local _ = i;

                    for _, child2 in ipairs(v114:GetChildren()) do
                        child2:Clone().Parent = Attachment;
                    end;

                    Attachment.Parent = v107;
                    Attachment.Archivable = false;
                    table.insert(u108.Made, Attachment);
                    Attachment.CFrame = CFrame.lookAt(Vector3_new_ret, (Vector3.new(u108.Centre.X, Vector3_new_ret.Y, u108.Centre.Z)));
                end;
            elseif Name == "Body" then
                local v119 = surfaceParts(u100, v107);

                for _, child2 in ipairs(child:GetChildren()) do
                    local v120 = child2;

                    for _, v in ipairs(v119) do
                        local v121 = v120:Clone();

                        if v121:IsA("ParticleEmitter") then
                            v121.Rate = v120.Rate / #v119;
                            local Attribute2 = v121:GetAttribute("TowardParty");

                            if Attribute2 then
                                v121.Acceleration = v107.CFrame.LookVector * Attribute2;
                            end;
                        end;

                        v121.Parent = v;
                        v121.Archivable = false;
                        table.insert(u108.Made, v121);
                    end;
                end;
            end;
        end;
    end;

    local Attribute2 = v105:GetAttribute("EyeColour");

    if Attribute2 and not v105:GetAttribute("EyeWhenEnraged") then
        u99:VariantEyes(u108, Attribute2, v105:GetAttribute("EyeBrightness") or 4);
    end;

    if v105:FindFirstChild("Seal") then
        u99:VariantSeals(u108);
        local Connections = u108.Connections;
        local AttributeChangedSignal = u100:GetAttributeChangedSignal("WardCharges");
        table.insert(Connections, AttributeChangedSignal:Connect(function() -- Line: 419
            -- upvalues: u99 (copy), u108 (copy)
            u99:VariantSeals(u108);
        end));
    end;

    local Connections = u108.Connections;
    local AttributeChangedSignal = u100:GetAttributeChangedSignal("Enraged");
    table.insert(Connections, AttributeChangedSignal:Connect(function() -- Line: 423
        -- upvalues: u99 (copy), u108 (copy)
        u99:VariantEnraged(u108, true);
    end));
    u99:VariantEnraged(u108, false);

    if u101 then
        u99:VariantAffixSetup(u108);
    end;

    local Connections2 = u108.Connections;
    local AttributeChangedSignal2 = u100:GetAttributeChangedSignal("Dead");
    table.insert(Connections2, AttributeChangedSignal2:Connect(function() -- Line: 430
        -- upvalues: u100 (copy), u99 (copy), u108 (copy)
        if u100:GetAttribute("Dead") then
            u99:VariantDeath(u108);
        end;
    end));
    local v122 = not (u108.Head and (u108.Head:FindFirstChild("GWFace_Iris") or not u100:GetAttribute("Look"))) and u100:FindFirstChild("Head");

    if v122 then
        table.insert(u108.Connections, v122.ChildAdded:Connect(function(p123) -- Line: 438
            -- upvalues: u99 (copy), u103 (copy), u100 (copy), u108 (copy), u101 (copy)
            if p123:IsA("Decal") and (p123.Name:match("Iris$") and u99[u103][u100] == u108) then
                task.defer(function() -- Line: 440
                    -- upvalues: u99 (ref), u103 (ref), u100 (ref), u108 (ref), u101 (ref)
                    if u99[u103][u100] == u108 then
                        u99:VariantApply(u100, u101);
                    end;
                end);
            end;
        end));
    end;
end;

function v2.VariantDeath(p124, p125) -- Line: 451
    if p125.Dead then
        return;
    end;

    p125.Dead = true;

    for i in pairs(p125.Holds or {}) do
        if i.Parent then
            i:Clear();
        end;
    end;

    for _, v in ipairs(p125.Made) do
        if v.Parent then
            if v:IsA("ParticleEmitter") then
                v.Enabled = false;
            else
                for _, descendant in ipairs(v:GetDescendants()) do
                    if descendant:IsA("ParticleEmitter") then
                        descendant.Enabled = false;
                    end;
                end;
            end;
        end;
    end;

    for _, v in ipairs(p125.EyeStrips) do
        v:Destroy();
    end;

    p125.EyeStrips = {};

    for _, v in ipairs(p125.Seals or {}) do
        local TellBreak = p125.Kit:FindFirstChild("TellBreak");

        if TellBreak and v.Parent then
            p124:VariantBurst(TellBreak, v.WorldPosition);
        end;

        v:Destroy();
    end;

    p125.Seals = {};
end;

function v2.VariantClear(p126, p127) -- Line: 488
    for _, v in ipairs(p127.Connections) do
        v:Disconnect();
    end;

    for _, v in ipairs(p127.Made) do
        if v.Parent then
            v:Destroy();
        end;
    end;

    local v128 = p126[p127.Store or "Variants"];

    if v128 and v128[p127.Model] == p127 then
        v128[p127.Model] = nil;
    end;
end;

function v2.VariantChampion(u129, u130) -- Line: 503
    -- upvalues: FX (copy), cloneInto (copy)
    u129.VariantChampions = u129.VariantChampions or {};
    local v131 = u129.VariantChampions[u130];

    if v131 then
        u129:VariantClear(v131);
    end;

    local Variants = FX:FindFirstChild("Variants");

    if Variants then
        Variants = Variants:FindFirstChild("DreadChampion");
    end;

    local v132;

    if Variants then
        v132 = Variants:FindFirstChild("Crown");
    else
        v132 = Variants;
    end;

    local v133 = u130:FindFirstChild("HumanoidRootPart") or u130.PrimaryPart;

    if not (v132 and (v133 and (u130:GetAttribute("Champion") and not u130:GetAttribute("Dead")))) then
        return;
    end;

    local u134 = {
        Store = "VariantChampions",
        Model = u130,
        Kit = Variants,
        Root = v133,
        Made = {},
        EyeStrips = {},
        Connections = {}
    };
    u129.VariantChampions[u130] = u134;
    u129:VariantAnchors(u134);
    local v135 = math.max(u134.Size.X, u134.Size.Z) / 5;
    local math_clamp_ret = math.clamp(v135, 0.7, 1.3);
    local Vector3_new_ret = Vector3.new(u134.Centre.X, u134.High.Y, u134.Centre.Z);

    if u134.Head and u134.Head ~= v133 then
        local v136 = v133.CFrame:PointToObjectSpace(u134.Head.Position);
        Vector3_new_ret = Vector3.new(v136.X, u134.High.Y, v136.Z);
    end;

    local v137 = (v132:GetAttribute("Lift") or 0.9) * math_clamp_ret;
    u134.Crown = cloneInto(u134, v132, v133, Vector3_new_ret + Vector3.new(0, v137, 0), math_clamp_ret);

    for _, child in ipairs(u134.Crown:GetChildren()) do
        if child:IsA("ParticleEmitter") and child.Rate < 1 then
            child:Emit(1);
        end;
    end;

    local Connections = u134.Connections;
    local AttributeChangedSignal = u130:GetAttributeChangedSignal("Dead");
    table.insert(Connections, AttributeChangedSignal:Connect(function() -- Line: 530
        -- upvalues: u130 (copy), u129 (copy), u134 (copy)
        if u130:GetAttribute("Dead") then
            u129:VariantChampionFade(u134);
        end;
    end));
end;

function v2.VariantChampionFade(u138, u139) -- Line: 537
    -- upvalues: GameSpeed (copy)
    if u139.Dead then
        return;
    end;

    u139.Dead = true;
    local Crown = u139.Crown;
    local TellFade = u139.Kit:FindFirstChild("TellFade");

    if Crown and Crown.Parent then
        if TellFade then
            u138:VariantBurst(TellFade, Crown.WorldPosition);
        end;

        for _, child in ipairs(Crown:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                child.Enabled = false;
                child:Clear();
            end;
        end;
    end;

    GameSpeed.Delay(1.5, function() -- Line: 555
        -- upvalues: u138 (copy), u139 (copy)
        u138:VariantClear(u139);
    end);
end;

function v2.VariantWatchEnemy(u140, u141) -- Line: 560
    -- upvalues: u1 (copy)
    if not u141:IsA("Model") or u140.VariantWatched[u141] then
        return;
    end;

    u140.VariantWatched[u141] = true;
    u141:GetAttributeChangedSignal("Variant"):Connect(function() -- Line: 565
        -- upvalues: u140 (copy), u141 (copy)
        u140:VariantApply(u141);
    end);

    if u141:GetAttribute("Variant") then
        task.defer(function() -- Line: 569
            -- upvalues: u140 (copy), u141 (copy)
            u140:VariantApply(u141);
        end);
    end;

    local function applyAffixes() -- Line: 573
        -- upvalues: u1 (ref), u140 (copy), u141 (copy)
        for i = 1, #u1 do
            u140:VariantApply(u141, i);
            local _ = i;
        end;
    end;

    u141:GetAttributeChangedSignal("DreadAffix"):Connect(applyAffixes);

    if u141:GetAttribute("DreadAffix") then
        task.defer(applyAffixes);
    end;

    u141:GetAttributeChangedSignal("Champion"):Connect(function() -- Line: 582
        -- upvalues: u140 (copy), u141 (copy)
        u140:VariantChampion(u141);
    end);

    if u141:GetAttribute("Champion") then
        task.defer(function() -- Line: 586
            -- upvalues: u140 (copy), u141 (copy)
            u140:VariantChampion(u141);
        end);
    end;
end;

function v2.VariantWatch(u142) -- Line: 592
    -- upvalues: u1 (copy), RunService (copy), GameSpeed (copy)
    u142.Variants = u142.Variants or {};
    u142.VariantChampions = u142.VariantChampions or {};

    for _, v in ipairs(u1) do
        u142[v] = u142[v] or {};
    end;

    u142.VariantWatched = setmetatable({}, {
        __mode = "k"
    });
    u142.VariantHeroes = setmetatable({}, {
        __mode = "k"
    });
    task.spawn(function() -- Line: 600
        -- upvalues: u142 (copy)
        local Players = workspace:WaitForChild("Players");
        Players.ChildAdded:Connect(function(p143) -- Line: 602
            -- upvalues: u142 (ref)
            u142:VariantWatchHero(p143);
        end);

        for _, child in ipairs(Players:GetChildren()) do
            u142:VariantWatchHero(child);
        end;
    end);
    task.spawn(function() -- Line: 609
        -- upvalues: u142 (copy)
        local Enemies = workspace:WaitForChild("Enemies");
        Enemies.ChildAdded:Connect(function(p144) -- Line: 611
            -- upvalues: u142 (ref)
            u142:VariantWatchEnemy(p144);
        end);

        for _, child in ipairs(Enemies:GetChildren()) do
            u142:VariantWatchEnemy(child);
        end;
    end);
    RunService.Heartbeat:Connect(function(p145) -- Line: 618
        -- upvalues: GameSpeed (ref), u142 (copy), u1 (ref)
        local v146 = p145 * GameSpeed.Get() * 1.3962634015954636;

        for i, v in pairs(u142.Variants) do
            if i.Parent then
                if v.Seals and (#v.Seals > 0 and not v.Dead) then
                    v.Spin = v.Spin + v146;
                    u142:VariantPlaceSeals(v);
                end;
            else
                u142:VariantClear(v);
            end;
        end;

        for _, v in ipairs(u1) do
            for i, v3 in pairs(u142[v]) do
                if i.Parent then
                    if not v3.Dead then
                        u142:VariantAffixStep(v3, p145);
                    end;
                else
                    u142:VariantClear(v3);
                end;
            end;
        end;

        for i, v in pairs(u142.VariantChampions) do
            if not i.Parent then
                u142:VariantClear(v);
            end;
        end;

        u142:VariantMarkStep(p145);
    end);
end;

local function beamPoint(p147, p148) -- Line: 646
    local Attachment0 = p147.Attachment0;
    local Attachment1 = p147.Attachment1;

    if not (Attachment0 and (Attachment1 and (Attachment0.Parent and Attachment1.Parent))) then
        return nil;
    end;

    local WorldPosition = Attachment0.WorldPosition;
    local WorldPosition2 = Attachment1.WorldPosition;
    local v149 = 1 - p148;

    return v149 * v149 * v149 * WorldPosition + 3 * v149 * v149 * p148 * (WorldPosition + Attachment0.WorldAxis * p147.CurveSize0) + 3 * v149 * p148 * p148 * (WorldPosition2 - Attachment1.WorldAxis * p147.CurveSize1) + p148 * p148 * p148 * WorldPosition2;
end;

local function chainBeam(p150) -- Line: 658
    local Beam = Instance.new("Beam");
    Beam.Name = "VariantBondWhip";
    Beam.Texture = p150:GetAttribute("Chain") or "";
    Beam.TextureMode = Enum.TextureMode.Static;
    Beam.TextureLength = 2;
    Beam.TextureSpeed = 0;
    Beam.Width0 = 0.42;
    Beam.Width1 = 0.42;
    Beam.LightEmission = 0.25;
    Beam.LightInfluence = 0;
    Beam.FaceCamera = true;
    Beam.Segments = 16;

    return Beam;
end;

function v2.VariantCarriers(p151, p152, p153) -- Line: 674
    local Parent = p153.Parent;

    if not (Parent and Parent:IsA("BasePart")) then
        return;
    end;

    for _, child in ipairs(p153:GetChildren()) do
        local v154 = child:IsA("ParticleEmitter") and child:GetAttribute("Carrier");

        if v154 then
            local Part = Instance.new("Part");
            Part.Name = "VariantCarrier";
            Part.Shape = v154 == "Sphere" and Enum.PartType.Ball or Enum.PartType.Block;
            local v155 = child:GetAttribute("CarrierSize") or 1;
            local v156 = v154 == "Sphere" and Vector3.new(v155, v155, v155) or v154 == "Flat" and Vector3.new(v155 * p152.Footprint, 0.05, v155 * p152.Footprint);

            if not v156 then
                local math_max_ret = math.max(p152.Size.X * 0.9, 1);
                local math_max_ret2 = math.max(p152.Size.Y * 0.6, 1);
                v156 = Vector3.new(math_max_ret, math_max_ret2, 0.4);
            end;

            Part.Size = v156;
            Part.Transparency = 1;
            Part.CanCollide = false;
            Part.CanQuery = false;
            Part.CanTouch = false;
            Part.CastShadow = false;
            Part.Massless = true;
            Part.CFrame = p153.WorldCFrame;
            local Weld = Instance.new("Weld");
            Weld.Part0 = Parent;
            Weld.Part1 = Part;
            Weld.C0 = p153.CFrame;
            Weld.Parent = Part;
            child.Parent = Part;
            Part.Parent = Parent;
            Part.Archivable = false;
            table.insert(p152.Made, Part);
        end;
    end;
end;

function v2.VariantMouthPos(p157, p158) -- Line: 706
    if p158.MouthParent and p158.MouthParent.Parent then
        return p158.MouthParent.CFrame:PointToWorldSpace(p158.MouthPosition);
    end;

    return p158.Body and p158.Body.Position;
end;

function v2.VariantVeil(p159, p160, p161, p162) -- Line: 713
    -- upvalues: TweenService (copy), GameSpeed (copy)
    local Kit = p160.Kit;
    local v163 = Kit:GetAttribute("Slate") or Color3.fromRGB(62, 64, 88);
    local v164 = Kit:GetAttribute("Darken") or 0.4;
    local v165 = p162 and 0 or (Kit:GetAttribute("Tween") or 0.25);
    p160.VeilColours = p160.VeilColours or {};
    local VeilColours = p160.VeilColours;

    for _, descendant in ipairs(p160.Model:GetDescendants()) do
        if descendant:IsA("BasePart") and (descendant.Transparency < 1 and (descendant.Name ~= "HumanoidRootPart" and not descendant.Name:match("^Variant"))) then
            if p161 and not VeilColours[descendant] then
                VeilColours[descendant] = descendant.Color;
            end;

            local v166 = VeilColours[descendant];

            if v166 then
                if p161 then
                    v166 = v166:Lerp(v163, v164) or v166;
                end;

                if v165 > 0 then
                    TweenService:Create(descendant, GameSpeed.TweenInfo(v165), {
                        Color = v166
                    }):Play();
                else
                    descendant.Color = v166;
                end;
            end;
        end;
    end;

    if not p161 then
        p160.VeilColours = nil;
    end;
end;

function v2.VariantAffixSetup(u167, u168) -- Line: 741
    -- upvalues: GameSpeed (copy)
    local Model = u168.Model;
    local Affix = u168.Affix;

    local function each(p169) -- Line: 744
        -- upvalues: u168 (copy)
        for _, v in ipairs(u168.Made) do
            for _, v3 in ipairs(v:IsA("ParticleEmitter") and { v } or v:GetDescendants()) do
                if v3:IsA("ParticleEmitter") then
                    p169(v3);
                end;
            end;
        end;
    end;

    local u170 = false;

    local function shroud(p171) -- Line: 754
        -- upvalues: Model (copy), u168 (copy), each (copy), Affix (copy), u170 (ref), u167 (copy)
        local u172;

        if Model:GetAttribute("Shrouded") == true then
            u172 = not u168.Dead;
        else
            u172 = false;
        end;

        each(function(p173) -- Line: 756
            -- upvalues: u172 (copy)
            if p173:GetAttribute("WhileShrouded") ~= nil then
                p173.Enabled = u172;
            end;
        end);

        if Affix == "Shrouded" and u172 ~= u170 then
            u167:VariantVeil(u168, u172, p171);
            local v174 = not (u172 or (p171 or (u168.Dead or not u168.Body))) and u168.Kit:FindFirstChild("TellUnveil");

            if v174 then
                u167:VariantBurst(v174, u168.Body.Position);
            end;
        end;

        u170 = u172;
    end;

    shroud(true);
    local Connections = u168.Connections;
    local AttributeChangedSignal = Model:GetAttributeChangedSignal("Shrouded");
    table.insert(Connections, AttributeChangedSignal:Connect(function() -- Line: 773
        -- upvalues: shroud (copy)
        shroud(false);
    end));

    if Affix == "Devouring" then
        local function feed(p175) -- Line: 777
            -- upvalues: Model (copy), u168 (copy), each (copy), u167 (copy)
            local u176 = Model:GetAttribute("Meals") or 0;
            local Kit = u168.Kit;
            each(function(p177) -- Line: 780
                -- upvalues: Kit (copy), u176 (copy)
                if p177.Name == "Hunger" then
                    p177.Rate = (p177:GetAttribute("BaseRate") or 2.6) * (1 + (Kit:GetAttribute("RatePerMeal") or 1.1) * u176);

                    return;
                end;

                if p177.Name == "Embers" and (p177.Parent and p177.Parent.Name == "VariantMouth") then
                    p177.Rate = (Kit:GetAttribute("EmbersPerMeal") or 1.5) * u176;

                    return;
                end;

                if p177.Name == "Glow" then
                    p177:SetAttribute("BaseSize", 0.25 + (Kit:GetAttribute("GlowPerMeal") or 0.08) * u176);
                end;
            end);

            if p175 and u176 > 0 then
                local TellMeal = Kit:FindFirstChild("TellMeal");
                local v178 = u167:VariantMouthPos(u168);

                if TellMeal and v178 then
                    u167:VariantBurst(TellMeal, v178);
                end;
            end;
        end;

        local u179 = Model:GetAttribute("Meals") or 0;
        local Kit = u168.Kit;
        each(function(p180) -- Line: 780
            -- upvalues: Kit (copy), u179 (copy)
            if p180.Name == "Hunger" then
                p180.Rate = (p180:GetAttribute("BaseRate") or 2.6) * (1 + (Kit:GetAttribute("RatePerMeal") or 1.1) * u179);

                return;
            end;

            if p180.Name == "Embers" and (p180.Parent and p180.Parent.Name == "VariantMouth") then
                p180.Rate = (Kit:GetAttribute("EmbersPerMeal") or 1.5) * u179;

                return;
            end;

            if p180.Name == "Glow" then
                p180:SetAttribute("BaseSize", 0.25 + (Kit:GetAttribute("GlowPerMeal") or 0.08) * u179);
            end;
        end);
        local Connections2 = u168.Connections;
        local AttributeChangedSignal2 = Model:GetAttributeChangedSignal("Meals");
        table.insert(Connections2, AttributeChangedSignal2:Connect(function() -- Line: 798
            -- upvalues: feed (copy)
            feed(true);
        end));
        u168.Glows = {};
        each(function(p181) -- Line: 802
            -- upvalues: u168 (copy)
            if p181.Name == "Glow" then
                table.insert(u168.Glows, p181);
            end;
        end);
    end;

    local u182 = {};
    each(function(p183) -- Line: 809
        -- upvalues: u182 (copy)
        for _, v in ipairs({ "While", "Unless", "RateAttr" }) do
            local Attribute = p183:GetAttribute(v);

            if type(Attribute) == "string" and not table.find(u182, Attribute) then
                table.insert(u182, Attribute);
            end;
        end;
    end);
    each(function(p184) -- Line: 818
        -- upvalues: Model (copy), u168 (copy)
        local Attribute = p184:GetAttribute("While");
        local Attribute2 = p184:GetAttribute("Unless");

        if type(Attribute) == "string" or type(Attribute2) == "string" then
            local v185;

            if type(Attribute) == "string" then
                v185 = Model:GetAttribute(Attribute);
            else
                v185 = false;
            end;

            local v186 = not u168.Dead;

            if v186 then
                if type(Attribute) == "string" and (v185 == nil or v185 == false) then
                    v186 = false;
                else
                    v186 = type(Attribute2) ~= "string" and true or not Model:GetAttribute(Attribute2);
                end;
            end;

            p184.Enabled = v186;
        end;

        local Attribute3 = p184:GetAttribute("RateAttr");

        if type(Attribute3) == "string" then
            local v187 = tonumber(Model:GetAttribute(Attribute3)) or 0;
            p184.Rate = (p184:GetAttribute("BaseRate") or 1) * (1 + (p184:GetAttribute("RatePer") or 0.5) * v187);
        end;
    end);

    local function gates() -- Line: 817
        -- upvalues: each (copy), Model (copy), u168 (copy)
        each(function(p188) -- Line: 818
            -- upvalues: Model (ref), u168 (ref)
            local Attribute = p188:GetAttribute("While");
            local Attribute2 = p188:GetAttribute("Unless");

            if type(Attribute) == "string" or type(Attribute2) == "string" then
                local v189;

                if type(Attribute) == "string" then
                    v189 = Model:GetAttribute(Attribute);
                else
                    v189 = false;
                end;

                local v190 = not u168.Dead;

                if v190 then
                    if type(Attribute) == "string" and (v189 == nil or v189 == false) then
                        v190 = false;
                    else
                        v190 = type(Attribute2) ~= "string" and true or not Model:GetAttribute(Attribute2);
                    end;
                end;

                p188.Enabled = v190;
            end;

            local Attribute3 = p188:GetAttribute("RateAttr");

            if type(Attribute3) == "string" then
                local v191 = tonumber(Model:GetAttribute(Attribute3)) or 0;
                p188.Rate = (p188:GetAttribute("BaseRate") or 1) * (1 + (p188:GetAttribute("RatePer") or 0.5) * v191);
            end;
        end);
    end;

    for _, v in ipairs(u182) do
        local Connections2 = u168.Connections;
        local AttributeChangedSignal2 = Model:GetAttributeChangedSignal(v);
        table.insert(Connections2, AttributeChangedSignal2:Connect(gates));
    end;

    u168.Holds = {};
    each(function(p192) -- Line: 837
        -- upvalues: u168 (copy)
        if p192:GetAttribute("Hold") then
            u168.Holds[p192] = {};
        end;
    end);

    if u168.Pips then
        local v193 = u168.PipKit:GetAttribute("CountAttr") or "Tithes";
        u167:VariantPipsRefresh(u168);
        local Connections2 = u168.Connections;
        local AttributeChangedSignal2 = Model:GetAttributeChangedSignal(v193);
        table.insert(Connections2, AttributeChangedSignal2:Connect(function() -- Line: 845
            -- upvalues: GameSpeed (ref), u167 (copy), u168 (copy)
            GameSpeed.Delay(0.15, function() -- Line: 846
                -- upvalues: u167 (ref), u168 (ref)
                u167:VariantPipsRefresh(u168);
            end);
        end));
    end;

    u168.Clock = 0;
end;

function v2.VariantBondStep(p194, p195) -- Line: 854
    local BondChain = p195.Model:FindFirstChild("BondChain");

    if BondChain ~= p195.Beam then
        for _, v in ipairs(p195.BondMade or {}) do
            if v.Parent then
                v:Destroy();
            end;
        end;

        p195.BondMade = {};
        p195.Beam = BondChain;

        if BondChain and (BondChain.Attachment0 and BondChain.Attachment1) then
            p195.BeamCurve = BondChain.CurveSize0;
            local Clasp = p195.Kit:FindFirstChild("Clasp");

            if Clasp then
                for _, v in ipairs({ BondChain.Attachment0, BondChain.Attachment1 }) do
                    if v.Parent then
                        local BondMade = p195.BondMade;
                        local Parent = v.Parent;
                        local Position = v.Position;
                        local Attachment = Instance.new("Attachment");
                        Attachment.Name = "Variant" .. Clasp.Name;
                        Attachment.CFrame = Clasp.CFrame;

                        if Position then
                            Attachment.Position = Position;
                        end;

                        for _, child in ipairs(Clasp:GetChildren()) do
                            child:Clone().Parent = Attachment;
                        end;

                        Attachment.Parent = Parent;
                        Attachment.Archivable = false;
                        table.insert(p195.Made, Attachment);
                        table.insert(BondMade, Attachment);
                    end;
                end;
            end;

            local Mid = p195.Kit:FindFirstChild("Mid");
            local Attachment0 = BondChain.Attachment0;
            local Attachment1 = BondChain.Attachment1;
            local v196;

            if Attachment0 and (Attachment1 and (Attachment0.Parent and Attachment1.Parent)) then
                local WorldPosition = Attachment0.WorldPosition;
                local WorldPosition2 = Attachment1.WorldPosition;
                v196 = 0.125 * WorldPosition + 0.375 * (WorldPosition + Attachment0.WorldAxis * BondChain.CurveSize0) + 0.375 * (WorldPosition2 - Attachment1.WorldAxis * BondChain.CurveSize1) + 0.125 * WorldPosition2;
            else
                v196 = nil;
            end;

            if Mid and v196 then
                local Attachment = Instance.new("Attachment");
                Attachment.Parent = workspace.Terrain;
                Attachment.WorldPosition = v196;

                for _, child in ipairs(Mid:GetChildren()) do
                    child:Clone().Parent = Attachment;
                end;

                Attachment.Archivable = false;
                table.insert(p195.Made, Attachment);
                p195.BondMid = Attachment;
                table.insert(p195.BondMade, Attachment);
            end;
        end;
    end;

    if p195.Beam and p195.Beam.Parent then
        local v197 = math.sin(p195.Clock * 2.2) * 0.22;
        p195.Beam.CurveSize0 = (p195.BeamCurve or -1.5) + v197;
        p195.Beam.CurveSize1 = -(p195.BeamCurve or -1.5) + v197 * 0.6;
        local Beam = p195.Beam;
        local Attachment0 = Beam.Attachment0;
        local Attachment1 = Beam.Attachment1;
        local v198;

        if Attachment0 and (Attachment1 and (Attachment0.Parent and Attachment1.Parent)) then
            local WorldPosition = Attachment0.WorldPosition;
            local WorldPosition2 = Attachment1.WorldPosition;
            v198 = 0.125 * WorldPosition + 0.375 * (WorldPosition + Attachment0.WorldAxis * Beam.CurveSize0) + 0.375 * (WorldPosition2 - Attachment1.WorldAxis * Beam.CurveSize1) + 0.125 * WorldPosition2;
        else
            v198 = nil;
        end;

        if v198 and (p195.BondMid and p195.BondMid.Parent) then
            p195.BondMid.WorldPosition = v198;
        end;
    end;
end;

function v2.VariantAffixStep(p199, p200, p201) -- Line: 898
    -- upvalues: GameSpeed (copy)
    p200.Clock = (p200.Clock or 0) + p201 * GameSpeed.Get();

    if p200.Glows and #p200.Glows > 0 then
        local v202 = p200.Kit:GetAttribute("GlowPeriod") or 1.6;
        local math_sin_ret = math.sin(p200.Clock * 2 * 3.141592653589793 / v202);

        for _, v in ipairs(p200.Glows) do
            if v.Parent then
                local v203 = v:GetAttribute("BaseSize") or 0.25;
                v.Size = NumberSequence.new(v203 * (math_sin_ret * 0.12 + 1));
                v.Transparency = NumberSequence.new(0.55 - math_sin_ret * 0.2);
            end;
        end;
    end;

    if p200.Holds then
        p199:VariantHoldStep(p200);
    end;

    if p200.Pips then
        p199:VariantPlacePips(p200);
    end;

    if p200.Affix == "Bonded" then
        p199:VariantBondStep(p200);
    end;
end;

function v2.VariantMarkRefresh(p204, p205) -- Line: 922
    -- upvalues: FX (copy)
    p204.Marks = p204.Marks or {};
    p204.GrudgeFlying = p204.GrudgeFlying or {};
    local v206;

    if p205 then
        if p205.Parent == nil or p205:GetAttribute("AvengedMark") ~= true then
            v206 = false;
        else
            v206 = (p204.GrudgeFlying[p205] or 0) == 0;
        end;
    else
        v206 = p205;
    end;

    local v207 = p204.Marks[p205];

    if not v206 or v207 then
        if not v206 and v207 then
            for _, v in ipairs(v207.Made) do
                if v.Parent then
                    v:Destroy();
                end;
            end;

            p204.Marks[p205] = nil;
        end;

        return;
    end;

    local Variants = FX:FindFirstChild("Variants");

    if Variants then
        Variants = Variants:FindFirstChild("DreadVengeful");
    end;

    local Head = p205:FindFirstChild("Head");

    if not (Variants and Head) then
        return;
    end;

    local Mark = Variants:FindFirstChild("Mark");
    local v208 = Mark and (Mark:GetAttribute("Size") or 0.84) or 0.84;
    local BillboardGui = Instance.new("BillboardGui");
    BillboardGui.Name = "VariantAvenged";
    BillboardGui.Adornee = Head;
    BillboardGui.Size = UDim2.new(v208, 0, v208, 0);
    BillboardGui.LightInfluence = 0;
    BillboardGui.Brightness = 1.6;
    local v209 = Mark and (Mark:GetAttribute("Height") or 1.5) or 1.5;
    BillboardGui.StudsOffsetWorldSpace = Vector3.new(0, v209, 0);
    local ImageLabel = Instance.new("ImageLabel");
    ImageLabel.BackgroundTransparency = 1;
    ImageLabel.Size = UDim2.fromScale(1, 1);
    ImageLabel.Image = Mark and (Mark:GetAttribute("Image") or "") or "";
    ImageLabel.Parent = BillboardGui;
    BillboardGui.Archivable = false;
    BillboardGui.Parent = Head;
    local v210 = {
        Clock = 0,
        Gui = BillboardGui,
        Spec = Mark,
        Made = { BillboardGui }
    };
    local Shoulders = Variants:FindFirstChild("Shoulders");
    local Torso = p205:FindFirstChild("Torso");

    if Shoulders and Torso then
        for _, v in ipairs({ -0.7, 0.7 }) do
            local Attachment = Instance.new("Attachment");
            Attachment.Name = "VariantAvengedShoulder";
            Attachment.Position = Vector3.new(v, 1, 0);

            for _, child in ipairs(Shoulders:GetChildren()) do
                local v211 = child:Clone();

                if v211:IsA("ParticleEmitter") then
                    v211.Rate = v211.Rate / 2;
                end;

                v211.Parent = Attachment;
            end;

            Attachment.Archivable = false;
            Attachment.Parent = Torso;
            table.insert(v210.Made, Attachment);
        end;
    end;

    p204.Marks[p205] = v210;
end;

function v2.VariantMarkStep(p212, p213) -- Line: 980
    -- upvalues: GameSpeed (copy)
    for i, v in pairs(p212.Marks or {}) do
        if i.Parent and v.Gui.Parent then
            v.Clock = v.Clock + p213 * GameSpeed.Get();
            local Spec = v.Spec;
            local v214 = Spec and (Spec:GetAttribute("Height") or 1.5) or 1.5;
            local v215 = Spec and (Spec:GetAttribute("Bob") or 0.08) or 0.08;
            local v216 = Spec and Spec:GetAttribute("Period") or 2;
            local Gui = v.Gui;
            local v217 = v214 + v215 * math.sin(v.Clock * 2 * 3.141592653589793 / v216);
            Gui.StudsOffsetWorldSpace = Vector3.new(0, v217, 0);
        else
            p212.Marks[i] = nil;
        end;
    end;
end;

function v2.VariantWatchHero(u218, u219) -- Line: 995
    if not u219:IsA("Model") or u218.VariantHeroes[u219] then
        return;
    end;

    u218.VariantHeroes[u219] = true;
    u219:GetAttributeChangedSignal("AvengedMark"):Connect(function() -- Line: 1000
        -- upvalues: u218 (copy), u219 (copy)
        u218:VariantMarkRefresh(u219);
    end);
    u218:VariantMarkRefresh(u219);
end;

function v2.VariantGrudgeBolt(u220, u221, u222, u223, u224) -- Line: 1006
    -- upvalues: GameSpeed (copy), RunService (copy), Debris (copy)
    local Bolt = u221:FindFirstChild("Bolt");
    local u225 = Bolt and (Bolt:GetAttribute("Flight") or 0.55) or 0.55;
    local u226 = Bolt and (Bolt:GetAttribute("Apex") or 3) or 3;
    u220.GrudgeFlying = u220.GrudgeFlying or {};
    u220.GrudgeFlying[u223] = (u220.GrudgeFlying[u223] or 0) + 1;
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = u222;

    if Bolt then
        for _, child in ipairs(Bolt:GetChildren()) do
            child:Clone().Parent = Attachment;
        end;
    end;

    local Head = Attachment:FindFirstChild("Head");
    local u227 = GameSpeed.Clock();
    local u228 = u222;
    local Position = u224.Position;
    local u229 = false;
    local u230 = nil;
    u230 = RunService.Heartbeat:Connect(function() -- Line: 1024
        -- upvalues: GameSpeed (ref), u227 (copy), u225 (copy), u224 (copy), Position (ref), u222 (copy), u226 (copy), u228 (ref), Attachment (copy), u229 (ref), Head (copy), u230 (ref), Debris (ref), u221 (copy), u220 (copy), u223 (copy)
        local v231 = (GameSpeed.Clock() - u227) / u225;
        local math_clamp_ret = math.clamp(v231, 0, 1);

        if u224.Parent then
            Position = u224.Position;
        end;

        local v232 = (u222 + Position) / 2 + Vector3.new(0, u226 + (Position - u222).Magnitude * 0.12, 0);
        local v233 = 1 - math_clamp_ret;
        local v234 = v233 * v233 * u222 + v233 * 2 * math_clamp_ret * v232 + math_clamp_ret * math_clamp_ret * Position;
        local v235 = v234 - u228;

        if v235.Magnitude > 0.001 then
            Attachment.WorldCFrame = CFrame.lookAt(v234, v234 + v235);
        else
            Attachment.WorldPosition = v234;
        end;

        u228 = v234;

        if not (u229 or (not Head or math_clamp_ret <= 0)) then
            u229 = true;
            Head:Emit(1);
        end;

        if math_clamp_ret >= 1 or not Attachment.Parent then
            u230:Disconnect();

            for _, child in ipairs(Attachment:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Enabled = false;
                end;
            end;

            if Head then
                Head:Clear();
            end;

            Debris:AddItem(Attachment, 1);
            local TellBrandLand = u221:FindFirstChild("TellBrandLand");

            if TellBrandLand then
                u220:VariantBurst(TellBrandLand, Position);
            end;

            u220.GrudgeFlying[u223] = math.max(0, (u220.GrudgeFlying[u223] or 1) - 1);
            u220:VariantMarkRefresh(u223);
        end;
    end);
end;

function v2.VariantBondPulse(u236, p237, u238) -- Line: 1064
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy), beamPoint (copy), Debris (copy)
    local Variants = FX:FindFirstChild("Variants");

    if Variants then
        Variants = Variants:FindFirstChild("DreadBonded");
    end;

    if not Variants then
        return;
    end;

    local u239 = p237 and p237:FindFirstChild("BondChain");

    if not u239 then
        if u238 then
            u239 = u238:FindFirstChild("BondChain");
        else
            u239 = u238;
        end;
    end;

    local u240;

    if p237 then
        u240 = p237:FindFirstChild("Torso") or (p237:FindFirstChild("HumanoidRootPart") or p237.PrimaryPart);
    else
        u240 = p237;
    end;

    if u238 then
        u238 = u238:FindFirstChild("Torso") or (u238:FindFirstChild("HumanoidRootPart") or u238.PrimaryPart);
    end;

    local TellSplit = Variants:FindFirstChild("TellSplit");

    if TellSplit and u240 then
        u236:VariantBurst(TellSplit, u240.Position);
    end;

    local Bead = Variants:FindFirstChild("Bead");
    local u241 = Bead and (Bead:GetAttribute("Travel") or 0.25) or 0.25;
    local u242;

    if u239 == nil or (u239.Attachment1 == nil or p237 == nil) then
        u242 = false;
    else
        u242 = u239.Attachment1:IsDescendantOf(p237);
    end;

    local v243 = u240 and u240.Position;

    if not v243 then
        if u238 then
            v243 = u238.Position;
        else
            v243 = u238;
        end;
    end;

    if not v243 then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = v243;

    if Bead then
        for _, child in ipairs(Bead:GetChildren()) do
            child:Clone().Parent = Attachment;
        end;
    end;

    local Bead2 = Attachment:FindFirstChild("Bead");
    local u244 = GameSpeed.Clock();
    local u245 = nil;
    u245 = RunService.Heartbeat:Connect(function() -- Line: 1092
        -- upvalues: GameSpeed (ref), u244 (copy), u241 (copy), u239 (copy), beamPoint (ref), u242 (copy), u240 (copy), u238 (copy), Attachment (copy), Bead2 (copy), u245 (ref), Debris (ref), Variants (copy), u236 (copy)
        local v246 = (GameSpeed.Clock() - u244) / u241;
        local math_clamp_ret = math.clamp(v246, 0, 1);
        local v247 = u239 and u239.Parent;

        if v247 then
            local v248;

            if u242 then
                v248 = 1 - math_clamp_ret or math_clamp_ret;
            else
                v248 = math_clamp_ret;
            end;

            v247 = beamPoint(u239, v248);
        end;

        if not v247 and (u240 and u238) then
            v247 = u240.Position:Lerp(u238.Position, math_clamp_ret);
        end;

        if v247 then
            Attachment.WorldPosition = v247;
        end;

        if Bead2 and (math_clamp_ret > 0 and not Bead2:GetAttribute("Done")) then
            Bead2:SetAttribute("Done", true);
            Bead2:Emit(1);
        end;

        if u239 and u239.Parent then
            u239.Brightness = math.sin(3.141592653589793 * math_clamp_ret) * 1.2 + 1;
        end;

        if math_clamp_ret >= 1 then
            u245:Disconnect();

            if u239 and u239.Parent then
                u239.Brightness = 1;
            end;

            for _, child in ipairs(Attachment:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Enabled = false;
                end;
            end;

            Debris:AddItem(Attachment, 0.6);
            local TellSplitLand = Variants:FindFirstChild("TellSplitLand");

            if TellSplitLand and (u238 and u238.Parent) then
                u236:VariantBurst(TellSplitLand, u238.Position);
            end;
        end;
    end);
end;

function v2.VariantBondSnap(u249, p250, p251) -- Line: 1127
    -- upvalues: FX (copy), GameSpeed (copy), RunService (copy)
    local Variants = FX:FindFirstChild("Variants");

    if Variants then
        Variants = Variants:FindFirstChild("DreadBonded");
    end;

    if p250 then
        p250 = p250:FindFirstChild("HumanoidRootPart") or p250.PrimaryPart;
    end;

    if p251 then
        p251 = p251:FindFirstChild("HumanoidRootPart") or p251.PrimaryPart;
    end;

    if not (Variants and (p250 and p251)) then
        return;
    end;

    local BondAnchor = p250:FindFirstChild("BondAnchor");
    local BondAnchor2 = p251:FindFirstChild("BondAnchor");
    local u252 = BondAnchor and BondAnchor.WorldPosition or p250.Position;
    local TellSnap = Variants:FindFirstChild("TellSnap");

    if TellSnap then
        u249:VariantBurst(TellSnap, u252);
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = u252;
    local u253;

    if BondAnchor2 then
        u253 = BondAnchor2;
    else
        local Position = p251.Position;
        u253 = Instance.new("Attachment");
        u253.Parent = workspace.Terrain;
        u253.WorldPosition = Position;
    end;

    local Beam = Instance.new("Beam");
    Beam.Name = "VariantBondWhip";
    Beam.Texture = Variants:GetAttribute("Chain") or "";
    Beam.TextureMode = Enum.TextureMode.Static;
    Beam.TextureLength = 2;
    Beam.TextureSpeed = 0;
    Beam.Width0 = 0.42;
    Beam.Width1 = 0.42;
    Beam.LightEmission = 0.25;
    Beam.LightInfluence = 0;
    Beam.FaceCamera = true;
    Beam.Segments = 16;
    Beam.Attachment0 = u253;
    Beam.Attachment1 = Attachment;
    Beam.Parent = workspace.Terrain;
    local u254 = TellSnap and (TellSnap:GetAttribute("Whip") or 0.45) or 0.45;
    local u255 = TellSnap and TellSnap:GetAttribute("Dip") or 0.9;
    local u256 = GameSpeed.Clock();
    local u257 = nil;
    u257 = RunService.Heartbeat:Connect(function() -- Line: 1151
        -- upvalues: GameSpeed (ref), u256 (copy), u254 (copy), u253 (copy), u252 (copy), Attachment (copy), u255 (copy), u257 (ref), Beam (copy), BondAnchor2 (copy), Variants (copy), u249 (copy)
        local v258 = (GameSpeed.Clock() - u256) / u254;
        local math_clamp_ret = math.clamp(v258, 0, 1);
        local v259 = u253.Parent and u253.WorldPosition or u252;
        local v260 = u252:Lerp(v259, math_clamp_ret * math_clamp_ret);
        local v261 = u255 * math.sin(3.141592653589793 * math_clamp_ret);
        Attachment.WorldPosition = v260 - Vector3.new(0, v261, 0);

        if math_clamp_ret >= 1 then
            u257:Disconnect();
            Beam:Destroy();
            Attachment:Destroy();

            if u253 ~= BondAnchor2 then
                u253:Destroy();
            end;

            local TellSnapLand = Variants:FindFirstChild("TellSnapLand");

            if TellSnapLand then
                u249:VariantBurst(TellSnapLand, v259);
            end;
        end;
    end);
end;

function v2.VariantAvengedSpend(p262, p263) -- Line: 1171
    -- upvalues: FX (copy)
    local Variants = FX:FindFirstChild("Variants");

    if Variants then
        Variants = Variants:FindFirstChild("DreadVengeful");
    end;

    local v264;

    if p263 then
        v264 = p263:FindFirstChild("Head");
    else
        v264 = p263;
    end;

    if Variants then
        Variants = Variants:FindFirstChild("TellSpend");
    end;

    if Variants and v264 then
        local v265 = p262.Marks and p262.Marks[p263];
        p262:VariantBurst(Variants, v264.Position + Vector3.new(0, v265 and v265.Gui.StudsOffsetWorldSpace.Y or 1.5, 0));
    end;

    if p262.Marks and p262.Marks[p263] then
        for _, v in ipairs(p262.Marks[p263].Made) do
            if v.Parent then
                v:Destroy();
            end;
        end;

        p262.Marks[p263] = nil;
    end;
end;

function v2.VariantEat(u266, u267, p268) -- Line: 1190
    -- upvalues: surfaceParts (copy), TweenService (copy), GameSpeed (copy), RunService (copy), Debris (copy)
    local TellDrain = u267.Kit:FindFirstChild("TellDrain");
    local v269 = u266:VariantMouthPos(u267);
    local v270;

    if p268 then
        v270 = p268:FindFirstChild("HumanoidRootPart") or p268.PrimaryPart;
    else
        v270 = p268;
    end;

    if not (TellDrain and (v269 and v270)) then
        return;
    end;

    local u271 = TellDrain:GetAttribute("Grow") or 0.25;
    local u272 = TellDrain:GetAttribute("Hold") or 0.55;
    local u273 = TellDrain:GetAttribute("Fade") or 0.2;
    local Attachment = Instance.new("Attachment");
    Attachment.Name = "VariantEatMouth";

    if u267.MouthParent then
        Attachment.Position = u267.MouthPosition;
        Attachment.Parent = u267.MouthParent;
    else
        Attachment.Parent = workspace.Terrain;
        Attachment.WorldPosition = v269;
    end;

    local v274 = surfaceParts(p268, v270);
    local u275 = {};

    for i = 1, TellDrain:GetAttribute("Strands") or 3 do
        local v276 = v274[(i - 1) % math.max(#v274, 1) + 1];
        local v277;

        if v276 then
            local Attachment2 = Instance.new("Attachment");
            Attachment2.Name = "VariantEatStrand";
            local v278 = (math.random() - 0.5) * v276.Size.X * 0.5;
            local v279 = (math.random() - 0.5) * v276.Size.Y * 0.5;
            Attachment2.Position = Vector3.new(v278, v279, 0);
            Attachment2.Parent = v276;
            Attachment2.WorldCFrame = CFrame.lookAt(Attachment2.WorldPosition, v269);
            local Beam = Instance.new("Beam");
            Beam.Texture = TellDrain:GetAttribute("Silk") or "";
            Beam.Color = ColorSequence.new(TellDrain:GetAttribute("SilkColour") or Color3.fromRGB(255, 158, 86));
            Beam.Width0 = 0.6;
            Beam.Width1 = 0.3;
            Beam.TextureSpeed = -1.4;
            Beam.LightEmission = 1;
            Beam.LightInfluence = 0;
            Beam.FaceCamera = true;
            Beam.Segments = 16;
            Beam.CurveSize0 = (i - 2) * 0.8;
            Beam.Transparency = NumberSequence.new(1);
            Beam.Attachment0 = Attachment2;
            Beam.Attachment1 = Attachment;
            Beam.Parent = Attachment2;
            local Magnitude = (v269 - Attachment2.WorldPosition).Magnitude;
            v277 = i;

            for _, child in ipairs(TellDrain:GetChildren()) do
                if child:IsA("ParticleEmitter") and (child:GetAttribute("Travel") or child:GetAttribute("Source") and v277 == 1) then
                    local v280 = child:Clone();

                    if child:GetAttribute("Travel") then
                        v280.Speed = NumberRange.new((math.max(Magnitude / 0.5, 1)));
                    end;

                    v280.Parent = Attachment2;
                end;
            end;

            table.insert(u275, {
                Anchor = Attachment2,
                Beam = Beam
            });
        else
            v277 = i;
        end;
    end;

    local v281 = TellDrain:GetAttribute("BodyFade") or 0.4;

    for _, descendant in ipairs(p268:GetDescendants()) do
        if descendant:IsA("BasePart") and descendant.Transparency < 1 then
            TweenService:Create(descendant, GameSpeed.TweenInfo(u271 + u272), {
                Color = descendant.Color:Lerp(Color3.fromRGB(96, 96, 96), v281)
            }):Play();
        end;
    end;

    local v282 = TellDrain:GetAttribute("Heal") or 0.45;
    GameSpeed.Delay(v282, function() -- Line: 1254
        -- upvalues: u267 (copy), u266 (copy)
        local TellGulp = u267.Kit:FindFirstChild("TellGulp");
        local v283 = u266:VariantMouthPos(u267);

        if TellGulp and v283 then
            u266:VariantBurst(TellGulp, v283);
        end;

        local TellHeal = u267.Kit:FindFirstChild("TellHeal");

        if TellHeal and (u267.Body and u267.Body.Parent) then
            u266:VariantBurst(TellHeal, u267.Body.Position);
        end;
    end);
    local u284 = GameSpeed.Clock();
    local u285 = nil;
    u285 = RunService.Heartbeat:Connect(function() -- Line: 1267
        -- upvalues: GameSpeed (ref), u284 (copy), u271 (copy), u272 (copy), u273 (copy), u275 (copy), u285 (ref), Debris (ref), Attachment (copy)
        local v286 = GameSpeed.Clock() - u284;
        local v287;

        if v286 < u271 then
            v287 = v286 / u271;
        else
            v287 = v286 < u271 + u272 and 1 or 1 - math.clamp((v286 - u271 - u272) / u273, 0, 1);
        end;

        for _, v in ipairs(u275) do
            if v.Beam.Parent then
                v.Beam.Transparency = NumberSequence.new(1 - v287 * 0.85);

                if u271 + u272 <= v286 then
                    for _, child in ipairs(v.Anchor:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            child.Enabled = false;
                        end;
                    end;
                end;
            end;
        end;

        if u271 + u272 + u273 <= v286 then
            u285:Disconnect();

            for _, v in ipairs(u275) do
                Debris:AddItem(v.Anchor, 0.6);
            end;

            Debris:AddItem(Attachment, 0.6);
        end;
    end);
end;

local function partTop(p288) -- Line: 1299
    local v289 = p288.Size / 2;
    local v290 = (-1 / 0);

    for _, v in ipairs({ -1, 1 }) do
        local v291 = v;

        for _, v3 in ipairs({ -1, 1 }) do
            local v292 = v3;

            for _, v4 in ipairs({ -1, 1 }) do
                local Y = (p288.CFrame * Vector3.new(v289.X * v291, v289.Y * v292, v289.Z * v4)).Y;
                v290 = math.max(v290, Y);
            end;
        end;
    end;

    return v290;
end;

local function scaleEmitter(p293, p294) -- Line: 1312
    if p294 and (p293:IsA("ParticleEmitter") and p293:GetAttribute("Scale")) then
        local v295 = {};

        for _, v in ipairs(p293.Size.Keypoints) do
            table.insert(v295, NumberSequenceKeypoint.new(v.Time, v.Value * p294, v.Envelope * p294));
        end;

        p293.Size = NumberSequence.new(v295);
    end;
end;

function v2.VariantPerch(p296, p297, p298, p299) -- Line: 1322
    -- upvalues: partTop (copy), findDeep (copy)
    local Model = p297.Model;
    local Root = p297.Root;
    local v300 = (p299:GetAttribute("Lift") or 0) * p297.Scale;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    local function nearer(p301, p302) -- Line: 1326
        -- upvalues: workspace_CurrentCamera (copy)
        if not (p301 and (p302 and workspace_CurrentCamera)) then
            return p301 or p302;
        end;

        local Position = workspace_CurrentCamera.CFrame.Position;

        if (p301.Position - Position).Magnitude <= (p302.Position - Position).Magnitude then
            p302 = p301 or p302;
        end;

        return p302;
    end;

    if p298 == "Over" then
        local v303 = p297.Head and p297.Head ~= Root and p297.Head or p297.Body;

        if not v303 then
            return nil;
        end;

        local v304 = math.max(v303.Size.X, v303.Size.Z) * 0.75;
        local v305 = partTop(v303);

        for _, descendant in ipairs(Model:GetDescendants()) do
            if descendant:IsA("BasePart") and (descendant ~= Root and (descendant.Transparency < 1 and not (descendant.Name:match("^Variant") or (Vector3.new(descendant.Position.X - v303.Position.X, 0, descendant.Position.Z - v303.Position.Z).Magnitude > v304 or descendant.Position.Y <= v303.Position.Y - v303.Size.Y * 0.25)))) then
                local v306 = partTop(descendant);
                v305 = math.max(v305, v306);
            end;
        end;

        if Model:GetAttribute("Champion") then
            local v307 = math.max(p297.Size.X, p297.Size.Z) / 5;
            v300 = v300 + math.clamp(v307, 0.7, 1.3) * 1.1;
        end;

        return v303, Vector3.new(v303.Position.X, v305 + v300, v303.Position.Z);
    end;

    local v308 = Model:FindFirstChild("Left Arm");
    local v309 = Model:FindFirstChild("Right Arm");

    if v308 and (v309 and workspace_CurrentCamera) then
        local Position = workspace_CurrentCamera.CFrame.Position;

        if (v308.Position - Position).Magnitude <= (v309.Position - Position).Magnitude then
            v309 = v308 or v309;
        end;
    else
        v309 = v308 or v309;
    end;

    local v310 = nil;

    if v309 then
        v310 = v309.CFrame * Vector3.new(0, v309.Size.Y * 0.5 + 0.1, 0);
    else
        local v311 = findDeep(Model, "UpperArmL", "BasePart");
        v309 = findDeep(Model, "UpperArmR", "BasePart");

        if v311 and (v309 and workspace_CurrentCamera) then
            local Position = workspace_CurrentCamera.CFrame.Position;

            if (v311.Position - Position).Magnitude <= (v309.Position - Position).Magnitude then
                v309 = v311 or v309;
            end;
        else
            v309 = v311 or v309;
        end;

        if v309 then
            local X = v309.Position.X;
            local v312 = partTop(v309) + 0.15;
            v310 = Vector3.new(X, v312, v309.Position.Z);
        else
            v309 = findDeep(Model, "Neck", "BasePart");

            if v309 then
                local X = v309.Position.X;
                local v313 = partTop(v309) + 0.1;
                v310 = Vector3.new(X, v313, v309.Position.Z);
            end;
        end;
    end;

    if not v309 then
        v309 = p297.Body or Root;
        v310 = Root.CFrame:PointToWorldSpace((Vector3.new(p297.Centre.X, p297.Low.Y + p297.Size.Y * 0.8, p297.Low.Z + p297.Size.Z * 0.3)));
    end;

    return v309, v310 + Vector3.new(0, v300, 0);
end;

function v2.VariantPipsSetup(p314, p315, p316) -- Line: 1375
    -- upvalues: cloneInto (copy)
    p315.Pips = {};
    p315.PipKit = p316;

    for i = 1, p316:GetAttribute("Count") or 6 do
        local Pips = p315.Pips;
        local v317 = cloneInto(p315, p316, p315.Root, nil, p315.Footprint);
        table.insert(Pips, v317);
        local _ = i;
    end;

    p314:VariantPlacePips(p315);
end;

function v2.VariantPlacePips(p318, p319) -- Line: 1384
    local PipKit = p319.PipKit;
    local v320 = #p319.Pips;

    if v320 == 0 then
        return;
    end;

    local v321 = (PipKit:GetAttribute("Radius") or 1) * p319.Footprint;
    local v322 = math.rad(p319.RingPhase or 0) * (PipKit:GetAttribute("SpinSign") or 1);
    local Centre = p319.Centre;
    local v323 = p319.Low.Y + 0.12 + (PipKit:GetAttribute("Lift") or 0.3);

    for i, v in ipairs(p319.Pips) do
        local v324 = v322 + (i - 1) / v320 * 2 * 3.141592653589793;
        local v325 = Centre.X + math.cos(v324) * v321;
        local v326 = Centre.Z + math.sin(v324) * v321;
        v.Position = Vector3.new(v325, v323, v326);
    end;
end;

function v2.VariantPipsRefresh(p327, p328) -- Line: 1400
    if not p328.Pips or p328.Dead then
        return;
    end;

    local Model = p328.Model;
    local v329 = p328.PipKit:GetAttribute("CountAttr") or "Tithes";
    local v330 = (tonumber(Model:GetAttribute(v329)) or 0) - (p328.InFlight or 0);
    local math_clamp_ret = math.clamp(v330, 0, #p328.Pips);

    for i, v in ipairs(p328.Pips) do
        local v331 = i;

        for _, child in ipairs(v:GetChildren()) do
            if child:IsA("ParticleEmitter") then
                child.Enabled = v331 <= math_clamp_ret;
            end;
        end;
    end;
end;

function v2.VariantHoldStep(p332, p333) -- Line: 1415
    local os_clock_ret = os.clock();

    for i, v in pairs(p333.Holds) do
        if i.Parent then
            if i.Enabled then
                local v334 = i:GetAttribute("Spin") or 0;
                local Parent = i.Parent;
                local v335 = Parent:IsA("Attachment") and Parent.WorldPosition or nil;

                if v.At and (v335 and (v.Pos and (v335 - v.Pos).Magnitude > 0.5)) then
                    i:Clear();
                    v.At = nil;
                end;

                if not v.At or os_clock_ret - v.At >= i.Lifetime.Max - 1 then
                    local v336 = v.At and v.Phase + v334 * (os_clock_ret - v.At) or math.random() * 360;
                    i.Rotation = NumberRange.new(v336);
                    i.RotSpeed = NumberRange.new(v334);
                    i:Emit(1);
                    v.At = os_clock_ret;
                    v.Phase = v336;
                    v.Pos = v335;
                end;

                if v334 ~= 0 then
                    p333.RingPhase = v.Phase + v334 * (os_clock_ret - v.At);
                end;
            elseif v.At then
                i:Clear();
                v.At = nil;
            end;
        else
            p333.Holds[i] = nil;
        end;
    end;
end;

function v2.VariantSpot(p337, p338, p339) -- Line: 1445
    local Root = p338.Root;

    if p339 == "Feet" then
        return Root.CFrame:PointToWorldSpace((Vector3.new(p338.Centre.X, p338.Low.Y + 0.12, p338.Centre.Z))), p338.Footprint;
    end;

    local v340;

    if p339 == "Over" or p339 == "Shoulder" then
        v340 = p338[p339 .. "Anchor"];
    else
        v340 = false;
    end;

    if v340 and v340.Parent then
        return v340.WorldPosition, p338.Scale;
    end;

    if p339 ~= "Centre" and (p339 ~= "Over" and p339 ~= "Shoulder") then
        return p338.Body.Position, p338.Scale;
    end;

    local LookVector = Root.CFrame.LookVector;
    local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);
    local v341 = Root.CFrame:PointToWorldSpace(p338.Centre);

    if Vector3_new_ret.Magnitude > 0.01 then
        v341 = v341 + Vector3_new_ret.Unit * math.min(p338.Size.X, p338.Size.Z) * 0.5;
    end;

    return v341, p338.Scale;
end;

function v2.VariantPulseAt(p342, p343, p344, p345, p346) -- Line: 1466
    -- upvalues: scaleEmitter (copy), Debris (copy), GameSpeed (copy)
    local v347, v348 = p342:VariantSpot(p343, p344:GetAttribute("At"));
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = v347;
    local Attribute = p344:GetAttribute("Toward");

    if Attribute then
        local LookVector = p343.Root.CFrame.LookVector;
        local Vector3_new_ret = Vector3.new(LookVector.X, 0, LookVector.Z);

        if Vector3_new_ret.Magnitude > 0.01 then
            Attachment.WorldCFrame = CFrame.lookAt(v347, v347 + Vector3_new_ret.Unit + Vector3.new(0, Attribute, 0));
        end;
    end;

    for _, v in ipairs(p345) do
        local v349 = v:Clone();
        scaleEmitter(v349, v348);
        v349.Parent = Attachment;
    end;

    p342:TriggerEmitters(Attachment);
    Debris:AddItem(Attachment, GameSpeed.Time(p344:GetAttribute("Lifetime") or (p346 or 2)));

    return Attachment;
end;

function v2.VariantCarry(u350, u351, u352, p353, u354) -- Line: 1487
    -- upvalues: Debris (copy), GameSpeed (copy), RunService (copy)
    local u355 = u352:GetAttribute("Travel") or 0.6;
    local u356 = u352:GetAttribute("Arc") or 1.2;
    local Position = p353.Position;
    local Attachment = Instance.new("Attachment");
    Attachment.Parent = workspace.Terrain;
    Attachment.WorldPosition = Position;

    for _, child in ipairs(u352:GetChildren()) do
        child:Clone().Parent = Attachment;
    end;

    u350:TriggerEmitters(Attachment);
    Debris:AddItem(Attachment, GameSpeed.Time(u355 + 1.5));
    local u357 = GameSpeed.Clock();
    local u358 = nil;
    u358 = RunService.Heartbeat:Connect(function() -- Line: 1499
        -- upvalues: Attachment (copy), u351 (copy), u358 (ref), u354 (copy), u350 (copy), u352 (copy), GameSpeed (ref), u357 (copy), u355 (copy), Position (copy), u356 (copy)
        if not (Attachment.Parent and u351.Root.Parent) then
            u358:Disconnect();
            u354(false);

            return;
        end;

        local v359 = u350:VariantSpot(u351, u352:GetAttribute("At"));
        local v360 = (GameSpeed.Clock() - u357) / u355;
        local math_clamp_ret = math.clamp(v360, 0, 1);
        local v361 = Position:Lerp(v359, math_clamp_ret);
        local v362 = math.sin(math_clamp_ret * 3.141592653589793) * u356;
        Attachment.WorldPosition = v361 + Vector3.new(0, v362, 0);

        if math_clamp_ret >= 1 then
            u358:Disconnect();

            for _, child in ipairs(Attachment:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    child.Enabled = false;

                    if child.LockedToPart then
                        child:Clear();
                    end;
                end;
            end;

            u354(true);
        end;
    end);
end;

function v2.VariantPulse(u363, u364, u365, p366) -- Line: 1523
    local Carry = u365:FindFirstChild("Carry");
    local u367 = {};
    local u368 = {};

    for _, child in ipairs(u365:GetChildren()) do
        if child:IsA("Attachment") then
            if child ~= Carry then
                table.insert(u367, child);
            end;
        else
            table.insert(u368, child);
        end;
    end;

    local Attribute = u365:GetAttribute("Lifetime");

    local function land() -- Line: 1536
        -- upvalues: u368 (copy), u363 (copy), u364 (copy), u365 (copy), Attribute (copy), u367 (copy)
        if #u368 > 0 then
            u363:VariantPulseAt(u364, u365, u368, Attribute);
        end;

        for _, v in ipairs(u367) do
            u363:VariantPulseAt(u364, v, v:GetChildren(), Attribute);
        end;
    end;

    local v369;

    if Carry then
        if typeof(p366) == "Instance" then
            v369 = p366:FindFirstChild("Torso") or (p366:FindFirstChild("HumanoidRootPart") or p366.PrimaryPart);
        else
            v369 = false;
        end;
    else
        v369 = Carry;
    end;

    if not v369 then
        land();

        return;
    end;

    u364.InFlight = (u364.InFlight or 0) + 1;
    u363:VariantCarry(u364, Carry, v369, function(p370) -- Line: 1547
        -- upvalues: u364 (copy), land (copy), u363 (copy)
        u364.InFlight = math.max(0, (u364.InFlight or 1) - 1);

        if p370 then
            land();
        end;

        u363:VariantPipsRefresh(u364);
    end);
end;

function v2.VariantTell(u371, p372, p373, u374, p375) -- Line: 1559
    -- upvalues: u1 (copy), Debris (copy), GameSpeed (copy), RunService (copy)
    if p373 == "DreadBond" then
        u371:VariantBondPulse(p372, u374);

        return;
    end;

    if p373 == "DreadSnap" then
        u371:VariantBondSnap(p372, u374);

        return;
    end;

    if p373 == "DreadAvengedSpend" then
        u371:VariantAvengedSpend(p372);

        return;
    end;

    local Variants = u371.Variants;
    local v376 = nil;

    if type(p373) == "string" and p373:sub(1, 5) == "Dread" then
        p373 = p373:sub(6);
        local v377 = p373 == "Pulse" and u374 and u374 or "Tell" .. p373;

        for _, v in ipairs(u1) do
            local v378 = u371[v] and p372 and u371[v][p372];

            if v378 and (type(v377) == "string" and v378.Kit:FindFirstChild(v377)) then
                Variants = u371[v];
                v376 = v378;
                break;
            end;
        end;

        if p373 == "Pulse" then
            if v376 and (v376.Body and v376.Body.Parent) then
                u371:VariantPulse(v376, v376.Kit[v377], p375);
            end;

            return;
        end;

        p372 = v376;
    elseif Variants then
        if p372 then
            p372 = Variants[p372];
        end;
    else
        p372 = Variants;
    end;

    if not (p372 and (not p372.Dead or Variants ~= u371.Variants)) then
        return;
    end;

    if p373 == "Grudge" then
        local TellGrudge = p372.Kit:FindFirstChild("TellGrudge");
        local Body = p372.Body;

        if TellGrudge and Body then
            u371:VariantBurst(TellGrudge, Body.Position);
        end;

        local v379;

        if u374 then
            v379 = u374:FindFirstChild("Torso") or (u374:FindFirstChild("HumanoidRootPart") or u374.PrimaryPart);
        else
            v379 = u374;
        end;

        if Body and v379 then
            u371:VariantGrudgeBolt(p372.Kit, Body.Position, u374, v379);
        end;
    else
        if p373 == "Drain" and Variants ~= u371.Variants then
            u371:VariantEat(p372, u374);

            return;
        end;

        if p373 == "Thorn" then
            local TellThorn = p372.Kit:FindFirstChild("TellThorn");
            local Body = p372.Body;

            if TellThorn and Body then
                if u374 then
                    u374 = u374:FindFirstChild("HumanoidRootPart") or u374.PrimaryPart;
                end;

                local Position = Body.Position;

                if u374 then
                    local Vector3_new_ret = Vector3.new(u374.Position.X - Position.X, 0, u374.Position.Z - Position.Z);

                    if Vector3_new_ret.Magnitude > 0.01 then
                        Position = Position + Vector3_new_ret.Unit * math.min(p372.Size.X, p372.Size.Z) * 0.5;
                    end;
                end;

                u371:VariantBurst(TellThorn, Position, u374 and u374.Position or nil);
            end;
        elseif p373 == "Drain" then
            local TellDrain = p372.Kit:FindFirstChild("TellDrain");
            local Body = p372.Body;

            if u374 then
                u374 = u374:FindFirstChild("Torso") or u374:FindFirstChild("HumanoidRootPart");
            end;

            if not (TellDrain and Body) then
                return;
            end;

            if not u374 then
                u371:VariantBurst(TellDrain, Body.Position);

                return;
            end;

            local Position = u374.Position;
            local Attachment = Instance.new("Attachment");
            Attachment.Parent = workspace.Terrain;
            Attachment.WorldPosition = Position;
            local v380 = u374.Position + Vector3.new(0, 0.3, 0);
            local Attachment2 = Instance.new("Attachment");
            Attachment2.Parent = workspace.Terrain;
            Attachment2.WorldPosition = v380;

            for _, child in ipairs(TellDrain:GetChildren()) do
                if child:GetAttribute("Travel") then
                    local v381 = child:Clone();

                    if v381:IsA("Trail") then
                        v381.Attachment0 = Attachment;
                        v381.Attachment1 = Attachment2;
                    end;

                    v381.Parent = Attachment;
                end;
            end;

            Debris:AddItem(Attachment2, GameSpeed.Time(1.58));
            Debris:AddItem(Attachment, GameSpeed.Time(1.58));
            local u382 = GameSpeed.Clock();
            local u383 = nil;
            u383 = RunService.Heartbeat:Connect(function() -- Line: 1647
                -- upvalues: GameSpeed (ref), u382 (copy), Attachment (copy), Body (copy), u383 (ref), u374 (copy), Attachment2 (copy), TellDrain (copy), u371 (copy), Debris (ref)
                local v384 = (GameSpeed.Clock() - u382) / 0.38;
                local math_clamp_ret = math.clamp(v384, 0, 1);

                if not (Attachment.Parent and Body.Parent) then
                    u383:Disconnect();

                    return;
                end;

                local Position2 = Body.Position;
                local v385 = (u374.Parent and u374.Position or Attachment.WorldPosition):Lerp(Position2, 1 - (1 - math_clamp_ret) * (1 - math_clamp_ret));
                local v386 = math.sin(math_clamp_ret * 3.141592653589793) * 0.8;
                Attachment.WorldPosition = v385 + Vector3.new(0, v386, 0);
                Attachment2.WorldPosition = Attachment.WorldPosition + Vector3.new(0, 0.3, 0);

                if math_clamp_ret >= 1 then
                    u383:Disconnect();

                    for _, child in ipairs(Attachment:GetChildren()) do
                        if child:IsA("ParticleEmitter") then
                            child.Enabled = false;
                        end;
                    end;

                    local Attachment3 = Instance.new("Attachment");

                    for _, child in ipairs(TellDrain:GetChildren()) do
                        if not child:GetAttribute("Travel") then
                            child:Clone().Parent = Attachment3;
                        end;
                    end;

                    Attachment3.Parent = workspace.Terrain;
                    Attachment3.WorldPosition = Position2;
                    u371:TriggerEmitters(Attachment3);
                    Debris:AddItem(Attachment3, GameSpeed.Time(1.5));
                end;
            end);
        end;
    end;
end;

return v2;