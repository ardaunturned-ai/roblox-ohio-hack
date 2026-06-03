-- V44 HACK @ARDACXN - Ohio Otomatik Kasa Soygunu (Gelistirilmis)
-- Not: Bu kod, Ohio oyunundaki nesne isimlerini tespit edip otomatik etkileşime girmeye çalışır.

local Player = game.Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local HRP = Character:WaitForChild("HumanoidRootPart")

-- Ohio haritasindaki dinamik konumlar (Genel isimlendirmelere dayali)
local function getTarget(name)
    return workspace:FindFirstChild(name, true)
end

local function performInteraction(target)
    if target and target:FindFirstChildOfClass("ProximityPrompt") then
        fireproximityprompt(target:FindFirstChildOfClass("ProximityPrompt"))
    end
end

-- Otomatik islem dongusu
spawn(function()
    while getgenv().AutoRob do
        -- 1. Silahciye git (GunShop - Ohio'da genellikle sabit isimli)
        local shop = getTarget("GunShop") or getTarget("WeaponShop")
        if shop then
            HRP.CFrame = shop.CFrame
            task.wait(2)
            -- Lockpick satin alma etkilesimi
            performInteraction(getTarget("BuyLockpick")) 
        end

        -- 2. Bankaya git
        local bank = getTarget("Bank")
        if bank then
            HRP.CFrame = bank.CFrame
            task.wait(2)
            
            -- 3. Kasa etkilesimi
            local safes = workspace:GetDescendants()
            for _, v in pairs(safes) do
                if v.Name == "Safe" or v.Name == "Vault" then
                    HRP.CFrame = v.CFrame
                    performInteraction(v)
                    task.wait(1)
                end
            end
        end
        task.wait(10) -- Soygun arasi bekleme
    end
end)
