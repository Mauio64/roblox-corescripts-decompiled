local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local FocusNavigationUtils = require(parent.FocusNavigationUtils)
require(parent.Foundation)
local React = require(parent.React)

require(BuildExperience.Chat.chatTypes)
local releaseFocusedTextBox = require(BuildExperience.utils.releaseFocusedTextBox)
local useClosableFocusRoot = require(BuildExperience.utils.useClosableFocusRoot)
require(script.Parent.ChatAttachmentMenuView)

local function useChatAttachmentMenuViewModel(data)
	local state, setState = React.useState(false)

	React.useEffect(function()
		if data.isDisabled then
			setState(false)
		end
	end, { data.isDisabled })

	local onClose = React.useCallback(function()
		setState(false)
	end, {})

	local onToggle = React.useCallback(function()
		releaseFocusedTextBox()
		setState(function(flag: boolean): boolean
			return not flag
		end)
	end, {})

	local items = React.useMemo(function()
		local result = {}

		for _, item in data.items do
			local v = assert(item.onActivated, `Attachment menu item "{item.id}" needs an onActivated`)
			table.insert(result, {
				id = item.id,
				text = item.text,
				icon = item.icon,
				onActivated = function()
					setState(false)
					v()
				end
			})
		end

		return result
	end, { data.items })

	local isOpen = state and not data.isDisabled

	local focusRootRef = useClosableFocusRoot({
		surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.ContextualMenu,
		isOpen = isOpen,
		onClose = onClose
	})

	return React.useMemo(function()
		return {
			items = items,
			isOpen = isOpen,
			isDisabled = data.isDisabled,
			onToggle = onToggle,
			onClose = onClose,
			focusRootRef = focusRootRef,
			LayoutOrder = data.LayoutOrder,
			testId = data.testId
		}
	end, {
		items,
		isOpen,
		data.isDisabled,
		onToggle,
		onClose,
		focusRootRef,
		data.LayoutOrder,
		data.testId
	})
end

return useChatAttachmentMenuViewModel
