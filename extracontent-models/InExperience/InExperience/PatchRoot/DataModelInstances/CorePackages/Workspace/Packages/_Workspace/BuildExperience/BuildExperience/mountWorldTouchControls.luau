local CoreGui = game:GetService("CoreGui")

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local React = require(parent.React)
local ReactFocusNavigation = require(parent.ReactFocusNavigation)
local ReactRoblox = require(parent.ReactRoblox)

local LibraryThemeProvider = require(BuildExperience.Components.Library.LibraryThemeProvider)
local WorldTouchControlsContainer = require(BuildExperience.Components.WorldTouchControls.WorldTouchControlsContainer)
require(BuildExperience.WorldTouchControls.createWorldTouchInput)

local function mountWorldTouchControls(touchInput)
	local buildExperienceWorldTouchControls = Instance.new("ScreenGui")
	buildExperienceWorldTouchControls.Name = "BuildExperienceWorldTouchControls"
	buildExperienceWorldTouchControls.ResetOnSpawn = false
	buildExperienceWorldTouchControls.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
	buildExperienceWorldTouchControls.DisplayOrder = 8
	buildExperienceWorldTouchControls.Parent = CoreGui

	local root = ReactRoblox.createRoot(buildExperienceWorldTouchControls)

	local focusNavigationService = ReactFocusNavigation.FocusNavigationService.new(ReactFocusNavigation.EngineInterface.CoreGui)
	root:render(React.createElement(LibraryThemeProvider, { displayOrder = 8 }, {
		FocusNavigation = React.createElement(
			ReactFocusNavigation.FocusNavigationContext.Provider,
			{ value = focusNavigationService },
			{
				Registry = React.createElement(FocusNavigationUtils.FocusNavigableSurfaceRegistry.Provider, nil, {
					Controls = React.createElement(WorldTouchControlsContainer, {
						touchInput = touchInput,
						screen = buildExperienceWorldTouchControls
					})
				})
			}
		)
	}))

	return root
end

return mountWorldTouchControls
