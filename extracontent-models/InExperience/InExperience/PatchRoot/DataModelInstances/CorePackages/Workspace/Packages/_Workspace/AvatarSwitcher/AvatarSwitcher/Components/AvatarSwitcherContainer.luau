local GuiService = game:GetService("GuiService")

local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
local parent = AvatarSwitcher.Parent

local React = require(parent.React)
local Foundation = require(parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local SignalsReact = require(parent.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local AvatarExperienceAnalytics = require(parent.AvatarExperienceAnalytics)

local useUnifiedEventListenerInExperience = AvatarExperienceAnalytics.useUnifiedEventListener.useUnifiedEventListenerInExperience

local EmptyState = require(AvatarSwitcher.Components.EmptyState)
local VerticalLayout = require(AvatarSwitcher.Components.VerticalLayout)
local HorizontalLayout = require(AvatarSwitcher.Components.HorizontalLayout)
local SingleItemLayout = require(AvatarSwitcher.Components.SingleItemLayout)
local TopBar = require(AvatarSwitcher.Components.TopBar)
local OutfitsGridWithMessage = require(AvatarSwitcher.Components.OutfitsGridWithMessage)
local PreviewPanel = require(AvatarSwitcher.Components.PreviewPanel)
local RespawnDialogContainer = require(AvatarSwitcher.Components.Modals.RespawnDialogContainer)
local getAvatarSwitcherStore = require(AvatarSwitcher.Stores.getAvatarSwitcherStore)
local ExperienceAvatarSupportType = require(AvatarSwitcher.Enums.ExperienceAvatarSupportType)

local AvatarExperienceCommon = require(parent.AvatarExperienceCommon)
local AvatarExperienceFlags = require(parent.AvatarExperienceFlags)
local FFlagAvatarSwitcherUiFixes = AvatarExperienceFlags.FFlagAvatarSwitcherUiFixes
local FFlagAXTimeoutAcknowledgementGating = AvatarExperienceFlags.FFlagAXTimeoutAcknowledgementGating
local SharedFlags = require(parent.SharedFlags)
local FFlagAlignSideSheetWindowCloseRight = SharedFlags.FFlagAlignSideSheetWindowCloseRight
local TimeoutBanner = AvatarExperienceCommon.Components.TimeoutBanner

local function AvatarSwitcherContainer(props)
	local v = useTokens()
	local v2 = useSignalState(getAvatarSwitcherStore)
	local v3 = useSignalState(v2.getIsEmpty)
	local v4 = SignalsReact.useSignalState(v2.getExperienceAvatarSupportType) == ExperienceAvatarSupportType.NoSupport

	useUnifiedEventListenerInExperience()

	if FFlagAXTimeoutAcknowledgementGating then
		AvatarExperienceCommon.Hooks.useAvatarChangeAcknowledgementPrompt(true)
	end

	React.useEffect(function()
		task.spawn(function()
			v2.fetchExperienceAvatarSupportType()
		end)
	end, {})

	local v5 = FFlagAlignSideSheetWindowCloseRight and not props.verticalLayout and not (v3 or v4)

	local createElement = React.createElement
	local v6 = { onClose = props.toggleWindow, hideClose = 0 }
	local hideClose

	if FFlagAlignSideSheetWindowCloseRight then
		hideClose = v5
	end

	v6.hideClose = hideClose
	local element = createElement(TopBar, v6)

	local element2 = React.createElement(Foundation.View, { tag = "auto-y size-full-0 col gap-0" }, {
		TopBar = element,
		TimeoutBanner = React.createElement(Foundation.View, {
			tag = "auto-y size-full-0 bg-surface-200"
		}, {
			Banner = React.createElement(TimeoutBanner, {
				shouldFetch = true,
				shouldNavigateOnClick = false
			})
		})
	})

	local element3 = React.createElement(OutfitsGridWithMessage)
	local element4 = React.createElement(PreviewPanel, { compactLayout = props.verticalLayout })

	local createElement2 = React.createElement
	local v7 = {
		Active = true,
		Size = UDim2.fromScale(1, 1),
		BackgroundColor3 = v.Color.OverMedia.OverMedia_0.Color3,
		BackgroundTransparency = 0
	}
	local backgroundTransparency

	if FFlagAvatarSwitcherUiFixes then
		backgroundTransparency = v.Color.OverMedia.OverMedia_0.Transparency * GuiService.PreferredTransparency
	else
		backgroundTransparency = v.Color.OverMedia.OverMedia_0.Transparency
	end

	v7.BackgroundTransparency = backgroundTransparency

	local v8 = {
		Corner = React.createElement("UICorner", { CornerRadius = UDim.new(0, v.Radius.Medium) }),
		Layout = 0,
		RespawnDialogContainer = 0
	}
	local layout

	if v3 then
		layout = React.createElement(EmptyState, { headerSlot = element2 })
	elseif v4 then
		layout = React.createElement(SingleItemLayout, {
			headerSlot = element2,
			contentSlot = React.createElement(
				Foundation.View,
				{ tag = "size-full-full padding-x-xlarge col gap-medium" },
				{ OutfitsGrid = element3 }
			)
		}, {})
	elseif props.verticalLayout then
		layout = React.createElement(VerticalLayout, {
			headerSlot = element2,
			topItemSlot = element4,
			bottomItemSlot = React.createElement(
				Foundation.View,
				{ tag = "size-full-full padding-x-xlarge padding-top-xlarge" },
				{ OutfitsGrid = element3 }
			)
		})
	else
		local createElement3 = React.createElement
		local onClose

		if v5 then
			onClose = props.toggleWindow
		end

		layout = createElement3(HorizontalLayout, {
			headerSlot = element2,
			onClose = onClose,
			leftItemSlot = React.createElement(Foundation.View, {
				tag = "size-full-full padding-x-xlarge"
			}, {
				OutfitsGrid = element3
			}),
			rightItemSlot = element4
		})
	end

	v8.Layout = layout

	v8.RespawnDialogContainer = React.createElement(RespawnDialogContainer, {
		toggleWindow = props.toggleWindow,
		getRespawnBehaviour = props.getRespawnBehaviour,
		respawnBehaviorChangedEvent = props.respawnBehaviorChangedEvent
	})
	return (createElement2("Frame", v7, v8))
end

return AvatarSwitcherContainer
