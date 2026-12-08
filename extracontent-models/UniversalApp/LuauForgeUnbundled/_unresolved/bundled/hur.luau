local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local RoactGamepad = require(CorePackages.Packages.RoactGamepad)
local focusable = RoactGamepad.Focusable
local ReactFocusNavigation = require(CorePackages.Packages.ReactFocusNavigation)
local useFocusGuiObject = ReactFocusNavigation.useFocusGuiObject
local InputHandlers = require(CorePackages.Packages.InputHandlers)

local focusNavigationEventNameEnum = require("@luauforge/bundled/eAm").FocusNavigationEventNameEnum
local Foundation = require(CorePackages.Packages.Foundation)
local Responsive = require("@game/CorePackages/Workspace/Packages/Responsive")
local AvatarExperienceNavigation = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation")
local avatarScreen = AvatarExperienceNavigation.Enums.AvatarScreen
local useAvatarRoute = AvatarExperienceNavigation.AvatarRoute.Hooks.useAvatarRoute
local performFetch = require("@game/CorePackages/Workspace/Packages/Http").PerformFetch
local module3 = require("@luauforge/bundled/fRT")

local useSelector = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useSelector
local useDispatch = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useDispatch
local useNavigation = require("@game/CorePackages/Workspace/Packages/Navigation").useNavigation
local useTokens = Foundation.Hooks.useTokens

local module4 = require("@luauforge/bundled/hus")
local module5 = require("@luauforge/bundled/hiG")
local module6 = require("@luauforge/bundled/hut")
local module7 = require("@luauforge/bundled/ejE")
local module8 = require("@luauforge/bundled/ehk")
local logOnOverlayClosed = AvatarExperienceNavigation.Debug.logOnOverlayClosed
local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")

local fFlagAXScrollTelemetryIntegration2 = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAXScrollTelemetryIntegration2

local fFlagAXMigrateEquipSlotsInputBindingsToRoactGamepad = require("@game/CorePackages/Workspace/Packages/SharedFlags").FFlagAXMigrateEquipSlotsInputBindingsToRoactGamepad
local fFlagAXTTIEditorEnableMilestones = AvatarExperienceFlags.FFlagAXTTIEditorEnableMilestones
local fFlagAXEditorEnableThumbnailLatencyStore = AvatarExperienceFlags.FFlagAXEditorEnableThumbnailLatencyStore
local fFlagAXAvatarEditorStoresContext = AvatarExperienceFlags.FFlagAXAvatarEditorStoresContext
local fFlagAXEnableInventorySearch = AvatarExperienceFlags.FFlagAXEnableInventorySearch

local editorInventoryTTIMilestoneManager = require("@luauforge/bundled/hcB").EditorInventoryTTIMilestoneManager
local module10 = require("@luauforge/bundled/fRd")
local module11 = require("@luauforge/bundled/egQ")
local useSlotBasedEditorContext = module10.Context.useSlotBasedEditorContext
local useAvatarEditorStores = module10.Context.useAvatarEditorStores
local avatarEditorCategories = module11.Enums.AvatarEditorCategories

local module12 = require("@luauforge/bundled/hsq")

require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")

local navigateBacksByButtonB = {
	[Enum.KeyCode.ButtonB] = focusNavigationEventNameEnum.NavigateBack
}

local function useSearchResultsFocusNavigationBindings(callback)
	local v5 = ReactFocusNavigation.useEventMap(navigateBacksByButtonB, nil)
	local v6 = React.useMemo(function()
		return {
			[focusNavigationEventNameEnum.NavigateBack] = {
				handler = InputHandlers.onRelease(function()
					callback()
				end)
			}
		}
	end, { callback })
	return ReactFocusNavigation.useEventHandlerMap(v6, v5)
end

local function selectAvatarType(p2)
	return p2.AvatarExperience.AvatarEditor.Character.AvatarType
end

local function makeSelectOwnedEmoteIds(p2)
	return function(p3)
		return p3.AvatarExperience.AvatarEditor.Character.OwnedItemIdsBySubtype[p2] or {}
	end
end

local function makeSelectFetchStatus(list)
	return function(p2)
		if fFlagAXTTIEditorEnableMilestones and #list == 0 then
			return module3.NotStarted
		end

		return performFetch.GetStatus(p2, list)
	end
end

local function EmotesPage(props, p2)
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(false)
	local v5 = Responsive.usePreferredInput()

	local v6 = useDispatch()
	local v7 = useNavigation()
	local v8 = useAvatarRoute()
	local v9 = useSelector(selectAvatarType)
	local v10 = useTokens()
	local searchResultsList = if fFlagAXEnableInventorySearch then props.searchResultsList else nil

	local v11 = nil

	if fFlagAXAvatarEditorStoresContext and fFlagAXEditorEnableThumbnailLatencyStore then
		local thumbnailLatencyStores = useAvatarEditorStores().thumbnailLatencyStores

		if thumbnailLatencyStores then
			v11 = thumbnailLatencyStores[avatarEditorCategories.Emotes]
		end
	elseif fFlagAXEditorEnableThumbnailLatencyStore and not fFlagAXAvatarEditorStoresContext then
		local v12 = useSlotBasedEditorContext()

		if v12 then
			local thumbnailLatencyStores = v12.thumbnailLatencyStores

			if thumbnailLatencyStores then
				v11 = thumbnailLatencyStores[avatarEditorCategories.Emotes]
			end
		end
	end

	if fFlagAXEditorEnableThumbnailLatencyStore then
		module12(v11)
	end

	if fFlagAXTTIEditorEnableMilestones then
		local searchUuid = props.categoryInfo.SearchUuid or ""
		local v12 = React.useMemo(function()
			local v13 = searchUuid
			return function(p3)
				return p3.AvatarExperience.AvatarEditor.Character.OwnedItemIdsBySubtype[v13] or {}
			end
		end, { searchUuid })
		local v13 = React.useMemo(function()
			local v14 = searchUuid
			return function(p3)
				if fFlagAXTTIEditorEnableMilestones and #v14 == 0 then
					return module3.NotStarted
				end

				return performFetch.GetStatus(p3, v14)
			end
		end, { searchUuid })
		local v14 = useSelector(v12)
		local v15 = useSelector(v13)
		local ref3 = React.useRef(false)
		local v16 = if fFlagAXEnableInventorySearch then searchResultsList ~= nil else nil
		React.useEffect(function()
			if fFlagAXEnableInventorySearch and v16 then
				return
			end

			if editorInventoryTTIMilestoneManager then
				editorInventoryTTIMilestoneManager.ensureSessionActive({
					category = avatarEditorCategories.Emotes,
					page = v8.current.name,
					opaquePage = v8.opaque.name
				})
			end

			if fFlagAXEditorEnableThumbnailLatencyStore and v11 then
				v11.startTracking()
			end
		end, {})

		React.useEffect(function()
			if fFlagAXEnableInventorySearch and v16 then
				return
			end

			if
				editorInventoryTTIMilestoneManager
				and not ref3.current
				and v15 == module3.Done
				and v14 ~= nil
				and #v14 > 0
			then
				ref3.current = true

				editorInventoryTTIMilestoneManager.L2.functionallyReady()
				editorInventoryTTIMilestoneManager.endTilesTracking()
			end
		end, { v15, v14, v16 })
	end

	local v12

	if fFlagAXEditorEnableThumbnailLatencyStore then
		local ref3 = React.useRef({})
		v12 = React.useCallback(function(p3)
			if v11 == nil then
				return nil
			end

			local current = ref3.current
			local v13 = current[p3]

			if v13 then
				return v13
			end

			local v14 = v11
			local function fn(p4)
				v14.setThumbnailLoaded(p3)
			end
			current[p3] = fn
			return fn
		end, { v11 })
	end

	local v13 = v5 == Responsive.Input.Directional
	local v14 = v13 and v8.current.name == avatarScreen.ItemDetails

	local v15 = React.useCallback(function(p3)
		setState(p3)
	end, {})

	local v16 = React.useCallback(function(p3)
		setState2(p3)
	end, {})
	local v17

	if fFlagAXEnableInventorySearch and fFlagAXMigrateEquipSlotsInputBindingsToRoactGamepad then
		local v18 = useFocusGuiObject()
		v17 = useSearchResultsFocusNavigationBindings(React.useCallback(function()
			if v18 and ref.current then
				v18(ref.current)
			end
		end, { v18 }))
	end

	local v18 = React.useCallback(function(p3)
		local function onOverlayClosed()
			logOnOverlayClosed("EmotesPage", v13)
		end

		if v9 == module8.AvatarType.R6 then
			v7.navigate(avatarScreen.R15UpgradePrompt, {
				onOverlayClosed = onOverlayClosed,
				bodyTextKey = "Feature.Avatar.Message.R15EmotesPrompt"
			})
		end

		v6(module7(p3))
	end, { v9, v7, v6, v13 })

	local createElement = React.createElement
	local frame = focusable.Frame
	local v19 = {
		AnchorPoint = Vector2.new(0.5, 0),
		Size = UDim2.new(1, 0, 1, 0),
		Position = UDim2.new(0.5, 0, 0, 0),
		BackgroundTransparency = 1,
		defaultChild = ref,
		restorePreviousChildFocus = props.restorePreviousChildFocus,
		ref = p2
	}

	local v20 = {
		ListLayout = React.createElement("UIListLayout", {
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			FillDirection = Enum.FillDirection.Vertical,
			SortOrder = Enum.SortOrder.LayoutOrder
		}),
		EquipSlots = React.createElement(module4, {
			slotsCount = props.categoryInfo.EquipSlotsCount,
			lockNavigationCallback = props.lockNavigationCallback,
			unlockNavigationCallback = props.unlockNavigationCallback,
			onActivated = v18,
			LayoutOrder = 1,
			NextSelectionUp = props.NextSelectionUp,
			itemsListRef = ref2,
			ref = ref,
			onFocusChanged = v15,
			itemsListFocused = state2,
			darkenItemsGrid = v14
		}),
		Tiles = 0
	}

	local createElement2 = React.createElement
	local v22 = {
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 1, -72),
		LayoutOrder = 2
	}

	local v23 = {
		GamepadDarkOverlay = state and React.createElement("Frame", {
			Size = UDim2.new(1, 0, 1, 0),
			BackgroundTransparency = v10.Color.Extended.Black.Black_50.Transparency,
			BackgroundColor3 = v10.Color.Extended.Black.Black_50.Color3
		}),
		SearchResultsList = 0,
		ItemsList = 0
	}

	local v24 = if fFlagAXEnableInventorySearch and searchResultsList then React.createElement(
		"Frame",
		{ BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ref = v17 },
		{
			FocusTarget = React.createElement(
				"Frame",
				{ BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ref = ref2 },
				{ Results = searchResultsList }
			)
		}
	) else nil
	v23.SearchResultsList = v24

	local v25 = not (fFlagAXEnableInventorySearch and searchResultsList)

	if v25 then
		local createElement3 = React.createElement
		local v27 = {
			buttonBInputRef = ref,
			ref = ref2,
			scrollPerformanceIntervalName = 0,
			onFocusChanged = 0,
			darkenItemsGrid = 0,
			tagBasedImpressionsDetectorExtensions = 0,
			NextSelectionUp = 0,
			getOnThumbnailLoadedForItem = 0
		}

		local v28 = if fFlagAXScrollTelemetryIntegration2 then module5.EditorEmotes else nil
		v27.scrollPerformanceIntervalName = v28

		v27.onFocusChanged = v16
		v27.darkenItemsGrid = v14
		v27.tagBasedImpressionsDetectorExtensions = {}
		v27.NextSelectionUp = ref

		if not fFlagAXEditorEnableThumbnailLatencyStore then
			v12 = nil
		end

		v27.getOnThumbnailLoadedForItem = v12
		v25 = createElement3(module6, v27)
	end

	v23.ItemsList = v25
	v20.Tiles = createElement2("Frame", v22, v23)
	return createElement(frame, v19, v20)
end

return React.memo(React.forwardRef(EmotesPage))
