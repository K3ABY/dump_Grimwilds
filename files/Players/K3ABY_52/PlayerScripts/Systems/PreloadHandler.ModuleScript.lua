-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new() -- Line: 4
    -- upvalues: u1 (copy)
    local v2 = setmetatable({}, u1);
    v2.Name = "PreloadHandler";
    task.spawn(v2.Start, v2);

    return v2;
end;

function u1.Start(p3) -- Line: 13
    local ContentProvider = game:GetService("ContentProvider");
    local Players = game:GetService("Players");
    local ReplicatedStorage = game:GetService("ReplicatedStorage");
    local LocalPlayer = Players.LocalPlayer;
    local Storage = ReplicatedStorage:WaitForChild("Storage");
    local Data = ReplicatedStorage:WaitForChild("Data");
    local AnimationData = require(Data:WaitForChild("AnimationData"));
    local u4 = { "ActionData", "EffectData", "ClassData", "ItemIcons", "BountyData" };
    local u5 = {
        Image = true,
        Icon = true,
        DefaultImage = true,
        SceneImage = true
    };
    local u6 = {
        Font.new("rbxassetid://12187606624", Enum.FontWeight.Regular),
        Font.new("rbxassetid://12187606624", Enum.FontWeight.Bold),
        Font.new("rbxasset://fonts/families/GrenzeGotisch.json", Enum.FontWeight.Heavy),
        Font.new("rbxasset://fonts/families/GrenzeGotisch.json", Enum.FontWeight.Bold),
        Font.new("rbxasset://fonts/families/GrenzeGotisch.json", Enum.FontWeight.ExtraBold),
        Font.new("rbxassetid://12187606624", Enum.FontWeight.Regular, Enum.FontStyle.Italic)
    };
    local u7 = {};

    local function assetUri(p8) -- Line: 35
        if type(p8) == "number" and p8 > 100000 then
            return "rbxassetid://" .. p8;
        end;

        if type(p8) == "string" and string.match(p8, "^rbxassetid://%d+$") then
            return p8;
        end;

        return nil;
    end;

    local function collectAssets(p9, p10, p11, p12) -- Line: 44
        -- upvalues: collectAssets (copy), u5 (copy)
        if type(p9) ~= "table" or p12[p9] then
            return;
        end;

        p12[p9] = true;

        for i, v in pairs(p9) do
            if type(v) == "table" then
                collectAssets(v, p10, p11, p12);
            else
                local v13;

                if type(i) == "string" then
                    v13 = string.find(i, "Sound") ~= nil;
                else
                    v13 = false;
                end;

                local v14;

                if u5[i] or (type(v) == "string" or v13) then
                    if type(v) == "number" and v > 100000 then
                        v14 = "rbxassetid://" .. v;
                    elseif type(v) == "string" and string.match(v, "^rbxassetid://%d+$") then
                        v14 = v;
                    else
                        v14 = nil;
                    end;
                else
                    v14 = v13;
                end;

                if v14 and v13 then
                    p11[v14] = true;
                elseif v14 then
                    p10[v14] = true;
                end;
            end;
        end;
    end;

    local function temp(p15, p16, p17) -- Line: 64
        -- upvalues: u7 (copy)
        local Instance_new_ret = Instance.new(p15);
        Instance_new_ret[p16] = p17;
        table.insert(u7, Instance_new_ret);

        return Instance_new_ret;
    end;

    local function preload(u18) -- Line: 71
        -- upvalues: ContentProvider (copy)
        if #u18 > 0 then
            pcall(function() -- Line: 73
                -- upvalues: ContentProvider (ref), u18 (copy)
                ContentProvider:PreloadAsync(u18);
            end);
        end;
    end;

    local function mainInterface() -- Line: 87
        -- upvalues: LocalPlayer (copy)
        local Handlers = LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("Handlers");
        local v19 = Handlers:FindFirstChild("ClientHandler") and Handlers.ClientHandler:FindFirstChild("UIHandler") and Handlers.ClientHandler.UIHandler:FindFirstChild("MainUI");
        local v20 = v19 or LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("MainUI", 30);

        return v20 and { v20 } or {};
    end;

    local function dataAssets() -- Line: 94
        -- upvalues: u4 (copy), Data (copy), collectAssets (copy), u7 (copy)
        local v21 = {};
        local v22 = {};
        local v23 = {};

        for _, v in ipairs(u4) do
            local v24 = Data:FindFirstChild(v);

            if v24 then
                local success, result = pcall(require, v24);

                if success then
                    collectAssets(result, v21, v22, v23);
                end;
            end;
        end;

        local v25 = {};

        for i in pairs(v21) do
            local ImageLabel = Instance.new("ImageLabel");
            ImageLabel.Image = i;
            table.insert(u7, ImageLabel);
            table.insert(v25, ImageLabel);
        end;

        for i in pairs(v22) do
            local Sound = Instance.new("Sound");
            Sound.SoundId = i;
            table.insert(u7, Sound);
            table.insert(v25, Sound);
        end;

        return v25;
    end;

    local function animationAssets() -- Line: 115
        -- upvalues: AnimationData (copy), u7 (copy), Storage (copy)
        local v26 = {};

        for _, v in pairs(AnimationData) do
            local Animation = Instance.new("Animation");
            Animation.AnimationId = "rbxassetid://" .. v;
            table.insert(u7, Animation);
            table.insert(v26, Animation);
        end;

        local Weapons = Storage:FindFirstChild("Weapons");

        if Weapons then
            table.insert(v26, Weapons);
        end;

        return v26;
    end;

    local u28 = (function() -- Line: 79, Name: interfaceAssets
        -- upvalues: Storage (copy), u6 (copy), u7 (copy)
        local v27 = { Storage:WaitForChild("UI") };

        for _, v in ipairs(u6) do
            local TextLabel = Instance.new("TextLabel");
            TextLabel.FontFace = v;
            table.insert(u7, TextLabel);
            table.insert(v27, TextLabel);
        end;

        return v27;
    end)();

    if #u28 > 0 then
        pcall(function() -- Line: 73
            -- upvalues: ContentProvider (copy), u28 (copy)
            ContentProvider:PreloadAsync(u28);
        end);
    end;

    local u29 = mainInterface();

    if #u29 > 0 then
        pcall(function() -- Line: 73
            -- upvalues: ContentProvider (copy), u29 (copy)
            ContentProvider:PreloadAsync(u29);
        end);
    end;

    local u30 = { Storage:WaitForChild("FX") };

    if #u30 > 0 then
        pcall(function() -- Line: 73
            -- upvalues: ContentProvider (copy), u30 (copy)
            ContentProvider:PreloadAsync(u30);
        end);
    end;

    LocalPlayer:SetAttribute("EffectsPreloaded", true);
    local u31 = dataAssets();

    if #u31 > 0 then
        pcall(function() -- Line: 73
            -- upvalues: ContentProvider (copy), u31 (copy)
            ContentProvider:PreloadAsync(u31);
        end);
    end;

    local u32 = animationAssets();

    if #u32 > 0 then
        pcall(function() -- Line: 73
            -- upvalues: ContentProvider (copy), u32 (copy)
            ContentProvider:PreloadAsync(u32);
        end);
    end;

    for _, v in ipairs(u7) do
        v:Destroy();
    end;

    LocalPlayer:SetAttribute("AssetsPreloaded", true);
end;

return u1.new();