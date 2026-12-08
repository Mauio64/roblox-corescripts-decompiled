local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Squads/React")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Squads/Foundation")

local Constants = require("@game/CorePackages/Workspace/Packages/_Index/Squads/Squads/Common/Constants")

local dialog = Foundation.Dialog
local avatarSize = Foundation.Enums.AvatarSize
local buttonVariant = Foundation.Enums.ButtonVariant
local dialogSize = Foundation.Enums.DialogSize
local orientation = Foundation.Enums.Orientation
local useTokens = Foundation.Hooks.useTokens

local function SquadLobbyJoinDialogView(props)
	local v5 = useTokens()
	local v6 = if props.isWideMode then dialogSize.Medium else dialogSize.Small
	local v7

	if props.gameImage then
		v7 = React.createElement(dialog.HeroMedia, {
			media = props.gameImage,
			aspectRatio = 16 / 9,
			scaleType = Enum.ScaleType.Crop
		})
	end

	local v8 = if v6 == dialogSize.Medium then v5.Padding.XLarge else v5.Padding.Large
	local medium = v5.Padding.Medium
	local v9

	if v7 and props.rating then
		v9 = React.createElement(Foundation.View, {
			tag = "size-full-0 auto-y",
			LayoutOrder = 1
		}, {
			Media = React.createElement(Foundation.View, {
				tag = "col size-full-0 auto-y"
			}, v7),
			Rating = React.createElement(Foundation.View, {
				tag = "anchor-bottom-right auto-xy",
				Position = UDim2.new(1, v8 - medium, 1, -medium),
				ZIndex = 2,
				testId = `{props.testId}--rating`
			}, props.rating)
		})
	end

	local v10 = {
		text = props.joinText,
		variant = buttonVariant.Emphasis,
		onActivated = props.onJoin
	}

	local createElement = React.createElement
	local overlayProvider = Foundation.OverlayProvider
	local v11 = { DisplayOrder = Constants.SQUAD_LOBBY_MODAL_DISPLAY_ORDER }

	local createElement2 = React.createElement
	local root = dialog.Root
	local v13 = {
		ref = props.dialogRef,
		size = v6,
		disablePortal = props.disablePortal ~= nil and props.disablePortal,
		hasBackdrop = props.hasBackdrop == nil or props.hasBackdrop,
		onClose = props.onClose,
		testId = props.testId
	}
	local children = {
		HeroMedia = v9 or v7,
		Content = 0,
		Actions = 0
	}

	local createElement3 = React.createElement
	local content = dialog.Content

	local createElement4 = React.createElement
	local view = Foundation.View

	local createElement5 = React.createElement
	local view2 = Foundation.View

	local v20 = {
		Avatar = React.createElement(Foundation.Avatar, {
			userId = props.userId,
			size = avatarSize.Medium,
			LayoutOrder = 1,
			testId = `{props.testId}--avatar`
		}),
		TextColumn = 0
	}

	local createElement6 = React.createElement
	local view3 = Foundation.View

	local v23 = if props.playerName then React.createElement(Foundation.Text, {
		tag = "size-full-0 auto-y text-title-medium text-no-wrap text-align-x-left text-truncate-end content-emphasis",
		Text = props.playerName,
		LayoutOrder = 1,
		testId = `{props.testId}--player-name`
	}) else nil
	v20.TextColumn = createElement6(
		view3,
		{ tag = "col shrink gap-xxsmall size-full-0 auto-y", LayoutOrder = 2 },
		{
			PlayerName = v23,
			PlayingRow = React.createElement(
				Foundation.View,
				{
					tag = "row align-y-center gap-xsmall size-full-0 auto-y",
					LayoutOrder = 2
				},
				{
					IsPlaying = React.createElement(Foundation.Text, {
						tag = "auto-xy text-body-medium text-no-wrap content-default",
						Text = props.isPlayingText,
						LayoutOrder = 1
					}),
					ExperienceName = React.createElement(Foundation.Text, {
						tag = "shrink auto-xy text-title-medium text-no-wrap text-align-x-left text-truncate-end content-emphasis",
						Text = props.experienceName,
						LayoutOrder = 2,
						testId = `{props.testId}--experience-name`
					})
				}
			)
		}
	)
	children.Content = createElement3(content, { LayoutOrder = 2 }, {
		Details = createElement4(view, { tag = "col gap-medium size-full-0 auto-y" }, {
			PlayerRow = createElement5(
				view2,
				{
					tag = "row align-y-center gap-medium size-full-0 auto-y",
					LayoutOrder = 1
				},
				v20
			)
		})
	})

	children.Actions = React.createElement(dialog.Actions, {
		LayoutOrder = 3,
		orientation = orientation.Vertical,
		actions = props.viewProfileText and props.onViewProfile and {
			v10,
			{
				text = props.viewProfileText,
				variant = buttonVariant.Standard,
				onActivated = props.onViewProfile
			}
		} or { v10 }
	})
	return createElement(overlayProvider, v11, {
		Dialog = createElement2(root, v13, children)
	})
end

return SquadLobbyJoinDialogView
