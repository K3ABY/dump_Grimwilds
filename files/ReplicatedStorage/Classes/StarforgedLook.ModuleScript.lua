-- Decompiled with Potassium's decompiler.

local Players = game:GetService("Players");
local RunService = game:GetService("RunService");
local CollectionService = game:GetService("CollectionService");
local ContentProvider = game:GetService("ContentProvider");
local AssetService = game:GetService("AssetService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local RaceData = require(ReplicatedStorage.Data.RaceData);
local u1 = {
    Enum.NormalId.Front,
    Enum.NormalId.Back,
    Enum.NormalId.Left,
    Enum.NormalId.Right,
    Enum.NormalId.Top
};
local u2 = {
    Enum.NormalId.Front,
    Enum.NormalId.Back,
    Enum.NormalId.Left,
    Enum.NormalId.Right,
    Enum.NormalId.Top,
    Enum.NormalId.Bottom
};
local CFrame_Angles_ret = CFrame.Angles(0, 3.141592653589793, 0);
local u3 = {
    StarClouds = Vector2.new(0.05, 0.025),
    StarSkin = Vector2.new(0.05, 0.025),
    StarDots = Vector2.new(0.13, 0.06)
};

local function rgb(p4, p5, p6) -- Line: 32
    return Color3.fromRGB(p4, p5, p6);
end;

local u7 = {
    Black = {
        Clouds = "rbxassetid://119876586101313",
        Skin = "rbxassetid://129534963131873",
        Base = Color3.fromRGB(14, 14, 22),
        Stars = Color3.fromRGB(235, 240, 255),
        Outline = Color3.fromRGB(215, 228, 255),
        Glow = Color3.fromRGB(205, 216, 255)
    },
    Blue = {
        Clouds = "rbxassetid://90986456169968",
        Skin = "rbxassetid://71852872765562",
        Base = Color3.fromRGB(8, 12, 34),
        Stars = Color3.fromRGB(215, 228, 255),
        Outline = Color3.fromRGB(150, 192, 255),
        Glow = Color3.fromRGB(120, 170, 255)
    },
    Purple = {
        Clouds = "rbxassetid://123930376717687",
        Skin = "rbxassetid://110775576359623",
        Base = Color3.fromRGB(34, 10, 12),
        Stars = Color3.fromRGB(255, 222, 228),
        Outline = Color3.fromRGB(255, 173, 186),
        Glow = Color3.fromRGB(255, 148, 163)
    },
    Violet = {
        Clouds = "rbxassetid://91094747600666",
        Skin = "rbxassetid://101222843429804",
        Base = Color3.fromRGB(29, 16, 30),
        Stars = Color3.fromRGB(245, 228, 255),
        Outline = Color3.fromRGB(234, 184, 240),
        Glow = Color3.fromRGB(228, 163, 236)
    }
};
local u8 = {};
local u9 = { "Left Arm", "Right Arm" };
local u10 = {};
local u11 = { "Black", "Blue", "Purple", "Violet" };
local u12 = {
    ["Starlight Orbs"] = "Orbs",
    ["Twin Stars"] = "Stars"
};

for i, v in {
    Orbs = { 124039619811102, 90533374427810, 137378788449996, 127910330887036, 80519553577176, 85881989701193, 74616681807876, 92906137337812, 111665345762778, 117341038965605, 124047709602877, 73300801862978, 72387453829769, 115656199541050, 133388012547985, 125727599299069, 139038670469018, 71124203679409, 104505568242688, 75602403614830, 105316166460976, 111426398475318, 112200381309901, 74052708065578, 76415991022387, 87068415328430, 138874581603734, 84516653145455, 94237558107441, 132137554402119, 94517233760386, 105820836501224, 101179101909253, 70737333615766, 97432031286068, 114385184620659 },
    Stars = { 80261943314876, 105929596207701, 93874967412328, 131031129139647, 77166463620527, 122797551158638, 107225010938300, 112247586886283, 81057208324695, 100613122572152, 122050827536231, 133502258629602, 77894191076416, 113364593338460, 108583943096600, 101340395897118, 72952735770583, 138538233751864, 92462611162774, 133277262631598, 112770202735515, 104030703971682, 113130522139953, 85103250727276, 96913961806307, 74187426464085, 106096565094591, 107874726087498, 88232473919780, 88608648036432, 113861628467830, 122222150258385, 112429339888523, 81687584051352, 139733691855411, 137887630025616 }
} do
    u8[i] = {};
    local v13 = i;

    for i2, v2 in v do
        u8[v13][i2] = "rbxassetid://" .. v2;
    end;
end;

local u14 = {};
local u15 = {};
local u16 = false;
local u17 = false;
local u18 = 0;
local u19 = -1;
local u20 = false;

local function marked(p21) -- Line: 66
    p21:SetAttribute("GWStarLook", true);

    return p21;
end;

local function lowGraphics() -- Line: 71
    -- upvalues: Players (copy)
    local LocalPlayer = Players.LocalPlayer;

    if not LocalPlayer then
        return false;
    end;

    local Attribute = LocalPlayer:GetAttribute("LowGraphics");

    if Attribute ~= nil then
        return Attribute == true;
    end;

    local Attribute2 = LocalPlayer:GetAttribute("SettingGraphics");

    if Attribute2 == "Low" then
        return true;
    end;

    if Attribute2 == "Full" then
        return false;
    end;

    local success, result = pcall(function() -- Line: 86
        return UserSettings():GetService("UserGameSettings").SavedQualityLevel.Value;
    end);

    if success then
        if result >= 1 then
            success = result <= 3;
        else
            success = false;
        end;
    end;

    return success;
end;

local function skins() -- Line: 92
    -- upvalues: RaceData (copy)
    local Starforged = RaceData.Races.Starforged;

    if Starforged then
        Starforged = Starforged.Skin;
    end;

    return Starforged;
end;

function u10.ColourOf(p22) -- Line: 97
    -- upvalues: u7 (copy), RaceData (copy), u11 (copy)
    if not p22 then
        return nil;
    end;

    local Attribute = p22:GetAttribute("StarColour");

    if u7[Attribute or ""] then
        return Attribute;
    end;

    if p22:GetAttribute("Race") ~= "Starforged" then
        return nil;
    end;

    local Starforged = RaceData.Races.Starforged;

    if Starforged then
        Starforged = Starforged.Skin;
    end;

    local v23 = p22:FindFirstChildOfClass("BodyColors");

    if not (Starforged and v23) then
        return "Black";
    end;

    local HeadColor3 = v23.HeadColor3;
    local v24 = (1 / 0);
    local v25 = 1;

    for i, v in Starforged do
        local v26 = (HeadColor3.R - v.R) ^ 2 + (HeadColor3.G - v.G) ^ 2 + (HeadColor3.B - v.B) ^ 2;

        if v26 < v24 then
            v25 = i;
            v24 = v26;
        end;
    end;

    return u11[v25] or "Black";
end;

local function eyeStyle(p27) -- Line: 124
    -- upvalues: u8 (copy), u12 (copy)
    local Attribute = p27:GetAttribute("StarEyes");

    return not u8[Attribute or ""] and (u12[p27:GetAttribute("RacePupil") or ""] or "Orbs") or Attribute;
end;

local function headShell(p28, p29, p30, p31) -- Line: 132
    local v32 = p29:Clone();

    for _, child in v32:GetChildren() do
        if not child:IsA("DataModelMesh") then
            child:Destroy();
        end;
    end;

    for i in v32:GetAttributes() do
        v32:SetAttribute(i, nil);
    end;

    v32.Name = p30;
    v32.Transparency = 1;
    v32.Anchored = false;
    v32.CanCollide = false;
    v32.CanQuery = false;
    v32.CanTouch = false;
    v32.Massless = true;
    v32.CastShadow = false;
    v32.Size = p29.Size * p31;
    local v33 = v32:FindFirstChildOfClass("SpecialMesh");

    if v33 and v33.MeshType == Enum.MeshType.FileMesh then
        v33.Scale = v33.Scale * p31;
    end;

    v32.CFrame = p29.CFrame;
    local Weld = Instance.new("Weld");
    Weld.Part0 = p29;
    Weld.Part1 = v32;
    Weld.Parent = v32;
    v32:SetAttribute("GWStarLook", true);
    v32.Parent = p28;

    return v32;
end;

local function faceHead(p34) -- Line: 164
    local GWHead = p34:FindFirstChild("GWHead");

    if GWHead and GWHead:IsA("BasePart") then
        return GWHead;
    end;

    local Head = p34:FindFirstChild("Head");

    if Head and Head:IsA("BasePart") then
        return Head;
    end;

    return nil;
end;

local function clearMarked(p35) -- Line: 176
    for _, child in p35:GetChildren() do
        if child:GetAttribute("GWStarLook") then
            child:Destroy();
        end;
    end;
end;

local function hide(p36, p37, p38) -- Line: 184
    if p36:GetAttribute("GWStarHidden") == nil then
        p36:SetAttribute("GWStarHidden", p36[p37]);
    end;

    p36[p37] = p38;
end;

local function unhide(p39) -- Line: 191
    for _, descendant in p39:GetDescendants() do
        local Attribute = descendant:GetAttribute("GWStarHidden");

        if Attribute ~= nil then
            if descendant:IsA("Decal") or descendant:IsA("BasePart") then
                descendant.Transparency = Attribute;
            elseif descendant:IsA("SpecialMesh") then
                descendant.TextureId = Attribute;
            elseif descendant:IsA("LayerCollector") then
                descendant.Enabled = Attribute;
            end;

            descendant:SetAttribute("GWStarHidden", nil);
        end;
    end;
end;

local function layer(p40, p41, p42, p43, p44, p45, p46, p47) -- Line: 207
    -- upvalues: u1 (copy)
    for _, v in p47 or u1 do
        local Texture = Instance.new("Texture");
        Texture.Name = p41;
        Texture.Face = v;
        Texture.Texture = p42;
        Texture.StudsPerTileU = p43;
        Texture.StudsPerTileV = p43;
        Texture.Color3 = p44;
        Texture.Transparency = p45;
        Texture.ZIndex = p46;
        Texture:SetAttribute("GWStarLook", true);
        Texture.Parent = p40;
    end;
end;

local function skin(p48, p49, p50) -- Line: 222
    -- upvalues: clearMarked (copy), layer (copy)
    clearMarked(p48);
    layer(p48, "StarClouds", p49.Clouds, 2.4, Color3.new(1, 1, 1), 0, 0);

    if p50 ~= false then
        layer(p48, "StarDots", "rbxassetid://114773601744201", 2.2, p49.Stars, 0.04, 1);
    end;
end;

local function hairMesh(u51) -- Line: 230
    -- upvalues: u15 (copy), AssetService (copy), u14 (copy), u10 (copy)
    local v52 = u15[u51];

    if v52 ~= nil then
        return v52;
    end;

    u15[u51] = false;
    task.spawn(function() -- Line: 236
        -- upvalues: AssetService (ref), u51 (copy), u15 (ref), u14 (ref), u10 (ref)
        local success, result = pcall(function() -- Line: 237
            -- upvalues: AssetService (ref), u51 (ref)
            return AssetService:CreateMeshPartAsync(u51);
        end);
        u15[u51] = success and result and result or "Failed";

        for i in u14 do
            u10.Redress(i);
        end;
    end);

    return false;
end;

local function starHair(p53, p54, p55, p56) -- Line: 248
    -- upvalues: u15 (copy), AssetService (copy), u14 (copy), u10 (copy), skin (copy), u20 (ref)
    local v57;

    if p55.MeshType == Enum.MeshType.FileMesh and p55.MeshId ~= "" then
        local MeshId = p55.MeshId;
        v57 = u15[MeshId];

        if v57 == nil then
            u15[MeshId] = false;
            task.spawn(function() -- Line: 236
                -- upvalues: AssetService (ref), MeshId (copy), u15 (ref), u14 (ref), u10 (ref)
                local success, result = pcall(function() -- Line: 237
                    -- upvalues: AssetService (ref), MeshId (ref)
                    return AssetService:CreateMeshPartAsync(MeshId);
                end);
                u15[MeshId] = success and result and result or "Failed";

                for i in u14 do
                    u10.Redress(i);
                end;
            end);
            v57 = false;
        end;
    else
        v57 = false;
    end;

    if typeof(v57) ~= "Instance" then
        return false;
    end;

    local v58 = v57:Clone();
    v58.Name = "StarHair";
    v58.Size = v57.Size * p55.Scale;
    v58.CFrame = p54.CFrame * CFrame.new(p55.Offset);
    v58.Anchored = false;
    v58.CanCollide = false;
    v58.CanQuery = false;
    v58.CanTouch = false;
    v58.Massless = true;
    v58.CastShadow = false;
    v58.TextureID = "";
    v58.Color = p56.Base;
    v58.Material = Enum.Material.SmoothPlastic;
    local Weld = Instance.new("Weld");
    Weld.Part0 = p54;
    Weld.Part1 = v58;
    Weld.C0 = CFrame.new(p55.Offset);
    Weld.Parent = v58;
    skin(v58, p56, not u20);
    v58:SetAttribute("GWStarLook", true);
    v58.Parent = p53;

    if p54:GetAttribute("GWStarHidden") == nil then
        p54:SetAttribute("GWStarHidden", p54.Transparency);
    end;

    p54.Transparency = 1;

    return true;
end;

local function shellSet(p59) -- Line: 277
    -- upvalues: ReplicatedStorage (copy)
    local v60 = p59:FindFirstChildOfClass("Shirt");

    if not v60 then
        return true, nil;
    end;

    local Storage = ReplicatedStorage:FindFirstChild("Storage");

    if Storage then
        Storage = Storage:FindFirstChild("StarShells");
    end;

    local v61 = v60.ShirtTemplate:match("%d+");

    if Storage then
        if v61 then
            v61 = Storage:FindFirstChild(v61);
        end;
    else
        v61 = Storage;
    end;

    return false, v61;
end;

local function armMesh(p62) -- Line: 288
    -- upvalues: ReplicatedStorage (copy)
    local Storage = ReplicatedStorage:FindFirstChild("Storage");

    if Storage then
        Storage = Storage:FindFirstChild("StarShells");
    end;

    if Storage then
        Storage = Storage:GetChildren()[1];
    end;

    if Storage then
        Storage = Storage:FindFirstChild(p62);
    end;

    return Storage;
end;

local function showArm(p63) -- Line: 295
    local Attribute = p63:GetAttribute("GWStarHidden");

    if Attribute ~= nil then
        p63.Transparency = Attribute;
        p63:SetAttribute("GWStarHidden", nil);
    end;
end;

local function arms(p64, p65) -- Line: 303
    -- upvalues: shellSet (copy), u9 (copy), clearMarked (copy), ReplicatedStorage (copy), layer (copy), u2 (copy), CFrame_Angles_ret (copy), ContentProvider (copy)
    local v66, v67 = shellSet(p64);

    for _, v in u9 do
        local u68 = p64:FindFirstChild(v);

        if u68 and u68:IsA("BasePart") then
            clearMarked(u68);
            local Attribute = u68:GetAttribute("GWStarHidden");

            if Attribute ~= nil then
                u68.Transparency = Attribute;
                u68:SetAttribute("GWStarHidden", nil);
            end;

            local v69;

            if v67 then
                v69 = v67:FindFirstChild(v);
            else
                v69 = v67;
            end;

            local u70;

            if v66 or v69 then
                local Storage = ReplicatedStorage:FindFirstChild("Storage");

                if Storage then
                    Storage = Storage:FindFirstChild("StarShells");
                end;

                if Storage then
                    Storage = Storage:GetChildren()[1];
                end;

                if Storage then
                    Storage = Storage:FindFirstChild(v);
                end;

                if Storage then
                    u70 = Storage:Clone();

                    for _, child in u70:GetChildren() do
                        child:Destroy();
                    end;

                    u70.TextureID = "";
                else
                    u70 = Instance.new("Part");
                end;

                u70.Name = "StarArmSkin";
                u70.Size = u68.Size;
                u70.CFrame = u68.CFrame;
                u70.Anchored = false;
                u70.CanCollide = false;
                u70.CanQuery = false;
                u70.CanTouch = false;
                u70.Massless = true;
                u70.CastShadow = false;
                u70.Material = Enum.Material.SmoothPlastic;
                u70.Color = p65.Base;
                u70.TopSurface = Enum.SurfaceType.Smooth;
                u70.BottomSurface = Enum.SurfaceType.Smooth;
                layer(u70, "StarSkin", p65.Skin, 2.4, Color3.new(1, 1, 1), 0, 0, u2);
                layer(u70, "StarDots", "rbxassetid://114773601744201", 2.2, p65.Stars, 0.04, 1, u2);
                local Weld = Instance.new("Weld");
                Weld.Part0 = u68;
                Weld.Part1 = u70;
                Weld.Parent = u70;
                u70:SetAttribute("GWStarLook", true);
                u70.Parent = u68;

                if not v69 then
                    if u68:GetAttribute("GWStarHidden") == nil then
                        u68:SetAttribute("GWStarHidden", u68.Transparency);
                    end;

                    u68.Transparency = 1;
                end;
            else
                u70 = nil;
            end;

            if v69 then
                local u71 = v69:Clone();
                u71.Size = u68.Size + Vector3.new(0.016, 0.016, 0.016);
                u71.CFrame = u68.CFrame;
                local Weld = Instance.new("Weld");
                Weld.Part0 = u68;
                Weld.Part1 = u71;
                Weld.C1 = CFrame_Angles_ret;
                Weld.Parent = u71;
                u71:SetAttribute("GWStarLook", true);
                u71.Parent = u68;
                local u72 = {};

                if u70 then
                    u72[u70] = 0;
                    u70.Transparency = 1;

                    for _, child in u70:GetChildren() do
                        if child:IsA("Texture") then
                            u72[child] = child.Transparency;
                            child.Transparency = 1;
                        end;
                    end;
                end;

                task.spawn(function() -- Line: 368
                    -- upvalues: ContentProvider (ref), u71 (copy), u72 (copy), u70 (ref), u68 (copy)
                    pcall(function() -- Line: 369
                        -- upvalues: ContentProvider (ref), u71 (ref)
                        ContentProvider:PreloadAsync({ u71 });
                    end);

                    for i, v2 in u72 do
                        if i.Parent then
                            i.Transparency = v2;
                        end;
                    end;

                    if u70 and (u70.Parent and u71.Parent) then
                        local v73 = u68;

                        if v73:GetAttribute("GWStarHidden") == nil then
                            v73:SetAttribute("GWStarHidden", v73.Transparency);
                        end;

                        v73.Transparency = 1;
                    end;
                end);
            end;
        end;
    end;
end;

local function watchShirt(u74, u75) -- Line: 386
    -- upvalues: u10 (copy)
    local v76 = u74:FindFirstChildOfClass("Shirt");

    if u75.Shirt == v76 then
        return;
    end;

    if u75.ShirtConnection then
        u75.ShirtConnection:Disconnect();
        u75.ShirtConnection = nil;
    end;

    u75.Shirt = v76;

    if v76 then
        u75.ShirtConnection = v76:GetPropertyChangedSignal("ShirtTemplate"):Connect(function() -- Line: 397
            -- upvalues: u75 (copy), u10 (ref), u74 (copy)
            if not u75.Applying and u75.Pending ~= true then
                u75.Pending = true;
                task.defer(function() -- Line: 400
                    -- upvalues: u10 (ref), u74 (ref)
                    u10.Refresh(u74);
                end);
            end;
        end);
    end;
end;

local function preload() -- Line: 408
    -- upvalues: u17 (ref), u7 (copy), u8 (copy), ContentProvider (copy)
    if u17 then
        return;
    end;

    u17 = true;
    task.spawn(function() -- Line: 413
        -- upvalues: u7 (ref), u8 (ref), ContentProvider (ref)
        local u77 = { "rbxassetid://114773601744201" };

        for _, v in u7 do
            table.insert(u77, v.Clouds);
            table.insert(u77, v.Skin);
        end;

        for _, v in u8 do
            for _, v2 in v do
                table.insert(u77, v2);
            end;
        end;

        pcall(function() -- Line: 424
            -- upvalues: ContentProvider (ref), u77 (copy)
            ContentProvider:PreloadAsync(u77);
        end);
    end);
end;

local function clean(p78) -- Line: 430
    -- upvalues: u14 (copy), unhide (copy)
    local v79 = u14[p78];

    if v79 then
        v79.Eye = nil;
        v79.Look = nil;
    end;

    for _, descendant in p78:GetDescendants() do
        if descendant:GetAttribute("GWStarLook") then
            descendant:Destroy();
        end;
    end;

    unhide(p78);
end;

local function apply(p80) -- Line: 444
    -- upvalues: u14 (copy), clean (copy), u10 (copy), u7 (copy), u17 (ref), u8 (copy), ContentProvider (copy), clearMarked (copy), watchShirt (copy), skin (copy), headShell (copy), u12 (copy), starHair (copy), u20 (ref), u9 (copy), arms (copy), u3 (copy)
    local v81 = u14[p80];

    if not v81 then
        return;
    end;

    v81.Pending = false;

    if p80:GetAttribute("Race") ~= "Starforged" or not p80.Parent then
        if v81.Look then
            clean(p80);
        end;

        return;
    end;

    local v82 = u10.ColourOf(p80) or "Black";
    local v83 = u7[v82];
    local GWHead = p80:FindFirstChild("GWHead");

    if not (GWHead and GWHead:IsA("BasePart")) then
        GWHead = p80:FindFirstChild("Head");

        if not (GWHead and GWHead:IsA("BasePart")) then
            GWHead = nil;
        end;
    end;

    if not GWHead then
        return;
    end;

    if not u17 then
        u17 = true;
        task.spawn(function() -- Line: 413
            -- upvalues: u7 (ref), u8 (ref), ContentProvider (ref)
            local u84 = { "rbxassetid://114773601744201" };

            for _, v in u7 do
                table.insert(u84, v.Clouds);
                table.insert(u84, v.Skin);
            end;

            for _, v in u8 do
                for _, v2 in v do
                    table.insert(u84, v2);
                end;
            end;

            pcall(function() -- Line: 424
                -- upvalues: ContentProvider (ref), u84 (copy)
                ContentProvider:PreloadAsync(u84);
            end);
        end);
    end;

    v81.Applying = true;
    v81.Look = v82;
    v81.Glow = nil;
    clearMarked(p80);
    watchShirt(p80, v81);
    GWHead.Color = v83.Base;
    clearMarked(GWHead);
    skin(headShell(p80, GWHead, "StarHeadSkin", 1.01), v83);

    for _, child in GWHead:GetChildren() do
        if child:IsA("Decal") and not child:GetAttribute("GWStarLook") then
            if child:GetAttribute("GWStarHidden") == nil then
                child:SetAttribute("GWStarHidden", child.Transparency);
            end;

            child.Transparency = 1;
        end;
    end;

    for _, descendant in p80:GetDescendants() do
        if descendant.Name:sub(1, 10) == "GWEyeStrip" and (descendant:IsA("BasePart") or descendant:IsA("Decal")) then
            if descendant:GetAttribute("GWStarHidden") == nil then
                descendant:SetAttribute("GWStarHidden", descendant.Transparency);
            end;

            descendant.Transparency = 1;
        elseif descendant:IsA("LayerCollector") and (descendant.Parent and descendant.Parent.Name:sub(1, 10) == "GWEyeStrip") then
            if descendant:GetAttribute("GWStarHidden") == nil then
                descendant:SetAttribute("GWStarHidden", descendant.Enabled);
            end;

            descendant.Enabled = false;
        end;
    end;

    local Decal = Instance.new("Decal");
    Decal.Name = "StarEyes";
    Decal.Face = Enum.NormalId.Front;
    Decal.Color3 = v83.Stars;
    Decal.ZIndex = 5;
    local Attribute = p80:GetAttribute("StarEyes");
    local v85 = not u8[Attribute or ""] and (u12[p80:GetAttribute("RacePupil") or ""] or "Orbs") or Attribute;
    Decal.Texture = u8[v85][1];
    Decal:SetAttribute("GWStarLook", true);
    Decal.Parent = headShell(p80, GWHead, "StarEyeShell", 1.02);
    v81.Eye = Decal;
    v81.Style = v85;
    v81.Head = GWHead;
    v81.Frame = 0;

    for _, child in p80:GetChildren() do
        if child.Name:sub(1, 6) == "GWHair" then
            for _, descendant in child:GetDescendants() do
                if descendant:IsA("BasePart") then
                    local GWHairSurface = descendant:FindFirstChild("GWHairSurface");

                    if GWHairSurface then
                        GWHairSurface:Destroy();
                    end;

                    descendant.Color = v83.Base;
                    descendant.Material = Enum.Material.SmoothPlastic;
                    local v86 = descendant:FindFirstChildOfClass("SpecialMesh");

                    if v86 then
                        if v86:GetAttribute("GWStarHidden") == nil then
                            v86:SetAttribute("GWStarHidden", v86.TextureId);
                        end;

                        v86.TextureId = "";
                        v86.VertexColor = Vector3.new(1, 1, 1);
                    end;

                    if v86 and starHair(p80, descendant, v86, v83) then
                        clearMarked(descendant);
                    else
                        skin(descendant, v83, not u20);
                    end;
                end;
            end;
        end;
    end;

    local v87 = p80:FindFirstChild("HumanoidRootPart") or GWHead;
    local StarGlow = v87:FindFirstChild("StarGlow");

    if StarGlow and StarGlow:GetAttribute("GWStarLook") then
        StarGlow:Destroy();
    end;

    if u20 then
        for _, v in u9 do
            local v88 = p80:FindFirstChild(v);

            if v88 then
                clearMarked(v88);
                local Attribute2 = v88:GetAttribute("GWStarHidden");

                if Attribute2 ~= nil then
                    v88.Transparency = Attribute2;
                    v88:SetAttribute("GWStarHidden", nil);
                end;
            end;
        end;
    else
        arms(p80, v83);
        local PointLight = Instance.new("PointLight");
        PointLight.Name = "StarGlow";
        PointLight.Brightness = 0.55;
        PointLight.Range = 6;
        PointLight.Color = v83.Glow;
        PointLight.Shadows = false;
        PointLight:SetAttribute("GWStarLook", true);
        PointLight.Parent = v87;
        v81.Glow = PointLight;
    end;

    v81.Layers = {};
    v81.Phase = v81.Phase or math.random() * 6.28;

    for _, descendant in p80:GetDescendants() do
        local v89 = descendant:IsA("Texture") and descendant:GetAttribute("GWStarLook") and u3[descendant.Name];

        if v89 then
            table.insert(v81.Layers, {
                Texture = descendant,
                Speed = v89,
                Phase = v81.Phase,
                Twinkle = descendant.Name == "StarDots"
            });
        end;
    end;

    v81.Applying = false;
end;

function u10.Refresh(p90) -- Line: 554
    -- upvalues: apply (copy)
    apply(p90);
end;

function u10.Redress(p91) -- Line: 558
    -- upvalues: u14 (copy), apply (copy)
    local v92 = u14[p91];

    if v92 and not (v92.Pending or v92.Applying) then
        v92.Pending = true;
        task.defer(apply, p91);
    end;
end;

local function schedule(p93) -- Line: 566
    -- upvalues: u14 (copy), apply (copy)
    local v94 = u14[p93];

    if not v94 or (v94.Pending or v94.Applying) then
        return;
    end;

    v94.Pending = true;
    task.defer(apply, p93);
end;

function u10.Track(u95) -- Line: 575
    -- upvalues: u14 (copy), apply (copy), u10 (copy)
    if u14[u95] or not u95:IsA("Model") then
        return;
    end;

    local u96 = {
        Connections = {}
    };
    u14[u95] = u96;

    local function add(p97) -- Line: 581
        -- upvalues: u96 (copy)
        table.insert(u96.Connections, p97);
    end;

    local v100 = u95:GetAttributeChangedSignal("Race"):Connect(function() -- Line: 584
        -- upvalues: u95 (copy), u14 (ref), apply (ref)
        local v98 = u95;
        local v99 = u14[v98];

        if v99 and not v99.Pending then
            if v99.Applying then
                return;
            end;

            v99.Pending = true;
            task.defer(apply, v98);
        end;
    end);
    table.insert(u96.Connections, v100);
    local v103 = u95:GetAttributeChangedSignal("StarColour"):Connect(function() -- Line: 587
        -- upvalues: u95 (copy), u14 (ref), apply (ref)
        local v101 = u95;
        local v102 = u14[v101];

        if v102 and not v102.Pending then
            if v102.Applying then
                return;
            end;

            v102.Pending = true;
            task.defer(apply, v101);
        end;
    end);
    table.insert(u96.Connections, v103);
    local v106 = u95:GetAttributeChangedSignal("StarEyes"):Connect(function() -- Line: 590
        -- upvalues: u95 (copy), u14 (ref), apply (ref)
        local v104 = u95;
        local v105 = u14[v104];

        if v105 and not v105.Pending then
            if v105.Applying then
                return;
            end;

            v105.Pending = true;
            task.defer(apply, v104);
        end;
    end);
    table.insert(u96.Connections, v106);
    local v109 = u95:GetAttributeChangedSignal("RacePupil"):Connect(function() -- Line: 593
        -- upvalues: u95 (copy), u14 (ref), apply (ref)
        local v107 = u95;
        local v108 = u14[v107];

        if v108 and not v108.Pending then
            if v108.Applying then
                return;
            end;

            v108.Pending = true;
            task.defer(apply, v107);
        end;
    end);
    table.insert(u96.Connections, v109);
    local v113 = u95.DescendantAdded:Connect(function(p110) -- Line: 596
        -- upvalues: u96 (copy), u95 (copy), u14 (ref), apply (ref)
        if u96.Applying or (p110:GetAttribute("GWStarLook") or u95:GetAttribute("Race") ~= "Starforged") then
            return;
        end;

        if p110:IsA("BodyColors") or (p110:IsA("Shirt") or (p110:IsA("Decal") or (p110:IsA("Accessory") or (p110:IsA("SpecialMesh") or (p110:IsA("LayerCollector") or (p110.Name:sub(1, 10) == "GWEyeStrip" or p110:IsA("BasePart") and (p110.Name == "GWHead" or p110.Name == "Head"))))))) then
            local v111 = u95;
            local v112 = u14[v111];

            if v112 and not v112.Pending then
                if v112.Applying then
                    return;
                end;

                v112.Pending = true;
                task.defer(apply, v111);
            end;
        end;
    end);
    table.insert(u96.Connections, v113);
    local v114 = u95.Destroying:Connect(function() -- Line: 604
        -- upvalues: u10 (ref), u95 (copy)
        u10.Untrack(u95);
    end);
    table.insert(u96.Connections, v114);
    local v115 = u14[u95];

    if v115 and not v115.Pending then
        if v115.Applying then
            return;
        end;

        v115.Pending = true;
        task.defer(apply, u95);
    end;
end;

function u10.Untrack(p116) -- Line: 610
    -- upvalues: u14 (copy), clean (copy)
    local v117 = u14[p116];

    if not v117 then
        return;
    end;

    for _, v in v117.Connections do
        v:Disconnect();
    end;

    if v117.ShirtConnection then
        v117.ShirtConnection:Disconnect();
    end;

    u14[p116] = nil;

    if p116.Parent then
        clean(p116);
    end;
end;

local function visible(p118, p119) -- Line: 627
    if not p118 then
        return false;
    end;

    if (p118.CFrame.Position - p119).Magnitude > 60 then
        return false;
    end;

    local _, v120 = p118:WorldToViewportPoint(p119);

    return v120;
end;

local function drift(p121) -- Line: 638
    -- upvalues: u20 (ref), u14 (copy), u18 (ref)
    if u20 then
        return;
    end;

    for _, v in u14 do
        local Layers = v.Layers;
        local Head = v.Head;

        if Layers and (Head and (Head.Parent and (p121 and (p121.CFrame.Position - Head.Position).Magnitude <= 40))) then
            for _, v2 in Layers do
                local Texture = v2.Texture;

                if Texture.Parent then
                    Texture.OffsetStudsU = u18 * v2.Speed.X % Texture.StudsPerTileU;
                    Texture.OffsetStudsV = u18 * v2.Speed.Y % Texture.StudsPerTileV;

                    if v2.Twinkle and Texture.Transparency < 0.99 then
                        Texture.Transparency = (math.sin(u18 * 1.6 + v2.Phase) * 0.5 + 0.5) * 0.22 + 0.04;
                    end;
                end;
            end;
        end;
    end;
end;

local function step(p122) -- Line: 660
    -- upvalues: u18 (ref), drift (copy), u19 (ref), u14 (copy), u20 (ref), u8 (copy)
    u18 = u18 + p122;
    drift(workspace.CurrentCamera);
    local v123 = math.floor(u18 * 6) % 36;

    if v123 == u19 then
        return;
    end;

    u19 = v123;
    local workspace_CurrentCamera = workspace.CurrentCamera;

    for _, v in u14 do
        local Eye = v.Eye;

        if Eye and (Eye.Parent and v.Head) then
            local v124;

            if u20 then
                v124 = 0;
            else
                local Position = v.Head.Position;
                local v125;

                if workspace_CurrentCamera and (workspace_CurrentCamera.CFrame.Position - Position).Magnitude <= 60 then
                    local v126;
                    v126, v125 = workspace_CurrentCamera:WorldToViewportPoint(Position);
                else
                    v125 = false;
                end;

                v124 = v125 and v123 and v123 or 0;
            end;

            if v124 ~= v.Frame then
                v.Frame = v124;
                Eye.Texture = u8[v.Style][v124 + 1];
            end;
        end;
    end;
end;

function u10.Start() -- Line: 681
    -- upvalues: u16 (ref), u10 (copy), CollectionService (copy), RunService (copy), step (copy), u20 (ref), lowGraphics (copy), u14 (copy), apply (copy), Players (copy)
    if u16 then
        return u10;
    end;

    u16 = true;
    CollectionService:GetInstanceAddedSignal("GWRaced"):Connect(u10.Track);
    CollectionService:GetInstanceRemovedSignal("GWRaced"):Connect(u10.Untrack);

    for _, v in CollectionService:GetTagged("GWRaced") do
        u10.Track(v);
    end;

    RunService.Heartbeat:Connect(step);
    u20 = lowGraphics();

    local function recheck() -- Line: 693
        -- upvalues: lowGraphics (ref), u20 (ref), u14 (ref), apply (ref)
        local v127 = lowGraphics();

        if v127 == u20 then
            return;
        end;

        u20 = v127;

        for i in u14 do
            local v128 = u14[i];

            if v128 and not v128.Pending then
                if not v128.Applying then
                    v128.Pending = true;
                    task.defer(apply, i);
                end;
            end;
        end;
    end;

    local LocalPlayer = Players.LocalPlayer;

    if LocalPlayer then
        LocalPlayer:GetAttributeChangedSignal("LowGraphics"):Connect(recheck);
        LocalPlayer:GetAttributeChangedSignal("SettingGraphics"):Connect(recheck);
    end;

    pcall(function() -- Line: 708
        -- upvalues: recheck (copy)
        UserSettings():GetService("UserGameSettings"):GetPropertyChangedSignal("SavedQualityLevel"):Connect(recheck);
    end);

    return u10;
end;

function u10.IsLow() -- Line: 714
    -- upvalues: u20 (ref)
    return u20;
end;

u10.Looks = u7;

return u10;