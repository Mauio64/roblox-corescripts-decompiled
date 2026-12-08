local parent = script:FindFirstAncestor("FriendsCalling").Parent

local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local React = require(parent.React)
local ReactFocusNavigation = require(parent.ReactFocusNavigation)

local BugBashReportView = require(script.Parent.BugBashReportView)
local useBugBashReportViewModel = require(script.Parent.useBugBashReportViewModel)

local function InExperienceFocusNavigation(p)
	local v = React.useState(function()
		return ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
	end)

	React.useEffect(function()
		return function()
			v:teardown()
		end
	end, { v })

	return React.createElement(ReactFocusNavigation.FocusNavigationContext.Provider, { value = v }, {
		FocusNavigableSurfaceRegistry = React.createElement(
			FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider,
			nil,
			p.children
		)
	})
end

local function BugBashReportContainer(p)
	local v = useBugBashReportViewModel(p)
	local element = React.createElement(BugBashReportView, v)

	if p.isInExperience then
		return React.createElement(InExperienceFocusNavigation, nil, { BugBashReport = element })
	end

	return element
end

return BugBashReportContainer
