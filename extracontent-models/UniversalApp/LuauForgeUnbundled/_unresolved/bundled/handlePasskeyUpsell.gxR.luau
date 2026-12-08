local module = require("@luauforge/bundled/gxS")
local passkeyCheck = module.Utils.PasskeyCheck
local cooldownCheck = module.Utils.CooldownCheck
local logger = require("@luauforge/bundled/gxJ").Logger
local linkingProtocol = require("@luauforge/bundled/gyB").LinkingProtocol
local appPage = require("@luauforge/bundled/gyC").AppPage
local module2 = require("@luauforge/bundled/gxK")
require("@luauforge/bundled/gyD")
local module3 = require("@luauforge/bundled/gyE")
local default = module3.CredentialsProtocol.default

local getFIntLuaAppCredentialsProtocolAvailableTimeout = module3.Flags.GetFIntLuaAppCredentialsProtocolAvailableTimeout
local module4 = require("@luauforge/bundled/gyF")
local authPageload = module4.Events.authPageload
local eventStreamConstants = module4.EventStreamConstants
local ixpServiceWrapper = require("@luauforge/bundled/gyG").IXPServiceWrapper
local appBtidLayers = require("@luauforge/bundled/gyH").AppBtidLayers
local fFlagAuthStrictNilGuards = require("@luauforge/bundled/gxL").FFlagAuthStrictNilGuards

local userJustLoggedIn = require("@luauforge/bundled/gxM").Checks.userJustLoggedIn

local function getShouldShowPasskeyUpsell()
	local btidLayerData = ixpServiceWrapper:GetBTIDLayerData(appBtidLayers.LoginLayer)

	if not fFlagAuthStrictNilGuards then
		return assert(btidLayerData).shouldShowPasskeyUpsell
	end

	return btidLayerData ~= nil and btidLayerData.shouldShowPasskeyUpsell
end

local function canRegisterPasskey()
	return default:isAvailable(
		default.CredentialsTypes.FIDO2,
		getFIntLuaAppCredentialsProtocolAvailableTimeout()
	):andThen(function(p2)
		local v5 = eventStreamConstants.State.CredentialsProtocolAvailable

		if not p2.isAvailable then
			v5 = eventStreamConstants.State.CredentialsProtocolNotAvailable
		end

		authPageload(eventStreamConstants.Context.HandlePreHomePageRouting, v5)
		return p2.isAvailable
	end):catch(function(p2): boolean
		logger:warning("Error checking for available credential types. Error: {}", p2)
		return false
	end)
end

local function handlePasskeyUpsell(p2, object, callback)
	local v5 = not (linkingProtocol:getLastLuaURL() == nil) and linkingProtocol:getLastLuaURL() ~= ""

	if v5 then
		logger:info("Skipping passkey upsell due to deep link")
		authPageload(
			eventStreamConstants.Context.HandlePreHomePageRouting,
			eventStreamConstants.State.FilteredByDeepLink
		)
	else
		if userJustLoggedIn(object) then
			return canRegisterPasskey():andThen(function(p3)
				if not p3 then
					logger:info("Skipping passkey upsell due to passkey registration not available")
					return false
				end

				local btidLayerData = ixpServiceWrapper:GetBTIDLayerData(appBtidLayers.LoginLayer)
				local v6

				if fFlagAuthStrictNilGuards then
					v6 = not (btidLayerData == nil) and btidLayerData.shouldShowPasskeyUpsell
				else
					v6 = assert(btidLayerData).shouldShowPasskeyUpsell
				end

				if v6 then
					local v7 = { cooldownCheck(p2, object), (passkeyCheck(p2)) }
					return module2.all(v7):andThen(function(list): boolean
						local item = list[1]
						local item2 = list[2]
						logger:info(
							"Parallel passkey upsell calls completed. HasCooldown: {}, HasPasskey: {}",
							item,
							item2
						)

						if item then
							authPageload(
								eventStreamConstants.Context.HandlePreHomePageRouting,
								eventStreamConstants.State.FilteredByCooldown
							)
						end

						if item2 then
							authPageload(
								eventStreamConstants.Context.HandlePreHomePageRouting,
								eventStreamConstants.State.FilteredByExistingPasskey
							)
						end

						if item or item2 then
							return false
						end

						authPageload(
							eventStreamConstants.Context.HandlePreHomePageRouting,
							eventStreamConstants.State.ShouldSeePasskeyUpsell
						)

						if v6 then
							logger:info("User has no cooldown and no passkey, routing to upsell screen.")
							object:dispatch(callback({
								{
									name = appPage.PasskeyUpsellScreen,
									extraProps = { resetNavigationHistory = callback }
								}
							}))

							return true
						end

						return false
					end, function(p4): boolean
						logger:debug("Error checking for passkey: {}", p4)
						return false
					end)
				end

				authPageload(
					eventStreamConstants.Context.HandlePreHomePageRouting,
					eventStreamConstants.State.FilteredByIXP
				)

				return false
			end)
		end

		logger:info("Skipping passkey upsell due to not just logged in")
		authPageload(
			eventStreamConstants.Context.HandlePreHomePageRouting,
			eventStreamConstants.State.FilteredByCachedLogin
		)
	end

	return module2.resolve(false)
end

return handlePasskeyUpsell
