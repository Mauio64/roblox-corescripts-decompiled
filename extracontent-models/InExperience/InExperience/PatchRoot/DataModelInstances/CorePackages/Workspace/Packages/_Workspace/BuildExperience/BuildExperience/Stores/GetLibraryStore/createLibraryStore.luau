local BuildExperience = script:FindFirstAncestor("BuildExperience")
local parent = BuildExperience.Parent

local Signals = require(parent.Signals)
local SignalsReact = require(parent.SignalsReact)
require(parent.React)
require(BuildExperience.Chat.chatTypes)
local GetPlayButtonStore = require(BuildExperience.Stores.GetPlayButtonStore)

require(BuildExperience.Components.ModelPicker.ModelPickerTypes)

local function createLibraryStore()
	local signal, setIsOpen = Signals.createSignal(false)
	local signal2, setWorldViewportRect = Signals.createSignal(nil)
	local signal3, setWorldChatTop = Signals.createSignal(nil)
	local signal4, setWorldChatLeft = Signals.createSignal(nil)
	local signal5, setWorldCutoutTransitioning = Signals.createSignal(false)
	local signal6, setWorldCameraSettling = Signals.createSignal(false)
	local v = nil

	local signal7, v2 = Signals.createSignal(nil)

	local signal8, v3 = Signals.createSignal(nil)

	local signal9, setChatComposerState = Signals.createSignal(nil)

	local signal10, v4 = Signals.createSignal(nil)

	local signal11, v5 = Signals.createSignal(nil)
	local count = 0

	local function requestFocus(position: Vector3, radius: number, model)
		count += 1
		v2({
			token = count,
			position = position,
			radius = radius,
			model = model,
			isInWorld = not signal(false) or nil
		})
	end

	local function requestAddAllToChat(resources, replacePaths, focusComposer: boolean?) -- 1 equivalent call inferred from this helper
		if #resources == 0 then
			return
		end

		count += 1
		v3({
			token = count,
			action = "Add",
			resources = resources,
			replacePaths = replacePaths,
			focusComposer = focusComposer
		})
	end

	local function requestRemoveAllFromChat(resources)
		if #resources == 0 then
			return
		end

		count += 1
		v3({ token = count, action = "Remove", resources = resources, replacePaths = {} })
	end

	local function requestAddToChat(p, p2: string?, focusComposer: boolean?)
		requestAddAllToChat({ p }, p2 == nil and {} or { p2 }, focusComposer) -- inferred equivalent call
	end

	return {
		getIsOpen = signal,
		getIsChatOpen = GetPlayButtonStore(false).getIsActive,
		useIsOpen = function()
			return SignalsReact.useSignalState(signal)
		end,
		setIsOpen = setIsOpen,
		getFocusRequest = signal7,
		requestFocus = requestFocus,
		clearFocus = function()
			v2(nil)
		end,
		getWorldViewportRect = signal2,
		setWorldViewportRect = setWorldViewportRect,
		getWorldChatTop = signal3,
		setWorldChatTop = setWorldChatTop,
		getWorldChatLeft = signal4,
		setWorldChatLeft = setWorldChatLeft,
		getWorldCutoutTransitioning = signal5,
		setWorldCutoutTransitioning = setWorldCutoutTransitioning,
		getWorldCameraSettling = signal6,
		setWorldCameraSettling = setWorldCameraSettling,
		isWorldItem = function(p)
			return v ~= nil and v(p)
		end,
		setWorldItemResolver = function(p)
			v = p
		end,
		getChatResourceRequest = signal8,
		consumeChatResourceRequest = function(p)
			local v6 = signal8(false)

			if v6 ~= nil and v6.token == p then
				v3(nil)
			end
		end,
		requestAddToChat = requestAddToChat,
		requestRemoveFromChat = function(p)
			requestRemoveAllFromChat({ p })
		end,
		requestAddAllToChat = requestAddAllToChat,
		requestRemoveAllFromChat = requestRemoveAllFromChat,
		getChatComposerState = signal9,
		setChatComposerState = setChatComposerState,
		getPromptFailure = signal10,
		reportPromptFailure = function(errorCode: number?)
			count += 1
			v4({ token = count, errorCode = errorCode })
		end,
		getChipEvent = signal11,
		reportChipEvent = function(kind: string, uris)
			count += 1
			v5({ token = count, kind = kind, uris = uris })
		end
	}
end

return createLibraryStore
