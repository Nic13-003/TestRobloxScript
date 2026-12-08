local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local CoreGui = game:GetService("CoreGui")


--// REMOVE OLD GUI
local function ClearOldUI()
    local nameToFind = "NothingHubScript"
    
    for _, v in pairs(PlayerGui:GetChildren()) do
        if v.Name == nameToFind then
            v:Destroy()
        end
    end
    
    pcall(function()
        for _, v in pairs(CoreGui:GetChildren()) do
            if v.Name == nameToFind then
                v:Destroy()
            end
        end
    end)
end
ClearOldUI()

--// MAKE NEW GUI
local CheatingGui = Instance.new("ScreenGui")
CheatingGui.Name = "NothingHubScript"
CheatingGui.Parent = PlayerGui
CheatingGui.Enabled = true
CheatingGui.ResetOnSpawn = false

--// OPEN FUNCTIONS

local function CreateFrame()
-- MAIN FRAME
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = CheatingGui
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Size = UDim2.new(0, 600, 0, 400)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(57, 57, 57)
MainFrame.BackgroundTransparency = 0.1

local MainFrameUICorner = Instance.new("UICorner")
MainFrameUICorner.CornerRadius = UDim.new(0, 4)
MainFrameUICorner.Parent = MainFrame

local MainFrameUIStroke = Instance.new("UIStroke")
MainFrameUIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
MainFrameUIStroke.Color = Color3.fromRGB(0, 0, 0)
MainFrameUIStroke.Thickness = 2
MainFrameUIStroke.Parent = MainFrame

-- FRAME DRAG SCRIPT
local UserInputService = game:GetService("UserInputService")
local dragging, dragInput, dragStart, startPos

local function update(input)
    local delta = input.Position - dragStart
    MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)
end

local function CreateModule()
    --// LOADING LABEL
    local LoadingText = Instance.new("TextLabel")
    LoadingText.Name = "LoadingText"
    LoadingText.Parent = CheatingGui
    LoadingText.AnchorPoint = Vector2.new(0.5, 0.5)
    LoadingText.Size = UDim2.new(0, 400, 0, 50)
    LoadingText.Position = UDim2.new(0.5, 0, 0.5, 0)
    LoadingText.BackgroundTransparency = 1
    LoadingText.TextScaled = true
    LoadingText.TextColor3 = Color3.fromRGB(255, 255, 255)
    LoadingText.Text = "Loading Frame..."
    LoadingText.TextStrokeTransparency = 0
    --Loading Text UISTROKE
    local LLUIStroke = Instance.new("UIStroke", LoadingText)
    LLUIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    LLUIStroke.Color = Color3.fromRGB(0, 0, 0)
    LLUIStroke.Thickness = 2
    LLUIStroke.Parent = MainFrame
    
    task.wait(3)
    LoadingText:Destroy()
    CreateFrame()
end

CreateModule()
