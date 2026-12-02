-- Decompiled with Potassium's decompiler.

local TweenService = game:GetService("TweenService");
local UserInputService = game:GetService("UserInputService");
local GuiService = game:GetService("GuiService");
local ReplicatedStorage = game:GetService("ReplicatedStorage");
local BestiaryData = require(ReplicatedStorage.Data.BestiaryData);
local PhoneLayout = require(ReplicatedStorage:WaitForChild("PhoneLayout"));
local UI = ReplicatedStorage.Storage.UI;
local Color3_fromRGB_ret = Color3.fromRGB(201, 192, 168);
local Color3_fromRGB_ret2 = Color3.fromRGB(150, 142, 124);
local Color3_fromRGB_ret3 = Color3.fromRGB(255, 196, 120);
local Color3_fromRGB_ret4 = Color3.fromRGB(244, 234, 210);
local Color3_fromRGB_ret5 = Color3.fromRGB(157, 148, 131);
local Color3_fromRGB_ret6 = Color3.fromRGB(125, 118, 106);
local Color3_fromRGB_ret7 = Color3.fromRGB(255, 212, 121);
local Color3_fromRGB_ret8 = Color3.fromRGB(255, 226, 160);
local Color3_fromRGB_ret9 = Color3.fromRGB(201, 164, 103);
local Color3_fromRGB_ret10 = Color3.fromRGB(216, 204, 176);
local Color3_fromRGB_ret11 = Color3.fromRGB(78, 72, 66);
local Color3_fromRGB_ret12 = Color3.fromRGB(214, 202, 176);
local Color3_fromRGB_ret13 = Color3.fromRGB(150, 142, 124);
local Color3_fromRGB_ret14 = Color3.fromRGB(190, 70, 60);
local Color3_new_ret = Color3.new(1, 1, 1);
local TweenInfo_new_ret = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret2 = TweenInfo.new(0.36, Enum.EasingStyle.Back, Enum.EasingDirection.Out);
local TweenInfo_new_ret3 = TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out);
local TweenInfo_new_ret4 = TweenInfo.new(1.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true);
local u1 = { "All", "Bosses" };
local u2 = {
    Notes = 2,
    Moves = 3,
    Spoils = 4,
    Bane = 5
};
local u3 = {
    Notes = "Grid",
    Moves = "List",
    Spoils = "List",
    Bane = "Open"
};
local u4 = {
    Notes = { "Field notes", "Studied" },
    Moves = { "How it fights", "Known" },
    Spoils = { "Spoils", "Hunted" },
    Bane = { "Bane", "+%d%% damage, %d%% less taken" }
};
local u5 = { "Name and lore", "Field notes", "Moves", "Spoils", "+%d%% damage, %d%% less taken" };
local u6 = {
    Basic = Color3.fromRGB(150, 142, 124),
    Active = Color3.fromRGB(201, 192, 168),
    Passive = Color3.fromRGB(176, 150, 226),
    Trait = Color3.fromRGB(226, 160, 112)
};
local u7 = {
    Basic = Color3.fromRGB(168, 160, 144),
    Active = Color3.fromRGB(143, 184, 255),
    Passive = Color3.fromRGB(196, 160, 255),
    Trait = Color3.fromRGB(255, 170, 120)
};
local u8 = {
    Always = Color3.fromRGB(168, 224, 138),
    Often = Color3.fromRGB(226, 214, 176),
    Sometimes = Color3.fromRGB(226, 178, 112),
    Rarely = Color3.fromRGB(196, 160, 255)
};
local u9 = {
    Health = Color3.fromRGB(255, 138, 122),
    Never = Color3.fromRGB(168, 224, 138),
    Can = Color3.fromRGB(255, 196, 120)
};
local u10 = {};
u10.__index = u10;

local function clear(p11) -- Line: 73
    for _, child in p11:GetChildren() do
        if not child:IsA("UIBase") then
            child:Destroy();
        end;
    end;
end;

local function percent(p12) -- Line: 81
    return math.round(p12 * 100);
end;

function u10.new(p13) -- Line: 85
    -- upvalues: u10 (copy)
    local v14 = setmetatable({}, u10);
    v14.Stage = p13.Stage;
    v14.FX = p13.FX;
    v14.Sounds = p13.Sounds;
    v14.GetKills = p13.Kills;
    v14.Tooltip = p13.Tooltip;
    v14.GetScale = p13.Scale;
    v14.Load = p13.Load;
    v14.Filter = "All";
    v14.Query = "";
    v14.Pick = nil;
    v14.Rows = {};
    v14.Zones = {};
    v14.IsOpen = false;
    v14:Setup();

    return v14;
end;

function u10.Play(p15, p16) -- Line: 104
    local v17 = p15.Sounds and p15.Sounds:FindFirstChild(p16);

    if v17 then
        v17:Play();
    end;
end;

function u10.SetBase(p18, p19, p20) -- Line: 111
    if p18.FX and p18.FX.SetBase then
        p18.FX:SetBase(p19, p20);

        return;
    end;

    p19:SetAttribute("Base", p20);
    p19.ImageColor3 = p20;
end;

function u10.Kills(p21) -- Line: 120
    local v22 = p21.GetKills and p21.GetKills();

    return type(v22) == "table" and v22 and v22 or {};
end;

function u10.Count(p23, p24) -- Line: 125
    local v25 = p23:Kills()[p24];

    return tonumber(v25) or 0;
end;

function u10.Setup(u26) -- Line: 129
    -- upvalues: u1 (copy), TweenService (copy), TweenInfo_new_ret3 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret (copy), BestiaryData (copy), u5 (copy), PhoneLayout (copy), TweenInfo_new_ret4 (copy)
    local Stage = u26.Stage;
    local FX = u26.FX;

    for _, v in u1 do
        local v27 = Stage.Filters[v];
        v27.Activated:Connect(function() -- Line: 134
            -- upvalues: u26 (copy), v (copy)
            if u26.Filter == v then
                return;
            end;

            u26.Filter = v;
            u26:Play("Tab");
            u26:RenderList();
        end);
        FX:Attach(v27, {
            Scale = 1.05,
            Frames = { v27.Frame }
        });
    end;

    local Search = Stage.Filters.Search;
    local Input = Search.Input;

    local function lightSearch(p28) -- Line: 144
        -- upvalues: TweenService (ref), Search (copy), TweenInfo_new_ret3 (ref), Color3_fromRGB_ret3 (ref), Color3_fromRGB_ret2 (ref)
        TweenService:Create(Search, TweenInfo_new_ret3, {
            ImageColor3 = p28 and Color3_fromRGB_ret3 or Color3_fromRGB_ret2
        }):Play();
        TweenService:Create(Search.Glow, TweenInfo_new_ret3, {
            ImageTransparency = p28 and 0.84 or 1
        }):Play();
        TweenService:Create(Search.Glyph, TweenInfo_new_ret3, {
            ImageColor3 = p28 and Color3_fromRGB_ret3 or Color3_fromRGB_ret2
        }):Play();
    end;

    Input:GetPropertyChangedSignal("Text"):Connect(function() -- Line: 149
        -- upvalues: Input (copy), u26 (copy)
        local string_lower_ret = string.lower(Input.Text);

        if string_lower_ret == u26.Query then
            return;
        end;

        u26.Query = string_lower_ret;

        if u26.IsOpen then
            u26:Play("Type");
            u26:RenderList();
        end;
    end);
    Input.Focused:Connect(function() -- Line: 158
        -- upvalues: lightSearch (copy)
        lightSearch(true);
    end);
    Input.FocusLost:Connect(function() -- Line: 161
        -- upvalues: lightSearch (copy)
        lightSearch(false);
    end);
    Search.MouseEnter:Connect(function() -- Line: 164
        -- upvalues: Input (copy), FX (copy), TweenService (ref), Search (copy), TweenInfo_new_ret3 (ref), Color3_fromRGB_ret (ref)
        if Input:IsFocused() then
            return;
        end;

        FX:Play("Hover");
        TweenService:Create(Search, TweenInfo_new_ret3, {
            ImageColor3 = Color3_fromRGB_ret
        }):Play();
    end);
    Search.MouseLeave:Connect(function() -- Line: 169
        -- upvalues: Input (copy), TweenService (ref), Search (copy), TweenInfo_new_ret3 (ref), Color3_fromRGB_ret2 (ref)
        if Input:IsFocused() then
            return;
        end;

        TweenService:Create(Search, TweenInfo_new_ret3, {
            ImageColor3 = Color3_fromRGB_ret2
        }):Play();
    end);

    if u26.Tooltip then
        u26.Tooltip(Stage.Counters.Recorded, function() -- Line: 174
            return "Recorded";
        end, function() -- Line: 176
            return "Kinds of foe you have slain at least once.";
        end);
        u26.Tooltip(Stage.Counters.Banes, function() -- Line: 179
            return "Banes";
        end, function() -- Line: 181
            -- upvalues: BestiaryData (ref)
            return string.format("Foes you have hunted down so often that you deal %d%% more damage to them and take %d%% less.", math.round(BestiaryData.Bane.Dealt * 100), (math.round(BestiaryData.Bane.Taken * 100)));
        end);

        for i = 1, 5 do
            u26.Tooltip(Stage.Stand.Track["Tier" .. i].Socket, function() -- Line: 186
                -- upvalues: BestiaryData (ref), i (copy)
                return BestiaryData.TierNames[i];
            end, function() -- Line: 188
                -- upvalues: BestiaryData (ref), u26 (copy), i (copy), u5 (ref)
                local v29 = BestiaryData.Thresholds(u26.Pick)[i];
                local v30 = i == 5 and string.format(u5[5], math.round(BestiaryData.Bane.Dealt * 100), (math.round(BestiaryData.Bane.Taken * 100))) or u5[i];

                return `{v29 == 1 and "1 kill" or v29 .. " kills"}: {v30}`;
            end);
            local _ = i;
        end;
    end;

    u26:SetupScroll(Stage.Rail.List, Stage.Rail.Track);
    u26:SetupScroll(Stage.Entry.Body, Stage.Entry.Track);
    local PhoneBack = Stage:FindFirstChild("PhoneBack");

    if PhoneBack then
        PhoneBack.Activated:Connect(function() -- Line: 199
            -- upvalues: u26 (copy), PhoneLayout (ref), Stage (copy)
            u26:Play("Page");
            PhoneLayout.SetPane(Stage, "List");
        end);
        FX:Attach(PhoneBack, {
            Scale = 1.05,
            Frames = { PhoneBack:FindFirstChild("Border") }
        });
    end;

    local Unknown = Stage.Stand.Unknown;
    TweenService:Create(Unknown, TweenInfo_new_ret4, {
        Position = Unknown.Position + UDim2.fromOffset(0, -10)
    }):Play();
end;

function u10.SetupScroll(u31, u32, u33) -- Line: 209
    -- upvalues: UserInputService (copy), GuiService (copy)
    local Thumb = u33.Thumb;
    local u34 = nil;

    local function range() -- Line: 212
        -- upvalues: u32 (copy)
        return math.max(u32.AbsoluteCanvasSize.Y - u32.AbsoluteWindowSize.Y, 0);
    end;

    local function place() -- Line: 215
        -- upvalues: u32 (copy), u33 (copy), Thumb (copy)
        local math_max_ret = math.max(u32.AbsoluteCanvasSize.Y - u32.AbsoluteWindowSize.Y, 0);
        u33.Visible = math_max_ret > 1;
        local v35 = u33.Size.Y.Offset - 18;
        local v36 = u32.AbsoluteWindowSize.Y / math.max(u32.AbsoluteCanvasSize.Y, 1);
        local v37 = v35 * math.clamp(v36, 0, 1);
        local math_floor_ret = math.floor(v37);
        local math_max_ret2 = math.max(40, math_floor_ret);
        Thumb.Size = UDim2.fromOffset(10, math_max_ret2);
        Thumb.Position = UDim2.fromOffset(1, math.floor((v35 - math_max_ret2) * (math_max_ret > 0 and u32.CanvasPosition.Y / math_max_ret or 0)) + 9);
    end;

    u32:GetPropertyChangedSignal("CanvasPosition"):Connect(place);
    u32:GetPropertyChangedSignal("AbsoluteCanvasSize"):Connect(place);
    u32:GetPropertyChangedSignal("AbsoluteWindowSize"):Connect(place);
    Thumb.MouseButton1Down:Connect(function() -- Line: 228
        -- upvalues: u34 (ref), UserInputService (ref), u32 (copy)
        u34 = {
            Y = UserInputService:GetMouseLocation().Y,
            Start = u32.CanvasPosition.Y
        };
    end);
    u33.MouseButton1Down:Connect(function() -- Line: 231
        -- upvalues: UserInputService (ref), GuiService (ref), Thumb (copy), u32 (copy)
        local v38 = UserInputService:GetMouseLocation().Y - GuiService:GetGuiInset().Y < Thumb.AbsolutePosition.Y and -1 or 1;
        local Vector2_new = Vector2.new;
        local v39 = u32.CanvasPosition.Y + v38 * u32.AbsoluteWindowSize.Y * 0.8;
        local math_max_ret = math.max(u32.AbsoluteCanvasSize.Y - u32.AbsoluteWindowSize.Y, 0);
        u32.CanvasPosition = Vector2_new(0, (math.clamp(v39, 0, math_max_ret)));
    end);
    UserInputService.InputChanged:Connect(function(p40) -- Line: 236
        -- upvalues: u34 (ref), u31 (copy), u33 (copy), Thumb (copy), UserInputService (ref), u32 (copy)
        if u34 and p40.UserInputType == Enum.UserInputType.MouseMovement then
            local v41 = u31.GetScale and u31.GetScale() or 1;
            local math_max_ret = math.max((u33.Size.Y.Offset - 18 - Thumb.Size.Y.Offset) * v41, 1);
            local v42 = UserInputService:GetMouseLocation().Y - u34.Y;
            local Vector2_new = Vector2.new;
            local v43 = u34.Start + v42 / math_max_ret * math.max(u32.AbsoluteCanvasSize.Y - u32.AbsoluteWindowSize.Y, 0);
            local math_max_ret2 = math.max(u32.AbsoluteCanvasSize.Y - u32.AbsoluteWindowSize.Y, 0);
            u32.CanvasPosition = Vector2_new(0, (math.clamp(v43, 0, math_max_ret2)));
        end;
    end);
    UserInputService.InputEnded:Connect(function(p44) -- Line: 244
        -- upvalues: u34 (ref)
        if p44.UserInputType == Enum.UserInputType.MouseButton1 then
            u34 = nil;
        end;
    end);
    place();
end;

function u10.BuildRows(u45) -- Line: 252
    -- upvalues: BestiaryData (copy), UI (copy), Color3_fromRGB_ret14 (copy), Color3_fromRGB_ret13 (copy), PhoneLayout (copy), TweenService (copy), TweenInfo_new_ret (copy), TweenInfo_new_ret3 (copy)
    if u45.Built then
        return;
    end;

    u45.Built = true;
    local List = u45.Stage.Rail.List;
    local FX = u45.FX;
    local v46 = {};

    for i, v in BestiaryData.Zones do
        v46[v.Id] = i;
        local v47 = UI.BestiaryZoneTemplate:Clone();
        v47.Name = "Zone" .. v.Id;
        v47.LayoutOrder = i * 1000;
        v47.Label.Text = v.Name;
        v47.Parent = List;
        u45.Zones[v.Id] = v47;
    end;

    for i, v in BestiaryData.Order do
        local v48 = BestiaryData.Mobs[v];
        local u49 = UI.BestiaryRowTemplate:Clone();
        u49.Name = v;
        u49.LayoutOrder = (v46[v48.Zone] or 1) * 1000 + i;
        u49.Body.Medal.Clip.Portrait.Image = v48.Portrait or "";
        u49.Body.Medal.Inlay.ImageColor3 = v48.Boss and Color3_fromRGB_ret14 or Color3_fromRGB_ret13;
        u49.Body.Crown.Visible = v48.Boss == true;
        u49.Body.Pips["Pip" .. 1].Image = BestiaryData.TierGlyphs[1];
        u49.Body.Pips["Pip" .. 2].Image = BestiaryData.TierGlyphs[2];
        u49.Body.Pips["Pip" .. 3].Image = BestiaryData.TierGlyphs[3];
        u49.Body.Pips["Pip" .. 4].Image = BestiaryData.TierGlyphs[4];
        u49.Body.Pips["Pip" .. 5].Image = BestiaryData.TierGlyphs[5];
        u49.Parent = List;
        u45.Rows[v] = u49;
        u49.Activated:Connect(function() -- Line: 280
            -- upvalues: u45 (copy), v (copy), PhoneLayout (ref)
            u45:Select(v);

            if PhoneLayout.Active(u45.Stage) then
                u45:Play("Page");
                PhoneLayout.SetPane(u45.Stage, "Page");
            end;
        end);
        u49.MouseEnter:Connect(function() -- Line: 287
            -- upvalues: u45 (copy), v (copy), TweenService (ref), u49 (copy), TweenInfo_new_ret (ref), TweenInfo_new_ret3 (ref)
            if u45.Pick ~= v then
                TweenService:Create(u49.Body, TweenInfo_new_ret, {
                    Position = UDim2.fromOffset(5, 0)
                }):Play();
            end;

            TweenService:Create(u49.Body.Glow, TweenInfo_new_ret3, {
                ImageTransparency = 0.82
            }):Play();
        end);
        u49.MouseLeave:Connect(function() -- Line: 293
            -- upvalues: TweenService (ref), u49 (copy), TweenInfo_new_ret (ref), u45 (copy), v (copy), TweenInfo_new_ret3 (ref)
            TweenService:Create(u49.Body, TweenInfo_new_ret, {
                Position = UDim2.fromOffset(u45.Pick == v and 12 or 0, 0)
            }):Play();
            TweenService:Create(u49.Body.Glow, TweenInfo_new_ret3, {
                ImageTransparency = u45.Pick == v and 0.86 or 1
            }):Play();
        end);
        FX:Attach(u49, {
            Scale = 1.015,
            Press = 0.97,
            Frames = { u49.Body.Frame }
        });
    end;
end;

function u10.FirstSeen(p50) -- Line: 301
    -- upvalues: BestiaryData (copy)
    for _, v in BestiaryData.Order do
        if p50:Count(v) > 0 then
            return v;
        end;
    end;

    return BestiaryData.Order[1];
end;

function u10.Open(p51, p52) -- Line: 310
    -- upvalues: BestiaryData (copy), PhoneLayout (copy)
    if not BestiaryData.Attached and p51.Load then
        task.spawn(p51.Load);
    end;

    p51:BuildRows();
    p51.IsOpen = true;
    p51.Query = "";
    p51.Stage.Filters.Search.Input.Text = "";

    if p52 and BestiaryData.Get(p52) then
        p51.Pick = p52;
    elseif not (p51.Pick and BestiaryData.Get(p51.Pick)) then
        p51.Pick = p51:FirstSeen();
    end;

    p51:Render();
    PhoneLayout.SetPane(p51.Stage, "List");
end;

function u10.Close(p53) -- Line: 327
    p53.IsOpen = false;
    local Input = p53.Stage.Filters.Search.Input;

    if Input:IsFocused() then
        Input:ReleaseFocus();
    end;
end;

function u10.Refresh(p54) -- Line: 335
    if p54.IsOpen then
        p54:Render();
    end;
end;

function u10.Render(p55) -- Line: 341
    p55:RenderCounters();
    p55:RenderList();
    p55:RenderPick(false);
end;

function u10.RenderCounters(p56) -- Line: 347
    -- upvalues: BestiaryData (copy)
    local v57, v58, v59 = BestiaryData.Counts(p56:Kills());
    local Counters = p56.Stage.Counters;
    Counters.Recorded.Amount.Text = `{v57}<font size="28" color="#9d9483"> / {v58}</font>`;
    Counters.Banes.Amount.Text = tostring(v59);
end;

function u10.Matches(p60, p61) -- Line: 354
    if p60.Filter == "Bosses" and not p61.Boss then
        return false;
    end;

    if p60.Query == "" then
        return true;
    end;

    if p60:Count(p61.Name) <= 0 then
        return false;
    end;

    local Query = p60.Query;

    return string.find(string.lower(p61.Name), Query, 1, true) ~= nil and true or string.find(string.lower(p61.Kind or ""), Query, 1, true) ~= nil;
end;

function u10.RenderFilters(p62) -- Line: 362
    -- upvalues: u1 (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret2 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret (copy)
    for _, v in u1 do
        local v63 = p62.Stage.Filters[v];
        local v64 = p62.Filter == v;
        p62:SetBase(v63.Frame, v64 and Color3_fromRGB_ret3 or Color3_fromRGB_ret2);
        v63.Content.Label.TextColor3 = v64 and Color3_fromRGB_ret3 or Color3_fromRGB_ret4;
        local Glyph = v63.Content:FindFirstChild("Glyph");

        if Glyph then
            Glyph.ImageColor3 = v64 and Color3_fromRGB_ret3 or Color3_fromRGB_ret;
        end;
    end;
end;

function u10.RenderList(p65) -- Line: 375
    -- upvalues: BestiaryData (copy)
    p65:BuildRows();
    p65:RenderFilters();
    local v66 = {};
    local v67 = {};
    local v68 = 0;
    local v69 = {};

    for i, v in p65.Rows do
        local v70 = BestiaryData.Mobs[i];
        local v71 = p65:Matches(v70);
        v.Visible = v71;
        v66[v70.Zone] = (v66[v70.Zone] or 0) + 1;

        if p65:Count(i) > 0 then
            v67[v70.Zone] = (v67[v70.Zone] or 0) + 1;
        end;

        if v71 then
            v68 = v68 + 1;
            v69[v70.Zone] = true;
            p65:RenderRow(i, v);
        end;
    end;

    for i, v in p65.Zones do
        v.Visible = v69[i] == true;
        v.Count.Text = `{v67[i] or 0} / {v66[i] or 0}`;
    end;

    p65.Stage.Rail.Empty.Visible = v68 == 0;
end;

function u10.RenderRow(p72, p73, p74) -- Line: 401
    -- upvalues: BestiaryData (copy), Color3_fromRGB_ret3 (copy), Color3_fromRGB_ret4 (copy), Color3_fromRGB_ret6 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret12 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret2 (copy), TweenService (copy), TweenInfo_new_ret (copy)
    local _ = BestiaryData.Mobs[p73];
    local Body = p74.Body;
    local v75 = p72:Count(p73);
    local v76 = v75 > 0;
    local v77 = BestiaryData.Tier(p73, v75);
    local v78 = p72.Pick == p73;
    Body.NameLabel.Text = v76 and p73 and p73 or "???";
    Body.NameLabel.TextColor3 = v78 and Color3_fromRGB_ret3 or (v76 and Color3_fromRGB_ret4 or Color3_fromRGB_ret6);
    Body.Sub.Text = v76 and (`{BestiaryData.TierNames[v77]}  ·  {v75} slain` or "Not yet slain") or "Not yet slain";
    Body.Medal.Clip.Portrait.Visible = v76;
    Body.Medal.Unknown.Visible = not v76;
    Body.Medal.Ring.ImageColor3 = v78 and Color3_fromRGB_ret3 or (v77 >= 5 and Color3_fromRGB_ret7 or Color3_fromRGB_ret12);
    Body.Pips["Pip" .. 1].ImageColor3 = v77 >= 1 and Color3_fromRGB_ret7 or Color3_fromRGB_ret11;
    Body.Pips["Pip" .. 2].ImageColor3 = v77 >= 2 and Color3_fromRGB_ret7 or Color3_fromRGB_ret11;
    Body.Pips["Pip" .. 3].ImageColor3 = v77 >= 3 and Color3_fromRGB_ret7 or Color3_fromRGB_ret11;
    Body.Pips["Pip" .. 4].ImageColor3 = v77 >= 4 and Color3_fromRGB_ret7 or Color3_fromRGB_ret11;
    Body.Pips["Pip" .. 5].ImageColor3 = v77 >= 5 and Color3_fromRGB_ret7 or Color3_fromRGB_ret11;
    p72:SetBase(Body.Frame, v78 and Color3_fromRGB_ret3 or Color3_fromRGB_ret2);
    Body.Glow.ImageTransparency = v78 and 0.86 or 1;
    TweenService:Create(Body, TweenInfo_new_ret, {
        Position = UDim2.fromOffset(v78 and 12 or 0, 0)
    }):Play();

    if Body.Crown.Visible then
        task.defer(function() -- Line: 421
            -- upvalues: Body (copy)
            local NameLabel = Body.NameLabel;
            local v79 = NameLabel.AbsoluteSize.X / math.max(NameLabel.Size.X.Offset, 1);
            Body.Crown.Position = UDim2.fromOffset(math.min(v79 > 0 and (NameLabel.TextBounds.X / v79 or 0) or 0, NameLabel.Size.X.Offset) + 76 + 8, 19);
        end);
    end;
end;

function u10.Select(p80, p81) -- Line: 430
    if p80.Pick == p81 then
        return;
    end;

    p80.Pick = p81;
    p80:Play("Page");
    p80:RenderList();
    p80:RenderPick(true);
    p80.Stage.Entry.Body.CanvasPosition = Vector2.zero;
end;

function u10.RenderPick(p82, p83) -- Line: 439
    -- upvalues: BestiaryData (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret8 (copy), Color3_fromRGB_ret5 (copy), TweenService (copy), TweenInfo_new_ret2 (copy)
    local Pick = p82.Pick;
    local v84;

    if Pick then
        v84 = BestiaryData.Get(Pick);
    else
        v84 = Pick;
    end;

    if not v84 then
        return;
    end;

    local v85 = p82:Count(Pick);
    local v86 = BestiaryData.Tier(Pick, v85);
    local v87 = v85 > 0;
    local Stand = p82.Stage.Stand;
    Stand.Tag.Visible = v87;
    Stand.Tag.Label.Text = string.upper((`{v84.Kind}  ·  {v84.Where}`));
    Stand.Portrait.Image = v87 and (v84.Portrait or "") or "";
    Stand.Portrait.Visible = v87;
    Stand.Unknown.Visible = not v87;
    Stand.NameLabel.Text = v87 and (v84.Name or "???") or "???";
    Stand.NameDrop.Text = Stand.NameLabel.Text;

    if v87 then
        if v86 >= 5 then
            Stand.Progress.Text = `<b><font color="#ffd479">{v85}</font></b> slain  ·  <font color="#ffd479">Bane</font> earned`;
        else
            local v88, v89 = BestiaryData.Next(Pick, v85);
            Stand.Progress.Text = `<b><font color="#ffd479">{v85}</font></b> slain  ·  <b><font color="#f4ead2">{v88 - v85}</font></b> more until <font color="#ffc478">{BestiaryData.TierNames[v89]}</font>`;
        end;
    else
        Stand.Progress.Text = "Not yet slain  ·  slay one to open its page";
    end;

    local v90 = BestiaryData.Thresholds(Pick);

    for i = 1, 5 do
        local v91 = Stand.Track["Tier" .. i];
        local v92 = i <= v86;
        v91.Socket.Glyph.ImageColor3 = v92 and Color3_fromRGB_ret7 or Color3_fromRGB_ret11;
        v91.Socket.Glow.ImageTransparency = v92 and (i == v86 and 0.5 or 0.8) or 1;
        v91.TierName.Text = BestiaryData.TierNames[i];
        v91.TierName.TextColor3 = v92 and Color3_fromRGB_ret8 or Color3_fromRGB_ret5;
        v91.Need.Text = v90[i] == 1 and "1 kill" or `{v90[i]} kills`;
        local _ = i;
    end;

    local v93 = 0;

    if v86 >= 5 then
        v93 = 1;
    elseif v86 >= 1 then
        local v94 = v90[v86];
        local v95 = (v85 - v94) / math.max(v90[v86 + 1] - v94, 1);
        v93 = (v86 - 1 + math.clamp(v95, 0, 1)) / 4;
    end;

    Stand.Track.Rail.Fill.Size = UDim2.fromScale(v93, 1);

    if p83 then
        Stand.Portrait.Pop.Scale = 0.94;
        TweenService:Create(Stand.Portrait.Pop, TweenInfo_new_ret2, {
            Scale = 1
        }):Play();
    end;

    p82:RenderEntry(v84, v85, v86);
end;

function u10.RenderSection(p96, p97, p98, p99, p100, p101) -- Line: 487
    -- upvalues: BestiaryData (copy), u2 (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret11 (copy), Color3_fromRGB_ret9 (copy), Color3_fromRGB_ret6 (copy), u3 (copy), u4 (copy)
    local v102 = BestiaryData.Thresholds(p99.Name)[u2[p98]];
    local v103 = u2[p98] <= p101;
    local Header = p97.Header;
    Header.Glyph.ImageColor3 = v103 and Color3_fromRGB_ret7 or Color3_fromRGB_ret11;
    Header.Label.TextColor3 = v103 and Color3_fromRGB_ret9 or Color3_fromRGB_ret6;
    p97[u3[p98]].Visible = v103;
    local Locked = p97.Locked;
    Locked.Visible = not v103;

    if not v103 then
        local v104 = u4[p98];
        Locked.Title.Text = v104[1];
        Locked.Count.Text = `{p100} / {v102}`;
        Locked.Hint.Text = p98 == "Bane" and string.format(v104[2], math.round(BestiaryData.Bane.Dealt * 100), (math.round(BestiaryData.Bane.Taken * 100))) or v104[2];
        Locked.Bar.Fill.Size = UDim2.fromScale(math.clamp(p100 / v102, 0, 1), 1);
    end;

    return v103;
end;

function u10.RenderEntry(u105, p106, p107, p108) -- Line: 506
    -- upvalues: Color3_fromRGB_ret10 (copy), Color3_fromRGB_ret5 (copy), u9 (copy), Color3_fromRGB_ret4 (copy), clear (copy), UI (copy), u6 (copy), u7 (copy), TweenService (copy), TweenInfo_new_ret3 (copy), Color3_new_ret (copy), Color3_fromRGB_ret7 (copy), Color3_fromRGB_ret (copy), u8 (copy), Color3_fromRGB_ret2 (copy), BestiaryData (copy)
    local Body = u105.Stage.Entry.Body;
    local v109 = p107 > 0;
    Body.Lore.Text = v109 and (p106.Lore or "Slay one to begin its page.") or "Slay one to begin its page.";
    Body.Lore.TextColor3 = v109 and Color3_fromRGB_ret10 or Color3_fromRGB_ret5;
    local Notes = p106.Notes;

    if u105:RenderSection(Body.Notes, "Notes", p106, p107, p108) and Notes then
        local Grid = Body.Notes.Grid;
        Grid.Health.Value.Text = tostring(Notes.Health);
        Grid.Health.Value.TextColor3 = u9.Health;
        Grid.Speed.Value.Text = Notes.Speed;
        Grid.Speed.Value.TextColor3 = Color3_fromRGB_ret4;

        for _, v in { "Dodges", "Blocks" } do
            Grid[v].Value.Text = Notes[v];
            Grid[v].Value.TextColor3 = u9[Notes[v]] or Color3_fromRGB_ret4;
        end;
    end;

    local List = Body.Moves.List;
    clear(List);

    if u105:RenderSection(Body.Moves, "Moves", p106, p107, p108) then
        for i, v in p106.Moves or {} do
            local u110 = UI.BestiaryMoveTemplate:Clone();
            u110.Name = "Move";
            u110.LayoutOrder = i;
            local u111 = u6[v.Kind] or u6.Basic;
            u110.Well.Icon.Image = v.Icon or "";
            u110.Well.ImageColor3 = u111;
            u110.Text.Top.NameLabel.Text = v.Name;
            u110.Text.Top.Tag.Text = string.upper(v.Kind == "Passive" and "Passive" or (v.Tag or v.Kind));
            u110.Text.Top.Tag.TextColor3 = u7[v.Kind] or Color3_fromRGB_ret5;
            u110.Text.Desc.Text = v.Text or "";
            u110.MouseEnter:Connect(function() -- Line: 537
                -- upvalues: u105 (copy), TweenService (ref), u110 (copy), TweenInfo_new_ret3 (ref), u111 (copy), Color3_new_ret (ref)
                u105:Play("Tick");
                TweenService:Create(u110.Well, TweenInfo_new_ret3, {
                    ImageColor3 = u111:Lerp(Color3_new_ret, 0.45)
                }):Play();
            end);
            u110.MouseLeave:Connect(function() -- Line: 541
                -- upvalues: TweenService (ref), u110 (copy), TweenInfo_new_ret3 (ref), u111 (copy)
                TweenService:Create(u110.Well, TweenInfo_new_ret3, {
                    ImageColor3 = u111
                }):Play();
            end);
            u110.Parent = List;
        end;
    end;

    local List2 = Body.Spoils.List;
    clear(List2);

    if u105:RenderSection(Body.Spoils, "Spoils", p106, p107, p108) then
        for i, v in p106.Spoils or {} do
            local v112 = UI.BestiarySpoilTemplate:Clone();
            v112.Name = "Spoil";
            v112.LayoutOrder = i;
            v112.Well.Icon.Image = v.Icon or "";
            v112.Well.Icon.ImageColor3 = v.Rare and Color3_fromRGB_ret7 or Color3_fromRGB_ret;
            v112.Well.Icon.ResampleMode = Enum.ResamplerMode.Pixelated;
            local v113 = v.Amount and (`  <font color="#9d9483">×{v.Amount}</font>` or "") or "";
            local v114 = v.Note and (`  <font size="14" color="#7d766a">{v.Note}</font>` or "") or "";
            v112.NameLabel.Text = v.Item .. v113 .. v114;
            v112.NameLabel.TextColor3 = v.Rare and Color3_fromRGB_ret7 or Color3_fromRGB_ret4;
            local v115 = u8[v.Odds] or Color3_fromRGB_ret;
            v112.Odds.Label.Text = string.upper(v.Odds);
            v112.Odds.Label.TextColor3 = v115;
            v112.Odds.ImageColor3 = v115:Lerp(Color3_fromRGB_ret2, 0.55);
            v112.Parent = List2;
        end;
    end;

    if u105:RenderSection(Body.Bane, "Bane", p106, p107, p108) then
        Body.Bane.Open.Text.Text = string.format("You deal %d%% more damage to it and take %d%% less from it. Only you carry this bane.", math.round(BestiaryData.Bane.Dealt * 100), (math.round(BestiaryData.Bane.Taken * 100)));
    end;
end;

return u10;