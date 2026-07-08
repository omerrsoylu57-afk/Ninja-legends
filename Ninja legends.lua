-- Servisler
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

-- GUI Kurulumu
local ScreenGui = Instance.new("ScreenGui", LocalPlayer:WaitForChild("PlayerGui"))
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 220, 0, 160)
MainFrame.Position = UDim2.new(0.5, -110, 0.4, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(45, 45, 45)

local CoinLabel = Instance.new("TextLabel", MainFrame)
CoinLabel.Size = UDim2.new(1, 0, 0, 50)
CoinLabel.Text = "Coin: Yükleniyor..."
CoinLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
CoinLabel.BackgroundTransparency = 1

local BuyAllButton = Instance.new("TextButton", MainFrame)
BuyAllButton.Size = UDim2.new(0.8, 0, 0, 60)
BuyAllButton.Position = UDim2.new(0.1, 0, 0.6, 0)
BuyAllButton.Text = "Hepsini Al (Auto)"
BuyAllButton.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
BuyAllButton.TextColor3 = Color3.fromRGB(255, 255, 255)

-- MANTIKSAL KISIM
-- leaderstats'dan coin miktarını çeker
local function updateCoinDisplay()
    local leaderstats = LocalPlayer:FindFirstChild("leaderstats")
    if leaderstats and leaderstats:FindFirstChild("Coins") then
        CoinLabel.Text = "Coin: " .. tostring(leaderstats.Coins.Value)
    end
end

-- Sunucuya "Tümünü Al" komutu gönderir
local function buyAllPets()
    -- 'RemoteEvent' ismini oyunun kendi ismine göre güncellemelisin
    local event = ReplicatedStorage:FindFirstChild("BuyAllPetsEvent") 
    
    if event then
        event:FireServer() -- Sunucuya isteği gönderir
        print("Satın alma isteği gönderildi.")
    else
        warn("BuyAllPetsEvent bulunamadı! Lütfen oyunun RemoteEvent ismini kontrol et.")
    end
end

-- Bağlantılar
BuyAllButton.MouseButton1Click:Connect(buyAllPets)

-- Güncelleme Döngüsü
task.spawn(function()
    while true do
        updateCoinDisplay()
        task.wait(0.5) -- Her yarım saniyede bir günceller
    end
end)
