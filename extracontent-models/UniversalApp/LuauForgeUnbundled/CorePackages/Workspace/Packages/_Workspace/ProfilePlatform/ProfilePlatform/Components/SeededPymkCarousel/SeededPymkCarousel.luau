require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/AppCommonLib")
local collectionLayoutStoreProvider = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/CollectionViews").CollectionLayoutStoreProvider
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/React")
local horizontalPageMargin = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/UIBlox").App.Container.HorizontalPageMargin

local SduiSharedUtilities = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/SduiSharedUtilities")
local sduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local useComponentConfig = SduiSharedUtilities.useComponentConfig

local Enums = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Common/Enums")
local SeededPymk = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Networking/SeededPymk")
local useProfileJsonComponent = require("@game/CorePackages/Workspace/Packages/_Workspace/ProfilePlatform/ProfilePlatform/Hooks/useProfileJsonComponent")

local function SeededPymkCarousel(props)
	local configKey = SeededPymk.getConfigKey(props.profileSessionId, props.seedUserId)
	local v5 = useComponentConfig(configKey)
	local state, setState = React.useState(nil)

	local names = useProfileJsonComponent(Enums.Components.UserProfileHeader).names
	local primaryName = if names then names.primaryName else nil

	React.useEffect(function()
		local profileSessionId = props.profileSessionId
		local seedUserId = props.seedUserId
		return function()
			SeededPymk.clearSeededPymkRow(profileSessionId, seedUserId)
		end
	end, { props.profileSessionId, props.seedUserId })

	local v6 = React.useMemo(function()
		return {
			analyticsSurface = props.analyticsSurface,
			onRecommendationsShown = props.onRecommendationsShown,
			seedUserDisplayName = primaryName,
			scrollViewPositionChangedSignal = props.scrollViewPositionChangedSignal
		}
	end, {
		props.analyticsSurface,
		props.onRecommendationsShown,
		primaryName,
		props.scrollViewPositionChangedSignal
	})

	if v5 == nil then
		return nil
	end

	return React.createElement(
		horizontalPageMargin,
		{
			size = UDim2.new(1, 0, 0, 0),
			backgroundTransparency = 1,
			layoutOrder = props.layoutOrder,
			useAutomaticSizing = true
		},
		{
			Row = React.createElement("Frame", {
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				BackgroundTransparency = 1,
				BorderSizePixel = 0,
				ref = setState
			}, {
				CollectionLayoutStoreProvider = React.createElement(
					collectionLayoutStoreProvider,
					{ container = state },
					{
						SduiFeatureEntryPoint = React.createElement(sduiFeatureEntryPoint, {
							appPage = props.appPage,
							configKey = configKey,
							shouldDisplayLoading = false,
							shouldDisplayError = false,
							extraLocalProps = v6
						})
					}
				)
			})
		}
	)
end

return React.memo(SeededPymkCarousel)
