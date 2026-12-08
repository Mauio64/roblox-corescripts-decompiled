local CoreGui = game:GetService("CoreGui")

local InterstitialAdPlayer = script:FindFirstAncestor("InterstitialAdPlayer")
local parent = InterstitialAdPlayer.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local ReactRoblox = require(parent.ReactRoblox)

local AdSession = require(InterstitialAdPlayer.AdSession)
local Environment = require(InterstitialAdPlayer.Environment)
local InterstitialAdPlayerContainer = require(InterstitialAdPlayer.Player.InterstitialAdPlayerContainer)
local Providers = require(InterstitialAdPlayer.Providers)
require(InterstitialAdPlayer.types)

local FFlagLuaAppStudioPrerollAdSimulation = require(InterstitialAdPlayer.Flags.FFlagLuaAppStudioPrerollAdSimulation)

local function screenGui(name: string, displayOrder: number, screenInsets) -- 2 equivalent calls inferred from this helper
	local screenGui2 = Instance.new("ScreenGui")
	screenGui2.Name = name
	screenGui2.DisplayOrder = displayOrder
	screenGui2.IgnoreGuiInset = true
	screenGui2.ResetOnSpawn = false
	screenGui2.ScreenInsets = screenInsets
	screenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	screenGui2.Parent = CoreGui
	return screenGui2
end

local function OverlayStyleLink(p)
	local styleSheet = Foundation.Hooks.useStyleSheet()
	return ReactRoblox.createPortal(React.createElement("StyleLink", { StyleSheet = styleSheet }), p.overlayGui)
end

local function missingField(config): nil | string
	if type(config.video) ~= "string" or config.video == "" then
		return "video"
	end

	if type(config.creativeAssetId) ~= "string" or config.creativeAssetId == "" then
		return "creativeAssetId"
	end

	local trackingData = config.trackingData

	if
		type(trackingData) == "table"
		and type(trackingData.encryptedAdTrackingData) == "string"
		and trackingData.encryptedAdTrackingData ~= ""
		and type(trackingData.encryptionMetadata) == "string"
		and trackingData.encryptionMetadata ~= ""
	then
		return nil
	end

	return "trackingData"
end

return {
	mount = function(props, p)
		local v = missingField(props.config)

		if v then
			warn(`InterstitialAdPlayer: the ad has no valid {v}, so it doesn't play`)
			props.reportResult(AdSession.Result.Failed, 0)
			props.reportReadyToEnter()
			return function() end
		else
			local screenGui2 = screenGui("InterstitialAdPlayer", 1, Enum.ScreenInsets.DeviceSafeInsets) -- inferred equivalent call
			local overlayGui = screenGui("InterstitialAdOverlay", 2, Enum.ScreenInsets.None) -- inferred equivalent call

			local root = ReactRoblox.createRoot(screenGui2)
			root:render(React.createElement(Foundation.FoundationProvider, {
				overlayGui = overlayGui
			}, {
				OverlayStyleLink = React.createElement(OverlayStyleLink, { overlayGui = overlayGui }),
				Providers = React.createElement(Providers, nil, {
					Player = React.createElement(InterstitialAdPlayerContainer, {
						host = props,
						environment = FFlagLuaAppStudioPrerollAdSimulation and p or Environment.default()
					})
				})
			}))

			return function()
				root:unmount()
				screenGui2:Destroy()
				overlayGui:Destroy()
			end
		end
	end
}
