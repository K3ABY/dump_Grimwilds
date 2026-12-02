-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new() -- Line: 4
    -- upvalues: u1 (copy)
    local v2 = setmetatable({}, u1);
    v2.Name = "ChatHandler";
    task.spawn(v2.Start, v2);

    return v2;
end;

function u1.Start(p3) -- Line: 13
    local Players = game:GetService("Players");
    local TextChatService = game:GetService("TextChatService");
    local UserInputService = game:GetService("UserInputService");
    local TweenService = game:GetService("TweenService");
    local SoundService = game:GetService("SoundService");
    local ReplicatedStorage = game:GetService("ReplicatedStorage");
    local LocalPlayer = Players.LocalPlayer;
    local PlayerGui = LocalPlayer:WaitForChild("PlayerGui");
    local ChatUI = PlayerGui:FindFirstChild("ChatUI");

    while not ChatUI do
        PlayerGui.ChildAdded:Wait();
        ChatUI = PlayerGui:FindFirstChild("ChatUI");
    end;

    if require(ReplicatedStorage:WaitForChild("InputMode")).IsConsole() then
        ChatUI.Enabled = false;

        return;
    end;

    local Root = ChatUI:WaitForChild("Root");
    local HudScale = Root:WaitForChild("HudScale");
    local Cap = Root:WaitForChild("Cap");
    local Rail = Root:WaitForChild("Rail");
    local Log = Root:WaitForChild("Log");
    local u4 = Log:FindFirstChildOfClass("UIListLayout");
    local u5 = Log:FindFirstChildOfClass("UIPadding");
    local Input = Root:WaitForChild("Input");
    local Box = Input:WaitForChild("Box");
    local Channels = Input:WaitForChild("Channels");
    local Opener = Root:WaitForChild("Opener");
    local Row = ChatUI:WaitForChild("Templates"):WaitForChild("Row");
    local workspace_CurrentCamera = workspace.CurrentCamera;
    local ClassData = require(ReplicatedStorage:WaitForChild("Data"):WaitForChild("ClassData"));
    local u6 = require(LocalPlayer:WaitForChild("PlayerScripts"):WaitForChild("Handlers"):WaitForChild("ClientHandler"):WaitForChild("UIHandler"):WaitForChild("ButtonFX")).new(ChatUI:WaitForChild("Sounds"));
    local Offset = Log.Size.Y.Offset;
    local u7 = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled and 30 or 18;
    local u8 = { 1, 0.88, 0.65, 0.4 };
    local TweenInfo_new_ret = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local TweenInfo_new_ret2 = TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
    local Color3_fromRGB_ret = Color3.fromRGB(201, 192, 168);
    local Color3_fromRGB_ret2 = Color3.fromRGB(232, 220, 192);
    local Color3_fromRGB_ret3 = Color3.fromRGB(150, 142, 124);
    local Color3_fromRGB_ret4 = Color3.fromRGB(236, 228, 210);
    local Color3_fromRGB_ret5 = Color3.fromRGB(236, 216, 176);
    local Color3_fromRGB_ret6 = Color3.fromRGB(214, 196, 232);
    local Color3_fromRGB_ret7 = Color3.fromRGB(206, 222, 238);
    local Color3_fromRGB_ret8 = Color3.fromRGB(142, 180, 216);
    local Color3_fromRGB_ret9 = Color3.fromRGB(201, 191, 166);
    local Color3_fromRGB_ret10 = Color3.fromRGB(240, 207, 150);
    local Color3_fromRGB_ret11 = Color3.fromRGB(154, 145, 125);
    local Font_new_ret = Font.new("rbxassetid://12187606624", Enum.FontWeight.Regular, Enum.FontStyle.Italic);
    local TextService = game:GetService("TextService");
    local GuildRankMark = require(ReplicatedStorage:WaitForChild("Classes"):WaitForChild("GuildRankMark"));
    local u9 = {};
    local u10 = {};
    local u11 = "All";
    local u12 = false;
    local u13 = false;
    local u14 = true;
    local u15 = (-1 / 0);
    local u16 = 0;
    local u17 = nil;
    local u18 = nil;
    local u19 = nil;
    local u20 = {};
    local u21 = false;
    local u22 = false;
    local u23 = -1;
    local u24 = 0;
    local u25 = "";
    local DisplayOrder = ChatUI.DisplayOrder;
    local u26 = false;
    local ScreenScale = require(ReplicatedStorage:WaitForChild("ScreenScale"));

    local function escape(p27) -- Line: 100
        local string_gsub_ret = string.gsub(p27, "&", "&amp;");
        local string_gsub_ret2 = string.gsub(string_gsub_ret, "<", "&lt;");
        local string_gsub_ret3 = string.gsub(string_gsub_ret2, ">", "&gt;");
        local string_gsub_ret4 = string.gsub(string_gsub_ret3, "\"", "&quot;");

        return string.gsub(string_gsub_ret4, "\'", "&apos;");
    end;

    local function unescape(p28) -- Line: 109
        local string_gsub_ret = string.gsub(p28, "&lt;", "<");
        local string_gsub_ret2 = string.gsub(string_gsub_ret, "&gt;", ">");
        local string_gsub_ret3 = string.gsub(string_gsub_ret2, "&quot;", "\"");
        local string_gsub_ret4 = string.gsub(string_gsub_ret3, "&apos;", "\'");

        return string.gsub(string_gsub_ret4, "&amp;", "&");
    end;

    local function stripTags(p29) -- Line: 118
        return string.gsub(p29, "<[^<>]->", "");
    end;

    local function getScale() -- Line: 122
        -- upvalues: HudScale (copy)
        return math.max(HudScale.Scale, 0.01);
    end;

    local function classColour(p30) -- Line: 126
        -- upvalues: ClassData (copy), Color3_fromRGB_ret (copy)
        if p30 then
            p30 = ClassData[p30];
        end;

        local v31;

        if type(p30) == "table" then
            v31 = p30.Colour or p30.Color;
        else
            v31 = false;
        end;

        if typeof(v31) == "Color3" then
            return v31;
        end;

        return Color3_fromRGB_ret;
    end;

    local function nameColour(p32) -- Line: 135
        local v33, v34, v35 = p32:ToHSV();

        return Color3.fromHSV(v33, math.min(v34, 0.8), (math.max(v35, 0.88)));
    end;

    local function nameMarkup(p36) -- Line: 140
        -- upvalues: ClassData (copy), Color3_fromRGB_ret (copy), escape (copy), Color3_fromRGB_ret8 (copy), GuildRankMark (copy)
        local v37;

        if p36 then
            v37 = p36:GetAttribute("ChatClass");
        else
            v37 = p36;
        end;

        if v37 then
            v37 = ClassData[v37];
        end;

        local v38;

        if type(v37) == "table" then
            v38 = v37.Colour or v37.Color;
        else
            v38 = false;
        end;

        if typeof(v38) ~= "Color3" then
            v38 = Color3_fromRGB_ret;
        end;

        local v39, v40, v41 = v38:ToHSV();
        local Color3_fromHSV_ret = Color3.fromHSV(v39, math.min(v40, 0.8), (math.max(v41, 0.88)));
        local v42 = escape(p36 and (p36.DisplayName or "?") or "?");
        local v43;

        if p36 then
            v43 = p36:GetAttribute("GuildTag");
        else
            v43 = p36;
        end;

        local v44;

        if p36 then
            v44 = p36:GetAttribute("GuildTagColour");
        else
            v44 = p36;
        end;

        local v45 = typeof(v44) == "Color3" and v44 and v44 or Color3_fromRGB_ret8;
        local v46;

        if type(v43) == "string" then
            v46 = v43 ~= "";
        else
            v46 = false;
        end;

        local v47 = v46 and p36:GetAttribute("GuildRank") or nil;

        if not GuildRankMark.Size(v47) then
            v47 = nil;
        end;

        return (v46 and (string.format("<font family=\"%s\" weight=\"bold\" color=\"#%s\">[%s]</font>%s", "rbxassetid://12187606624", v45:ToHex(), escape(v43), v47 and string.rep(" ", 7) or " ") or "") or "") .. string.format("<font family=\"%s\" weight=\"bold\" color=\"#%s\">%s</font>", "rbxassetid://12187606624", Color3_fromHSV_ret:ToHex(), v42), v47, v46 and "[" .. v43 .. "]" or nil;
    end;

    local function tagWidth(p48) -- Line: 155
        -- upvalues: u9 (copy), Row (copy), TextService (copy)
        local v49 = u9[p48];

        if v49 then
            return v49;
        end;

        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = p48;
        GetTextBoundsParams.Font = Font.new("rbxassetid://12187606624", Enum.FontWeight.Bold);
        GetTextBoundsParams.Size = Row.Body.TextSize;
        GetTextBoundsParams.Width = 1000;
        local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);
        local v50 = success and math.ceil(result.X) or utf8.len(p48) * 10;
        u9[p48] = v50;

        return v50;
    end;

    local function setRowAlpha(u51, p52, p53) -- Line: 169
        -- upvalues: TweenInfo_new_ret (copy), TweenInfo_new_ret2 (copy), TweenService (copy)
        local Frame = u51.Frame;

        if p52 > 0 then
            Frame.Visible = true;
        end;

        u51.Alpha = p52;
        local v54 = p53 and TweenInfo.new(0) or ((u51.Shown or 0) <= p52 and TweenInfo_new_ret or TweenInfo_new_ret2);
        u51.Shown = p52;
        TweenService:Create(Frame.Body, v54, {
            TextTransparency = 1 - p52
        }):Play();
        TweenService:Create(Frame.Body.UIStroke, v54, {
            Transparency = 1 - p52 * 0.45
        }):Play();
        TweenService:Create(Frame.Backing, v54, {
            BackgroundTransparency = 1 - p52
        }):Play();

        if u51.Mark then
            TweenService:Create(u51.Mark, v54, {
                ImageTransparency = 1 - p52
            }):Play();
        end;

        local v55 = TweenService:Create(Frame.Rivet, v54, {
            ImageTransparency = 1 - p52
        });
        v55:Play();

        if p52 <= 0 then
            v55.Completed:Connect(function(p56) -- Line: 186
                -- upvalues: u51 (copy), Frame (copy)
                if p56 == Enum.PlaybackState.Completed and u51.Alpha <= 0 then
                    Frame.Visible = false;
                end;
            end);
        end;
    end;

    local function setRailAlpha(p57) -- Line: 194
        -- upvalues: u23 (ref), TweenInfo_new_ret (copy), TweenInfo_new_ret2 (copy), TweenService (copy), Cap (copy), Rail (copy)
        if p57 == u23 then
            return;
        end;

        local v58 = u23 < p57 and TweenInfo_new_ret or TweenInfo_new_ret2;
        u23 = p57;
        TweenService:Create(Cap, v58, {
            ImageTransparency = 1 - p57
        }):Play();

        for _, child in Rail:GetChildren() do
            if child:IsA("Frame") then
                TweenService:Create(child, v58, {
                    BackgroundTransparency = 1 - p57
                }):Play();
            end;
        end;
    end;

    local function maxScroll() -- Line: 206
        -- upvalues: Log (copy), Offset (copy)
        return math.max(0, Log.CanvasSize.Y.Offset - Offset);
    end;

    local function updateCanvas() -- Line: 210
        -- upvalues: u4 (copy), HudScale (copy), u5 (copy), Log (copy), Offset (copy), u14 (ref)
        local v59 = u4.AbsoluteContentSize.Y / math.max(HudScale.Scale, 0.01) + u5.PaddingTop.Offset + u5.PaddingBottom.Offset;
        local UDim2_fromOffset = UDim2.fromOffset;
        local math_ceil_ret = math.ceil(v59);
        Log.CanvasSize = UDim2_fromOffset(0, (math.max(Offset, math_ceil_ret)));

        if u14 then
            Log.CanvasPosition = Vector2.new(0, math.max(0, Log.CanvasSize.Y.Offset - Offset) * math.max(HudScale.Scale, 0.01));
        end;
    end;

    local function isActive() -- Line: 218
        -- upvalues: u12 (ref), u13 (ref), u26 (ref)
        return u12 or (u13 or u26);
    end;

    local u60 = {};

    local function picking() -- Line: 224
        -- upvalues: u60 (copy)
        for _, v in u60 do
            if v.Parent and v.Visible then
                return true;
            end;
        end;

        return false;
    end;

    local function refresh(p61) -- Line: 233
        -- upvalues: u12 (ref), u13 (ref), u26 (ref), u15 (ref), u7 (copy), u10 (copy), u11 (ref), u8 (copy), setRowAlpha (copy), setRailAlpha (copy), ScreenScale (copy), u60 (copy), ChatUI (ref), DisplayOrder (copy), Root (copy), Input (copy), u21 (ref), Opener (copy), u22 (ref), Log (copy), u14 (ref), updateCanvas (copy)
        local v62 = u12 or (u13 or u26);
        local v63 = os.clock() - u15 < u7;
        local v64 = 0;

        for i = #u10, 1, -1 do
            local v65 = u10[i];
            local v66 = 0;

            if u11 == "All" or v65.Lane == u11 then
                v64 = v64 + 1;

                if v62 then
                    v66 = 1;
                elseif v63 and v64 <= #u8 then
                    v66 = u8[v64];
                end;
            else
                v65.Frame.Visible = false;
                v65.Alpha = 0;
                v65.Shown = 0;
            end;

            local v67;

            if v66 == v65.Alpha then
                v67 = i;
            else
                setRowAlpha(v65, v66, p61);
                v67 = i;
            end;
        end;

        setRailAlpha(v62 and 1 or (v63 and v64 > 0 and 0.35 or 0));
        local v68;

        if v62 then
            v68 = v62;
        else
            v68 = ScreenScale.IsTouch();

            if not v68 then
                v68 = false;

                for _, v in u60 do
                    if v.Parent and v.Visible then
                        v68 = true;
                        break;
                    end;
                end;
            end;
        end;

        ChatUI.DisplayOrder = v68 and DisplayOrder + 20 or DisplayOrder;
        Root.Interactable = v62 or not v68;
        local v69;

        if v62 then
            v69 = u21;
        else
            v69 = v62;
        end;

        Input.Visible = v69;
        Opener.Visible = not v62 and u21 and not u22;
        Log.ScrollingEnabled = v62;

        if not v62 then
            u14 = true;
        end;

        updateCanvas();
    end;

    local function fitRow(p70) -- Line: 269
        -- upvalues: HudScale (copy)
        if p70.Fitting then
            return;
        end;

        p70.Fitting = true;
        local Frame = p70.Frame;
        local Body = Frame.Body;
        Body.Size = UDim2.fromOffset(336, 2000);
        local v71 = Body.TextBounds / math.max(HudScale.Scale, 0.01);
        local v72 = math.ceil(v71.X) + 2;
        local v73 = math.ceil(v71.Y) + 2;
        Body.Size = UDim2.fromOffset(v72, v73);
        Frame.Size = UDim2.fromOffset(v72 + 50, v73 + 6);
        p70.Fitting = false;
    end;

    local function addRow(p74, p75, p76, p77) -- Line: 283
        -- upvalues: u16 (ref), Row (copy), Font_new_ret (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret5 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret4 (copy), Log (copy), fitRow (copy), u10 (copy), u15 (ref), refresh (copy)
        u16 = u16 + 1;
        local v78 = Row:Clone();
        v78.LayoutOrder = u16;
        v78.Visible = false;
        local Body = v78.Body;
        Body.Text = p74;
        Body.TextTransparency = 1;
        Body.UIStroke.Transparency = 1;
        v78.Backing.BackgroundTransparency = 1;
        v78.Rivet.ImageTransparency = 1;

        if p75 == "System" then
            Body.FontFace = Font_new_ret;
            Body.TextSize = 16;
            Body.TextColor3 = Color3_fromRGB_ret9;
            v78.Rivet.Image = "rbxassetid://75060498178949";
            v78.Rivet.Size = UDim2.fromOffset(14, 14);
            v78.Rivet.Position = UDim2.new(1, 10, 0, 7);
            v78.Rivet.ImageColor3 = Color3_fromRGB_ret;
        else
            Body.TextColor3 = p75 == "Whisper" and Color3_fromRGB_ret6 or p77 == "Party" and Color3_fromRGB_ret5 or (p77 == "Guild" and Color3_fromRGB_ret7 or Color3_fromRGB_ret4);
            v78.Rivet.ImageColor3 = p76 or Color3_fromRGB_ret;
        end;

        local u79 = {
            Alpha = 0,
            Shown = 0,
            Frame = v78,
            Lane = p77
        };
        v78.Parent = Log;
        fitRow(u79);
        Body:GetPropertyChangedSignal("TextBounds"):Connect(function() -- Line: 309
            -- upvalues: fitRow (ref), u79 (copy)
            fitRow(u79);
        end);
        table.insert(u10, u79);

        while #u10 > 80 do
            table.remove(u10, 1).Frame:Destroy();
        end;

        u15 = os.clock();
        refresh();

        return u79;
    end;

    local function placeMark(p80, p81, p82) -- Line: 321
        -- upvalues: tagWidth (copy), GuildRankMark (copy)
        local Body = p80.Frame.Body;
        local Mark = Body:FindFirstChild("Mark");

        if not Mark then
            return;
        end;

        local v83 = tagWidth(p82) + 5;

        if not p80.Frame.Parent then
            return;
        end;

        local v84 = GuildRankMark.Apply(Mark, p81);

        if not v84 then
            return;
        end;

        local math_floor_ret = math.floor(Body.TextSize * Body.LineHeight + 0.5);
        Mark.Position = UDim2.fromOffset(v83, math.floor((math_floor_ret - v84.Y) / 2) + 1);
        Mark.ImageTransparency = 1 - (p80.Shown or 0);
        p80.Mark = Mark;
    end;

    local function addSystem(p85, p86) -- Line: 335
        -- upvalues: addRow (copy), escape (copy)
        addRow(escape(p85), "System", nil, p86);
    end;

    local function channelKind(p87) -- Line: 339
        -- upvalues: u18 (ref), u19 (ref)
        if not p87 then
            return "General";
        end;

        local Name = p87.Name;

        return Name == "RBXSystem" and "System" or ((p87 == u18 or string.match(Name, "^Party%d+$")) and "Party" or ((p87 == u19 or string.match(Name, "^Guild%w+$")) and "Guild" or (string.find(Name, "^RBXWhisper") and "Whisper" or "General")));
    end;

    local function paintTabs() -- Line: 371
        -- upvalues: Channels (copy), u11 (ref), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret11 (copy)
        for _, child in Channels:GetChildren() do
            if child:IsA("TextButton") then
                local v88 = child.Name == u11;
                local v89 = v88 and Color3_fromRGB_ret2 or Color3_fromRGB_ret3;
                child.Well:SetAttribute("Base", v89);
                child.Well.ImageColor3 = v89;
                child.Label.TextColor3 = v88 and Color3_fromRGB_ret10 or Color3_fromRGB_ret11;
                child.Label.FontFace = Font.new(child.Label.FontFace.Family, v88 and Enum.FontWeight.Bold or Enum.FontWeight.Regular);
            end;
        end;
    end;

    local function setTab(p90) -- Line: 384
        -- upvalues: u18 (ref), u19 (ref), u11 (ref), paintTabs (copy), u14 (ref), refresh (copy)
        u11 = p90 == "Party" and not u18 and "All" or (p90 == "Guild" and not u19 and "All" or p90);
        paintTabs();
        u14 = true;
        refresh(true);
    end;

    local function layoutInput() -- Line: 394
        -- upvalues: u18 (ref), u19 (ref), Channels (copy), Box (copy), u11 (ref), paintTabs (copy), u14 (ref), refresh (copy)
        local v91 = u18 ~= nil;
        local v92 = u19 ~= nil;
        Channels.Party.Visible = v91;
        Channels.Guild.Visible = v92;
        Channels.Visible = v91 or v92;
        local v93 = Channels.All.Size.X.Offset + (v91 and Channels.Party.Size.X.Offset - 2 or 0) + (v92 and Channels.Guild.Size.X.Offset - 2 or 0);
        Channels.Size = UDim2.fromOffset(v93, Channels.Size.Y.Offset);
        Box.Size = UDim2.new(1, (v91 or v92) and (-(58 + v93) or -66) or -66, 1, 0);

        if not ((v91 or u11 ~= "Party") and (v92 or u11 ~= "Guild")) then
            local v94 = "All";
            u11 = v94 == "Party" and not u18 and "All" or (v94 == "Guild" and not u19 and "All" or v94);
            paintTabs();
            u14 = true;
            refresh(true);
        end;
    end;

    local function findParty() -- Line: 408
        -- upvalues: TextChatService (copy), LocalPlayer (copy)
        local TextChannels = TextChatService:FindFirstChild("TextChannels");

        if not TextChannels then
            return nil;
        end;

        for _, child in TextChannels:GetChildren() do
            if child:IsA("TextChannel") and string.match(child.Name, "^Party%d+$") then
                local v95 = child;

                for _, child2 in child:GetChildren() do
                    if child2:IsA("TextSource") and child2.UserId == LocalPlayer.UserId then
                        return v95;
                    end;
                end;
            end;
        end;

        return nil;
    end;

    local function findGuild() -- Line: 423
        -- upvalues: TextChatService (copy), LocalPlayer (copy)
        local TextChannels = TextChatService:FindFirstChild("TextChannels");

        if not TextChannels then
            return nil;
        end;

        for _, child in TextChannels:GetChildren() do
            if child:IsA("TextChannel") and string.match(child.Name, "^Guild%w+$") then
                local v96 = child;

                for _, child2 in child:GetChildren() do
                    if child2:IsA("TextSource") and child2.UserId == LocalPlayer.UserId then
                        return v96;
                    end;
                end;
            end;
        end;

        return nil;
    end;

    local function watchGuild() -- Line: 438
        -- upvalues: findGuild (copy), u19 (ref), layoutInput (copy)
        local v97 = findGuild();

        if v97 == u19 then
            return;
        end;

        u19 = v97;
        layoutInput();
    end;

    local function sourceName(p98) -- Line: 445
        -- upvalues: Players (copy)
        local PlayerByUserId = Players:GetPlayerByUserId(p98.UserId);

        return PlayerByUserId and PlayerByUserId.DisplayName or p98.Name;
    end;

    local function watchParty() -- Line: 450
        -- upvalues: findParty (copy), u18 (ref), u20 (copy), LocalPlayer (copy), Players (copy), addRow (copy), escape (copy), watchParty (copy), layoutInput (copy)
        local v99 = findParty();

        if v99 == u18 then
            return;
        end;

        for _, v in u20 do
            v:Disconnect();
        end;

        table.clear(u20);
        u18 = v99;

        if v99 then
            table.insert(u20, v99.ChildAdded:Connect(function(p100) -- Line: 459
                -- upvalues: LocalPlayer (ref), Players (ref), addRow (ref), escape (ref)
                if p100:IsA("TextSource") and p100.UserId ~= LocalPlayer.UserId then
                    local PlayerByUserId = Players:GetPlayerByUserId(p100.UserId);
                    addRow(escape((PlayerByUserId and PlayerByUserId.DisplayName or p100.Name) .. " joined your party"), "System", nil, "Party");
                end;
            end));
            table.insert(u20, v99.ChildRemoved:Connect(function(p101) -- Line: 464
                -- upvalues: LocalPlayer (ref), watchParty (ref), Players (ref), addRow (ref), escape (ref)
                if not p101:IsA("TextSource") then
                    return;
                end;

                if p101.UserId == LocalPlayer.UserId then
                    task.defer(watchParty);

                    return;
                end;

                local PlayerByUserId = Players:GetPlayerByUserId(p101.UserId);
                addRow(escape((PlayerByUserId and PlayerByUserId.DisplayName or p101.Name) .. " left your party"), "System", nil, "Party");
            end));
        end;

        layoutInput();
    end;

    local function bindChannel(p102) -- Line: 476
        -- upvalues: LocalPlayer (copy), findGuild (copy), u19 (ref), layoutInput (copy), watchGuild (copy), watchParty (copy)
        if not p102:IsA("TextChannel") then
            return;
        end;

        if string.match(p102.Name, "^Guild%w+$") then
            p102.ChildAdded:Connect(function(p103) -- Line: 479
                -- upvalues: LocalPlayer (ref), findGuild (ref), u19 (ref), layoutInput (ref)
                if p103:IsA("TextSource") and p103.UserId == LocalPlayer.UserId then
                    local v104 = findGuild();

                    if v104 == u19 then
                        return;
                    end;

                    u19 = v104;
                    layoutInput();
                end;
            end);
            p102.ChildRemoved:Connect(function(p105) -- Line: 484
                -- upvalues: LocalPlayer (ref), watchGuild (ref)
                if p105:IsA("TextSource") and p105.UserId == LocalPlayer.UserId then
                    task.defer(watchGuild);
                end;
            end);

            return;
        end;

        if not string.match(p102.Name, "^Party%d+$") then
            return;
        end;

        p102.ChildAdded:Connect(function(p106) -- Line: 492
            -- upvalues: LocalPlayer (ref), watchParty (ref)
            if p106:IsA("TextSource") and p106.UserId == LocalPlayer.UserId then
                watchParty();
            end;
        end);
    end;

    local function send(p107) -- Line: 499
        -- upvalues: u10 (copy), u6 (copy), refresh (copy), u11 (ref), u18 (ref), u19 (ref), u17 (ref)
        local string_gsub_ret = string.gsub(p107, "^%s+", "");
        local string_gsub_ret2 = string.gsub(string_gsub_ret, "%s+$", "");

        if string_gsub_ret2 == "" then
            return;
        end;

        local string_lower_ret = string.lower(string_gsub_ret2);

        if string_lower_ret == "/clear" or string_lower_ret == "/cls" then
            for _, v in u10 do
                v.Frame:Destroy();
            end;

            table.clear(u10);
            u6:Play("Click");
            refresh(true);

            return;
        end;

        local u108 = u11 == "Party" and u18 or (u11 == "Guild" and u19 or u17);

        if not u108 then
            u6:Play("Denied");

            return;
        end;

        u6:Play("Click");
        task.spawn(function() -- Line: 519
            -- upvalues: u108 (copy), string_gsub_ret2 (ref), u6 (ref)
            local SendAsync = u108.SendAsync;
            local string_sub_ret = string.sub(string_gsub_ret2, 1, 200);

            if not pcall(SendAsync, u108, string_sub_ret) then
                u6:Play("Denied");
            end;
        end);
    end;

    local function focusBox() -- Line: 527
        -- upvalues: u21 (ref), Box (copy)
        if not u21 then
            return;
        end;

        Box:CaptureFocus();
    end;

    local function bindGate() -- Line: 539
        -- upvalues: PlayerGui (copy), ChatUI (ref), u12 (ref), Box (copy), u60 (copy), refresh (copy)
        local MainUI = PlayerGui:WaitForChild("MainUI", 60);

        if not (MainUI and MainUI:IsA("ScreenGui")) then
            return;
        end;

        local function apply() -- Line: 542
            -- upvalues: ChatUI (ref), MainUI (copy), u12 (ref), Box (ref)
            ChatUI.Enabled = MainUI.Enabled;

            if not MainUI.Enabled and u12 then
                Box:ReleaseFocus();
            end;
        end;

        MainUI:GetPropertyChangedSignal("Enabled"):Connect(apply);
        ChatUI.Enabled = MainUI.Enabled;

        if not MainUI.Enabled and u12 then
            Box:ReleaseFocus();
        end;

        local UI = MainUI:FindFirstChild("UI");

        for _, v in { "Voting", "Boons" } do
            local v109;

            if UI then
                v109 = UI:FindFirstChild(v);
            else
                v109 = UI;
            end;

            if v109 and v109:IsA("GuiObject") then
                table.insert(u60, v109);
                v109:GetPropertyChangedSignal("Visible"):Connect(function() -- Line: 555
                    -- upvalues: refresh (ref)
                    refresh();
                end);
            end;
        end;

        refresh();
    end;

    local function bindCanSend() -- Line: 577
        -- upvalues: u17 (ref), LocalPlayer (copy), u21 (ref), u12 (ref), Box (copy), refresh (copy)
        local u110 = u17:WaitForChild(LocalPlayer.Name, 30);

        if not (u110 and u110:IsA("TextSource")) then
            for _, child in u17:GetChildren() do
                if child:IsA("TextSource") and child.UserId == LocalPlayer.UserId then
                    u110 = child;
                end;
            end;
        end;

        if not u110 then
            return;
        end;

        local function v111() -- Line: 587
            -- upvalues: u21 (ref), u110 (ref), u12 (ref), Box (ref), refresh (ref)
            u21 = u110.CanSend;

            if not u21 and u12 then
                Box:ReleaseFocus();
            end;

            refresh(true);
        end;

        u110:GetPropertyChangedSignal("CanSend"):Connect(v111);
        u21 = u110.CanSend;

        if not u21 and u12 then
            Box:ReleaseFocus();
        end;

        refresh(true);
    end;

    (function() -- Line: 563, Name: hideDefault
        -- upvalues: TextChatService (copy)
        for _, v in { "ChatWindowConfiguration", "ChatInputBarConfiguration", "ChannelTabsConfiguration" } do
            local u112 = TextChatService:FindFirstChildOfClass(v);

            if u112 then
                u112.Enabled = false;
                u112:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 568
                    -- upvalues: u112 (copy)
                    if u112.Enabled then
                        u112.Enabled = false;
                    end;
                end);
            end;
        end;
    end)();
    task.spawn(function() -- Line: 599
        local StarterGui = game:GetService("StarterGui");

        for i = 1, 30 do
            pcall(StarterGui.SetCoreGuiEnabled, StarterGui, Enum.CoreGuiType.Chat, false);
            task.wait(2);
            local _ = i;
        end;
    end);
    local u113 = 0;

    local function scaleChat() -- Line: 532
        -- upvalues: workspace_CurrentCamera (copy), LocalPlayer (copy), ScreenScale (copy), HudScale (copy)
        local ViewportSize = workspace_CurrentCamera.ViewportSize;
        local v114 = tonumber(LocalPlayer:GetAttribute("SettingHudSize")) or 100;
        local v115 = ScreenScale.IsTouch() and 0.45 or 0.6;
        local math_min_ret = math.min(ViewportSize.X / 1920, ViewportSize.Y / 1080);
        HudScale.Scale = math.clamp(math_min_ret, v115, 1.25) * v114 / 100;
    end;

    local function onMessage(p116) -- Line: 349
        -- upvalues: channelKind (copy), addRow (copy), Players (copy), escape (copy), unescape (copy), ClassData (copy), Color3_fromRGB_ret (copy), nameMarkup (copy), placeMark (copy)
        if p116.Status ~= Enum.TextChatMessageStatus.Success then
            return;
        end;

        local v117 = channelKind(p116.TextChannel);
        local TextSource = p116.TextSource;

        if v117 == "System" or not TextSource then
            local string_gsub_ret = string.gsub(p116.Text or "", "<[^<>]->", "");

            if string_gsub_ret ~= "" then
                addRow(string_gsub_ret, "System", nil, (v117 == "Party" or v117 == "Guild") and v117 and v117 or nil);
            end;

            return;
        end;

        local PlayerByUserId = Players:GetPlayerByUserId(TextSource.UserId);
        local v118 = escape((unescape(p116.Text or "")));

        if v118 == "" then
            return;
        end;

        local v119;

        if PlayerByUserId then
            v119 = PlayerByUserId:GetAttribute("ChatClass");
        else
            v119 = PlayerByUserId;
        end;

        if v119 then
            v119 = ClassData[v119];
        end;

        local v120;

        if type(v119) == "table" then
            v120 = v119.Colour or v119.Color;
        else
            v120 = false;
        end;

        if typeof(v120) ~= "Color3" then
            v120 = Color3_fromRGB_ret;
        end;

        local v121, v122, v123 = nameMarkup(PlayerByUserId);
        local v124 = addRow(v121 .. "  " .. v118, v117, v120, (v117 == "Party" or v117 == "Guild") and v117 and v117 or nil);

        if v122 and v123 then
            task.spawn(placeMark, v124, v122, v123);
        end;
    end;

    for _, child in ChatUI.Sounds:GetChildren() do
        if child:IsA("Sound") and not child.SoundGroup then
            child.SoundGroup = SoundService:FindFirstChild("Interface");
        end;
    end;

    local ViewportSize = workspace_CurrentCamera.ViewportSize;
    local v125 = tonumber(LocalPlayer:GetAttribute("SettingHudSize")) or 100;
    local v126 = ScreenScale.IsTouch() and 0.45 or 0.6;
    local math_min_ret = math.min(ViewportSize.X / 1920, ViewportSize.Y / 1080);
    HudScale.Scale = math.clamp(math_min_ret, v126, 1.25) * v125 / 100;
    workspace_CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(scaleChat);
    LocalPlayer:GetAttributeChangedSignal("SettingHudSize"):Connect(scaleChat);
    ScreenScale.OnInputChanged(function() -- Line: 615
        -- upvalues: workspace_CurrentCamera (copy), LocalPlayer (copy), ScreenScale (copy), HudScale (copy), refresh (copy)
        local ViewportSize2 = workspace_CurrentCamera.ViewportSize;
        local v127 = tonumber(LocalPlayer:GetAttribute("SettingHudSize")) or 100;
        local v128 = ScreenScale.IsTouch() and 0.45 or 0.6;
        local math_min_ret2 = math.min(ViewportSize2.X / 1920, ViewportSize2.Y / 1080);
        HudScale.Scale = math.clamp(math_min_ret2, v128, 1.25) * v127 / 100;
        refresh();
    end);
    HudScale:GetPropertyChangedSignal("Scale"):Connect(function() -- Line: 619
        -- upvalues: u10 (copy), fitRow (copy), updateCanvas (copy)
        for _, v in u10 do
            fitRow(v);
        end;

        updateCanvas();
    end);
    u4:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(updateCanvas);
    Log:GetPropertyChangedSignal("CanvasPosition"):Connect(function() -- Line: 627
        -- upvalues: u12 (ref), u13 (ref), u26 (ref), u14 (ref), Log (copy), HudScale (copy), Offset (copy)
        if u12 or (u13 or u26) then
            u14 = Log.CanvasPosition.Y / math.max(HudScale.Scale, 0.01) >= math.max(0, Log.CanvasSize.Y.Offset - Offset) - 4;
        end;
    end);
    Root.MouseEnter:Connect(function() -- Line: 633
        -- upvalues: ScreenScale (copy), u23 (ref), u12 (ref), u13 (ref), refresh (copy)
        if ScreenScale.IsTouch() then
            return;
        end;

        if u23 > 0 or u12 then
            u13 = true;
            refresh();
        end;
    end);
    Root.MouseLeave:Connect(function() -- Line: 640
        -- upvalues: u13 (ref), refresh (copy)
        u13 = false;
        task.delay(0.2, function() -- Line: 642
            -- upvalues: u13 (ref), refresh (ref)
            if not u13 then
                refresh();
            end;
        end);
    end);
    local AnchorPoint = Root.AnchorPoint;
    local Position = Root.Position;
    local u129 = false;

    local function liftForKeyboard(p130) -- Line: 652
        -- upvalues: u129 (ref), Root (copy), AnchorPoint (copy), Position (copy)
        if p130 == u129 then
            return;
        end;

        u129 = p130;

        if not p130 then
            Root.AnchorPoint = AnchorPoint;
            Root.Position = Position;

            return;
        end;

        local Height = game:GetService("GuiService").TopbarInset.Height;
        Root.AnchorPoint = Vector2.new(1, 0);
        Root.Position = UDim2.new(1, -14, 0, math.max(Height, 0) + 8);
    end;

    Box:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 665
        -- upvalues: u24 (ref), Box (copy), u25 (ref)
        if os.clock() - u24 >= 0.4 or Box.Text ~= u25 .. "/" and Box.Text ~= "/" .. u25 then
            if #Box.Text > 200 then
                Box.Text = string.sub(Box.Text, 1, 200);
            end;

            return;
        end;

        u24 = 0;
        Box.Text = u25;
        Box.CursorPosition = #u25 + 1;
    end);
    Box.Focused:Connect(function() -- Line: 676
        -- upvalues: u12 (ref), UserInputService (copy), liftForKeyboard (copy), u6 (copy), refresh (copy)
        u12 = true;

        if UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled then
            liftForKeyboard(true);
        end;

        u6:Play("Focus");
        refresh();
    end);
    Box.FocusLost:Connect(function(p131) -- Line: 684
        -- upvalues: send (copy), Box (copy), u12 (ref), u26 (ref), u129 (ref), Root (copy), AnchorPoint (copy), Position (copy), refresh (copy)
        if p131 then
            send(Box.Text);
            Box.Text = "";
        end;

        task.delay(0.15, function() -- Line: 689
            -- upvalues: Box (ref), u12 (ref), u26 (ref), u129 (ref), Root (ref), AnchorPoint (ref), Position (ref), refresh (ref)
            if not Box:IsFocused() then
                u12 = false;
                u26 = false;

                if u129 ~= false then
                    u129 = false;
                    Root.AnchorPoint = AnchorPoint;
                    Root.Position = Position;
                end;

                refresh();
            end;
        end);
    end);
    UserInputService.InputBegan:Connect(function(p132, p133) -- Line: 699
        -- upvalues: ChatUI (ref), Box (copy), u24 (ref), u25 (ref), focusBox (copy)
        if p133 or (not ChatUI.Enabled or Box:IsFocused()) then
            return;
        end;

        if p132.KeyCode == Enum.KeyCode.Slash then
            u24 = os.clock();
            u25 = Box.Text;
            task.defer(focusBox);
        end;
    end);

    for _, child in Channels:GetChildren() do
        if child:IsA("TextButton") then
            u6:Attach(child, {
                Scale = 1.06,
                Frames = { child.Well },

                OnPress = function() -- Line: 710, Name: OnPress
                    -- upvalues: child (copy), u18 (ref), u19 (ref), u11 (ref), paintTabs (copy), u14 (ref), refresh (copy), focusBox (copy)
                    local Name = child.Name;
                    u11 = Name == "Party" and not u18 and "All" or (Name == "Guild" and not u19 and "All" or Name);
                    paintTabs();
                    u14 = true;
                    refresh(true);
                    task.defer(focusBox);
                end
            });
        end;
    end;

    local function openTouch() -- Line: 716
        -- upvalues: u21 (ref), u26 (ref), u113 (ref), refresh (copy), Box (copy)
        if not u21 then
            return;
        end;

        u26 = true;
        u113 = os.clock();
        refresh();
        task.delay(0.12, function() -- Line: 721
            -- upvalues: u26 (ref), Box (ref), u21 (ref)
            if u26 and not Box:IsFocused() then
                if not u21 then
                    return;
                end;

                Box:CaptureFocus();
            end;
        end);
    end;

    local function openChat() -- Line: 728
        -- upvalues: UserInputService (copy), u21 (ref), u26 (ref), u113 (ref), refresh (copy), Box (copy)
        if not UserInputService.TouchEnabled or UserInputService.KeyboardEnabled then
            if not u21 then
                return;
            end;

            Box:CaptureFocus();

            return;
        end;

        if not u21 then
            return;
        end;

        u26 = true;
        u113 = os.clock();
        refresh();
        task.delay(0.12, function() -- Line: 721
            -- upvalues: u26 (ref), Box (ref), u21 (ref)
            if u26 and not Box:IsFocused() then
                if not u21 then
                    return;
                end;

                Box:CaptureFocus();
            end;
        end);
    end;

    UserInputService.InputBegan:Connect(function(p134, p135) -- Line: 736
        -- upvalues: u26 (ref), Box (copy), u113 (ref), refresh (copy)
        if p135 or (p134.UserInputType ~= Enum.UserInputType.Touch or (not u26 or Box:IsFocused())) then
            return;
        end;

        if os.clock() - u113 < 0.6 then
            return;
        end;

        u26 = false;
        refresh();
    end);
    (function() -- Line: 743, Name: liftOpener
        -- upvalues: DisplayOrder (copy), Opener (copy), PlayerGui (copy), ScreenScale (copy), u22 (ref), refresh (copy), UserInputService (copy), LocalPlayer (copy), ChatUI (ref)
        local GuiService = game:GetService("GuiService");
        local ScreenGui = Instance.new("ScreenGui");
        ScreenGui.Name = "ChatOpener";
        ScreenGui.IgnoreGuiInset = true;
        ScreenGui.ScreenInsets = Enum.ScreenInsets.None;
        ScreenGui.ResetOnSpawn = false;
        ScreenGui.DisplayOrder = DisplayOrder + 40;
        Opener.AnchorPoint = Vector2.new(0, 0.5);
        Opener.Parent = ScreenGui;
        local u136 = setmetatable({}, {
            __mode = "k"
        });

        local function track(p137) -- Line: 756
            -- upvalues: u136 (copy)
            if p137:IsA("GuiButton") and p137.Name == "Close" then
                u136[p137] = true;
            end;
        end;

        for _, descendant in PlayerGui:GetDescendants() do
            if descendant:IsA("GuiButton") and descendant.Name == "Close" then
                u136[descendant] = true;
            end;
        end;

        PlayerGui.DescendantAdded:Connect(track);

        local function onScreen(p138) -- Line: 765
            while p138 and not p138:IsA("LayerCollector") do
                if p138:IsA("GuiObject") and not p138.Visible then
                    return false;
                end;

                p138 = p138.Parent;
            end;

            local v139;

            if p138 == nil then
                v139 = false;
            else
                v139 = p138:IsA("ScreenGui") and p138.Enabled;
            end;

            return v139;
        end;

        local u140 = nil;

        local function settle() -- Line: 776
            -- upvalues: u140 (ref), GuiService (copy), u136 (copy), onScreen (copy), Opener (ref)
            if not u140 then
                return;
            end;

            local GuiInset = GuiService:GetGuiInset();
            local X = u140.X;
            local Size = u140.Size;
            local v141 = u140.Y - Size / 2 - GuiInset.Y;
            local v142 = u140.Y + Size / 2 - GuiInset.Y;

            for i = 1, 4 do
                local v143 = X - Size - GuiInset.X;
                local v144 = X - GuiInset.X;
                local _ = i;
                local v145 = nil;

                for i2 in u136 do
                    if i2.Parent and onScreen(i2) then
                        local AbsolutePosition = i2.AbsolutePosition;
                        local AbsoluteSize = i2.AbsoluteSize;

                        if AbsoluteSize.X > 0 and (AbsolutePosition.X < v144 + 4 and (AbsolutePosition.X + AbsoluteSize.X > v143 - 4 and (AbsolutePosition.Y < v142 + 4 and (AbsolutePosition.Y + AbsoluteSize.Y > v141 - 4 and (not v145 or AbsolutePosition.X < v145.AbsolutePosition.X))))) then
                            v145 = i2;
                        end;
                    end;
                end;

                if not v145 then
                    break;
                end;

                X = v145.AbsolutePosition.X + GuiInset.X - 8;
            end;

            local UDim2_fromOffset_ret = UDim2.fromOffset(X, u140.Y);

            if Opener.Position ~= UDim2_fromOffset_ret then
                Opener.Position = UDim2_fromOffset_ret;
            end;
        end;

        local u146 = setmetatable({}, {
            __mode = "k"
        });

        local function trackCover(p147) -- Line: 808
            -- upvalues: u146 (copy)
            if p147:IsA("GuiObject") and p147:GetAttribute("HidesChat") == true then
                u146[p147] = true;
            end;
        end;

        for _, descendant in PlayerGui:GetDescendants() do
            if descendant:IsA("GuiObject") and descendant:GetAttribute("HidesChat") == true then
                u146[descendant] = true;
            end;
        end;

        PlayerGui.DescendantAdded:Connect(trackCover);

        local function isCovered() -- Line: 817
            -- upvalues: ScreenScale (ref), u146 (copy), onScreen (copy)
            if not ScreenScale.IsTouch() then
                return false;
            end;

            for i in u146 do
                if i.Parent and onScreen(i) then
                    return true;
                end;
            end;

            return false;
        end;

        task.spawn(function() -- Line: 828
            -- upvalues: settle (copy), isCovered (copy), u22 (ref), refresh (ref)
            while true do
                local v148;

                repeat
                    task.wait(0.2);
                    settle();
                    v148 = isCovered();
                until v148 ~= u22;

                u22 = v148;
                refresh();
            end;
        end);

        local function place() -- Line: 839
            -- upvalues: GuiService (copy), Opener (ref), UserInputService (ref), u140 (ref), settle (copy), LocalPlayer (ref)
            local TopbarInset = GuiService.TopbarInset;
            local v149 = TopbarInset.Height > 0 and (TopbarInset.Height or 58) or 58;
            local math_clamp_ret = math.clamp(v149 - 14, 32, 48);
            Opener.Size = UDim2.fromOffset(math_clamp_ret, math_clamp_ret);

            if UserInputService.TouchEnabled and (not UserInputService.KeyboardEnabled and TopbarInset.Width > 0) then
                Opener.AnchorPoint = Vector2.new(1, 0.5);
                u140 = {
                    X = TopbarInset.Max.X - 8,
                    Y = TopbarInset.Min.Y + v149 / 2,
                    Size = math_clamp_ret
                };
                Opener.Position = UDim2.fromOffset(u140.X, u140.Y);
                settle();
                LocalPlayer:SetAttribute("TopbarReserve", 0);

                return;
            end;

            u140 = nil;
            local v150 = TopbarInset.Width > 0 and (TopbarInset.Min.X or 0) or 0;
            Opener.AnchorPoint = Vector2.new(0, 0.5);
            Opener.Position = UDim2.fromOffset(v150 + 6, TopbarInset.Min.Y + v149 / 2);
            LocalPlayer:SetAttribute("TopbarReserve", math_clamp_ret + 10);
        end;

        GuiService:GetPropertyChangedSignal("TopbarInset"):Connect(place);
        place();
        ScreenGui.Enabled = ChatUI.Enabled;
        ChatUI:GetPropertyChangedSignal("Enabled"):Connect(function() -- Line: 863
            -- upvalues: ScreenGui (copy), ChatUI (ref)
            ScreenGui.Enabled = ChatUI.Enabled;
        end);
        ScreenGui.Parent = PlayerGui;
    end)();
    u6:Attach(Opener, {
        Scale = 1.06,
        Frames = { Opener.Well },
        OnPress = openChat
    });
    task.spawn(bindGate);
    paintTabs();
    layoutInput();
    refresh(true);
    local TextChannels = TextChatService:WaitForChild("TextChannels");
    u17 = TextChannels:WaitForChild("RBXGeneral");

    for _, child in TextChannels:GetChildren() do
        bindChannel(child);
    end;

    TextChannels.ChildAdded:Connect(function(p151) -- Line: 882
        -- upvalues: bindChannel (copy), watchParty (copy), findGuild (copy), u19 (ref), layoutInput (copy)
        bindChannel(p151);
        watchParty();
        local v152 = findGuild();

        if v152 == u19 then
            return;
        end;

        u19 = v152;
        layoutInput();
    end);
    TextChannels.ChildRemoved:Connect(function() -- Line: 887
        -- upvalues: watchParty (copy), watchGuild (copy)
        task.defer(watchParty);
        task.defer(watchGuild);
    end);
    watchParty();
    local v153 = findGuild();

    if v153 ~= u19 then
        u19 = v153;
        layoutInput();
    end;

    TextChatService.MessageReceived:Connect(onMessage);
    task.spawn(bindCanSend);

    while true do
        repeat
            task.wait(0.5);
        until not (u12 or (u13 or u26) or (u23 <= 0 or u7 > os.clock() - u15));

        refresh();
    end;
end;

return u1.new();