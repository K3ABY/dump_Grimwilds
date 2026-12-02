-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;

function u1.new() -- Line: 4
    -- upvalues: u1 (copy)
    local v2 = setmetatable({}, u1);
    v2.Name = "GuildBannerHandler";
    task.spawn(v2.Start, v2);

    return v2;
end;

function u1.Start(p3) -- Line: 13
    local CollectionService = game:GetService("CollectionService");
    local ReplicatedStorage = game:GetService("ReplicatedStorage");
    local GuildCrestPaint = require(ReplicatedStorage:WaitForChild("Classes"):WaitForChild("GuildCrestPaint"));

    local function paint(p4) -- Line: 20
        -- upvalues: GuildCrestPaint (copy)
        local v5 = GuildCrestPaint.Decode(p4:GetAttribute("Crest"));
        local Cloth = p4:WaitForChild("Cloth", 15);

        if not (v5 and Cloth) then
            return;
        end;

        local v6 = p4:GetAttribute("Full") == true;

        for _, child in Cloth:GetChildren() do
            local v7 = child:IsA("SurfaceGui") and child:FindFirstChild("Crest");

            if v7 then
                GuildCrestPaint.Paint(v7, v5, p4:GetAttribute("Level"), p4:GetAttribute("GuildId"));

                if v6 then
                    v7.TasselL.Visible = true;
                    v7.TasselR.Visible = true;
                    v7.TasselMid.Visible = false;
                end;

                v7.Visible = true;
            end;
        end;
    end;

    CollectionService:GetInstanceAddedSignal("GuildCampBanner"):Connect(function(p8) -- Line: 39
        -- upvalues: paint (copy)
        task.spawn(paint, p8);
    end);

    for _, v in CollectionService:GetTagged("GuildCampBanner") do
        task.spawn(paint, v);
    end;
end;

return u1.new();