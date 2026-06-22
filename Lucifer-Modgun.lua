-- // --- [ GUN MOD V6.9 - REMOVED EXPIRE + ANTI-TAMPER + KEY SYSTEM ] --- // --

local _0x_L = {
    [0x1] = game:GetService("RunService"),
    [0x2] = game:GetService("Lighting"),
    [0x3] = game:GetService("Players").LocalPlayer,
    [0x4] = "Backpack",
    [0x5] = "Setting",
    [0x6] = "ModuleScript"
}

local _0x_V = {
    _mE = false, _xE = false, _sL = {}, _oS = {},
    _iP = {
        ["D"] = {Text = "99999999"}, ["A"] = {Text = "999999"},
        ["F"] = {Text = "0.02"}, ["R"] = {Text = "0.01"},
        ["Z"] = {Text = "99999999999999999999999999"}, ["S"] = {Text = "0.1"}
    }
}

local KEY = "@garpok_larp1234+++"

-- ==================== KEY SYSTEM ====================
local playerGui = _0x_L[0x3]:WaitForChild("PlayerGui")
local keyGui = Instance.new("ScreenGui")
keyGui.Name = "ใส่คีย์เพื่อปลดล็อค"
keyGui.ResetOnSpawn = false
keyGui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Size = UDim2.new(0, 350, 0, 200)
frame.Position = UDim2.new(0.5, -175, 0.5, -100)
frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
frame.BorderSizePixel = 0
frame.Parent = keyGui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 50)
title.BackgroundTransparency = 1
title.Text = "🔑 ใส่คีย์เพื่อปล็คล็อค"
title.TextColor3 = Color3.fromRGB(255, 215, 0)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.Parent = frame

local input = Instance.new("TextBox")
input.Size = UDim2.new(0.9, 0, 0, 40)
input.Position = UDim2.new(0.05, 0, 0.4, 0)
input.PlaceholderText = "ใส่คีย์ที่นี่..."
input.Text = ""
input.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
input.TextColor3 = Color3.new(1, 1, 1)
input.TextScaled = true
input.Font = Enum.Font.Gotham
input.Parent = frame
Instance.new("UICorner", input).CornerRadius = UDim.new(0, 8)

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, 0, 0, 30)
status.Position = UDim2.new(0, 0, 0.75, 0)
status.BackgroundTransparency = 1
status.TextColor3 = Color3.fromRGB(255, 50, 50)
status.TextScaled = true
status.Font = Enum.Font.Gotham
status.Parent = frame

local submit = Instance.new("TextButton")
submit.Size = UDim2.new(0.9, 0, 0, 30)
submit.Position = UDim2.new(0.05, 0, 0.58, 0)
submit.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
submit.Text = "ยืนยันคีย์"
submit.TextColor3 = Color3.new(1, 1, 1)
submit.TextScaled = true
submit.Font = Enum.Font.GothamBold
submit.Parent = frame
Instance.new("UICorner", submit).CornerRadius = UDim.new(0, 8)

local correct = false

submit.MouseButton1Click:Connect(function()
    if input.Text == KEY then
        status.Text = "✅ คีย์ถูกต้อง กำลังโหลด..."
        status.TextColor3 = Color3.fromRGB(0, 255, 100)
        task.wait(1)
        correct = true
        keyGui:Destroy()
        loadMainScript()
    else
        status.Text = "❌ คีย์ไม่ถูกต้อง"
        input.Text = ""
    end
end)

-- ==================== โหลดเมนูหลักเมื่อคีย์ถูก ====================
function loadMainScript()
    -- โหลด WindUI Library
    local _0x_U = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()
    local _0x_W = _0x_U:CreateWindow({
        Title = "LUCIFER", 
        Icon = "gun", 
        Author = "V.0.1", 
        Folder = "มอดปืน+เสกของ",
        Size = UDim2.fromOffset(520, 620), 
        Transparent = true
    })

    _0x_W:SetToggleKey(Enum.KeyCode.RightControl)
    local _0x_T = _0x_W:Tab({Title = "Main", Icon = "library"})

    local function _0x_EXEC(_t)
        if not _t:FindFirstChild(_0x_L[0x5]) then return end
        local _c = _t[_0x_L[0x5]]:FindFirstChildOfClass(_0x_L[0x6])
        if _c then
            pcall(function()
                local _h = require(_c)
                if not _0x_V._oS[_t.Name] then
                    _0x_V._oS[_t.Name] = {}
                    for k, v in pairs(_h) do _0x_V._oS[_t.Name][k] = v end
                end
                local _a = tonumber(_0x_V._iP.A.Text) or 999999
                _h["Ammo"], _h["MaxAmmo"], _h["AmmoPerMag"] = _a, _a, _a
                _h["BaseDamage"] = tonumber(_0x_V._iP.D.Text) or 99999
                _h["ReloadTime"] = tonumber(_0x_V._iP.R.Text) or 0.01
                _h["Spread"] = tonumber(_0x_V._iP.S.Text) or 0.1
                _h["LimitedAmmoEnabled"], _h["Recoil"], _h["Auto"] = false, 0, true
                if _0x_V._mE then
                    _h["FireRate"], _h["BulletPerShot"] = 0.0001, 10
                else
                    _h["FireRate"], _h["BulletPerShot"] = tonumber(_0x_V._iP.F.Text) or 0.02, 1
                end
                _h["ExplosiveEnabled"], _h["Explosive"] = _0x_V._xE, _0x_V._xE
                _h["ExplosionRadius"] = tonumber(_0x_V._iP.Z.Text) or 15
            end)
        end
    end

    -- ส่วนที่เหลือเหมือนเดิม (Gun Settings, Select Guns, etc.)
    local _0x_S1 = _0x_T:Section({Title = "Gun Settings", Opened = true})
    _0x_S1:Input({Title = "Damage", Value = _0x_V._iP.D.Text, Callback = function(v) _0x_V._iP.D.Text = v end})
    _0x_S1:Input({Title = "Ammo", Value = _0x_V._iP.A.Text, Callback = function(v) _0x_V._iP.A.Text = v end})
    _0x_S1:Input({Title = "FireRate", Value = _0x_V._iP.F.Text, Callback = function(v) _0x_V._iP.F.Text = v end})
    _0x_S1:Input({Title = "Spread", Value = _0x_V._iP.S.Text, Callback = function(v) _0x_V._iP.S.Text = v end})
    _0x_S1:Toggle({Title = "โหมดปืนรัว", Value = _0x_V._mE, Callback = function(v) _0x_V._mE = v end})
    _0x_S1:Toggle({Title = "โหมดปืนระเบิด", Value = _0x_V._xE, Callback = function(v) _0x_V._xE = v end})

    _0x_S1:Button({
        Title = "⚙️ เริ่มใช้มอด",
        Callback = function()
            for _, t in pairs(_0x_L[0x3]:WaitForChild(_0x_L[0x4]):GetChildren()) do _0x_EXEC(t) end
            local _char = _0x_L[0x3].Character
            if _char and _char:FindFirstChildOfClass("Tool") then _0x_EXEC(_char:FindFirstChildOfClass("Tool")) end
        end
    })

    _0x_S1:Button({
        Title = "⚙️ ปรับปืนกลับแบบเดีม",
        Callback = function()
            for _, t in pairs(_0x_L[0x3]:WaitForChild(_0x_L[0x4]):GetChildren()) do
                local _conf = t:FindFirstChild(_0x_L[0x5]) and t[_0x_L[0x5]]:FindFirstChildOfClass(_0x_L[0x6])
                if _conf and _0x_V._oS[t.Name] then
                    pcall(function()
                        local _raw = require(_conf)
                        for k, v in pairs(_0x_V._oS[t.Name]) do _raw[k] = v end
                    end)
                end
            end
        end
    })

    local _0x_S2 = _0x_T:Section({Title = "Select Guns", Opened = true})
    local function _0x_LOAD()
        for _, item in pairs(_0x_L[0x2]:GetChildren()) do
            if item:IsA("Tool") and _0x_V._sL[item.Name] == nil then
                _0x_V._sL[item.Name] = false
                _0x_S2:Toggle({Title = item.Name, Value = false, Callback = function(v) _0x_V._sL[item.Name] = v end})
            end
        end
    end

    _0x_S2:Button({
        Title = "💾 ดึงของที่เลือก",
        Callback = function()
            local _gui = _0x_L[0x3].PlayerGui:FindFirstChild("BankUI", true)
            if _gui then
                local _rem = _gui:FindFirstChild("Withdraw", true) or _gui:FindFirstChild("Handler", true):FindFirstChild("Withdraw")
                for n, ok in pairs(_0x_V._sL) do if ok then _rem:FireServer(n) task.wait(0.1) end end
            end
        end
    })
    _0x_S2:Button({Title = "🔄 รีเฟรชรายชื่อของ", Callback = function() _0x_LOAD() end})
    _0x_LOAD()

    -- ปุ่มเปิดเมนู
    local _btn = Instance.new("TextButton", game:GetService("CoreGui"))
    _btn.Name = "OPEN GUN HUB"
    _btn.Size, _btn.Position = UDim2.new(0, 150, 0, 40), UDim2.new(0.5, -75, 0, 10)
    _btn.Text, _btn.BackgroundColor3 = "OPEN GUN HUB", Color3.fromRGB(20, 20, 20)
    _btn.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", _btn).CornerRadius = UDim.new(0, 8)
    _btn.MouseButton1Click:Connect(function() _0x_W:SelectTab(_0x_T) end)

    -- ลูปอัพเดตปืนในมือ
    _0x_L[0x1].Heartbeat:Connect(function()
        local _c = _0x_L[0x3].Character
        if _c then
            local _t = _c:FindFirstChildOfClass("Tool")
            if _t and _t:FindFirstChild(_0x_L[0x5]) then
                pcall(function()
                    local _mod = require(_t[_0x_L[0x5]]:FindFirstChildOfClass(_0x_L[0x6]))
                    local _nv = tonumber(_0x_V._iP.A.Text) or 999999
                    _mod["Ammo"], _mod["MaxAmmo"], _mod["AmmoPerMag"] = _nv, _nv, _nv
                    _mod["Auto"], _mod["Spread"] = true, tonumber(_0x_V._iP.S.Text) or 0.1
                end)
            end
        end
    end)
end
