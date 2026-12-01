local module = require("@luauforge/bundled/gwm")

require("@luauforge/bundled/gws")

return module.createContext({ state = {}, dispatch = nil, parentNavigation = nil })
