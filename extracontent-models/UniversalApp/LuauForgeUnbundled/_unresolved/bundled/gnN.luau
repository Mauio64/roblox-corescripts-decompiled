local module = require("@luauforge/bundled/ecW")

return function(callback)
	return callback(string.format("%sv2/stream-notifications/unread-count", module.NOTIFICATION_URL), "GET")
end
