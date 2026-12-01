local module = require("@luauforge/bundled/hfc")
local module2 = require("@luauforge/bundled/hfe")
local module3 = require("@luauforge/bundled/hfi")
require("@luauforge/bundled/hff")

return {
	Enum = { ProductType = module3 },
	PaymentsProtocol = module,
	PaymentsProtocolConstants = module2,
	Flags = {}
}
