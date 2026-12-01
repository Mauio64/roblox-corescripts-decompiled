local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local parent = ProfilePlatform.Parent

require(parent.AppCommonLib)
local CollectionViews = require(parent.CollectionViews)
local CollectionLayoutStoreProvider = CollectionViews.CollectionLayoutStoreProvider
local React = require(parent.React)
local UIBlox = require(parent.UIBlox)
local HorizontalPageMargin = UIBlox.App.Container.HorizontalPageMargin

local SduiSharedUtilities = require(parent.SduiSharedUtilities)
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local useComponentConfig = SduiSharedUtilities.useComponentConfig

local Enums = require(ProfilePlatform.Common.Enums)
local SeededPymk = require(ProfilePlatform.Networking.SeededPymk)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)

local function SeededPymkCarousel(props)
	local configKey = SeededPymk.getConfigKey(props.profileSessionId, props.seedUserId)
	local v = useComponentConfig(configKey)
	local state, setState = React.useState(nil)

	local names = useProfileJsonComponent(Enums.Components.UserProfileHeader).names
	local primaryName

	if names then
		primaryName = names.primaryName
	else
		primaryName = nil
	end

	React.useEffect(function()
		local profileSessionId = props.profileSessionId
		local seedUserId = props.seedUserId
		return function()
			SeededPymk.clearSeededPymkRow(profileSessionId, seedUserId)
		end
	end, { props.profileSessionId, props.seedUserId })

	local extraLocalProps = React.useMemo(function()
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

	if v == nil then
		return nil
	end

	return React.createElement(
		HorizontalPageMargin,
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
					CollectionLayoutStoreProvider,
					{ container = state },
					{
						SduiFeatureEntryPoint = React.createElement(SduiFeatureEntryPoint, {
							appPage = props.appPage,
							configKey = configKey,
							shouldDisplayLoading = false,
							shouldDisplayError = false,
							extraLocalProps = extraLocalProps
						})
					}
				)
			})
		}
	)
end

return React.memo(SeededPymkCarousel)
