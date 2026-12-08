local DataHydration = script:FindFirstAncestor("DataHydration")
local parent = DataHydration.Parent

local HttpClient = require(parent.HttpClient)
local Promise = require(parent.Promise)
require(parent.Signals)
local createDataCache = require(DataHydration.createDataCache)
local createDataResolver = require(DataHydration.createDataResolver)
require(DataHydration.DataHydrationTypes)
local onTerminal = require(script.Parent.onTerminal)
require(script.Parent.types)

local function createUnreadStore(data)
	local dataResolver = createDataResolver({
		cache = createDataCache(),
		supportsMultiGet = false,
		replaceItems = true,
		fetchFn = function()
			return HttpClient.asPromise(data.unreadSummary())
		end
	})

	local dataResolver2 = createDataResolver({
		cache = createDataCache(),
		supportsMultiGet = false,
		replaceItems = true,
		fetchFn = function(kind: string)
			local entries = {}
			local nextCursorSet = {}
			local function page(cursor: string?)
				return HttpClient.asPromise(data.unreadList({
					kind = kind,
					cursor = cursor,
					limit = 100
				})):andThen(function(p)
					for _, entry in p.entries do
						table.insert(entries, entry)
					end

					local nextCursor = p.nextCursor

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

	local function isListed(kind, universeId: string): boolean -- 1 equivalent call inferred from this helper
		local data2 = dataResolver2.getCachedItem(kind).data(false)

		if data2 == nil then
			return false
		end

		for _, entry in data2.entries do
			if entry.universeId == universeId then
				return true
			end
		end

		return false
	end

	return {
		getSummary = function()
			return dataResolver.getCachedItem("summary")
		end,
		refreshSummary = function()
			return dataResolver.refetchItem("summary")
		end,
		getAndFetchSummary = function()
			return (dataResolver.getAndFetchItem("summary"))
		end,
		getAccountGeneration = dataResolver.getAccountGeneration,
		getCategory = function(p)
			return dataResolver2.getCachedItem(p)
		end,
		refreshCategory = function(p)
			return dataResolver2.refetchItem(p)
		end,
		acknowledge = function(p)
			local v
			v = isListed(p.kind, p.universeId) -- inferred equivalent call
			local unreadAck = data.unreadAck(p)
			onTerminal(unreadAck.state, function(p2)
				if p2.cleared or v then
					dataResolver2.refetchItem(p.kind)
					dataResolver.refetchItem("summary")
				end
			end)
			return unreadAck
		end,
		dispose = function()
			dataResolver.dispose()
			dataResolver2.dispose()
		end
	}
end

return createUnreadStore
