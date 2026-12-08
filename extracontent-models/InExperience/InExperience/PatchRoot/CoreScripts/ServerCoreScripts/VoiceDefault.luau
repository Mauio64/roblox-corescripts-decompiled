local Players = game:GetService("Players")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")
local VoiceChatService = game:GetService("VoiceChatService")
local SoundService = game:GetService("SoundService")
local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local AvatarChatService = game:GetService("AvatarChatService")

local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local GetFFlagAvatarChatServiceEnabled = SharedFlags.GetFFlagAvatarChatServiceEnabled

local defineFastFlag = game:DefineFastFlag("DebugLogVoiceDefault", false)

local defineFastFlag2 = game:DefineFastFlag("VoiceDefaultTagsVoiceChatDevice", false)

local v = game:DefineFastFlag("VoiceDefaultIgnoresDeveloperAudioDeviceInput", false) and defineFastFlag2
local VoiceChatAudioDeviceInput

if defineFastFlag2 then
	VoiceChatAudioDeviceInput = require(CoreGui:WaitForChild("RobloxGui").Modules.Server.VoiceChatAudioDeviceInput)
else
	VoiceChatAudioDeviceInput = nil
end

local SharedFlags2 = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagUseAudioDeviceInputAddedSignal = SharedFlags2.FFlagUseAudioDeviceInputAddedSignal
local engineFeature = game:GetEngineFeature("AudioInstanceAddedApiEnabled")

local SharedFlags3 = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagExpChatDictation = SharedFlags3.FFlagExpChatDictation
local SharedFlags4 = require(CorePackages.Workspace.Packages.SharedFlags)
local engineFeature2 = SharedFlags4.FFlagFaeEnablesVoiceDevice
	and game:GetEngineFeature("AvatarChatServicePlayerClientFeaturesResolved")

local function log(...)
	if defineFastFlag then
		print("[VoiceDefault]", ...)
	end
end

local v2 = {}

for i = 7, 80, 2 do
	v2[i] = (i - 7 - 73) ^ 2 / 5329
end

v2[80] = 0

if GetFFlagAvatarChatServiceEnabled() then
	local success, serverFeaturesAsync = pcall(AvatarChatService.GetServerFeaturesAsync, AvatarChatService)

	if not success then
		log("Failed to get GetServerFeaturesAsync, returning early")
		return
	end

	local isEnabled = AvatarChatService:IsEnabled(serverFeaturesAsync, Enum.AvatarChatServiceFeature.UniverseAudio)
	local isEnabled2 = AvatarChatService:IsEnabled(serverFeaturesAsync, Enum.AvatarChatServiceFeature.PlaceAudio)

	if not (isEnabled and isEnabled2) then
		log("Universe or place not voice enabled, returning early")
		return
	end
end

local v3 = {}
local v4 = {}
local connections = {}

local function upsertDeviceList(p, p2)
	if p ~= nil then
		p[p2] = true
		return p
	end

	local set = {}
	set[p2] = true
	return set
end

local function addEmitterToHead(parent)
	local audioEmitter = Instance.new("AudioEmitter")
	audioEmitter.Parent = parent
	audioEmitter:AddTag("RbxDefaultVoiceEmitter")
	log("Adding emitter", audioEmitter, " to ", parent)

	if VoiceChatService.DefaultDistanceAttenuation == Enum.VoiceChatDistanceAttenuationType.Legacy then
		audioEmitter:SetDistanceAttenuation(v2)
	end

	return audioEmitter
end

local function hookupDeviceInputToEmitter(character, audioDeviceInput) -- 4 equivalent calls inferred from this helper
	local v5 = addEmitterToHead(character)
	log("Hooking input device to emitter", character, audioDeviceInput, v5)
	local wire = Instance.new("Wire")
	wire.Parent = v5
	wire.SourceInstance = audioDeviceInput
	wire.TargetInstance = v5
end

local function untrackDeviceForPlayer(instance, p) -- 2 equivalent calls inferred from this helper
	local v5 = p and v3[p]

	if v5 then
		v5[instance] = nil
	end

	local v6 = v4[instance]

	if not v6 then
		log("Attempting to remove connections from untracked AudioDeviceInput")
		return
	end

	v6.onPlayerChanged:Disconnect()
	v4[instance] = nil
end

local function isIgnoredAudioInput(instance) -- 3 equivalent calls inferred from this helper
	return instance:IsDescendantOf(CoreGui)
end

local function trackDevice(instance)
	if FFlagExpChatDictation and isIgnoredAudioInput(instance) then -- inferred equivalent call
		return
	end

	local player = instance.Player

	if player then
		local v5 = v3[player]

		if v5 == nil then
			v5 = {}
		end

		v5[instance] = true

		v3[player] = v5
	end

	local v5 = player
	v4[instance] = {
		onPlayerChanged = instance:GetPropertyChangedSignal("Player"):Connect(function()
			untrackDeviceForPlayer(instance, v5) -- inferred equivalent call
			v5 = instance.Player
			trackDevice(instance)
		end)
	}
	instance.Destroying:Connect(function()
		untrackDeviceForPlayer(instance, instance.Player) -- inferred equivalent call
	end)
end

local function createAudioDevice(player)
	local success, result = pcall(function()
		return VoiceChatService:IsVoiceEnabledForUserIdAsync(player.UserId)
	end)

	if not success then
		log("Error getting voice enabled status: \"", result, "\"")
	end

	if not (success and result) then
		return
	end

	local audioDeviceInput = Instance.new("AudioDeviceInput")
	audioDeviceInput.Player = player

	if defineFastFlag2 and VoiceChatAudioDeviceInput then
		VoiceChatAudioDeviceInput.tag(audioDeviceInput)
	end

	audioDeviceInput.Parent = player
	audioDeviceInput.Active = false
	trackDevice(audioDeviceInput)

	if player.Character then
		hookupDeviceInputToEmitter(player.Character, audioDeviceInput) -- inferred equivalent call
	end

	connections[player] = player.CharacterAdded:Connect(function(character)
		hookupDeviceInputToEmitter(character, audioDeviceInput) -- inferred equivalent call
	end)
	log("Creating device for ", player.Name)
end

local function createDefaultVoiceDevice(player)
	local connection = connections[player]

	if connection then
		connection:Disconnect()
	end

	local audioDeviceInput = Instance.new("AudioDeviceInput")
	audioDeviceInput.Player = player

	if defineFastFlag2 and VoiceChatAudioDeviceInput then
		VoiceChatAudioDeviceInput.tag(audioDeviceInput)
	end

	audioDeviceInput.Parent = player
	audioDeviceInput.Active = false
	trackDevice(audioDeviceInput)

	if player.Character then
		hookupDeviceInputToEmitter(player.Character, audioDeviceInput) -- inferred equivalent call
	end

	connections[player] = player.CharacterAdded:Connect(function(character)
		hookupDeviceInputToEmitter(character, audioDeviceInput) -- inferred equivalent call
	end)
	log("Creating device for ", player.Name)
end

local function playerHasDevice(p)
	local v5 = v3[p]

	if v and VoiceChatAudioDeviceInput then
		return VoiceChatAudioDeviceInput.hasVoiceChatAudioDeviceInput(v5)
	end

	return v5 ~= nil and next(v5) ~= nil
end

if VoiceChatService.UseNewAudioApi then
	log("Using new Audio API, EnableDefaultVoice: ", VoiceChatService.EnableDefaultVoice)

	if VoiceChatService.EnableDefaultVoice then
		local Players2 = game:GetService("Players")
		local v5 = nil

		if engineFeature2 then
			local createDefaultVoiceDeviceRequester = require(CoreGui:WaitForChild("RobloxGui").Modules.Server.createDefaultVoiceDeviceRequester)
			v5 = createDefaultVoiceDeviceRequester({
				isVoiceEnabledAsync = function(p)
					return VoiceChatService:IsVoiceEnabledForUserIdAsync(p.UserId)
				end,
				playerHasDevice = playerHasDevice,
				isPlayerInGame = function(p): boolean
					return p.Parent == Players
				end,
				createDevice = createDefaultVoiceDevice,
				log = log
			})

			Players2.PlayerAdded:Connect(v5)
		else
			Players2.PlayerAdded:Connect(createAudioDevice)
		end

		Players2.PlayerRemoving:Connect(function(player)
			local v6 = v3[player]
			local connection = connections[player]
			log(player.Name, "removed. Deleting instance", v6)

			if v6 then
				v3[player] = nil
			end

			if connection then
				connection:Disconnect()
			end
		end)

		if engineFeature2 then
			AvatarChatService.PlayerClientFeaturesResolved:Connect(function(p, p2: number)
				local isEnabled = AvatarChatService:IsEnabled(p2, Enum.AvatarChatServiceFeature.UserAudio)
				log("Client features resolved for", p.Name, "UserAudio enabled:", isEnabled)

				if isEnabled then
					v5(p)
				end
			end)
		end

		for _, v6 in Players2:GetPlayers() do
			if engineFeature2 then
				v5(v6)
			else
				createAudioDevice(v6)
			end
		end
	end

	local setUserActive = Instance.new("RemoteEvent")
	setUserActive.Name = "SetUserActive"
	setUserActive.Parent = RobloxReplicatedStorage

	local function onAudioDeviceInputAdded(audioDeviceInput) -- 2 equivalent calls inferred from this helper
		if FFlagExpChatDictation and isIgnoredAudioInput(audioDeviceInput) then -- inferred equivalent call
			return
		end

		audioDeviceInput.Active = false
		trackDevice(audioDeviceInput)
	end

	if FFlagUseAudioDeviceInputAddedSignal then
		SoundService.AudioDeviceInputAdded:Connect(onAudioDeviceInputAdded)
	elseif engineFeature then
		SoundService.AudioInstanceAdded:Connect(function(audioDeviceInput)
			if audioDeviceInput:IsA("AudioDeviceInput") then
				onAudioDeviceInputAdded(audioDeviceInput) -- inferred equivalent call
			end
		end)
	else
		game.DescendantAdded:Connect(function(audioDeviceInput)
			if audioDeviceInput:IsA("AudioDeviceInput") then
				onAudioDeviceInputAdded(audioDeviceInput) -- inferred equivalent call
			end
		end)
	end

	for _, audioDeviceInput in SoundService:GetAudioInstances() do
		if
			not audioDeviceInput:IsA("AudioDeviceInput")
			or FFlagExpChatDictation and isIgnoredAudioInput(audioDeviceInput) -- inferred equivalent call
		then
			continue
		end

		audioDeviceInput.Active = false
		trackDevice(audioDeviceInput)
	end

	setUserActive.OnServerEvent:Connect(function(p, active)
		local v5 = v3[p]

		if not v5 then
			log("Attempting to set Active property for user", p, "without saved AudioDeviceInput")

			return
		end

		log("Setting", p, "to", active)

		for k, _ in v5 do
			k.Active = active
		end
	end)
end
