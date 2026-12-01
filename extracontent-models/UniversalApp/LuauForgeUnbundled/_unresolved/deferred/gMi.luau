local logging = require("@game/CorePackages/Workspace/Packages/AppCommonLib").Logging
local module = require("@luauforge/bundled/eoJ")
local module2 = require("@luauforge/deferred/gMj")
local module3 = require("@luauforge/bundled/dJD")

return function(p2, value)
	if type(value) ~= "string" then
		error("ApiFetchPrivateServersEnabled thunk expects universeId to be a string")
	end

	return function(object)
		return module2(p2, value):andThen(function(p3)
			local responseBody = p3.responseBody

			if responseBody == nil or responseBody.privateServersEnabled == nil then
				logging.warn("Response from GameGetPrivateServersEnabled is malformed!")
				return module.reject({ HttpError = Enum.HttpError.OK })
			end

			object:dispatch(module3(value, responseBody.privateServersEnabled))
			return module.resolve(p3)
		end)
	end
end
