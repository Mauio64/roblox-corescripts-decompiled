local HttpClient = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/HttpClient")
local Promise = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/Promise")
require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/Signals")
local createDataCache = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/createDataCache")
local createDataResolver = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/createDataResolver")
require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/DataHydrationTypes")
local onTerminal = require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/onTerminal")
require("@game/CorePackages/Workspace/Packages/_Workspace/DataHydration/DataHydration/CreatorAgentChat/types")

local function createUnreadStore(data)
	local v6 = createDataResolver({
		cache = createDataCache(),
		supportsMultiGet = false,
		replaceItems = true,
		fetchFn = function()
			return HttpClient.asPromise(data.unreadSummary())
		end
	})

	local v8 = createDataResolver({
		cache = createDataCache(),
		supportsMultiGet = false,
		replaceItems = true,
		fetchFn = function(p2)
			local entries = {}
			local nextCursorSet = {}
			local function page(p3)
				return HttpClient.asPromise(data.unreadList({
					kind = p2,
					cursor = p3,
					limit = 100
				})):andThen(function(p4)
					for k, entry in p4.entries do
						table.insert(entries, entry)
					end

					local nextCursor = p4.nextCursor

					if nextCursor == nil then
						return { entries = entries }
					end

					if nextCursorSet[nextCursor] then
						return Promise.reject("Unread list returned a repeated cursor")
					end

					nextCursorSet[nextCursor] = true
					return page(nextCursor)
				end)
			end

			return page(nil)
		end
	})

	local function isListed(p2, p3): boolean
		local data2 = v8.getCachedItem(p2).data(false)

		if data2 == nil then
			return false
		end

		for k, entry in data2.entries do
			if entry.universeId == p3 then
				return true
			end
		end

		return false
	end

	return {
		getSummary = function()
			return v6.getCachedItem("summary")
		end,
		refreshSummary = function()
			return v6.refetchItem("summary")
		end,
		getAndFetchSummary = function()
			return (v6.getAndFetchItem("summary"))
		end,
		getAccountGeneration = v6.getAccountGeneration,
		getCategory = function(p2)
			return v8.getCachedItem(p2)
		end,
		refreshCategory = function(p2)
			return v8.refetchItem(p2)
		end,
		acknowledge = function(p2)
			local kind = p2.kind
			local universeId = p2.universeId
			local data2 = v8.getCachedItem(kind).data(false)
			local v9

			if data2 == nil then
				v9 = false
			else
				local flag = true

				for k, entry in data2.entries do
					if entry.universeId == universeId then
						v9 = true
						flag = false
						break
					end
				end

				if flag then
					v9 = false
				end
			end

			local unreadAck = data.unreadAck(p2)
			onTerminal(unreadAck.state, function(p3)
				if p3.cleared or v9 then
					v8.refetchItem(p2.kind)
					v6.refetchItem("summary")
				end
			end)
			return unreadAck
		end,
		dispose = function()
			v6.dispose()
			v8.dispose()
		end
	}
end

return createUnreadStore
