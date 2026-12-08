local parent = script.Parent.Parent
local parent2 = parent.Parent

local Promise = require(parent2.Promise)

local MomentsEligibilityReceived = require(parent.Actions.MomentsEligibilityReceived)
local Constants = require(parent.Constants)

local FFlagCapturesInExpLazyMomentsEligibility = require(parent.Flags.FFlagCapturesInExpLazyMomentsEligibility)
local FFlagCreateMomentsToast = require(parent.Flags.FFlagCreateMomentsToast)
local FFlagMomentsCaptureEndIxpEnabled = require(parent.Flags.FFlagMomentsCaptureEndIxpEnabled)
local Networking = require(parent.App.Networking)

local ContentSharingNetworking = Networking.ContentSharingNetworking
local v

if FFlagCapturesInExpLazyMomentsEligibility then
	v = setmetatable({}, { __mode = "k" })
else
	v = nil
end

return function(p: number)
	return function(object)
		if (FFlagCreateMomentsToast or FFlagMomentsCaptureEndIxpEnabled) and ContentSharingNetworking ~= nil then
			if type(object:getState()[Constants.RoduxKey].MomentsEligibility.byUniverseId[p]) == "boolean" then
				if FFlagCapturesInExpLazyMomentsEligibility then
					return (Promise.resolve())
				end

				return nil
			else
				local selected = FFlagCapturesInExpLazyMomentsEligibility and v[object] and v[object][p]

				if selected then
					return selected
				end

				local v2 = object:dispatch(ContentSharingNetworking.CheckMomentsEligibility.API({
					contentType = "experience",
					experienceId = tostring(p)
				})):andThen(function(p2)
					local responseBody = p2.responseBody
					object:dispatch(MomentsEligibilityReceived(
						p,
						type(responseBody) == "table" and responseBody.isEligible == true
					))
				end):catch(function() end)

				if FFlagCapturesInExpLazyMomentsEligibility then
					local v3 = v[object] or {}
					v[object] = v3
					v3[p] = v2
					v2:finally(function()
						v3[p] = nil
					end)
				end

				if FFlagCapturesInExpLazyMomentsEligibility then
					return v2
				end

				return nil
			end
		elseif FFlagCapturesInExpLazyMomentsEligibility then
			return (Promise.resolve())
		else
			return nil
		end
	end
end
