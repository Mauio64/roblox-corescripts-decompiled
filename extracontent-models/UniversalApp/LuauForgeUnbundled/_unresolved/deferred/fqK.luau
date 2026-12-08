local module = require("@luauforge/deferred/eCI")

local module2 = require("@luauforge/deferred/fqL")

local context = module.createContext(module2.AddFriends)

return {
	Context = context,
	Provider = context.Provider,
	useSchoolsEntrySource = function()
		return module.useContext(context)
	end
}
