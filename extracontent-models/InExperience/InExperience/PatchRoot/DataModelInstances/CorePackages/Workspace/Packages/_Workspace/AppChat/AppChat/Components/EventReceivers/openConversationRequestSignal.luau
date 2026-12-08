local parent = script:FindFirstAncestor("AppChat").Parent
local AppCommonLib = require(parent.AppCommonLib)
require(parent.SocialCommon)

return (AppCommonLib.Signal.new())
