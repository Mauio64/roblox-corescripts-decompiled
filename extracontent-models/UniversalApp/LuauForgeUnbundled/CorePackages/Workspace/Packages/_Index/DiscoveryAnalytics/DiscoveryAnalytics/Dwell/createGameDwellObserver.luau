local calculateRowPositionFields = require("@game/CorePackages/Workspace/Packages/_Workspace/DiscoveryAnalytics/UnifiedLogging").calculateRowPositionFields
local DwellTracker = require("@game/CorePackages/Workspace/Packages/_Index/DiscoveryAnalytics/DiscoveryAnalytics/Dwell/DwellTracker")
local GameDwellItem = require("@game/CorePackages/Workspace/Packages/_Index/DiscoveryAnalytics/DiscoveryAnalytics/Dwell/GameDwellItem")
local buildGameDwellEvent = require("@game/CorePackages/Workspace/Packages/_Index/DiscoveryAnalytics/DiscoveryAnalytics/Dwell/buildGameDwellEvent")
local createDeferredDwellSender = require("@game/CorePackages/Workspace/Packages/_Index/DiscoveryAnalytics/DiscoveryAnalytics/Dwell/createDeferredDwellSender")
local sendGameDwellEvent = require("@game/CorePackages/Workspace/Packages/_Index/DiscoveryAnalytics/DiscoveryAnalytics/Events/sendGameDwellEvent")

local fFlagLuaAppSduiGameDwellDeferSend = require("@game/CorePackages/Workspace/Packages/_Workspace/DiscoveryAnalytics/SharedFlags").FFlagLuaAppSduiGameDwellDeferSend

local function itemFromAnalytics(data, p2, data2)
	if type(data2) ~= "table" then
		return nil
	end

	local universeId = tonumber(data2.universeId)

	if not universeId or universeId <= 0 or data2.tileType == "Blank" then
		return nil
	end

	local v5 = calculateRowPositionFields(p2, data.itemsPerRow, data.startRowNumber)
	local topicContentsIndex = tonumber(data2.topicContentsIndex)
	local adFlag = data2.adFlag
	local v6

	if adFlag == true or adFlag == 1 then
		v6 = true
	else
		v6 = type(adFlag) == "string" and (adFlag:lower() == "true" or adFlag:lower() == "t")
	end

	return {
		universeId = universeId,
		cell = p2,
		rank = (not topicContentsIndex or not (topicContentsIndex > 0) or topicContentsIndex % 1 ~= 0) and -1 or topicContentsIndex,
		row = v5.rowInSort,
		rowOnPage = v5.rowOnPage,
		positionInRow = v5.positionInRow,
		componentType = tostring(data2.itemComponentType or data2.componentType or "unknown"),
		adFlag = v6 and 1 or 0,
		adId = not v6 and "0" or tostring(data2.adId or "0")
	}
end

local function createGameDwellObserver(data)
	local v5 = nil

	local function detach(value)
		local v6 = v5

		if not v6 then
			return
		end

		v5 = nil

		for k, connection in v6.connections do
			connection:Disconnect()
		end

		if fFlagLuaAppSduiGameDwellDeferSend and v6.scrollConnection then
			v6.scrollConnection:disconnect()
			v6.scrollConnection = nil
		end

		v6.tracker.close(value or "collectionReplaced")

		if fFlagLuaAppSduiGameDwellDeferSend then
			v6.deferredSender.flushAll()
		end
	end

	local function createTracker(data2, p2, p3)
		local v6 = {
			gameSetTypeId = tostring(data2.collectionId),
			sortPos = tonumber(data2.collectionPosition) or -1,
			collectionComponentType = tostring(data2.collectionComponentType or "unknown"),
			measurementVersion = 1,
			scanDebounceMs = math.floor(p2 * 1000)
		}

		if data.collectionItemSize then
			v6.collectionItemSize = data.collectionItemSize
		end

		local HttpService = game:GetService("HttpService")
		local v7 = {
			now = function()
				return (math.floor(os.clock() * 1000))
			end,
			wallNow = function()
				return DateTime.now().UnixTimestampMillis
			end,
			newUuid = function()
				return HttpService:GenerateGUID(false)
			end,
			getItem = function(p4)
				return itemFromAnalytics(data2, p4, data.getItemData(p4))
			end,
			identity = GameDwellItem.identity,
			sendStarts = 0,
			sendEnds = 0
		}
		local v8

		if fFlagLuaAppSduiGameDwellDeferSend then
			v8 = function(p4)
				p3.enqueue(function()
					sendGameDwellEvent("gameDwellStart", buildGameDwellEvent.starts(v6, p4), data.pageContext)
				end)
			end
		else
			v8 = function(p4)
				sendGameDwellEvent("gameDwellStart", buildGameDwellEvent.starts(v6, p4), data.pageContext)
			end
		end

		v7.sendStarts = v8
		local v9

		if fFlagLuaAppSduiGameDwellDeferSend then
			v9 = function(p4)
				p3.enqueue(function()
					sendGameDwellEvent("gameDwellEnd", buildGameDwellEvent.ends(v6, p4), data.pageContext)
				end)
			end
		else
			v9 = function(p4)
				sendGameDwellEvent("gameDwellEnd", buildGameDwellEvent.ends(v6, p4), data.pageContext)
			end
		end

		v7.sendEnds = v9

		return DwellTracker.new(v7)
	end

	return {
		attach = function(callback, p2)
			detach()
			local collectionData = data.getCollectionData()
			local collectionId = if type(collectionData) == "table" then collectionData.collectionId else nil

			if collectionId == nil or collectionId == -1 then
				return function() end
			end

			local v6 = if fFlagLuaAppSduiGameDwellDeferSend then createDeferredDwellSender() else nil
			local v7 = {
				blocked = {},
				connections = {},
				scrollConnection = 0,
				tracker = 0,
				deferredSender = 0
			}
			local v8 = if fFlagLuaAppSduiGameDwellDeferSend and data.scrollViewPositionChangedSignal then data.scrollViewPositionChangedSignal:connect(v6.recordScrollActivity) else nil
			v7.scrollConnection = v8

			local clone = table.clone(collectionData)
			local v10 = if fFlagLuaAppSduiGameDwellDeferSend then v6 else nil
			v7.tracker = createTracker(clone, p2, v10)

			if not fFlagLuaAppSduiGameDwellDeferSend then
				v6 = nil
			end

			v7.deferredSender = v6

			v5 = v7
			local function boundary(p3, p4)
				if v5 ~= v7 or (v7.blocked[p3] == true) == p4 then
					return
				end

				v7.blocked[p3] = p4 and true or nil

				if p4 then
					v7.tracker.close(p3)

					if fFlagLuaAppSduiGameDwellDeferSend then
						v7.deferredSender.flushAll()
					end
				elseif next(v7.blocked) == nil then
					callback()
				end
			end
			local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
			local ExperienceService = game:GetService("ExperienceService")
			v7.connections = {
				AppLifecycleObserverService.OnHide:Connect(function()
					if v5 == v7 then
						if (v7.blocked.background == true) == true then
							return
						end

						v7.blocked.background = true

						v7.tracker.close("background")

						if fFlagLuaAppSduiGameDwellDeferSend then
							v7.deferredSender.flushAll()
						end
					end
				end),
				AppLifecycleObserverService.OnUnhide:Connect(function()
					if v5 == v7 then
						if (v7.blocked.background == true) == false then
							return
						end

						v7.blocked.background = nil

						if next(v7.blocked) == nil then
							callback()
						end
					end
				end),
				ExperienceService:RegisterForExperienceJoin(function()
					if v5 == v7 then
						if (v7.blocked.experience == true) == true then
							return
						end

						v7.blocked.experience = true

						v7.tracker.close("experience")

						if fFlagLuaAppSduiGameDwellDeferSend then
							v7.deferredSender.flushAll()
						end
					end
				end),
				ExperienceService:RegisterForExperienceLeave(function()
					if v5 == v7 then
						if (v7.blocked.experience == true) == false then
							return
						end

						v7.blocked.experience = nil

						if next(v7.blocked) == nil then
							callback()
						end
					end
				end)
			}

			return function(p3)
				if v5 == v7 then
					detach(p3)
				end
			end
		end,
		sample = function(p2, p3)
			local v6 = v5

			if not v6 then
				return
			end

			if p3 then
				if next(v6.blocked) == nil then
					v6.tracker.sample(p2)
				end
			else
				v6.tracker.close("detectorUnavailable")

				if fFlagLuaAppSduiGameDwellDeferSend then
					v6.deferredSender.flushAll()
				end
			end
		end,
		focusChanged = function(p2)
			local v6 = v5

			if v6 and not p2 then
				v6.tracker.close("navigation")

				if fFlagLuaAppSduiGameDwellDeferSend then
					v6.deferredSender.flushAll()
				end
			end
		end
	}
end

return createGameDwellObserver
