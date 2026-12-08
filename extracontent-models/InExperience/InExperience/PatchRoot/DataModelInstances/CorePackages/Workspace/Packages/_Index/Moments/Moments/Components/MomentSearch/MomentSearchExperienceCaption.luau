local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)
local useExperienceDetails = require(Moments.Hooks.useExperienceDetails)

local Text = Foundation.Text

local function MomentSearchExperienceCaption(props)
	local v

	if props.title == "" then
		v = props.universeId
	end

	local v2 = useExperienceDetails(v)
	local text

	if props.title == "" then
		text = v2.name or ""
	else
		text = props.title
	end

	if text == "" then
		return nil
	end

	return React.createElement(Text, {
		LayoutOrder = props.LayoutOrder,
		Text = text,
		tag = "size-full-0 auto-y text-label-medium text-align-x-left text-truncate-end content-emphasis",
		testId = "--moments-search-experience-caption"
	})
end

return MomentSearchExperienceCaption
