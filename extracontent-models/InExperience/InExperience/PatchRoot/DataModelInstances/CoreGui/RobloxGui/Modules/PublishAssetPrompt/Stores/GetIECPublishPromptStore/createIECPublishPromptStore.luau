local CorePackages = game:GetService("CorePackages")
local Signals = require(CorePackages.Packages.Signals)
local SignalsExperimental = require(CorePackages.Packages.SignalsExperimental)

local parent = script.Parent.Parent.Parent
local PromptType = require(parent.PromptType)

local function createIECPublishPromptStore()
	local v = {}
	local signal, v2 = Signals.createSignal(nil)
	local signal2, v3 = Signals.createSignal(nil)
	local signal3, v4 = Signals.createSignal(nil)
	local signal4, v5 = Signals.createSignal(nil)
	local signal5, v6 = Signals.createSignal(nil)
	local signal6, v7 = Signals.createSignal(nil)
	local signal7, v8 = Signals.createSignal(nil)
	local signal8, v9 = Signals.createSignal(nil)
	local signal9, v10 = Signals.createSignal(nil)
	local signal10, v11 = Signals.createSignal(nil)
	local signal11, v12 = Signals.createSignal(nil)
	local signal12, v13 = Signals.createSignal(nil)

	local signal13, v14 = Signals.createSignal(nil)

	local function setPromptInfo(data)
		v2(data.promptType)
		v3(data.guid)
		v4(data.scopes)
		v5(data.assetInstance)
		v6(data.assetType)
		v7(data.accessoryType)
		v8(data.makeupEntries)
		v9(data.humanoidModel)
		v10(data.accessoryInstance)
		v11(data.priceInRobux)
		v12(data.errorMessage)
		v13(data.promptVisible)
	end

	local function openPrompt(p) -- 4 equivalent calls inferred from this helper
		if signal(false) then
			table.insert(v, p)
		else
			SignalsExperimental.batch(function()
				setPromptInfo(p)
			end)
		end
	end

	return {
		getPromptType = signal,
		getGuid = signal2,
		getScopes = signal3,
		getAssetInstance = signal4,
		getAssetType = signal5,
		getAccessoryType = signal6,
		getMakeupEntries = signal7,
		getHumanoidModel = signal8,
		getAccessoryInstance = signal9,
		getPriceInRobux = signal10,
		getErrorMessage = signal11,
		getPromptVisible = signal12,
		getResultModalType = signal13,
		openPublishAssetPrompt = function(accessory, assetType, guid: string, scopes)
			if accessory:IsA("Accessory") then
				local model = Instance.new("Model")
				model.Parent = accessory.Parent
				accessory.Parent = model
				local basePart = accessory:FindFirstChildWhichIsA("BasePart", true)

				if basePart == nil then
					print("Error: accessory to be published does not contain a BasePart")
				else
					model.PrimaryPart = basePart
					accessory = model
				end
			end

			openPrompt({ -- inferred equivalent call
				promptType = PromptType.PublishAssetSingleStep,
				assetInstance = accessory,
				assetType = assetType,
				guid = guid,
				scopes = scopes
			})
		end,
		openPublishAvatarPrompt = function(guid: string, scopes)
			openPrompt({ promptType = PromptType.PublishAvatar, guid = guid, scopes = scopes }) -- inferred equivalent call
		end,
		openPublishAvatarAssetPrompt = function(accessoryType, guid: string, scopes)
			openPrompt({ -- inferred equivalent call
				promptType = PromptType.PublishAvatarAsset,
				accessoryType = accessoryType,
				guid = guid,
				scopes = scopes
			})
		end,
		openPublishMakeupLookPrompt = function(guid: string, scopes, makeupEntries)
			openPrompt({ -- inferred equivalent call
				promptType = PromptType.PublishMakeupLook,
				guid = guid,
				scopes = scopes,
				makeupEntries = makeupEntries
			})
		end,
		closeOpenPrompt = function()
			SignalsExperimental.batch(function()
				if #v ~= 0 then
					setPromptInfo(table.remove(v, 1))

					return
				end

				setPromptInfo({})
				v14(nil)
			end)
		end,
		reset = function()
			SignalsExperimental.batch(function()
				table.clear(v)
				setPromptInfo({})
				v14(nil)
			end)
		end,
		openResultModal = function(p)
			if p ~= nil then
				v14(p)
			end
		end,
		closeResultModal = function()
			v14(nil)
		end,
		setHumanoidModel = function(p)
			if p ~= nil then
				v9(p)
			end
		end,
		setAccessoryInstance = function(p)
			if p ~= nil then
				v10(p)
			end
		end,
		setPriceInRobux = function(p: number?)
			if p ~= nil then
				v11(p)
			end
		end,
		setPromptVisibility = function(flag: boolean?)
			if flag ~= nil then
				v13(flag)
			end
		end,
		openValidationErrorModal = function(p: string?)
			if p ~= nil then
				v12(p)
			end
		end
	}
end

return createIECPublishPromptStore
