-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new() -- Line: 4
    -- upvalues: u1 (copy)
    local v2 = setmetatable({}, u1);
    v2.Name = "AnnouncementHandler";
    task.spawn(v2.Start, v2);

    return v2;
end;

function u1.Start(p3) -- Line: 13
    local Players = game:GetService("Players");
    local ReplicatedStorage = game:GetService("ReplicatedStorage");
    local TweenService = game:GetService("TweenService");
    local TextService = game:GetService("TextService");
    local SoundService = game:GetService("SoundService");
    local AnnouncementUI = Players.LocalPlayer:WaitForChild("PlayerGui"):WaitForChild("AnnouncementUI", (1 / 0));
    local Sounds = AnnouncementUI:WaitForChild("Sounds");
    local AnnounceEvent = ReplicatedStorage:WaitForChild("AnnounceEvent");
    local ScreenScale = require(ReplicatedStorage:WaitForChild("ScreenScale"));
    local u4 = {};
    local u5 = {};
    local u6 = false;
    local u7 = {};
    local u8 = {
        Frame = "BackgroundTransparency",
        ImageLabel = "ImageTransparency",
        TextLabel = "TextTransparency",
        UIStroke = "Transparency"
    };

    local function playSound(p9) -- Line: 40
        -- upvalues: Sounds (copy), SoundService (copy)
        local v10 = Sounds:FindFirstChild(p9);

        if not v10 then
            return;
        end;

        local u11 = v10:Clone();
        u11.SoundGroup = SoundService:FindFirstChild("Interface");
        u11.Parent = Sounds;
        u11:Play();
        u11.Ended:Once(function() -- Line: 49
            -- upvalues: u11 (copy)
            u11:Destroy();
        end);
        task.delay(12, function() -- Line: 52
            -- upvalues: u11 (copy)
            if u11.Parent then
                u11:Destroy();
            end;
        end);
    end;

    local function tween(p12, p13, p14, p15, p16) -- Line: 59
        -- upvalues: TweenService (copy)
        local v17 = TweenService:Create(p12, TweenInfo.new(p13, p15 or Enum.EasingStyle.Quint, p16 or Enum.EasingDirection.Out), p14);
        v17:Play();

        return v17;
    end;

    local function setAlpha(p18, p19) -- Line: 65
        for _, v in p18 do
            v[1][v[2]] = 1 - (1 - v[3]) * p19;
        end;
    end;

    local function fadeList(u20, p21, u22, p23, p24, p25) -- Line: 71
        -- upvalues: TweenService (copy)
        local NumberValue = Instance.new("NumberValue");
        NumberValue.Value = p21;

        for _, v in u20 do
            v[1][v[2]] = 1 - (1 - v[3]) * p21;
        end;

        NumberValue.Changed:Connect(function(p26) -- Line: 75
            -- upvalues: u20 (copy)
            for _, v in u20 do
                v[1][v[2]] = 1 - (1 - v[3]) * p26;
            end;
        end);
        local v27 = TweenService:Create(NumberValue, TweenInfo.new(p23, p24 or Enum.EasingStyle.Quint, p25 or Enum.EasingDirection.Out), {
            Value = u22
        });
        v27:Play();
        v27.Completed:Once(function() -- Line: 79
            -- upvalues: u20 (copy), u22 (copy), NumberValue (copy)
            local v28 = u22;

            for _, v in u20 do
                v[1][v[2]] = 1 - (1 - v[3]) * v28;
            end;

            NumberValue:Destroy();
        end);

        return v27;
    end;

    local function capture(p29) -- Line: 86
        -- upvalues: u7 (copy), u8 (copy)
        if u7[p29] then
            return u7[p29];
        end;

        local Content = p29:WaitForChild("Content");
        local v30 = {
            Body = {},
            Content = {},
            Rails = {},
            Sheets = {},
            Height = p29.Size.Y.Offset
        };

        for _, descendant in p29:GetDescendants() do
            local v31 = u8[descendant.ClassName];

            if v31 and descendant.Name ~= "Flash" then
                local v32 = descendant:IsDescendantOf(Content) and v30.Content or v30.Body;
                table.insert(v32, { descendant, v31, descendant[v31] });
            end;
        end;

        for _, child in p29.Rails:GetChildren() do
            if child:IsA("Frame") then
                table.insert(v30.Rails, { child, child.Size });
            end;
        end;

        for _, v in { "Fill", "Hatch", "Tint" } do
            local v33 = p29:FindFirstChild(v);

            if v33 then
                table.insert(v30.Sheets, v33);
            end;
        end;

        u7[p29] = v30;

        return v30;
    end;

    local function measure(p34, p35, p36) -- Line: 114
        -- upvalues: TextService (copy)
        local GetTextBoundsParams = Instance.new("GetTextBoundsParams");
        GetTextBoundsParams.Text = p35;
        GetTextBoundsParams.Font = p34.FontFace;
        GetTextBoundsParams.Size = p34.TextSize;
        GetTextBoundsParams.Width = p36;
        local success, result = pcall(TextService.GetTextBoundsAsync, TextService, GetTextBoundsParams);

        if success then
            return math.ceil(result.X) + 4, math.ceil(result.Y) + 2;
        end;

        return p36, p34.TextSize * 2;
    end;

    local function fit(p37, p38, p39) -- Line: 127
        -- upvalues: measure (copy)
        local Text = p37.Content.Text;
        local Sender = Text.Sender;
        local Message = Text.Message;
        Sender.Text = p39.Sender;
        Message.Text = p39.Text;
        local v40, v41 = measure(Sender, p39.Sender, 1000);
        local v42, v43 = measure(Message, p39.Text, 820);
        local math_max_ret = math.max(v41, Sender.TextSize + 4);
        Sender.Size = UDim2.new(1, 0, 0, math_max_ret);
        Message.Position = UDim2.fromOffset(0, math_max_ret);
        Message.Size = UDim2.new(1, 0, 0, v43);
        Text.Size = UDim2.fromOffset(math.max(v40, v42), math_max_ret + v43);
        p37.Size = UDim2.fromOffset(p37.Size.X.Offset, (math.max(p38.Height, math_max_ret + v43 + 44)));
    end;

    local function viewScale() -- Line: 142
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v44 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1920, 1080);
        local math_min_ret = math.min(v44.X / 1920, v44.Y / 1080);

        return math.clamp(math_min_ret, 0.55, 1.25);
    end;

    local function show(p45) -- Line: 148
        -- upvalues: AnnouncementUI (copy), capture (copy), fit (copy), ScreenScale (copy), playSound (copy), fadeList (copy), TweenService (copy)
        local v46 = p45.Kind == "Global";
        local u47 = AnnouncementUI:WaitForChild(v46 and "Global" or "Server");
        local v48 = capture(u47);
        local Content = u47.Content;
        local Medal = Content.Medal;
        local Flash = u47:FindFirstChild("Flash");
        local Glow = u47:FindFirstChild("Glow");
        fit(u47, v48, p45);
        local Scale = u47.Scale;
        local Fit = ScreenScale.Fit;
        local workspace_CurrentCamera = workspace.CurrentCamera;
        local v49 = workspace_CurrentCamera and workspace_CurrentCamera.ViewportSize or Vector2.new(1920, 1080);
        local math_min_ret = math.min(v49.X / 1920, v49.Y / 1080);
        Scale.Scale = Fit(u47, (math.clamp(math_min_ret, 0.55, 1.25)));

        for _, v in v48.Body do
            v[1][v[2]] = 1 - (1 - v[3]) * 0;
        end;

        for _, v in v48.Content do
            v[1][v[2]] = 1 - (1 - v[3]) * 0;
        end;

        for _, v in v48.Rails do
            v[1].Size = UDim2.new(0, 0, v[2].Y.Scale, v[2].Y.Offset);
        end;

        for _, v in v48.Sheets do
            v.Size = UDim2.fromScale(1, 0.08);
        end;

        Medal.Pop.Scale = 0.55;
        Content.Position = UDim2.fromOffset(0, 10);
        u47.Visible = true;
        playSound(v46 and "Global" or "Horn");
        fadeList(v48.Body, 0, 1, 0.35);

        for _, v in v48.Rails do
            local v50 = {
                Size = v[2]
            };
            TweenService:Create(v[1], TweenInfo.new(0.5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), v50):Play();
        end;

        for _, v in v48.Sheets do
            local v51 = {
                Size = UDim2.fromScale(1, 1)
            };
            TweenService:Create(v, TweenInfo.new(0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), v51):Play();
        end;

        local u52 = nil;

        if v46 then
            if Flash then
                Flash.BackgroundTransparency = 0.4;
                TweenService:Create(Flash, TweenInfo.new(0.7, Enum.EasingStyle.Quad or Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    BackgroundTransparency = 1
                }):Play();
            end;

            if Glow then
                task.delay(0.35, function() -- Line: 187
                    -- upvalues: u47 (copy), u52 (ref), TweenService (ref), Glow (copy)
                    if u47.Visible then
                        u52 = TweenService:Create(Glow, TweenInfo.new(1.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                            ImageTransparency = 0.6
                        });
                        u52:Play();
                    end;
                end);
            end;

            task.delay(1.2, function() -- Line: 194
                -- upvalues: u47 (copy), Medal (copy), TweenService (ref), Flash (copy)
                if not u47.Visible then
                    return;
                end;

                Medal.Pop.Scale = 1.14;
                TweenService:Create(Medal.Pop, TweenInfo.new(0.45, Enum.EasingStyle.Back or Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    Scale = 1
                }):Play();

                if Flash then
                    Flash.BackgroundTransparency = 0.6;
                    TweenService:Create(Flash, TweenInfo.new(0.6, Enum.EasingStyle.Quad or Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                        BackgroundTransparency = 1
                    }):Play();
                end;
            end);
        end;

        task.wait(0.16);
        fadeList(v48.Content, 0, 1, 0.3);
        local v53 = {
            Position = UDim2.fromOffset(0, 0)
        };
        TweenService:Create(Content, TweenInfo.new(0.38, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), v53):Play();
        TweenService:Create(Medal.Pop, TweenInfo.new(0.45, Enum.EasingStyle.Back or Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
            Scale = 1
        }):Play();
        local v54 = utf8.len(p45.Text) or #p45.Text;
        task.wait(math.clamp(4.5 + v54 / 15, 6, 13) + (v46 and 1.5 or 0));

        if u52 then
            u52:Cancel();
        end;

        playSound("Close");
        fadeList(v48.Content, 1, 0, 0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        task.wait(0.12);

        for _, v in v48.Rails do
            local v55 = v[1];
            local v56 = {
                Size = UDim2.new(0, 0, v[2].Y.Scale, v[2].Y.Offset)
            };
            TweenService:Create(v55, TweenInfo.new(0.38, Enum.EasingStyle.Quint or Enum.EasingStyle.Quint, Enum.EasingDirection.In or Enum.EasingDirection.Out), v56):Play();
        end;

        for _, v in v48.Sheets do
            local v57 = {
                Size = UDim2.fromScale(1, 0.08)
            };
            TweenService:Create(v, TweenInfo.new(0.34, Enum.EasingStyle.Quint or Enum.EasingStyle.Quint, Enum.EasingDirection.In or Enum.EasingDirection.Out), v57):Play();
        end;

        fadeList(v48.Body, 1, 0, 0.38, Enum.EasingStyle.Quad, Enum.EasingDirection.In);
        task.wait(0.42);
        u47.Visible = false;
    end;

    local function pump() -- Line: 232
        -- upvalues: u6 (ref), u4 (copy), show (copy), AnnouncementUI (copy)
        if u6 then
            return;
        end;

        u6 = true;

        while #u4 > 0 do
            local table_remove_ret = table.remove(u4, 1);
            local success, result = pcall(show, table_remove_ret);

            if not success then
                warn("Announcement failed: " .. tostring(result));

                for _, child in AnnouncementUI:GetChildren() do
                    if child:IsA("GuiObject") then
                        child.Visible = false;
                    end;
                end;
            end;

            task.wait(0.25);
        end;

        u6 = false;
    end;

    AnnounceEvent.OnClientEvent:Connect(function(p58) -- Line: 253
        -- upvalues: u5 (copy), u4 (copy), pump (copy)
        if type(p58) ~= "table" or (type(p58.Text) ~= "string" or (type(p58.Id) ~= "string" or u5[p58.Id])) then
            return;
        end;

        u5[p58.Id] = true;
        local v59 = {
            Id = p58.Id,
            Kind = p58.Kind == "Global" and "Global" or "Server",
            Sender = type(p58.Sender) == "string" and (p58.Sender or "") or "",
            Text = p58.Text
        };
        table.insert(u4, v59);
        task.spawn(pump);
    end);
end;

return u1.new();