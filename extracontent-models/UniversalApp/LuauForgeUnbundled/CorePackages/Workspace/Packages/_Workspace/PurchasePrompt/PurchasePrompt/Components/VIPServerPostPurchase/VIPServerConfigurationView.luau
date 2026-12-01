local React = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePrompt/React")
local getFirstFocusableDescendant = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePrompt/FocusNavigationUtils").getFirstFocusableDescendant
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/PurchasePrompt/Foundation")
local view = Foundation.View
local text = Foundation.Text
local avatar = Foundation.Avatar
local icon = Foundation.Icon
local button = Foundation.Button
local textInput = Foundation.TextInput
local searchInput = Foundation.SearchInput
local toggle = Foundation.Toggle
local chip = Foundation.Chip
local menu = Foundation.Menu
local scrollView = Foundation.ScrollView
local useTokens = Foundation.Hooks.useTokens
local sheet = Foundation.Sheet
local avatarSize = Foundation.Enums.AvatarSize
local buttonVariant = Foundation.Enums.ButtonVariant
local fillBehavior = Foundation.Enums.FillBehavior
local iconName = Foundation.Enums.IconName
local iconSize = Foundation.Enums.IconSize
local inputFocusBehavior = Foundation.Enums.InputFocusBehavior
local inputSize = Foundation.Enums.InputSize

local v5 = { 0.5, 0.9 }

local function renderPlayerRow(p2, props, k)
	local createElement = React.createElement

	local v8 = {
		Avatar = React.createElement(avatar, {
			userId = props.userId,
			size = avatarSize.Small,
			LayoutOrder = 1
		}),
		Name = React.createElement(text, {
			Text = props.displayName,
			tag = "fill auto-xy text-body-medium text-align-x-left text-truncate-end content-default",
			LayoutOrder = 2
		}),
		AddButton = 0
	}

	local createElement2 = React.createElement
	local v10 = {
		testId = `--purchase-prompt-button-add-player-{props.userId}`,
		text = p2.locales.add,
		icon = 0,
		variant = 0,
		size = 0,
		onActivated = 0,
		LayoutOrder = 3
	}
	local v11 = if props.isAdded then iconName.Check else iconName.PlusLarge
	v10.icon = v11
	local v12 = if props.isAdded then buttonVariant.SoftEmphasis else buttonVariant.Standard
	v10.variant = v12
	v10.size = inputSize.Small
	v10.onActivated = props.onToggleAdded
	v8.AddButton = createElement2(button, v10)
	return createElement(
		view,
		{ tag = "row align-y-center gap-medium size-full-0 auto-y", LayoutOrder = k },
		v8
	)
end

local function renderPlayerList(props)
	local children = {}

	for k, player in props.players do
		children[`Player{player.userId}`] = renderPlayerRow(props, player, k)
	end

	if #props.players == 0 then
		children.Empty = React.createElement(text, {
			Text = props.locales.noOne,
			tag = "auto-xy text-body-medium text-align-x-left content-muted"
		})
	end

	children.MaxHeight = React.createElement("UISizeConstraint", {
		MaxSize = Vector2.new(1e999, 180)
	})

	return children
end

local function renderAddedPlayerChips(props)
	if #props.addedPlayers == 0 then
		return nil
	end

	local children = {}

	for k, addedPlayer in props.addedPlayers do
		children[`Added{addedPlayer.userId}`] = React.createElement(chip, {
			testId = `--purchase-prompt-chip-added-player-{addedPlayer.userId}`,
			text = addedPlayer.displayName,
			leading = {
				type = "AvatarGroup",
				props = {
					avatars = { addedPlayer.userId }
				}
			},
			trailing = iconName.X,
			onActivated = addedPlayer.onRemove,
			LayoutOrder = k
		})
	end

	return React.createElement(
		view,
		{ tag = "row wrap gap-small size-full-0 auto-y", LayoutOrder = 3 },
		children
	)
end

local function PeopleSearch(p2)
	local viewProps = p2.viewProps
	local ref = React.useRef(nil)
	local state, setState = React.useState(0)
	local state2, setState2 = React.useState(nil)

	local searchResults = viewProps.searchResults

	local v6 = React.useMemo(function()
		local result = {}

		for k, searchResult in searchResults do
			local v7 = {
				id = searchResult.userId,
				text = searchResult.displayName,
				leading = { type = "Avatar", userId = searchResult.userId },
				ref = 0
			}
			local v8 = if k == 1 then setState2 else nil
			v7.ref = v8
			table.insert(result, v7)
		end

		return result
	end, { searchResults })

	local v7 = React.useCallback(function(p3)
		for k, searchResult in searchResults do
			if searchResult.userId == p3 then
				searchResult.onSelected()
				break
			end
		end
	end, { searchResults })

	local v8 = React.useCallback(function(p3)
		setState(p3.AbsoluteSize.X)
	end, {})

	React.useEffect(function()
		local v9 = if ref.current then getFirstFocusableDescendant(ref.current) else nil
		local v10 = state2

		if v9 == nil or v10 == nil then
			return nil
		end

		v9.NextSelectionDown = v10
		v10.NextSelectionUp = v9
		return function()
			v9.NextSelectionDown = nil
			v10.NextSelectionUp = nil
		end
	end, { state2 })

	return React.createElement(
		view,
		{
			tag = "size-full-0 auto-y",
			ref = ref,
			onAbsoluteSizeChanged = v8,
			LayoutOrder = p2.LayoutOrder
		},
		{
			Search = React.createElement(searchInput, {
				testId = "--purchase-prompt-searchinput-people",
				text = viewProps.searchText,
				placeholder = viewProps.locales.searchPeople,
				onChanged = viewProps.onSearchTextChanged,
				width = UDim.new(1, 0)
			}),
			Results = React.createElement(menu, {
				testId = "--purchase-prompt-menu-search-results",
				isOpen = viewProps.isSearchMenuOpen,
				items = v6,
				anchorRef = ref,
				width = UDim.new(0, state),
				maxHeight = 240,
				onPressedOutside = viewProps.onSearchMenuDismissed,
				onActivated = v7
			})
		}
	)
end

local function renderPrivateServerLink(props)
	local createElement = React.createElement

	local createElement2 = React.createElement

	local v10 = {
		Text = React.createElement(view, {
			tag = "col fill gap-xsmall auto-y",
			LayoutOrder = 1
		}, {
			Heading = React.createElement(text, {
				Text = props.locales.privateServerLink,
				tag = "auto-xy text-title-large content-emphasis",
				LayoutOrder = 1
			}),
			Description = React.createElement(text, {
				Text = props.locales.anyoneWithThisLinkCanJoin,
				tag = "auto-xy text-body-small content-muted",
				LayoutOrder = 2
			})
		}),
		Generate = 0
	}

	local v11 = if props.link == nil then React.createElement(button, {
		testId = "--purchase-prompt-button-generate-link",
		text = props.locales.generate,
		variant = buttonVariant.Standard,
		size = inputSize.Small,
		isLoading = props.isGeneratingLink,
		onActivated = props.onGenerateLink,
		LayoutOrder = 2
	}) else nil
	v10.Generate = v11
	local children = {
		Header = createElement2(
			view,
			{
				tag = "row align-y-center gap-medium size-full-0 auto-y",
				LayoutOrder = 1
			},
			v10
		),
		Field = 0
	}

	local createElement3 = React.createElement
	local v13 = {
		testId = "--purchase-prompt-textinput-link",
		label = "",
		text = props.linkText,
		placeholder = props.locales.generateLinkPlaceholder,
		onChanged = props.onLinkTextChanged,
		isDisabled = props.link == nil,
		focusBehavior = inputFocusBehavior.Highlight,
		iconTrailing = 0,
		width = 0,
		LayoutOrder = 2
	}
	local v14

	if props.link then
		v14 = { name = 0, onActivated = 0 }
		local v15 = if props.isLinkCopied then iconName.Check else iconName.TwoStackedSquares
		v14.name = v15
		v14.onActivated = props.onCopyLink
	end

	v13.iconTrailing = v14

	v13.width = UDim.new(1, 0)
	children.Field = createElement3(textInput, v13)
	return createElement(view, {
		tag = "col gap-small size-full-0 auto-y",
		LayoutOrder = 4
	}, children)
end

local function VIPServerConfigurationView(props)
	local v6 = useTokens()

	local createElement = React.createElement
	local root = sheet.Root
	local v7 = {
		onClose = props.onDismiss,
		preferCenterSheet = true,
		snapPoints = v5,
		defaultSnapPointIndex = #v5,
		ref = props.focusRootRef,
		testId = "VIPServerConfigurationView"
	}

	local children = {
		Header = React.createElement(sheet.Header, {}, {
			Title = React.createElement(text, {
				Text = props.locales.title,
				tag = "auto-xy text-heading-small text-align-x-left content-emphasis"
			})
		}),
		Content = 0,
		Actions = 0
	}

	local createElement2 = React.createElement
	local content = sheet.Content

	local createElement3 = React.createElement

	local v12 = {
		Purchased = React.createElement(
			view,
			{ tag = "row align-y-center gap-small size-full-0 auto-y", LayoutOrder = 0 },
			{
				Icon = React.createElement(icon, {
					name = iconName.CircleCheck,
					size = iconSize.Small,
					LayoutOrder = 1
				}),
				Text = React.createElement(text, {
					testId = "--purchase-prompt-text-purchased",
					Text = props.locales.purchased,
					tag = "fill auto-y text-body-medium text-wrap text-align-x-left content-default",
					LayoutOrder = 2
				})
			}
		),
		ServerName = React.createElement(textInput, {
			testId = "--purchase-prompt-textinput-server-name",
			label = props.locales.serverName,
			text = props.serverName,
			onChanged = props.onServerNameChanged,
			width = UDim.new(1, 0),
			LayoutOrder = 1
		}),
		WhoCanJoin = React.createElement(
			view,
			{ tag = "col gap-small size-full-0 auto-y", LayoutOrder = 2 },
			{
				Heading = React.createElement(text, {
					Text = props.locales.whoCanJoin,
					tag = "auto-xy text-title-large content-emphasis",
					LayoutOrder = 1
				}),
				Search = React.createElement(PeopleSearch, {
					viewProps = props,
					LayoutOrder = 2
				}),
				AddedPlayers = renderAddedPlayerChips(props),
				InThisServer = React.createElement(text, {
					Text = props.locales.inThisServer,
					tag = "auto-xy text-title-small content-default",
					LayoutOrder = 4
				}),
				PlayerList = React.createElement(scrollView, {
					Size = UDim2.fromScale(1, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					layout = {
						FillDirection = Enum.FillDirection.Vertical,
						Padding = UDim.new(0, v6.Gap.Small)
					},
					scroll = {
						ScrollingDirection = Enum.ScrollingDirection.Y,
						AutomaticSize = Enum.AutomaticSize.Y,
						AutomaticCanvasSize = Enum.AutomaticSize.Y,
						CanvasSize = UDim2.fromScale(0, 0)
					},
					LayoutOrder = 5
				}, renderPlayerList(props))
			}
		),
		FriendsAllowed = React.createElement(
			view,
			{
				tag = "row align-y-center gap-medium size-full-0 auto-y",
				LayoutOrder = 3
			},
			{
				Text = React.createElement(
					view,
					{ tag = "col fill gap-xxsmall auto-y", LayoutOrder = 1 },
					{
						Label = React.createElement(text, {
							Text = props.locales.friendsAllowed,
							tag = "auto-xy text-body-medium content-emphasis",
							LayoutOrder = 1
						}),
						Description = React.createElement(text, {
							Text = props.locales.friendsAllowedDescription,
							tag = "size-full-0 auto-y text-body-small text-wrap text-align-x-left content-muted",
							LayoutOrder = 2
						})
					}
				),
				Toggle = React.createElement(toggle, {
					testId = "--purchase-prompt-toggle-friends-allowed",
					label = "",
					isChecked = props.friendsAllowed,
					onActivated = props.onFriendsAllowedChanged,
					LayoutOrder = 2
				})
			}
		),
		PrivateServerLink = renderPrivateServerLink(props),
		Error = 0
	}
	local v13 = if props.hasError then React.createElement(text, {
		testId = "--purchase-prompt-text-error",
		Text = props.locales.somethingWentWrong,
		tag = "auto-xy text-body-medium content-system-alert",
		LayoutOrder = 5
	}) else nil
	v12.Error = v13
	children.Content = createElement2(content, { LayoutOrder = 2 }, {
		Body = createElement3(view, { tag = "col gap-large size-full-0 auto-y" }, v12)
	})

	children.Actions = React.createElement(sheet.Actions, { LayoutOrder = 3 }, {
		Continue = React.createElement(button, {
			testId = "--purchase-prompt-button-continue",
			text = props.locales.continue,
			variant = buttonVariant.Emphasis,
			fillBehavior = fillBehavior.Fill,
			onActivated = props.onSave,
			isLoading = props.isSaving
		})
	})
	return createElement(root, v7, children)
end

return VIPServerConfigurationView
