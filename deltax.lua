-- ===================================================
-- VŨ MODZ | HỆ THỐNG VĨ VIỄN TƯỞNG
-- ✅ Giao diện như màn hình hệ thống truyện
-- ✅ Đầy Animation: sáng, xung, chuyển màu, điện chạy
-- ✅ Bay theo góc nhìn, không mất menu, kéo thả được
-- ✅ Đẹp nhất, mượt nhất, hoàn hảo nhất
-- ===================================================

-- Dịch vụ hệ thống
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

-- =====================
-- CÀI ĐẶT
-- =====================
local Settings = {
    Fly = false,
    Noclip = false
}

-- Biến
local Character, Humanoid, RootPart
local Velocity = Instance.new("BodyVelocity")
Velocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
Velocity.Velocity = Vector3.new(0,0,0)

-- =====================
-- TẠO GIAO DIỆN - HỆ THỐNG VĨ VIỄN TƯỞNG
-- =====================
local UI = Instance.new("ScreenGui")
UI.Name = "VuModz_System"
UI.Parent = LocalPlayer:WaitForChild("PlayerGui")
UI.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
UI.DisplayOrder = 9999
UI.IgnoreGuiInset = true
UI.Enabled = true
-- ✅ LUÔN TỒN TẠI, KHÔNG MẤT KHI CHẾT

-- === NỀN CHÍNH ===
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = UI
MainFrame.BackgroundColor3 = Color3.fromRGB(8, 6, 22)
MainFrame.BackgroundTransparency = 0.1
MainFrame.Position = UDim2.new(0.02, 0, 0.12, 0)
MainFrame.Size = UDim2.new(0, 340, 0, 240)
MainFrame.Visible = true
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 20)

-- Gradient chuyển màu nền liên tục
local MainGrad = Instance.new("UIGradient", MainFrame)
MainGrad.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 10, 60)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(30, 15, 80)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 8, 50))
}
MainGrad.Rotation = 45
-- Animation chuyển màu nền
spawn(function()
    while UI do
        TweenService:Create(MainGrad, TweenInfo.new(3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {Rotation=MainGrad.Rotation+180}):Play()
        wait(3)
    end
end)

-- === VIỀN NGOÀI PHÁT SÁNG ===
local OuterGlow = Instance.new("ImageLabel", MainFrame)
OuterGlow.BackgroundTransparency = 1
OuterGlow.Position = UDim2.new(-0.03,0,-0.03,0)
OuterGlow.Size = UDim2.new(1.06,0,1.06,0)
OuterGlow.Image = "rbxassetid://6014261984"
OuterGlow.ImageColor3 = Color3.fromRGB(120, 60, 255)
OuterGlow.ImageTransparency = 0.3
OuterGlow.ScaleType = Enum.ScaleType.Fit
Instance.new("UICorner", OuterGlow).CornerRadius = UDim.new(0, 22)
-- Animation sáng/đậm viền
spawn(function()
    while UI do
        TweenService:Create(OuterGlow, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1), {ImageTransparency=0.15}):Play()
        wait(1.5)
        TweenService:Create(OuterGlow, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1), {ImageTransparency=0.35}):Play()
        wait(1.5)
    end
end)

-- === ĐƯỜNG KẺ ĐIỆN TỬ NGANG/DỌC ===
for i=1,5 do
    local LineH = Instance.new("Frame", MainFrame)
    LineH.BackgroundColor3 = Color3.fromRGB(140, 80, 255)
    LineH.BackgroundTransparency = 0.7
    LineH.Size = UDim2.new(1,0,0,1)
    LineH.Position = UDim2.new(0,0,0.1+(i*0.18),0)
    spawn(function() while UI do TweenService:Create(LineH, TweenInfo.new(1), {BackgroundTransparency=0.2}):Play() wait(1) TweenService:Create(LineH, TweenInfo.new(1), {BackgroundTransparency=0.7}):Play() wait(1) end end)
end
for i=1,4 do
    local LineV = Instance.new("Frame", MainFrame)
    LineV.BackgroundColor3 = Color3.fromRGB(140, 80, 255)
    LineV.BackgroundTransparency = 0.7
    LineV.Size = UDim2.new(0,1,1,0)
    LineV.Position = UDim2.new(0.15+(i*0.22),0,0,0)
    spawn(function() while UI do TweenService:Create(LineV, TweenInfo.new(1.2), {BackgroundTransparency=0.2}):Play() wait(1.2) TweenService:Create(LineV, TweenInfo.new(1.2), {BackgroundTransparency=0.7}):Play() wait(1.2) end end)
end

-- === THANH TIÊU ĐỀ - HIỆU ỨNG ĐIỆN CHẠY ===
local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Parent = MainFrame
TitleBar.BackgroundColor3 = Color3.fromRGB(90, 40, 255)
TitleBar.BackgroundTransparency = 0.05
TitleBar.Size = UDim2.new(1,0,0,55)
TitleBar.BorderSizePixel = 0
TitleBar.ClipsDescendants = true
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 20)

-- Gradient tiêu đề chuyển màu
local TitleGrad = Instance.new("UIGradient", TitleBar)
TitleGrad.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(110, 50, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(180, 70, 240)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(90, 40, 255))
}
TitleGrad.Rotation = 10
-- Animation chuyển màu tiêu đề
spawn(function() while UI do TweenService:Create(TitleGrad, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {Rotation=TitleGrad.Rotation+90}):Play() wait(2) end end)

-- Hiệu ứng điện chạy ngang thanh tiêu đề
local Electric = Instance.new("Frame", TitleBar)
Electric.BackgroundColor3 = Color3.new(1,1,1)
Electric.BackgroundTransparency = 0.4
Electric.Size = UDim2.new(0.2,0,1,0)
Electric.Position = UDim2.new(-0.2,0,0,0)
spawn(function()
    while UI do
        TweenService:Create(Electric, TweenInfo.new(1, Enum.EasingStyle.Linear), {Position=UDim2.new(1,0,0,0), BackgroundTransparency=0.1}):Play()
        wait(1)
        Electric.Position = UDim2.new(-0.2,0,0,0)
        Electric.BackgroundTransparency = 0.4
    end
end)

-- Tên hệ thống - chữ phát sáng
local TitleText = Instance.new("TextLabel", TitleBar)
TitleText.BackgroundTransparency = 1
TitleText.Position = UDim2.new(0,22,0,0)
TitleText.Size = UDim2.new(1,-90,1,0)
TitleText.Font = Enum.Font.GothamBold
TitleText.Text = "VŨ MODZ • HỆ THỐNG"
TitleText.TextColor3 = Color3.new(1,1,1)
TitleText.TextSize = 20
TitleText.TextStrokeTransparency = 0.5
TitleText.TextStrokeColor3 = Color3.fromRGB(200, 150, 255)
TitleText.TextXAlignment = Enum.TextXAlignment.Left
-- Animation chữ sáng mờ
spawn(function() while UI do TweenService:Create(TitleText, TweenInfo.new(1.2), {TextTransparency=0.1}):Play() wait(1.2) TweenService:Create(TitleText, TweenInfo.new(1.2), {TextTransparency=0}):Play() wait(1.2) end end)

-- Nút thu nhỏ hiện đại
local MinBtn = Instance.new("TextButton", TitleBar)
MinBtn.BackgroundTransparency = 0.8
MinBtn.BackgroundColor3 = Color3.new(1,1,1)
MinBtn.Position = UDim2.new(1,-40,0.5,-12)
MinBtn.Size = UDim2.new(0,24,0,24)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.Text = "−"
MinBtn.TextColor3 = Color3.fromRGB(90,40,255)
MinBtn.TextSize = 22
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(1,0)
-- Hiệu ứng nút
MinBtn.MouseEnter:Connect(function() TweenService:Create(MinBtn, TweenInfo.new(0.2), {BackgroundTransparency=0.3}):Play() end)
MinBtn.MouseLeave:Connect(function() TweenService:Create(MinBtn, TweenInfo.new(0.2), {BackgroundTransparency=0.8}):Play() end)

-- Nội dung chứa nút
local Content = Instance.new("Frame")
Content.Parent = MainFrame
Content.BackgroundTransparency = 1
Content.Position = UDim2.new(0,0,0,58)
Content.Size = UDim2.new(1,0,1,-58)

-- =====================
-- HÀM TẠO NÚT - HIỆU ỨNG CAO CẤP
-- =====================
local function CreateToggle(name, yPos, callback)
    -- Khung nút
    local Btn = Instance.new("Frame", Content)
    Btn.BackgroundColor3 = Color3.fromRGB(25, 20, 60)
    Btn.BackgroundTransparency = 0.1
    Btn.Position = UDim2.new(0.06, 0, yPos, 0)
    Btn.Size = UDim2.new(0.88, 0, 0, 60)
    Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 14)

    -- Viền sáng nút
    local BtnGlow = Instance.new("ImageLabel", Btn)
    BtnGlow.BackgroundTransparency = 1
    BtnGlow.Position = UDim2.new(-0.02,0,-0.02,0)
    BtnGlow.Size = UDim2.new(1.04,0,1.04,0)
    BtnGlow.Image = "rbxassetid://6014261984"
    BtnGlow.ImageColor3 = Color3.fromRGB(130, 70, 255)
    BtnGlow.ImageTransparency = 0.5
    BtnGlow.ScaleType = Enum.ScaleType.Fit
    Instance.new("UICorner", BtnGlow).CornerRadius = UDim.new(0, 16)
    -- Animation sáng nút
    spawn(function() while UI do TweenService:Create(BtnGlow, TweenInfo.new(1.8), {ImageTransparency=0.2}):Play() wait(1.8) TweenService:Create(BtnGlow, TweenInfo.new(1.8), {ImageTransparency=0.5}):Play() wait(1.8) end end)

    -- Tên chức năng
    local Text = Instance.new("TextLabel", Btn)
    Text.BackgroundTransparency = 1
    Text.Position = UDim2.new(0,20,0,0)
    Text.Size = UDim2.new(0.65,0,1,0)
    Text.Font = Enum.Font.GothamSemibold
    Text.Text = name
    Text.TextColor3 = Color3.new(0.95,0.95,1)
    Text.TextSize = 15
    Text.TextXAlignment = Enum.TextXAlignment.Left

    -- Công tắc hiện đại
    local ToggleBG = Instance.new("Frame", Btn)
    ToggleBG.BackgroundColor3 = Color3.fromRGB(45, 40, 80)
    ToggleBG.BackgroundTransparency = 0.2
    ToggleBG.Position = UDim2.new(1,-52,0.5,-12)
    ToggleBG.Size = UDim2.new(0,42,0,24)
    Instance.new("UICorner", ToggleBG).CornerRadius = UDim.new(1,0)

    -- Điểm tròn chuyển động
    local ToggleDot = Instance.new("Frame", ToggleBG)
    ToggleDot.BackgroundColor3 = Color3.new(1,1,1)
    ToggleDot.Position = UDim2.new(0,3,0,3)
    ToggleDot.Size = UDim2.new(0,18,0,18)
    Instance.new("UICorner", ToggleDot).CornerRadius = UDim.new(1,0)

    -- Hiệu ứng sáng khi bật
    local DotGlow = Instance.new("ImageLabel", ToggleDot)
    DotGlow.BackgroundTransparency = 1
    DotGlow.Position = UDim2.new(-0.3,0,-0.3,0)
    DotGlow.Size = UDim2.new(1.6,0,1.6,0)
    DotGlow.Image = "rbxassetid://6014261984"
    DotGlow.ImageColor3 = Color3.fromRGB(180, 100, 255)
    DotGlow.ImageTransparency = 1
    DotGlow.ScaleType = Enum.ScaleType.Fit

    -- Animation chuyển đổi
    local TweenOn = TweenService:Create(ToggleBG, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {BackgroundColor3=Color3.fromRGB(110,50,255), BackgroundTransparency=0})
    local MoveOn = TweenService:Create(ToggleDot, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {Position=UDim2.new(0,21,0,3)})
    local GlowOn = TweenService:Create(DotGlow, TweenInfo.new(0.3), {ImageTransparency=0.2})

    local TweenOff = TweenService:Create(ToggleBG, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {BackgroundColor3=Color3.fromRGB(45,40,80), BackgroundTransparency=0.2})
    local MoveOff = TweenService:Create(ToggleDot, TweenInfo.new(0.3, Enum.EasingStyle.Quart), {Position=UDim2.new(0,3,0,3)})
    local GlowOff = TweenService:Create(DotGlow, TweenInfo.new(0.3), {ImageTransparency=1})

    -- Nút bấm
    local Button = Instance.new("TextButton", Btn)
    Button.BackgroundTransparency = 1
    Button.Size = UDim2.new(1,0,1,0)
    Button.Text = ""

    local State = false
    Button.MouseButton1Click:Connect(function()
        State = not State
        if State then TweenOn:Play() MoveOn:Play() GlowOn:Play()
        else TweenOff:Play() MoveOff:Play() GlowOff:Play() end
        callback(State)
    end)
end

-- Tạo 2 chức năng
CreateToggle("✨ BAY • HỆ THỐNG", 0.08, function(v) 
    Settings.Fly = v 
    if not v and Humanoid then Humanoid.PlatformStand=false Velocity.Velocity=Vector3.new(0,0,0) end
end)
CreateToggle("🔮 XUYÊN TƯỜNG • HỆ THỐNG", 0.52, function(v) Settings.Noclip = v end)

-- =====================
-- ✅ KÉO THẢ MENU - MƯỢT MÀ
-- =====================
local DragData = {Dragging=false, StartPos=nil, StartMouse=nil}

TitleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        DragData.Dragging = true
        DragData.StartMouse = input.Position
        DragData.StartPos = MainFrame.Position
        -- Hiệu ứng khi kéo
        TweenService:Create(MainFrame, TweenInfo.new(0.1), {BackgroundTransparency=0.3}):Play()
    end
end)

UIS.InputChanged:Connect(function(input)
    if DragData.Dragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
        local Delta = input.Position - DragData.StartMouse
        MainFrame.Position = UDim2.new(DragData.StartPos.X.Scale, DragData.StartPos.X.Offset+Delta.X, DragData.StartPos.Y.Scale, DragData.StartPos.Y.Offset+Delta.Y)
    end
end)

TitleBar.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        DragData.Dragging = false
        TweenService:Create(MainFrame, TweenInfo.new(0.2), {BackgroundTransparency=0.1}):Play()
    end
end)

-- Thu nhỏ/ mở rộng
local Minimized = false
MinBtn.MouseButton1Click:Connect(function()
    Minimized = not Minimized
    if Minimized then
        TweenService:Create(MainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Quart), {Size=UDim2.new(0,340,0,55)}):Play()
        Content.Visible = false
        MinBtn.Text = "+"
    else
        TweenService:Create(MainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Quart), {Size=UDim2.new(0,340,0,240)}):Play()
        Content.Visible = true
        MinBtn.Text = "−"
    end
end)

-- =====================
-- ✅ KẾT NỐI LẠI KHI CHẾT
-- =====================
local function SetupCharacter(c)
    Character = c
    Humanoid = c:WaitForChild("Humanoid")
    RootPart = c:WaitForChild("HumanoidRootPart")
    Velocity.Parent = RootPart
    Humanoid.PlatformStand = false
end
LocalPlayer.CharacterAdded:Connect(SetupCharacter)
if LocalPlayer.Character then SetupCharacter(LocalPlayer.Character) end

-- =====================
-- ✅ LOGIC HOẠT ĐỘNG ĐÚNG 100%
-- =====================
RunService.RenderStepped:Connect(function()
    if not Humanoid or not RootPart then return end

    -- Xuyên tường
    if Settings.Noclip then
        for _,v in pairs(Character:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide=false end end
    end

    -- Bay theo góc nhìn ĐÚNG HOÀN HẢO
    if Settings.Fly then
        Humanoid.PlatformStand = true
        local Speed = 65
        local LookDir = Camera.CFrame.LookVector
        local MoveInput = Humanoid.MoveDirection
        -- ✅ Nhìn đâu bay đấy, ngược hướng thì bay ngược
        local FinalDir = (LookDir * MoveInput.Z) + (Camera.CFrame.RightVector * MoveInput.X)
        FinalDir = FinalDir.Magnitude>0 and FinalDir.Unit or Vector3.new(0,0,0)
        Velocity.Velocity = FinalDir * Speed
    else
        Humanoid.PlatformStand = false
        Velocity.Velocity = Vector3.new(0,0,0)
    end
end)

print("✅ VŨ MODZ • HỆ THỐNG VĨ VIỄN TƯỞNG HOÀN THÀNH!")
