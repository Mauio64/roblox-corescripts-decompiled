local module = require("@luauforge/deferred/eqD")

local useLocalization = require("@luauforge/deferred/erY").Hooks.useLocalization
local module2 = require("@luauforge/deferred/eqW")
local module3 = require("@luauforge/deferred/erf")
local appPage = require("@luauforge/deferred/eqG").AppPage

local module4 = require("@luauforge/deferred/erq")
local module5 = require("@luauforge/deferred/euN")
local friendsRecommendationsStore = module5.FriendsRecommendationsStore
local dataSource = module5.Enums.DataSource
local dataStatus = require("@luauforge/deferred/era").DataStatus

local screenSizeImpressionsTracker = require("@luauforge/deferred/etQ").ScreenSizeImpressionsTracker

local module6 = require("@luauforge/deferred/eso")
local collectionGrid = module6.CollectionGrid
local useCollectionImpressionsSignal = module6.useCollectionImpressionsSignal

local module7 = require("@luauforge/deferred/esq")
local module8 = require("@luauforge/deferred/euO")
local module9 = require("@luauforge/deferred/euP")

local module10 = require("@luauforge/deferred/euK")
require("@luauforge/deferred/eua")

local module11 = require("@luauforge/deferred/eqM")
local useFireUserTileImpressionEvent = module11.useFireUserTileImpressionEvent
local namespaces = module11.Namespaces
local module12 = require("@luauforge/deferred/eqX")

local module13 = require("@luauforge/deferred/ess")
local userListLayoutAdaptor = module13.UserListLayoutAdaptor
local contactsContext = module13.ContactsContext
local entityType = module13.Enums.EntityType
local layoutMode = module13.Enums.LayoutMode

local images = require("@luauforge/deferred/erl").App.ImageSet.Images

local module14 = require("@luauforge/deferred/erm")
local iconName = module14.Enums.IconName
local iconVariant = module14.Enums.IconVariant

local module15 = require("@luauforge/deferred/erp")
local dropdownMenu = module15.Components.DropdownMenu.DropdownMenu
local useDropdownMenuControls = module15.Components.DropdownMenu.useDropdownMenuControls
local useGetPersonalizationSettingItem = module15.Hooks.useGetPersonalizationSettingItem
local socialPersonalizationSurfaceKeys = module15.Enums.SocialPersonalizationSurfaceKeys

local fFlagAddFriendsUserListEnabled = require("@luauforge/deferred/eqR").FFlagAddFriendsUserListEnabled
local module16 = require("@luauforge/deferred/euQ")

local friends_AddFriends_PeopleYouMayKnow = socialPersonalizationSurfaceKeys.Friends_AddFriends_PeopleYouMayKnow

local function openPersonalizationSettings(p2)
	local module17 = require("@luauforge/deferred/euR")
	module17.openAccountSettings(module17.Page.PersonalizedRecommendations, {
		surfaceKey = p2
	})
end

local function FriendRecommendationsSection(p2)
	local sectionProps = p2.sectionProps
	local layoutOrder = sectionProps.LayoutOrder

	local v5 = module.useMemo(function()
		return friendsRecommendationsStore.get().getFriendsRecommendations(dataSource.AddFriendsPage, {
			forceFetch = true
		})
	end, {})
	local v6 = module4.useSignalState(v5.data)
	local v7 = module4.useSignalState(v5.status)

	local data = v6 and v6.data or {}

	local count = #data

	local recommendationRequestId = v6 and v6.recommendationRequestId

	module.useEffect(function()
		if not recommendationRequestId then
			return
		end

		module12.setPymkSessionId(recommendationRequestId)
	end, { recommendationRequestId })

	module9()

	module.useEffect(function()
		sectionProps.onLoadingChange(v7 == dataStatus.NotReady)
		sectionProps.onCountChange(count)
	end, { sectionProps, count, v7 })

	module.useEffect(function()
		if not sectionProps.refreshSignal then
			return
		end

		local refreshSignalConnection = sectionProps.refreshSignal:connect(function()
			friendsRecommendationsStore.get().refreshFriendsRecommendations(dataSource.AddFriendsPage)
		end)
		return function()
			refreshSignalConnection:disconnect()
		end
	end, { sectionProps })

	local v8 = useLocalization({ peopleYouMayKnow = "Feature.Friends.Label.PYMK" })
	local v9

	if module16 then
		v9 = useGetPersonalizationSettingItem({
			surfaceKey = friends_AddFriends_PeopleYouMayKnow,
			openPersonalizationSettings = openPersonalizationSettings
		})
	end

	local v10

	if module16 then
		v10 = useDropdownMenuControls({
			menuItems = { v9 }
		})
	else
		v10 = nil
	end

	local v11 = if module16 then v10.iconVisible else false

	local v12, v13 = module10()

	local v14 = module.useCallback(function(p3, p4)
		local v15 = tostring(p4) .. " "

		return module.createElement(module8, {
			entity = p3,
			createRow = nil,
			position = p4,
			layoutOrder = p4,
			size = Vector2.new(v13.itemWidth, v12.getItemHeight(v13.itemWidth)),
			impressionsTag = "ADDFRIENDSPAGE_RECOMMENDATIONS_TILE_IMPRESSIONS"
		}), v15
	end, { v13.itemWidth, v12.getItemHeight })
	local v15

	if fFlagAddFriendsUserListEnabled then
		v15 = module.useCallback(function(p3, p4, p5)
			return module.createElement(module8, {
				entity = p4,
				createRow = p3,
				position = p5,
				impressionsTag = "ADDFRIENDSPAGE_RECOMMENDATIONS_TILE_IMPRESSIONS"
			})
		end, {})
	end

	local useCallback = module.useCallback
	local function fn()
		local createElement = module.createElement
		local v17 = {
			layoutOrder = 1,
			title = v8.peopleYouMayKnow,
			iconVisible = if module16 then v11 else false,
			icon = 0,
			onIconActivated = 0,
			iconRef = 0
		}
		local v19

		if module16 then
			v19 = if v10.isOpen then images["icons/menu/more_on"] else images["icons/menu/more_off"]
		end

		v17.icon = v19

		local v20 = if module16 then v10.toggle else nil
		v17.onIconActivated = v20
		local v21 = if module16 then v10.anchorRef else nil
		v17.iconRef = v21
		return createElement(module7, v17)
	end

	local peopleYouMayKnow = v8.peopleYouMayKnow
	local v17 = if module16 then v11 else nil
	local isOpen = if module16 then v10.isOpen else nil
	local toggle = if module16 then v10.toggle else nil
	local v18 = if module16 then v10.anchorRef else nil
	local v19 = useCallback(fn, { peopleYouMayKnow, v17, isOpen, toggle, v18 })

	local ref = module.useRef(nil)
	local ref2 = module.useRef(module3.Signal.new())

	local v20 = useCollectionImpressionsSignal(ref2.current)
	local v21 = useFireUserTileImpressionEvent(
		data,
		fFlagAddFriendsUserListEnabled and 1 or v13.itemsPerRow,
		namespaces.PYMK
	)

	local v22 = module.useCallback(function()
		ref2.current:fire()
	end, { ref2 })
	local v23

	if fFlagAddFriendsUserListEnabled then
		v23 = module.useMemo(function()
			return {
				contacts = module2.List.foldLeft(data, function(p3, data2)
					if data2.type == entityType.Contact then
						local contactProps = data2.contactProps
						local thumbnailEntities = contactProps and contactProps.thumbnailEntities
						p3[data2.id] = {
							name = contactProps and contactProps.displayName or "",
							avatarThumbnailUrl = thumbnailEntities and thumbnailEntities.headshotImageUrl or ""
						}
					end

					return p3
				end, {})
			}
		end, { data })
	end

	if sectionProps.hide or count == 0 then
		return nil
	end

	local createElement = module.createElement
	local v25 = {
		AutomaticSize = Enum.AutomaticSize.Y,
		Size = UDim2.fromScale(1, 0),
		BackgroundTransparency = 1,
		LayoutOrder = layoutOrder,
		ref = ref,
		[module.Change.AbsolutePosition] = v22
	}

	local v27 = if module16 then module.createElement(dropdownMenu, {
		isOpen = v10.isOpen,
		onClose = v10.close,
		anchorRef = v10.anchorRef,
		items = v10.items
	}) else nil
	local v28

	if fFlagAddFriendsUserListEnabled then
		local createElement2 = module.createElement
		local provider = contactsContext.Provider

		local createElement3 = module.createElement
		local v32 = {
			layoutOrder = layoutOrder,
			layoutMode = layoutMode.Vertical,
			header = 0,
			entities = 0,
			isScrollEnabled = false,
			renderRow = 0
		}
		local v33 = {
			title = v8.peopleYouMayKnow,
			trailingIcon = 0,
			trailingIconRef = 0,
			onTrailingIconActivated = 0
		}
		local v34

		if module16 and v11 then
			v34 = { name = iconName.ThreeDotsHorizontal, variant = 0 }
			local v35 = if v10.isOpen then iconVariant.Filled else iconVariant.Regular
			v34.variant = v35
		end

		v33.trailingIcon = v34

		local v35 = if module16 then v10.anchorRef else nil
		v33.trailingIconRef = v35

		local v36 = if module16 then v10.toggle else nil
		v33.onTrailingIconActivated = v36
		v32.header = v33

		v32.entities = data

		v32.renderRow = v15
		v28 = createElement2(provider, { value = v23 }, {
			UserListLayoutAdaptor = createElement3(userListLayoutAdaptor, v32)
		})
	end

	local v29 = if not fFlagAddFriendsUserListEnabled then module.createElement(
		collectionGrid,
		module2.Dictionary.join(v12, {
			items = data,
			renderItem = v14,
			title = v19,
			onViewableItemsChanged = nil
		})
	) else nil
	return createElement("Frame", v25, {
		DropdownMenu = v27,
		UserListWithContacts = v28,
		FriendRecommendationsCollectionsGrid = v29,
		ScreenSizeImpressionsDetector = module.createElement(screenSizeImpressionsTracker, {
			parentRef = ref,
			pageContext = appPage.AddFriendsPage,
			impressionsTag = "ADDFRIENDSPAGE_RECOMMENDATIONS_TILE_IMPRESSIONS",
			sendImpressions = v21,
			scrollViewPositionChangedSignal = v20
		})
	})
end

return FriendRecommendationsSection
