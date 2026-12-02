-- Decompiled with Potassium's decompiler.

local RunService = game:GetService("RunService");
local u1 = 60;
local u2 = {};
local v3 = RunService:IsClient() and "RenderStepped" or "Heartbeat";
local u4 = tick();
local u5 = 0;
RunService[v3]:Connect(function() -- Line: 33
    -- upvalues: u5 (ref), u4 (ref), u1 (ref), u2 (copy)
    u5 = u5 + 1;
    local v6 = tick();
    local v7 = v6 - u4;

    if v7 >= 1 then
        u1 = math.floor(u5 / v7);
        u4 = v6;
        u5 = 0;
    end;

    for i, v in u2 do
        if i and i.Parent then
            v._nextFrame(v6);
        else
            v.stop();
        end;
    end;
end);
local u18 = {
    new = function(u8: table, u9: table) -- Line: 60, Name: new
        -- upvalues: u1 (ref), u2 (copy)
        local u10 = {
            looping = false,
            cells = u9,
            framerate = u1
        };

        function u10.play(p11: number, p12: boolean?) -- Line: 67
            -- upvalues: u1 (ref), u10 (copy), u2 (ref), u8 (copy)
            u10.looping = p12 or false;
            u10.framerate = p11 or u1;
            local v13 = u2[u8.instance];

            if v13 then
                if v13 == u10 then
                    return;
                end;

                v13.stop();
            end;

            u2[u8.instance] = u10;
        end;

        function u10.isPlaying() -- Line: 84
            -- upvalues: u2 (ref), u8 (copy), u10 (copy)
            return u2[u8.instance] == u10;
        end;

        local u14 = 0;
        local u15 = tick();

        function u10._nextFrame(p16: number) -- Line: 90
            -- upvalues: u15 (ref), u10 (copy), u14 (ref), u8 (copy), u9 (copy)
            if p16 - u15 < 1 / u10.framerate then
                return;
            end;

            u15 = p16;
            u14 = u14 + 1;
            u8.display(u9[u14]);

            if u14 >= #u9 then
                if u10.looping then
                    u14 = 0;

                    return;
                end;

                u10.stop();
            end;
        end;

        function u10.stop() -- Line: 106
            -- upvalues: u14 (ref), u2 (ref), u8 (copy), u10 (copy)
            u14 = 0;
            local v17 = u2[u8.instance];

            if not v17 then
                return;
            end;

            if v17 ~= u10 then
                return;
            end;

            u2[u8.instance] = nil;
        end;

        return u10;
    end
};

function u18.fromRange(p19: table, p20: number, p21: number) -- Line: 119
    -- upvalues: u18 (copy)
    assert(p21 - p20 > 0, ".fromRange only accepts positive ranges");
    local v22 = {};

    for i = p20, p21 do
        v22[#v22 + 1] = i;
        local _ = i;
    end;

    return u18.new(p19, v22);
end;

return u18;