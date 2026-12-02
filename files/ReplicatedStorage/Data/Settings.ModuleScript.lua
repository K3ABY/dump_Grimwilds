-- Decompiled with Potassium's decompiler.

game:GetService("UserInputService");

return {
    Category = {
        Order = { "Example", "Example2", "Example3", "Example4" },
        Example = {
            Type = "Tick",
            Default = false
        },
        Example2 = {
            Type = "Input",
            Default = "",

            IsVisible = function(p1) -- Line: 14, Name: IsVisible
            end,

            Condition = function(p2, p3) -- Line: 17, Name: Condition
            end
        },
        Example3 = {
            Type = "Slide",
            Default = 1,
            Increment = 0.1,
            Scale = NumberRange.new(1, 5)
        },
        Example4 = {
            Type = "Control",
            Default = {
                Keyboard = "A"
            }
        }
    }
};