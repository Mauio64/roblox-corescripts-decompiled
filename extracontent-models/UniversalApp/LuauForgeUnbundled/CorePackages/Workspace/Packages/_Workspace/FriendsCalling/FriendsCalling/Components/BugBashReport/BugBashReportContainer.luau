local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FocusNavigationUtils")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/React")
local ReactFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/ReactFocusNavigation")

local BugBashReportView = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/BugBashReport/BugBashReportView")
local useBugBashReportViewModel = require("@game/CorePackages/Workspace/Packages/_Workspace/FriendsCalling/FriendsCalling/Components/BugBashReport/useBugBashReportViewModel")

local function InExperienceFocusNavigation(p2)
	local v5 = React.useState(function()
		return ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
	end)

	React.useEffect(function()
		return function()
			v5:teardown()
		end
	end, { v5 })

	return React.createElement(ReactFocusNavigation.FocusNavigationContext.Provider, { value = v5 }, {
		FocusNavigableSurfaceRegistry = React.createElement(
			FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider,
			nil,
			p2.children
		)
	})
end

local function BugBashReportContainer(p2)
	local v5 = useBugBashReportViewModel(p2)
	local element = React.createElement(BugBashReportView, v5)

	if p2.isInExperience then
		return React.createElement(InExperienceFocusNavigation, nil, {
			BugBashReport = element
		})
	end

	return element
end

return BugBashReportContainer
