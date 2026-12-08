local GuiService = game:GetService("GuiService")

local Display = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/Display")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/Foundation")
local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/Localization")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/React")
local ReactFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/ReactFocusNavigation")
local Responsive = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/Responsive")
local RoactServiceTags = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/RoactServiceTags")
local RoactUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/RoactUtils")
local RobloxAppHooks = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/RobloxAppHooks")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/SharedFlags")
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/Signals")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/GameTile/SignalsReact")

local button = Foundation.Button
local buttonVariant = Foundation.Enums.ButtonVariant
local inputSize = Foundation.Enums.InputSize
local text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local view = Foundation.View
local useLocalization = Localization.Hooks.useLocalization
local useFocusGuiObject = ReactFocusNavigation.useFocusGuiObject
local roactNetworking = RoactServiceTags.RoactNetworking
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useRoactService = RobloxAppHooks.useRoactService

local getGameTileHiddenStore = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/HiddenGameTile/getGameTileHiddenStore")
local undoGameNotInterested = require("@game/CorePackages/Workspace/Packages/_Index/GameTile/GameTile/undoGameNotInterested")

local fFlagLuaAppNotInterestedTileFeedbackButton = SharedFlags.FFlagLuaAppNotInterestedTileFeedbackButton
local fFlagLuaAppNotInterestedMobileSnackbar = SharedFlags.FFlagLuaAppNotInterestedMobileSnackbar

local function HiddenTileContent(props)
	local v5 = useDispatch()
	local ref = React.useRef(nil)
	local v6 = useTokens()
	local v7 = useFocusGuiObject()
	local v8 = useRoactService(roactNetworking)
	local v9

	if fFlagLuaAppNotInterestedMobileSnackbar then
		local v10 = React.useMemo(function()
			return Signals.createComputed(function(p2)
				local viewportSize = Display.GetDisplayStore(p2).getViewportSize(p2)
				local preferredInputType = Responsive.GetInputModeStore(p2).getPreferredInputType(p2)
				return Responsive.getIsCompactTouch(viewportSize, preferredInputType)
			end)
		end, {})

		v9 = SignalsReact.useSignalState(v10)
	end

	local v10 = useLocalization({
		undoLabel = "Feature.GameDetails.Action.Undo",
		hiddenTileMessage = "Feature.GameDetails.Message.SuggestLessOften",
		giveFeedbackLabel = fFlagLuaAppNotInterestedTileFeedbackButton and "Feature.GameDetails.Action.GiveFeedback" or nil
	})
	local v11, v12

	if fFlagLuaAppNotInterestedTileFeedbackButton then
		local v13 = React.useMemo(function()
			local getFeedbackOpeners = getGameTileHiddenStore(props.collectionId or "").getFeedbackOpeners
			return Signals.createComputed(function(p2): boolean
				return getFeedbackOpeners(p2)[props.universeId] ~= nil
			end)
		end, { props.collectionId, props.universeId })
		v11 = SignalsReact.useSignalState(v13)

		v12 = React.useCallback(function()
			local v14 = getGameTileHiddenStore(props.collectionId or "").getFeedbackOpeners(false)[props.universeId]

			if v14 then
				v14()
			end
		end, { props.collectionId, props.universeId })
	end

	local v13 = React.useCallback(function()
		local function onOptimisticUnhide()
			if GuiService.SelectedCoreObject == ref.current then
				task.delay(0, function()
					if props.parentRef then
						v7(props.parentRef.current)
					end
				end)
			end
		end

		undoGameNotInterested({
			appPage = props.appPage,
			collectionId = props.collectionId,
			dispatch = v5,
			isSponsored = props.isSponsored,
			networking = v8,
			onOptimisticUnhide = onOptimisticUnhide,
			setGameHidden = props.setGameHidden,
			universeId = props.universeId
		})
	end, {
		v8,
		v7,
		props.setGameHidden,
		props.universeId,
		props.collectionId,
		props.appPage,
		props.parentRef,
		v5,
		props.isSponsored
	})

	local createElement = React.createElement

	local v17 = if not (fFlagLuaAppNotInterestedMobileSnackbar and v9) then React.createElement(text, {
		AutomaticSize = Enum.AutomaticSize.Y,
		fontStyle = v6.Typography.BodySmall,
		LayoutOrder = 1,
		Size = UDim2.fromScale(1, 0),
		Text = v10.hiddenTileMessage,
		textStyle = v6.Color.Content.Default,
		TextWrapped = true
	}) else nil
	local v16 = {
		Message = v17,
		UndoButton = React.createElement(button, {
			LayoutOrder = 2,
			onActivated = v13,
			size = inputSize.XSmall,
			text = v10.undoLabel,
			variant = buttonVariant.Standard,
			ref = ref,
			testId = `--game-tile-hidden-undo-{props.universeId}`
		}),
		GiveFeedbackButton = 0
	}

	local v18 = if fFlagLuaAppNotInterestedTileFeedbackButton and v11 then React.createElement(button, {
		LayoutOrder = 3,
		onActivated = v12,
		size = inputSize.XSmall,
		text = v10.giveFeedbackLabel,
		variant = buttonVariant.Standard,
		testId = `--game-tile-hidden-give-feedback-{props.universeId}`
	}) else nil
	v16.GiveFeedbackButton = v18
	return createElement(
		view,
		{
			tag = "size-full gap-small col align-x-center align-y-center bg-surface-100 radius-medium padding-medium"
		},
		v16
	)
end

return React.memo(HiddenTileContent)
