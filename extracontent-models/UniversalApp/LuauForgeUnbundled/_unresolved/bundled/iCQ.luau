local logger = require("@luauforge/bundled/iCR").Logger

return function(p2)
	return logger:new("ReadAloud." .. p2)
end
