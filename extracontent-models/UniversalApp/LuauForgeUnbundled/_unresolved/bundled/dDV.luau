local url = require("@luauforge/bundled/dBr").Url

return function(callback)
	return callback(string.format("%supsellcard/type", url.APIS_URL), "GET")
end
