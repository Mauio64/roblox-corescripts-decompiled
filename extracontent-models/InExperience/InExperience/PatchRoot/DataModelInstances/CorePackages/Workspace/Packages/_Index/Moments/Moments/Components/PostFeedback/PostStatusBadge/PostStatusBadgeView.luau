local parent = script:FindFirstAncestor("Moments").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local SharedFlags = require(parent.SharedFlags)

local FoundationProvider = Foundation.FoundationProvider
local Icon = Foundation.Icon
local Text = Foundation.Text
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local ColorMode = Foundation.Enums.ColorMode
local IconSize = Foundation.Enums.IconSize

local FFlagMomentsPostFeedbackM2 = SharedFlags.FFlagMomentsPostFeedbackM2

local function PillIcon(p)
	local v = useTokens()
	return React.createElement(Icon, {
		LayoutOrder = 1,
		name = p.name,
		size = IconSize.XSmall,
		style = v.Color.Content.Emphasis,
		testId = "moments-post-status-badge-icon"
	})
end

local function PostStatusBadgeView(props)
	local rowpositiontopleftanchortopleftsizefull0autoypaddingsmall = FFlagMomentsPostFeedbackM2
	local createElement = React.createElement
	local v = {
		tag = {
			["row position-top-left anchor-top-left size-full-0 auto-y padding-small"] = rowpositiontopleftanchortopleftsizefull0autoypaddingsmall,
			["position-top-left anchor-top-left auto-xy padding-small"] = not rowpositiontopleftanchortopleftsizefull0autoypaddingsmall
		},
		ZIndex = props.ZIndex,
		testId = "moments-post-status-badge"
	}

	local createElement2 = React.createElement
	local v2 = { colorMode = ColorMode.Dark }

	local createElement3 = React.createElement
	local icon

	if rowpositiontopleftanchortopleftsizefull0autoypaddingsmall and props.icon ~= nil then
		icon = React.createElement(PillIcon, { name = props.icon })
	end

	return createElement(View, v, {
		DarkScope = createElement2(FoundationProvider, v2, {
			Pill = createElement3(View, {
				tag = {
					["row align-y-center shrink gap-xsmall size-0-600 auto-x padding-x-small radius-circle bg-over-media-300"] = rowpositiontopleftanchortopleftsizefull0autoypaddingsmall,
					["row align-y-center size-0-600 auto-x padding-x-small radius-circle bg-over-media-300"] = not rowpositiontopleftanchortopleftsizefull0autoypaddingsmall
				}
			}, {
				Icon = icon,
				Label = React.createElement(Text, {
					LayoutOrder = rowpositiontopleftanchortopleftsizefull0autoypaddingsmall and 2 or nil,
					tag = {
						["shrink auto-xy text-caption-medium text-no-wrap text-truncate-end content-emphasis"] = rowpositiontopleftanchortopleftsizefull0autoypaddingsmall,
						["auto-xy text-caption-medium content-emphasis"] = not rowpositiontopleftanchortopleftsizefull0autoypaddingsmall
					},
					Text = props.label
				})
			})
		})
	})
end

return PostStatusBadgeView
