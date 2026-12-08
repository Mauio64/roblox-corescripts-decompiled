local appPage = require("@luauforge/deferred/iks").AppPage
local module = require("@luauforge/deferred/ikv")
local sduiResponseType = module.SduiResponseType
local getSduiApiStore = module.getSduiApiStore

local module2 = require("@luauforge/deferred/iky")

local function fetchSduiLandingPage(p2, p3, p4, p5)
	local sduiLandingPage = module2(p2)

	local spotlight_collection_page = require("@luauforge/deferred/ikz").apppageplatform.spotlightcollection.spotlight_collection_page
	local module3 = require("@luauforge/deferred/ikA")
	local sduiApiStorePostConfigContentType = module.SduiApiStorePostConfigContentType
	local sduiCapabilities = module.SduiCapabilities
	local spotlightCollectionPageRequest = spotlight_collection_page.SpotlightCollectionPageRequest.new({
		spotlight_collection_id = p2,
		session_id = p3,
		client_capabilities = sduiCapabilities.buildClientCapabilities()
	})

	getSduiApiStore().fetchIfNeeded({
		responseType = sduiResponseType.ProtobufJson,
		url = module3(),
		surfaceKey = appPage.SduiLandingPage,
		configKey = sduiLandingPage,
		loadTimer = p4,
		apiProto = spotlight_collection_page.SpotlightCollectionPageResponse,
		postConfig = {
			contentType = sduiApiStorePostConfigContentType.Proto,
			protoMessage = spotlight_collection_page.SpotlightCollectionPageRequest,
			body = spotlightCollectionPageRequest
		}
	}, p5)

	return sduiLandingPage
end

return fetchSduiLandingPage
