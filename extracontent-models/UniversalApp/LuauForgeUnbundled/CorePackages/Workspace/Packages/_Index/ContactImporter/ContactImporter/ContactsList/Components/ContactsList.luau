local dependencies = require("@game/CorePackages/Workspace/Packages/_Index/ContactImporter/ContactImporter/dependencies")

local ContactsListContainer = require("@game/CorePackages/Workspace/Packages/_Index/ContactImporter/ContactImporter/ContactsList/Components/ContactsList/ContactsListContainer")

local dash = dependencies.Dash
local roact = dependencies.Roact
local useNavigation = dependencies.useNavigation

function LUAUWEAVE_MODULE_GLOBALS_cDi_ContactsList(options)
	local v5 = useNavigation()
	return roact.createElement(ContactsListContainer, dash.join({ navigation = v5 }, options or {}))
end

return LUAUWEAVE_MODULE_GLOBALS_cDi_ContactsList
