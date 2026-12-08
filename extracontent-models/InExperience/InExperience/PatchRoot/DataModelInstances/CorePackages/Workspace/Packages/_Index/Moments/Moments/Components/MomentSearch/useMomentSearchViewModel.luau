local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent
local LocalizationService = game:GetService("LocalizationService")
local Foundation = require(parent.Foundation)
local Localization = require(parent.Localization)
local React = require(parent.React)
local MomentsCommon = require(parent.MomentsCommon)
local FocusNavigationUtils = require(parent.FocusNavigationUtils)
local InputHandlers = require(parent.InputHandlers)
local SignalsReact = require(parent.SignalsReact)
require(script.Parent.MomentSearchProvider)
require(script.Parent.MomentSearchView)
require(script.Parent.MomentSearchTileView)
require(Moments.Components.Feed.FeedTypes)
local createSnapshotFeedSource = require(Moments.Components.Feed.Sources.createSnapshotFeedSource)
local toMediaItem = require(Moments.Components.Feed.Media.toMediaItem)
local FFlagMomentsContextualMenuFocusNavigation = require(Moments.Flags.FFlagMomentsContextualMenuFocusNavigation)
local useSignalState = SignalsReact.useSignalState
local GetMomentsCapabilities = MomentsCommon.Stores.GetMomentsCapabilities
local FormFactor = MomentsCommon.Enums.FormFactor
local useFormFactor = MomentsCommon.Hooks.useFormFactor

local v = {
	search = "Feature.Moments.Label.Search",
	empty = "CommonUI.Controls.NoResultsFound",
	error = "Feature.Moments.Label.Error",
	retry = "Feature.Moments.Action.TryAgain",
	more = "Feature.Moments.Action.LoadMore",
	cancel = "Feature.Moments.Action.Cancel",
	recommended = "Feature.Moments.Label.FeedRecommended"
}

local function initialState() -- 3 equivalent calls inferred from this helper
	return { query = "", ids = {}, cursor = nil, status = "idle" }
end

local function useMomentSearchViewModel(data)
	local v2 = Foundation.Hooks.useTokens()
	local v3 = Localization.Hooks.useLocalization(v)
	local v4 = React.useContext(Localization.LocalizationRoactContext)
	local recommended = v3.recommended

	if v4 ~= nil then
		local success, result = pcall(function()
			return v4:Format("Feature.Moments.Label.RecommendedMoments")
		end)

		if
			success
			and typeof(result) == "string"
			and result ~= ""
			and result ~= "Feature.Moments.Label.RecommendedMoments"
		then
			recommended = result
		end
	end

	local v5 = MomentsCommon.Hooks.useDeviceInsets()
	local v6 = MomentsCommon.Hooks.useStatusBarHeight()
	local v7 = useFormFactor()
	local momentsCapabilities = GetMomentsCapabilities(false)
	local v8 = useSignalState(momentsCapabilities.getIsInfiniteScrollEnabled)
	local v9 = useSignalState(momentsCapabilities.getMaxMomentsBeforeEndState)
	local v10 = useSignalState(momentsCapabilities.getIsEngagementMetricsEnabled)
	local state, setState = React.useState(initialState)

	local state2, setState2 = React.useState(false)
	local presentation = v7 == FormFactor.Wide and state.status == "idle" and not state2 and "popover" or "compact"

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

	local function update(current) -- 6 equivalent calls inferred from this helper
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
		local v11 = false
		task.spawn(function()
			local success, result = pcall(data.provider.fetchRecommendationsAsync)

			if v11 or not ref3.current then
				return
			end

			if not success or typeof(result) ~= "table" or typeof(result.momentIds) ~= "table" then
				return
			end

			setState6(result.momentIds)
		end)
		return function()
			v11 = true
		end
	end, { data.provider })

	local function request(query: string, cursor: string?)
		if ref.current.status == "loading" then
			return
		end

		local current = ref.current
		local current2 = ref2.current
		update({ query = query, ids = current.ids, cursor = cursor, status = "loading" }) -- inferred equivalent call
		task.spawn(function()
			local success, result = pcall(data.provider.searchAsync, query, cursor)

			if not ref3.current or ref2.current ~= current2 then
				return
			end

			if success and typeof(result) == "table" and typeof(result.momentIds) == "table" then
				local momentIds = result.reset and {} or table.clone(current.ids)
				local set = {}

				for _, v11 in momentIds do
					set[v11] = true
				end

				for _, momentId in result.momentIds do
					if set[momentId] then
						continue
					end

					set[momentId] = true
					table.insert(momentIds, momentId)
				end

				update({ -- inferred equivalent call
					query = query,
					ids = momentIds,
					cursor = result.nextCursor,
					status = "ready"
				})
			else
				update({ query = query, ids = current.ids, cursor = cursor, status = "error" }) -- inferred equivalent call
			end
		end)
	end

	local function submit(current: string)
		ref2.current += 1
		ref4.current = current
		setState3(current)
		update(initialState()) -- inferred equivalent call

		if ref5.current then
			ref5.current.releaseFocus()
		end

		if ref6.current then
			ref6.current.CanvasPosition = Vector2.zero
		end

		local query = current:match("^%s*(.-)%s*$") or ""

		if query ~= "" then
			setState2(true)
			request(query, nil)
		end
	end

	local function onMore() -- 1 equivalent call inferred from this helper
		local current = ref.current

		if current.status == "ready" and current.cursor ~= nil then
			request(current.query, current.cursor)
		end
	end

	local function isNearBottom(data2): boolean -- 1 equivalent call inferred from this helper
		return data2.CanvasPosition.Y + data2.AbsoluteWindowSize.Y >= data2.AbsoluteCanvasSize.Y - 200
	end

	local function onLayoutOrScrollChanged(data2)
		if v8 and isNearBottom(data2) then -- inferred equivalent call
			onMore() -- inferred equivalent call
		end
	end

	local function makeTiles(items, flag: boolean)
		local tiles = {}

		for _, item in items do
			local moment = data.provider.getMoment(item)

			if moment == nil then
				continue
			end

			local mediaItem = toMediaItem({ kind = "moment", moment = moment })

			if mediaItem == nil then
				continue
			end

			local v11

			if flag then
				v11 = data.provider.getReactionCount(item)
			end

			local v12 = {
				id = item,
				mediaItem = mediaItem,
				title = moment.metadata.experienceName or "",
				universeId = moment.metadata.universeId,
				reactionText = 0,
				onActivated = 0
			}
			local reactionText

			if v11 ~= nil then
				reactionText = Localization.abbreviateCount(v11, LocalizationService.RobloxLocaleId)
			end

			v12.reactionText = reactionText

			function v12.onActivated()
				if ref5.current then
					ref5.current.releaseFocus()
				end

				if data.provider.getMoment(item) == nil then
					return
				end

				setState5({ ids = table.clone(items), id = item })
			end

			table.insert(tiles, v12)
		end

		return tiles
	end

	local v11 = React.useMemo(function()
		if state5 == nil then
			return nil
		end

		local v11 = {}
		local v12 = nil

		for _, id in state5.ids do
			local moment = data.provider.getMoment(id)

			if not moment then
				continue
			end

			table.insert(v11, { kind = "moment", moment = moment })

			if id == state5.id then
				v12 = #v11
			end
		end

		if v12 == nil then
			return nil
		end

		if not v8 then
			local v13 = math.max(1, v9)
			local v14 = math.clamp(v12 - math.floor((v13 - 1) / 2), 1, (math.max(1, #v11 - v13 + 1)))
			local v15 = {}

			for i = v14, math.min(#v11, v14 + v13 - 1) do
				table.insert(v15, v11[i])
			end

			v12 -= v14 - 1
			v11 = v15
		end

		return {
			source = createSnapshotFeedSource(v11, {
				recommendationSource = MomentsCommon.Analytics.RecommendationSource.Search,
				id = "search"
			}),
			index = v12
		}
	end, { state5, data.provider, v8, v9 })

	React.useEffect(function()
		if state5 ~= nil and v11 == nil then
			setState5(nil)
		end
	end, { state5, v11, setState5 })

	local function clearToLanding()
		ref2.current += 1
		ref4.current = ""
		setState3("")
		setState5(nil)
		setState2(false)
		update(initialState()) -- inferred equivalent call

		if ref5.current then
			ref5.current.releaseFocus()
		end

		if ref6.current then
			ref6.current.CanvasPosition = Vector2.zero
		end
	end

	local function onNavigateBack() -- 1 equivalent call inferred from this helper
		if state5 ~= nil then
			setState5(nil)
			return
		end

		local v12

		if ref.current.status == "idle" then
			v12 = ref4.current:match("^%s*$") ~= nil
		else
			v12 = false
		end

		if v12 then
			data.onBack()
		else
			clearToLanding()
		end
	end

	local columns = math.clamp(math.floor(state4 / 140), 3, 6)
	local v12 = math.max(0, (state4 - (columns - 1) * 2) / columns)
	local isFocusable

	if FFlagMomentsContextualMenuFocusNavigation then
		local useRegistryEntry = FocusNavigationUtils.FocusNavigableSurfaceRegistry.useRegistryEntry

		local v13 = useRegistryEntry(FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.ContextualMenu)

		local v14 = useRegistryEntry(FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PopUp)

		local v15 = useRegistryEntry(FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.PeekView)

		if v13 == nil and v14 == nil then
			isFocusable = v15 == nil
		else
			isFocusable = false
		end
	end

	local v13 = {
		text = state3,
		onChanged = function(current: string)
			if current == ref4.current then
				return
			end

			ref2.current += 1
			ref4.current = current
			setState3(current)
			update(initialState()) -- inferred equivalent call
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
		results = makeTiles(state.ids, v10),
		hasMore = state.cursor ~= nil,
		onMore = onMore,
		onRetry = function()
			local current = ref.current

			if current.status == "error" then
				request(current.query, current.cursor)
			end
		end,
		cellSize = UDim2.fromOffset(v12, v12 * 1.5),
		columns = columns,
		onSizeChanged = function(p)
			setState4(p.AbsoluteSize.X)
		end,
		onScrolled = onLayoutOrScrollChanged,
		onLayoutChanged = onLayoutOrScrollChanged,
		padding = data.padding or presentation == "popover" and {} or {
			top = UDim.new(0, v6),
			left = UDim.new(0, v5.left),
			right = UDim.new(0, v5.right)
		},
		gap = UDim.new(0, v2.Gap.Small),
		labels = {
			search = v3.search,
			recommended = recommended,
			empty = v3.empty,
			error = v3.error,
			retry = v3.retry,
			more = v3.more,
			cancel = v3.cancel
		},
		presentation = presentation,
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
	local selectedSource

	if v11 then
		selectedSource = v11.source
	end

	v13.selectedSource = selectedSource
	v13.selectedIndex = not v11 and 1 or v11.index
	v13.backEventHandlers = {
		[FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack] = {
			handler = InputHandlers.onRelease(function(object)
				onNavigateBack() -- inferred equivalent call
				object:cancel()
			end)
		}
	}

	function v13.onOpenRecommendations()
		local id = nil

		for _, v14 in state6 do
			if data.provider.getMoment(v14) ~= nil then
				id = v14
				break
			end
		end

		if id ~= nil then
			setState5({ ids = table.clone(state6), id = id })
		end
	end
	function v13.onCloseViewer()
		setState5(nil)
	end
	v13.playbackActive = data.playbackActive ~= false
	v13.bottomInset = data.bottomInset or 0
	v13.isFocusable = isFocusable
	return v13
end

return useMomentSearchViewModel
