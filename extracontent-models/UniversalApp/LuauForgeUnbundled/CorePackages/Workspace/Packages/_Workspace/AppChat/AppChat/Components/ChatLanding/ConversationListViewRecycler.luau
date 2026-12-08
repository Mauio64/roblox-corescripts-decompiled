local IXPService = game:GetService("IXPService")

local appChatPerfExperimentation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SocialExperiments").AppChatPerfExperimentation
local appPage = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/RobloxAppEnums").AppPage
local coreGui = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/ReactFocusNavigation").EngineInterface.CoreGui
local focusNavigationService = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/ReactFocusNavigation").FocusNavigationService
local Cryo = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Cryo")
local React = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/React")
local ReactOtter = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/ReactOtter")
local SharedFlags = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SharedFlags")
local signal = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppCommonLib").Signal
local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Signals")
local SocialCarousel = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SocialCarousel")
local SocialExperiments = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SocialExperiments")
local Foundation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/Foundation")
local ViewRecyclerReact = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/ViewRecyclerReact")
local view = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local FFlagAppChatConversationListViewRecyclerConsoleProps = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatConversationListViewRecyclerConsoleProps")
local FFlagAppChatPerfTracking = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatPerfTracking")

local FFlagFriendsChatUseViewRecyclerConversationList = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagFriendsChatUseViewRecyclerConversationList")
local AppChatPerfTracker = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/AppChatPerfTracker")
local createScrollIntervalTracker = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Telemetry/createScrollIntervalTracker")

local constants = SocialCarousel.Constants
local enums = SocialCarousel.Enums

local squadQuickStartExperimentation = SocialExperiments.SquadQuickStartExperimentation

local ConversationListItemKind = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatLanding/ConversationListItemKind")
local ConversationListViewRecyclerItems = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatLanding/ConversationListViewRecyclerItems")
require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatLanding/ConversationListTrailingItems")
local ConversationRowLookup = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatLanding/ConversationRowLookup")
local defineFastInt = game:DefineFastInt("AppChatChatLandingInitialFetchLimit", 5)
local fFlagAppIaScrollAway = SharedFlags.FFlagAppIaScrollAway
local fFlagFriendsChatSuggestedUsers = SharedFlags.FFlagFriendsChatSuggestedUsers

local defineFastInt2 = game:DefineFastInt("AppChatChatLandingInitialFetchMinimumConversations", 30)

local FFlagAppChatRemoveConversationListDividerIxpEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatRemoveConversationListDividerIxpEnabled")

local FStringAppChatRemoveConversationListDividerIxpLayer = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FStringAppChatRemoveConversationListDividerIxpLayer")
local FFlagAppChatReactionsIxpEnabled = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Flags/FFlagAppChatReactionsIxpEnabled")
local logReactionsIxpExposure = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Utils/logReactionsIxpExposure")

local defineFastInt3 = game:DefineFastInt("AppChatPerfChatLandingPaginationOnStartReachedUnits", 1)

local defineFastInt4 = game:DefineFastInt("AppChatPerfChatLandingPaginationOnEndReachedUnits", 10)

local partyPageCarouselExperimentation = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/SocialExperiments").PartyPageCarouselExperimentation

local v5 = require("@game/CorePackages/Workspace/Packages/_Workspace/AppChat/AppChat/Components/ChatLanding/Logger"):new("ConversationListViewRecycler")

local v6 = game:DefineFastInt("AppChatConversationListScrollBarIdleHideMs", 1500) / 1000
local v7 = {
	dampingRatio = 1,
	frequency = 2,
	restingVelocityLimit = 0.1,
	restingPositionLimit = 0.1
}

local function noop() end

local v8 = {
	entryHeight = 64,
	itemList = {},
	Size = UDim2.fromScale(1, 1),
	LayoutOrder = 1,
	onScrollUpdate = noop,
	navigateToConversationFromUserId = noop,
	navigateToQuickStartSquadInviteFriends = noop,
	navigateToSquadLobby = noop,
	fireConversationImpressionEvent = noop,
	fireConversationClickedEvent = noop,
	showHeaderEntries = true,
	rowProps = {}
}

local function getAutoLoadNextRequestKey(list)
	local id = if list[1] ~= nil then list[1].id else nil
	local v9 = if list[#list] ~= nil then list[#list].id else nil
	return `{#list}:{tostring(id)}:{tostring(v9)}`
end

local function buildConversationItems(itemList, p2)
	local conversationItems = table.create(#itemList)

	for k, item in itemList do
		conversationItems[k] = ConversationListViewRecyclerItems.conversation(item.id, p2)
	end

	return conversationItems
end

local function buildTrailingItems(trailingItems, p2)
	local trailingItems2 = table.create(#trailingItems)

	for k, item in trailingItems do
		if item.kind == ConversationListItemKind.SuggestedUser or item.kind == ConversationListItemKind.SuggestedUserPlaceholder then
			item = ConversationListViewRecyclerItems.suggestedUser(item, p2)
		end

		trailingItems2[k] = item
	end

	return trailingItems2
end

local function hideLastConversationDivider(list)
	local count = #list

	if count == 0 then
		return list
	end

	local clone = table.clone(list)
	local v9 = clone[count]
	clone[count] = ConversationListViewRecyclerItems.conversation(v9.id, v9.presentationSignal, true)
	return clone
end

local function concatItems(list, list2)
	local v9 = table.create(#list + #list2)
	table.move(list, 1, #list, 1, v9)
	table.move(list2, 1, #list2, #list + 1, v9)
	return v9
end

local function usePresentationSignal(p2)
	local v9 = React.useState(function()
		local signal2, v10 = Signals.createSignal(p2)
		return { get = signal2, set = v10 }
	end)

	React.useLayoutEffect(function()
		v9.set(p2)
	end, { v9, p2 })

	return v9.get
end

local function useListHandle(p2, ancestor)
	React.useEffect(function()
		if p2 == nil then
			return nil
		end

		p2.current = {
			findRow = function(p3)
				if ancestor == nil then
					return nil
				end

				return ConversationRowLookup.findVisibleRow(ancestor, p3)
			end,
			getConversationId = function(instance)
				if ancestor == nil or not instance:IsDescendantOf(ancestor) then
					return nil
				end

				return ConversationRowLookup.getConversationId(instance)
			end,
			onRowReused = ConversationRowLookup.onConversationChanged
		}

		return function()
			p2.current = nil
		end
	end, { p2, ancestor })
end

local function usePagination(joined, itemList)
	local ref = React.useRef(0)
	local ref2 = React.useRef(nil)
	local ref3 = React.useRef(false)
	local v9 = React.useMemo(function()
		local v10 = itemList
		local id = if v10[1] ~= nil then v10[1].id else nil
		local v11 = if v10[#v10] ~= nil then v10[#v10].id else nil
		return `{#v10}:{tostring(id)}:{tostring(v11)}`
	end, { itemList })
	local v10

	if joined.loadNext == nil then
		v10 = false
	else
		v10 = not (joined.isLoadingNext or joined.oldestConversationIsFetched)
	end

	React.useEffect(function()
		if ref3.current and not joined.isLoadingNext then
			ref2.current = nil
		end

		ref3.current = joined.isLoadingNext == true
	end, { joined.isLoadingNext })

	local v11 = React.useCallback(function(): boolean
		if not v10 or ref2.current == v9 then
			return false
		end

		ref2.current = v9
		joined.loadNext()
		return true
	end, { v10, v9, joined.loadNext })

	React.useEffect(function()
		if v10 and ref.current < defineFastInt and #itemList < defineFastInt2 then
			local v12 = ref.current + 1

			if v11() then
				ref.current = v12
				v5:info(
					"Loading more conversations because the list (count: {} out of {}) is not enough (attempt {} out of {})",
					#itemList,
					defineFastInt2,
					ref.current,
					defineFastInt
				)
			end
		end
	end, { itemList, v10, v11 })

	local v12 = React.useCallback(function()
		if v11() then
			v5:debug("ViewRecycler onEndReached - Loading more conversations")
		end
	end, { v11 })

	return v10, v11, React.useCallback(function()
		if joined.loadPrevious ~= nil and not joined.isLoadingPrevious then
			v5:debug("ViewRecycler onStartReached - Loading previous conversations")
			joined.loadPrevious()
		end
	end, { joined.loadPrevious, joined.isLoadingPrevious }), v12
end

local function useUnderfillPagination(callback)
	local ref = React.useRef(0)
	local ref2 = React.useRef(0)
	local v9 = React.useCallback(function()
		if ref2.current > 0 and ref.current > 0 and ref2.current <= ref.current and callback() then
			v5:info("Loading more conversations because ViewRecycler content does not fill the viewport")
		end
	end, { callback })

	return React.useCallback(function(p2)
		ref.current = p2.Y
		v9()
	end, { v9 }), (React.useCallback(function(current)
		ref2.current = current
		v9()
	end, { v9 }))
end

local function useScrollTracking(onScrollUpdate, callback)
	local v9 = React.useMemo(function()
		return signal.new()
	end, {})
	local ref = React.useRef(nil)
	local state, setState = React.useState(nil)

	local v10 = React.useCallback(function(p2)
		if FFlagAppChatPerfTracking and ref.current then
			ref.current.onScrollTick()
		end

		if callback ~= nil then
			callback()
		end

		v9:fire()
		onScrollUpdate({ CanvasPosition = Vector2.new(0, p2) })
	end, { v9, onScrollUpdate, callback })

	local v11 = React.useCallback(function(p2)
		setState(p2)
	end, {})

	React.useEffect(function()
		local v12 = state

		if v12 == nil then
			return nil
		end

		v12.Selectable = false

		if FFlagAppChatPerfTracking then
			ref.current = createScrollIntervalTracker(AppChatPerfTracker.Events.ScrollConversationList, v12)
		end

		return function()
			if ref.current then
				ref.current.cleanup()
				ref.current = nil
			end
		end
	end, { state })

	return v9, v11, v10, state
end

local frozen = table.freeze({
	recordMeasurementAndShouldUpdateEstimates = function(p2): boolean
		return false
	end
})

local function useMeasuredLayout(entryHeight, p2)
	local v9 = React.useMemo(function()
		return ViewRecyclerReact.Layout.measured({
			estimatedItemLength = entryHeight,
			estimationPolicy = if p2 then frozen else nil
		})
	end, { p2, not p2 and 0 or entryHeight })

	React.useEffect(function()
		return function()
			v9.destroy()
		end
	end, { v9 })

	return v9
end

local function useConversationListScrollbar(p2, scrollbarThickness, color3)
	local ref = React.useRef(nil)
	local v9, v10 = ReactOtter.useAnimatedBinding(1)

	local v11 = React.useCallback(function()
		if not p2 then
			return
		end

		if ref.current ~= nil then
			pcall(task.cancel, ref.current)
			ref.current = nil
		end

		v10(ReactOtter.instant(0))
		ref.current = task.delay(v6, function()
			ref.current = nil
			v10(ReactOtter.spring(1, v7))
		end)
	end, { p2, v10 })

	React.useEffect(function()
		return function()
			if ref.current ~= nil then
				pcall(task.cancel, ref.current)
				ref.current = nil
			end
		end
	end, {})

	local v12 = {
		ScrollBarThickness = p2 and (scrollbarThickness or 8) or 0,
		ScrollBarImageColor3 = nil,
		ScrollBarImageTransparency = nil
	}

	if not p2 then
		color3 = nil
	end

	v12.ScrollBarImageColor3 = color3

	if not p2 then
		v9 = nil
	end

	v12.ScrollBarImageTransparency = v9

	return v12, v11
end

local function useListData(p2, p3)
	local v9 = React.useMemo(function()
		return concatItems(p2, p3)
	end, { p2, p3 })

	return React.useMemo(function()
		return { items = v9, getItemKey = ConversationListViewRecyclerItems.getItemKey }
	end, { v9 }), v9
end

local function useCanvasBottomPadding(p2, p3, p4)
	return React.useMemo(function()
		if p3 == nil or p3 <= 0 then
			return p2
		end

		return concatItems(p2, { ConversationListViewRecyclerItems.canvasBottomPadding(p3, p4) })
	end, { p2, p3, p4 })
end

local function useLegacyListRef(listRef, p2, callback)
	local v9 = React.useMemo(function()
		if p2 then
			return { current = nil }
		end

		return nil
	end, { p2 })

	React.useLayoutEffect(function()
		if listRef == nil then
			return nil
		end

		local nativeScrollRef = v9 ~= nil and { _nativeRef = v9 } or nil
		listRef.current = {
			_listRef = {
				_scrollRef = {
					getNativeScrollRef = function()
						return nativeScrollRef
					end
				}
			}
		}

		return function()
			listRef.current = nil
		end
	end, { listRef, v9 })

	return React.useCallback(function(current)
		if v9 ~= nil then
			v9.current = current
		end

		callback(current)
	end, { v9, callback })
end

local function ConversationListViewRecycler(p2)
	local joined = Cryo.Dictionary.join(v8, p2)
	local entryHeight = joined.entryHeight
	local itemList = joined.itemList
	local size = joined.Size
	local layoutOrder = joined.LayoutOrder
	local onScrollUpdate = joined.onScrollUpdate
	local navigateToConversationFromUserId = joined.navigateToConversationFromUserId
	local navigateToQuickStartSquadInviteFriends = joined.navigateToQuickStartSquadInviteFriends
	local navigateToSquadLobby = joined.navigateToSquadLobby
	local fireConversationImpressionEvent = joined.fireConversationImpressionEvent
	local fireConversationClickedEvent = joined.fireConversationClickedEvent
	local showHeaderEntries = joined.showHeaderEntries
	local rowProps = joined.rowProps
	local v9 = useTokens()
	local v10, v11, v12, v13 = usePagination(joined, itemList)
	local v14, v15 = useUnderfillPagination(v11)
	local v16, v17 = useConversationListScrollbar(
		joined.showScrollbarOnScroll == true,
		joined.scrollbarThickness,
		v9.Color.Content.Emphasis.Color3
	)

	local v18, v19, v20, v21 = useScrollTracking(onScrollUpdate, v17)
	local handleRef = joined.handleRef
	React.useEffect(function()
		if handleRef == nil then
			return nil
		end

		handleRef.current = {
			findRow = function(p3)
				if v21 == nil then
					return nil
				end

				return ConversationRowLookup.findVisibleRow(v21, p3)
			end,
			getConversationId = function(instance)
				if v21 == nil or not instance:IsDescendantOf(v21) then
					return nil
				end

				return ConversationRowLookup.getConversationId(instance)
			end,
			onRowReused = ConversationRowLookup.onConversationChanged
		}

		return function()
			handleRef.current = nil
		end
	end, { handleRef, v21 })

	React.useEffect(function()
		if not FFlagFriendsChatUseViewRecyclerConversationList or joined.shouldLogPerfExposure ~= false then
			appChatPerfExperimentation.logExposure()
		end

		if joined.shouldLogHeaderEntryExposures ~= false then
			partyPageCarouselExperimentation.logExposure()

			if squadQuickStartExperimentation.isLogExposureEnabled then
				squadQuickStartExperimentation.logExposure()
			end

			if FFlagAppChatRemoveConversationListDividerIxpEnabled then
				IXPService:LogFlagLinkedUserLayerExposure(FStringAppChatRemoveConversationListDividerIxpLayer)
			end

			if FFlagAppChatReactionsIxpEnabled then
				logReactionsIxpExposure()
			end
		end
	end, {})

	React.useEffect(function()
		local v22 = focusNavigationService.new(coreGui)
		return function()
			v22:teardown()
		end
	end, {})

	local canAccessParty = joined.canAccessParty == true
	local isPartyQuickStartEnabled = joined.isPartyQuickStartEnabled
	local v22 = React.useMemo(function()
		local v23 = {
			appPage = appPage.Chat,
			impressionTag = 0,
			scrollViewPositionChangedSignal = 0,
			sortId = 0,
			sortIndex = 1
		}
		local v24 = if joined.isInExperience then constants.ANALYTICS.SRC.PARTY_PAGE_IN_EXP else constants.ANALYTICS.SRC.PARTY_PAGE_UA
		v23.impressionTag = v24

		v23.scrollViewPositionChangedSignal = v18
		return v23
	end, { joined.isInExperience, v18 })

	local v23 = React.useCallback(function(p3)
		navigateToConversationFromUserId(p3.id)
	end, { navigateToConversationFromUserId })

	local v24 = React.useMemo(function()
		return {
			{
				tileGroup = enums.TileGroup.StartSquad,
				onActivated = navigateToQuickStartSquadInviteFriends
			},
			{ tileGroup = enums.TileGroup.FriendsList, onActivated = v23 }
		}
	end, { navigateToQuickStartSquadInviteFriends, v23 })

	local v26 = usePresentationSignal(React.useMemo(function()
		return {
			entryHeight = entryHeight,
			isSquadEnabled = canAccessParty,
			isWideMode = joined.isWideMode,
			onActivated = joined.onActivated,
			onSquadJoinButtonActivated = navigateToSquadLobby,
			fireImpressionEvent = fireConversationImpressionEvent,
			fireClickEvent = fireConversationClickedEvent,
			showBackground = rowProps.showBackground,
			localUserId = joined.localUserId,
			isDebugEnabled = joined.isDebugEnabled == true,
			markRows = joined.handleRef ~= nil
		}
	end, {
		entryHeight,
		canAccessParty,
		joined.isWideMode,
		joined.onActivated,
		navigateToSquadLobby,
		fireConversationImpressionEvent,
		fireConversationClickedEvent,
		rowProps.showBackground,
		joined.localUserId,
		joined.isDebugEnabled,
		joined.handleRef
	}))

	local v27 = joined.filterText == "" or joined.filterText == nil
	local v28 = showHeaderEntries and v27
	local partyPageCarouselEnabled = partyPageCarouselExperimentation.getPartyPageCarouselEnabled()
	local v29 = React.useMemo(function()
		local v30 = {}

		if fFlagAppIaScrollAway and joined.canvasTopPadding ~= nil and joined.canvasTopPadding > 0 then
			table.insert(v30, ConversationListViewRecyclerItems.canvasTopPadding(joined.canvasTopPadding, v9.Color.None))
		end

		if not v28 then
			return v30
		end

		table.insert(v30, ConversationListViewRecyclerItems.chatLandingModal())

		if
			isPartyQuickStartEnabled
			and partyPageCarouselEnabled
			and (joined.isWideMode or not joined.isInExperience)
		then
			table.insert(v30, ConversationListViewRecyclerItems.socialCarousel(v24, joined.isInExperience, v22))
		elseif isPartyQuickStartEnabled and not partyPageCarouselEnabled then
			table.insert(v30, ConversationListViewRecyclerItems.quickStart(entryHeight))
		end

		if joined.showGroupsLink == true then
			table.insert(v30, ConversationListViewRecyclerItems.groupLink(entryHeight))
		end

		return v30
	end, {
		v28,
		isPartyQuickStartEnabled,
		partyPageCarouselEnabled,
		joined.isWideMode,
		joined.isInExperience,
		joined.showGroupsLink,
		joined.canvasTopPadding,
		v9.Color.None,
		v24,
		v22,
		entryHeight
	})

	local v30 = React.useMemo(function()
		return buildConversationItems(itemList, v26)
	end, { itemList, v26 })
	local v32 = usePresentationSignal(React.useMemo(function()
		return { renderSuggestedUser = joined.renderSuggestedUser }
	end, { joined.renderSuggestedUser }))
	local trailingItems = joined.trailingItems
	local v33 = React.useMemo(function()
		if trailingItems == nil or #trailingItems == 0 then
			return nil
		end

		return buildTrailingItems(trailingItems, v32)
	end, { trailingItems, v32 })
	local v34 = React.useMemo(function()
		if v33 == nil then
			return v30
		end

		if not fFlagFriendsChatSuggestedUsers then
			return concatItems(v30, v33)
		end

		local clone = v30
		local count = #clone

		if count ~= 0 then
			clone = table.clone(clone)
			local v36 = clone[count]
			clone[count] = ConversationListViewRecyclerItems.conversation(v36.id, v36.presentationSignal, true)
		end

		return concatItems(clone, v33)
	end, { v30, v33 })
	local v35

	if FFlagAppChatConversationListViewRecyclerConsoleProps then
		local canvasBottomPadding = joined.canvasBottomPadding
		local none = v9.Color.None
		v35 = React.useMemo(function()
			if canvasBottomPadding == nil or canvasBottomPadding <= 0 then
				return v34
			end

			return concatItems(v34, { ConversationListViewRecyclerItems.canvasBottomPadding(canvasBottomPadding, none) })
		end, { v34, canvasBottomPadding, none })
	else
		v35 = v34
	end

	local v36, v37 = useListData(v29, v35)

	if FFlagAppChatConversationListViewRecyclerConsoleProps then
		v19 = useLegacyListRef(joined.listRef, #v37 > 0, v19)
	end

	local v38 = useMeasuredLayout(entryHeight, joined.renderSuggestedUser ~= nil)

	if #v37 == 0 then
		return React.createElement(view, {
			Size = size,
			backgroundStyle = v9.Color.None,
			BorderSizePixel = 0,
			LayoutOrder = layoutOrder
		})
	end

	local createElement = React.createElement
	local v40 = {
		Size = size,
		backgroundStyle = v9.Color.None,
		BorderSizePixel = 0,
		LayoutOrder = layoutOrder
	}

	local createElement2 = React.createElement
	local virtualList = ViewRecyclerReact.VirtualList
	local v42 = {
		data = v36,
		layout = v38,
		overscan = 2,
		axis = ViewRecyclerReact.Axis.Y,
		itemType = ConversationListViewRecyclerItems.getItemType,
		scrollingFrameRef = v19,
		onViewportChanged = v14,
		onContentLengthChanged = v15,
		onScrollOffsetChanged = v20,
		onStartReached = 0,
		onEndReached = 0,
		startReachedThreshold = 0,
		endReachedThreshold = 0,
		autoScrollOnChange = 0,
		autoScrollThreshold = 33,
		scrollingFrameProps = 0
	}

	if joined.loadPrevious == nil or joined.isLoadingPrevious then
		v12 = nil
	end

	v42.onStartReached = v12

	if not v10 then
		v13 = nil
	end

	v42.onEndReached = v13
	v42.startReachedThreshold = entryHeight * defineFastInt3
	v42.endReachedThreshold = entryHeight * defineFastInt4
	local v43 = if not joined.holdScrollPositionOnChange then ViewRecyclerReact.AutoScrollPolicy.WhenAtStart else nil
	v42.autoScrollOnChange = v43

	local rctScrollView = {
		Name = "RCTScrollView",
		BackgroundTransparency = 1,
		ScrollBarThickness = v16.ScrollBarThickness,
		ScrollBarImageColor3 = v16.ScrollBarImageColor3,
		ScrollBarImageTransparency = v16.ScrollBarImageTransparency,
		BorderSizePixel = 0,
		ScrollingEnabled = 0
	}

	local v44 = if FFlagAppChatConversationListViewRecyclerConsoleProps then joined.scrollEnabled ~= false else nil
	rctScrollView.ScrollingEnabled = v44
	v42.scrollingFrameProps = rctScrollView
	return createElement(view, v40, {
		List = createElement2(virtualList, v42)
	})
end

return React.memo(ConversationListViewRecycler)
