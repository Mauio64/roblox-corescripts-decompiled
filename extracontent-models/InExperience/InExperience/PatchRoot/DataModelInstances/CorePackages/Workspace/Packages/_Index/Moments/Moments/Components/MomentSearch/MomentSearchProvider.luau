local parent = script:FindFirstAncestor("Moments").Parent
require(parent.MomentsTypes)
local React = require(parent.React)

return React.createContext(nil)
