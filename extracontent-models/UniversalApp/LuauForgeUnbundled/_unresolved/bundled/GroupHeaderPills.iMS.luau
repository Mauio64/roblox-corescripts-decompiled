local module = require("@luauforge/bundled/iMu")
local module2 = require("@luauforge/bundled/iMv")

local view = module2.View
local chip = module2.Chip
local chipSize = module2.Enums.ChipSize

local function noop() end

local function GroupHeaderPills(props)
	if not (props.membersLabel or props.rankLabel) then
		return nil
	end

	local createElement = module.createElement
	local v6 = {
		tag = "row gap-small size-full-0 auto-y",
		LayoutOrder = props.layoutOrder,
		testId = "GroupHeader.Pills"
	}

	local v8 = if props.membersLabel then module.createElement(chip, {
		text = props.membersLabel,
		size = chipSize.Medium,
		onActivated = noop,
		Selectable = false,
		LayoutOrder = 1,
		testId = "GroupHeader.Members"
	}) else nil

	local v9 = if props.rankLabel then module.createElement(chip, {
		text = props.rankLabel,
		size = chipSize.Medium,
		onActivated = noop,
		Selectable = false,
		LayoutOrder = 2,
		testId = "GroupHeader.Rank"
	}) else nil
	return createElement(view, v6, { Members = v8, Rank = v9 })
end

return GroupHeaderPills
