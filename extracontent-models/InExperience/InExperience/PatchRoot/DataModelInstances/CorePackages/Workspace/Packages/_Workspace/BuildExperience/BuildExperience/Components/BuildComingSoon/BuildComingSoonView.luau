local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Foundation = require(parent.Foundation)
local AppBlox = require(parent.AppBlox)
local FullscreenPageWithSafeArea = AppBlox.FullscreenPageWithSafeArea
local React = require(parent.React)
local Localization = require(parent.Localization)
local useLocalization = Localization.Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local useBuildPageLayout = require(BuildExperience.utils.useBuildPageLayout)

local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View

local IconName = Foundation.Enums.IconName

local function BuildComingSoonView()
	local v = useLocalization({
		description = LocalizationStrings.BUILD_COMING_SOON_DESCRIPTION,
		title = LocalizationStrings.BUILD_COMING_SOON_TITLE
	})

	local v2 = useBuildPageLayout()
	local tokens = v2.tokens

	return React.createElement(
		FullscreenPageWithSafeArea,
		{
			BackgroundColor3 = tokens.Color.Surface.Surface_0.Color3,
			BackgroundTransparency = tokens.Color.Surface.Surface_0.Transparency,
			includeBottomBar = v2.shouldIncludeBottomBar,
			includeStatusBar = true
		},
		{
			Page = React.createElement(
				View,
				{
					tag = "composition-content-body col align-x-center align-y-center size-full",
					testId = "BuildComingSoon"
				},
				{
					Badge = React.createElement(View, { LayoutOrder = 1, tag = "size-3000-3000" }, {
						Tile = React.createElement(View, {
							Rotation = -15,
							tag = "position-center-center anchor-center-center size-2500-2500 stroke-thick stroke-emphasis radius-small"
						}),
						Nebula = React.createElement(Icon, {
							AnchorPoint = Vector2.new(0.5, 0.5),
							Position = UDim2.fromScale(0.5, 0.5),
							name = IconName.Nebula,
							size = tokens.Size.Size_1800,
							style = tokens.Color.Content.Emphasis
						})
					}),
					Headings = React.createElement(
						View,
						{
							LayoutOrder = 2,
							tag = "col align-x-center gap-xxsmall size-full-0 auto-y margin-top-large"
						},
						{
							Title = React.createElement(Text, {
								LayoutOrder = 1,
								Text = v.title,
								tag = "size-full-0 auto-y text-heading-medium text-wrap text-align-x-center content-emphasis"
							}),
							Description = React.createElement(Text, {
								LayoutOrder = 2,
								Text = v.description,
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
