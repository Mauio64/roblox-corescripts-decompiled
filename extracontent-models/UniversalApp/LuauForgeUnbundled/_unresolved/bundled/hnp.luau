local module = require("@luauforge/bundled/hnq")
local module2 = require("@luauforge/bundled/hns")
local module3 = require("@luauforge/bundled/hnw")
require("@luauforge/bundled/hnt")

return {
	Enum = { ProductType = module3 },
	PaymentsProtocol = module,
	PaymentsProtocolConstants = module2,
	Flags = {}
}
