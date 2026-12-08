local module = require("@luauforge/bundled/iMu")
local module2 = require("@luauforge/bundled/iMv")
local module3 = require("@luauforge/bundled/iNg")
local module4 = require("@luauforge/bundled/iNh")
local module5 = require("@luauforge/bundled/iMr")
local module6 = require("@luauforge/bundled/iMX")
local groupSidebar = require("@luauforge/bundled/iMD").getGroupSidebar()
local module7 = require("@luauforge/bundled/iNy")
local module8 = require("@luauforge/bundled/iND")

local function SduiGroupSection(props)
	local v5 = module.useContext(groupSidebar.Context)
	assert(v5, "Community section requires its page provider")
	local v6 = groupSidebar.useAnalytics()
	local formatted = `group:{props.groupId}`
	local configKey = props.sduiContext.configKey
	local v7 = module.useMemo(function()
		return module3.createComputed(function(p2)
			local v8 = v5.expanded(p2)[formatted]

			if v8 ~= nil then
				return v8
			end

			if v5.hasEntryExpansion or not configKey then
				return false
			end

			local inputData = module6.getSduiApiStore().getInputData(
				configKey,
				groupSidebar.getEntryIdentifier(configKey, p2),
				p2
			)
			return inputData ~= nil and inputData.initially_expanded_group_id == props.groupId
		end)
	end, { v5, formatted, configKey, props.groupId })
	local v8 = module4.useSignalState(v7)

	local v9 = props.hasNoRows ~= true

	local v10 = module.useMemo(function()
		return module3.createComputed(function(p2)
			local activeDestination = v5.activeDestination(p2)

			if activeDestination then
				return activeDestination.groupId == props.groupId
			end

			return v5.isVisiting(props.groupId, p2)
		end)
	end, { v5, props.groupId })
	local v11 = module4.useSignalState(v10)
	local v12 = module.useCallback(function(p2)
		v5.setExpanded(formatted, p2)
		v6.sectionToggled(props.groupId, "group", p2)
	end, { v5, formatted, v6, props.groupId })
	local v13 = module.useCallback(function(p2)
		v5.setSectionFrame(props.groupId, p2)
	end, { v5, props.groupId })

	local state, setState = module.useState(nil)
	local expandableList = props.expandableList

	local v14 = module.useMemo(function()
		return {
			Section = module.createElement(module7, {
				sduiContext = props.sduiContext,
				groupId = props.groupId,
				errorText = props.errorText,
				retryText = props.retryText
			})
		}
	end, { props.sduiContext, props.groupId, props.errorText, props.retryText })

	local createElement = module.createElement
	local view = module2.View
	local v15 = {
		tag = "col size-full-0 auto-y radius-medium",
		LayoutOrder = props.layoutOrder,
		testId = props.testId or `GroupSidebar.Section.{props.groupId}`,
		ref = v13
	}
	local v17

	if expandableList then
		local createElement2 = module.createElement
		local sduiComponentWrapper = module5.getSduiComponentWrapper(expandableList)
		local v18 = {
			componentConfig = expandableList,
			sduiContext = props.sduiContext,
			extraLocalProps = 0
		}
		local v19 = {
			isExpanded = v8 and v9,
			onExpandedChanged = v12,
			isSelected = v11,
			size = groupSidebar.listSize,
			children = 0,
			rowRef = 0
		}

		if not v9 then
			v14 = nil
		end

		v19.children = v14
		v19.rowRef = setState
		v18.extraLocalProps = v19
		v17 = createElement2(sduiComponentWrapper, v18)
	end

	return createElement(view, v15, {
		List = v17,
		Exposure = module.createElement(module8, {
			groupId = props.groupId,
			row = state
		})
	})
end

return module.memo(SduiGroupSection)
