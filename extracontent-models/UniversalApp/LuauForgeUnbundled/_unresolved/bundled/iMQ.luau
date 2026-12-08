local module = require("@luauforge/bundled/iMu")
local module2 = require("@luauforge/bundled/iMv")
local module3 = require("@luauforge/bundled/iMR")
local module4 = require("@luauforge/bundled/iMB")

local view = module2.View
local text = module2.Text
local image = module2.Image
local getRbxthumbWithTypeSizeAndOptions = module3.Utils.getRbxthumbWithTypeSizeAndOptions
local rbxthumbTypes = module3.Utils.Constants.RbxthumbTypes

local function Name(props)
	if not (props.onActivated or props.isVerified) then
		return module.createElement(text, {
			Text = props.text,
			tag = `size-full-0 auto-y text-align-x-left text-truncate-end {props.textTag}`,
			LayoutOrder = props.layoutOrder,
			testId = props.testId
		})
	end

	local v5 = {
		Name = module.createElement(text, {
			Text = props.text,
			tag = `shrink auto-xy text-align-x-left text-truncate-end {props.textTag}`,
			LayoutOrder = 1,
			testId = props.testId
		}),
		Badge = 0
	}

	local v6 = if props.isVerified then module.createElement(text, {
		Text = module4.emoji.verified,
		tag = `auto-xy {props.textTag}`,
		LayoutOrder = 2
	}) else nil
	v5.Badge = v6

	if props.onActivated then
		return module.createElement(
			view,
			{ tag = "row size-full-0 auto-y", LayoutOrder = props.layoutOrder },
			{
				Link = module.createElement(
					view,
					{
						tag = "row align-y-center shrink gap-xxsmall auto-xy radius-small",
						onActivated = props.onActivated,
						testId = `{props.testId}.Link`
					},
					v5
				)
			}
		)
	end

	return module.createElement(
		view,
		{
			tag = "row align-y-center gap-xxsmall size-full-0 auto-y",
			LayoutOrder = props.layoutOrder
		},
		v5
	)
end

local function GroupHeaderIdentity(props)
	local createElement = module.createElement
	local v6 = {
		tag = "row align-y-center gap-medium size-full-0 auto-y",
		LayoutOrder = props.layoutOrder,
		testId = "GroupHeader.Identity"
	}

	local v7 = {
		Emblem = module.createElement(image, {
			Image = getRbxthumbWithTypeSizeAndOptions(props.groupId, rbxthumbTypes.GroupIcon, 150),
			Size = UDim2.fromOffset(72, 72),
			tag = "radius-medium bg-surface-100",
			LayoutOrder = 1
		}),
		Titles = 0,
		Actions = 0
	}

	local createElement2 = module.createElement

	local v10 = {
		Name = module.createElement(Name, {
			text = props.name,
			isVerified = props.isVerified,
			textTag = "text-heading-small content-emphasis",
			layoutOrder = 1,
			testId = "GroupHeader.Name"
		}),
		Owner = 0
	}

	local v11 = if props.ownerName then module.createElement(Name, {
		text = props.ownerName,
		isVerified = props.ownerIsVerified,
		textTag = "text-body-medium content-default",
		onActivated = props.onOwnerActivated,
		layoutOrder = 2,
		testId = "GroupHeader.Owner"
	}) else nil
	v10.Owner = v11
	v7.Titles = createElement2(view, {
		tag = "col fill size-0-0 auto-y",
		LayoutOrder = 2
	}, v10)

	v7.Actions = props.actions
	return createElement(view, v6, v7)
end

return { Component = GroupHeaderIdentity, EMBLEM_SIZE = 72 }
