local CorePackages = game:GetService("CorePackages")
local CollectionService = game:GetService("CollectionService")
local React = require(CorePackages.Packages.React)
require(CorePackages.Packages.Foundation)
local module = require("@luauforge/bundled/cIA")
local getTestId = require("@game/CorePackages/Workspace/Packages/RoactUtils").getTestId
require("@luauforge/deferred/ijS")

local function useSearchTabsViewModel(data)
	local ref = React.useRef({})
	local v5 = React.useMemo(function()
		local result = {}

		for k, selection in data.selections do
			if not selection then
				continue
			end

			if not ref.current[selection.name] then
				ref.current[selection.name] = React.createRef()
			end

			table.insert(result, {
				id = selection.name,
				text = selection.text,
				ref = ref.current[selection.name]
			})
		end

		return result
	end, { data.selections })

	React.useEffect(function()
		local v6 = {}

		for k, v7 in v5 do
			local current = if v7.ref then v7.ref.current else nil
			local testId = getTestId("discovery-search-type", v7.id)

			if not (current and testId) then
				continue
			end

			CollectionService:AddTag(current, testId)
			table.insert(v6, { instance = current, tag = testId })
		end

		return function()
			for k, v7 in v6 do
				CollectionService:RemoveTag(v7.instance, v7.tag)
			end
		end
	end, { v5 })

	local v6 = React.useCallback(function(p2)
		for k, selection in data.selections do
			if selection and selection.name == p2 then
				selection.onActivated(module.SearchSourceEvent.TabSwitch)
				break
			end
		end
	end, { data.selections })

	return {
		tabs = v5,
		activeTabId = data.activeSelection,
		onActivated = v6,
		leftRightPadding = data.leftRightPadding
	}
end

return useSearchTabsViewModel
