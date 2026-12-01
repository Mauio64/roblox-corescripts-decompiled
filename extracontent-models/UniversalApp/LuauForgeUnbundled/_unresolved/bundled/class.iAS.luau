local module = require("@luauforge/bundled/dXd")
local module2 = require("@luauforge/bundled/fLm")
require("@luauforge/bundled/dSj")

require("@game/CorePackages/Workspace/Packages/AvatarExperienceCommon")

local avatarScreen = require("@game/CorePackages/Workspace/Packages/AvatarExperienceNavigation").Enums.AvatarScreen

local AvatarExperienceFlags = require("@game/CorePackages/Workspace/Packages/AvatarExperienceFlags")
local v5 = AvatarExperienceFlags.FIntAXSpawnEffectPlaySeconds
local fIntAXSpawnEffectEmitterFadeSeconds = AvatarExperienceFlags.FIntAXSpawnEffectEmitterFadeSeconds
local fIntAXSpawnEffectPreviewPauseSeconds = AvatarExperienceFlags.FIntAXSpawnEffectPreviewPauseSeconds
local fFlagAXSpawnEffectPlayOnEquip = AvatarExperienceFlags.FFlagAXSpawnEffectPlayOnEquip
local fFlagAXSpawnEffectPlayInMs = AvatarExperienceFlags.FFlagAXSpawnEffectPlayInMs
local fIntAXSpawnEffectPlayMs = AvatarExperienceFlags.FIntAXSpawnEffectPlayMs
local fFlagAXSpawnEffectPageContext = AvatarExperienceFlags.FFlagAXSpawnEffectPageContext
local v6 = not fFlagAXSpawnEffectPlayOnEquip and 0 or fIntAXSpawnEffectPreviewPauseSeconds

if fFlagAXSpawnEffectPlayInMs then
	v5 = fIntAXSpawnEffectPlayMs / 1000
end

local class = {}
class.__index = class

local function getCharacterModel(p2)
	return p2.AvatarExperience.AvatarScene.Character.CurrentCharacter
end

local function getCharacterVersion(p2)
	return p2.AvatarExperience.AvatarScene.Character.CharacterVersion
end

local function isWaitingOnLayeredClothing(p2): boolean
	return p2.AvatarExperience.AvatarScene.Character.WaitingOnLayeredClothingUpdates == true
end

local function getEquippedSpawnEffectId(p2)
	local equippedAssets = p2.AvatarExperience.AvatarEditor.Character.EquippedAssets

	if not equippedAssets then
		return nil
	end

	local _97 = equippedAssets["97"]

	if not _97 then
		return nil
	end

	local v7 = next(_97)

	if v7 then
		return (tostring(v7))
	end

	return nil
end

local function isOnAvatarTab(p2): boolean
	if not p2 then
		return false
	end

	local name = p2.opaque.name
	return name == avatarScreen.AvatarEditor or name == avatarScreen.AvatarSwitcher
end

local function categoryListsSpawnEffects(p2): boolean
	local assetTypeIdStrings = if p2 then p2.AssetTypeIdStrings else nil
	return assetTypeIdStrings ~= nil and table.find(assetTypeIdStrings, "97") ~= nil
end

local function disableEmitters(items)
	for k, emitter in items do
		if emitter:IsA("ParticleEmitter") then
			emitter.Enabled = false
		end

		for i, emitter2 in emitter:GetDescendants() do
			if emitter2:IsA("ParticleEmitter") then
				emitter2.Enabled = false
			end
		end
	end
end

local function destroyInstances(items)
	for k, item in items do
		if item and item.Parent then
			item:Destroy()
		end
	end
end

local function teardownInstances(items)
	disableEmitters(items)
	task.delay(fIntAXSpawnEffectEmitterFadeSeconds, function()
		for k, item in items do
			if item and item.Parent then
				item:Destroy()
			end
		end
	end)
end

function class.playEffect(instance, p2)
	local humanoid = instance:FindFirstChildOfClass("Humanoid")

	if not humanoid then
		return nil, false
	end

	local success, result = pcall(function()
		return humanoid:PlayAvatarEffectAsync(p2)
	end)

	if success then
		return result, false
	end

	warn("[SpawnEffectManager] PlayAvatarEffectAsync failed: " .. tostring(result))
	return nil, true
end

function class.getPageAllowsSpawnEffects(p2, p3)
	if not p3 then
		return false
	end

	local name = p3.opaque.name

	if name == avatarScreen.CatalogSearch or name == avatarScreen.TryOnItem then
		return true
	end

	local categoryInfoFromState = module2.getCategoryInfoFromState(p2, p3)
	local v7

	if categoryInfoFromState == nil then
		v7 = false
	elseif categoryInfoFromState.Id == module.DefaultCatalogCategoryId then
		v7 = true
	else
		local assetTypeIdStrings = if categoryInfoFromState then categoryInfoFromState.AssetTypeIdStrings else nil
		v7 = not (assetTypeIdStrings == nil) and table.find(assetTypeIdStrings, "97") ~= nil
	end

	return v7
end

function class.getPageListsSpawnEffects(p2, p3): boolean
	if not p3 then
		return false
	end

	local categoryInfoFromState = module2.getCategoryInfoFromState(p2, p3)
	local assetTypeIdStrings = if categoryInfoFromState then categoryInfoFromState.AssetTypeIdStrings else nil
	return assetTypeIdStrings ~= nil and table.find(assetTypeIdStrings, "97") ~= nil
end

function class.new(store, avatarRoute)
	local object = setmetatable({}, class)

	object.store = store
	object.connections = {}
	object.previewThread = nil
	object.activeEffectInstances = nil
	object.previewGeneration = 0

	if fFlagAXSpawnEffectPlayOnEquip then
		object.pendingEntryEffectId = nil
		object.paused = false
	end

	if not fFlagAXSpawnEffectPageContext then
		return object
	end

	object.avatarRoute = avatarRoute
	object.loopingEffectId = nil
	object.playOnceEffectId = nil
	object.pendingPlayOnceEffectId = nil
	object.pendingPlayOnceCharacterVersion = nil
	object.started = false

	return object
end

function class:start()
	local changedConnection = self.store.changed:connect(function(p2, p3)
		if fFlagAXSpawnEffectPageContext then
			self:syncToPageContext(p2, p3)
			return
		end

		local spawnEffectPreview = p2.AvatarExperience.AvatarScene.TryOn.SpawnEffectPreview

		if
			spawnEffectPreview ~= p3.AvatarExperience.AvatarScene.TryOn.SpawnEffectPreview
			or spawnEffectPreview
			and p2.AvatarExperience.AvatarScene.Character.CurrentCharacter ~= p3.AvatarExperience.AvatarScene.Character.CurrentCharacter
		then
			if spawnEffectPreview then
				self.pendingEntryEffectId = nil
				self:startPreview(spawnEffectPreview)
			else
				self:stopPreview()
			end
		end

		if fFlagAXSpawnEffectPlayOnEquip and not spawnEffectPreview then
			local equippedAssets = p2.AvatarExperience.AvatarEditor.Character.EquippedAssets
			local v7

			if equippedAssets then
				local _97 = equippedAssets["97"]

				if _97 then
					local v8 = next(_97)

					if v8 then
						v7 = tostring(v8)
					end
				end
			end

			local equippedAssets2 = p3.AvatarExperience.AvatarEditor.Character.EquippedAssets
			local v8

			if equippedAssets2 then
				local _97 = equippedAssets2["97"]

				if _97 then
					local v9 = next(_97)

					if v9 then
						v8 = tostring(v9)
					end
				end
			end

			if v7 == v8 then
				if
					self.pendingEntryEffectId
					and p2.AvatarExperience.AvatarScene.Character.CurrentCharacter
				then
					local pendingEntryEffectId = self.pendingEntryEffectId
					self.pendingEntryEffectId = nil

					if pendingEntryEffectId == v7 then
						self:startPreview(pendingEntryEffectId, true)
					end
				end
			else
				self.pendingEntryEffectId = nil

				if v7 then
					self:startPreview(v7)
				else
					self:stopPreview()
				end
			end
		end
	end)
	table.insert(self.connections, changedConnection)

	local state = self.store:getState()

	if fFlagAXSpawnEffectPageContext then
		self.started = true

		if fFlagAXSpawnEffectPlayOnEquip then
			local equippedAssets = state.AvatarExperience.AvatarEditor.Character.EquippedAssets
			local v7

			if equippedAssets then
				local _97 = equippedAssets["97"]

				if _97 then
					local v8 = next(_97)

					if v8 then
						v7 = tostring(v8)
					end
				end
			end

			self.pendingPlayOnceEffectId = v7
			self.pendingPlayOnceCharacterVersion = state.AvatarExperience.AvatarScene.Character.CharacterVersion
		end

		self:syncToPageContext(state, state)
	else
		local spawnEffectPreview = state.AvatarExperience.AvatarScene.TryOn.SpawnEffectPreview

		if spawnEffectPreview then
			self:startPreview(spawnEffectPreview)
		elseif fFlagAXSpawnEffectPlayOnEquip then
			local equippedAssets = state.AvatarExperience.AvatarEditor.Character.EquippedAssets
			local v7

			if equippedAssets then
				local _97 = equippedAssets["97"]

				if _97 then
					local v8 = next(_97)

					if v8 then
						v7 = tostring(v8)
					end
				end
			end

			self.pendingEntryEffectId = v7
		end
	end
end

function class:getLoopingEffectIdForPage(p2)
	local spawnEffectPreview = p2.AvatarExperience.AvatarScene.TryOn.SpawnEffectPreview

	if spawnEffectPreview then
		if self.getPageAllowsSpawnEffects(p2, self.avatarRoute) then
			return spawnEffectPreview
		end

		return nil
	else
		local v7

		if fFlagAXSpawnEffectPlayOnEquip then
			local equippedAssets = p2.AvatarExperience.AvatarEditor.Character.EquippedAssets

			if equippedAssets then
				local _97 = equippedAssets["97"]

				if _97 then
					local v8 = next(_97)

					if v8 then
						v7 = tostring(v8)
					end
				end
			end
		end

		if v7 and self.getPageListsSpawnEffects(p2, self.avatarRoute) then
			return v7
		end

		return nil
	end
end

function class:syncToPageContext(p2, p3)
	local loopingEffectIdForPage = self:getLoopingEffectIdForPage(p2)

	if loopingEffectIdForPage then
		if
			loopingEffectIdForPage ~= self.loopingEffectId
			or p2.AvatarExperience.AvatarScene.Character.CurrentCharacter ~= p3.AvatarExperience.AvatarScene.Character.CurrentCharacter
		then
			self:startPreview(loopingEffectIdForPage)
		end

		self.pendingPlayOnceEffectId = nil
	else
		if self.loopingEffectId then
			self:stopPreview()
		elseif self.playOnceEffectId then
			local playOnceEffectId = self.playOnceEffectId
			local equippedAssets = p2.AvatarExperience.AvatarEditor.Character.EquippedAssets
			local v7

			if equippedAssets then
				local _97 = equippedAssets["97"]

				if _97 then
					local v8 = next(_97)

					if v8 then
						v7 = tostring(v8)
					end
				end
			end

			if playOnceEffectId ~= v7 then
				self:stopPreview()
			end
		end

		if not fFlagAXSpawnEffectPlayOnEquip then
			return
		end

		local equippedAssets = p2.AvatarExperience.AvatarEditor.Character.EquippedAssets
		local v7

		if equippedAssets then
			local _97 = equippedAssets["97"]

			if _97 then
				local v8 = next(_97)

				if v8 then
					v7 = tostring(v8)
				end
			end
		end

		local avatarRoute = self.avatarRoute
		local v8

		if avatarRoute then
			local name = avatarRoute.opaque.name
			v8 = name == avatarScreen.AvatarEditor or name == avatarScreen.AvatarSwitcher
		else
			v8 = false
		end

		if v8 then
			local equippedAssets2 = p3.AvatarExperience.AvatarEditor.Character.EquippedAssets
			local v9

			if equippedAssets2 then
				local _97 = equippedAssets2["97"]

				if _97 then
					local v10 = next(_97)

					if v10 then
						v9 = tostring(v10)
					end
				end
			end

			if v7 ~= v9 then
				self.pendingPlayOnceEffectId = v7
				self.pendingPlayOnceCharacterVersion = p2.AvatarExperience.AvatarScene.Character.CharacterVersion
				return
			end
		end

		if
			self.pendingPlayOnceEffectId
			and p2.AvatarExperience.AvatarScene.Character.CurrentCharacter
			and p2.AvatarExperience.AvatarScene.Character.CharacterVersion ~= self.pendingPlayOnceCharacterVersion
			and p2.AvatarExperience.AvatarScene.Character.WaitingOnLayeredClothingUpdates ~= true
		then
			local pendingPlayOnceEffectId = self.pendingPlayOnceEffectId
			self.pendingPlayOnceEffectId = nil

			if pendingPlayOnceEffectId == v7 then
				self:startPreview(pendingPlayOnceEffectId, true)
			end
		end
	end
end

function class:updateAvatarRoute(avatarRoute)
	self.avatarRoute = avatarRoute

	if not self.started then
		return
	end

	local state = self.store:getState()
	self:syncToPageContext(state, state)
end

function class:teardownActiveEffect()
	if self.activeEffectInstances then
		local activeEffectInstances = self.activeEffectInstances
		self.activeEffectInstances = nil
		disableEmitters(activeEffectInstances)
		task.delay(fIntAXSpawnEffectEmitterFadeSeconds, function()
			for k, activeEffectInstance in activeEffectInstances do
				if activeEffectInstance and activeEffectInstance.Parent then
					activeEffectInstance:Destroy()
				end
			end
		end)
	end
end

function class:startPreview(p2, p3)
	self:stopPreview()

	if fFlagAXSpawnEffectPageContext then
		self.loopingEffectId = if not p3 then p2 else nil
		self.playOnceEffectId = if p3 then p2 else nil
	end

	local v7 = tonumber(p2)

	if not v7 then
		return
	end

	self.previewGeneration += 1
	local previewGeneration = self.previewGeneration

	self.previewThread = task.spawn(function()
		while previewGeneration == self.previewGeneration do
			local currentCharacter = self.store:getState().AvatarExperience.AvatarScene.Character.CurrentCharacter

			if currentCharacter and not (fFlagAXSpawnEffectPlayOnEquip and self.paused) then
				local v8, v9 = self.playEffect(currentCharacter, v7)

				if previewGeneration == self.previewGeneration then
					if v9 then
						break
					end

					if fFlagAXSpawnEffectPlayOnEquip and self.paused then
						if v8 then
							disableEmitters(v8)
							task.delay(fIntAXSpawnEffectEmitterFadeSeconds, function()
								for k, v10 in v8 do
									if v10 and v10.Parent then
										v10:Destroy()
									end
								end
							end)
						end
					else
						self.activeEffectInstances = v8

						task.wait(v5)

						if previewGeneration ~= self.previewGeneration then
							break
						end

						if v8 and fFlagAXSpawnEffectPlayOnEquip then
							disableEmitters(v8)
							task.delay(fIntAXSpawnEffectEmitterFadeSeconds, function()
								for k, v10 in v8 do
									if v10 and v10.Parent then
										v10:Destroy()
									end
								end
							end)
						elseif v8 then
							disableEmitters(v8)
							task.wait(fIntAXSpawnEffectEmitterFadeSeconds)

							for k, v10 in v8 do
								if v10 and v10.Parent then
									v10:Destroy()
								end
							end
						end

						if previewGeneration ~= self.previewGeneration then
							break
						end

						self.activeEffectInstances = nil

						if p3 then
							break
						end
					end
				else
					if not v8 then
						break
					end

					disableEmitters(v8)
					task.delay(fIntAXSpawnEffectEmitterFadeSeconds, function()
						for k, v10 in v8 do
							if v10 and v10.Parent then
								v10:Destroy()
							end
						end
					end)
					break
				end
			end

			task.wait(v6)
		end
	end)
end

function class:setPaused(paused)
	self.paused = paused

	if paused then
		self:teardownActiveEffect()
	end
end

function class:stopPreview()
	self.previewGeneration += 1

	if fFlagAXSpawnEffectPageContext then
		self.loopingEffectId = nil
		self.playOnceEffectId = nil
	end

	self.previewThread = nil
	self:teardownActiveEffect()
end

function class:stop()
	if fFlagAXSpawnEffectPageContext then
		self.started = false
		self.pendingPlayOnceEffectId = nil
	end

	self:stopPreview()

	for k, connection in self.connections do
		connection:disconnect()
	end

	self.connections = {}
end

function class:onDestroy()
	self:stop()
end

return class
