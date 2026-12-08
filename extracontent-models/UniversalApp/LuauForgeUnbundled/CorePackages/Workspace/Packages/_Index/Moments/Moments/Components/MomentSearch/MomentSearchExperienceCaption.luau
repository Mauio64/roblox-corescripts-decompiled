local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local useExperienceDetails = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Hooks/useExperienceDetails")

local text = Foundation.Text

local function MomentSearchExperienceCaption(props)
	local v6 = if props.title == "" then props.universeId else nil
	local v7 = useExperienceDetails(v6)
	local v8 = if props.title == "" then v7.name or "" else props.title

	if v8 == "" then
		return nil
	end

	return React.createElement(text, {
		LayoutOrder = props.LayoutOrder,
		Text = v8,
		tag = "size-full-0 auto-y text-label-medium text-align-x-left text-truncate-end content-emphasis",
		testId = "--moments-search-experience-caption"
	})
end

return MomentSearchExperienceCaption
