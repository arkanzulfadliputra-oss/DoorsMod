--[[
    Welcome To
       _____  _____ _____  _____ _____ _______    _____          __  __ _____ _   _  _____ 
  / ____|/ ____|  __ \|_   _|  __ \__   __|  / ____|   /\   |  \/  |_   _| \ | |/ ____|
 | (___ | |    | |__) | | | | |__) | | |    | |  __   /  \  | \  / | | | |  \| | |  __ 
  \___ \| |    |  _  /  | | |  ___/  | |    | | |_ | / /\ \ | |\/| | | | | . ` | | |_ |
  ____) | |____| | \ \ _| |_| |      | |    | |__| |/ ____ \| |  | |_| |_| |\  | |__| |
 |_____/ \_____|_|  \_\_____|_|      |_|     \_____/_/    \_\_|  |_|_____|_| \_|\_____|
                                                                                       
         NOTE : If it doesn't work or doesn't work, the problem is the function section. If there is something wrong, just delete it.
    
    ]]--

local Players = game:GetService("Players")
local Plr = Players.LocalPlayer
local Char = Plr.Character or Plr.CharacterAdded:Wait()
local Backpack = Plr.Backpack
loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/refs/heads/main/Functions.lua"))()

local RightArm = Char:WaitForChild("RightUpperArm")
local LeftArm = Char:WaitForChild("LeftUpperArm")
local RightC1 = RightArm.RightShoulder.C1
local LeftC1 = LeftArm.LeftShoulder.C1

local tool = game:GetObjects("ID AND HTTPS")[1]
tool.Name = "Crucifix"
tool.Parent = Backpack

local equipped = false

tool.Equipped:Connect(function()
    if equipped then return end
    equipped = true
    RightArm.Name = "R_Arm"
    LeftArm.Name = "L_Arm"
    RightArm.RightShoulder.C1 = RightC1 * CFrame.Angles(math.rad(-90), math.rad(-15), 0)
    LeftArm.LeftShoulder.C1 = LeftC1 * CFrame.new(-0.2, -0.3, -0.5) * CFrame.Angles(math.rad(-125), math.rad(25), math.rad(25))
end)

tool.Unequipped:Connect(function()
    if not equipped then return end
    equipped = false
    RightArm.RightShoulder.C1 = RightC1
    LeftArm.LeftShoulder.C1 = LeftC1
    RightArm.Name = "RightUpperArm"
    LeftArm.Name = "LeftUpperArm"
end)

----[[Function]]--------------[[Function]]--------------[[Function]]--------------[[Function]]--------------[[Function]]----------
--[[Note
     If you use it for old people, you can use this even though it's a normal item.
     ]]--

local FunctionOldest = {
	 CustomShop = loadstring(game:HttpGet("https://example.com"))()
} 

local FunctionAchievement = {
	  Achievement = loadstring(game:HttpGet("https://example.com"))()
}

local Notify = {
	 Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))(),
	 FluentUi = loadstring(game:HttpGet("https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua"))()
}
--[[
      NOTE : If you want a notification, search for it yourself until you find it.
      ]]--   

----[[Run Function]]---------------[[Run Function]]---------------[[Run Function]]---------------[[Run Function]]---------------[[Run Function]]---------------[[Run Function]]-----------
FunctionOldest.CustomShop.Require("https://example.com")
FunctionAchievement.Achievement.Require("https://example.com")
-----If Rayfield Was Like This
Notify.Rayfield.Require("https://example.com")
