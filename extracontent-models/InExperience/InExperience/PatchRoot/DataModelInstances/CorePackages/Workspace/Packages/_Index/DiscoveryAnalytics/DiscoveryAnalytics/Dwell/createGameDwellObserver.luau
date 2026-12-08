local DiscoveryAnalytics = script:FindFirstAncestor("DiscoveryAnalytics")
local parent = DiscoveryAnalytics.Parent
local UnifiedLogging = require(parent.UnifiedLogging)
local calculateRowPositionFields = UnifiedLogging.calculateRowPositionFields
local DwellTracker = require(script.Parent.DwellTracker)
local GameDwellItem = require(script.Parent.GameDwellItem)
local buildGameDwellEvent = require(script.Parent.buildGameDwellEvent)
local createDeferredDwellSender = require(script.Parent.createDeferredDwellSender)
local sendGameDwellEvent = require(DiscoveryAnalytics.Events.sendGameDwellEvent)

local SharedFlags = require(parent.SharedFlags)
local FFlagLuaAppSduiGameDwellDeferSend = SharedFlags.FFlagLuaAppSduiGameDwellDeferSend

local function itemFromAnalytics(data, cell: number, data2)
	if type(data2) ~= "table" then
		return nil
	end

	local universeId = tonumber(data2.universeId)

	if not universeId or universeId <= 0 or data2.tileType == "Blank" then
		return nil
	end

	local v = calculateRowPositionFields(cell, data.itemsPerRow, data.startRowNumber)
	local topicContentsIndex = tonumber(data2.topicContentsIndex)
	local adFlag = data2.adFlag
	local v2

	if adFlag == true or adFlag == 1 then
		v2 = true
	elseif type(adFlag) == "string" then
		v2 = adFlag:lower() == "true" or adFlag:lower() == "t"
	else
		v2 = false
	end

	return {
		universeId = universeId,
		cell = cell,
		rank = (not topicContentsIndex or not (topicContentsIndex > 0) or topicContentsIndex % 1 ~= 0) and -1 or topicContentsIndex,
		row = v.rowInSort,
		rowOnPage = v.rowOnPage,
		positionInRow = v.positionInRow,
		componentType = tostring(data2.itemComponentType or data2.componentType or "unknown"),
		adFlag = v2 and 1 or 0,
		adId = not v2 and "0" or tostring(data2.adId or "0")
	}
end

local function createGameDwellObserver(data)
	local v = nil

	local function detach(value: string?)
		local v2 = v

		if not v2 then
			return
		end

		v = nil

		for _, connection in v2.connections do
			connection:Disconnect()
		end

		if FFlagLuaAppSduiGameDwellDeferSend and v2.scrollConnection then
			v2.scrollConnection:disconnect()
			v2.scrollConnection = nil
		end

		v2.tracker.close(value or "collectionReplaced")

		if FFlagLuaAppSduiGameDwellDeferSend then
			v2.deferredSender.flushAll()
		end
	end

	local function createTracker(clone, p: number, p2)
		local v2 = {
			gameSetTypeId = tostring(clone.collectionId),
			sortPos = tonumber(clone.collectionPosition) or -1,
			collectionComponentType = tostring(clone.collectionComponentType or "unknown"),
			measurementVersion = 1,
			scanDebounceMs = math.floor(p * 1000)
		}

		if data.collectionItemSize then
			v2.collectionItemSize = data.collectionItemSize
		end

		local HttpService = game:GetService("HttpService")
		local v3 = {
			now = function()
				return (math.floor(os.clock() * 1000))
			end,
			wallNow = function()
				return DateTime.now().UnixTimestampMillis
			end,
			newUuid = function()
				return HttpService:GenerateGUID(false)
			end,
			getItem = function(cell)
				return itemFromAnalytics(clone, cell, data.getItemData(cell))
			end,
			identity = GameDwellItem.identity,
			sendStarts = 0,
			sendEnds = 0
		}
		local sendStarts

		if FFlagLuaAppSduiGameDwellDeferSend then
			sendStarts = function(p3)
				p2.enqueue(function()
					sendGameDwellEvent("gameDwellStart", buildGameDwellEvent.starts(v2, p3), data.pageContext)
				end)
			end
		else
			sendStarts = function(p3)
				sendGameDwellEvent("gameDwellStart", buildGameDwellEvent.starts(v2, p3), data.pageContext)
			end
		end

		v3.sendStarts = sendStarts
		local sendEnds

		if FFlagLuaAppSduiGameDwellDeferSend then
			sendEnds = function(p3)
				p2.enqueue(function()
					sendGameDwellEvent("gameDwellEnd", buildGameDwellEvent.ends(v2, p3), data.pageContext)
				end)
			end
		else
			sendEnds = function(p3)
				sendGameDwellEvent("gameDwellEnd", buildGameDwellEvent.ends(v2, p3), data.pageContext)
			end
		end

		v3.sendEnds = sendEnds

		return DwellTracker.new(v3)
	end

	return {
		attach = function(callback, p)
			detach()
			local collectionData = data.getCollectionData()
			local collectionId

			if type(collectionData) == "table" then
				collectionId = collectionData.collectionId
			end

			if collectionId == nil or collectionId == -1 then
				return function() end
			end

			local deferredSender

			if FFlagLuaAppSduiGameDwellDeferSend then
				deferredSender = createDeferredDwellSender()
			end

			local v2 = {
				blocked = {},
				connections = {},
				scrollConnection = 0,
				tracker = 0,
				deferredSender = 0
			}
			local scrollConnection

			if FFlagLuaAppSduiGameDwellDeferSend and data.scrollViewPositionChangedSignal then
				scrollConnection = data.scrollViewPositionChangedSignal:connect(deferredSender.recordScrollActivity)
			end

			v2.scrollConnection = scrollConnection

			local clone = table.clone(collectionData)
			local v3

			if FFlagLuaAppSduiGameDwellDeferSend then
				v3 = deferredSender
			end

			v2.tracker = createTracker(clone, p, v3)

			if not FFlagLuaAppSduiGameDwellDeferSend then
				deferredSender = nil
			end

			v2.deferredSender = deferredSender

			v = v2
			local function boundary(p2: string, flag: boolean)
				if v ~= v2 or (v2.blocked[p2] == true) == flag then
					return
				end

				v2.blocked[p2] = flag and true or nil

				if flag then
					v2.tracker.close(p2)

					if FFlagLuaAppSduiGameDwellDeferSend then
						v2.deferredSender.flushAll()
					end
				elseif next(v2.blocked) == nil then
					callback()
				end
			end
			local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
			local ExperienceService = game:GetService("ExperienceService")
			v2.connections = {
				AppLifecycleObserverService.OnHide:Connect(function()
					if v == v2 then
						if (v2.blocked.background == true) == true then
							return
						end

						v2.blocked.background = true

						v2.tracker.close("background")

						if FFlagLuaAppSduiGameDwellDeferSend then
							v2.deferredSender.flushAll()
						end
					end
				end),
				AppLifecycleObserverService.OnUnhide:Connect(function()
					if v == v2 then
						if (v2.blocked.background == true) == false then
							return
						end

						v2.blocked.background = nil

						if next(v2.blocked) == nil then
							callback()
						end
					end
				end),
				ExperienceService:RegisterForExperienceJoin(function()
					if v == v2 then
						if (v2.blocked.experience == true) == true then
							return
						end

						v2.blocked.experience = true

						v2.tracker.close("experience")

						if FFlagLuaAppSduiGameDwellDeferSend then
							v2.deferredSender.flushAll()
						end
					end
				end),
				ExperienceService:RegisterForExperienceLeave(function()
					if v == v2 then
						if (v2.blocked.experience == true) == false then
							return
						end

						v2.blocked.experience = nil

						if next(v2.blocked) == nil then
							callback()
						end
					end
				end)
			}

			return function(p2: string?)
				if v == v2 then
					detach(p2)
				end
			end
		end,
		sample = function(p, p2)
			local v2 = v

			if not v2 then
				return
			end

			if p2 then
				if next(v2.blocked) == nil then
					v2.tracker.sample(p)
				end
			else
				v2.tracker.close("detectorUnavailable")

				if FFlagLuaAppSduiGameDwellDeferSend then
					v2.deferredSender.flushAll()
				end
			end
		end,
		focusChanged = function(p)
			local v2 = v

			if v2 and not p then
				v2.tracker.close("navigation")

				if FFlagLuaAppSduiGameDwellDeferSend then
					v2.deferredSender.flushAll()
				end
			end
		end
	}
end

return createGameDwellObserver
