local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local React = require(parent.React)
require(BuildExperience.Chat.chatTypes)
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local FFlagBuildExperienceMonetizationNativeUI = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationNativeUI)
local FFlagBuildExperienceDevProductRecovery = require(BuildExperience.Flags.FFlagBuildExperienceDevProductRecovery)
local FoundationCloudAssets

if FFlagBuildExperienceMonetizationNativeUI then
	FoundationCloudAssets = require(parent.FoundationCloudAssets)
end

local LocalizationRoactContext = Localization.LocalizationRoactContext
local useLocalization = Localization.Hooks.useLocalization

local AgentCard = require(script.Parent.AgentCard)
local devProductSummary = require(script.Parent.devProductSummary)
local summaryKeys = devProductSummary.summaryKeys
local createCardTitle = devProductSummary.createCardTitle
local summaryText = devProductSummary.summaryText
local AgentCardActions = require(script.Parent.AgentCardActions)
local ChatCardPriority = require(BuildExperience.Components.Chat.ChatCardEmphasis.ChatCardPriority)
local useChatCardEmphasis = require(BuildExperience.Components.Chat.ChatCardEmphasis.useChatCardEmphasis)
local FFlagBuildExperienceChatCardEmphasis = require(BuildExperience.Flags.FFlagBuildExperienceChatCardEmphasis)

local FFlagBuildExperienceMonetizationFailureCauses = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationFailureCauses)

local FFlagBuildExperienceMonetizationCardFixes = require(BuildExperience.Flags.FFlagBuildExperienceMonetizationCardFixes)
local Button = Foundation.Button
local Image = Foundation.Image
local Sheet = Foundation.Sheet
local Text = Foundation.Text
local View = Foundation.View

local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize
local assetId

if FFlagBuildExperienceMonetizationNativeUI then
	FoundationCloudAssets.preloadAsset("pictograms/robux")
	assetId = FoundationCloudAssets.Assets["pictograms/robux"].assetId
else
	assetId = nil
end

local function AgentDevProductCard(props)
	local v = React.useContext(LocalizationRoactContext)
	local v2 = {
		title = summaryKeys(props).title,
		approve = LocalizationStrings.AGENT_DEV_PRODUCT_APPROVE,
		reject = 0,
		defaultName = 0,
		unavailablePrice = 0,
		preview = 0,
		create = 0,
		error = 0,
		retry = 0,
		imageInReview = 0,
		imagePreparing = 0,
		imageTooLarge = 0,
		imageTimedOut = 0,
		imageFailed = 0,
		moderated = 0,
		noUniverse = 0,
		rateLimited = 0
	}
	local reject

	if FFlagBuildExperienceMonetizationNativeUI then
		reject = LocalizationStrings.MONETIZATION_CANCEL
	else
		reject = LocalizationStrings.AGENT_DEV_PRODUCT_REJECT
	end

	v2.reject = reject

	v2.defaultName = LocalizationStrings.AGENT_DEV_PRODUCT_DEFAULT_NAME
	v2.unavailablePrice = LocalizationStrings.AGENT_DEV_PRODUCT_PRICE_UNAVAILABLE
	local preview

	if FFlagBuildExperienceMonetizationNativeUI then
		preview = LocalizationStrings.GAME_CONFIGURATION_PREVIEW
	end

	v2.preview = preview
	local create

	if FFlagBuildExperienceMonetizationNativeUI then
		create = LocalizationStrings.MONETIZATION_EMPTY_CREATE_PRODUCT
	end

	v2.create = create
	local err

	if FFlagBuildExperienceDevProductRecovery then
		err = LocalizationStrings.BUILD_ELIGIBILITY_ERROR_TITLE
	end

	v2.error = err
	local retry

	if FFlagBuildExperienceDevProductRecovery then
		retry = LocalizationStrings.MONETIZATION_RETRY
	end

	v2.retry = retry
	local imageInReview

	if FFlagBuildExperienceMonetizationFailureCauses then
		imageInReview = LocalizationStrings.MONETIZATION_CAUSE_IMAGE_IN_REVIEW
	end

	v2.imageInReview = imageInReview
	local imagePreparing

	if FFlagBuildExperienceMonetizationFailureCauses then
		imagePreparing = LocalizationStrings.MONETIZATION_CAUSE_IMAGE_PREPARING
	end

	v2.imagePreparing = imagePreparing
	local imageTooLarge

	if FFlagBuildExperienceMonetizationFailureCauses then
		imageTooLarge = LocalizationStrings.MONETIZATION_CAUSE_IMAGE_TOO_LARGE
	end

	v2.imageTooLarge = imageTooLarge
	local imageTimedOut

	if FFlagBuildExperienceMonetizationFailureCauses then
		imageTimedOut = LocalizationStrings.MONETIZATION_CAUSE_IMAGE_TIMED_OUT
	end

	v2.imageTimedOut = imageTimedOut
	local imageFailed

	if FFlagBuildExperienceMonetizationFailureCauses then
		imageFailed = LocalizationStrings.MONETIZATION_CAUSE_IMAGE_FAILED
	end

	v2.imageFailed = imageFailed
	local moderated

	if FFlagBuildExperienceMonetizationFailureCauses then
		moderated = LocalizationStrings.MONETIZATION_MODERATION_ERROR
	end

	v2.moderated = moderated
	local noUniverse

	if FFlagBuildExperienceMonetizationFailureCauses then
		noUniverse = LocalizationStrings.MONETIZATION_CAUSE_NO_UNIVERSE
	end

	v2.noUniverse = noUniverse
	local rateLimited

	if FFlagBuildExperienceMonetizationFailureCauses then
		rateLimited = LocalizationStrings.MONETIZATION_CAUSE_RATE_LIMITED
	end

	v2.rateLimited = rateLimited
	local v3 = useLocalization(v2)

	local testId = props.testId or "agent-dev-product-card"
	local v4 = FFlagBuildExperienceDevProductRecovery and props.isPending == true
	local v5 = FFlagBuildExperienceDevProductRecovery and props.canRetry == true
	local isReadOnly = props.isReadOnly == true
	local v6 = props.isActionDisabled == true or v4
	local isDisabled = v6 or isReadOnly
	local ref

	if FFlagBuildExperienceDevProductRecovery then
		ref = React.useRef(false)
	else
		ref = nil
	end

	local v7 = FFlagBuildExperienceMonetizationNativeUI and props.action == "create"
	local v8

	if FFlagBuildExperienceChatCardEmphasis then
		local v9

		if not isDisabled then
			v9 = ChatCardPriority.AgentProposal
		end

		v8 = useChatCardEmphasis(v9)
	end

	local state, v9, onActivated

	if FFlagBuildExperienceMonetizationNativeUI then
		local setState
		state, setState = React.useState(false)
		v9 = setState
		onActivated = React.useCallback(function()
			if ref ~= nil then
				ref.current = false
			end

			v9(true)
		end, { v9 })
	else
		state = false
		v9 = nil
	end

	local preview2

	if v7 then
		local createElement = React.createElement
		local root = Sheet.Root
		local v10 = {
			isOpen = state,
			onClose = function()
				if not (FFlagBuildExperienceDevProductRecovery or state or isDisabled) then
					props.onApprove()
				end

				v9(false)
			end,
			snapPoints = { 0.5, 1 },
			testId = `{testId}-preview`
		}
		local v11 = {
			Header = React.createElement(Sheet.Header, nil, {
				Title = React.createElement(Text, {
					Text = props.name or v3.defaultName,
					tag = "size-full-0 auto-y text-title-large text-wrap text-align-x-left content-emphasis"
				})
			}),
			Content = 0,
			Actions = 0
		}

		local createElement2 = React.createElement
		local content = Sheet.Content
		local createElement3 = React.createElement
		local image

		if props.imageAssetId == nil then
			image = React.createElement(Image, {
				LayoutOrder = 1,
				Image = assetId,
				ScaleType = Enum.ScaleType.Fit,
				tag = "size-3000-3000 content-emphasis",
				testId = `{testId}-preview-image`
			})
		else
			image = React.createElement(Image, {
				LayoutOrder = 1,
				Image = `rbxassetid://{props.imageAssetId}`,
				ScaleType = Enum.ScaleType.Fit,
				tag = "size-3000-3000 radius-medium",
				testId = `{testId}-preview-image`
			})
		end

		v11.Content = createElement2(content, nil, {
			Details = createElement3(View, {
				tag = "col align-x-center gap-large size-full-0 auto-y"
			}, {
				Image = image,
				Price = React.createElement(Text, {
					LayoutOrder = 2,
					Text = summaryText(props, v, v3.defaultName, v3.unavailablePrice),
					tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-left content-emphasis",
					testId = `{testId}-preview-summary`
				}),
				Description = React.createElement(Text, {
					LayoutOrder = 3,
					Text = props.description or "",
					tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
					testId = `{testId}-preview-description`
				})
			})
		})
		local actions2

		if not isDisabled then
			local createElement4 = React.createElement
			local actions = Sheet.Actions
			local createElement5 = React.createElement
			local text = if v5 then v3.retry else v3.create
			actions2 = createElement4(actions, nil, {
				Create = createElement5(Button, {
					text = text,
					size = InputSize.Large,
					variant = ButtonVariant.Emphasis,
					fillBehavior = FillBehavior.Fill,
					isDisabled = not state,
					onActivated = function()
						if isDisabled or not state then
							return
						end

						if ref ~= nil then
							if ref.current then
								return
							end

							ref.current = true
							props.onApprove()
						end

						v9(false)
					end,
					testId = `{testId}-create-button`
				})
			})
		end

		v11.Actions = actions2
		preview2 = createElement(root, v10, v11)
	end

	local v10 = React.useCallback(function()
		if isDisabled then
			return
		end

		props.onApprove()
	end, { isDisabled, props.onApprove })

	local onActivated2 = React.useCallback(function()
		if isDisabled then
			return
		end

		props.onReject()
	end, { isDisabled, props.onReject })

	local createElement = React.createElement
	local v11 = {
		layoutOrder = FFlagBuildExperienceDevProductRecovery and 5 or (v7 or props.imageAssetId == nil) and 3 or 4
	}

	local createElement2 = React.createElement
	local text

	if v5 then
		text = v3.retry
	else
		text = if v7 then v3.preview else v3.approve
	end

	local v12 = {
		LayoutOrder = 1,
		text = text,
		size = InputSize.Small,
		variant = 0,
		fillBehavior = 0,
		isDisabled = 0,
		onActivated = 0,
		testId = 0
	}
	local variant

	if v8 == false then
		variant = ButtonVariant.SoftEmphasis
	else
		variant = ButtonVariant.Emphasis
	end

	v12.variant = variant
	v12.fillBehavior = FillBehavior.Fill
	local isDisabled2

	if v7 then
		isDisabled2 = v4 or isReadOnly
	else
		isDisabled2 = isDisabled
	end

	v12.isDisabled = isDisabled2

	if v7 then
		if v5 then
			onActivated = v10
		end
	else
		onActivated = v10
	end

	v12.onActivated = onActivated
	local testId2

	if v7 then
		testId2 = `{testId}-preview-button`
	else
		testId2 = `{testId}-approve-button`
	end

	v12.testId = testId2
	local v13 = { Approve = createElement2(Button, v12), Reject = 0 }
	local reject2

	if not (v7 and v6) then
		reject2 = React.createElement(Button, {
			LayoutOrder = 2,
			text = v3.reject,
			size = InputSize.Small,
			variant = ButtonVariant.Standard,
			fillBehavior = FillBehavior.Fill,
			isDisabled = isDisabled,
			onActivated = onActivated2,
			testId = `{testId}-reject-button`
		})
	end

	v13.Reject = reject2
	local element = createElement(AgentCardActions, v11, v13)

	local usesCreateCardLayout = devProductSummary.usesCreateCardLayout(props)
	local createElement3 = React.createElement
	local title

	if usesCreateCardLayout then
		title = createCardTitle(props, v, v3.defaultName, v3.unavailablePrice)
	elseif v7 then
		title = props.name or v3.defaultName
	else
		title = v3.title
	end

	local v14 = {
		title = title,
		fitToContent = (v7 or FFlagBuildExperienceMonetizationCardFixes) and true or nil,
		textContent = 0,
		layoutOrder = 0,
		testId = 0,
		footer = 0
	}
	local textContent

	if usesCreateCardLayout then
		textContent = props.description or ""
	else
		textContent = summaryText(props, v, v3.defaultName, v3.unavailablePrice)
	end

	v14.textContent = textContent

	v14.layoutOrder = props.layoutOrder
	v14.testId = testId
	local footer

	if FFlagBuildExperienceDevProductRecovery then
		footer = element
	end

	v14.footer = footer
	local imagePreview

	if not (v7 or props.imageAssetId == nil) then
		imagePreview = React.createElement(Image, {
			LayoutOrder = 3,
			Image = `rbxassetid://{props.imageAssetId}`,
			ScaleType = Enum.ScaleType.Fit,
			tag = "size-3000-3000 radius-medium",
			testId = `{testId}-image-preview`
		})
	end

	local err2

	if FFlagBuildExperienceDevProductRecovery and props.hasError and not v4 then
		local createElement4 = React.createElement
		local v15

		if props.errorCause ~= nil then
			v15 = v3[props.errorCause]
		end

		err2 = createElement4(Text, {
			LayoutOrder = 4,
			Text = v15 or v3.error,
			tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-alert",
			testId = `{testId}-error`
		})
	end

	if FFlagBuildExperienceDevProductRecovery then
		element = nil
	end

	return createElement3(AgentCard, v14, {
		Preview = preview2,
		ImagePreview = imagePreview,
		Error = err2,
		Actions = element
	})
end

return AgentDevProductCard
