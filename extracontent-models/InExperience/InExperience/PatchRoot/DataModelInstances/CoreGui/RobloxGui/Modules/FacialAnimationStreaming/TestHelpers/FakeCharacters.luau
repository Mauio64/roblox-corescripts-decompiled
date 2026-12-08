local FakeInstance = require(script.Parent.FakeInstance)
local createFakeSignal = require(script.Parent.createFakeSignal)

local FakeCharacters = {}

function FakeCharacters.createStreamTrack()
	local streamTrack = {
		Priority = nil,
		weight = nil,
		playing = false,
		paused = false,
		destroyed = false,
		stopCount = 0,
		adjustWeightCalls = {}
	}

	function streamTrack:Play(_, weight)
		self.playing = true
		self.weight = weight
	end
	function streamTrack:Stop()
		self.playing = false
		self.stopCount += 1
	end
	function streamTrack:AdjustWeight(weight)
		self.weight = weight
		table.insert(self.adjustWeightCalls, weight)
	end
	function streamTrack:TogglePause(paused)
		self.paused = paused
	end
	function streamTrack:Destroy()
		self.destroyed = true
	end
	return streamTrack
end

function FakeCharacters.createAnimator()
	local animator = FakeInstance.new("Animator")
	animator.loadedTracks = {}
	local function load() -- 2 equivalent calls inferred from this helper
		local streamTrack = FakeCharacters.createStreamTrack()
		table.insert(animator.loadedTracks, streamTrack)
		return streamTrack
	end

	function animator.LoadStreamAnimation(_, _)
		return load() -- inferred equivalent call
	end

	function animator.LoadStreamAnimationV2(_, _, _)
		return load() -- inferred equivalent call
	end

	return animator
end

function FakeCharacters.createHumanoid()
	local humanoid = FakeInstance.new("Humanoid")
	humanoid.EmoteTriggered = createFakeSignal()
	humanoid.Died = createFakeSignal()
	return humanoid
end

function FakeCharacters.createCharacter(options)
	local v = options or {}
	local model = FakeInstance.new("Model", "Character")

	local meshPart = FakeInstance.new("MeshPart", "Head")
	meshPart:setParent(model)
	local faceControls

	if v.faceControls then
		faceControls = FakeInstance.new("FaceControls")
		faceControls:setParent(meshPart)
	end

	local animator = nil
	local humanoid

	if v.humanoid ~= false then
		humanoid = FakeCharacters.createHumanoid()
		humanoid:setParent(model)

		if v.animator ~= false then
			animator = FakeCharacters.createAnimator()
			animator:setParent(humanoid)
		end
	end

	return {
		model = model,
		head = meshPart,
		faceControls = faceControls,
		humanoid = humanoid,
		animator = animator
	}
end

function FakeCharacters.createPlayer(userId, p)
	return {
		UserId = userId,
		Name = p or "Player" .. tostring(userId),
		Character = nil,
		CharacterAdded = createFakeSignal(),
		CharacterRemoving = createFakeSignal(),
		Chatted = createFakeSignal()
	}
end

function FakeCharacters:spawn(p, p2)
	p.model:setParent(p2)
	self.Character = p.model
	self.CharacterAdded:Fire(p.model)
end

function FakeCharacters:despawn()
	local character = self.Character

	if character then
		self.CharacterRemoving:Fire(character)
		self.Character = nil
		character:setParent(nil)
	end
end

function FakeCharacters.createPlayersService()
	local playersService = {
		LocalPlayer = nil,
		_players = {},
		PlayerAdded = createFakeSignal(),
		PlayerRemoving = createFakeSignal()
	}

	function playersService:GetPlayers()
		return table.clone(self._players)
	end

	function playersService:addPlayer(p)
		table.insert(self._players, p)
		self.PlayerAdded:Fire(p)
	end
	function playersService:removePlayer(p)
		self.PlayerRemoving:Fire(p)
		local index = table.find(self._players, p)

		if index then
			table.remove(self._players, index)
		end
	end
	return playersService
end

return FakeCharacters
