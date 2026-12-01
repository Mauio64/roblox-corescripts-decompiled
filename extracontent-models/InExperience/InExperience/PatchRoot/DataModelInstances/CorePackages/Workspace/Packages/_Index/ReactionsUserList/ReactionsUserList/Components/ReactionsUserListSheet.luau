local ReactionsUserList = script:FindFirstAncestor("ReactionsUserList")
local parent = ReactionsUserList.Parent

local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local Foundation = require(parent.Foundation)
local InputHandlers = require(parent.InputHandlers)
local React = require(parent.React)
local ReactFocusNavigation = require(parent.ReactFocusNavigation)

local ReactionsUserList2 = require(ReactionsUserList.Components.ReactionsUserList)

local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
}

local function ReactionsUserListSheet(props)
	local ref = React.useRef(nil)

	local eventHandlers = React.useMemo(function()
		return {
			[FocusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlers.onRelease(function(object)
					if ref.current then
						ref.current.close()
					end

					object:cancel()
				end)
			}
		}
	end, {})

	local ref2, ref3 = useDefaultFocusBehavior((useFocusRoot({
		surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true,
		shouldRestoreFocus = false,
		eventMap = navigateBacks,
		eventHandlers = eventHandlers
	})))

	return React.createElement(Sheet.Root, {
		isOpen = props.isOpen,
		onClose = props.onClose,
		preferCenterSheet = true,
		sheetRef = ref,
		ref = ref3
	}, {
		Header = React.createElement(Sheet.Header, { hasCloseAffordance = true }, {
			Title = React.createElement(Text, {
				Text = props.title,
				tag = "auto-xy text-heading-small content-emphasis"
			})
		}),
		Content = React.createElement(Sheet.Content, nil, {
			DefaultFocus = React.createElement(View, { tag = "size-full-0 auto-y", ref = ref2 }, {
				UserList = React.createElement(ReactionsUserList2, {
					userReactions = props.userReactions,
					localUserId = props.localUserId,
					tapToRemoveText = props.tapToRemoveText,
					onRemoveReaction = props.onRemoveReaction,
					onUserSelected = props.onUserSelected,
					isScrollEnabled = props.isScrollEnabled,
					layoutOrder = props.layoutOrder
				})
			})
		})
	})
end

return ReactionsUserListSheet
