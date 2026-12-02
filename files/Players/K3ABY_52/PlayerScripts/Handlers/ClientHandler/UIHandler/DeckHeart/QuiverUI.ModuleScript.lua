-- Decompiled with Potassium's decompiler.

local HttpService = game:GetService("HttpService");
local Players = game:GetService("Players");
game:GetService("TweenService");
game:GetService("UserInputService");
local ArrowData = require(game.ReplicatedStorage.Data.ArrowData);
local LocalPlayer = Players.LocalPlayer;
local u1 = nil;
local u2 = nil;
pcall(function() -- Line: 11
    -- upvalues: u1 (ref), u2 (ref)
    u1 = require(game.ReplicatedStorage:WaitForChild("PadNav", 5));
    u2 = require(game.ReplicatedStorage:WaitForChild("InputMode", 5));
end);

local function gamepad() -- Line: 15
    -- upvalues: u2 (ref), u1 (ref)
    local v3;

    if u2 == nil or u1 == nil then
        v3 = false;
    else
        v3 = u2.IsGamepad();
    end;

    return v3;
end;

local Color3_new_ret = Color3.new(0.79, 0.75, 0.66);
Color3.new(0.91, 0.73, 0.41);
local Color3_fromRGB_ret = Color3.fromRGB(226, 82, 74);
local Color3_fromRGB_ret2 = Color3.fromRGB(255, 150, 70);
local u4 = {
    Ring = "rbxassetid://137372762995840",
    Body = "rbxassetid://139571260603074",
    Gem = "rbxassetid://115289233768451",
    Shaft = { "rbxassetid://84439420330411", "rbxassetid://77954274994269", "rbxassetid://76970078577588" },
    Fletch = { "rbxassetid://73010031567541", "rbxassetid://100333474411792", "rbxassetid://94985186942283" }
};
local u5 = {};
u5.__index = u5;
u5.Art = u4;

function u5.new(p6) -- Line: 35
    -- upvalues: u5 (copy)
    local v7 = setmetatable({}, u5);
    v7.Heart = p6;
    v7.Open = false;
    v7.AddAt = { -10, -10, -10 };
    v7.LostAt = -10;
    v7.Hover = nil;
    v7.Busy = false;

    return v7;
end;

function u5.Read(p8, p9) -- Line: 46
    -- upvalues: HttpService (copy), ArrowData (copy)
    local v10 = {};
    local v11;

    if p9 then
        v11 = p9:GetAttribute("Quiver");
    else
        v11 = p9;
    end;

    if type(v11) == "string" then
        local success, result = pcall(HttpService.JSONDecode, HttpService, v11);

        if success and type(result) == "table" then
            for i = 1, ArrowData.Slots do
                local v12 = result[i];

                if type(v12) ~= "string" or not (ArrowData.Arrows[v12] and v12) then
                    v12 = false;
                end;

                v10[i] = v12;
                local _ = i;
            end;
        end;
    end;

    for i = 1, ArrowData.Slots do
        local v13;

        if v10[i] == nil then
            v10[i] = false;
            v13 = i;
        else
            v13 = i;
        end;
    end;

    local v14 = p9 and p9:GetAttribute("QuiverPicked") or 0;

    if not (v14 and (v14 > 0 and v14)) then
        v14 = nil;
    end;

    return v10, v14;
end;

local function sound(u15) -- Line: 67
    -- upvalues: LocalPlayer (copy)
    pcall(function() -- Line: 68
        -- upvalues: LocalPlayer (ref), u15 (copy)
        require(LocalPlayer.PlayerScripts.Handlers.AmbienceHandler):PlaySound(u15, true);
    end);
end;

local function invoke(u16, u17, u18) -- Line: 74
    local success, result = pcall(function() -- Line: 75
        -- upvalues: u16 (copy), u17 (copy), u18 (copy)
        return u16.PlayerClient.RequestPlayer:InvokeServer(u17, u18);
    end);

    return success and result;
end;

function u5.Bind(u19, p20, p21) -- Line: 81
    -- upvalues: ArrowData (copy), LocalPlayer (copy)
    u19.HeartFrame = p20;
    u19.Panel = p21:FindFirstChild("QuiverPanel");
    local _ = u19.Heart.UIHandler;
    local u22 = nil;
    pcall(function() -- Line: 86
        -- upvalues: u22 (ref)
        u22 = require(script.Parent.Parent.ButtonFX);
    end);

    local function attach(p23) -- Line: 89
        -- upvalues: u22 (ref)
        if u22 and u22.Attach then
            pcall(u22.Attach, u22, p23);
        end;
    end;

    local QuiverTap = p20:FindFirstChild("QuiverTap");

    if QuiverTap and u19.Tap ~= QuiverTap then
        u19.Tap = QuiverTap;
        QuiverTap.Selectable = true;
        QuiverTap.Activated:Connect(function() -- Line: 98
            -- upvalues: u19 (copy)
            u19:Toggle();
        end);
    end;

    local Panel = u19.Panel;

    if not Panel or u19.BoundPanel == Panel then
        return;
    end;

    u19.BoundPanel = Panel;

    for i = 1, ArrowData.Slots do
        local u24 = Panel:FindFirstChild("Socket" .. i);
        local v25;

        if u24 then
            u24.Selectable = true;

            if u22 and u22.Attach then
                pcall(u22.Attach, u22, u24);
            end;

            u24.Activated:Connect(function() -- Line: 110
                -- upvalues: u24 (copy), u19 (copy), i (copy)
                if u24:GetAttribute("HeldTip") then
                    return;
                end;

                u19:PickSlot(i);
            end);
            u24.MouseEnter:Connect(function() -- Line: 114
                -- upvalues: u19 (copy), i (copy)
                u19.Hover = i;
            end);
            u24.MouseLeave:Connect(function() -- Line: 117
                -- upvalues: u19 (copy), i (copy)
                if u19.Hover == i then
                    u19.Hover = nil;
                end;
            end);
            u24.SelectionGained:Connect(function() -- Line: 122
                -- upvalues: u19 (copy), i (copy)
                u19.Hover = i;
            end);
            u24.SelectionLost:Connect(function() -- Line: 125
                -- upvalues: u19 (copy), i (copy)
                if u19.Hover == i then
                    u19.Hover = nil;
                end;
            end);
            local u26 = 0;
            u24.InputBegan:Connect(function(p27) -- Line: 131
                -- upvalues: u26 (ref), u24 (copy), u19 (copy), i (copy)
                if p27.UserInputType ~= Enum.UserInputType.Touch then
                    return;
                end;

                u26 = u26 + 1;
                local u28 = u26;
                u24:SetAttribute("HeldTip", nil);
                task.delay(0.3, function() -- Line: 136
                    -- upvalues: u28 (copy), u26 (ref), u24 (ref), u19 (ref), i (ref)
                    if u28 ~= u26 or not u24.Parent then
                        return;
                    end;

                    u24:SetAttribute("HeldTip", true);
                    u19.Hover = i;
                end);
            end);
            u24.InputEnded:Connect(function(p29) -- Line: 142
                -- upvalues: u26 (ref), u24 (copy), u19 (copy), i (copy)
                if p29.UserInputType ~= Enum.UserInputType.Touch then
                    return;
                end;

                u26 = u26 + 1;

                if u24:GetAttribute("HeldTip") then
                    task.delay(0.12, function() -- Line: 146
                        -- upvalues: u24 (ref), u19 (ref), i (ref)
                        u24:SetAttribute("HeldTip", nil);

                        if u19.Hover == i then
                            u19.Hover = nil;
                        end;
                    end);
                end;
            end);
            v25 = i;
        else
            v25 = i;
        end;
    end;

    local v30 = {};

    for i = 1, ArrowData.Slots do
        v30[i] = Panel:FindFirstChild("Socket" .. i);
        local _ = i;
    end;

    for i, v in v30 do
        v.NextSelectionLeft = v30[i - 1] or v;
        v.NextSelectionRight = v30[i + 1] or v;
        v.NextSelectionDown = u19.Tap;
        v.NextSelectionUp = Panel:FindFirstChild("Bin");
    end;

    local Bin = Panel:FindFirstChild("Bin");

    if Bin then
        Bin.NextSelectionDown = v30[2] or v30[1];
        Bin.NextSelectionLeft = v30[1];
        Bin.NextSelectionRight = v30[#v30];
        Bin.Selectable = true;

        if u22 and u22.Attach then
            pcall(u22.Attach, u22, Bin);
        end;

        Bin.Activated:Connect(function() -- Line: 173
            -- upvalues: u19 (copy)
            u19:DiscardPicked();
        end);
    end;

    if not u19.EventConnection then
        u19.EventConnection = LocalPlayer:GetAttributeChangedSignal("QuiverEvent"):Connect(function() -- Line: 178
            -- upvalues: u19 (copy), LocalPlayer (ref)
            u19:OnEvent(LocalPlayer:GetAttribute("QuiverEvent"));
        end);
    end;
end;

function u5.OnEvent(p31, p32) -- Line: 184
    -- upvalues: ArrowData (copy), LocalPlayer (copy)
    if type(p32) ~= "string" then
        return;
    end;

    local v33, _, v34 = p32:match("^(%w+)|([%w\']*)|(%d+)|");
    local v35 = tonumber(v34) or 0;
    local Time = p31.Heart.Time;

    if v33 ~= "Add" or (v35 < 1 or v35 > ArrowData.Slots) then
        if v33 == "Lost" then
            p31.LostAt = Time;

            return;
        end;

        if v33 == "Fire" then
            p31:SetOpen(false);
        end;

        return;
    end;

    p31.AddAt[v35] = Time;
    local u36 = "PreviewItem";
    pcall(function() -- Line: 68
        -- upvalues: LocalPlayer (ref), u36 (copy)
        require(LocalPlayer.PlayerScripts.Handlers.AmbienceHandler):PlaySound(u36, true);
    end);
end;

function u5.Usable(p37) -- Line: 199
    -- upvalues: LocalPlayer (copy)
    local Character = LocalPlayer.Character;
    local v38;

    if Character == nil or (p37.Heart:Kind(Character) ~= "Quiver" or (Character:GetAttribute("Health") or 0) <= 0) then
        v38 = false;
    else
        v38 = game.ReplicatedStorage.GameFolder:GetAttribute("Turn") ~= nil;
    end;

    return v38;
end;

function u5.SetOpen(u39, u40) -- Line: 204
    -- upvalues: u2 (ref), u1 (ref), LocalPlayer (copy), ArrowData (copy), invoke (copy)
    if u39.Open == u40 then
        return;
    end;

    u39.Open = u40;
    u39.OpenAt = u39.Heart.Time;

    if u39.Tap and u39.Panel then
        local Tap = u39.Tap;
        local v41;

        if u40 then
            v41 = u39.Panel:FindFirstChild("Socket2") or nil;
        else
            v41 = nil;
        end;

        Tap.NextSelectionUp = v41;
    end;

    local v42;

    if u2 == nil or u1 == nil then
        v42 = false;
    else
        v42 = u2.IsGamepad();
    end;

    if v42 then
        task.delay(0.1, function() -- Line: 212
            -- upvalues: u39 (copy), u40 (copy), LocalPlayer (ref), ArrowData (ref), u1 (ref)
            if u39.Open ~= u40 then
                return;
            end;

            local GuiService = game:GetService("GuiService");

            if u40 then
                local v43 = u39:Read(LocalPlayer.Character);
                local v44 = 2;

                for i = 1, ArrowData.Slots do
                    if v43[i] then
                        v44 = i;
                        break;
                    end;

                    local _ = i;
                end;

                local v45 = u39.Panel and u39.Panel:FindFirstChild("Socket" .. v44);

                if v45 then
                    u1.Select(v45);
                end;
            else
                local SelectedObject = GuiService.SelectedObject;

                if u39.Tap and (u39.Tap.Visible and (SelectedObject == nil or u39.Panel and SelectedObject:IsDescendantOf(u39.Panel))) then
                    u1.Select(u39.Tap);
                end;
            end;
        end);
    end;

    if not u40 then
        u39.Hover = nil;
        local _, v46 = u39:Read(LocalPlayer.Character);

        if v46 then
            task.spawn(invoke, u39.Heart.UIHandler, "QuiverPick", false);
        end;
    end;
end;

function u5.Toggle(p47) -- Line: 246
    -- upvalues: LocalPlayer (copy)
    if not p47:Usable() then
        local u48 = "FailError";
        pcall(function() -- Line: 68
            -- upvalues: LocalPlayer (ref), u48 (copy)
            require(LocalPlayer.PlayerScripts.Handlers.AmbienceHandler):PlaySound(u48, true);
        end);

        return;
    end;

    local _ = p47.Open;
    local u49 = "PreviewItem";
    pcall(function() -- Line: 68
        -- upvalues: LocalPlayer (ref), u49 (copy)
        require(LocalPlayer.PlayerScripts.Handlers.AmbienceHandler):PlaySound(u49, true);
    end);
    p47:SetOpen(not p47.Open);
end;

function u5.PickSlot(u50, u51) -- Line: 255
    -- upvalues: LocalPlayer (copy)
    local v52, v53 = u50:Read(LocalPlayer.Character);

    if not v52[u51] or u50.Busy then
        local u54 = "FailError";
        pcall(function() -- Line: 68
            -- upvalues: LocalPlayer (ref), u54 (copy)
            require(LocalPlayer.PlayerScripts.Handlers.AmbienceHandler):PlaySound(u54, true);
        end);

        return;
    end;

    u50.Busy = true;
    local _ = v53 == u51;
    task.spawn(function() -- Line: 264
        -- upvalues: u50 (copy), u51 (copy), LocalPlayer (ref)
        local UIHandler = u50.Heart.UIHandler;
        local u55 = u51;
        local u56 = "QuiverPick";
        local success, result = pcall(function() -- Line: 75
            -- upvalues: UIHandler (copy), u56 (copy), u55 (copy)
            return UIHandler.PlayerClient.RequestPlayer:InvokeServer(u56, u55);
        end);
        u50.Busy = false;

        if not (success and result) then
            local u57 = "FailError";
            pcall(function() -- Line: 68
                -- upvalues: LocalPlayer (ref), u57 (copy)
                require(LocalPlayer.PlayerScripts.Handlers.AmbienceHandler):PlaySound(u57, true);
            end);
        end;
    end);
end;

function u5.DiscardPicked(u58) -- Line: 273
    -- upvalues: LocalPlayer (copy)
    local v59, u60 = u58:Read(LocalPlayer.Character);

    if not (u60 and (v59[u60] and not u58.Busy)) then
        return;
    end;

    u58.Busy = true;
    task.spawn(function() -- Line: 278
        -- upvalues: u58 (copy), u60 (copy), LocalPlayer (ref)
        local UIHandler = u58.Heart.UIHandler;
        local u61 = u60;
        local u62 = "QuiverDiscard";
        local success, result = pcall(function() -- Line: 75
            -- upvalues: UIHandler (copy), u62 (copy), u61 (copy)
            return UIHandler.PlayerClient.RequestPlayer:InvokeServer(u62, u61);
        end);
        u58.Busy = false;

        if not (success and result) then
            local u63 = "FailError";
            pcall(function() -- Line: 68
                -- upvalues: LocalPlayer (ref), u63 (copy)
                require(LocalPlayer.PlayerScripts.Handlers.AmbienceHandler):PlaySound(u63, true);
            end);
        end;
    end);
end;

local function cleanText(p64) -- Line: 287
    return p64:gsub("{@(%w+)}", "%1");
end;

function u5.StepSkills(p65, p66, p67) -- Line: 291
    -- upvalues: ArrowData (copy), Color3_new_ret (copy)
    local _ = p65.Heart.UIHandler;
    local Deck = p65.Heart.Deck;
    local v68 = Deck and Deck:FindFirstChild("SkillsCard") and Deck.SkillsCard:FindFirstChild("Skills");

    if not v68 then
        return;
    end;

    local v69 = p66 and p67 and p67 or "";

    if p65.SkillKey == v69 and (p65.SkillRow == v68 and p65.SkillCount == #v68:GetChildren()) then
        return;
    end;

    p65.SkillKey = v69;
    p65.SkillRow = v68;
    p65.SkillCount = #v68:GetChildren();

    if p67 then
        p67 = ArrowData.Arrows[p67];
    end;

    for _, child in v68:GetChildren() do
        if child:IsA("GuiButton") then
            local QuiverBadge = child:FindFirstChild("QuiverBadge");

            if QuiverBadge then
                QuiverBadge:Destroy();
            end;

            local QuiverDim = child:FindFirstChild("QuiverDim");

            if QuiverDim then
                QuiverDim:Destroy();
            end;

            if p66 and p67 then
                if ArrowData.Moves[child.Name] then
                    local QuiverBadgeTemplate = game.ReplicatedStorage.Storage.UI:FindFirstChild("QuiverBadgeTemplate");

                    if QuiverBadgeTemplate then
                        local v70 = QuiverBadgeTemplate:Clone();
                        v70.Name = "QuiverBadge";
                        v70.ImageColor3 = ArrowData.RarityColours[p67.Rarity] or Color3_new_ret;
                        v70.Icon.Image = p67.Icon == "" and "" or ("rbxassetid://" .. p67.Icon or "");
                        v70.Parent = child;
                    end;
                elseif child.Name == "BearTrap" then
                    local Frame = Instance.new("Frame");
                    Frame.Name = "QuiverDim";
                    Frame.BackgroundColor3 = Color3.new(0, 0, 0);
                    Frame.BackgroundTransparency = 0.45;
                    Frame.BorderSizePixel = 0;
                    Frame.Size = UDim2.fromScale(1, 1);
                    Frame.ZIndex = 29;
                    Frame.Parent = child;
                end;
            end;
        end;
    end;
end;

function u5.Step(p71, p72) -- Line: 337
    -- upvalues: u4 (copy), ArrowData (copy), Color3_new_ret (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy)
    local HeartFrame = p71.HeartFrame;

    if not HeartFrame then
        return Color3.fromRGB(220, 70, 70), 0, 60;
    end;

    local Now = p72.Now;
    local v73, v74 = p71:Read(p72.Char);
    local Back = HeartFrame.Back;
    local Front = HeartFrame.Front;
    local Dead = p72.Dead;

    if Back.QuiverRing.Image ~= u4.Ring and u4.Ring ~= "" then
        Back.QuiverRing.Image = u4.Ring;
        Front.QuiverBody.Image = u4.Body;
        Front.QuiverGem.Image = u4.Gem;
        Back["QuiverShaft" .. 1].Image = u4.Shaft[1];
        Back["QuiverFletch" .. 1].Image = u4.Fletch[1];
        Back["QuiverShaft" .. 2].Image = u4.Shaft[2];
        Back["QuiverFletch" .. 2].Image = u4.Fletch[2];
        Back["QuiverShaft" .. 3].Image = u4.Shaft[3];
        Back["QuiverFletch" .. 3].Image = u4.Fletch[3];
    end;

    local Color3_fromRGB_ret3 = Color3.fromRGB(110, 108, 112);
    Back.QuiverRing.ImageColor3 = Dead and Color3_fromRGB_ret3 and Color3_fromRGB_ret3 or Color3.new(1, 1, 1):Lerp(Color3.fromRGB(255, 236, 220), p72.Flare * 0.5);
    Front.QuiverBody.ImageColor3 = Dead and Color3_fromRGB_ret3 and Color3_fromRGB_ret3 or Color3.new(1, 1, 1);
    local v75 = 0;

    for i = 1, ArrowData.Slots do
        local v76 = v73[i];
        local v77 = Back["QuiverShaft" .. i];
        local v78 = Back["QuiverFletch" .. i];
        v77.Visible = v76 ~= false;
        v78.Visible = v76 ~= false;
        local v79;

        if v76 then
            v75 = v75 + 1;
            local v80 = ArrowData.RarityColours[ArrowData.Arrows[v76].Rarity] or Color3_new_ret;
            local v81 = Now - p71.AddAt[i];
            local v82 = v81 >= 0 and (v81 < 0.35 and 1 - v81 / 0.35) or 0;
            local v83 = (v74 == i and -5 or 0) - v82 * 6;
            v77.Position = UDim2.new(0.5, 0, 0.5, v83);
            v78.Position = UDim2.new(0.5, 0, 0.5, v83);
            v78.ImageColor3 = Dead and Color3_fromRGB_ret3 and Color3_fromRGB_ret3 or v80:Lerp(Color3.new(1, 1, 1), v82 * 0.7 + (v74 == i and (math.sin(Now * 6) * 0.2 + 0.2 or 0) or 0));
            v79 = i;
        else
            v79 = i;
        end;
    end;

    local v84 = Now - p71.LostAt;
    local v85 = v84 >= 0 and v84 < 0.6 and (1 - v84 / 0.6 or 0) or 0;

    if v85 > 0 and v84 < p72.Dt * 1.5 then
        p71.Heart:Burst(Vector2.new(32.5, 14), 10, Color3_fromRGB_ret2, 34);
    end;

    local v86 = math.sin(Now * (v75 > 0 and 2.4 or 1.1)) * 0.5 + 0.5;
    Front.QuiverGem.ImageColor3 = Dead and Color3.fromRGB(70, 70, 76) or Color3_fromRGB_ret:Lerp(Color3.new(1, 1, 1), v86 * 0.15 + p72.Flare * 0.4 + (p71.Open and 0.2 or 0)):Lerp(Color3_fromRGB_ret2, v85);
    local QuiverTap = HeartFrame:FindFirstChild("QuiverTap");

    if QuiverTap then
        QuiverTap.Visible = not Dead;
    end;

    local Panel = p71.Panel;

    if Panel then
        local v87 = p71:Usable();

        if p71.Open and not v87 then
            p71.Open = false;
        end;

        Panel.Visible = p71.Open;

        if p71.Open then
            local math_clamp_ret = math.clamp((Now - (p71.OpenAt or -10)) / 0.16, 0, 1);

            for i = 1, ArrowData.Slots do
                local v88 = Panel:FindFirstChild("Socket" .. i);
                local v89;

                if v88 then
                    local v90 = v73[i];

                    if v90 then
                        v90 = ArrowData.Arrows[v90];
                    end;

                    local v91 = ((1 - (1 - math_clamp_ret) ^ 3) * 0.4 + 0.6) * 52;
                    local v92 = Now - p71.AddAt[i];

                    if v92 >= 0 and v92 < 0.3 then
                        v91 = v91 * (1 + 0.25 * (1 - v92 / 0.3));
                    end;

                    v88.Size = UDim2.fromOffset(v91, v91);
                    v88.ImageColor3 = v90 and (ArrowData.RarityColours[v90.Rarity] or Color3_new_ret) or Color3.fromRGB(110, 104, 92);
                    v88.BackgroundTransparency = v90 and 0.08 or 0.35;
                    v88.Icon.Image = v90 and v90.Icon ~= "" and ("rbxassetid://" .. v90.Icon or "") or "";
                    v88.Icon.ImageColor3 = Color3.new(1, 1, 1);
                    v88.Icon.Size = UDim2.fromOffset(v91 * 0.74, v91 * 0.74);
                    local v93 = v74 == i;
                    v88.Glow.ImageTransparency = v93 and (math.sin(Now * 5) * 0.2 + 0.25 or 1) or 1;
                    v88.Position = UDim2.fromOffset(v88.Position.X.Offset, (i == 2 and 6 or 22) + (v93 and -6 or 0));
                    v89 = i;
                else
                    v89 = i;
                end;
            end;

            local Bin = Panel:FindFirstChild("Bin");

            if Bin then
                local v94;

                if v74 then
                    v94 = Panel:FindFirstChild("Socket" .. v74);
                else
                    v94 = v74;
                end;

                local v95;

                if v94 == nil then
                    v95 = false;
                else
                    v95 = v73[v74] ~= false;
                end;

                Bin.Visible = v95;

                if v94 then
                    Bin.Position = UDim2.fromOffset(v94.Position.X.Offset + 26, v94.Position.Y.Offset - 4);
                end;
            end;

            local Tip = Panel:FindFirstChild("Tip");

            if Tip then
                local v96 = p71.Hover and v73[p71.Hover];
                local v97;

                if v96 then
                    v97 = ArrowData.Arrows[v96];
                else
                    v97 = v96;
                end;

                Tip.Visible = v97 ~= nil;

                if v97 then
                    Tip.Title.Text = v97.Name;
                    Tip.Rarity.Text = string.upper(v97.Rarity);
                    Tip.Rarity.TextColor3 = ArrowData.RarityColours[v97.Rarity] or Color3_new_ret;
                    Tip.Body.Text = ArrowData.FormatDescription(v96, "QuickShot"):gsub("{@(%w+)}", "%1");
                end;
            end;
        else
            local Tip = Panel:FindFirstChild("Tip");

            if Tip then
                Tip.Visible = false;
            end;
        end;
    end;

    p71:StepSkills(v74, v74 and v73[v74] or nil);

    return p71.Open and Color3.fromRGB(232, 180, 90) or Color3.fromRGB(220, 70, 70), Dead and 0 or v86 * 0.08 + 0.12 + p72.Flare * 0.4 + (p71.Open and 0.25 or 0) + v85 * 0.5, math.round(56 + (p71.Open and 14 or 0) + p72.Flare * 24 + v85 * 20);
end;

return u5;