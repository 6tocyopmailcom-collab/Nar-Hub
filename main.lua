-- استخدام الرابط الرسمي للمكتبة (Orion)
local Library = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))()

local Window = Library:MakeWindow({
    Name = "Nar Hub | V3.0",
    HidePremium = true,
    SaveConfig = true,
    ConfigFolder = "OrionTest",
    IntroText = "Loading Nar Hub..."
})

-- ================================================================
-- 🌌 نظام تثبيت خلفية المجرة
-- ================================================================
local myAsset = "rbxassetid://88848481844181"

task.spawn(function()
    while task.wait(1) do
        pcall(function()
            local gui = game:GetService("CoreGui"):FindFirstChild("Orion")
            if gui then
                local main = gui:FindFirstChild("Main")
                if main and not main:FindFirstChild("NarBG") then
                    main.BackgroundTransparency = 1
                    local bg = Instance.new("ImageLabel")
                    bg.Name = "NarBG"
                    bg.Parent = main
                    bg.Size = UDim2.new(1, 0, 1, 0)
                    bg.Image = myAsset
                    bg.ZIndex = 0
                    bg.BackgroundTransparency = 1
                    bg.ScaleType = Enum.ScaleType.Crop
                    Instance.new("UICorner", bg).CornerRadius = UDim.new(0, 10)
                end
            end
        end)
    end
end)

-- ─── تبويب المطورين ───
local Tab = Window:MakeTab({ Name = "حقوق مطورين", Icon = "rbxassetid://4483345998" })

local function CreateCard(username, displayName, role, roleColor)
    Tab:AddButton({
        Name = "نسخ يوزر " .. displayName .. " (@" .. username .. ")",
        Callback = function()
            if setclipboard then
                setclipboard(username)
                print("تم نسخ اليوزر: " .. username)
            else
                print("المشغل لا يدعم النسخ التلقائي")
            end
        end
    })
end

Tab:AddSection({ Name = "⭐ يوزر تيك" })
CreateCard("1xt86", "1xt86", "⭐ يوزر تيك", Color3.fromRGB(100, 200, 255))
CreateCard("nar_0.6", "nar_0.6", "⭐ يوزر تيك", Color3.fromRGB(100, 200, 255))

Tab:AddSection({ Name = "🔧 مطورين روبلوكس" })
CreateCard("mx091mi", "i2M", "🔧 مطور روبلوكس", Color3.fromRGB(255, 165, 0))
CreateCard("xc_tth", "Daffy", "🔧 مطور روبلوكس", Color3.fromRGB(255, 165, 0))

Library:Init()
