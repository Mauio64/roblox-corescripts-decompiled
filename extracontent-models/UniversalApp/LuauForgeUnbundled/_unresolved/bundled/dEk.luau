local module = require("@luauforge/bundled/dEl")
local module2 = require("@luauforge/bundled/dEm")
local roactServices = require("@luauforge/bundled/dEn").RoactServices
local messageBus = require("@luauforge/bundled/dEo").MessageBus
local module3 = require("@luauforge/bundled/dEp")
local appLogging = require("@luauforge/bundled/dEq").AppLogging
local appOmniRecommendationsRequest = require("@luauforge/bundled/dEq").AppOmniRecommendationsRequest
local roactNetworking = require("@luauforge/bundled/dEq").RoactNetworking
local hoverTileCoordinator = require("@luauforge/bundled/dEr").HoverTileCoordinator

local module4 = require("@luauforge/bundled/dEs")

local fFlagLuaAppEnableSduiHomePage = require("@luauforge/bundled/dDQ").FFlagLuaAppEnableSduiHomePage
local fFlagResetHoverTileOnGameLeave = require("@luauforge/bundled/dDQ").FFlagResetHoverTileOnGameLeave

local extended = module.PureComponent:extend("OnGameLeaveReceiver")

function extended:init()
	function self.returnedFromGame()
		if fFlagLuaAppEnableSduiHomePage then
			local module5 = require("@luauforge/bundled/dER")
			local v5 = module5.refreshHomePage(module5.HomeConstants.RequestIntent.GameExit, nil, false)

			if v5 then
				v5:catch(function(p2)
					warn("We failed to refresh omni recommendations on game exit!", p2)
				end)
			end
		else
			local networking = self.props.networking
			local omniRecommendationsRequest = self.props.omniRecommendationsRequest
			self.props.fetchDataOnGameExit(
				networking,
				omniRecommendationsRequest,
				self.props.loggingProtocol
			)
		end

		if fFlagResetHoverTileOnGameLeave then
			hoverTileCoordinator.default:reset()
		end
	end

	self.subscriber = messageBus.Subscriber.new()
	self.subscriber:subscribe(
		{
			mid = messageBus.getMessageId("Game", "onGameLeave"),
			validateParams = module3.table
		},
		function(p2)
			self.returnedFromGame()
		end
	)
end

function extended.render(p2) end

local v5 = roactServices.connect({
	networking = roactNetworking,
	omniRecommendationsRequest = appOmniRecommendationsRequest,
	loggingProtocol = appLogging
})(extended)

return module2.connect(nil, function(callback)
	return {
		fetchDataOnGameExit = function(p2, p3, p4)
			callback(module4(p2, p3, p4))
		end
	}
end)(v5)
