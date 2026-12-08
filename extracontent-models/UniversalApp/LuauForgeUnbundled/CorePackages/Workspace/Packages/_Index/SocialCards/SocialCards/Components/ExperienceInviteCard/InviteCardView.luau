local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/SocialCards/React")

local InviteTypes = require("@game/CorePackages/Workspace/Packages/_Index/SocialCards/SocialCards/Components/ExperienceInviteCard/InviteTypes")

local view = Foundation.View
local text = Foundation.Text
local image = Foundation.Image
local icon = Foundation.Icon
local button = Foundation.Button
local skeleton = Foundation.Skeleton
local buttonVariant = Foundation.Enums.ButtonVariant
local iconName = Foundation.Enums.IconName
local iconSize = Foundation.Enums.IconSize
local inputSize = Foundation.Enums.InputSize
local radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens
local useScaledValue = Foundation.Hooks.useScaledValue

local inviteCardStatus = InviteTypes.InviteCardStatus

local function SkeletonRow(props)
	return React.createElement(
		view,
		{
			tag = `row align-y-center {props.heightTag}`,
			LayoutOrder = props.LayoutOrder
		},
		{
			Skeleton = React.createElement(skeleton, {
				Size = UDim2.fromScale(props.width, 1),
				radius = radius.Small,
				testId = props.testId
			})
		}
	)
end

local function Media(props)
	local v5 = {
		topLeft = props.radius,
		topRight = props.radius,
		bottomLeft = 0,
		bottomRight = 0
	}
	local createElement = React.createElement
	local v7 = {
		tag = "bg-shift-200",
		testId = "InviteCardThumbnail",
		Size = UDim2.fromOffset(props.width, props.width),
		cornerRadius = v5,
		LayoutOrder = 1
	}

	local v9 = if props.status == inviteCardStatus.Ready then React.createElement(image, {
		tag = "size-full",
		testId = "InviteCardThumbnailImage",
		Image = props.thumbnail,
		ScaleType = Enum.ScaleType.Crop,
		cornerRadius = v5
	}) else nil

	local v10 = if props.status == inviteCardStatus.Unavailable then React.createElement(icon, {
		name = iconName.Controller,
		size = iconSize.XLarge,
		tag = "position-center-center anchor-center-center",
		testId = "InviteCardThumbnailPlaceholder"
	}) else nil
	return createElement(view, v7, { Image = v9, Placeholder = v10 })
end

local function Title(props)
	if props.isLoading then
		return React.createElement(SkeletonRow, {
			heightTag = "size-full-500",
			width = 0.6,
			testId = "InviteCardTitleSkeleton",
			LayoutOrder = props.LayoutOrder
		})
	end

	return React.createElement(text, {
		tag = "size-full-0 auto-y text-title-medium text-no-wrap text-align-x-left text-truncate-end content-emphasis",
		testId = "InviteCardTitle",
		Text = props.text,
		LayoutOrder = props.LayoutOrder
	})
end

local function Description(props)
	local v5 = React.useMemo(function()
		return props.text:map(function(p2): boolean
			return p2 ~= ""
		end)
	end, { props.text })

	if props.isLoading then
		return React.createElement(SkeletonRow, {
			heightTag = "size-full-500",
			width = 0.8,
			testId = "InviteCardDescriptionSkeleton",
			LayoutOrder = props.LayoutOrder
		})
	end

	return React.createElement(text, {
		tag = "size-full-0 auto-y text-body-medium text-no-wrap text-align-x-left text-truncate-end content-default",
		testId = "InviteCardDescription",
		Text = props.text,
		Visible = v5,
		LayoutOrder = props.LayoutOrder
	})
end

local function InviteCardView(props)
	local v5 = useTokens()
	local v6 = useScaledValue(250)
	local medium = v5.Radius.Medium
	local v7 = props.status == inviteCardStatus.Loading
	local onJoin = if props.status == inviteCardStatus.Ready then props.onJoin else nil

	local createElement = React.createElement
	local v9 = {
		tag = "col auto-y bg-shift-200",
		testId = "InviteCardView",
		Size = UDim2.fromOffset(v6, 0),
		cornerRadius = UDim.new(0, medium),
		LayoutOrder = props.LayoutOrder
	}
	local v10 = {
		Media = React.createElement(Media, {
			status = props.status,
			thumbnail = props.thumbnail,
			width = v6,
			radius = medium
		}),
		Content = 0
	}

	local createElement2 = React.createElement

	local v13 = {
		Text = React.createElement(view, {
			tag = "col fill gap-xsmall auto-y",
			LayoutOrder = 1
		}, {
			Title = React.createElement(Title, {
				text = props.title,
				isLoading = v7,
				LayoutOrder = 1
			}),
			Description = React.createElement(Description, {
				text = props.description,
				isLoading = v7,
				LayoutOrder = 2
			})
		}),
		Join = 0
	}

	local v14 = if onJoin then React.createElement(button, {
		text = props.joinText,
		variant = buttonVariant.Emphasis,
		size = inputSize.Small,
		onActivated = onJoin,
		testId = "InviteCardJoin",
		LayoutOrder = 2
	}) else nil
	v13.Join = v14
	v10.Content = createElement2(
		view,
		{
			tag = "row align-y-center gap-small size-full-0 auto-y padding-medium",
			LayoutOrder = 2
		},
		v13
	)
	return createElement(view, v9, v10)
end

return React.memo(InviteCardView)
