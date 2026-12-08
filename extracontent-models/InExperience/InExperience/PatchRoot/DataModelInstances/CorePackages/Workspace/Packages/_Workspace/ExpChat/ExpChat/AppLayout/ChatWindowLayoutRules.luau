local VRService = game:GetService("VRService")

local ExpChat = script:FindFirstAncestor("ExpChat")
local parent = ExpChat.Parent
local ExpChatShared = require(parent.ExpChatShared)
local Config = require(ExpChat.Config)
local ChatLayoutOffsetsChanged = require(ExpChat.Actions.ChatLayoutOffsetsChanged)
local FIntExpChatRightShiftUnibarOffset = require(ExpChat.Flags.FIntExpChatRightShiftUnibarOffset)
local FIntExpChatRightShiftRobloxIconOffset = require(ExpChat.Flags.FIntExpChatRightShiftRobloxIconOffset)

local Flags = ExpChat.Flags
local FFlagExpChatWindowLayoutRules = require(Flags.FFlagExpChatWindowLayoutRules)
local FFlagExpChatPortraitWidth60IxpEnabled = require(Flags.FFlagExpChatPortraitWidth60IxpEnabled)
local FFlagExpChatPortraitWidth92IxpEnabled = require(Flags.FFlagExpChatPortraitWidth92IxpEnabled)
local FFlagExpChatPortraitWidthLogExposure = require(Flags.FFlagExpChatPortraitWidthLogExposure)
local FFlagExpChatRightShiftRobloxIconIxpEnabled = require(Flags.FFlagExpChatRightShiftRobloxIconIxpEnabled)
local FFlagExpChatRightShiftUnibarIxpEnabled = require(Flags.FFlagExpChatRightShiftUnibarIxpEnabled)
local FFlagExpChatRightShiftLogExposure = require(Flags.FFlagExpChatRightShiftLogExposure)

local logChatWindowLayoutExposure = require(script.Parent.logChatWindowLayoutExposure)

local function isMobilePlatform(p): boolean
	return (p == Enum.Platform.IOS or p == Enum.Platform.Android) and not VRService.VREnabled
end

local developer = {
	WidthScale = 1,
	HeightScale = 1,
	HorizontalAlignment = Enum.HorizontalAlignment.Left,
	VerticalAlignment = Enum.VerticalAlignment.Top
}

local match = {
	orientation = "Portrait",
	displaySize = Enum.DisplaySize.Small,
	platform = isMobilePlatform,
	developer = developer
}

local match2 = {
	orientation = "Landscape",
	displaySize = Enum.DisplaySize.Small,
	platform = isMobilePlatform,
	developer = developer
}

local defineFastString = game:DefineFastString(
	"ExpChatPortraitWidthIxpLayer",
	"User.Communication.ChatOpenedInPortrait.HasChatAccess.UserId"
)

local defineFastString2 = game:DefineFastString(
	"ExpChatRightShiftIxpLayer",
	"User.Communication.ChatOpenedInLandscape.HasChatAccess.UserId"
)

local function logPortraitWidthExposure()
	if FFlagExpChatWindowLayoutRules and FFlagExpChatPortraitWidthLogExposure then
		logChatWindowLayoutExposure(defineFastString)
	end
end

local function logRightShiftExposure()
	if FFlagExpChatWindowLayoutRules and FFlagExpChatRightShiftLogExposure then
		logChatWindowLayoutExposure(defineFastString2)
	end
end

return {
	{
		name = "PortraitWidth92",
		match = match,
		logExposure = logPortraitWidthExposure,
		isActive = function()
			return FFlagExpChatWindowLayoutRules and FFlagExpChatPortraitWidth92IxpEnabled
		end,
		applyLayout = function(p)
			Config.ChatWindowSize = UDim2.fromScale(0.92, Config.ChatWindowSize.Y.Scale)

			local horizontalOffset = math.floor(p.viewportSizeInPoints.X * 0.07999999999999996 / 2)
			local store = ExpChatShared.context.store

			if store then
				store:dispatch(ChatLayoutOffsetsChanged({ HorizontalOffset = horizontalOffset }))
			end
		end
	},
	{
		name = "PortraitWidth60",
		match = match,
		logExposure = logPortraitWidthExposure,
		isActive = function()
			return FFlagExpChatWindowLayoutRules and FFlagExpChatPortraitWidth60IxpEnabled
		end,
		applyLayout = function()
			Config.ChatWindowSize = UDim2.fromScale(0.6, Config.ChatWindowSize.Y.Scale)
		end
	},
	{
		name = "PortraitWidthControl",
		match = match,
		logExposure = logPortraitWidthExposure,
		isActive = function()
			return FFlagExpChatWindowLayoutRules and FFlagExpChatPortraitWidthLogExposure
		end,
		applyLayout = function() end
	},
	{
		name = "RightShiftUnibar",
		match = match2,
		logExposure = logRightShiftExposure,
		isActive = function()
			return FFlagExpChatWindowLayoutRules and FFlagExpChatRightShiftUnibarIxpEnabled
		end,
		applyLayout = function()
			local store = ExpChatShared.context.store

			if store then
				store:dispatch(ChatLayoutOffsetsChanged({
					HorizontalOffset = FIntExpChatRightShiftUnibarOffset
				}))
			end
		end
	},
	{
		name = "RightShiftRobloxIcon",
		match = match2,
		logExposure = logRightShiftExposure,
		isActive = function()
			return FFlagExpChatWindowLayoutRules and FFlagExpChatRightShiftRobloxIconIxpEnabled
		end,
		applyLayout = function()
			local store = ExpChatShared.context.store

			if store then
				store:dispatch(ChatLayoutOffsetsChanged({
					HorizontalOffset = FIntExpChatRightShiftRobloxIconOffset
				}))
			end
		end
	},
	{
		name = "RightShiftControl",
		match = match2,
		logExposure = logRightShiftExposure,
		isActive = function()
			return FFlagExpChatWindowLayoutRules and FFlagExpChatRightShiftLogExposure
		end,
		applyLayout = function() end
	}
}
