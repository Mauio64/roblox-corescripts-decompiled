local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local fullscreenPageWithSafeArea = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/AppBlox").FullscreenPageWithSafeArea
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").Hooks.useLocalization
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")
local useBuildPageLayout = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/useBuildPageLayout")

local icon = Foundation.Icon
local text = Foundation.Text
local view = Foundation.View

local iconName = Foundation.Enums.IconName

local function BuildComingSoonView()
	local v5 = useLocalization({
		description = LocalizationStrings.BUILD_COMING_SOON_DESCRIPTION,
		title = LocalizationStrings.BUILD_COMING_SOON_TITLE
	})

	local v6 = useBuildPageLayout()
	local tokens = v6.tokens

	return React.createElement(
		fullscreenPageWithSafeArea,
		{
			BackgroundColor3 = tokens.Color.Surface.Surface_0.Color3,
			BackgroundTransparency = tokens.Color.Surface.Surface_0.Transparency,
			includeBottomBar = v6.shouldIncludeBottomBar,
			includeStatusBar = true
		},
		{
			Page = React.createElement(
				view,
				{
					tag = "composition-content-body col align-x-center align-y-center size-full",
					testId = "BuildComingSoon"
				},
				{
					Badge = React.createElement(view, {
						LayoutOrder = 1,
						tag = "size-3000-3000"
					}, {
						Tile = React.createElement(view, {
							Rotation = -15,
							tag = "position-center-center anchor-center-center size-2500-2500 stroke-thick stroke-emphasis radius-small"
						}),
						Nebula = React.createElement(icon, {
							AnchorPoint = Vector2.new(0.5, 0.5),
							Position = UDim2.fromScale(0.5, 0.5),
							name = iconName.Nebula,
							size = tokens.Size.Size_1800,
							style = tokens.Color.Content.Emphasis
						})
					}),
					Headings = React.createElement(
						view,
						{
							LayoutOrder = 2,
							tag = "col align-x-center gap-xxsmall size-full-0 auto-y margin-top-large"
						},
						{
							Title = React.createElement(text, {
								LayoutOrder = 1,
								Text = v5.title,
								tag = "size-full-0 auto-y text-heading-medium text-wrap text-align-x-center content-emphasis"
							}),
							Description = React.createElement(text, {
								LayoutOrder = 2,
								Text = v5.description,
								tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-center content-default"
							})
						}
					)
				}
			)
		}
	)
end

return BuildComingSoonView
