local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local ReactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/ReactUtils")

local FFlagMomentsCommentRowRedesign = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsCommentRowRedesign")
local FFlagMomentsCommentRowTrailingReaction = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsCommentRowTrailingReaction")
local FFlagMomentsCommentsAttachSheetScroller = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsCommentsAttachSheetScroller")
local FFlagMomentsEngagementToasts = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsEngagementToasts")
local ImageWithSkeleton = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/ImageWithSkeleton")
local CommentActionsMenu = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Comments/List/Rows/CommentRow/CommentActionsMenu")
local CommentDeleteConfirmationDialog = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Comments/List/Rows/CommentRow/CommentDeleteConfirmationDialog")
local CommentReactionButton = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Comments/List/Rows/CommentRow/CommentReactionButton")
local CommentRowHighlight = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Comments/List/Rows/CommentRow/CommentRowHighlight")
local CommentTranslationToggle = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Comments/List/Rows/CommentRow/CommentTranslationToggle")
local getLineHeights = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Comments/List/Rows/getLineHeights")

local radius = Foundation.Enums.Radius
local stateLayerAffordance = Foundation.Enums.StateLayerAffordance
local thumbnailSize = Foundation.Enums.ThumbnailSize
local thumbnailType = Foundation.Enums.ThumbnailType
local getRbxThumb = Foundation.Utility.getRbxThumb
local useComposedRef = ReactUtils.useComposedRef
local useTokens = Foundation.Hooks.useTokens

local function noop() end

local function CommentRowView(props)
	local v5 = useTokens()
	local actionsMenu = props.actionsMenu
	local deleteConfirmation = props.deleteConfirmation
	local translationToggle = props.translationToggle
	local v6

	if translationToggle ~= nil then
		v6 = React.createElement(CommentTranslationToggle, {
			commentId = props.commentId,
			isShowingTranslation = translationToggle.isShowingTranslation,
			onToggle = translationToggle.onToggle,
			LayoutOrder = FFlagMomentsCommentRowRedesign and 3 or 5
		})
	end

	local v7 = not (actionsMenu == nil) and actionsMenu.anchorRef ~= nil
	local v8 = not (actionsMenu == nil) and not v7

	local state, setState = React.useState(nil)
	local v9 = useComposedRef(props.gestureRef, setState)
	local v10 = React.useMemo(function()
		return { current = state }
	end, { state })

	local v11 = actionsMenu ~= nil
		and v7
		and (actionsMenu.isOpen and "Active" or props.isLongPressCharging and "Charging" or "Idle")
		or nil

	local v12 = FFlagMomentsEngagementToasts and props.isPinned == true
	local v13 = v12 and v11 == nil and "Idle" or v11
	local v14

	if props.avatarUserId ~= nil then
		v14 = getRbxThumb(thumbnailType.AvatarHeadShot, props.avatarUserId, thumbnailSize.Medium)
	end

	local v16 = if FFlagMomentsCommentRowRedesign then v5.Typography.TitleMedium else v5.Typography.TitleSmall
	local v17 = getLineHeights(v16)

	local v18 = FFlagMomentsCommentRowTrailingReaction and (v8 or props.showReactionControl == true)
	local state2, setState2 = React.useState(0)
	local v19 = React.useCallback(function(p2)
		setState2(p2.AbsoluteSize.X)
	end, {})
	local udim

	if FFlagMomentsCommentsAttachSheetScroller then
		local v21 = (if FFlagMomentsCommentRowRedesign then v5.Size.Size_800 else v5.Size.Size_700) + v5.Gap.Medium

		if FFlagMomentsCommentRowTrailingReaction then
			if v18 then
				v21 += state2 + v5.Gap.Medium
			end
		elseif actionsMenu ~= nil and not v7 then
			v21 += v5.Size.Size_600 + v5.Gap.Medium
		end

		udim = UDim2.new(1, -v21, 0, 0)
	end

	local createElement = React.createElement
	local view = Foundation.View
	local v20 = {
		tag = "size-full-0 auto-y",
		LayoutOrder = props.LayoutOrder,
		GroupTransparency = props.GroupTransparency,
		testId = `moments-comment-row-{props.commentId}`
	}
	local v22

	if v13 ~= nil then
		local createElement2 = React.createElement
		local v24 = { commentId = props.commentId, phase = v13, restStyle = 0 }

		local v25 = if v12 then v5.Color.Shift.Shift_100 else nil
		v24.restStyle = v25
		v22 = createElement2(CommentRowHighlight, v24)
	end

	local createElement2 = React.createElement
	local view2 = Foundation.View
	local v23 = {
		tag = {
			["row gap-medium size-full-0 auto-y padding-x-small padding-top-small"] = true,
			["padding-bottom-small"] = FFlagMomentsCommentRowRedesign or not props.showReactionControl
		},
		ref = v9,
		onActivated = 0,
		onStateChanged = 0,
		stateLayer = 0,
		selection = 0,
		testId = 0
	}

	local v24 = if props.isGestureSurfaceActive then noop else nil
	v23.onActivated = v24
	local v25 = if props.isGestureSurfaceActive then props.onContentStateChanged else nil
	v23.onStateChanged = v25
	v23.stateLayer = props.isGestureSurfaceActive and {
		affordance = stateLayerAffordance.None
	} or nil
	v23.selection = { Selectable = false }

	v23.testId = `moments-comment-row-content-{props.commentId}`

	local createElement3 = React.createElement
	local view3 = Foundation.View
	local v26 = {
		tag = {
			["size-800-800"] = FFlagMomentsCommentRowRedesign,
			["size-700-700"] = not FFlagMomentsCommentRowRedesign
		},
		LayoutOrder = 1,
		testId = 0
	}

	local v27 = if props.avatarUserId == nil then `moments-comment-avatar-fallback-{props.commentId}` else `moments-comment-avatar-{props.commentId}`
	v26.testId = v27
	local children = {
		Avatar = createElement3(view3, v26, {
			Image = React.createElement(ImageWithSkeleton, {
				Image = v14,
				Size = UDim2.fromScale(1, 1),
				radius = radius.Circle,
				backgroundStyle = props.avatarBackgroundStyle
			})
		}),
		TextColumn = 0,
		ActionsMenu = 0,
		Trailing = 0
	}

	local createElement4 = React.createElement
	local view4 = Foundation.View
	local v28 = {
		tag = {
			["col auto-y"] = true,
			fill = not FFlagMomentsCommentsAttachSheetScroller,
			["gap-xsmall"] = FFlagMomentsCommentRowRedesign,
			["gap-small"] = not FFlagMomentsCommentRowRedesign
		},
		Size = udim,
		LayoutOrder = 2,
		testId = `moments-comment-content-{props.commentId}`
	}

	local createElement5 = React.createElement
	local view5 = Foundation.View
	local v30 = {
		tag = {
			["col size-full-0 auto-y"] = true,
			["gap-xxsmall"] = FFlagMomentsCommentRowRedesign,
			["gap-xsmall"] = not FFlagMomentsCommentRowRedesign
		},
		LayoutOrder = 1,
		testId = `moments-comment-main-content-{props.commentId}`
	}

	local createElement6 = React.createElement
	local view6 = Foundation.View
	local v31 = {
		tag = "row align-y-center gap-xsmall size-full-0 auto-y clip",
		LayoutOrder = 1,
		testId = `moments-comment-metadata-{props.commentId}`
	}
	local v33

	if props.isAuthorLoading then
		v33 = React.createElement(
			Foundation.View,
			{
				Size = UDim2.fromOffset(v5.Size.Size_2000, v17),
				tag = "row align-y-center",
				LayoutOrder = 1
			},
			{
				Bar = React.createElement(Foundation.Skeleton, {
					Size = UDim2.new(1, 0, 0, v5.Size.Size_300),
					radius = radius.Medium,
					testId = `moments-comment-author-loading-{props.commentId}`
				})
			}
		)
	else
		v33 = React.createElement(Foundation.Text, {
			tag = {
				["shrink auto-xy text-truncate-end"] = true,
				["text-title-medium content-emphasis"] = FFlagMomentsCommentRowRedesign,
				["text-title-small content-default"] = not FFlagMomentsCommentRowRedesign
			},
			LayoutOrder = 1,
			Text = props.authorLabel,
			testId = `moments-comment-author-{props.commentId}`
		})
	end

	local v34 = if not FFlagMomentsCommentRowRedesign and props.metadataLabel ~= nil then React.createElement(Foundation.Text, {
		tag = "auto-xy text-body-small content-muted",
		LayoutOrder = 2,
		Text = "·"
	}) else nil

	local v35 = if not FFlagMomentsCommentRowRedesign then React.createElement(Foundation.Text, {
		tag = "auto-xy text-body-small text-truncate-end content-muted",
		LayoutOrder = 3,
		Text = props.metadataLabel or "",
		testId = `moments-comment-timestamp-{props.commentId}`
	}) else nil

	local v36 = if not FFlagMomentsCommentRowRedesign and props.headerAction ~= nil then React.createElement(
		Foundation.View,
		{ tag = "auto-xy", LayoutOrder = 4 },
		{ Action = props.headerAction }
	) else nil
	local children2 = {
		Header = createElement6(view6, v31, {
			Author = v33,
			Separator = v34,
			Timestamp = v35,
			HeaderAction = v36,
			TranslationToggle = if not FFlagMomentsCommentRowRedesign then v6 else nil
		}),
		Body = 0,
		BodyMeasure = 0
	}

	local createElement7 = React.createElement
	local text = Foundation.Text
	local v38 = {
		tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left",
		LayoutOrder = 2,
		Text = props.bodyText or props.text,
		RichText = props.bodyText ~= nil,
		textStyle = 0,
		ref = 0,
		onAbsoluteSizeChanged = 0,
		testId = 0
	}
	local v39 = props.bodyTextStyle

	if not v39 then
		v39 = if FFlagMomentsCommentRowRedesign then v5.Color.Content.Default else v5.Color.Content.Emphasis
	end

	v38.textStyle = v39

	v38.ref = props.bodyRef
	v38.onAbsoluteSizeChanged = props.onBodyAbsoluteSizeChanged
	v38.testId = `moments-comment-body-{props.commentId}`
	children2.Body = createElement7(text, v38)

	local v40 = if props.bodyMeasureRef ~= nil then React.createElement(Foundation.Text, {
		tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left",
		LayoutOrder = 3,
		RichText = true,
		Visible = false,
		ref = props.bodyMeasureRef,
		testId = `moments-comment-body-measure-{props.commentId}`
	}) else nil
	children2.BodyMeasure = v40
	local v29 = {
		MainContent = createElement5(view5, v30, children2),
		Reaction = 0,
		Footer = 0
	}

	local v41 = if not (FFlagMomentsCommentRowRedesign or not props.showReactionControl) then React.createElement(CommentReactionButton, {
		commentId = props.commentId,
		isReactionSelected = props.isReactionSelected == true,
		isReactionDisabled = props.isReactionDisabled == true,
		reactionCountLabel = props.reactionCountLabel or "0",
		isReactionCountHidden = props.isReactionCountHidden,
		onReactionActivated = props.onReactionActivated or noop,
		LayoutOrder = 2
	}) else nil
	v29.Reaction = v41
	local v42

	if
		FFlagMomentsCommentRowRedesign
		and (props.metadataLabel ~= nil or props.headerAction ~= nil or props.showReactionControl or translationToggle ~= nil)
	then
		local createElement8 = React.createElement
		local view7 = Foundation.View
		local v43 = {
			tag = {
				["row align-y-center gap-small"] = true,
				["size-full-0 auto-y"] = not FFlagMomentsCommentRowTrailingReaction,
				["size-full-600"] = FFlagMomentsCommentRowTrailingReaction
			},
			LayoutOrder = 2,
			testId = `moments-comment-footer-{props.commentId}`
		}

		local createElement9 = React.createElement
		local view8 = Foundation.View
		local v45 = {
			tag = {
				["row align-y-center fill gap-small auto-y clip"] = true,
				wrap = translationToggle ~= nil
			},
			LayoutOrder = 1,
			testId = `moments-comment-footer-metadata-{props.commentId}`
		}

		local v47 = if props.metadataLabel ~= nil then React.createElement(Foundation.Text, {
			tag = "auto-xy text-body-small text-truncate-end content-muted",
			LayoutOrder = 1,
			Text = props.metadataLabel,
			testId = `moments-comment-timestamp-{props.commentId}`
		}) else nil

		local v48 = if props.headerAction ~= nil then React.createElement(
			Foundation.View,
			{ tag = "auto-xy", LayoutOrder = 2 },
			{ Action = props.headerAction }
		) else nil
		local v44 = {
			Metadata = createElement9(view8, v45, {
				Timestamp = v47,
				HeaderAction = v48,
				TranslationToggle = v6
			}),
			Reaction = 0
		}

		local v49 = if not (FFlagMomentsCommentRowTrailingReaction or not props.showReactionControl) then React.createElement(CommentReactionButton, {
			commentId = props.commentId,
			isReactionSelected = props.isReactionSelected == true,
			isReactionDisabled = props.isReactionDisabled == true,
			reactionCountLabel = props.reactionCountLabel or "0",
			isReactionCountHidden = props.isReactionCountHidden,
			onReactionActivated = props.onReactionActivated or noop,
			LayoutOrder = 2
		}) else nil
		v44.Reaction = v49
		v42 = createElement8(view7, v43, v44)
	end

	v29.Footer = v42
	children.TextColumn = createElement4(view4, v28, v29)

	local v43 = if not FFlagMomentsCommentRowTrailingReaction and actionsMenu ~= nil and not v7 then React.createElement(CommentActionsMenu, {
		commentId = props.commentId,
		items = actionsMenu.items,
		isOpen = actionsMenu.isOpen,
		onButtonActivated = actionsMenu.onButtonActivated,
		onClose = actionsMenu.onClose,
		LayoutOrder = 3
	}) else nil
	children.ActionsMenu = v43
	local v44

	if v18 then
		local createElement8 = React.createElement
		local view7 = Foundation.View

		if not FFlagMomentsCommentsAttachSheetScroller then
			v19 = nil
		end

		local v45 = {
			tag = "col align-x-right self-stretch auto-x",
			LayoutOrder = 3,
			onAbsoluteSizeChanged = v19,
			testId = `moments-comment-trailing-{props.commentId}`
		}

		local v47 = if actionsMenu ~= nil and not v7 then React.createElement(CommentActionsMenu, {
			commentId = props.commentId,
			items = actionsMenu.items,
			isOpen = actionsMenu.isOpen,
			onButtonActivated = actionsMenu.onButtonActivated,
			onClose = actionsMenu.onClose,
			LayoutOrder = 1
		}) else nil

		local v48 = if props.showReactionControl then React.createElement(Foundation.View, {
			tag = "grow",
			Size = UDim2.fromOffset(0, not v8 and 0 or v5.Gap.XSmall),
			LayoutOrder = 2
		}) else nil

		local v49 = if props.showReactionControl then React.createElement(CommentReactionButton, {
			commentId = props.commentId,
			isReactionSelected = props.isReactionSelected == true,
			isReactionDisabled = props.isReactionDisabled == true,
			reactionCountLabel = props.reactionCountLabel or "0",
			isReactionCountHidden = props.isReactionCountHidden,
			onReactionActivated = props.onReactionActivated or noop,
			rightInset = (v5.Size.Size_600 - v5.Size.Size_400) / 2,
			LayoutOrder = 3
		}) else nil

		local v50 = if props.showReactionControl then React.createElement(Foundation.View, {
			tag = "fill",
			Size = UDim2.fromOffset(0, not v8 and 0 or v5.Size.Size_600 + v5.Gap.XSmall),
			LayoutOrder = 4
		}) else nil
		v44 = createElement8(view7, v45, {
			ActionsMenu = v47,
			ReactionTopSpacer = v48,
			Reaction = v49,
			ReactionBottomSpacer = v50
		})
	end

	children.Trailing = v44
	local v21 = {
		Highlight = v22,
		Content = createElement2(view2, v23, children),
		RowActionsMenu = 0,
		DeleteConfirmation = 0
	}

	local v45 = if actionsMenu ~= nil and not not v7 and state ~= nil then React.createElement(CommentActionsMenu, {
		commentId = props.commentId,
		items = actionsMenu.items,
		isOpen = actionsMenu.isOpen,
		anchorRef = v10,
		onButtonActivated = actionsMenu.onButtonActivated,
		onClose = actionsMenu.onClose
	}) else nil
	v21.RowActionsMenu = v45

	local v46 = if deleteConfirmation ~= nil then React.createElement(CommentDeleteConfirmationDialog, {
		commentId = props.commentId,
		onConfirm = deleteConfirmation.onConfirm,
		onCancel = deleteConfirmation.onCancel
	}) else nil
	v21.DeleteConfirmation = v46
	return createElement(view, v20, v21)
end

return CommentRowView
