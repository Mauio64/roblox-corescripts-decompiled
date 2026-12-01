local CorePackages = game:GetService("CorePackages")

local React = require(CorePackages.Packages.React)
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local useSignalState = SignalsReact.useSignalState
local useStore = require("@game/CorePackages/Workspace/Packages/RoactUtils").Hooks.RoactRodux.useStore

require("@luauforge/bundled/dSj")
require("@luauforge/bundled/dWI")
local module = require("@luauforge/deferred/hkU")
local module2 = require("@luauforge/deferred/hkW")
local module3 = require("@luauforge/deferred/hlc")
local module4 = require("@luauforge/deferred/hlf")
local AvatarExperienceCatalog = require("@game/CorePackages/Workspace/Packages/AvatarExperienceCatalog")
local autoplayStage = AvatarExperienceCatalog.Components.loadAnimationAutoplay().AutoplayStage
local animationAutoplayTuning = AvatarExperienceCatalog.Components.loadAnimationAutoplay().AnimationAutoplayTuning
local module6 = require("@luauforge/deferred/hli")
local module7 = require("@luauforge/deferred/hlj")
require("@luauforge/deferred/hkQ")
local module8 = require("@luauforge/deferred/hlg")

local function selectCurrentCharacter(p2)
	local avatarScene = p2.AvatarExperience and p2.AvatarExperience.AvatarScene
	return avatarScene and avatarScene.Character and avatarScene.Character.CurrentCharacter
end

local function useAnimationAutoplayViewModel(data)
	local v5 = module(false)

	local v6 = useStore()
	local v7 = React.useState(v5.newKey)
	local ref = React.useRef(nil)
	local ref2 = React.useRef(nil)
	local ref3 = React.useRef(nil)
	local ref4 = React.useRef(nil)
	local ref5 = React.useRef(nil)
	local state, setState = React.useState(false)
	local state2, setState2 = React.useState(false)
	local state3, setState3 = React.useState(false)

	local v8 = if data.preview then module8(data.preview) else nil
	local v9

	if v8 == nil then
		v9 = false
	else
		v9 = data.isSelected == true and module2.isSelectedTileAutoplayEnabled()
			or not v5.hasPreviewFailed(v8)
	end

	local ref6 = React.useRef(data.preview)
	ref6.current = data.preview

	local v11 = useSignalState((React.useMemo(function()
		return Signals.createComputed(function(p2): boolean
			return v5.getActiveKey(p2) == v7
		end)
	end, { v5, v7 })))

	React.useEffect(function()
		local current = ref.current

		if not v9 or current == nil then
			return nil
		end

		v5.register(v7, current)
		return function()
			v5.unregister(v7)
		end
	end, { v5, v7, v9 })

	React.useEffect(function()
		v5.setSelected(v7, v9 and data.isSelected == true)
	end, { v5, v7, v9, data.isSelected })

	React.useEffect(function()
		local current = ref3.current

		if not v11 or current == nil or ref6.current == nil then
			return nil
		end

		local function startPlayback()
			local current2 = ref6.current
			local v12 = autoplayStage.acquire(current, data.cornerRadius)
			local v13 = module4.start({
				preview = current2,
				pageGroup = data.pageGroup,
				reason = v5.getActiveReason()
			})

			local v14 = nil
			local start = module3.start
			local v15 = {
				session = v12,
				preview = current2,
				context = 0,
				onReady = 0,
				onCycleFinished = 0,
				onStage = 0,
				onFailed = 0,
				onAnimationLengthTimeout = 0
			}

			local state4 = v6:getState()
			local avatarScene = state4.AvatarExperience and state4.AvatarExperience.AvatarScene
			v15.context = {
				currentCharacter = avatarScene and avatarScene.Character and avatarScene.Character.CurrentCharacter
			}
			function v15.onReady()
				setState2(true)

				local current3 = ref2.current

				if current3 then
					v14 = module7(current3, module6.TWEEN_INFO)
				end

				v12.fadeIn(module6.TWEEN_INFO, function()
					setState(true)
					v13.markStage("Revealed")
					v13.finish("Revealed")
				end)
			end

			function v15.onCycleFinished()
				v5.reportPlaybackFinished(v7)
			end
			v15.onStage = v13.markStage
			function v15.onFailed()
				v13.finish("Failed")

				if v8 then
					v5.markPreviewFailed(v8)
				end

				setState3(true)
			end
			v15.onAnimationLengthTimeout = v13.countAnimationLengthTimeout
			local v17 = start(v15)

			ref4.current = v17

			if ref5.current then
				v17.playAsset(ref5.current)
			end

			return function()
				v13.finish("Abandoned")
				ref4.current = nil
				v17.stop()
				v12.release()

				if v14 then
					v14()
				end
			end
		end

		local v12 = nil
		local thread = nil
		local startDelaySeconds = animationAutoplayTuning.startDelaySeconds

		if startDelaySeconds > 0 then
			thread = task.delay(startDelaySeconds, function()
				thread = nil
				v12 = startPlayback()
			end)
		else
			v12 = startPlayback()
		end

		return function()
			if thread then
				task.cancel(thread)
			end

			if v12 then
				v12()
			end

			setState(false)
			setState2(false)
			setState3(false)
		end
	end, { v5, v7, v11, v8, data.cornerRadius, data.pageGroup, v6 })

	local v12 = React.useCallback(function(current)
		ref5.current = current
		local current2 = ref4.current

		if current2 then
			current2.playAsset(current)
		end
	end, {})

	local v13 = React.useCallback(function()
		v5.reportPlaybackFinished(v7)
	end, { v5, v7 })

	local animationPack = data.animationPack
	local v14 = {
		frameRef = ref,
		thumbnailRef = ref2,
		stageHostRef = ref3,
		isActive = v11,
		isShowingPreview = state,
		showAnimationPackStates = animationPack ~= nil and (v11 or animationPack.previewOnAvatar),
		isAnimationPackRunning = 0,
		onAnimationPackStateChanged = 0,
		onAnimationPackCycleFinished = 0
	}

	local v16 = not v11

	if not v16 then
		if state2 then
			v16 = state2
		else
			v16 = if state3 then state3 else not (animationPack == nil) and animationPack.previewOnAvatar
		end
	end

	v14.isAnimationPackRunning = v16

	v14.onAnimationPackStateChanged = v12
	v14.onAnimationPackCycleFinished = v13
	return v14
end

return useAnimationAutoplayViewModel
