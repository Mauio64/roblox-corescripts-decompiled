local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Chat/chatTypes")
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")
local FFlagBuildExperienceMonetizationNativeUI = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceMonetizationNativeUI")
local FFlagBuildExperienceDevProductRecovery = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceDevProductRecovery")

local v5 = if FFlagBuildExperienceMonetizationNativeUI then require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/FoundationCloudAssets") else nil

local localizationRoactContext = Localization.LocalizationRoactContext
local useLocalization = Localization.Hooks.useLocalization

local AgentCard = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/AgentCard/AgentCard")
local devProductSummary = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/AgentCard/devProductSummary")
local summaryKeys = devProductSummary.summaryKeys
local createCardTitle = devProductSummary.createCardTitle
local summaryText = devProductSummary.summaryText
local AgentCardActions = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/AgentCard/AgentCardActions")
local ChatCardPriority = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatCardEmphasis/ChatCardPriority")
local useChatCardEmphasis = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/Chat/ChatCardEmphasis/useChatCardEmphasis")
local FFlagBuildExperienceChatCardEmphasis = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceChatCardEmphasis")

local FFlagBuildExperienceMonetizationFailureCauses = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceMonetizationFailureCauses")

local FFlagBuildExperienceMonetizationCardFixes = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceMonetizationCardFixes")
local button = Foundation.Button
local image = Foundation.Image
local sheet = Foundation.Sheet
local text = Foundation.Text
local view = Foundation.View

local buttonVariant = Foundation.Enums.ButtonVariant
local fillBehavior = Foundation.Enums.FillBehavior
local inputSize = Foundation.Enums.InputSize
local assetId

if FFlagBuildExperienceMonetizationNativeUI then
	v5.preloadAsset("pictograms/robux")
	assetId = v5.Assets["pictograms/robux"].assetId
else
	assetId = nil
end

local function AgentDevProductCard(props)
	local v6 = React.useContext(localizationRoactContext)
	local v8 = {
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

	local v9 = if FFlagBuildExperienceMonetizationNativeUI then LocalizationStrings.MONETIZATION_CANCEL else LocalizationStrings.AGENT_DEV_PRODUCT_REJECT
	v8.reject = v9

	v8.defaultName = LocalizationStrings.AGENT_DEV_PRODUCT_DEFAULT_NAME
	v8.unavailablePrice = LocalizationStrings.AGENT_DEV_PRODUCT_PRICE_UNAVAILABLE

	local v10 = if FFlagBuildExperienceMonetizationNativeUI then LocalizationStrings.GAME_CONFIGURATION_PREVIEW else nil
	v8.preview = v10

	local v11 = if FFlagBuildExperienceMonetizationNativeUI then LocalizationStrings.MONETIZATION_EMPTY_CREATE_PRODUCT else nil
	v8.create = v11

	local v12 = if FFlagBuildExperienceDevProductRecovery then LocalizationStrings.BUILD_ELIGIBILITY_ERROR_TITLE else nil
	v8.error = v12

	local v13 = if FFlagBuildExperienceDevProductRecovery then LocalizationStrings.MONETIZATION_RETRY else nil
	v8.retry = v13

	local v14 = if FFlagBuildExperienceMonetizationFailureCauses then LocalizationStrings.MONETIZATION_CAUSE_IMAGE_IN_REVIEW else nil
	v8.imageInReview = v14

	local v15 = if FFlagBuildExperienceMonetizationFailureCauses then LocalizationStrings.MONETIZATION_CAUSE_IMAGE_PREPARING else nil
	v8.imagePreparing = v15

	local v16 = if FFlagBuildExperienceMonetizationFailureCauses then LocalizationStrings.MONETIZATION_CAUSE_IMAGE_TOO_LARGE else nil
	v8.imageTooLarge = v16

	local v17 = if FFlagBuildExperienceMonetizationFailureCauses then LocalizationStrings.MONETIZATION_CAUSE_IMAGE_TIMED_OUT else nil
	v8.imageTimedOut = v17

	local v18 = if FFlagBuildExperienceMonetizationFailureCauses then LocalizationStrings.MONETIZATION_CAUSE_IMAGE_FAILED else nil
	v8.imageFailed = v18

	local v19 = if FFlagBuildExperienceMonetizationFailureCauses then LocalizationStrings.MONETIZATION_MODERATION_ERROR else nil
	v8.moderated = v19

	local v20 = if FFlagBuildExperienceMonetizationFailureCauses then LocalizationStrings.MONETIZATION_CAUSE_NO_UNIVERSE else nil
	v8.noUniverse = v20

	local v21 = if FFlagBuildExperienceMonetizationFailureCauses then LocalizationStrings.MONETIZATION_CAUSE_RATE_LIMITED else nil
	v8.rateLimited = v21
	local v22 = useLocalization(v8)

	local testId = props.testId or "agent-dev-product-card"
	local v23 = FFlagBuildExperienceDevProductRecovery and props.isPending == true
	local v24 = FFlagBuildExperienceDevProductRecovery and props.canRetry == true
	local isReadOnly = props.isReadOnly == true
	local v25 = props.isActionDisabled == true or v23
	local v26 = v25 or isReadOnly
	local ref = if FFlagBuildExperienceDevProductRecovery then React.useRef(false) else nil
	local v27 = FFlagBuildExperienceMonetizationNativeUI and props.action == "create"
	local v28

	if FFlagBuildExperienceChatCardEmphasis then
		local v30 = if not v26 then ChatCardPriority.AgentProposal else nil
		v28 = useChatCardEmphasis(v30)
	end

	local state, v29, v30

	if FFlagBuildExperienceMonetizationNativeUI then
		local setState
		state, setState = React.useState(false)
		v29 = setState
		v30 = React.useCallback(function()
			if ref ~= nil then
				ref.current = false
			end

			v29(true)
		end, { v29 })
	else
		state = false
		v29 = nil
	end

	local v31

	if v27 then
		local createElement = React.createElement
		local root = sheet.Root
		local v32 = {
			isOpen = state,
			onClose = function()
				if not (FFlagBuildExperienceDevProductRecovery or state or v26) then
					props.onApprove()
				end

				v29(false)
			end,
			snapPoints = { 0.5, 1 },
			testId = `{testId}-preview`
		}
		local v33 = {
			Header = React.createElement(sheet.Header, nil, {
				Title = React.createElement(text, {
					Text = props.name or v22.defaultName,
					tag = "size-full-0 auto-y text-title-large text-wrap text-align-x-left content-emphasis"
				})
			}),
			Content = 0,
			Actions = 0
		}

		local createElement2 = React.createElement
		local content = sheet.Content
		local createElement3 = React.createElement

		local v38 = if props.imageAssetId == nil then React.createElement(image, {
			LayoutOrder = 1,
			Image = assetId,
			ScaleType = Enum.ScaleType.Fit,
			tag = "size-3000-3000 content-emphasis",
			testId = `{testId}-preview-image`
		}) else React.createElement(image, {
			LayoutOrder = 1,
			Image = `rbxassetid://{props.imageAssetId}`,
			ScaleType = Enum.ScaleType.Fit,
			tag = "size-3000-3000 radius-medium",
			testId = `{testId}-preview-image`
		})
		v33.Content = createElement2(content, nil, {
			Details = createElement3(view, {
				tag = "col align-x-center gap-large size-full-0 auto-y"
			}, {
				Image = v38,
				Price = React.createElement(text, {
					LayoutOrder = 2,
					Text = summaryText(props, v6, v22.defaultName, v22.unavailablePrice),
					tag = "size-full-0 auto-y text-body-large text-wrap text-align-x-left content-emphasis",
					testId = `{testId}-preview-summary`
				}),
				Description = React.createElement(text, {
					LayoutOrder = 3,
					Text = props.description or "",
					tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-default",
					testId = `{testId}-preview-description`
				})
			})
		})
		local v39

		if not v26 then
			local createElement4 = React.createElement
			local actions = sheet.Actions
			local createElement5 = React.createElement
			local v44 = if v24 then v22.retry else v22.create
			v39 = createElement4(actions, nil, {
				Create = createElement5(button, {
					text = v44,
					size = inputSize.Large,
					variant = buttonVariant.Emphasis,
					fillBehavior = fillBehavior.Fill,
					isDisabled = not state,
					onActivated = function()
						if v26 or not state then
							return
						end

						if ref ~= nil then
							if ref.current then
								return
							end

							ref.current = true
							props.onApprove()
						end

						v29(false)
					end,
					testId = `{testId}-create-button`
				})
			})
		end

		v33.Actions = v39
		v31 = createElement(root, v32, v33)
	end

	local v32 = React.useCallback(function()
		if v26 then
			return
		end

		props.onApprove()
	end, { v26, props.onApprove })

	local v33 = React.useCallback(function()
		if v26 then
			return
		end

		props.onReject()
	end, { v26, props.onReject })

	local createElement = React.createElement
	local v35 = {
		layoutOrder = FFlagBuildExperienceDevProductRecovery and 5 or (v27 or props.imageAssetId == nil) and 3 or 4
	}

	local createElement2 = React.createElement

	local v39 = if v24 then v22.retry elseif v27 then v22.preview else v22.approve
	local v38 = {
		LayoutOrder = 1,
		text = v39,
		size = inputSize.Small,
		variant = 0,
		fillBehavior = 0,
		isDisabled = 0,
		onActivated = 0,
		testId = 0
	}
	local v40 = if v28 == false then buttonVariant.SoftEmphasis else buttonVariant.Emphasis
	v38.variant = v40
	v38.fillBehavior = fillBehavior.Fill
	local v41 = if v27 then v23 or isReadOnly else v26
	v38.isDisabled = v41

	if v27 then
		if v24 then
			v30 = v32
		end
	else
		v30 = v32
	end

	v38.onActivated = v30
	local v42 = if v27 then `{testId}-preview-button` else `{testId}-approve-button`
	v38.testId = v42
	local v36 = { Approve = createElement2(button, v38), Reject = 0 }

	local v43 = if not (v27 and v25) then React.createElement(button, {
		LayoutOrder = 2,
		text = v22.reject,
		size = inputSize.Small,
		variant = buttonVariant.Standard,
		fillBehavior = fillBehavior.Fill,
		isDisabled = v26,
		onActivated = v33,
		testId = `{testId}-reject-button`
	}) else nil
	v36.Reject = v43
	local element = createElement(AgentCardActions, v35, v36)

	local usesCreateCardLayout = devProductSummary.usesCreateCardLayout(props)
	local createElement3 = React.createElement
	local v46

	if usesCreateCardLayout then
		v46 = createCardTitle(props, v6, v22.defaultName, v22.unavailablePrice)
	else
		v46 = if v27 then props.name or v22.defaultName else v22.title
	end

	local v45 = {
		title = v46,
		fitToContent = (v27 or FFlagBuildExperienceMonetizationCardFixes) and true or nil,
		textContent = 0,
		layoutOrder = 0,
		testId = 0,
		footer = 0
	}

	local v47 = if usesCreateCardLayout then props.description or "" else summaryText(
		props,
		v6,
		v22.defaultName,
		v22.unavailablePrice
	)
	v45.textContent = v47

	v45.layoutOrder = props.layoutOrder
	v45.testId = testId
	v45.footer = if FFlagBuildExperienceDevProductRecovery then element else nil

	local v50 = if not v27 and props.imageAssetId ~= nil then React.createElement(image, {
		LayoutOrder = 3,
		Image = `rbxassetid://{props.imageAssetId}`,
		ScaleType = Enum.ScaleType.Fit,
		tag = "size-3000-3000 radius-medium",
		testId = `{testId}-image-preview`
	}) else nil
	local v51

	if FFlagBuildExperienceDevProductRecovery and props.hasError and not v23 then
		local createElement4 = React.createElement

		local v54 = if props.errorCause ~= nil then v22[props.errorCause] else nil
		v51 = createElement4(text, {
			LayoutOrder = 4,
			Text = v54 or v22.error,
			tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-alert",
			testId = `{testId}-error`
		})
	end

	if FFlagBuildExperienceDevProductRecovery then
		element = nil
	end

	return createElement3(AgentCard, v45, {
		Preview = v31,
		ImagePreview = v50,
		Error = v51,
		Actions = element
	})
end

return AgentDevProductCard
