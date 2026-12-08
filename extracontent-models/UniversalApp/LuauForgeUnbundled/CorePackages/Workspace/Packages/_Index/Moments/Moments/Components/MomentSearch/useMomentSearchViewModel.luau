local LocalizationService = game:GetService("LocalizationService")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Foundation")
local Localization = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/Localization")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/React")
local MomentsCommon = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/MomentsCommon")
local FocusNavigationUtils = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/FocusNavigationUtils")
local InputHandlers = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/InputHandlers")
local SignalsReact = require("@game/CorePackages/Workspace/Packages/_Workspace/Moments/SignalsReact")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/MomentSearch/MomentSearchProvider")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/MomentSearch/MomentSearchView")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/MomentSearch/MomentSearchTileView")
require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/FeedTypes")
local createSnapshotFeedSource = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Sources/createSnapshotFeedSource")
local toMediaItem = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Components/Feed/Media/toMediaItem")
local FFlagMomentsContextualMenuFocusNavigation = require("@game/CorePackages/Workspace/Packages/_Index/Moments/Moments/Flags/FFlagMomentsContextualMenuFocusNavigation")
local useSignalState = SignalsReact.useSignalState
local getMomentsCapabilities = MomentsCommon.Stores.GetMomentsCapabilities
local formFactor = MomentsCommon.Enums.FormFactor
local useFormFactor = MomentsCommon.Hooks.useFormFactor

local v5 = {
	search = "Feature.Moments.Label.Search",
	empty = "CommonUI.Controls.NoResultsFound",
	error = "Feature.Moments.Label.Error",
	retry = "Feature.Moments.Action.TryAgain",
	more = "Feature.Moments.Action.LoadMore",
	cancel = "Feature.Moments.Action.Cancel",
	recommended = "Feature.Moments.Label.FeedRecommended"
}

local function initialState()
	return { query = "", ids = {}, cursor = nil, status = "idle" }
end

local function useMomentSearchViewModel(data)
	local v6 = Foundation.Hooks.useTokens()
	local v7 = Localization.Hooks.useLocalization(v5)
	local v8 = React.useContext(Localization.LocalizationRoactContext)
	local v9 = v7.recommended

	if v8 ~= nil then
		local success, result = pcall(function()
			return v8:Format("Feature.Moments.Label.RecommendedMoments")
		end)

		if
			success
			and typeof(result) == "string"
			and result ~= ""
			and result ~= "Feature.Moments.Label.RecommendedMoments"
		then
			v9 = result
		end
	end

	local v10 = MomentsCommon.Hooks.useDeviceInsets()
	local v11 = MomentsCommon.Hooks.useStatusBarHeight()
	local v12 = useFormFactor()
	local momentsCapabilities = getMomentsCapabilities(false)
	local v13 = useSignalState(momentsCapabilities.getIsInfiniteScrollEnabled)
	local v14 = useSignalState(momentsCapabilities.getMaxMomentsBeforeEndState)
	local v15 = useSignalState(momentsCapabilities.getIsEngagementMetricsEnabled)
	local state, setState = React.useState(initialState)

	local state2, setState2 = React.useState(false)
	local v16 = v12 == formFactor.Wide and state.status == "idle" and not state2 and "popover" or "compact"

	local ref = React.useRef(state)
	local ref2 = React.useRef(0)
	local ref3 = React.useRef(true)
	local state3, setState3 = React.useState("")
	local ref4 = React.useRef("")
	local state4, setState4 = React.useState(0)
	local state5, setState5 = React.useState(nil)

	local state6, setState6 = React.useState({})
	local ref5 = React.useRef(nil)
	local ref6 = React.useRef(nil)

	local function update(current)
		ref.current = current
		setState(current)
	end

	React.useEffect(function()
		ref3.current = true

		if data.autoFocus ~= false and ref5.current then
			ref5.current.focus()
		end

		return function()
			ref3.current = false
			ref2.current += 1

			if ref5.current then
				ref5.current.releaseFocus()
			end
		end
	end, { data.autoFocus })

	React.useEffect(function()
		local v17 = false
		task.spawn(function()
			local success, result = pcall(data.provider.fetchRecommendationsAsync)

			if v17 or not ref3.current then
				return
			end

			if not success or typeof(result) ~= "table" or typeof(result.momentIds) ~= "table" then
				return
			end

			setState6(result.momentIds)
		end)
		return function()
			v17 = true
		end
	end, { data.provider })

	local function request(p2, p3)
		if ref.current.status == "loading" then
			return
		end

		local current = ref.current
		local current2 = ref2.current
		local v17 = { query = p2, ids = current.ids, cursor = p3, status = "loading" }
		ref.current = v17
		setState(v17)

		task.spawn(function()
			local success, result = pcall(data.provider.searchAsync, p2, p3)

			if not ref3.current or ref2.current ~= current2 then
				return
			end

			if success and typeof(result) == "table" and typeof(result.momentIds) == "table" then
				local momentIds = result.reset and {} or table.clone(current.ids)
				local set = {}

				for k, v18 in momentIds do
					set[v18] = true
				end

				for k, momentId in result.momentIds do
					if set[momentId] then
						continue
					end

					set[momentId] = true
					table.insert(momentIds, momentId)
				end

				local v18 = {
					query = p2,
					ids = momentIds,
					cursor = result.nextCursor,
					status = "ready"
				}
				ref.current = v18
				setState(v18)
			else
				local v18 = {
					query = p2,
					ids = current.ids,
					cursor = p3,
					status = "error"
				}
				ref.current = v18
				setState(v18)
			end
		end)
	end

	local function submit(current)
		ref2.current += 1
		ref4.current = current
		setState3(current)
		local v18 = { query = "", ids = {}, cursor = nil, status = "idle" }

		ref.current = v18
		setState(v18)

		if ref5.current then
			ref5.current.releaseFocus()
		end

		if ref6.current then
			ref6.current.CanvasPosition = Vector2.zero
		end

		local v19 = current:match("^%s*(.-)%s*$") or ""

		if v19 ~= "" then
			setState2(true)
			request(v19, nil)
		end
	end

	local function isNearBottom(data2): boolean
		return data2.CanvasPosition.Y + data2.AbsoluteWindowSize.Y >= data2.AbsoluteCanvasSize.Y - 200
	end

	local function onLayoutOrScrollChanged(data2)
		if
			v13
			and data2.CanvasPosition.Y + data2.AbsoluteWindowSize.Y >= data2.AbsoluteCanvasSize.Y - 200
		then
			local current = ref.current

			if current.status == "ready" and current.cursor ~= nil then
				request(current.query, current.cursor)
			end
		end
	end

	local function makeTiles(items, p2)
		local tiles = {}

		for k, item in items do
			local moment = data.provider.getMoment(item)

			if moment == nil then
				continue
			end

			local v17 = toMediaItem({ kind = "moment", moment = moment })

			if v17 == nil then
				continue
			end

			local v18 = if p2 then data.provider.getReactionCount(item) else nil
			local v19 = {
				id = item,
				mediaItem = v17,
				title = moment.metadata.experienceName or "",
				universeId = moment.metadata.universeId,
				reactionText = 0,
				onActivated = 0
			}

			local v20 = if v18 ~= nil then Localization.abbreviateCount(v18, LocalizationService.RobloxLocaleId) else nil
			v19.reactionText = v20

			function v19.onActivated()
				if ref5.current then
					ref5.current.releaseFocus()
				end

				if data.provider.getMoment(item) == nil then
					return
				end

				setState5({ ids = table.clone(items), id = item })
			end

			table.insert(tiles, v19)
		end

		return tiles
	end

	local v17 = React.useMemo(function()
		if state5 == nil then
			return nil
		end

		local v18 = {}
		local v19 = nil

		for k, id in state5.ids do
			local moment = data.provider.getMoment(id)

			if not moment then
				continue
			end

			table.insert(v18, { kind = "moment", moment = moment })

			if id == state5.id then
				v19 = #v18
			end
		end

		if v19 == nil then
			return nil
		end

		if not v13 then
			local v20 = math.max(1, v14)
			local v21 = math.clamp(v19 - math.floor((v20 - 1) / 2), 1, (math.max(1, #v18 - v20 + 1)))
			local v22 = {}

			for i = v21, math.min(#v18, v21 + v20 - 1) do
				table.insert(v22, v18[i])
			end

			v19 -= v21 - 1
			v18 = v22
		end

		return {
			source = createSnapshotFeedSource(v18, {
				recommendationSource = MomentsCommon.Analytics.RecommendationSource.Search,
				id = "search"
			}),
			index = v19
		}
	end, { state5, data.provider, v13, v14 })

	React.useEffect(function()
		if state5 ~= nil and v17 == nil then
			setState5(nil)
		end
	end, { state5, v17, setState5 })

	local function clearToLanding()
		ref2.current += 1
		ref4.current = ""
		setState3("")
		setState5(nil)
		setState2(false)
		local v19 = { query = "", ids = {}, cursor = nil, status = "idle" }

		ref.current = v19
		setState(v19)

		if ref5.current then
			ref5.current.releaseFocus()
		end

		if ref6.current then
			ref6.current.CanvasPosition = Vector2.zero
		end
	end

	local function onNavigateBack()
		if state5 ~= nil then
			setState5(nil)
			return
		end

		local v18 = ref.current.status == "idle" and ref4.current:match("^%s*$") ~= nil

		if v18 then
			data.onBack()
		else
			clearToLanding()
		end
	end

	local v18 = math.clamp(math.floor(state4 / 140), 3, 6)
	local v19 = math.max(0, (state4 - (v18 - 1) * 2) / v18)
	local v20

	if FFlagMomentsContextualMenuFocusNavigation then
		local useRegistryEntry = FocusNavigationUtils.FocusNavigableSurfaceRegistry.useRegistryEntry

		local v21 = useRegistryEntry(FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.ContextualMenu)

		local v22 = useRegistryEntry(FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PopUp)

		local v23 = useRegistryEntry(FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PeekView)
		v20 = v21 == nil and v22 == nil and v23 == nil
	end

	local v21 = {
		text = state3,
		onChanged = function(current)
			if current == ref4.current then
				return
			end

			ref2.current += 1
			ref4.current = current
			setState3(current)
			local v18 = { query = "", ids = {}, cursor = nil, status = "idle" }

			ref.current = v18
			setState(v18)
		end,
		onSubmit = function()
			submit(ref4.current)
		end,
		onBack = onNavigateBack,
		inputRef = ref5,
		scrollRef = ref6,
		status = state.status,
		showLanding = state.status == "idle" and state3:match("^%s*$") ~= nil,
		recommendations = makeTiles(state6, false),
		results = makeTiles(state.ids, v15),
		hasMore = state.cursor ~= nil,
		onMore = function()
			local current = ref.current

			if current.status == "ready" and current.cursor ~= nil then
				request(current.query, current.cursor)
			end
		end,
		onRetry = function()
			local current = ref.current

			if current.status == "error" then
				request(current.query, current.cursor)
			end
		end,
		cellSize = UDim2.fromOffset(v19, v19 * 1.5),
		columns = v18,
		onSizeChanged = function(p2)
			setState4(p2.AbsoluteSize.X)
		end,
		onScrolled = onLayoutOrScrollChanged,
		onLayoutChanged = onLayoutOrScrollChanged,
		padding = data.padding or v16 == "popover" and {} or {
			top = UDim.new(0, v11),
			left = UDim.new(0, v10.left),
			right = UDim.new(0, v10.right)
		},
		gap = UDim.new(0, v6.Gap.Small),
		labels = {
			search = v7.search,
			recommended = v9,
			empty = v7.empty,
			error = v7.error,
			retry = v7.retry,
			more = v7.more,
			cancel = v7.cancel
		},
		presentation = v16,
		onCancel = data.onBack,
		selectedSource = 0,
		selectedIndex = 0,
		backEventHandlers = 0,
		onOpenRecommendations = 0,
		onCloseViewer = 0,
		playbackActive = 0,
		bottomInset = 0,
		isFocusable = 0
	}
	local v23 = if v17 then v17.source else nil
	v21.selectedSource = v23
	v21.selectedIndex = not v17 and 1 or v17.index
	v21.backEventHandlers = {
		[FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack] = {
			handler = InputHandlers.onRelease(function(object)
				if state5 == nil then
					local v25 = ref.current.status == "idle" and ref4.current:match("^%s*$") ~= nil

					if v25 then
						data.onBack()
					else
						clearToLanding()
					end
				else
					setState5(nil)
				end

				object:cancel()
			end)
		}
	}

	function v21.onOpenRecommendations()
		local v25 = nil

		for k, v27 in state6 do
			if data.provider.getMoment(v27) ~= nil then
				v25 = v27
				break
			end
		end

		if v25 ~= nil then
			setState5({ ids = table.clone(state6), id = v25 })
		end
	end
	function v21.onCloseViewer()
		setState5(nil)
	end
	v21.playbackActive = data.playbackActive ~= false
	v21.bottomInset = data.bottomInset or 0
	v21.isFocusable = v20
	return v21
end

return useMomentSearchViewModel
