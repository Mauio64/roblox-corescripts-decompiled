local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/FocusNavigationUtils")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")

require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local releaseFocusedTextBox = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/releaseFocusedTextBox")
local useClosableFocusRoot = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/useClosableFocusRoot")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatAttachmentMenuView")

local function useChatAttachmentMenuViewModel(data)
	local state, setState = React.useState(false)

	React.useEffect(function()
		if data.isDisabled then
			setState(false)
		end
	end, { data.isDisabled })

	local v5 = React.useCallback(function()
		setState(false)
	end, {})

	local v6 = React.useCallback(function()
		releaseFocusedTextBox()
		setState(function(p2): boolean
			return not p2
		end)
	end, {})

	local v7 = React.useMemo(function()
		local result = {}

		for k, item in data.items do
			local v8 = assert(item.onActivated, `Attachment menu item "{item.id}" needs an onActivated`)
			table.insert(result, {
				id = item.id,
				text = item.text,
				icon = item.icon,
				onActivated = function()
					setState(false)
					v8()
				end
			})
		end

		return result
	end, { data.items })

	local v8 = state and not data.isDisabled

	local v9 = useClosableFocusRoot({
		surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
		isOpen = v8,
		onClose = v5
	})

	return React.useMemo(function()
		return {
			items = v7,
			isOpen = v8,
			isDisabled = data.isDisabled,
			onToggle = v6,
			onClose = v5,
			focusRootRef = v9,
			LayoutOrder = data.LayoutOrder,
			testId = data.testId
		}
	end, { v7, v8, data.isDisabled, v6, v5, v9, data.LayoutOrder, data.testId })
end

return useChatAttachmentMenuViewModel
