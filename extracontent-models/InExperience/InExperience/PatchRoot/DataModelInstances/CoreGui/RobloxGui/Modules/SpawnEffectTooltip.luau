local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local AppStorageService = game:GetService("AppStorageService")

local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local Foundation = require(CorePackages.Packages.Foundation)

local SpawnEffectTooltipApp = require(script.SpawnEffectTooltipApp)

local defineFastInt = game:DefineFastInt("SpawnEffectTooltipDelaySeconds", 3)

local defineFastInt2 = game:DefineFastInt("SpawnEffectTooltipMaxPollSeconds", 60)

local function hasSeenTooltip()
	local success, result = pcall(function()
		return AppStorageService:GetItem("HasSeenFirstSpawnEffect")
	end)

	return success and result == "true"
end

local function markTooltipSeen()
	pcall(function()
		AppStorageService:SetItem("HasSeenFirstSpawnEffect", "true")
		AppStorageService:Flush()
	end)
end

local function showToast()
	local spawnEffectTooltip = Instance.new("ScreenGui")
	spawnEffectTooltip.Name = "SpawnEffectTooltip"
	spawnEffectTooltip.ResetOnSpawn = false
	spawnEffectTooltip.DisplayOrder = 10
	spawnEffectTooltip.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	spawnEffectTooltip.Parent = CoreGui

	local root = ReactRoblox.createRoot(spawnEffectTooltip)
	pcall(function()
		AppStorageService:SetItem("HasSeenFirstSpawnEffect", "true")
		AppStorageService:Flush()
	end)

	root:render(React.createElement(Foundation.FoundationProvider, {
		colorMode = Foundation.Enums.ColorMode.Dark
	}, {
		App = React.createElement(SpawnEffectTooltipApp, {
			onDismissed = function()
				task.defer(function()
					root:unmount()
					spawnEffectTooltip:Destroy()
				end)
			end
		})
	}))
end

local function init()
	if not (game:GetEngineFeature("SpawnEffectPlayedSignal") and game:GetEngineFeature("HasSeenFirstSpawnEffect")) then
		return
	end

	local localPlayer = Players.LocalPlayer

	if not (localPlayer and (game:GetEngineFeature("ReadHasRobloxSubscriptionLua") and localPlayer.HasRobloxSubscription)) then
		return
	end

	local success, result = pcall(function()
		return AppStorageService:GetItem("HasSeenFirstSpawnEffect")
	end)

	if success and result == "true" then
		return
	end

	local function hasSpawnEffectPlayed() -- 1 equivalent call inferred from this helper
		return localPlayer:HasSpawnEffectPlayed()
	end

	task.spawn(function()
		local total = 0

		while not hasSpawnEffectPlayed() do -- inferred equivalent call
			if defineFastInt2 <= total then
				return
			end

			task.wait(0.5)
			total += 0.5
		end

		task.delay(defineFastInt, function()
			local success2, result2 = pcall(function()
				return AppStorageService:GetItem("HasSeenFirstSpawnEffect")
			end)

			if not success2 or result2 ~= "true" then
				showToast()
			end
		end)
	end)
end

return init
