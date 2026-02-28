local TabFunctions = {}

-- TOGGLE
function TabFunctions:AddToggle(options)

    local Name = options.Name or "Toggle"
    local Description = options.Description or ""
    local Default = options.Default or false
    local Callback = options.Callback or function() end
    local Side = options.Side or "Left"

    local Parent = (Side == "Right") and RightTab or LeftTab

    local Holder = Instance.new("Frame")
    Holder.Size = UDim2.new(0.95, 0, 0, 60)
    Holder.BackgroundColor3 = Color3.fromRGB(255,255,255)
    Holder.BackgroundTransparency = 0.3
    Holder.Parent = Parent

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0,8)
    Corner.Parent = Holder

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(0.7, 0, 0.5, 0)
    Title.Position = UDim2.new(0.03, 0, 0, 0)
    Title.BackgroundTransparency = 1
    Title.Text = Name
    Title.TextScaled = true
    Title.Font = Enum.Font.GothamBold
    Title.TextColor3 = Color3.fromRGB(0,0,0)
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.Parent = Holder

    local Desc = Instance.new("TextLabel")
    Desc.Size = UDim2.new(0.7, 0, 0.5, 0)
    Desc.Position = UDim2.new(0.03, 0, 0.5, 0)
    Desc.BackgroundTransparency = 1
    Desc.Text = Description
    Desc.TextScaled = true
    Desc.Font = Enum.Font.Gotham
    Desc.TextColor3 = Color3.fromRGB(0,0,0)
    Desc.TextXAlignment = Enum.TextXAlignment.Left
    Desc.Parent = Holder

    local Toggle = Instance.new("TextButton")
    Toggle.Size = UDim2.new(0, 40, 0, 40)
    Toggle.Position = UDim2.new(0.9, -20, 0.5, -20)
    Toggle.BackgroundColor3 = Default and Color3.fromRGB(0,170,0) or Color3.fromRGB(150,150,150)
    Toggle.Text = ""
    Toggle.Parent = Holder

    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.CornerRadius = UDim.new(1,0)
    ToggleCorner.Parent = Toggle

    local State = Default

    Toggle.MouseButton1Click:Connect(function()
        State = not State
        Toggle.BackgroundColor3 = State and Color3.fromRGB(0,170,0) or Color3.fromRGB(150,150,150)
        Callback(State)
    end)

end


-- SLIDER
function TabFunctions:AddSlider(options)

    local Name = options.Name or "Slider"
    local Min = options.Min or 0
    local Max = options.Max or 100
    local Default = options.Default or Min
    local Callback = options.Callback or function() end
    local Side = options.Side or "Left"

    local Parent = (Side == "Right") and RightTab or LeftTab

    local Holder = Instance.new("Frame")
    Holder.Size = UDim2.new(0.95, 0, 0, 80)
    Holder.BackgroundColor3 = Color3.fromRGB(255,255,255)
    Holder.BackgroundTransparency = 0.3
    Holder.Parent = Parent

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0,8)
    Corner.Parent = Holder

    local Title = Instance.new("TextLabel")
    Title.Size = UDim2.new(1, 0, 0.4, 0)
    Title.BackgroundTransparency = 1
    Title.Text = Name .. " : " .. Default
    Title.TextScaled = true
    Title.Font = Enum.Font.GothamBold
    Title.TextColor3 = Color3.fromRGB(0,0,0)
    Title.Parent = Holder

    local Bar = Instance.new("Frame")
    Bar.Size = UDim2.new(0.9, 0, 0, 8)
    Bar.Position = UDim2.new(0.05, 0, 0.7, 0)
    Bar.BackgroundColor3 = Color3.fromRGB(200,200,200)
    Bar.Parent = Holder

    local BarCorner = Instance.new("UICorner")
    BarCorner.CornerRadius = UDim.new(1,0)
    BarCorner.Parent = Bar

    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new((Default-Min)/(Max-Min),0,1,0)
    Fill.BackgroundColor3 = Color3.fromRGB(0,0,0)
    Fill.Parent = Bar

    local FillCorner = Instance.new("UICorner")
    FillCorner.CornerRadius = UDim.new(1,0)
    FillCorner.Parent = Fill

    local dragging = false

    Bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
        end
    end)

    Bar.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)

    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local size = math.clamp(
                (input.Position.X - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X,
                0,1
            )
            Fill.Size = UDim2.new(size,0,1,0)
            local Value = math.floor((Min + (Max-Min)*size))
            Title.Text = Name .. " : " .. Value
            Callback(Value)
        end
    end)

end

return TabFunctions
