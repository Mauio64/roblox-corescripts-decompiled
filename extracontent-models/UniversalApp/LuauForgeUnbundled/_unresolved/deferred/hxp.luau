local module = require("@luauforge/deferred/hxq")
local module2 = require("@luauforge/deferred/hxr")

local appPage = require("@luauforge/deferred/hwY").AppPage
local navigateDown = require("@luauforge/deferred/hxs").Thunks.NavigateDown
local fFlagSignalsNavP3Dispatch = require("@luauforge/deferred/hwu").FFlagSignalsNavP3Dispatch

local navigationCommands = if fFlagSignalsNavP3Dispatch then require("@luauforge/deferred/hxt").NavigationCommands else nil

local fFlagCreateConnectionsHub = require("@luauforge/deferred/hwu").FFlagCreateConnectionsHub

return function(callback)
	return {
		fetchChatSettings = function(p2)
			return callback(module()):andThen(function(p3) end)
		end,
		navigateIntoChat = function(p2)
			callback(module2(p2))
		end,
		navigateToAddFriends = not fFlagCreateConnectionsHub and function()
			local v5 = { name = appPage.AddFriendsPage }

			if fFlagSignalsNavP3Dispatch then
				navigationCommands.down(navigationCommands.fromLegacyPage(v5))
			else
				callback(navigateDown(v5))
			end
		end or nil
	}
end
