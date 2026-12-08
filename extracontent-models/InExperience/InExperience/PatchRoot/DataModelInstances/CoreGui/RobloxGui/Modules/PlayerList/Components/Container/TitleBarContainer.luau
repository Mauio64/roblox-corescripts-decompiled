local CorePackages = game:GetService("CorePackages")

local parent = script.Parent.Parent.Parent

local React = require(CorePackages.Packages.React)
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)
require(CorePackages.Workspace.Packages.LeaderboardStore)

local useLeaderboardStore = PlayerList.Hooks.useLeaderboardStore

local TitleBarView = require(parent.Components.PresentationCommon.TitleBarView)

local function TitleBarContainer(props)
	local gameStatsList = useLeaderboardStore().getGameStatsList()

	return React.createElement(TitleBarView, {
		gameStats = gameStatsList,
		size = props.size,
		entrySizeX = props.entrySizeX,
		layoutOrder = props.layoutOrder,
		contentsVisible = props.contentsVisible,
		isSmallTouchDevice = props.isSmallTouchDevice,
		showDivider = props.showDivider,
		showBackground = props.showBackground,
		backgroundTransparency = props.backgroundTransparency,
		useCustomTextColor = props.useCustomTextColor,
		customTextColor = props.customTextColor,
		headerPaddingLeft = props.headerPaddingLeft
	})
end

return React.memo(TitleBarContainer)
