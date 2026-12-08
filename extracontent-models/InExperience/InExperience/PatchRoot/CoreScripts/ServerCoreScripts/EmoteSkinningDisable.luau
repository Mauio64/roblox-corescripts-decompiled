local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local InsertService = game:GetService("InsertService")

local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local EmoteSkinningController = require(RobloxGui.Modules.Server.EmoteSkinning.EmoteSkinningController)

EmoteSkinningController.new({ Players = Players, InsertService = InsertService }).start()
