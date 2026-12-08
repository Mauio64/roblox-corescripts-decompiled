local parent = script:FindFirstAncestor("ProfilePlatform").Parent
local SharedFlags = require(parent.SharedFlags)
local FFlagEnableSplitPane = SharedFlags.FFlagEnableSplitPane

return game:DefineFastFlag("ProfileBlockingModalAboveSplitPane", false) and FFlagEnableSplitPane
