-- Decompiled with Potassium's decompiler.

local ReplicatedStorage = game:GetService("ReplicatedStorage");
local ItemsData = require(ReplicatedStorage.Data.ItemsData);
local TemperData = require(ReplicatedStorage.Data.TemperData);
local PrefixData = require(ReplicatedStorage.Data.PrefixData);
local AwakenData = require(ReplicatedStorage.Data.AwakenData);
local WeaponData = require(ReplicatedStorage.Data.WeaponData);
local DreadforgedData = require(ReplicatedStorage.Data.DreadforgedData);
local u1 = {};
local Color3_fromRGB_ret = Color3.fromRGB(214, 198, 255);
local Color3_fromRGB_ret2 = Color3.fromRGB(132, 96, 236);
local u2 = {
    Forest = "THE GRIMWOOD",
    HollowBelow = "THE HOLLOW"
};
local u3 = { "Ready", "Short", "Locked", "Tempered" };
local u4 = {
    Ready = "READY TO TEMPER",
    Short = "SHORT",
    Locked = "NEEDS A DEEPER ZONE",
    Tempered = "TEMPERED"
};

local function zone() -- Line: 18
    -- upvalues: ReplicatedStorage (copy)
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");

    return GameFolder and GameFolder:GetAttribute("ZoneKey") or "Forest";
end;

local function bagCount(p5, p6) -- Line: 23
    local v7 = 0;

    for _, v in pairs(p5.Items) do
        if v.ItemId == p6 and not v.Equipped then
            v7 = v7 + (v.Quantity or 1);
        end;
    end;

    return v7;
end;

local function requestPlayer() -- Line: 33
    -- upvalues: ReplicatedStorage (copy)
    for _, child in ipairs(ReplicatedStorage.Remotes:GetChildren()) do
        if child.Name == "RequestPlayer" and child:IsA("RemoteFunction") then
            return child;
        end;
    end;
end;

local function brandButton(u8) -- Line: 41
    -- upvalues: u1 (copy)
    local Foot = u8.CraftView.Recipe.Content.Foot;
    local BrandButton = Foot:FindFirstChild("BrandButton");

    if BrandButton then
        return BrandButton;
    end;

    local u9 = Foot.CraftButton:Clone();
    u9.Name = "BrandButton";
    u9.Position = UDim2.fromOffset(240, 18);
    u9.Size = UDim2.fromOffset(222, 56);
    u9.Border.ImageColor3 = Color3.fromRGB(196, 176, 255);
    u9.Parent = Foot;
    u9.MouseEnter:Connect(function() -- Line: 53
        -- upvalues: u9 (ref), u8 (copy)
        if u9:GetAttribute("Disabled") then
            return;
        end;

        u8.Kit.Tween(u9.Fill.Under, u8.Kit.Quick, {
            ImageTransparency = 0.2
        });
        u8.Fx:Play("Hover");
    end);
    u9.MouseLeave:Connect(function() -- Line: 58
        -- upvalues: u8 (copy), u9 (ref)
        u8.Kit.Tween(u9.Fill.Under, u8.Kit.Quick, {
            ImageTransparency = u9:GetAttribute("Disabled") and 0.9 or 0.45
        });
    end);
    u9.Activated:Connect(function() -- Line: 61
        -- upvalues: u1 (ref), u8 (copy)
        u1.Brand(u8);
    end);

    return u9;
end;

function u1.Active(p10) -- Line: 67
    return p10.CraftSlot == "Temper";
end;

function u1.State(u11, p12) -- Line: 71
    -- upvalues: ItemsData (copy), TemperData (copy), ReplicatedStorage (copy), bagCount (copy)
    local v13 = ItemsData[p12.ItemId];

    if not (v13 and (TemperData.Eligible(v13) and (p12.ClassName ~= "Craft" and not p12.VendorName))) then
        return nil;
    end;

    local u14 = {
        ShortKinds = 0,
        Item = p12,
        Data = v13,
        Tier = TemperData.Tier(v13, p12.Tempered),
        Parts = {}
    };

    if p12.Tempered then
        u14.Status = "Tempered";

        return u14;
    end;

    local Cost = TemperData.Cost;
    local FoundIn = p12.FoundIn;
    local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");
    local v15, v16 = Cost(v13, false, FoundIn, GameFolder and GameFolder:GetAttribute("ZoneKey") or "Forest");

    if not v15 then
        u14.Status = "Locked";
        u14.Reason = v16;

        return u14;
    end;

    u14.Cost = v15;

    local function part(p17, p18) -- Line: 86
        -- upvalues: bagCount (ref), u11 (copy), u14 (copy), ItemsData (ref)
        local v19 = bagCount(u11, p17);
        table.insert(u14.Parts, {
            ItemId = p17,
            Data = ItemsData[p17],
            Need = p18,
            Have = v19
        });

        if v19 < p18 then
            local v20 = u14;
            v20.ShortKinds = v20.ShortKinds + 1;
        end;
    end;

    part(TemperData.ShardId, v15.Shards);
    part(1, v15.Gold);

    if v15.MaterialId then
        part(v15.MaterialId, v15.Material);
    end;

    u14.Status = u14.ShortKinds == 0 and "Ready" or "Short";

    return u14;
end;

function u1.States(p21) -- Line: 102
    -- upvalues: u1 (copy)
    local v22 = {};

    for _, v in pairs(p21.Items) do
        local v23 = u1.State(p21, v);

        if v23 then
            table.insert(v22, v23);
        end;
    end;

    return v22;
end;

function u1.Counts(p24) -- Line: 113
    -- upvalues: u1 (copy)
    local v25 = 0;
    local v26 = 0;

    for _, v in u1.States(p24) do
        v25 = v25 + 1;

        if v.Status == "Ready" then
            v26 = v26 + 1;
        end;
    end;

    return v26, v25;
end;

function u1.AfterStats(p27, p28, p29) -- Line: 124
    -- upvalues: TemperData (copy), PrefixData (copy), WeaponData (copy), AwakenData (copy)
    local v30 = type(p28.Stats_) == "table" and (p28.Stats_ or {}) or {};
    local v31 = TemperData.Scale(v30);
    local v32 = TemperData.Tier(p28, true);
    local v33;

    if p29.Prefix and PrefixData.Find(p29.Category or p28.Category, p29.Prefix) then
        local Apply = PrefixData.Apply;
        local v34 = p29.Category or p28.Category;
        local Prefix = p29.Prefix;
        local v35;

        if p28.Weapon_ and WeaponData[p28.Weapon_] then
            v35 = TemperData.Scale(WeaponData[p28.Weapon_].Stats or {}) or nil;
        else
            v35 = nil;
        end;

        v33 = Apply(v31, v34, Prefix, v32, v35) or table.clone(v31);
    else
        v33 = table.clone(v31);
    end;

    if p29.Awakened then
        v33 = AwakenData.Scale(v33);
    end;

    local v36 = p28.Weapon_ and WeaponData[p28.Weapon_];

    if v36 then
        v33.BaseDamage = v36.BaseDamage;

        for i, v in pairs(v36.Stats or {}) do
            local v37;

            if p29.Awakened then
                v37 = AwakenData.ScaleValue(i, v) or v;
            else
                v37 = v;
            end;

            v33[i] = (v33[i] or 0) + TemperData.ScaleValue(i, v37);
        end;
    end;

    return v33;
end;

local function rowFor(u38, u39) -- Line: 143
    -- upvalues: ReplicatedStorage (copy), u1 (copy)
    u38.TemperRows = u38.TemperRows or {};
    local v40 = u38.TemperRows[u39];

    if v40 and v40.Parent then
        return v40;
    end;

    local Kit = u38.Kit;
    local u41 = ReplicatedStorage.Storage.UI.InvCraftRowTemplate:Clone();
    u41.Name = "TemperRow";

    if u41:FindFirstChild("PinToggle") then
        u41.PinToggle.Visible = false;
    end;

    u41.MouseEnter:Connect(function() -- Line: 155
        -- upvalues: Kit (copy), u41 (ref), u38 (copy)
        Kit.Tween(u41.Hover, Kit.Quick, {
            BackgroundTransparency = 0.94
        });
        u38.Fx:Play("Hover");
    end);
    u41.MouseLeave:Connect(function() -- Line: 159
        -- upvalues: Kit (copy), u41 (ref)
        Kit.Tween(u41.Hover, Kit.Quick, {
            BackgroundTransparency = 1
        });
    end);
    u41.Activated:Connect(function() -- Line: 162
        -- upvalues: u38 (copy), u39 (copy), u1 (ref)
        u38.TemperPick = u39;
        u38.Fx:Play("Click");
        u1.Refresh(u38);
    end);
    u38.TemperRows[u39] = u41;

    return u41;
end;

local function paintRow(u42, u43, p44) -- Line: 171
    -- upvalues: u2 (copy), Color3_fromRGB_ret (copy), Color3_fromRGB_ret2 (copy)
    local Kit = u42.Kit;
    local Data = p44.Data;
    local Item = p44.Item;
    local v45 = Kit.RarityOf(p44.Tier);
    u43.Cell.Rarity.ImageColor3 = v45.Color;
    u43.Cell.Glyph.Image = Kit.GlyphFor(Data);
    u43.Cell.Glyph.ImageColor3 = Kit.LightOf(v45.Color, 0.38);
    Kit.PaintArt(u43.Cell.Glyph, Data);
    u43.ItemName.Text = u42:PrefixedName(Item, Data);
    u43.ItemName.TextColor3 = p44.Status == "Tempered" and Kit.Palette.Dim or Color3.fromRGB(232, 220, 192);
    local v46 = Data.Tier or 1;
    local v47 = { Kit.CategoryNames[Data.Category] or Kit.Upper(Data.Category or "") };

    if p44.Status == "Tempered" then
        local v48 = `TIER {Kit.Roman[p44.Tier] or p44.Tier}`;
        table.insert(v47, v48);
    else
        local v49 = `TIER {Kit.Roman[v46] or v46} → {Kit.Roman[v46 + 1] or v46 + 1}`;
        table.insert(v47, v49);
    end;

    if Item.Equipped then
        table.insert(v47, "WORN");
    end;

    if p44.Cost and p44.Cost.MaterialId then
        local v50 = `FROM {u2[Item.FoundIn] or "AN EARLIER ZONE"}`;
        table.insert(v47, v50);
    end;

    u43.Sub.Text = table.concat(v47, "  ·  ");
    Kit.ClearChildren(u43.Chips);

    for i, v in p44.Parts do
        local v51 = v.Have < v.Need;
        local v52 = v.ItemId == 1 and "Gold" or (v.Data and (v.Data.ItemName or "?") or "?");
        u42:AddChip(u43.Chips, v51 and `{v52} {v.Have}/{v.Need}` or `{v52} ×{v.Need}`, v51 and Color3.fromRGB(244, 182, 174) or Kit.Palette.Body, v51 and Kit.Palette.Red or Kit.Palette.Bone, i);
    end;

    task.defer(function() -- Line: 201
        -- upvalues: u42 (copy), u43 (copy)
        u42:FitChips(u43.Chips);
    end);
    local Status = u43.Status;
    local v53 = "READY";
    local v54 = Color3_fromRGB_ret;
    local v55 = Color3_fromRGB_ret2;

    if p44.Status == "Short" then
        v53 = `{p44.ShortKinds} SHORT`;
        v54 = Kit.Palette.Short;
        v55 = Kit.Palette.Red;
    elseif p44.Status == "Locked" then
        v54 = Kit.Palette.Dim;
        v55 = Kit.Palette.Faint;
        v53 = "ZONE 3";
    elseif p44.Status == "Tempered" then
        v54 = Color3.fromRGB(255, 207, 138);
        v55 = Color3.fromRGB(214, 120, 48);
        v53 = "TEMPERED";
    end;

    Status.Row.Text.Text = v53;
    Status.Row.Text.TextColor3 = v54;
    Status.Well.ImageColor3 = v55;
    Status.Row.Lock.Visible = p44.Status == "Locked";
    u43.Pick.Visible = u42.TemperPick == Item;
end;

function u1.HideRows(p56) -- Line: 220
    for _, v in p56.TemperRows or {} do
        v:Destroy();
    end;

    p56.TemperRows = {};
end;

function u1.Lift(p57, p58) -- Line: 227
    local Content = p57.CraftView.Recipes.Content;
    local Shown = Content:FindFirstChild("Shown");
    local List = Content:FindFirstChild("List");

    if not (Shown and List) then
        return;
    end;

    if not p57.TemperHome then
        p57.TemperHome = {
            Shown = Shown.Position,
            List = List.Position,
            Size = List.Size
        };
    end;

    local TemperHome = p57.TemperHome;
    local v59 = p58 and 94 or 0;
    Shown.Position = TemperHome.Shown - UDim2.fromOffset(0, v59);
    List.Position = TemperHome.List - UDim2.fromOffset(0, v59);
    List.Size = TemperHome.Size + UDim2.fromOffset(0, v59);
end;

function u1.Leave(p60) -- Line: 244
    -- upvalues: u1 (copy)
    u1.HideRows(p60);
    local CraftView = p60.CraftView;
    CraftView.Recipes.Plaque.Row.Title.Text = "Recipes";
    CraftView.Recipe.Plaque.Row.Title.Text = "Recipe";

    for _, v in { "SortLabel", "Sorts", "Search" } do
        local v61 = CraftView.Recipes.Content:FindFirstChild(v);

        if v61 then
            v61.Visible = true;
        end;
    end;

    u1.Lift(p60, false);
    local Content = CraftView.Recipe.Content;
    Content.Body.Materials.Rule.Label.Text = "MATERIALS";

    if Content.Foot:FindFirstChild("PinButton") then
        Content.Foot.PinButton.Visible = true;
    end;

    if Content.Foot:FindFirstChild("BrandButton") then
        Content.Foot.BrandButton.Visible = false;
    end;

    Content.Foot.Note.Visible = true;
end;

function u1.Refresh(u62) -- Line: 267
    -- upvalues: u1 (copy), u3 (copy), u4 (copy), Color3_fromRGB_ret (copy), rowFor (copy), paintRow (copy)
    local Kit = u62.Kit;
    local CraftView = u62.CraftView;
    local List = CraftView.Recipes.Content.List;
    local Crafting = u62.Vendors.Crafting;

    for _, v in pairs(Crafting and Crafting.Items or {}) do
        if v.ItemFrame then
            v.ItemFrame.Visible = false;
        end;
    end;

    CraftView.Recipes.Plaque.Row.Title.Text = "Temper";
    CraftView.Recipe.Plaque.Row.Title.Text = "Temper";

    for _, v in { "SortLabel", "Sorts", "Search" } do
        local v63 = CraftView.Recipes.Content:FindFirstChild(v);

        if v63 then
            v63.Visible = false;
        end;
    end;

    u1.Lift(u62, true);
    local v64 = u1.States(u62);
    local v65 = {};
    local v66 = 0;
    local v67 = {};

    for _, v in v64 do
        v65[v.Status] = v65[v.Status] or {};
        table.insert(v65[v.Status], v);
        v67[v.Item] = true;

        if v.Status == "Ready" then
            v66 = v66 + 1;
        end;
    end;

    for i, v in u62.TemperRows or {} do
        if not v67[i] then
            v:Destroy();
            u62.TemperRows[i] = nil;
        end;
    end;

    if u62.TemperPick and not v67[u62.TemperPick] then
        u62.TemperPick = nil;
    end;

    local v68 = 0;
    local v69 = 0;
    local v70 = nil;

    for _, v in u3 do
        local v71 = v65[v];

        if v71 and #v71 > 0 then
            table.sort(v71, function(p72, p73) -- Line: 312
                if p72.Tier == p73.Tier then
                    return tostring(p72.Data.ItemName) < tostring(p73.Data.ItemName);
                end;

                return p72.Tier > p73.Tier;
            end);
            v68 = v68 + 1;
            local Head = u62:GetHead(v68);
            v69 = v69 + 1;
            Head.LayoutOrder = v69;
            Head.Label.Text = u4[v];
            Head.Label.TextColor3 = v == "Ready" and Color3_fromRGB_ret or Kit.Palette.Muted;
            Head.Count.Text = tostring(#v71);
            Head.Parent = List;
            task.defer(function() -- Line: 324
                -- upvalues: u62 (copy), Head (copy)
                local v74 = u62.StageScale or 1;
                local v75 = Head.Label.AbsoluteSize.X / v74;
                Head.Count.Position = UDim2.fromOffset(22 + v75 + 10, 14);
                local v76 = 22 + v75 + 10 + Head.Count.AbsoluteSize.X / v74 + 12;
                Head.Line.Position = UDim2.fromOffset(v76, 21);
                Head.Line.Size = UDim2.new(1, -v76 - 10, 0, 2);
            end);
            local v77 = v;

            for _, v2 in v71 do
                if not u62.TemperPick and v77 ~= "Tempered" then
                    u62.TemperPick = v2.Item;
                end;

                v69 = v69 + 1;
                local v78 = rowFor(u62, v2.Item);
                v78.LayoutOrder = v69;
                v78.Visible = true;
                v78.Parent = List;

                if u62.TemperPick == v2.Item then
                    v70 = v2;
                end;
            end;
        end;
    end;

    for i = v68 + 1, #u62.HeadPool do
        u62.HeadPool[i].Parent = nil;
        local _ = i;
    end;

    for _, v in v64 do
        paintRow(u62, u62.TemperRows[v.Item], v);
    end;

    CraftView.Recipes.Plaque.Row.Count.Text = `{v66} READY`;
    CraftView.Recipes.Content.Shown.Text = `{#v64} {#v64 == 1 and "PIECE" or "PIECES"}  ·  {v66} READY`;
    CraftView.Recipes.Content.Empty.Visible = #v64 == 0;
    CraftView.Recipes.Content.Empty.Text = "No gear to temper.";
    u1.Detail(u62, v70);
end;

function u1.Detail(p79, p80) -- Line: 361
    -- upvalues: bagCount (copy), DreadforgedData (copy), brandButton (copy), Color3_fromRGB_ret2 (copy), u1 (copy), Color3_fromRGB_ret (copy), ReplicatedStorage (copy), TemperData (copy), u2 (copy)
    local Kit = p79.Kit;
    local Content = p79.CraftView.Recipe.Content;
    local v81 = p80 ~= nil;
    Content.Body.Visible = v81;
    Content.Foot.Visible = v81;
    Content.Empty.Visible = not v81;
    Content.Empty.Text = "Pick a piece";

    if Content.Foot:FindFirstChild("PinButton") then
        Content.Foot.PinButton.Visible = false;
    end;

    local v82 = bagCount(p79, DreadforgedData.Brand.ItemId);
    local v83 = brandButton(p79);
    local v84;

    if v81 then
        v84 = v82 > 0;
    else
        v84 = v81;
    end;

    v83.Visible = v84;
    Content.Foot.Note.Visible = not v83.Visible;

    if v83.Visible then
        local v85 = not p79.TemperBusy;
        v83.Label.Text = p80.Item.DreadAffix and `REBRAND  ·  {v82} LEFT` or `BRAND  ·  {v82} LEFT`;
        v83:SetAttribute("Disabled", not v85);
        v83.Label.TextColor3 = v85 and Color3.fromRGB(230, 218, 255) or Color3.fromRGB(150, 140, 160);
        v83.Fill.BackgroundColor3 = v85 and Color3.fromRGB(40, 26, 66) or Color3.fromRGB(30, 27, 34);
        v83.Fill.Under.ImageColor3 = Color3_fromRGB_ret2;
        v83.Fill.Under.ImageTransparency = v85 and 0.45 or 0.9;
    end;

    if not v81 then
        return;
    end;

    local Item = p80.Item;
    local Data = p80.Data;
    local Result = Content.Body.Result;
    p79:FillCardBody(Result, Data, {
        Context = "Temper",
        Item = Item,
        Equipped = Item.Equipped
    });

    if p80.Status ~= "Tempered" then
        local PreviewStats = p79:GetPreviewStats(Data, Item);
        local v86 = u1.AfterStats(p79, Data, Item);
        local Info = Result.Head.Info;
        local v87 = Kit.RarityOf(p80.Tier + 1);
        Info.Rarity.Text = `{Kit.Upper(Kit.RarityOf(p80.Tier).Name)}  ·  TIER {Kit.Roman[p80.Tier]}   →   {Kit.Upper(v87.Name)}  ·  TIER {Kit.Roman[p80.Tier + 1] or p80.Tier + 1}`;

        for _, child in Result.Stats.Rows:GetChildren() do
            if child:IsA("Frame") then
                local Name = child.Name;
                local v88 = v86[Name];

                if v88 then
                    child.Right.Value.Text = Kit.FormatStat(Name, v88, true);
                    child.Right.Value.TextColor3 = Color3_fromRGB_ret;
                    local v89 = (v88 or 0) - (PreviewStats[Name] or 0);
                    child.Right.Delta.Visible = math.abs(v89) > 0.001;
                    child.Right.Delta.Text = "▲ " .. Kit.FormatStat(Name, (math.abs(v89)));
                    child.Right.Delta.TextColor3 = Kit.Palette.GreenText;
                end;
            end;
        end;

        Result.Stats.Rule.Versus.Visible = true;
        Result.Stats.Rule.Versus.Text = "TEMPERED";
        Result.Stats.Rule.Versus.TextColor3 = Color3_fromRGB_ret;
        p79:FitRule(Result.Stats.Rule);
    end;

    Result.Craft.Visible = false;
    Result.Totals.Visible = false;
    local Materials = Content.Body.Materials;
    Materials.Visible = #p80.Parts > 0;
    Materials.Rule.Label.Text = "COST";
    local Grid = Materials.Grid;
    Kit.ClearChildren(Grid);

    for i, v in p80.Parts do
        local v90 = ReplicatedStorage.Storage.UI.InvIngredientTemplate:Clone();
        v90.LayoutOrder = i;
        local Data2 = v.Data;
        local v91;

        if Data2 then
            v91 = Data2.Tier;
        else
            v91 = Data2;
        end;

        local v92 = Kit.RarityOf(v91);
        v90.Cell.Glyph.Image = Kit.GlyphFor(Data2);
        v90.Cell.Glyph.ImageColor3 = Kit.LightOf(v92.Color, 0.38);
        Kit.PaintArt(v90.Cell.Glyph, Data2);
        v90.ItemName.Text = `{v.ItemId == 1 and "Gold" or (Data2 and Data2.ItemName or "?")} ×{v.Need}`;
        local v93 = v.Have < v.Need;
        v90.Have.Text = `{v.Have} in bag`;
        v90.Have.TextColor3 = v93 and Kit.Palette.RedText or Kit.Palette.GreenText;
        local Fill = v90.Bar.Fill;
        local UDim2_fromScale = UDim2.fromScale;
        local v94 = v.Have / math.max(v.Need, 1);
        Fill.Size = UDim2_fromScale(math.clamp(v94, 0, 1), 1);
        v90.Bar.Fill.BackgroundColor3 = v93 and Kit.Palette.Red or Color3_fromRGB_ret2;
        local Source = v90.Source;
        local v95;

        if v.ItemId == TemperData.ShardId then
            v95 = "DREAD 25+ DROPS";
        elseif v.ItemId == 1 then
            v95 = "";
        else
            local GameFolder = ReplicatedStorage:FindFirstChild("GameFolder");
            v95 = `FROM {u2[GameFolder and GameFolder:GetAttribute("ZoneKey") or "Forest"] or "THIS ZONE"}`;
        end;

        Source.Text = v95;

        for _, descendant in v90:GetDescendants() do
            if descendant:IsA("GuiObject") then
                descendant.ZIndex = descendant.ZIndex + 1;
            end;
        end;

        v90.Parent = Grid;
    end;

    local CraftButton = Content.Foot.CraftButton;
    local v96;

    if p80.Status == "Ready" then
        v96 = not p79.TemperBusy;
    else
        v96 = false;
    end;

    CraftButton.Label.Text = p80.Status == "Ready" and "TEMPER" or (p80.Status == "Short" and "NOT ENOUGH" or (p80.Status == "Locked" and "NEEDS ZONE 3" or "TEMPERED"));
    CraftButton:SetAttribute("Disabled", not v96);
    CraftButton.Label.TextColor3 = v96 and Color3.fromRGB(251, 231, 181) or Color3.fromRGB(150, 140, 120);
    CraftButton.Fill.BackgroundColor3 = v96 and Color3.fromRGB(59, 42, 18) or Color3.fromRGB(34, 30, 26);
    CraftButton.Fill.Under.ImageTransparency = v96 and 0.45 or 0.9;
    Content.Foot.Note.Text = "";

    if p79.SetCraftHot then
        p79.SetCraftHot(v96);
    end;
end;

function u1.Brand(u97) -- Line: 456
    -- upvalues: bagCount (copy), DreadforgedData (copy), requestPlayer (copy), ItemsData (copy), u1 (copy)
    local TemperPick = u97.TemperPick;

    if not (TemperPick and (not u97.TemperBusy and bagCount(u97, DreadforgedData.Brand.ItemId) >= 1)) then
        u97.Fx:Play("Denied");

        return;
    end;

    u97.TemperBusy = true;
    local v98 = requestPlayer();
    local v99, v100;

    if v98 then
        v99, v100 = v98:InvokeServer("Brand", {
            Item = TemperPick.Instance
        });
    else
        v99 = false;
        v100 = nil;
    end;

    u97.TemperBusy = nil;
    local Kit = u97.Kit;
    local v101 = ItemsData[TemperPick.ItemId];

    if v99 then
        local v102 = DreadforgedData.Affixes[v100];
        u97.Fx:Play("Craft");
        u97:ShowFloatingText(`{v102 and v102.Name or "A vow"} burned into {v101 and v101.ItemName or "your gear"}`, Color3.fromRGB(214, 198, 255));
        local BrandButton = u97.CraftView.Recipe.Content.Foot:FindFirstChild("BrandButton");

        if BrandButton then
            BrandButton.Flash.BackgroundTransparency = 0.3;
            Kit.Tween(BrandButton.Flash, TweenInfo.new(0.5), {
                BackgroundTransparency = 1
            });
        end;
    else
        u97:ShowFloatingText(v100 or "Could not brand that", Kit.Palette.RedText);
    end;

    task.delay(0.3, function() -- Line: 483
        -- upvalues: u1 (ref), u97 (copy)
        if u1.Active(u97) then
            u1.Refresh(u97);
        end;
    end);
end;

function u1.Confirm(u103) -- Line: 490
    -- upvalues: u1 (copy), ReplicatedStorage (copy)
    local TemperPick = u103.TemperPick;
    local v104;

    if TemperPick then
        v104 = u1.State(u103, TemperPick);
    else
        v104 = TemperPick;
    end;

    if not (v104 and (v104.Status == "Ready" and not u103.TemperBusy)) then
        u103.Fx:Play("Denied");

        return;
    end;

    u103.TemperBusy = true;
    local v105 = nil;

    for _, child in ipairs(ReplicatedStorage.Remotes:GetChildren()) do
        if child.Name == "RequestPlayer" and child:IsA("RemoteFunction") then
            v105 = child;
            break;
        end;
    end;

    local v106, v107;

    if v105 then
        v106, v107 = v105:InvokeServer("Temper", {
            Item = TemperPick.Instance
        });
    else
        v106 = false;
        v107 = nil;
    end;

    u103.TemperBusy = nil;
    local Kit = u103.Kit;

    if v106 then
        u103.Fx:Play("Craft");
        u103:ShowFloatingText(`Tempered {v104.Data.ItemName}`, Color3.fromRGB(255, 207, 138));
        local CraftButton = u103.CraftView.Recipe.Content.Foot.CraftButton;
        CraftButton.Flash.BackgroundTransparency = 0.3;
        Kit.Tween(CraftButton.Flash, TweenInfo.new(0.5), {
            BackgroundTransparency = 1
        });
    else
        u103:ShowFloatingText(v107 or "Could not temper that", Kit.Palette.RedText);
    end;

    task.delay(0.3, function() -- Line: 520
        -- upvalues: u1 (ref), u103 (copy)
        if u1.Active(u103) then
            u1.Refresh(u103);
        end;
    end);
end;

return u1;