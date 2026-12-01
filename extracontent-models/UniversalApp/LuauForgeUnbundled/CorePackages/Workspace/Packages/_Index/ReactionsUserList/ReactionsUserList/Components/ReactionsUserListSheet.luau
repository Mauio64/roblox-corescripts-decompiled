local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/ReactionsUserList/FocusNavigationUtils")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/ReactionsUserList/Foundation")
local InputHandlers = require("@game/CorePackages/Workspace/Packages/_Workspace/ReactionsUserList/InputHandlers")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/ReactionsUserList/React")
local ReactFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/ReactionsUserList/ReactFocusNavigation")

local ReactionsUserList = require("@game/CorePackages/Workspace/Packages/_Index/ReactionsUserList/ReactionsUserList/Components/ReactionsUserList")

local sheet = Foundation.Sheet
local text = Foundation.Text
local view = Foundation.View
local useFocusRoot = FocusNavigationUtils.useFocusRoot
local focusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local focusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local useDefaultFocusBehavior = ReactFocusNavigation.useDefaultFocusBehavior

local navigateBacks = {
	[Enum.KeyCode.ButtonB] = focusNavigationEventNameEnum.NavigateBack,
	[Enum.KeyCode.Escape] = focusNavigationEventNameEnum.NavigateBack
}

local function ReactionsUserListSheet(props)
	local ref = React.useRef(nil)

	local v5 = React.useMemo(function()
		return {
			[focusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlers.onRelease(function(object)
					if ref.current then
						ref.current.close()
					end

					object:cancel()
				end)
			}
		}
	end, {})

	local v7, v8 = useDefaultFocusBehavior((useFocusRoot({
		surfaceIdentifier = focusNavigableSurfaceIdentifierEnum.PopUp,
		isAutoFocusRoot = true,
		shouldRestoreFocus = false,
		eventMap = navigateBacks,
		eventHandlers = v5
	})))

	return React.createElement(sheet.Root, {
		isOpen = props.isOpen,
		onClose = props.onClose,
		preferCenterSheet = true,
		sheetRef = ref,
		ref = v8
	}, {
		Header = React.createElement(sheet.Header, { hasCloseAffordance = true }, {
			Title = React.createElement(text, {
				Text = props.title,
				tag = "auto-xy text-heading-small content-emphasis"
			})
		}),
		Content = React.createElement(sheet.Content, nil, {
			DefaultFocus = React.createElement(view, {
				tag = "size-full-0 auto-y",
				ref = v7
			}, {
				UserList = React.createElement(ReactionsUserList, {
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
