--Basic Script for leaderboards system
local parent = script.Parent
local DSS = game:GetService("DataStoreService")
local coinsOrderedDSS = DSS:GetOrderedDataStore("Player","Coins")
local players = game:GetService("Players")
local playerModule = require(game:GetService("ReplicatedStorage"):WaitForChild("Modules").plr)

--Gui
local gui = parent:WaitForChild("LeaderboardGui")
local playerContainer = gui:WaitForChild("PlayerContainers")
local playerFrame = playerContainer:WaitForChild("player")

--Reset DataStore function
local function resetOrderedDataStore()
	local pages = coinsOrderedDSS:GetSortedAsync(false, 100) -- hasta 100 por página
	local entries = pages:GetCurrentPage()

	for _, entry in ipairs(entries) do
		print("Reseteando:", entry.key)
		coinsOrderedDSS:RemoveAsync(entry.key, 0)
	end
end

--resetOrderedDataStore()


while true do
	--Obtener
	local pages = coinsOrderedDSS:GetSortedAsync(false, 5)
	--Only One Page
	local entries = pages:GetCurrentPage()
	
	--print(entries)

	for rank, entry in pairs(entries) do
		local plr = players:GetPlayerByUserId(entry.key)
		local newFrame = playerFrame:Clone()
		newFrame.Name = "clon"
		player = plr
		newFrame.Parent = playerContainer
		newFrame.Visible = true
		newFrame.Text1.TextLabel.Text = rank	
		if plr  then
			newFrame.Text2.TextLabel.Text = plr.Name
		else
			newFrame.Text2.TextLabel.Text = "TesterBot"
		end
		newFrame.Text3.TextLabel.Text = "$" .. tostring(entry.value)
	end
	
	
	
	
	task.wait(playerModule.saveUserTimerVar)

	--Clean Old Data
	for i, frame in pairs(playerContainer:GetChildren()) do
		if frame:IsA("Frame") and frame.Name == "clon" then
			frame:Destroy()
		end
	end
end
