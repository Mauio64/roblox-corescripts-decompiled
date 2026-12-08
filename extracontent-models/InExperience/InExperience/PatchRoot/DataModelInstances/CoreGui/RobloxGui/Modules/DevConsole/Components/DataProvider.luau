local CorePackages = game:GetService("CorePackages")

local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)

local Components = script.Parent.Parent.Components
local Constants = require(script.Parent.Parent.Constants)
local LogData = require(Components.Log.LogData)
local ClientMemoryData = require(Components.Memory.ClientMemoryData)
local ServerMemoryData = require(Components.Memory.ServerMemoryData)
local NetworkData = require(Components.Network.NetworkData)
local ServerScriptsData = require(Components.Scripts.ServerScriptsData)
local DataStoresData = require(Components.DataStores.DataStoresData)
local ServerStatsData = require(Components.ServerStats.ServerStatsData)
local ActionBindingsData = require(Components.ActionBindings.ActionBindingsData)
local ServerJobsData = require(Components.ServerJobs.ServerJobsData)
local DebugVisualizationsData = require(Components.DebugVisualizations.DebugVisualizationsData)
local LuauHeapData = require(Components.LuauHeap.LuauHeapData)
local VoiceChatData = require(Components.VoiceChat.VoiceChatData)
local VoiceDebugData = require(Components.VoiceDebug.VoiceDebugData)
local GetFFlagVoiceDebugConsoleV2 = require(Components.VoiceDebug.GetFFlagVoiceDebugConsoleV2)
local DataContext = require(Components.DataContext)

local extended = Roact.Component:extend("DataProvider")

local engineFeature = game:GetEngineFeature(Constants.EngineFeature.VoiceChatDevConsoleTab)
local defineFastFlag = game:DefineFastFlag("DevConsoleStartDataOnMount", false)

function extended.init(object)
	local devConsoleData = {
		ClientLogData = LogData.new(true),
		ServerLogData = LogData.new(false),
		ClientMemoryData = ClientMemoryData.new(),
		ServerMemoryData = ServerMemoryData.new(),
		ClientNetworkData = NetworkData.new(true),
		ServerNetworkData = NetworkData.new(false),
		ServerScriptsData = ServerScriptsData.new(),
		DataStoresData = DataStoresData.new(),
		ServerStatsData = ServerStatsData.new(),
		ActionBindingsData = ActionBindingsData.new(),
		ServerJobsData = ServerJobsData.new(),
		DebugVisualizationsData = DebugVisualizationsData.new(),
		LuauHeapData = LuauHeapData.new(),
		VoiceChatData = 0,
		VoiceDebugData = 0
	}
	local voiceChatData

	if engineFeature and not GetFFlagVoiceDebugConsoleV2() then
		voiceChatData = VoiceChatData.new()
	end

	devConsoleData.VoiceChatData = voiceChatData
	local voiceDebugData

	if GetFFlagVoiceDebugConsoleV2() then
		voiceDebugData = VoiceDebugData.new()
	end

	devConsoleData.VoiceDebugData = voiceDebugData
	object:setState({ DevConsoleData = devConsoleData })
end

function extended.didMount(p)
	p.state.DevConsoleData.ClientLogData:start()
	p.state.DevConsoleData.ClientMemoryData:start()

	if GetFFlagVoiceDebugConsoleV2() then
		p.state.DevConsoleData.VoiceDebugData:start()

		if not p.props.isVisible then
			p.state.DevConsoleData.VoiceDebugData:pausePartyPoll()
		end
	elseif engineFeature then
		p.state.DevConsoleData.VoiceChatData:start()
	end

	if defineFastFlag and p.props.isDeveloperView then
		for _, v in pairs(p.state.DevConsoleData) do
			if not v:isRunning() then
				v:start()
			end
		end
	end
end

function extended.didUpdate(p, p2)
	if GetFFlagVoiceDebugConsoleV2() and p.props.isVisible ~= p2.isVisible then
		local voiceDebugData = p.state.DevConsoleData.VoiceDebugData

		if p.props.isVisible then
			voiceDebugData:resumePartyPoll()
		else
			voiceDebugData:pausePartyPoll()
		end
	end
end

function extended.willUnmount(p)
	if GetFFlagVoiceDebugConsoleV2() then
		p.state.DevConsoleData.VoiceDebugData:stop()
	end
end

function extended.willUpdate(p, p2, _)
	if p2.isDeveloperView and not p.props.isDeveloperView then
		for _, v in pairs(p.state.DevConsoleData) do
			if not v:isRunning() then
				v:start()
			end
		end
	end
end

function extended.render(p)
	return Roact.createElement(
		DataContext.Provider,
		{ value = p.state.DevConsoleData },
		Roact.oneChild(p.props[Roact.Children])
	)
end

local function mapStateToProps(p, _)
	return {
		isDeveloperView = p.MainView.isDeveloperView,
		isVisible = not p.DisplayOptions or p.DisplayOptions.isVisible
	}
end

return RoactRodux.UNSTABLE_connect2(mapStateToProps, nil)(extended)
