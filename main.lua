-- استخدام الرابط الرسمي المضمون (بدون خطأ 404)
local Library = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))()

local Window = Library:MakeWindow({
    Name = " Hub | V3.0",
    HidePremium = true,
    SaveConfig = true,
    ConfigFolder = "OrionTest",
    IntroText = "Loading Nar Hub..."
})

-- ================================================================
-- 🌌 نظام تثبيت خلفية المجرة داخل السكربت
-- ================================================================
local myAsset = "rbxassetid://88848481844181"

task.spawn(function()
    while task.wait(0.5) do
        pcall(function()
            local gui = game:GetService("CoreGui"):FindFirstChild("Orion")
            if gui then
                local main = gui:FindFirstChild("Main")
                if main then
                    -- إخفاء السواد عشان تظهر المجرة
                    main.BackgroundTransparency = 1
                    for _, child in pairs(main:GetDescendants()) do
                        if child:IsA("Frame") and (child.Name == "Content" or child.Name == "Container") then
                            child.BackgroundTransparency = 1
                        end
                    end

                    -- وضع الصورة داخل إطار السكربت بالضبط
                    if not main:FindFirstChild("NarFinalBG") then
                        local bg = Instance.new("ImageLabel")
                        bg.Name = "NarFinalBG"
                        bg.Parent = main
                        bg.Size = UDim2.new(1, 0, 1, 0)
                        bg.Position = UDim2.new(0, 0, 0, 0)
                        bg.Image = myAsset
                        bg.ZIndex = 0 -- خلف الأزرار
                        bg.BackgroundTransparency = 1
                        bg.ScaleType = Enum.ScaleType.Crop
                        
                        local corner = Instance.new("UICorner")
                        corner.CornerRadius = UDim.new(0, 10)
                        corner.Parent = bg
                    end
                end
            end
        end)
    end
end)
-- ================================================================

-- ─── تبويب المطورين ───
local Tab = Window:MakeTab({ Name = "حقوق مطورين", Icon = "rbxassetid://4483345998" })

Tab:AddButton({
	Name = "نسخ يوزر 1xt86",
	Callback = function() setclipboard("1xt86") end
})

Tab:AddButton({
	Name = "نسخ يوزر nar_0.6",
	Callback = function() setclipboard("nar_0.6") end
})

Library:Init()
