local module = require("@luauforge/bundled/fSV")
local sduiApiStorePostConfigContentType = module.SduiApiStorePostConfigContentType
local sduiCapabilities = module.SduiCapabilities
local sduiLoadTimer = module.SduiLoadTimer
local sduiProtobufResponseHelpers = module.SduiProtobufResponseHelpers
local sduiResponseType = module.SduiResponseType
local getSduiApiStore = module.getSduiApiStore
local getSduiTemplateStore = module.getSduiTemplateStore

local module2 = require("@luauforge/bundled/fTa")

local module3 = require("@luauforge/bundled/fSW")

local user_library_page = module2.apppageplatform.userlibrary.user_library_page

local set = {
	[module3.NavigationEntry.Header] = true,
	[module3.NavigationEntry.Categories] = true,
	[module3.NavigationEntry.Unavailable] = true
}

local function splitEntries(p2)
	local result = { navigation = {}, list = {}, categories = nil, unavailable = nil }

	for k, page_entry in p2.page_entries do
		local identifier = page_entry.page_entry.identifier

		if set[identifier] then
			table.insert(result.navigation, page_entry)

			if identifier == module3.NavigationEntry.Categories then
				result.categories = page_entry
			elseif identifier == module3.NavigationEntry.Unavailable then
				result.unavailable = page_entry
			end
		else
			table.insert(result.list, page_entry)
		end
	end

	return result
end

local function firstListEntry(p2)
	for k, page_entry in p2.page_entries do
		if not set[page_entry.page_entry.identifier] then
			return page_entry
		end
	end

	return nil
end

local function readNextCursor(p2)
	local v5

	if p2 then
		for k, page_entry in p2.page_entries do
			if not set[page_entry.page_entry.identifier] then
				v5 = page_entry
				break
			end
		end
	end

	local kind = v5 and v5.input_data and v5.input_data.kind

	if kind == nil or kind.type ~= "user_library_list" then
		return nil
	end

	local next_cursor = kind.value.next_cursor

	if next_cursor == "" then
		return nil
	end

	return next_cursor
end

local function isNavigationLoaded(scope): boolean
	local sduiApiStore = getSduiApiStore()
	local libraryConfigKey = module3.getLibraryConfigKey(scope)

	for k, v5 in { module3.NavigationEntry.Categories, module3.NavigationEntry.Unavailable } do
		if sduiApiStore.getRootConfig(libraryConfigKey, false, module3.getEntryKey(libraryConfigKey, v5)) ~= nil then
			return true
		end
	end

	return false
end

local fetchPage
local function buildRequestConfig(data, loadTimer, p2, includeNavigation)
	local scope = data.scope
	local view = data.view
	local v5 = module3.ApiBaseUrl .. module3.Path
	local v6 = p2 == "list"
	local libraryConfigKey = module3.getLibraryConfigKey(scope)

	local function asksForNavigation(): boolean
		return not v6 or includeNavigation == true or not isNavigationLoaded(scope)
	end
	local v7 = not v6 or includeNavigation == true or not isNavigationLoaded(scope)

	local function buildBody(cursor)
		local new = user_library_page.LibraryPageRequest.new
		local v8 = {
			owner_user_id = scope.ownerUserId,
			view = view,
			subcategory = 0,
			cursor = 0,
			page_size = 0,
			config_key = 0,
			surface_key = 0,
			include_navigation = 0,
			cached_roblox_component_to_template_id = 0,
			client_capabilities = 0
		}

		local v9 = if view == "VIEW_AVATAR_ITEMS" then data.subcategory else nil
		v8.subcategory = v9
		v8.cursor = cursor
		v8.page_size = module3.PageSize
		v8.config_key = data.configKey
		v8.surface_key = module3.SurfaceKey
		local v10 = if cursor == nil then not v6 or includeNavigation == true or not isNavigationLoaded(scope) or nil else nil
		v8.include_navigation = v10
		v8.cached_roblox_component_to_template_id = getSduiTemplateStore().getCachedRobloxComponentToTemplateId(module3.SurfaceKey)

		v8.client_capabilities = sduiCapabilities.buildClientCapabilities()
		return new(v8)
	end

	local function splitNavigation(p3, p4)
		if p4 == nil then
			return
		end

		local v8 = splitEntries(p4)

		if v8.categories or v8.unavailable then
			local clone = table.clone(p4)
			clone.page_entries = v8.navigation

			clone.hydration_data = nil
			getSduiApiStore().seedFromDecodedResponse({
				surfaceKey = module3.SurfaceKey,
				configKey = libraryConfigKey,
				decodedResponse = clone,
				loadTimer = sduiLoadTimer.createLoadTimer(module3.SurfaceKey),
				apiProto = user_library_page.PageResponse,
				replace = true,
				requestConfig = buildRequestConfig(
					data,
					sduiLoadTimer.createLoadTimer(module3.SurfaceKey),
					"navigation"
				)
			})
		end

		local v9 = v7

		if v9 then
			v9 = not (v8.categories == nil) and #v8.list == 0
		end

		if v9 then
			task.defer(function()
				fetchPage(
					scope,
					view,
					data.subcategory,
					sduiLoadTimer.createLoadTimer(module3.SurfaceKey),
					{ forceRefresh = true }
				)
			end)
		end
	end

	local requestConfig = {
		responseType = sduiResponseType.Protobuf,
		url = v5,
		surfaceKey = module3.SurfaceKey,
		configKey = 0,
		loadTimer = 0,
		apiProto = 0,
		postConfig = 0,
		enableTemplateCache = true,
		parsePageEntriesFromResponse = 0,
		allowNoConfigsBuilt = 0,
		onSuccess = 0,
		buildNextPageUrl = 0,
		buildNextPagePostBody = 0,
		buildRefreshPostBody = 0
	}
	local v8 = if v6 then data.configKey else libraryConfigKey
	requestConfig.configKey = v8
	requestConfig.loadTimer = loadTimer
	requestConfig.apiProto = user_library_page.PageResponse
	requestConfig.postConfig = {
		contentType = sduiApiStorePostConfigContentType.Proto,
		protoMessage = user_library_page.LibraryPageRequest,
		body = buildBody(nil)
	}

	requestConfig.parsePageEntriesFromResponse = v6 and function(p3)
		local v9 = splitEntries(p3)
		local parsePageEntriesFromResponse = sduiProtobufResponseHelpers.parsePageEntriesFromResponse
		local v11 = if #v9.list > 0 then v9.list else { v9.unavailable }
		return parsePageEntriesFromResponse({ page_entries = v11 })
	end or nil

	requestConfig.allowNoConfigsBuilt = v6 and true or nil

	if not v6 then
		splitNavigation = nil
	end

	requestConfig.onSuccess = splitNavigation

	requestConfig.buildNextPageUrl = v6 and function(p3)
		local v9

		if p3 then
			for k, page_entry in p3.page_entries do
				if not set[page_entry.page_entry.identifier] then
					v9 = page_entry
					break
				end
			end
		end

		local kind = v9 and v9.input_data and v9.input_data.kind
		local next_cursor

		if not (kind == nil or kind.type ~= "user_library_list") then
			next_cursor = kind.value.next_cursor

			if next_cursor == "" then
				next_cursor = nil
			end
		end

		if next_cursor then
			return v5
		end

		return nil
	end or nil

	requestConfig.buildNextPagePostBody = v6 and function(p3)
		local v9

		if p3 then
			for k, page_entry in p3.page_entries do
				if not set[page_entry.page_entry.identifier] then
					v9 = page_entry
					break
				end
			end
		end

		local kind = v9 and v9.input_data and v9.input_data.kind
		local next_cursor

		if not (kind == nil or kind.type ~= "user_library_list") then
			next_cursor = kind.value.next_cursor

			if next_cursor == "" then
				next_cursor = nil
			end
		end

		if next_cursor then
			return (buildBody(next_cursor))
		end

		return nil
	end or nil

	function requestConfig.buildRefreshPostBody()
		return buildBody(nil)
	end

	return requestConfig
end

fetchPage = function(scope, view, subcategory, p2, p3)
	local configKey = module3.getConfigKey(scope, view, subcategory)

	if configKey == nil then
		warn(`UserLibrary: no page for {view} without a subcategory`)
		return
	end

	local sduiApiStore = getSduiApiStore()
	local v5 = sduiApiStore.getData(configKey).status(false) == "Failed"
	sduiApiStore.fetchIfNeeded(
		buildRequestConfig(
			{
				scope = scope,
				view = view,
				subcategory = subcategory,
				configKey = configKey
			},
			p2,
			"list",
			p3.includeNavigation
		),
		p3.forceRefresh or v5
	)
end

return fetchPage
