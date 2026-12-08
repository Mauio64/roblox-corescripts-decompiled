local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local parent = ProfilePlatform.Parent

local Foundation = require(parent.Foundation)
local SharedFlags = require(parent.SharedFlags)
local FFlagFriendsCallingClientGate_DEV = SharedFlags.FFlagFriendsCallingClientGate_DEV
local FFlagFriendsCallingDebugTraceLua = require(parent.FriendsCalling.FFlagFriendsCallingDebugTraceLua)
local logFriendsCallingTelemetry = require(parent.FriendsCalling.logFriendsCallingTelemetry)
local FriendsCallingTelemetryEvent = require(parent.FriendsCalling.FriendsCallingTelemetryEvent)
local FriendsCallingTelemetryEventType = require(parent.FriendsCalling.FriendsCallingTelemetryEventType)
local FriendsCallingTelemetrySurface = require(parent.FriendsCalling.FriendsCallingTelemetrySurface)
local Loggers = require(parent.Loggers)
local v = Loggers.Logger:new(script.Name)

local ButtonVariant = Foundation.Enums.ButtonVariant

local Enums = require(ProfilePlatform.Common.Enums)
require(ProfilePlatform.Components.CTARow.Types)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = Enums.ProfileTypes

return {
	[Enums.ProfileActions.Call] = FFlagFriendsCallingClientGate_DEV and function(data)
		return {
			text = "Call",
			variant = ButtonVariant.Standard,
			isDisabled = data.isCallButtonDisabled,
			onActivated = {
				[ProfileTypes.User] = function()
					if data.buttonSurface == Enums.ButtonSurface.ContextualMenu then
						data.analytics.fireAnalyticsEvent(EventNames.ContextualMenuButtonCall, {
							buttonSurface = data.buttonSurface
						})
					else
						data.analytics.fireAnalyticsEvent(EventNames.CTAButtonCall, {
							buttonSurface = data.buttonSurface
						})
					end

					local friendsCallingService = data.friendsCallingService or game:GetService("FriendsCallingService")

					if FFlagFriendsCallingDebugTraceLua then
						logFriendsCallingTelemetry(
							FriendsCallingTelemetrySurface.Profile,
							FriendsCallingTelemetryEvent.UserStartCall,
							FriendsCallingTelemetryEventType.UserAction,
							nil,
							{ buttonSurface = data.buttonSurface }
						)
					end

					local success, result = pcall(function()
						friendsCallingService:StartCall({
							participantIds = { (tonumber(data.profileId)) }
						})
					end)

					if not success then
						if FFlagFriendsCallingDebugTraceLua then
							logFriendsCallingTelemetry(
								FriendsCallingTelemetrySurface.Profile,
								FriendsCallingTelemetryEvent.UserStartCallFailed,
								FriendsCallingTelemetryEventType.Error,
								nil,
								{ buttonSurface = data.buttonSurface, error = tostring(result) }
							)
						end

						v:debug("FriendsCallingService:StartCall failed: {}", result)
					end
				end
			}
		}
	end or nil
}
