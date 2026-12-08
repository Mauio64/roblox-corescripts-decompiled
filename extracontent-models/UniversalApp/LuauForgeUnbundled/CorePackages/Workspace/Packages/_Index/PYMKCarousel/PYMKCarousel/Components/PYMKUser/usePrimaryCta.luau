local react = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/dependencies").React
local usePYMKCarouselUserButtons = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Components/PYMKUser/usePYMKCarouselUserButtons")
require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Common/DirectRecommendationTypes")

local fFlagLuaAppEnableSduiHomePage = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/SharedFlags").FFlagLuaAppEnableSduiHomePage
local fFlagPymkCarouselExtendProps = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/SharedFlags").FFlagPymkCarouselExtendProps
local FFlagPYMKViewProfileAfterAccept = require("@game/CorePackages/Workspace/Packages/_Index/PYMKCarousel/PYMKCarousel/Flags/FFlagPYMKViewProfileAfterAccept")

local entityType = require("@game/CorePackages/Workspace/Packages/_Workspace/PYMKCarousel/UserList").Enums.EntityType

local function usePrimaryCta(data)
	local v6 = {
		userId = data.entityId,
		showToast = data.showToast,
		fireAnalyticsEvent = data.fireAnalyticsEvent,
		absolutePosition = data.absolutePosition,
		contactId = 0,
		recommendation = 0,
		onViewProfile = 0
	}
	local v7 = if data.entityType == entityType.Contact then data.entityId else nil
	v6.contactId = v7

	local v8 = if fFlagPymkCarouselExtendProps or fFlagLuaAppEnableSduiHomePage then data.recommendation else nil
	v6.recommendation = v8

	local v9 = if FFlagPYMKViewProfileAfterAccept then data.onViewProfile else nil
	v6.onViewProfile = v9
	local v10 = usePYMKCarouselUserButtons(v6)

	return react.useMemo(function()
		local v11 = v10()[1]

		if v11 then
			return {
				type = v11.buttonType,
				onActivated = v11.onActivated,
				isDisabled = v11.isDisabled,
				isLoading = v11.isLoading,
				icon = nil,
				focusEventName = v11.focusEvent,
				disabledReason = nil
			}
		end

		return nil
	end, { v10 })
end

return usePrimaryCta
