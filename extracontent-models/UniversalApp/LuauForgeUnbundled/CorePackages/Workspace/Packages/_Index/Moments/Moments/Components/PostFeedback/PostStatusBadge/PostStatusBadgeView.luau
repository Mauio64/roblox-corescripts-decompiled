local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SharedFlags")

local foundationProvider = Foundation.FoundationProvider
local icon = Foundation.Icon
local text = Foundation.Text
local view = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local colorMode = Foundation.Enums.ColorMode
local iconSize = Foundation.Enums.IconSize

local fFlagMomentsPostFeedbackM2 = SharedFlags.FFlagMomentsPostFeedbackM2

local function PillIcon(p2)
	local v5 = useTokens()
	return React.createElement(icon, {
		LayoutOrder = 1,
		name = p2.name,
		size = iconSize.XSmall,
		style = v5.Color.Content.Emphasis,
		testId = "moments-post-status-badge-icon"
	})
end

local function PostStatusBadgeView(props)
	local v5 = fFlagMomentsPostFeedbackM2
	local createElement = React.createElement
	local v7 = {
		tag = {
			["row position-top-left anchor-top-left size-full-0 auto-y padding-small"] = v5,
			["position-top-left anchor-top-left auto-xy padding-small"] = not v5
		},
		ZIndex = props.ZIndex,
		testId = "moments-post-status-badge"
	}

	local createElement2 = React.createElement
	local v10 = { colorMode = colorMode.Dark }

	local createElement3 = React.createElement

	local v15 = if v5 and props.icon ~= nil then React.createElement(PillIcon, {
		name = props.icon
	}) else nil
	return createElement(view, v7, {
		DarkScope = createElement2(foundationProvider, v10, {
			Pill = createElement3(view, {
				tag = {
					["row align-y-center shrink gap-xsmall size-0-600 auto-x padding-x-small radius-circle bg-over-media-300"] = v5,
					["row align-y-center size-0-600 auto-x padding-x-small radius-circle bg-over-media-300"] = not v5
				}
			}, {
				Icon = v15,
				Label = React.createElement(text, {
					LayoutOrder = v5 and 2 or nil,
					tag = {
						["shrink auto-xy text-caption-medium text-no-wrap text-truncate-end content-emphasis"] = v5,
						["auto-xy text-caption-medium content-emphasis"] = not v5
					},
					Text = props.label
				})
			})
		})
	})
end

return PostStatusBadgeView
