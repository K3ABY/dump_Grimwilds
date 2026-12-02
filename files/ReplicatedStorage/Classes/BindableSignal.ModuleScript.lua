-- Decompiled with Potassium's decompiler.

local u1 = {};
u1.__index = u1;
u1.ClassName = "BindableSignal";

function u1.new() -- Line: 18
    -- upvalues: u1 (copy)
    local v2 = setmetatable({}, u1);
    v2.ClassName = "BindableSignal";
    v2._bindableEvent = Instance.new("BindableFunction");
    v2._argData = nil;
    v2._argCount = nil;
    v2._source = "";

    return v2;
end;

function u1.Invoke(p3, ...) -- Line: 35
    if p3._bindableEvent then
        p3._argData = { ... };
        p3._argCount = select("#", ...);

        return p3._bindableEvent:Invoke();
    end;

    warn(("Signal is already destroyed. %s"):format(p3._source));
end;

function u1.OnInvoke(u4, u5) -- Line: 51
    if type(u5) ~= "function" then
        error(("connect(%s)"):format((typeof(u5))), 2);
    end;

    function u4._bindableEvent.OnInvoke() -- Line: 56
        -- upvalues: u5 (copy), u4 (copy)
        return u5(unpack(u4._argData, 1, u4._argCount));
    end;
end;

function u1.Disconnect(p6) -- Line: 71
    if p6._bindableEvent then
        p6._bindableEvent:Destroy();
        p6._bindableEvent = nil;
    end;

    p6._argData = nil;
    p6._argCount = nil;
    setmetatable(p6, {
        __mode = "v"
    });
end;

function u1.Destroy(p7) -- Line: 87
    if p7._bindableEvent then
        p7._bindableEvent:Destroy();
        p7._bindableEvent = nil;
    end;

    p7._argData = nil;
    p7._argCount = nil;
    setmetatable(p7, {
        __mode = "v"
    });
end;

return u1;