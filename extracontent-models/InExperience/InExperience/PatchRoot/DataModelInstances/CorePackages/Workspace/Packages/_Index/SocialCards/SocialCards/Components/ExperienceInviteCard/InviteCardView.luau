local parent = script:FindFirstAncestor("SocialCards").Parent

local Foundation = require(parent.Foundation)
local React = require(parent.React)

local InviteTypes = require(script.Parent.InviteTypes)

local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local Icon = Foundation.Icon
local Button = Foundation.Button
local Skeleton = Foundation.Skeleton
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens
local useScaledValue = Foundation.Hooks.useScaledValue

local InviteCardStatus = InviteTypes.InviteCardStatus

local function SkeletonRow(props)
	return React.createElement(
		View,
		{
			tag = `row align-y-center {props.heightTag}`,
			LayoutOrder = props.LayoutOrder
		},
		{
			Skeleton = React.createElement(Skeleton, {
				Size = UDim2.fromScale(props.width, 1),
				radius = Radius.Small,
				testId = props.testId
			})
		}
	)
end

local function Media(props)
	local cornerRadius = {
		topLeft = props.radius,
		topRight = props.radius,
		bottomLeft = 0,
		bottomRight = 0
	}
	local createElement = React.createElement
	local v = {
		tag = "bg-shift-200",
		testId = "InviteCardThumbnail",
		Size = UDim2.fromOffset(props.width, props.width),
		cornerRadius = cornerRadius,
		LayoutOrder = 1
	}
	local image

	if props.status == InviteCardStatus.Ready then
		image = React.createElement(Image, {
			tag = "size-full",
			testId = "InviteCardThumbnailImage",
			Image = props.thumbnail,
			ScaleType = Enum.ScaleType.Crop,
			cornerRadius = cornerRadius
		})
	end

	local placeholder

	if props.status == InviteCardStatus.Unavailable then
		placeholder = React.createElement(Icon, {
			name = IconName.Controller,
			size = IconSize.XLarge,
			tag = "position-center-center anchor-center-center",
			testId = "InviteCardThumbnailPlaceholder"
		})
	end

	return createElement(View, v, { Image = image, Placeholder = placeholder })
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

	return React.createElement(Text, {
		tag = "size-full-0 auto-y text-title-medium text-no-wrap text-align-x-left text-truncate-end content-emphasis",
		testId = "InviteCardTitle",
		Text = props.text,
		LayoutOrder = props.LayoutOrder
	})
end

local function Description(props)
	local visible = React.useMemo(function()
		return props.text:map(function(p): boolean
			return p ~= ""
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

	return React.createElement(Text, {
		tag = "size-full-0 auto-y text-body-medium text-no-wrap text-align-x-left text-truncate-end content-default",
		testId = "InviteCardDescription",
		Text = props.text,
		Visible = visible,
		LayoutOrder = props.LayoutOrder
	})
end

local function InviteCardView(props)
	local v = useTokens()
	local width = useScaledValue(250)
	local medium = v.Radius.Medium
	local isLoading = props.status == InviteCardStatus.Loading
	local onJoin

	if props.status == InviteCardStatus.Ready then
		onJoin = props.onJoin
	end

	local createElement = React.createElement
	local v2 = {
		tag = "col auto-y bg-shift-200",
		testId = "InviteCardView",
		Size = UDim2.fromOffset(width, 0),
		cornerRadius = UDim.new(0, medium),
		LayoutOrder = props.LayoutOrder
	}
	local v3 = {
		Media = React.createElement(Media, {
			status = props.status,
			thumbnail = props.thumbnail,
			width = width,
			radius = medium
		}),
		Content = 0
	}

	local createElement2 = React.createElement

	local v4 = {
		Text = React.createElement(View, { tag = "col fill gap-xsmall auto-y", LayoutOrder = 1 }, {
			Title = React.createElement(Title, {
				text = props.title,
				isLoading = isLoading,
				LayoutOrder = 1
			}),
			Description = React.createElement(Description, {
				text = props.description,
				isLoading = isLoading,
				LayoutOrder = 2
			})
		}),
		Join = 0
	}
	local join

	if onJoin then
		join = React.createElement(Button, {
			text = props.joinText,
			variant = ButtonVariant.Emphasis,
			size = InputSize.Small,
			onActivated = onJoin,
			testId = "InviteCardJoin",
			LayoutOrder = 2
		})
	end

	v4.Join = join
	v3.Content = createElement2(
		View,
		{ tag = "row align-y-center gap-small size-full-0 auto-y padding-medium", LayoutOrder = 2 },
		v4
	)
	return createElement(View, v2, v3)
end

return React.memo(InviteCardView)
