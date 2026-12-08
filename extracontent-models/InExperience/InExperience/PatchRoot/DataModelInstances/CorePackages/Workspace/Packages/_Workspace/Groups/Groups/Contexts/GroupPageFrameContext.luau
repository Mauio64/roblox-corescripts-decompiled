local Groups = script:FindFirstAncestor("Groups")
local parent = Groups.Parent
local React = require(parent.React)

require(Groups.Common.Types)

return React.createContext(nil)
