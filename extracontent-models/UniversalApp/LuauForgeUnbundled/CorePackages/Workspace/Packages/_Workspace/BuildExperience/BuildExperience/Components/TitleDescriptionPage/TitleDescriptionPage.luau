local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Foundation")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/React")
local useLocalization = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/Localization").Hooks.useLocalization
local LocalizationStrings = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/LocalizationStrings")
local GameConfigurationActions = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/utils/GameConfigurationActions")
local ConfigurationActionTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Telemetry/ConfigurationActionTelemetry")
local FFlagBuildExperienceActionOutcomeTelemetry = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceActionOutcomeTelemetry")

local FFlagBuildExperienceTitleDescriptionSaveFooter = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Flags/FFlagBuildExperienceTitleDescriptionSaveFooter")
local OverflowMenuPageShell = require("@game/CorePackages/Workspace/Packages/_Workspace/BuildExperience/BuildExperience/Components/BuildPillMenu/OverflowMenuPageShell")

local button = Foundation.Button
local iconButton = Foundation.IconButton
local text = Foundation.Text
local textArea = Foundation.TextArea
local textInput = Foundation.TextInput
local view = Foundation.View

local buttonVariant = Foundation.Enums.ButtonVariant
local iconName = Foundation.Enums.IconName
local inputSize = Foundation.Enums.InputSize

local action = ConfigurationActionTelemetry.Action
local failureReason = ConfigurationActionTelemetry.FailureReason

local function isSameText(p2, p3, p4): boolean
	return p2 ~= nil and p2.title == p3 and p2.description == p4
end

local function getSaveParameters(p2, p3, p4)
	return {
		changedFields = ConfigurationActionTelemetry.getChangedFields(p3 ~= p2.title, p4 ~= p2.description)
	}
end

local function logSaveSuccess(ref, universeId, value, value2)
	local current = ref.current

	if current.loggedSuccess then
		local logged = current.logged
		local v5 = not (logged == nil or logged.title ~= value) and logged.description == value2

		if v5 then
			return
		end
	end

	local sendSuccess = ConfigurationActionTelemetry.sendSuccess
	local experienceDetailsSave = action.ExperienceDetailsSave

	local saved = current.saved
	sendSuccess(experienceDetailsSave, { universeId = universeId }, nil, {
		changedFields = ConfigurationActionTelemetry.getChangedFields(value ~= saved.title, value2 ~= saved.description)
	})

	local v5 = { title = value, description = value2 }
	ref.current = { saved = v5, logged = v5, loggedSuccess = true }
end

local function logSaveFailure(ref, universeId, value, value2, p2)
	local current = ref.current
	local logged = current.logged
	local v5 = not (logged == nil or logged.title ~= value) and logged.description == value2

	if v5 then
		return
	end

	local sendFailure = ConfigurationActionTelemetry.sendFailure
	local experienceDetailsSave = action.ExperienceDetailsSave

	local v6 = { reason = failureReason.RequestFailed, error = p2 }

	local saved = current.saved
	sendFailure(experienceDetailsSave, { universeId = universeId }, v6, nil, {
		changedFields = ConfigurationActionTelemetry.getChangedFields(value ~= saved.title, value2 ~= saved.description)
	})

	ref.current = {
		saved = current.saved,
		logged = { title = value, description = value2 },
		loggedSuccess = false
	}
end

local function TitleDescriptionPage(props)
	local testId = props.testId or "title-description-page"
	local titleText = props.titleText or ""
	local descriptionText = props.descriptionText or ""
	local v5, v6 = React.useBinding(titleText)
	local v7, v8 = React.useBinding(descriptionText)
	local v9 = useLocalization({
		descriptionLabel = LocalizationStrings.TITLE_DESCRIPTION_DESCRIPTION_LABEL,
		title = LocalizationStrings.TITLE_DESCRIPTION_TITLE,
		titleLabel = LocalizationStrings.TITLE_DESCRIPTION_TITLE_LABEL
	})

	local descriptionLabel = v9.descriptionLabel
	local title = v9.title
	local titleLabel = v9.titleLabel
	local ref

	if FFlagBuildExperienceActionOutcomeTelemetry then
		ref = React.useRef({
			saved = { title = titleText, description = descriptionText },
			logged = nil,
			loggedSuccess = false
		})
	else
		ref = nil
	end

	local v10 = React.useCallback(function()
		local universeId = props.universeId

		if universeId == nil then
			return
		end

		local value = v5:getValue()
		local value2 = v7:getValue()

		if value == titleText and value2 == descriptionText then
			return
		end

		local v11 = GameConfigurationActions.updateTitleDescription(universeId, value, value2)

		if FFlagBuildExperienceActionOutcomeTelemetry then
			v11 = v11:andThen(function()
				logSaveSuccess(ref, universeId, value, value2)
			end)
		end

		v11:catch(function(p2)
			warn(`[BuildExperience] Failed to save title and description: {tostring(p2)}`)

			if FFlagBuildExperienceActionOutcomeTelemetry then
				logSaveFailure(ref, universeId, value, value2, p2)
			end
		end)
	end, { v7, descriptionText, titleText, props.universeId, v5 })

	React.useEffect(function()
		return v10
	end, { v10 })

	local v11 = React.useCallback(function()
		v10()
		props.onBack()
	end, { props.onBack, v10 })

	return React.createElement(view, {
		LayoutOrder = props.layoutOrder,
		tag = {
			["composition-layout-detail"] = true,
			["col align-x-center size-full bg-surface-0"] = true
		},
		testId = testId
	}, {
		Header = React.createElement(
			view,
			{
				LayoutOrder = 1,
				tag = "composition-content-header row align-y-center gap-small size-full-0 auto-y padding-y-medium",
				testId = `{testId}-header`
			},
			{
				Back = React.createElement(iconButton, {
					LayoutOrder = 1,
					icon = iconName.ArrowLargeLeft,
					isCircular = true,
					onActivated = v11,
					size = inputSize.Medium,
					variant = buttonVariant.Utility,
					testId = `{testId}-back`
				}),
				Title = React.createElement(text, {
					LayoutOrder = 2,
					Text = title,
					tag = "fill auto-y text-heading-medium text-align-x-left text-truncate-end content-emphasis"
				})
			}
		),
		Content = React.createElement(
			view,
			{
				LayoutOrder = 2,
				tag = "composition-content-body col gap-xlarge size-full-0 auto-y padding-y-large",
				testId = `{testId}-content-body`
			},
			{
				TitleInput = React.createElement(textInput, {
					LayoutOrder = 1,
					label = titleLabel,
					placeholder = props.titlePlaceholder,
					text = v5,
					width = UDim.new(1, 0),
					onChanged = v6,
					onFocusLost = v10,
					testId = `{testId}-title-input`
				}),
				DescriptionInput = React.createElement(textArea, {
					LayoutOrder = 2,
					label = descriptionLabel,
					placeholder = props.descriptionPlaceholder,
					text = v7,
					width = UDim.new(1, 0),
					numLines = 4,
					onChanged = v8,
					onFocusLost = v10,
					testId = `{testId}-description-input`
				})
			}
		)
	})
end

local function TitleDescriptionSavePage(props)
	local testId = props.testId or "title-description-page"
	local titleText = props.titleText or ""
	local descriptionText = props.descriptionText or ""
	local v5, v6 = React.useBinding(titleText)
	local v7, v8 = React.useBinding(descriptionText)
	local v9 = useLocalization({
		descriptionLabel = LocalizationStrings.TITLE_DESCRIPTION_DESCRIPTION_LABEL,
		save = LocalizationStrings.TITLE_DESCRIPTION_SAVE,
		saveError = LocalizationStrings.TITLE_DESCRIPTION_SAVE_ERROR,
		title = LocalizationStrings.TITLE_DESCRIPTION_TITLE,
		titleLabel = LocalizationStrings.TITLE_DESCRIPTION_TITLE_LABEL
	})
	local ref

	if FFlagBuildExperienceActionOutcomeTelemetry then
		ref = React.useRef({
			saved = { title = titleText, description = descriptionText },
			logged = nil,
			loggedSuccess = false
		})
	else
		ref = nil
	end

	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(false)

	local v10 = React.useCallback(function()
		props.onBack()
	end, { props.onBack })

	local v11 = React.useCallback(function()
		local universeId = props.universeId
		local value = v5:getValue()
		local value2 = v7:getValue()

		if universeId == nil or value == titleText and value2 == descriptionText then
			v10()
			return
		end

		setState(true)
		setState2(false)

		local v12 = GameConfigurationActions.updateTitleDescription(universeId, value, value2)

		if FFlagBuildExperienceActionOutcomeTelemetry then
			v12 = v12:andThen(function()
				logSaveSuccess(ref, universeId, value, value2)
			end)
		end

		v12:andThen(function()
			setState(false)
			v10()
		end):catch(function(p2)
			warn(`[BuildExperience] Failed to save title and description: {tostring(p2)}`)

			if FFlagBuildExperienceActionOutcomeTelemetry then
				logSaveFailure(ref, universeId, value, value2, p2)
			end

			setState(false)
			setState2(true)
		end)
	end, { v10, v5, v7, titleText, descriptionText, props.universeId })

	local createElement = React.createElement
	local v13 = {
		layoutOrder = props.layoutOrder,
		title = v9.title,
		onClose = v10,
		isCloseDisabled = state,
		testId = testId,
		content = 0
	}

	local createElement2 = React.createElement

	local v16 = {
		TitleInput = React.createElement(textInput, {
			LayoutOrder = 1,
			isDisabled = state,
			label = v9.titleLabel,
			placeholder = props.titlePlaceholder,
			text = v5,
			width = UDim.new(1, 0),
			onChanged = function(p2)
				v6(p2)
				setState2(false)
			end,
			testId = `{testId}-title-input`
		}),
		DescriptionInput = React.createElement(textArea, {
			LayoutOrder = 2,
			isDisabled = state,
			label = v9.descriptionLabel,
			placeholder = props.descriptionPlaceholder,
			text = v7,
			width = UDim.new(1, 0),
			numLines = 6,
			onChanged = function(p2)
				v8(p2)
				setState2(false)
			end,
			testId = `{testId}-description-input`
		}),
		SaveRow = 0
	}

	local createElement3 = React.createElement

	local v20 = if state2 then React.createElement(text, {
		LayoutOrder = 1,
		Text = v9.saveError,
		tag = "fill auto-y text-body-small text-wrap text-align-x-left content-alert",
		testId = `{testId}-save-error`
	}) else nil
	v16.SaveRow = createElement3(
		view,
		{
			LayoutOrder = 3,
			tag = "row align-x-right align-y-center gap-medium size-full-0 auto-y"
		},
		{
			Error = v20,
			Save = React.createElement(button, {
				LayoutOrder = 2,
				isLoading = state,
				onActivated = v11,
				size = inputSize.Large,
				testId = `{testId}-save`,
				text = v9.save,
				variant = buttonVariant.Emphasis,
				width = UDim.new(0.5, 0)
			})
		}
	)
	v13.content = createElement2(view, {
		tag = "col gap-xlarge size-full-0 auto-y padding-y-large"
	}, v16)
	return createElement(OverflowMenuPageShell, v13)
end

if FFlagBuildExperienceTitleDescriptionSaveFooter then
	return TitleDescriptionSavePage
end

return TitleDescriptionPage
