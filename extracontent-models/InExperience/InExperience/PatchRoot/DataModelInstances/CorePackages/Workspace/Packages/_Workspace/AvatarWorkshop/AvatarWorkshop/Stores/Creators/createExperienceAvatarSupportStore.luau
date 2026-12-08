local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local parent = AvatarWorkshop.Parent

local DataHydration = require(parent.DataHydration)
local Signals = require(parent.Signals)
local Http = require(parent.Http)
local Url = Http.Url

local ExperienceAvatarSupportType = require(AvatarWorkshop.Enums.ExperienceAvatarSupportType)

local createSignal = Signals.createSignal
local DataStatus = DataHydration.DataStatus

local v = Url.AVATAR_URL .. "v2/avatar/experience/get-experience-avatar-support"

local v2 = {
	[0] = ExperienceAvatarSupportType.NoSupport,
	[2] = ExperienceAvatarSupportType.FullSupport
}

local v3 = { [1] = Enum.HumanoidRigType.R6, [3] = Enum.HumanoidRigType.R15 }

local v4 = { supportType = ExperienceAvatarSupportType.UnknownSupport, forcedRigType = nil }

local function defaultGetAsyncFullUrl(p: string)
	return HttpRbxApiService:GetAsyncFullUrl(p)
end

local function createExperienceAvatarSupportStore(callback)
	local v5 = callback or defaultGetAsyncFullUrl
	local signal, v6 = createSignal(nil)
	local signal2, v7 = createSignal(DataStatus.NotReady)
	local support = { data = signal, status = signal2 }

	local flag = false

	return {
		getSupport = function()
			return support
		end,
		fetch = function()
			if flag then
				return
			end

			flag = true

			task.spawn(function()
				local success, result = pcall(function()
					return HttpService:JSONDecode(v5(v))
				end)

				if success and type(result) == "table" then
					v6({
						supportType = v2[result.experienceAvatarSupportType] or ExperienceAvatarSupportType.UnknownSupport,
						forcedRigType = v3[result.experienceAvatarType]
					})

					v7(DataStatus.Ready)
				else
					warn("AvatarWorkshop: couldn't load the experience's avatar support:", result)
					v6(v4)
					v7(DataStatus.Failed)
				end
			end)
		end
	}
end

return createExperienceAvatarSupportStore
