local ExpChat = script:FindFirstAncestor("ExpChat")
local parent = ExpChat.Parent

local TextChatService = game:GetService("TextChatService")

local Signals = require(parent.Signals)
local ExpChatShared = require(parent.ExpChatShared)
local FriendsChatTabName = require(parent.FriendsChat.FriendsChatTabName)
local SharedFlags = require(parent.SharedFlags)
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore

local GetChannelTabsStore = require(ExpChat.Stores.GetChannelTabsStore)
local perUserAppStorage = require(ExpChat.Utils.perUserAppStorage)
local isStickyTabRestoreEnabled = require(ExpChat.isStickyTabRestoreEnabled)
require(script.Parent.StickyTabsStore)
local selectTabByType = require(ExpChat.TabNavigation.selectTabByType)
local hasUserSelectedTab = require(ExpChat.mountClientApp.helpers.hasUserSelectedTab)
local StickyTabCounters = require(script.Parent.StickyTabCounters)
local FFlagGlobalTextChatAddPlaySessionField = require(ExpChat.Flags.FFlagGlobalTextChatAddPlaySessionField)

local clone = table.clone(ExpChatShared.Analytics.DefaultStandardizedFields)
table.insert(clone, "addPlaceInstanceId")

if FFlagGlobalTextChatAddPlaySessionField then
	table.insert(clone, "addPlaySessionId")
end

local defineFastInt = game:DefineFastInt("ExpChatStickyTabTimeLimitSeconds", 10)

local StickyTabObserver = {}

local v = nil
local fn = nil
local targetTextChannelChangedConnection = nil
local v2 = nil

local name = nil
local thread = nil

local v3 = nil

local lastTime = 0

local function isCustomChannel(tabName: string): boolean -- 1 equivalent call inferred from this helper
	return tabName ~= "RBXGeneral" and tabName ~= "RBXGlobal" and tabName ~= FriendsChatTabName
end

local function save(selectedTabName: string) -- 3 equivalent calls inferred from this helper
	if not isStickyTabRestoreEnabled() then
		return
	end

	local gameId = game.GameId
	perUserAppStorage.updateEntry("ExpChatStickyTab", function(p)
		if p.tabName == selectedTabName and p.experienceId == gameId then
			return nil
		end

		return { tabName = selectedTabName, experienceId = gameId }
	end)
end

local function getTabType(p: string): string -- 1 equivalent call inferred from this helper
	if p == "RBXGlobal" then
		return "UniverseChat"
	end

	return if p == FriendsChatTabName then "FriendsChat" else "TextChat"
end

local function getAllChannelTabs(object) -- 2 equivalent calls inferred from this helper
	if FFlagExpChatUseChannelTabsStore then
		return GetChannelTabsStore(false).getChannelTabsState(false).allChannelTabs
	end

	return object:getState().ChannelTabs.allChannelTabs
end

local function getSelectedTabName(object) -- 4 equivalent calls inferred from this helper
	if FFlagExpChatUseChannelTabsStore then
		return GetChannelTabsStore(false).getSelectedTabName(false)
	end

	return object:getState().ChannelTabs.selectedTabName
end

local function readStickyTab()
	local entry = perUserAppStorage.getEntry("ExpChatStickyTab")

	if type(entry) ~= "table" then
		return nil
	end

	local tabName = entry.tabName

	if type(tabName) ~= "string" then
		return nil
	end

	local customChannel = isCustomChannel(tabName) -- inferred equivalent call
	return {
		tabName = tabName,
		status = customChannel and entry.experienceId ~= game.GameId and "other_experience" or "pending"
	}
end

local function isStickyTabPending(p: string?): boolean -- 2 equivalent calls inferred from this helper
	return v2 ~= nil and v2.status == "pending" and (p == nil or v2.tabName == p)
end

local function isStickyTabRestored(): boolean -- 5 equivalent calls inferred from this helper
	return v2 ~= nil and (v2.status == "switched" or v2.status == "already_on_tab")
end

local function handleStickyTabEvent(p: string, status)
	StickyTabCounters.reportRestored(p, status)

	v2 = { tabName = p, status = status }

	local v4 = v

	if v4 and isStickyTabRestored() then -- inferred equivalent call
		selectTabByType(function(p2)
			return v4:dispatch(p2)
		end, {
			channelName = p,
			tabType = getTabType(p), -- inferred equivalent call
			shouldReorderTabs = false,
			textChannel = v4:getState().TextChannels.allTextChannels[p]
		})
	end
end

local function reportStabilizedTab(stabilized_tab: string?)
	local v4 = thread

	if v4 == nil then
		return
	end

	thread = nil

	if v4 ~= coroutine.running() then
		task.cancel(v4)
	end

	local channelTabsConfiguration = TextChatService:FindFirstChildOfClass("ChannelTabsConfiguration")
	local v5 = channelTabsConfiguration ~= nil and channelTabsConfiguration.Enabled
	local intended_tab = name and not v5 and "RBXGeneral" or name

	if not intended_tab then
		if v2 and v2.status ~= "other_experience" then
			intended_tab = v2.tabName
		else
			intended_tab = nil
		end
	end

	ExpChatShared.Analytics:TelemetryLogEvent(
		ExpChatShared.Analytics.ExpChatTabStabilizedConfig,
		{ intended_tab = intended_tab, stabilized_tab = stabilized_tab },
		clone
	)
end

local function handleStabilizedTabEvent(stabilized_tab: string?, p: string)
	local v4 = v

	if thread == nil or v4 == nil then
		return
	end

	if p == "timeLimit" then
		reportStabilizedTab(stabilized_tab)
		return
	end

	if stabilized_tab == nil then
		return
	end

	if p == "start" and hasUserSelectedTab(v4) then
		reportStabilizedTab(stabilized_tab)
		return
	end

	if p == "selected" and not isStickyTabRestored() and hasUserSelectedTab(v4) then -- inferred equivalent call
		reportStabilizedTab(v3)
		return
	end

	v3 = stabilized_tab

	if name and stabilized_tab == name then
		reportStabilizedTab(stabilized_tab)
	end
end

local function watchForTabChanges(object)
	if FFlagExpChatUseChannelTabsStore then
		local channelTabsStore = GetChannelTabsStore(false)
		local effect = Signals.createEffect(function(p)
			local selectedTabName = channelTabsStore.getSelectedTabName(p)

			if selectedTabName ~= nil then
				save(selectedTabName) -- inferred equivalent call
				local v4 = v

				if thread ~= nil then
					if not (v4 ~= nil and selectedTabName ~= nil) then
						return
					end

					if isStickyTabRestored() or not hasUserSelectedTab(v4) then -- inferred equivalent call
						v3 = selectedTabName

						if name and selectedTabName == name then
							reportStabilizedTab(selectedTabName)
						end
					else
						reportStabilizedTab(v3)
					end
				end
			end
		end)

		channelTabsStore.setOnChannelTabAdded(function(p)
			StickyTabObserver:goToStickyTab(p)
		end)
		fn = function()
			effect()
			channelTabsStore.setOnChannelTabAdded(nil)
		end
	else
		local changedConnection = object.changed:connect(function(p, p2)
			local selectedTabName = p.ChannelTabs.selectedTabName

			if selectedTabName ~= nil and selectedTabName ~= p2.ChannelTabs.selectedTabName then
				save(selectedTabName) -- inferred equivalent call
				local v4 = v

				if thread ~= nil then
					if not (v4 ~= nil and selectedTabName ~= nil) then
						return
					end

					if isStickyTabRestored() or not hasUserSelectedTab(v4) then -- inferred equivalent call
						v3 = selectedTabName

						if name and selectedTabName == name then
							reportStabilizedTab(selectedTabName)
						end
					else
						reportStabilizedTab(v3)
					end
				end
			end
		end)
		fn = function()
			changedConnection:disconnect()
		end

		local selectedTabName = object:getState().ChannelTabs.selectedTabName

		if selectedTabName ~= nil then
			save(selectedTabName) -- inferred equivalent call
			local v4 = v

			if thread ~= nil then
				if not (v4 ~= nil and selectedTabName ~= nil) then
					return
				end

				if isStickyTabRestored() or not hasUserSelectedTab(v4) then -- inferred equivalent call
					v3 = selectedTabName

					if name and selectedTabName == name then
						reportStabilizedTab(selectedTabName)
					end
				else
					reportStabilizedTab(v3)
				end
			end
		end
	end
end

local function watchForDeveloperDefault()
	local chatInputBarConfiguration = TextChatService:FindFirstChildOfClass("ChatInputBarConfiguration")

	if chatInputBarConfiguration == nil then
		return
	end

	local function onTargetChanged()
		local targetTextChannel = chatInputBarConfiguration.TargetTextChannel

		if
			v2
			and v2 ~= nil
			and v2.status == "pending"
			and targetTextChannel
			and targetTextChannel.Name ~= "RBXGeneral"
			and targetTextChannel.Name ~= v2.tabName
		then
			local v4 = v ~= nil and hasUserSelectedTab(v)

			handleStickyTabEvent(v2.tabName, v4 and "other_tab_pinned" or "developer_default")
		end

		if targetTextChannel and targetTextChannel.Name ~= "RBXGeneral" then
			local v4

			if v == nil then
				v4 = false
			else
				v4 = hasUserSelectedTab(v)
			end

			if not v4 then
				name = targetTextChannel.Name
				local v5 = v
				local v6

				if v5 then
					v6 = getSelectedTabName(v5) -- inferred equivalent call
				end

				local v7 = v

				if thread ~= nil then
					if not (v7 ~= nil and v6 ~= nil) then
						return
					end

					v3 = v6

					if name and v6 == name then
						reportStabilizedTab(v6)
					end
				end
			end
		end
	end

	onTargetChanged()
	targetTextChannelChangedConnection = chatInputBarConfiguration:GetPropertyChangedSignal("TargetTextChannel"):Connect(onTargetChanged)
end

function StickyTabObserver:start(object)
	self:stop()
	v = object
	lastTime = os.clock()
	local v4

	if isStickyTabRestoreEnabled() then
		v4 = readStickyTab()
	end

	v2 = v4

	if isStickyTabRestoreEnabled() then
		local reportStarted = StickyTabCounters.reportStarted
		local v5

		if v2 then
			v5 = v2.tabName
		end

		reportStarted(v5, v2 ~= nil and v2.status == "pending")
	end

	thread = task.delay(defineFastInt, function()
		local selectedTabName = getSelectedTabName(object) -- inferred equivalent call
		local v5 = v

		if thread ~= nil then
			if v5 == nil then
				return
			end

			reportStabilizedTab(selectedTabName)
		end
	end)
	local selectedTabName = getSelectedTabName(object) -- inferred equivalent call
	local v5 = v

	if thread ~= nil and v5 ~= nil and selectedTabName ~= nil then
		if hasUserSelectedTab(v5) then
			reportStabilizedTab(selectedTabName)
		else
			v3 = selectedTabName

			if name and selectedTabName == name then
				reportStabilizedTab(selectedTabName)
			end
		end
	end

	watchForDeveloperDefault()
	watchForTabChanges(object)

	if v2 and v2 ~= nil and v2.status == "pending" then
		self:goToStickyTab(v2.tabName)
	end
end

function StickyTabObserver:goToStickyTab(p: string)
	local v4 = v

	if isStickyTabPending(p) and v4 ~= nil and getAllChannelTabs(v4)[p] then -- inferred equivalent call
		local v5 = defineFastInt < os.clock() - lastTime

		task.defer(function()
			if v == v4 and isStickyTabPending(p) then -- inferred equivalent call
				if not getAllChannelTabs(v4)[p] then -- inferred equivalent call
					handleStickyTabEvent(p, "tab_removed")
					return
				end

				if v5 then
					handleStickyTabEvent(p, "too_late")
					return
				end

				local v6 = getSelectedTabName(v4) == p -- inferred equivalent call

				if v6 or not hasUserSelectedTab(v4) then
					handleStickyTabEvent(p, v6 and "already_on_tab" or "switched")
				else
					handleStickyTabEvent(p, "other_tab_pinned")
				end
			end
		end)
	end
end

function StickyTabObserver:stop()
	v2 = nil
	name = nil
	v3 = nil

	if thread then
		task.cancel(thread)
		thread = nil
	end

	v = nil

	if targetTextChannelChangedConnection then
		targetTextChannelChangedConnection:Disconnect()
		targetTextChannelChangedConnection = nil
	end

	local v4 = fn

	if v4 then
		fn = nil
		v4()
	end
end

return StickyTabObserver
