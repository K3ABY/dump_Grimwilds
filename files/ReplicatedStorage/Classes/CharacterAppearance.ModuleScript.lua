-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local RaceData = require(ReplicatedStorage.Data.RaceData);
local FaceData = require(ReplicatedStorage.Data.FaceData);
local LookData = require(ReplicatedStorage.Data.LookData);
local ClassData = require(ReplicatedStorage.Data.ClassData);
local SkinData = require(ReplicatedStorage.Data.SkinData);
local Storage = ReplicatedStorage:WaitForChild("Storage");
local u1 = { "Head", "LeftLowerArm", "RightLowerArm", "LeftHand", "RightHand", "Left Arm", "Right Arm" };
local u2 = { "UpperTorso", "LowerTorso", "LeftUpperArm", "RightUpperArm", "Torso" };
local u3 = { "LeftUpperLeg", "RightUpperLeg", "LeftLowerLeg", "RightLowerLeg", "Left Leg", "Right Leg" };
local u4 = { "LeftFoot", "RightFoot" };
local u5 = {
    Motes = {
        Texture = "rbxasset://textures/particles/sparkles_main.dds",
        Size = 0.18,
        Rate = 3,
        Lifetime = 3,
        Speed = 0.4,
        Spread = 180,
        Light = 1,
        Part = "Head",
        Offset = Vector3.new(0, 0.4, 0),
        Colour = Color3.fromRGB(214, 232, 255)
    },
    Spores = {
        Texture = "rbxasset://textures/particles/sparkles_main.dds",
        Size = 0.14,
        Rate = 4,
        Lifetime = 3.5,
        Speed = 0.6,
        Spread = 60,
        Light = 0.8,
        Part = "UpperTorso",
        Offset = Vector3.new(0, 0.8, 0),
        Accel = Vector3.new(0, 0.6, 0),
        Colour = Color3.fromRGB(200, 224, 112)
    },
    Embers = {
        Texture = "rbxasset://textures/particles/sparkles_main.dds",
        Size = 0.12,
        Rate = 4,
        Lifetime = 2.2,
        Speed = 1.2,
        Spread = 35,
        Light = 1,
        Part = "UpperTorso",
        Offset = Vector3.new(0, 0.2, 0),
        Accel = Vector3.new(0, 1.4, 0),
        Colour = Color3.fromRGB(255, 150, 60)
    },
    Smoke = {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        Size = 1.4,
        Rate = 3,
        Lifetime = 2.6,
        Speed = 0.5,
        Spread = 40,
        Light = 0,
        Part = "UpperTorso",
        Offset = Vector3.new(0, 1, 0),
        Accel = Vector3.new(0, 0.8, 0),
        Transparency = 0.8,
        Colour = Color3.fromRGB(70, 66, 84)
    },
    Mist = {
        Texture = "rbxasset://textures/particles/smoke_main.dds",
        Size = 2.2,
        Rate = 3,
        Lifetime = 3.5,
        Speed = 0.3,
        Spread = 180,
        Light = 0.2,
        Part = "LowerTorso",
        Offset = Vector3.new(0, -2.6, 0),
        ClassicOffset = Vector3.new(0, -2.8, 0),
        Transparency = 0.82,
        Colour = Color3.fromRGB(176, 196, 224)
    },
    Bats = {
        Template = "Bats"
    },
    Revenant = {
        Template = "Revenant"
    },
    Hellsworn = {
        Template = "Hellsworn"
    },
    Sparkles = {
        Texture = "rbxassetid://129195632153535",
        Flipbook = true,
        Size = 0.32,
        Rate = 3,
        Lifetime = 1.6,
        Speed = 0.35,
        Spread = 180,
        Light = 1,
        Part = "UpperTorso",
        Offset = Vector3.new(0, 0.3, 0),
        Accel = Vector3.new(0, 0.3, 0),
        Transparency = 0.05,
        Colour = Color3.fromRGB(226, 190, 255),
        ColourEnd = Color3.fromRGB(150, 240, 220)
    }
};
local u6 = {
    Demon = "DemonIris",
    Slit = "SlitIris",
    None = "BlankIris",
    Halo = "HaloIris",
    Fey = "FeyIris",
    Crow = "CrowIris",
    Rune = "RuneIris",
    Vesp = "VespIris",
    ["Fox Slit"] = "FoxSlitIris",
    ["Moon Pupil"] = "FoxMoonIris",
    ["Wisp Pupil"] = "FoxWispIris",
    Eclipse = "FallenEclipseIris",
    Lumen = "FallenLumenIris",
    ["Broken Halo"] = "FallenBrokenIris"
};
local u7 = {
    UpperTorso = "Torso",
    LowerTorso = "Torso"
};
local u8 = {
    Torso = { "Torso", "UpperTorso" },
    Head = { "GWHead", "Head" }
};
local u9 = { "Fire", "Smoke", "Sparkles", "ParticleEmitter" };
local u10 = {};
local u11 = {
    Marker = "GWAppearance",
    HeadScale = 1,
    HeadOffset = 0,
    Bodies = { "Male", "Female" },
    FemaleTorso = 48112070
};

local function clampIndex(p12, p13) -- Line: 45
    local v14 = p13 and #p13 or 0;

    if v14 == 0 then
        return 0;
    end;

    local v15 = tonumber(p12) or 1;
    local math_floor_ret = math.floor(v15);

    return math.clamp(math_floor_ret, 1, v14);
end;

local function validName(p16, p17, p18) -- Line: 52
    for _, v in p16 do
        if v.Name == p17 and (not p18 or table.find(p18, p17)) then
            return p17;
        end;
    end;

    return p18 and p18[1] or p16[1].Name;
end;

function u11.HairPresets() -- Line: 62
    -- upvalues: Storage (copy)
    local v19 = { "None" };
    local Hair = Storage:FindFirstChild("Hair");

    if Hair then
        local Children = Hair:GetChildren();
        table.sort(Children, function(p20, p21) -- Line: 67
            return (p20:GetAttribute("Order") or 99) < (p21:GetAttribute("Order") or 99);
        end);

        for _, v in Children do
            table.insert(v19, v.Name);
        end;
    end;

    return v19;
end;

function u11.Default(p22) -- Line: 77
    -- upvalues: RaceData (copy)
    return {
        Skin = 2,
        HairColour = 2,
        BrowColour = 0,
        EyeColour = 1,
        Tint = 1,
        Hair = "Charmer",
        HairId = 0,
        Eyes = "Default",
        Brows = "Default",
        Mouth = "Default",
        Lashes = false,
        Body = "Male",
        Accessory = 1,
        Extra = 1,
        Marking = 1,
        Pupil = 1,
        Race = p22 or RaceData.Default,
        ExtraHair = {}
    };
end;

u11.MaxHair = 4;

local function hairKey(p23) -- Line: 102
    return type(p23) == "number" and "Catalog:" .. p23 or tostring(p23);
end;

function u11.CleanExtraHair(p24, p25, p26) -- Line: 106
    -- upvalues: u11 (copy)
    local v27 = {};
    local v28 = {};

    if p25.Hair == "Catalog" then
        v28["Catalog:" .. p25.HairId] = true;
    elseif p25.Hair ~= "None" then
        v28[p25.Hair] = true;
    end;

    if type(p24) ~= "table" then
        return v27;
    end;

    for _, v in p24 do
        if #v27 >= u11.MaxHair - 1 then
            break;
        end;

        local v29 = nil;
        local v30 = tonumber(v);
        local v31;

        if v30 then
            v31 = math.floor(v30);

            if v31 > 0 then
                if v31 >= 1000000000000000 then
                    v31 = v29;
                end;
            else
                v31 = v29;
            end;
        elseif type(v) == "string" and v ~= "None" then
            if table.find(p26, v) then
                v31 = v;
            else
                v31 = v29;
            end;
        else
            v31 = v29;
        end;

        if v31 ~= nil and not v28[type(v31) == "number" and "Catalog:" .. v31 or tostring(v31)] then
            v28[type(v31) == "number" and "Catalog:" .. v31 or tostring(v31)] = true;
            table.insert(v27, v31);
        end;
    end;

    return v27;
end;

function u11.HairList(p32) -- Line: 135
    local v33 = {};

    if p32.Hair and p32.Hair ~= "None" then
        table.insert(v33, {
            Hair = p32.Hair,
            HairId = p32.HairId or 0
        });
    end;

    for _, v in p32.ExtraHair or {} do
        if type(v) == "number" then
            table.insert(v33, {
                Hair = "Catalog",
                HairId = v
            });
        else
            table.insert(v33, {
                HairId = 0,
                Hair = v
            });
        end;
    end;

    return v33;
end;

function u11.FilterExtraHair(p34, p35) -- Line: 150
    local v36 = {};

    for _, v in p34.ExtraHair or {} do
        if type(v) ~= "number" or p35(v) then
            table.insert(v36, v);
        end;
    end;

    p34.ExtraHair = v36;

    return p34;
end;

function u11.ExtraOptions(p37, p38) -- Line: 161
    if p38 and p37.Variants then
        for _, v in p37.Variants do
            if v.Name == p38 and v.ExtraOptions then
                return v.ExtraOptions, v.ExtraLabel or p37.ExtraLabel;
            end;
        end;
    end;

    return p37.ExtraOptions, p37.ExtraLabel;
end;

function u11.AccessoryOptions(p39, p40) -- Line: 172
    if p40 and p39.Variants then
        for _, v in p39.Variants do
            if v.Name == p40 and v.Accessories then
                return v.Accessories, v.AccessoryLabel or p39.AccessoryLabel;
            end;
        end;
    end;

    return p39.Accessories, p39.AccessoryLabel;
end;

function u11.ToggleOptions(p41) -- Line: 183
    return p41.Toggles, p41.ToggleLabel;
end;

function u11.TrimOptions(p42) -- Line: 187
    return p42.Trims, p42.TrimLabel;
end;

function u11.Trim(p43) -- Line: 191
    -- upvalues: RaceData (copy)
    local v44 = RaceData.Get(p43.Race);

    if v44 then
        v44 = v44.Trims;
    end;

    local v45;

    if v44 then
        v45 = v44[tonumber(p43.Trim) or 1] or v44[1] or nil;
    else
        v45 = nil;
    end;

    return v45;
end;

function u11.HasToggle(p46, p47) -- Line: 197
    local v48;

    if type(p46.Toggles) == "number" then
        local Toggles = p46.Toggles;
        local bit32_lshift_ret = bit32.lshift(1, p47 - 1);
        v48 = bit32.btest(Toggles, bit32_lshift_ret);
    else
        v48 = false;
    end;

    return v48;
end;

function u11.FlipToggle(p49, p50) -- Line: 201
    local v51 = tonumber(p49.Toggles) or 0;
    local bit32_lshift_ret = bit32.lshift(1, p50 - 1);

    return bit32.bxor(v51, bit32_lshift_ret);
end;

function u11.Normalise(p52, p53) -- Line: 205
    -- upvalues: RaceData (copy), u11 (copy), validName (copy), FaceData (copy)
    local v54 = type(p52) == "table" and p52 and p52 or {};
    local v55 = p53 or v54.Race;

    if not RaceData.Races[v55] then
        v55 = RaceData.Default;
    end;

    local v56 = RaceData.Races[v55];
    local v57 = u11.Default(v55);
    local Tint = v54.Tint;
    local Tints = v56.Tints;
    local v58 = Tints and #Tints or 0;
    local v59;

    if v58 == 0 then
        v59 = 0;
    else
        local v60 = tonumber(Tint) or 1;
        local math_floor_ret = math.floor(v60);
        v59 = math.clamp(math_floor_ret, 1, v58);
    end;

    v57.Tint = v59;

    if v56.Variants and #v56.Variants > 0 then
        local v61 = RaceData.Variant(v55, v54.Variant);
        local v62 = v61 and v61.Name;

        if not v62 then
            if v56.VariantsDev then
                v62 = nil;
            else
                v62 = v56.Variants[1].Name or nil;
            end;
        end;

        v57.Variant = v62;
    end;

    local v63 = RaceData.HairPalette(v55, v57.Variant);
    local HairColour = v54.HairColour;
    local v64 = v63 and (#v63 or 0) or 0;
    local v65;

    if v64 == 0 then
        v65 = 0;
    else
        local v66 = tonumber(HairColour) or 1;
        local math_floor_ret = math.floor(v66);
        v65 = math.clamp(math_floor_ret, 1, v64);
    end;

    v57.HairColour = v65;
    local v67 = tonumber(v54.BrowColour) or 0;
    local math_floor_ret = math.floor(v67);
    v57.BrowColour = (math_floor_ret < 1 or (math_floor_ret > #v63 or not math_floor_ret)) and 0 or math_floor_ret;
    local EyeColour = v54.EyeColour;
    local v68 = RaceData.EyePalette(v55, v57.Variant);
    local v69 = v68 and #v68 or 0;
    local v70;

    if v69 == 0 then
        v70 = 0;
    else
        local v71 = tonumber(EyeColour) or 1;
        local math_floor_ret2 = math.floor(v71);
        v70 = math.clamp(math_floor_ret2, 1, v69);
    end;

    v57.EyeColour = v70;
    local Skin = v54.Skin;
    local v72 = RaceData.SkinPalette(v55, v57.Variant);
    local v73 = v72 and #v72 or 0;
    local v74;

    if v73 == 0 then
        v74 = 0;
    else
        local v75 = tonumber(Skin) or 1;
        local math_floor_ret2 = math.floor(v75);
        v74 = math.clamp(math_floor_ret2, 1, v73);
    end;

    v57.Skin = v74;
    local Accessory = v54.Accessory;
    local v76 = u11.AccessoryOptions(v56, v57.Variant);
    local v77 = v76 and #v76 or 0;
    local v78;

    if v77 == 0 then
        v78 = 0;
    else
        local v79 = tonumber(Accessory) or 1;
        local math_floor_ret2 = math.floor(v79);
        v78 = math.clamp(math_floor_ret2, 1, v77);
    end;

    v57.Accessory = v78;
    local Extra = v54.Extra;
    local v80 = u11.ExtraOptions(v56, v57.Variant);
    local v81 = v80 and #v80 or 0;
    local v82;

    if v81 == 0 then
        v82 = 0;
    else
        local v83 = tonumber(Extra) or 1;
        local math_floor_ret2 = math.floor(v83);
        v82 = math.clamp(math_floor_ret2, 1, v81);
    end;

    v57.Extra = v82;
    local Marking = v54.Marking;
    local Markings = v56.Markings;
    local v84 = Markings and #Markings or 0;
    local v85;

    if v84 == 0 then
        v85 = 0;
    else
        local v86 = tonumber(Marking) or 1;
        local math_floor_ret2 = math.floor(v86);
        v85 = math.clamp(math_floor_ret2, 1, v84);
    end;

    v57.Marking = v85;

    if v56.Toggles and #v56.Toggles > 0 then
        local v87 = bit32.lshift(1, #v56.Toggles) - 1;
        local v88 = tonumber(v54.Toggles);

        if v88 then
            local math_clamp_ret = math.clamp(v88, 0, v87);
            local math_floor_ret2 = math.floor(math_clamp_ret);
            v87 = bit32.band(math_floor_ret2, v87) or v87;
        end;

        v57.Toggles = v87;
    end;

    if v56.Trims and #v56.Trims > 0 then
        local Trim = v54.Trim;
        local Trims = v56.Trims;
        local v89 = Trims and #Trims or 0;
        local v90;

        if v89 == 0 then
            v90 = 0;
        else
            local v91 = tonumber(Trim) or 1;
            local math_floor_ret2 = math.floor(v91);
            v90 = math.clamp(math_floor_ret2, 1, v89);
        end;

        v57.Trim = v90;
    end;

    local Pupil = v54.Pupil;
    local Pupils = v56.Pupils;
    local v92 = Pupils and #Pupils or 0;
    local v93;

    if v92 == 0 then
        v93 = 0;
    else
        local v94 = tonumber(Pupil) or 1;
        local math_floor_ret2 = math.floor(v94);
        v93 = math.clamp(math_floor_ret2, 1, v92);
    end;

    v57.Pupil = v93;
    v57.Eyes = validName(FaceData.Eyes, v54.Eyes, RaceData.FaceOptions(v55, v57.Variant, "Eyes"));
    v57.Brows = validName(FaceData.Brows, v54.Brows, RaceData.FaceOptions(v55, v57.Variant, "Brows"));
    v57.Mouth = validName(FaceData.Mouths, v54.Mouth, RaceData.FaceOptions(v55, v57.Variant, "Mouths"));
    v57.Lashes = v54.Lashes == true;
    v57.Body = v54.Body == "Female" and "Female" or "Male";
    local v95 = u11.HairPresets();

    if v54.Hair == "Catalog" and (tonumber(v54.HairId) and tonumber(v54.HairId) > 0) then
        v57.Hair = "Catalog";
        local v96 = tonumber(v54.HairId);
        v57.HairId = math.floor(v96);
    elseif type(v54.Hair) == "string" and table.find(v95, v54.Hair) then
        v57.Hair = v54.Hair;
    elseif v54.Hair == nil then
        v57.Hair = v95[2] or "None";
    else
        v57.Hair = "None";
    end;

    v57.ExtraHair = u11.CleanExtraHair(v54.ExtraHair, v57, v95);

    if v57.Hair == "None" and #v57.ExtraHair > 0 then
        local table_remove_ret = table.remove(v57.ExtraHair, 1);

        if type(table_remove_ret) == "number" then
            v57.Hair = "Catalog";
            v57.HairId = table_remove_ret;

            return v57;
        end;

        v57.Hair = table_remove_ret;
    end;

    return v57;
end;

function u11.Colours(p97) -- Line: 265
    -- upvalues: RaceData (copy)
    local v98 = RaceData.Get(p97.Race);
    local v99 = RaceData.HairPalette(p97.Race, p97.Variant);

    return {
        Skin = RaceData.SkinPalette(p97.Race, p97.Variant)[p97.Skin] or RaceData.SkinPalette(p97.Race, p97.Variant)[1],
        Hair = v99[p97.HairColour] or v99[1],
        Brows = v99[p97.BrowColour or 0] or (v99[p97.HairColour] or v99[1]),
        Eyes = v98.Variants and (RaceData.Variant(p97.Race, p97.Variant) or v98.Variants[1]).Eye or (RaceData.EyePalette(p97.Race, p97.Variant)[p97.EyeColour] or v98.Eyes[1]),
        Tint = v98.Variants and (RaceData.Variant(p97.Race, p97.Variant) or v98.Variants[1]).Tint or (v98.Tints and v98.Tints[p97.Tint] or nil)
    };
end;

function u11.Strip(p100, p101) -- Line: 277
    for _, child in p100:GetChildren() do
        local v102 = child:IsA("Shirt") or (child:IsA("Pants") or child:IsA("ShirtGraphic"));

        if child:IsA("Accessory") or v102 and not p101 or (child:IsA("BodyColors") or (child:IsA("CharacterMesh") or child:GetAttribute("GWAppearance"))) then
            child:Destroy();
        end;
    end;

    for _, descendant in p100:GetDescendants() do
        if descendant:GetAttribute("GWAppearance") then
            descendant:Destroy();
        elseif descendant:IsA("Decal") and (descendant.Name == "face" and (descendant.Parent and descendant.Parent.Name == "Head")) then
            descendant:Destroy();
        end;
    end;
end;

local function setSkinMaterial(p103, p104) -- Line: 293
    local Head = p103:FindFirstChild("Head");

    if not (Head and Head:IsA("BasePart")) then
        return;
    end;

    if Head:GetAttribute("BaseMaterial") == nil then
        Head:SetAttribute("BaseMaterial", Head.Material.Name);
    end;

    Head.Material = Enum.Material[p104.SkinMaterial or Head:GetAttribute("BaseMaterial")] or Enum.Material.Plastic;
end;

local function setColour(p105, p106, p107) -- Line: 302
    for _, v in p106 do
        local v108 = p105:FindFirstChild(v);

        if v108 and v108:IsA("BasePart") then
            v108.Color = p107;

            if v108:IsA("MeshPart") then
                v108.TextureID = "";
            end;
        end;
    end;
end;

local function findAttachment(p109, p110) -- Line: 314
    for _, child in p109:GetChildren() do
        if child:IsA("BasePart") then
            local v111 = child:FindFirstChild(p110);

            if v111 and v111:IsA("Attachment") then
                return v111;
            end;
        end;
    end;

    return nil;
end;

local function attach(p112, p113) -- Line: 326
    -- upvalues: findAttachment (copy)
    local Handle = p113:FindFirstChild("Handle");

    if not Handle then
        return false;
    end;

    local v114 = nil;

    for _, child in Handle:GetChildren() do
        if child:IsA("Attachment") and findAttachment(p112, child.Name) then
            v114 = child;
            break;
        end;
    end;

    local v115;

    if v114 then
        v115 = findAttachment(p112, v114.Name);
    else
        v115 = v114;
    end;

    if not v115 then
        v115 = p112:FindFirstChild("Head") and p112.Head:FindFirstChild("HatAttachment");

        if not v115 then
            return false;
        end;
    end;

    for _, descendant in p113:GetDescendants() do
        if descendant:IsA("BasePart") then
            descendant.CanCollide = false;
            descendant.CanQuery = false;
            descendant.CanTouch = false;
            descendant.Massless = true;
            descendant.Anchored = false;
        end;
    end;

    for _, child in Handle:GetChildren() do
        if child:IsA("Weld") or child:IsA("WeldConstraint") then
            child:Destroy();
        end;
    end;

    local Weld = Instance.new("Weld");
    Weld.Name = "AccessoryWeld";
    Weld.Part0 = v115.Parent;
    Weld.Part1 = Handle;
    Weld.C0 = v115.CFrame;
    Weld.C1 = v114 and v114.CFrame or CFrame.new();
    Weld.Parent = Handle;
    p113.Parent = p112;

    return true;
end;

local function colourBy(p116, p117) -- Line: 366
    local Skin = p117.Skin;

    if Skin then
        for _, descendant in p116:GetDescendants() do
            if descendant:IsA("BasePart") then
                local v118 = {};
                local v119 = nil;
                local v120 = nil;

                for _, child in descendant:GetChildren() do
                    local v121 = child:IsA("SurfaceAppearance") and child:GetAttribute("SkinColour");

                    if typeof(v121) == "Color3" then
                        table.insert(v118, child);
                        local v122 = math.abs(v121.R - Skin.R) + math.abs(v121.G - Skin.G) + math.abs(v121.B - Skin.B);

                        if not v119 or v122 < v119 then
                            v120 = child;
                            v119 = v122;
                        end;
                    end;
                end;

                for _, v in v118 do
                    if v ~= v120 then
                        v:Destroy();
                    end;
                end;
            end;
        end;
    end;

    for _, descendant in p116:GetDescendants() do
        if descendant:IsA("BasePart") then
            local Attribute = descendant:GetAttribute("ColourBy");

            if Attribute then
                Attribute = p117[Attribute];
            end;

            if Attribute then
                local v123 = descendant:GetAttribute("Shade") or 0;
                local Attribute2 = descendant:GetAttribute("ShadeTo");

                if v123 < 0 then
                    Attribute = Attribute:Lerp(Color3.new(0, 0, 0), -v123);
                elseif v123 > 0 then
                    Attribute = Attribute:Lerp(typeof(Attribute2) == "Color3" and Attribute2 and Attribute2 or Color3.new(1, 1, 1), v123);
                end;

                descendant.Color = Attribute;
            end;

            local Attribute2 = descendant:GetAttribute("TextureBy");

            if Attribute2 then
                Attribute2 = p117[Attribute2];
            end;

            if Attribute2 and descendant:IsA("MeshPart") then
                local v124 = descendant;
                local v125 = 1;
                local v126 = nil;
                local v127 = nil;

                while v124:GetAttribute("TexColour" .. v125) do
                    local Attribute3 = v124:GetAttribute("TexColour" .. v125);
                    local v128 = math.abs(Attribute3.R - Attribute2.R) + math.abs(Attribute3.G - Attribute2.G) + math.abs(Attribute3.B - Attribute2.B);

                    if v126 and v128 >= v126 then
                        v128 = v126;
                    else
                        v127 = v124:GetAttribute("TexId" .. v125);
                    end;

                    v125 = v125 + 1;
                    v126 = v128;
                end;

                if v127 then
                    v124.TextureID = v127;
                end;
            end;
        end;
    end;
end;

function u11.GetHairSource(p129) -- Line: 428
    -- upvalues: Storage (copy)
    if p129.Hair == "Catalog" then
        local LoadedHair = Storage:FindFirstChild("LoadedHair");

        if LoadedHair then
            LoadedHair = LoadedHair:FindFirstChild("Hair_" .. tostring(p129.HairId));
        end;

        return LoadedHair;
    end;

    local Hair = Storage:FindFirstChild("Hair");

    if Hair then
        Hair = Hair:FindFirstChild(p129.Hair);
    end;

    return Hair;
end;

function u11.StyleHair(p130, p131) -- Line: 437
    -- upvalues: Storage (copy)
    for _, descendant in p130:GetDescendants() do
        if descendant:IsA("SurfaceAppearance") or descendant:IsA("WrapLayer") then
            descendant:Destroy();
        end;
    end;

    local HairSurface = Storage:FindFirstChild("HairSurface");

    for _, descendant in p130:GetDescendants() do
        if descendant:IsA("SpecialMesh") then
            descendant.TextureId = "rbxassetid://2599831937";
            descendant.VertexColor = Vector3.new(p131.R, p131.G, p131.B);
        elseif descendant:IsA("MeshPart") then
            descendant.TextureID = "";

            if HairSurface then
                local v132 = HairSurface:Clone();
                v132.Name = "GWHairSurface";
                v132.Color = p131;
                v132.Parent = descendant;
            end;
        end;

        if descendant:IsA("BasePart") then
            descendant.Color = p131;
            descendant.Material = Enum.Material.SmoothPlastic;
        end;
    end;
end;

local function addHair(p133, p134, p135) -- Line: 464
    -- upvalues: u11 (copy), attach (copy)
    for i, v in u11.HairList(p134) do
        local HairSource = u11.GetHairSource(v);

        if HairSource then
            local v136 = HairSource:Clone();
            v136:SetAttribute("GWAppearance", true);
            v136.Name = i == 1 and "GWHair" or "GWHair" .. i;
            u11.StyleHair(v136, p135.Hair);
            attach(p133, v136);
        end;
    end;
end;

local function hairPieces(p137) -- Line: 477
    local v138 = {};

    for _, child in p137:GetChildren() do
        if child.Name:sub(1, 6) == "GWHair" and child:GetAttribute("GWAppearance") then
            table.insert(v138, child);
        end;
    end;

    return v138;
end;

local function addDecal(p139, p140, p141, p142, p143) -- Line: 487
    -- upvalues: FaceData (copy)
    if not p141 or p141 == 0 then
        return;
    end;

    local Decal = Instance.new("Decal");
    Decal.Name = "GWFace_" .. p140;
    Decal.Face = Enum.NormalId.Front;
    Decal.Texture = "rbxassetid://" .. tostring(p141);
    Decal.Color3 = p142 or Color3.new(1, 1, 1);
    Decal.Transparency = p143 or 0;
    Decal.ZIndex = table.find(FaceData.LayerOrder, p140) or 1;
    Decal:SetAttribute("GWAppearance", true);
    Decal.Parent = p139;
end;

local function makeHead(p144, p145) -- Line: 500
    -- upvalues: u11 (copy)
    local Head = p144:FindFirstChild("Head");

    if not Head then
        return nil;
    end;

    local v146 = Head:FindFirstChildOfClass("SpecialMesh");
    local v147 = Head:IsA("MeshPart") and not Head:FindFirstChildOfClass("FaceControls");

    if v147 or Head:IsA("Part") and (v146 and v146.MeshType == Enum.MeshType.Head) then
        Head.Color = p145.Skin;
        Head.Transparency = 0;

        return Head;
    end;

    Head.Transparency = 1;

    for _, child in Head:GetChildren() do
        if child:IsA("Decal") and not child:GetAttribute("GWAppearance") then
            child.Transparency = 1;
        end;
    end;

    local Part = Instance.new("Part");
    Part.Name = "GWHead";
    Part:SetAttribute("GWAppearance", true);
    Part.Size = Vector3.new(2, 1, 1) * u11.HeadScale;
    Part.Color = p145.Skin;
    Part.Material = Enum.Material.SmoothPlastic;
    Part.TopSurface = Enum.SurfaceType.Smooth;
    Part.BottomSurface = Enum.SurfaceType.Smooth;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.Massless = true;
    Part.CastShadow = true;
    Part.CFrame = Head.CFrame * CFrame.new(0, u11.HeadOffset, 0);
    local SpecialMesh = Instance.new("SpecialMesh");
    SpecialMesh.MeshType = Enum.MeshType.Head;
    SpecialMesh.Scale = Vector3.new(1.25, 1.25, 1.25);
    SpecialMesh.Parent = Part;
    local Weld = Instance.new("Weld");
    Weld.Part0 = Head;
    Weld.Part1 = Part;
    Weld.C0 = CFrame.new(0, u11.HeadOffset, 0);
    Weld.Parent = Part;
    Part.Parent = p144;

    return Part;
end;

local Vector2_new_ret = Vector2.new(0.124, 0.106);
local Vector2_new_ret2 = Vector2.new(0.202, 0.0805);
local u148 = { "Highlights", "Lines", "Lashes" };

local function eyeStrip(p149, p150, p151, p152, p153) -- Line: 553
    local v154 = p149.Size / 2;
    local v155 = p149:IsA("MeshPart") and p149.Name ~= "GWHead";
    local v156;

    if v155 then
        local math_max_ret = math.max(v154.X * v154.X - p150 * p150, 0);
        v156 = -math.sqrt(math_max_ret) or -v154.Z;
    else
        v156 = -v154.Z;
    end;

    local v157 = v155 and (Vector3.new(p150, 0, v156).Unit or Vector3.new(0, 0, -1)) or Vector3.new(0, 0, -1);
    local v158 = Vector3.new(p150, p151, v156) + v157 * -0.0035;
    local CFrame_lookAt_ret = CFrame.lookAt(v158, v158 + v157);
    local math_max_ret = math.max(-v157.Z, 0.2);
    local Part = Instance.new("Part");
    Part.Name = "GWEyeStrip";
    Part.Size = Vector3.new(p152 / math_max_ret * 1.04, p153, 0.01);
    Part.Transparency = 1;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Massless = true;
    Part.CFrame = p149.CFrame * CFrame_lookAt_ret;
    local Weld = Instance.new("Weld");
    Weld.Part0 = p149;
    Weld.Part1 = Part;
    Weld.C0 = CFrame_lookAt_ret;
    Weld.Parent = Part;
    Part:SetAttribute("GWAppearance", true);
    Part.Parent = p149;

    return Part, CFrame_lookAt_ret;
end;

local function eyeWindow(p159, u160, u161) -- Line: 581
    local u162 = p159.Size / 2;

    local function uv(p163, p164) -- Line: 583
        -- upvalues: u161 (copy), u160 (copy), u162 (copy)
        local v165 = u161 * Vector3.new((0.5 - p163) * u160.Size.X, (0.5 - p164) * u160.Size.Y, -u160.Size.Z / 2);

        return (u162.X - v165.X) / (2 * u162.X), (u162.Y - v165.Y) / (2 * u162.Y);
    end;

    local v166 = u161 * Vector3.new(0.5 * u160.Size.X, 0.5 * u160.Size.Y, -u160.Size.Z / 2);
    local v167 = (u162.X - v166.X) / (2 * u162.X);
    local v168 = (u162.Y - v166.Y) / (2 * u162.Y);
    local v169 = u161 * Vector3.new(-0.5 * u160.Size.X, 0.5 * u160.Size.Y, -u160.Size.Z / 2);
    local v170 = (u162.X - v169.X) / (2 * u162.X);
    local _ = (u162.Y - v169.Y) / (2 * u162.Y);
    local v171 = u161 * Vector3.new(0.5 * u160.Size.X, -0.5 * u160.Size.Y, -u160.Size.Z / 2);
    local _ = (u162.X - v171.X) / (2 * u162.X);
    local v172 = (u162.Y - v171.Y) / (2 * u162.Y);

    return UDim2.fromScale(1 / (v170 - v167), 1 / (v172 - v168)), UDim2.fromScale(-v167 / (v170 - v167), -v168 / (v172 - v168));
end;

local function eyeLayer(p173, p174, p175, p176, p177, p178, p179, p180) -- Line: 593
    local SurfaceGui = Instance.new("SurfaceGui");
    SurfaceGui.Name = p174;
    SurfaceGui.Face = Enum.NormalId.Front;
    SurfaceGui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud;
    SurfaceGui.PixelsPerStud = 600;
    SurfaceGui.LightInfluence = p176 and 0 or 1;
    SurfaceGui.Brightness = p176 or 1;
    SurfaceGui.ZOffset = p175;
    SurfaceGui.ClipsDescendants = true;

    for _, v in p177 do
        local ImageLabel = Instance.new("ImageLabel");
        ImageLabel.Name = v.Name;
        ImageLabel.BackgroundTransparency = 1;
        ImageLabel.Size = p178;
        ImageLabel.Position = p179;
        ImageLabel.Image = v.Texture;
        ImageLabel.ImageColor3 = p180 or v.Color3;
        ImageLabel.ImageTransparency = v.Transparency;
        ImageLabel.ZIndex = v.ZIndex;
        ImageLabel.Parent = SurfaceGui;
    end;

    SurfaceGui.Parent = p173;
end;

local function glowEyes(p181, p182) -- Line: 618
    -- upvalues: u148 (copy), Vector2_new_ret (copy), Vector2_new_ret2 (copy), eyeStrip (copy), eyeWindow (copy), eyeLayer (copy)
    if not p182.EyeGlow then
        return;
    end;

    local GWFace_Iris = p181:FindFirstChild("GWFace_Iris");

    if not GWFace_Iris then
        return;
    end;

    local v183 = type(p182.EyeGlow) == "number" and (p182.EyeGlow or 3) or 3;

    local function glowOf(p184) -- Line: 623
        local v185, v186, v187 = p184:ToHSV();

        return Color3.fromHSV(v185, math.min(1, v186 * 1.6), v187);
    end;

    local v188, v189, v190 = GWFace_Iris.Color3:ToHSV();
    local Color3_fromHSV_ret = Color3.fromHSV(v188, math.min(1, v189 * 1.6), v190);
    local Attribute = p181:GetAttribute("EyePairA");
    local Attribute2 = p181:GetAttribute("EyePairB");
    local v191 = {};

    if typeof(Attribute) == "Color3" and typeof(Attribute2) == "Color3" then
        local v192, v193, v194 = Attribute:ToHSV();
        v191[-1] = Color3.fromHSV(v192, math.min(1, v193 * 1.6), v194);
        local v195, v196, v197 = Attribute2:ToHSV();
        v191[1] = Color3.fromHSV(v195, math.min(1, v196 * 1.6), v197);
    end;

    local v198 = {};

    for _, v in u148 do
        local v199 = p181:FindFirstChild("GWFace_" .. v);

        if v199 then
            table.insert(v198, v199);
        end;
    end;

    local v200 = p181.Size / 2;
    local v201 = v200.X / 0.6;
    local v202 = v200.Y / 0.6;
    local v203 = Vector2_new_ret.X / 3 * v201;

    for _, v in { -1, 1 } do
        local v204 = v;

        for i = 1, 3 do
            local v205, v206 = eyeStrip(p181, v204 * (Vector2_new_ret2.X - Vector2_new_ret.X / 2 + (i - 0.5) * Vector2_new_ret.X / 3) * v201, Vector2_new_ret2.Y * v202, v203, Vector2_new_ret.Y * v202);
            local v207, v208 = eyeWindow(p181, v205, v206);
            eyeLayer(v205, "GWEyeGlow", 0, v183, { GWFace_Iris }, v207, v208, v191[v204] or Color3_fromHSV_ret);
            eyeLayer(v205, "GWEyeOver", 0.001, nil, v198, v207, v208);
            local _ = i;
        end;
    end;
end;

local u209 = { { 1, 1, 0.986, 0.971, 0.943, 0.912, 0.866, 0.816, 0.746, 0.662, 0.557, 0.405, 0.087 }, { 0.983, 0.983, 0.969, 0.955, 0.925, 0.895, 0.847, 0.794, 0.724, 0.636, 0.523, 0.357, 0 }, { 0.967, 0.967, 0.952, 0.938, 0.908, 0.876, 0.828, 0.773, 0.703, 0.61, 0.49, 0.308, 0 }, { 0.923, 0.922, 0.908, 0.891, 0.861, 0.825, 0.777, 0.715, 0.641, 0.542, 0.402, 0.115, 0 }, { 0.867, 0.866, 0.851, 0.832, 0.801, 0.761, 0.712, 0.642, 0.555, 0.435, 0.246, 0, 0 }, { 0.759, 0.756, 0.741, 0.717, 0.684, 0.636, 0.571, 0.486, 0.364, 0.118, 0, 0, 0 }, { 0.499, 0.498, 0.474, 0.436, 0.378, 0.278, 0.05, 0, 0, 0, 0, 0, 0 } };

local function headDepth(p210, p211) -- Line: 678
    -- upvalues: u209 (copy)
    local v212 = math.abs(p210) / 0.05;
    local math_clamp_ret = math.clamp(v212, 0, #u209[1] - 1);
    local v213 = (math.abs(p211) - 0.3) / 0.05;
    local math_clamp_ret2 = math.clamp(v213, 0, #u209 - 1);
    local math_floor_ret = math.floor(math_clamp_ret);
    local math_floor_ret2 = math.floor(math_clamp_ret2);
    local math_min_ret = math.min(math_floor_ret + 1, #u209[1] - 1);
    local math_min_ret2 = math.min(math_floor_ret2 + 1, #u209 - 1);
    local v214 = math_clamp_ret - math_floor_ret;
    local v215 = u209[math_floor_ret2 + 1];
    local v216 = u209[math_min_ret2 + 1];
    local v217 = v215[math_floor_ret + 1] + (v215[math_min_ret + 1] - v215[math_floor_ret + 1]) * v214;

    return v217 + (v216[math_floor_ret + 1] + (v216[math_min_ret + 1] - v216[math_floor_ret + 1]) * v214 - v217) * (math_clamp_ret2 - math_floor_ret2);
end;

local function headSurface(p218, p219, p220) -- Line: 690
    -- upvalues: headDepth (copy)
    local v221 = p218.Size / 2;
    local v222 = -headDepth(p219 / v221.X * 0.6, p220 / v221.Y * 0.6) * v221.Z;

    return Vector3.new(p219, p220, v222);
end;

local function curvedHead(p223) -- Line: 695
    local v224 = p223:IsA("MeshPart") and p223.Name ~= "GWHead";

    return v224;
end;

local function markFrame(p225, p226, p227) -- Line: 699
    -- upvalues: headDepth (copy)
    local v228 = p225.Size / 2;
    local v229 = -headDepth(p226 / v228.X * 0.6, p227 / v228.Y * 0.6) * v228.Z;
    local Vector3_new_ret = Vector3.new(p226, p227, v229);
    local v230 = p226 + 0.01;
    local v231 = p225.Size / 2;
    local v232 = -headDepth(v230 / v231.X * 0.6, p227 / v231.Y * 0.6) * v231.Z;
    local Vector3_new_ret2 = Vector3.new(v230, p227, v232);
    local v233 = p226 - 0.01;
    local v234 = p225.Size / 2;
    local v235 = -headDepth(v233 / v234.X * 0.6, p227 / v234.Y * 0.6) * v234.Z;
    local v236 = Vector3_new_ret2 - Vector3.new(v233, p227, v235);
    local v237 = p227 + 0.01;
    local v238 = p225.Size / 2;
    local v239 = -headDepth(p226 / v238.X * 0.6, v237 / v238.Y * 0.6) * v238.Z;
    local Vector3_new_ret3 = Vector3.new(p226, v237, v239);
    local v240 = p227 - 0.01;
    local v241 = p225.Size / 2;
    local v242 = -headDepth(p226 / v241.X * 0.6, v240 / v241.Y * 0.6) * v241.Z;
    local Unit = (Vector3_new_ret3 - Vector3.new(p226, v240, v242)):Cross(v236).Unit;

    if Unit.Z > 0 then
        Unit = -Unit;
    end;

    local v243 = Vector3_new_ret + Unit * -0.0014000000000000002;

    return CFrame.lookAt(v243, v243 + Unit);
end;

local function markTile(p244, p245, p246, p247, p248) -- Line: 712
    -- upvalues: eyeStrip (copy), markFrame (copy)
    local v249 = p244:IsA("MeshPart") and p244.Name ~= "GWHead";

    if not v249 then
        return eyeStrip(p244, p245, p246, p247, p248);
    end;

    local v250 = markFrame(p244, p245, p246);
    local math_abs_ret = math.abs(v250.RightVector.X);
    local math_max_ret = math.max(math_abs_ret, 0.2);
    local math_abs_ret2 = math.abs(v250.UpVector.Y);
    local math_max_ret2 = math.max(math_abs_ret2, 0.2);
    local Part = Instance.new("Part");
    Part.Name = "GWMarkStrip";
    Part.Size = Vector3.new(p247 / math_max_ret * 1.006, p248 / math_max_ret2 * 1.006, 0.004);
    Part.Transparency = 1;
    Part.CanCollide = false;
    Part.CanQuery = false;
    Part.CanTouch = false;
    Part.CastShadow = false;
    Part.Massless = true;
    Part.CFrame = p244.CFrame * v250;
    local Weld = Instance.new("Weld");
    Weld.Part0 = p244;
    Weld.Part1 = Part;
    Weld.C0 = v250;
    Weld.Parent = Part;
    Part:SetAttribute("GWAppearance", true);
    Part.Parent = p244;

    return Part, v250;
end;

local function gradientAt(p251, p252) -- Line: 739
    local v253 = math.clamp(p252, 0, 1) * (#p251 - 1);
    local math_floor_ret = math.floor(v253);
    local math_min_ret = math.min(math_floor_ret, #p251 - 2);

    return p251[math_min_ret + 1]:Lerp(p251[math_min_ret + 2], v253 - math_min_ret);
end;

local function glowMarkings(p254, p255, p256, p257) -- Line: 745
    -- upvalues: FaceData (copy), RaceData (copy), markFrame (copy), markTile (copy), eyeWindow (copy), gradientAt (copy), eyeLayer (copy)
    local v258 = p255.Markings[p256.Marking];
    local u259 = v258 and FaceData.MarkingGlow and FaceData.MarkingGlow[v258];

    if not u259 then
        return;
    end;

    local v260 = p254.Size / 2;
    local v261 = v260.X / 0.6;
    local v262 = v260.Y / 0.6;
    local v263 = type(p255.MarkingGlow) == "number" and (p255.MarkingGlow or 2.2) or 2.2;
    local Color3_new_ret = Color3.new(1, 1, 1);

    if u259.Core and (p257 and p257.Eyes) then
        local v264, v265, v266 = p257.Eyes:ToHSV();
        Color3_new_ret = Color3.fromHSV(v264, math.min(1, v265 * 1.6), v266);
    end;

    local v267 = p255.Variants and RaceData.Variant(RaceData.Resolve(p256.Race), p256.Variant);
    local v268;

    if type(v267) == "table" then
        v268 = v267.MarkGradient;
    else
        v268 = false;
    end;

    local function decalsFor(p269) -- Line: 759
        -- upvalues: u259 (copy)
        local v270 = {
            {
                Name = "MarkGlow",
                Transparency = 0,
                ZIndex = 1,
                Texture = "rbxassetid://" .. tostring(u259.Image),
                Color3 = p269
            }
        };

        if u259.Core then
            local v271 = {
                Name = "MarkCore",
                Transparency = 0,
                ZIndex = 2,
                Texture = "rbxassetid://" .. tostring(u259.Core),
                Color3 = p269:Lerp(Color3.new(1, 1, 1), 0.55)
            };
            table.insert(v270, v271);
        end;

        return v270;
    end;

    local v272 = decalsFor(Color3_new_ret);

    for _, v in u259.Windows do
        local v273 = v[1] * v261;
        local v274 = v[2] * v261;
        local v275 = v[3] * v262;
        local v276 = v[4] * v262;
        local v277 = 0;
        local v278 = p254:IsA("MeshPart") and p254.Name ~= "GWHead";

        if v278 then
            for _, v2 in { v273, v274 } do
                local v279 = v2;

                for _, v3 in { v275, (v275 + v276) / 2, v276 } do
                    local X = markFrame(p254, v279, v3).UpVector.X;
                    local math_abs_ret = math.abs(X);
                    v277 = math.max(v277, math_abs_ret);
                end;
            end;
        end;

        local math_ceil_ret = math.ceil((v274 - v273) / (0.05 * v261));
        local math_max_ret = math.max(1, math_ceil_ret);
        local math_ceil_ret2 = math.ceil((v276 - v275) / (0.035 * v262));
        local math_ceil_ret3 = math.ceil((v276 - v275) * v277 / 0.0012);
        local math_max_ret2 = math.max(1, math_ceil_ret2, math_ceil_ret3);
        local v280 = (v274 - v273) / math_max_ret;
        local v281 = (v276 - v275) / math_max_ret2;

        for i = 1, math_max_ret do
            local v282 = i;

            for i2 = 1, math_max_ret2 do
                local v283 = v273 + (v282 - 0.5) * v280;
                local v284, v285 = markTile(p254, v283, v275 + (i2 - 0.5) * v281, v280, v281);
                v284.Name = "GWMarkStrip";
                local v286, v287 = eyeWindow(p254, v284, v285);
                local v288;

                if v268 and #v268 >= 2 then
                    v288 = decalsFor(gradientAt(v268, (v283 / v260.X + 1) / 2));
                else
                    v288 = v272;
                end;

                eyeLayer(v284, "GWMarkGlow", 0, v263, v288, v286, v287);
                local _ = i2;
            end;
        end;
    end;
end;

local function addFace(p289, p290, p291) -- Line: 794
    -- upvalues: makeHead (copy), RaceData (copy), FaceData (copy), u6 (copy), addDecal (copy), glowEyes (copy), glowMarkings (copy)
    local v292 = makeHead(p289, p291);

    if not v292 then
        return;
    end;

    local v293 = RaceData.Get(p290.Race);

    if v293.HideHead then
        v292.Transparency = 1;

        return;
    end;

    if v293.NoFace then
        return;
    end;

    local v294, v295 = FaceData.Find(FaceData.Eyes, p290.Eyes);
    local Iris = v294.Iris;
    local v296 = v293.Pupils and v293.Pupils[p290.Pupil] or v293.Pupil;

    if v296 then
        v296 = FaceData[u6[v296] or ""];
    end;

    if v296 and v296[v295] then
        Iris = v296[v295];
    end;

    local v297;

    if v293.TintSclera then
        v297 = p291.Tint or nil;
    else
        v297 = nil;
    end;

    addDecal(v292, "Sclera", v294.Sclera, v297);
    addDecal(v292, "Iris", Iris, p291.Eyes);

    if not v293.NoEyeGlint then
        addDecal(v292, "Highlights", v294.Highlights);
    end;

    addDecal(v292, "Lines", v294.Lines);

    if p290.Lashes then
        addDecal(v292, "Lashes", v294.Lashes);
    end;

    local v298 = FaceData.Find(FaceData.Brows, p290.Brows);

    if v298.Light then
        addDecal(v292, "Brows", v298.Light, (p291.Brows or p291.Hair):Lerp(Color3.new(0, 0, 0), 0.38));
    else
        addDecal(v292, "Brows", v298.Image);
    end;

    addDecal(v292, "Mouth", FaceData.Find(FaceData.Mouths, p290.Mouth).Image);
    local v299 = v293.Markings[p290.Marking];

    if v299 and FaceData.Markings[v299] then
        local v300;

        if v293.MarkingTint then
            v300 = p291.Tint or nil;
        else
            v300 = nil;
        end;

        addDecal(v292, "Marking", FaceData.Markings[v299], v300);
    end;

    local v301 = v293.Variants and RaceData.Variant(RaceData.Resolve(p290.Race), p290.Variant);

    for _, v in v301 and v301.AlwaysMarkings or (v293.AlwaysMarkings or {}) do
        local v302;

        if v == "Scales" then
            v302 = p291.Tint or nil;
        else
            v302 = nil;
        end;

        addDecal(v292, "AlwaysMarking", FaceData.Markings[v], v302);
    end;

    local v303;

    if type(v301) == "table" then
        v303 = v301.EyePair;
    else
        v303 = false;
    end;

    local v304;

    if v303 then
        v304 = v303[1] or nil;
    else
        v304 = nil;
    end;

    v292:SetAttribute("EyePairA", v304);
    v292:SetAttribute("EyePairB", v303 and v303[2] or nil);
    glowEyes(v292, v293);
    glowMarkings(v292, v293, p290, p291);
end;

local function stringUp(p305, p306) -- Line: 844
    for _, descendant in p306:GetDescendants() do
        local v307 = descendant:IsA("Beam") and descendant:GetAttribute("Limb");

        if v307 then
            v307 = p305:FindFirstChild(v307);
        end;

        if v307 and v307:IsA("BasePart") then
            local Attachment = Instance.new("Attachment");
            Attachment.Name = "GWString";
            Attachment.Position = descendant:GetAttribute("LimbOffset") or Vector3.new(0, -0.95, 0);
            Attachment:SetAttribute("GWAppearance", true);
            Attachment.Parent = v307;
            descendant.Attachment0 = Attachment;
        end;
    end;
end;

local function tintParts(p308, p309, p310, p311, p312) -- Line: 862
    local v313 = tonumber(p310.Tint) or 1;
    local v314 = p309.TintNames and p309.TintNames[v313];

    if not (p309.TintParts and (v314 and (not p309.TintDefault or v313 ~= 1))) then
        return;
    end;

    local v315 = p311:FindFirstChild(p312 or "TailColours");

    if v315 then
        v315 = v315:FindFirstChild(v314);
    end;

    local v316 = p309.Tints and p309.Tints[v313];

    if not (v315 and v316) then
        return;
    end;

    local v317 = v316:Lerp(Color3.new(1, 1, 1), 0.5);

    for _, descendant in p308:GetDescendants() do
        if descendant:IsA("SurfaceAppearance") and descendant.Name == "FurGlow" then
            local Parent = descendant.Parent;
            descendant:Destroy();
            local v318 = v315:Clone();
            v318.Name = "FurGlow";
            v318.Parent = Parent;
        elseif descendant:IsA("PointLight") and descendant.Name == "TipLight" then
            descendant.Color = v316;
        elseif descendant:IsA("ParticleEmitter") and descendant.Name == "Glow" then
            descendant.Color = ColorSequence.new(v316);
        elseif descendant:IsA("ParticleEmitter") and descendant.Name == "Fleck" then
            descendant.Color = ColorSequence.new(v317);
        end;
    end;
end;

local function trimParts(p319, p320) -- Line: 888
    if not p320 then
        return;
    end;

    for _, descendant in p319:GetDescendants() do
        if descendant:IsA("SurfaceAppearance") and descendant.Name == "Gilded" then
            if descendant.Parent:IsA("BasePart") then
                descendant.Parent.Color = p320.Base;
            end;

            descendant.EmissiveTint = p320.Glow;
        else
            local Attribute = descendant:GetAttribute("TrimGlow");

            if Attribute then
                Attribute = p320.Glow:Lerp(Color3.new(1, 1, 1), Attribute);
            end;

            if Attribute and descendant:IsA("Light") then
                descendant.Color = Attribute;
            elseif Attribute and descendant:IsA("ParticleEmitter") then
                descendant.Color = ColorSequence.new(Attribute);
            end;
        end;
    end;
end;

local function addRaceParts(p321, p322, p323) -- Line: 908
    -- upvalues: RaceData (copy), u11 (copy), Storage (copy), colourBy (copy), trimParts (copy), tintParts (copy), attach (copy), hairPieces (copy), stringUp (copy), CollectionService (copy)
    local v324 = RaceData.Get(p322.Race);
    local v325 = u11.Trim(p322);
    local v326;

    if v325 then
        v326 = v325.Glow or nil;
    else
        v326 = nil;
    end;

    p321:SetAttribute("TrimGlow", v326);
    local v327;

    if v325 then
        v327 = v325.Base or nil;
    else
        v327 = nil;
    end;

    p321:SetAttribute("TrimBase", v327);
    local RaceParts = Storage:FindFirstChild("RaceParts");

    if RaceParts then
        RaceParts = RaceParts:FindFirstChild(p322.Race);
    end;

    if not RaceParts then
        return;
    end;

    local v328 = {};
    local v329 = (u11.AccessoryOptions(v324, p322.Variant) or {})[p322.Accessory];

    if v329 and v329 ~= "None" then
        table.insert(v328, v329);
    end;

    local v330 = u11.ExtraOptions(v324, p322.Variant);

    if v330 then
        v330 = v330[p322.Extra];
    end;

    if v330 and v330 ~= "None" then
        table.insert(v328, v330);
    end;

    for i, v in v324.Toggles or {} do
        if u11.HasToggle(p322, i) then
            table.insert(v328, v);
        end;
    end;

    local v331 = v324.Variants and RaceData.Variant(RaceData.Resolve(p322.Race), p322.Variant);

    for _, v in v331 and v331.Extras or (v324.Extras or {}) do
        table.insert(v328, v);
    end;

    for _, v in v328 do
        local v332 = p322.Variant and RaceParts:FindFirstChild(v .. " (" .. p322.Variant .. ")") or RaceParts:FindFirstChild(v);
        local v333 = {};
        local v334;

        if v332 and v332:IsA("Folder") then
            v334 = v;

            for _, child in v332:GetChildren() do
                if child:IsA("Accessory") then
                    table.insert(v333, child);
                end;
            end;
        elseif v332 then
            table.insert(v333, v332);
            v334 = v;
        else
            v334 = v;
        end;

        for _, v2 in v333 do
            local v335 = v2:Clone();
            v335:SetAttribute("GWAppearance", true);
            colourBy(v335, p323);
            trimParts(v335, v325);

            if v324.TintParts and v334 == v324.TintParts then
                tintParts(v335, v324, p322, RaceParts);
            elseif v324.TintLooks and v324.TintLooks[v334] then
                tintParts(v335, v324, p322, RaceParts, v324.TintLooks[v334]);
            end;

            attach(p321, v335);

            if v335:GetAttribute("HidesHair") then
                for _, v3 in hairPieces(p321) do
                    v3:Destroy();
                end;
            end;

            stringUp(p321, v335);

            for _, descendant in v335:GetDescendants() do
                if descendant:IsA("Attachment") and (descendant:GetAttribute("Chain") or (descendant:GetAttribute("Wave") or (descendant:GetAttribute("Dangle") or (descendant:GetAttribute("Spring") or (descendant:GetAttribute("Lich") or (descendant:GetAttribute("LichTail") or descendant:GetAttribute("LichWing"))))))) then
                    CollectionService:AddTag(descendant, "GWRaceAura");
                end;
            end;
        end;
    end;
end;

function u11.SetRaceHatHidden(p336, p337) -- Line: 973
    for _, child in p336:GetChildren() do
        if child:GetAttribute("GWAppearance") and child:GetAttribute("RaceHat") then
            for _, descendant in child:GetDescendants() do
                if descendant:IsA("BasePart") then
                    if descendant:GetAttribute("BaseTransparency") == nil then
                        descendant:SetAttribute("BaseTransparency", descendant.Transparency);
                    end;

                    descendant.Transparency = p337 and 1 or descendant:GetAttribute("BaseTransparency");
                end;
            end;
        end;
    end;
end;

local function currentTime() -- Line: 988
    return workspace:GetAttribute("TimeOfDay") or "Night";
end;

local function applyPhase(p338, p339) -- Line: 992
    local v340 = p338:GetAttribute("Phase") or "Both";
    local v341 = v340 == "Both" and true or v340 == p339;

    for _, descendant in p338:GetDescendants() do
        if descendant:IsA("ParticleEmitter") or descendant:IsA("Light") then
            descendant.Enabled = v341;
        end;
    end;
end;

function u11.SetTimeOfDay(p342) -- Line: 1002
    -- upvalues: CollectionService (copy), applyPhase (copy)
    for _, v in CollectionService:GetTagged("GWRaceAura") do
        applyPhase(v, p342);
    end;
end;

local function partFor(p343, p344) -- Line: 1008
    -- upvalues: u8 (copy)
    for _, v in u8[p344] or { p344 } do
        local v345 = p343:FindFirstChild(v);

        if v345 and v345:IsA("BasePart") then
            return v345;
        end;
    end;

    return nil;
end;

local function tintEffect(p346, p347) -- Line: 1018
    for _, descendant in p346:GetDescendants() do
        if descendant:IsA("ParticleEmitter") then
            local Attribute = descendant:GetAttribute("ColourBy");

            if Attribute then
                if p347 then
                    Attribute = p347[Attribute];
                else
                    Attribute = p347;
                end;
            end;

            if Attribute then
                descendant.Color = ColorSequence.new(Attribute);
            end;
        end;
    end;
end;

local function addTemplateEffect(p348, p349, p350) -- Line: 1030
    -- upvalues: Storage (copy), partFor (copy), tintEffect (copy), applyPhase (copy), CollectionService (copy)
    local RaceEffects = Storage:FindFirstChild("RaceEffects");

    if RaceEffects then
        RaceEffects = RaceEffects:FindFirstChild(p349);
    end;

    if not RaceEffects then
        return;
    end;

    local v351 = workspace:GetAttribute("TimeOfDay") or "Night";

    for _, child in RaceEffects:GetChildren() do
        local v352 = partFor(p348, child:GetAttribute("Part") or "Torso");

        if v352 then
            local v353 = child:Clone();
            v353:SetAttribute("GWAppearance", true);
            tintEffect(v353, p350);
            applyPhase(v353, v351);
            v353.Parent = v352;
            CollectionService:AddTag(v353, "GWRaceAura");
        end;
    end;
end;

local function addEffect(p354, p355, p356) -- Line: 1048
    -- upvalues: RaceData (copy), u5 (copy), addTemplateEffect (copy), u7 (copy)
    local v357 = RaceData.Get(p355.Race);
    local Effect = v357.Effect;
    local v358 = v357.Variants and RaceData.Variant(RaceData.Resolve(p355.Race), p355.Variant);

    if v358 and v358.Effect ~= nil then
        Effect = v358.Effect or nil;
    end;

    local v359 = Effect and (u5[Effect] or {
        Template = Effect
    }) or Effect;

    if not v359 then
        return;
    end;

    if v359.Template then
        addTemplateEffect(p354, v359.Template, p356);

        return;
    end;

    local v360 = p354:FindFirstChild(v359.Part);
    local Offset = v359.Offset;

    if not v360 and u7[v359.Part] then
        v360 = p354:FindFirstChild(u7[v359.Part]);
        Offset = v359.ClassicOffset or Offset;
    end;

    if not v360 then
        return;
    end;

    local Attachment = Instance.new("Attachment");
    Attachment.Name = "GWRaceEffect";
    Attachment.Position = Offset;
    Attachment:SetAttribute("GWAppearance", true);
    Attachment.Parent = v360;
    local ParticleEmitter = Instance.new("ParticleEmitter");
    ParticleEmitter.Texture = v359.Texture;
    ParticleEmitter.Color = ColorSequence.new(v359.Colour, v359.ColourEnd or v359.Colour);

    if v359.Flipbook then
        ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4;
        ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.OneShot;
    end;

    ParticleEmitter.Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, v359.Size * 0.6), NumberSequenceKeypoint.new(0.5, v359.Size), NumberSequenceKeypoint.new(1, v359.Size * 0.3) });
    local v361 = v359.Transparency or 0.1;
    ParticleEmitter.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.2, v361),
        NumberSequenceKeypoint.new(0.75, v361),
        NumberSequenceKeypoint.new(1, 1)
    });
    ParticleEmitter.Rate = v359.Rate;
    ParticleEmitter.Lifetime = NumberRange.new(v359.Lifetime * 0.7, v359.Lifetime);
    ParticleEmitter.Speed = NumberRange.new(v359.Speed * 0.5, v359.Speed);
    ParticleEmitter.SpreadAngle = Vector2.new(v359.Spread, v359.Spread);
    ParticleEmitter.Acceleration = v359.Accel or Vector3.new(0, 0, 0);
    ParticleEmitter.LightEmission = v359.Light;
    ParticleEmitter.LightInfluence = 1 - v359.Light;
    ParticleEmitter.RotSpeed = NumberRange.new(-30, 30);
    ParticleEmitter.Rotation = NumberRange.new(-180, 180);
    ParticleEmitter.Parent = Attachment;
end;

local function addClothing(p362, p363) -- Line: 1096
    local Shirt = Instance.new("Shirt");
    Shirt.Name = "GWShirt";
    Shirt.ShirtTemplate = "rbxassetid://" .. tostring(p363.Shirt);
    Shirt:SetAttribute("GWAppearance", true);
    Shirt.Parent = p362;
    local Pants = Instance.new("Pants");
    Pants.Name = "GWPants";
    Pants.PantsTemplate = "rbxassetid://" .. tostring(p363.Pants);
    Pants:SetAttribute("GWAppearance", true);
    Pants.Parent = p362;
end;

local function addSkinParts(p364, p365) -- Line: 1109
    -- upvalues: ReplicatedStorage (copy), attach (copy)
    for _, child in p364:GetChildren() do
        if child:GetAttribute("GWSkinPart") then
            child:Destroy();
        end;
    end;

    local v366;

    if type(p365) == "string" then
        v366 = ReplicatedStorage:FindFirstChild("Storage");
    else
        v366 = false;
    end;

    if v366 then
        v366 = v366:FindFirstChild("SkinParts");
    end;

    if v366 then
        v366 = v366:FindFirstChild(p365);
    end;

    if not v366 then
        return;
    end;

    local v367 = v366:Clone();
    v367:SetAttribute("GWSkinPart", true);

    if not attach(p364, v367) then
        v367:Destroy();
    end;
end;

function u11.ClothingFor(p368, p369, p370) -- Line: 1127
    -- upvalues: RaceData (copy), SkinData (copy), ClassData (copy)
    local Clothing = RaceData.Clothing;
    local v371 = SkinData.Clothing(p370, p368);

    if v371 then
        return {
            Shirt = v371.Shirt,
            Pants = v371.Pants,
            Collar = v371.Collar,
            Tunic = Clothing.Tunic,
            Trousers = Clothing.Trousers,
            Boots = Clothing.Boots
        };
    end;

    local v372;

    if type(p369) == "string" then
        v372 = RaceData.Get(p369);
    else
        v372 = false;
    end;

    local v373;

    if type(v372) == "table" then
        v373 = v372.Clothing;
    else
        v373 = false;
    end;

    if type(v373) == "table" and (v373.Shirt and v373.Pants) then
        return {
            Shirt = v373.Shirt,
            Pants = v373.Pants,
            Tunic = Clothing.Tunic,
            Trousers = Clothing.Trousers,
            Boots = Clothing.Boots
        };
    end;

    local v374;

    if type(p368) == "string" then
        v374 = ClassData[p368];
    else
        v374 = false;
    end;

    local v375 = RaceData.ClassClothing or {};
    local v376;

    if type(v374) == "table" then
        v376 = v375[p368] or v374.Parent and v375[v374.Parent];
    else
        v376 = false;
    end;

    return v376 and {
        Shirt = v376.Shirt,
        Pants = v376.Pants,
        Tunic = Clothing.Tunic,
        Trousers = Clothing.Trousers,
        Boots = Clothing.Boots
    } or Clothing;
end;

function u11.Dress(p377, p378, p379) -- Line: 1145
    -- upvalues: u11 (copy), addSkinParts (copy)
    if not p377 then
        return;
    end;

    local v380 = u11.ClothingFor(p378, p377:GetAttribute("Race"), p379);
    local GWShirt = p377:FindFirstChild("GWShirt");
    local GWPants = p377:FindFirstChild("GWPants");

    if GWShirt and GWShirt:IsA("Shirt") then
        GWShirt.ShirtTemplate = "rbxassetid://" .. tostring(v380.Shirt);
    end;

    if GWPants and GWPants:IsA("Pants") then
        GWPants.PantsTemplate = "rbxassetid://" .. tostring(v380.Pants);
    end;

    addSkinParts(p377, v380.Collar);
end;

function u11.StandHeight(p381) -- Line: 1159
    local v382 = p381:FindFirstChildOfClass("Humanoid");
    local HumanoidRootPart = p381:FindFirstChild("HumanoidRootPart");

    if not (v382 and HumanoidRootPart) then
        return 3;
    end;

    if v382.RigType ~= Enum.HumanoidRigType.R6 then
        return v382.HipHeight + HumanoidRootPart.Size.Y / 2;
    end;

    local v383 = p381:FindFirstChild("Left Leg");

    return (v383 and v383.Size.Y or 2) + HumanoidRootPart.Size.Y / 2;
end;

function u11.Scale(p384, p385) -- Line: 1170
    -- upvalues: RaceData (copy)
    local v386 = p384:FindFirstChildOfClass("Humanoid");

    if not v386 or v386.RigType ~= Enum.HumanoidRigType.R15 then
        return false;
    end;

    local v387 = RaceData.Get(p385.Race).Scale or {};
    local v388 = false;

    for i, v in {
        BodyHeightScale = "Height",
        BodyWidthScale = "Width",
        BodyDepthScale = "Depth"
    } do
        local v389 = v386:FindFirstChild(i);

        if v389 and v389:IsA("NumberValue") then
            local v390 = v387[v] or 1;

            if math.abs(v389.Value - v390) > 0.001 then
                v389.Value = v390;
                v388 = true;
            end;
        end;
    end;

    return v388;
end;

u11.SizeRange = {
    Min = 0.9,
    Max = 1.1
};

function u11.RaceSize(p391, p392) -- Line: 1194
    -- upvalues: RaceData (copy), u11 (copy)
    local v393 = RaceData.Get(p391);

    if not v393 then
        return 1;
    end;

    local v394 = v393.Size or 1;
    local v395 = p392 and v393.Variants and RaceData.Variant(RaceData.Resolve(p391), p392);

    if v395 and v395.Size then
        v394 = v395.Size;
    end;

    return math.clamp(v394, u11.SizeRange.Min, u11.SizeRange.Max);
end;

function u11.SetSize(p396, p397) -- Line: 1205
    -- upvalues: u11 (copy)
    if p396:IsA("Model") then
        local v398 = p396:GetScale() - p397;

        if math.abs(v398) >= 0.001 then
            local HumanoidRootPart = p396:FindFirstChild("HumanoidRootPart");
            local v399;

            if HumanoidRootPart then
                v399 = HumanoidRootPart.Position.Y - u11.StandHeight(p396);
            else
                v399 = HumanoidRootPart;
            end;

            if not pcall(p396.ScaleTo, p396, p397) then
                return;
            end;

            if HumanoidRootPart then
                local v400 = v399 + u11.StandHeight(p396) - HumanoidRootPart.Position.Y;
                p396:PivotTo(p396:GetPivot() + Vector3.new(0, v400, 0));
            end;
        end;
    end;
end;

local function addBody(p401, p402) -- Line: 1216
    -- upvalues: u11 (copy)
    local v403 = p401:FindFirstChildOfClass("Humanoid");

    if p402.Body ~= "Female" or (not v403 or v403.RigType ~= Enum.HumanoidRigType.R6) then
        return;
    end;

    local CharacterMesh = Instance.new("CharacterMesh");
    CharacterMesh.Name = "GWTorso";
    CharacterMesh.BodyPart = Enum.BodyPart.Torso;
    CharacterMesh.MeshId = u11.FemaleTorso;
    CharacterMesh:SetAttribute("GWAppearance", true);
    CharacterMesh.Parent = p401;
end;

function u11.Apply(p404, p405, p406) -- Line: 1227
    -- upvalues: u11 (copy), RunService (copy), CollectionService (copy), RaceData (copy), setColour (copy), u2 (copy), u3 (copy), u4 (copy), u1 (copy), setSkinMaterial (copy), addClothing (copy), addSkinParts (copy), addBody (copy), addFace (copy), addHair (copy), addRaceParts (copy), addEffect (copy)
    local v407 = p406 or {};
    local v408 = u11.Normalise(p405);
    local v409 = u11.Colours(v408);
    u11.SetSize(p404, 1);
    u11.Strip(p404, v407.KeepClothing);

    if u11.Scale(p404, v408) then
        RunService.Heartbeat:Wait();
        RunService.Heartbeat:Wait();
    end;

    local v410 = u11.ClothingFor(v407.Class, v408.Race, v407.Skin);

    if type(v408.Race) == "string" then
        p404:SetAttribute("Race", v408.Race);
    end;

    CollectionService:AddTag(p404, "GWRaced");
    local v411 = RaceData.Get(v408.Race);
    local v412;

    if v411.Pupils then
        v412 = v411.Pupils[v408.Pupil] or nil;
    else
        v412 = nil;
    end;

    p404:SetAttribute("RacePupil", v412);
    p404:SetAttribute("LookVariant", v408.Variant);
    local KeepClothing = v407.KeepClothing;

    if not KeepClothing then
        if v410.Shirt == nil then
            KeepClothing = false;
        else
            KeepClothing = v410.Pants ~= nil;
        end;
    end;

    local v413 = KeepClothing and v409.Skin or v410.Tunic;
    local v414 = KeepClothing and v409.Skin or v410.Trousers;
    local v415 = KeepClothing and v409.Skin or v410.Boots;
    local v416 = p404:FindFirstChildOfClass("Humanoid");
    local BodyColors = Instance.new("BodyColors");
    BodyColors.HeadColor3 = v409.Skin;
    BodyColors.LeftArmColor3 = v409.Skin;
    BodyColors.RightArmColor3 = v409.Skin;
    BodyColors.TorsoColor3 = v413;
    BodyColors.LeftLegColor3 = v414;
    BodyColors.RightLegColor3 = v414;
    BodyColors:SetAttribute("GWAppearance", true);
    BodyColors.Parent = p404;
    setColour(p404, u2, v413);
    setColour(p404, u3, v414);
    setColour(p404, u4, v415);
    setColour(p404, u1, v409.Skin);
    setSkinMaterial(p404, RaceData.Get(v408.Race));

    if KeepClothing and not v407.KeepClothing then
        addClothing(p404, v410);
        addSkinParts(p404, v410.Collar);
    end;

    addBody(p404, v408);
    addFace(p404, v408, v409);
    addHair(p404, v408, v409);
    addRaceParts(p404, v408, v409);
    addEffect(p404, v408, v409);
    u11.SetSize(p404, u11.RaceSize(v408.Race, v408.Variant));

    if v416 then
        v416.DisplayDistanceType = v416.DisplayDistanceType;
    end;

    return v408;
end;

local function pick(p417, p418) -- Line: 1280
    if p418 and #p418 ~= 0 then
        return p418[p417:NextInteger(1, #p418)];
    end;

    return nil;
end;

local function rollHair(p419, p420, p421, p422) -- Line: 1287
    -- upvalues: u10 (copy)
    if not p422 and p419:NextNumber() < (p421.BaldChance or 0) then
        return "None";
    end;

    local v423 = p422 and p421.FemaleHair or p421.Hair;
    local v424 = u10[p420] or {};
    u10[p420] = v424;
    local v425;

    if v423 and #v423 ~= 0 then
        v425 = v423[p419:NextInteger(1, #v423)];
    else
        v425 = nil;
    end;

    local v426 = v425 or "None";

    for i = 1, 4 do
        if not table.find(v424, v426) then
            break;
        end;

        local v427;

        if v423 and #v423 ~= 0 then
            v427 = v423[p419:NextInteger(1, #v423)];
        else
            v427 = nil;
        end;

        local _ = i;
        v426 = v427 or "None";
    end;

    table.insert(v424, v426);

    while #v424 > (p421.RecentHair or 4) do
        table.remove(v424, 1);
    end;

    return v426;
end;

function u11.RollLook(p428, p429) -- Line: 1308
    -- upvalues: LookData (copy), RaceData (copy), rollHair (copy), u11 (copy)
    local v430 = LookData[p428];

    if not v430 then
        return nil;
    end;

    local v431 = p429 or Random.new();
    local v432 = RaceData.Get(v430.Race);
    local v433;

    if v430.FemaleHair == nil then
        v433 = false;
    else
        v433 = v431:NextNumber() < (v430.FemaleChance or 0);
    end;

    local v434 = rollHair(v431, p428, v430, v433);
    local v435 = table.find(v430.FemaleHair or {}, v434) ~= nil;
    local Normalise = u11.Normalise;
    local v436 = {
        Race = v430.Race
    };
    local Skin = v430.Skin;
    local v437;

    if Skin and #Skin ~= 0 then
        v437 = Skin[v431:NextInteger(1, #Skin)];
    else
        v437 = nil;
    end;

    v436.Skin = v437 or v431:NextInteger(1, #v432.Skin);
    local HairColour = v430.HairColour;
    local v438;

    if HairColour and #HairColour ~= 0 then
        v438 = HairColour[v431:NextInteger(1, #HairColour)];
    else
        v438 = nil;
    end;

    v436.HairColour = v438 or v431:NextInteger(1, #v432.Hair);
    local EyeColour = v430.EyeColour;
    local v439;

    if EyeColour and #EyeColour ~= 0 then
        v439 = EyeColour[v431:NextInteger(1, #EyeColour)];
    else
        v439 = nil;
    end;

    v436.EyeColour = v439 or v431:NextInteger(1, #v432.Eyes);
    v436.Hair = v434;
    local Eyes = v430.Eyes;
    local v440;

    if Eyes and #Eyes ~= 0 then
        v440 = Eyes[v431:NextInteger(1, #Eyes)];
    else
        v440 = nil;
    end;

    v436.Eyes = v440;
    local v441 = v435 and v430.FemaleBrows or v430.Brows;
    local v442;

    if v441 and #v441 ~= 0 then
        v442 = v441[v431:NextInteger(1, #v441)];
    else
        v442 = nil;
    end;

    v436.Brows = v442;
    local Mouths = v430.Mouths;
    local v443;

    if Mouths and #Mouths ~= 0 then
        v443 = Mouths[v431:NextInteger(1, #Mouths)];
    else
        v443 = nil;
    end;

    v436.Mouth = v443;
    v436.Lashes = v435;
    local table_find = table.find;
    local Markings = v432.Markings;
    local Markings2 = v430.Markings;
    local v444;

    if Markings2 and #Markings2 ~= 0 then
        v444 = Markings2[v431:NextInteger(1, #Markings2)];
    else
        v444 = nil;
    end;

    v436.Marking = table_find(Markings, v444 or "") or 1;

    return Normalise(v436, v430.Race);
end;

function u11.ApplyLook(p445, p446, p447, p448) -- Line: 1332
    -- upvalues: LookData (copy), u11 (copy), hairPieces (copy), u9 (copy)
    local v449 = LookData[p446];

    if not v449 then
        return nil;
    end;

    local v450 = p448 or u11.RollLook(p446, p447);
    local v451 = u11.Apply(p445, v450, {
        KeepClothing = true
    });

    for _, v in v449.StripHairEffects and hairPieces(p445) or {} do
        for _, descendant in v:GetDescendants() do
            local v452 = descendant;

            for _, v2 in u9 do
                if v452:IsA(v2) then
                    v452:Destroy();
                    break;
                end;
            end;
        end;
    end;

    return v451;
end;

function u11.BaseDescription(p453) -- Line: 1352
    -- upvalues: u11 (copy), RaceData (copy)
    local v454 = u11.Normalise(p453);
    local v455 = u11.Colours(v454);
    local v456 = RaceData.Get(v454.Race).Scale or {};
    local HumanoidDescription = Instance.new("HumanoidDescription");
    HumanoidDescription.HeadColor = v455.Skin;
    HumanoidDescription.LeftArmColor = v455.Skin;
    HumanoidDescription.RightArmColor = v455.Skin;
    HumanoidDescription.TorsoColor = RaceData.Clothing.Tunic;
    HumanoidDescription.LeftLegColor = RaceData.Clothing.Trousers;
    HumanoidDescription.RightLegColor = RaceData.Clothing.Trousers;
    HumanoidDescription.HeightScale = v456.Height or 1;
    HumanoidDescription.WidthScale = v456.Width or 1;
    HumanoidDescription.DepthScale = v456.Depth or 1;
    HumanoidDescription.HeadScale = 1;
    HumanoidDescription.BodyTypeScale = 0;
    HumanoidDescription.ProportionScale = 0;
    HumanoidDescription.Face = 0;
    HumanoidDescription.Shirt = 0;
    HumanoidDescription.Pants = 0;
    HumanoidDescription.GraphicTShirt = 0;

    return HumanoidDescription;
end;

function u11.SetMarkingGlow(p457, p458) -- Line: 1377
    local v459 = math.clamp(p458 or 0, 0, 1) * 4.2 + 0.8;

    for _, descendant in p457:GetDescendants() do
        if descendant:IsA("SurfaceGui") and descendant.Name == "GWMarkGlow" then
            descendant.Brightness = v459;
        end;
    end;
end;

function u11.GlowEyes(p460, p461) -- Line: 1386
    -- upvalues: glowEyes (copy)
    for _, child in p460:GetChildren() do
        if child.Name == "GWEyeStrip" then
            child:Destroy();
        end;
    end;

    glowEyes(p460, {
        EyeGlow = p461 or true
    });
end;

return u11;