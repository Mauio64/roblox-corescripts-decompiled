local parent = script:FindFirstAncestor("RecycledInlineLayout").Parent

local React = require(parent.React)

return React.createContext(false)
