-- ============================================
-- ZMZ SHRINK GAME v3.0
-- [UPD5] +1 Penggemar per Langkah
-- ============================================

print("🚀 ZmZ Shrink Game Loaded!")
print("📌 [UPD5] +1 Penggemar per Langkah")

-- ============================================
-- LIBRARY KAVO
-- ============================================
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/Kavo.lua"))()
local Window = Library.CreateLib("🌀 ZmZ Shrink Game", "DarkTheme")

-- ============================================
-- MAIN TAB
-- ============================================
local MainTab = Window:NewTab("Main")
local MainSection = MainTab:NewSection("Fitur Utama")

-- ============================================
-- VARIABEL
-- ============================================
local Players = game:GetService("Players")
local Player = Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

-- Data player
local PlayerData = {
    Fans = 0,
    Steps = 0,
    Height = 5,
    Shrink = 0,
    Muscle = 1,
    Rating = 98,
    Score = 0,
    Level = 1,
    Streak = 0,
    MaxStreak = 0,
    Jumps = 0,
}

-- Config
local Config = {
    AutoFarm = false,
    AutoJump = false,
    AutoWalk = false,
    AutoKick = false,
    FarmSpeed = 0.5,
    WalkSpeed = 16,
    JumpPower = 50,
    KickCooldown = 0,
}

-- ============================================
-- FUNGSI UTAMA
-- ============================================

-- +1 Penggemar per Langkah
local function addFan()
    PlayerData.Fans = PlayerData.Fans + 1
    PlayerData.Steps = PlayerData.Steps + 1
    PlayerData.Score = PlayerData.Score + 3
    PlayerData.Streak = PlayerData.Streak + 1
    
    if PlayerData.Streak > PlayerData.MaxStreak then
        PlayerData.MaxStreak = PlayerData.Streak
    end
    
    updateUI()
end

-- +1 Shrink per Step
local function addShrink()
    PlayerData.Shrink = PlayerData.Shrink + 1
    updateUI()
end

-- +1 Otot per Step
local function addMuscle()
    PlayerData.Muscle = PlayerData.Muscle + 0.01
    updateUI()
end

-- +1 Tinggi per Lompatan
local function addHeight()
    PlayerData.Jumps = PlayerData.Jumps + 1
    PlayerData.Height = PlayerData.Height + 1
    PlayerData.Score = PlayerData.Score + 5
    updateUI()
end

-- Update Rating
local function updateRating()
    local shrinkPenalty = PlayerData.Shrink * 0.3
    local muscleBonus = PlayerData.Muscle * 0.2
    local fanBonus = PlayerData.Fans * 0.01
    local streakBonus = PlayerData.Streak * 0.02
    
    PlayerData.Rating = math.min(100, math.max(0, 
        98 - shrinkPenalty + muscleBonus + fanBonus + streakBonus
    ))
end

-- Update Level
local function updateLevel()
    local newLevel = math.floor(PlayerData.Score / 100) + 1
    if newLevel ~= PlayerData.Level then
        PlayerData.Level = newLevel
        print("🎉 Level UP! Level:", PlayerData.Level)
    end
end

-- ============================================
-- UI DELTA EXECUTOR
-- ============================================

-- Main Tab - Auto Farm
MainSection:NewToggle("🤖 Auto Farm", "Auto farm otomatis", function(state)
    Config.AutoFarm = state
    print("🤖 Auto Farm:", state and "ON" or "OFF")
end)

MainSection:NewSlider("⚡ Kecepatan Farm", "Delay antar aksi", 0.1, 2, 0.5, function(val)
    Config.FarmSpeed = val
end)

MainSection:NewButton("🦘 Lompat +1 Tinggi", "Lompat manual", function()
    addHeight()
    print("🦘 Lompat! Tinggi:", PlayerData.Height)
end)

MainSection:NewButton("⚽ Tendang Bola +10 Skor", "Kick bola", function()
    PlayerData.Score = PlayerData.Score + 10
    updateRating()
    print("⚽ Bola ditendang! Skor:", PlayerData.Score)
end)

-- ============================================
-- AUTO TAB
-- ============================================
local AutoTab = Window:NewTab("Auto")
local AutoSection = AutoTab:NewSection("Auto Farm")

AutoSection:NewToggle("🔄 Auto Jump", "Lompat otomatis", function(state)
    Config.AutoJump = state
    print("🔄 Auto Jump:", state and "ON" or "OFF")
end)

AutoSection:NewToggle("🚶 Auto Walk", "Jalan otomatis (WASD)", function(state)
    Config.AutoWalk = state
    print("🚶 Auto Walk:", state and "ON" or "OFF")
    
    if state then
        firekeyboardevent(0x57, "W", 1)
        wait(0.1)
        firekeyboardevent(0x41, "A", 1)
    else
        firekeyboardevent(0x57, "W", 0)
        firekeyboardevent(0x41, "A", 0)
    end
end)

AutoSection:NewToggle("⚽ Auto Kick", "Tendang bola otomatis", function(state)
    Config.AutoKick = state
    print("⚽ Auto Kick:", state and "ON" or "OFF")
end)

AutoSection:NewSlider("🏃 Walk Speed", "Kecepatan jalan", 10, 100, 16, function(val)
    Config.WalkSpeed = val
    if Humanoid then
        Humanoid.WalkSpeed = val
    end
end)

AutoSection:NewSlider("🦘 Jump Power", "Kekuatan lompat", 20, 200, 50, function(val)
    Config.JumpPower = val
    if Humanoid then
        Humanoid.JumpPower = val
    end
end)

-- ============================================
-- STATS TAB
-- ============================================
local StatsTab = Window:NewTab("Stats")
local StatsSection = StatsTab:NewSection("Statistik Player")

StatsSection:NewLabel("⭐ Penggemar: 0")
StatsSection:NewLabel("👣 Langkah: 0")
StatsSection:NewLabel("📏 Tinggi: 5 ft")
StatsSection:NewLabel("🌀 Shrink: 0%")
StatsSection:NewLabel("💪 Otot: 1x")
StatsSection:NewLabel("📊 Rating: 98%")
StatsSection:NewLabel("🏆 Skor: 0")
StatsSection:NewLabel("📈 Level: 1")
StatsSection:NewLabel("🔥 Streak: 0")
StatsSection:NewLabel("👑 Max Streak: 0")
StatsSection:NewLabel("🦘 Jumps: 0")

-- ============================================
-- UPDATE UI FUNCTION
-- ============================================
function updateUI()
    for _, label in pairs(StatsSection:GetChildren()) do
        if label:IsA("TextLabel") then
            local text = label.Text
            if text:find("⭐ Penggemar") then
                label.Text = "⭐ Penggemar: " .. PlayerData.Fans
            elseif text:find("👣 Langkah") then
                label.Text = "👣 Langkah: " .. PlayerData.Steps
            elseif text:find("📏 Tinggi") then
                label.Text = "📏 Tinggi: " .. string.format("%.1f ft", PlayerData.Height)
            elseif text:find("🌀 Shrink") then
                label.Text = "🌀 Shrink: " .. string.format("%.1f%%", PlayerData.Shrink)
            elseif text:find("💪 Otot") then
                label.Text = "💪 Otot: " .. string.format("%.1fx", PlayerData.Muscle)
            elseif text:find("📊 Rating") then
                label.Text = "📊 Rating: " .. string.format("%.0f%%", PlayerData.Rating)
            elseif text:find("🏆 Skor") then
                label.Text = "🏆 Skor: " .. PlayerData.Score
            elseif text:find("📈 Level") then
                label.Text = "📈 Level: " .. PlayerData.Level
            elseif text:find("🔥 Streak") then
                label.Text = "🔥 Streak: " .. PlayerData.Streak
            elseif text:find("👑 Max Streak") then
                label.Text = "👑 Max Streak: " .. PlayerData.MaxStreak
            elseif text:find("🦘 Jumps") then
                label.Text = "🦘 Jumps: " .. PlayerData.Jumps
            end
        end
    end
end

-- ============================================
-- LOOP AUTO FARM
-- ============================================
spawn(function()
    while wait(Config.FarmSpeed) do
        if Config.AutoFarm then
            addFan()
            addShrink()
            addMuscle()
            updateRating()
            updateLevel()
            updateUI()
        end
        
        if Config.AutoJump and Humanoid then
            Humanoid.Jump = true
            wait(0.5)
            addHeight()
        end
        
        if Config.AutoKick then
            if Config.KickCooldown <= 0 then
                PlayerData.Score = PlayerData.Score + 10
                updateRating()
                Config.KickCooldown = 10
                print("⚽ Auto Kick!")
            else
                Config.KickCooldown = Config.KickCooldown - 1
            end
        end
        
        if Config.AutoWalk then
            firekeyboardevent(0x57, "W", 1)
            firekeyboardevent(0x41, "A", 1)
        end
    end
end)

-- ============================================
-- DETEKSI LANGKAH (WASD)
-- ============================================
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    
    local keys = {
        Enum.KeyCode.W, Enum.KeyCode.A, 
        Enum.KeyCode.S, Enum.KeyCode.D,
        Enum.KeyCode.Up, Enum.KeyCode.Down,
        Enum.KeyCode.Left, Enum.KeyCode.Right
    }
    
    for _, key in pairs(keys) do
        if input.KeyCode == key then
            if not Config.AutoFarm then
                addFan()
                addShrink()
                addMuscle()
                updateRating()
                updateLevel()
                updateUI()
            end
            break
        end
    end
    
    if input.KeyCode == Enum.KeyCode.Space then
        addHeight()
        updateUI()
    end
end)

-- ============================================
-- DETEKSI LOMPATAN
-- ============================================
if Humanoid then
    Humanoid.StateChanged:Connect(function(oldState, newState)
        if newState == Enum.HumanoidStateType.Jumping then
            addHeight()
            updateUI()
        end
    end)
end

-- ============================================
-- NOTIFIKASI
-- ============================================
print("✅ ZmZ Shrink Game v3.0 Loaded!")
print("📌 [UPD5] +1 Penggemar per Langkah")
print("📌 Gunakan WASD untuk langkah")
print("📌 Spasi untuk lompat")

game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "ZmZ Shrink Game",
    Text = "[UPD5] +1 Penggemar per Langkah",
    Duration = 5,
    Icon = "rbxassetid://4483345998"
})
