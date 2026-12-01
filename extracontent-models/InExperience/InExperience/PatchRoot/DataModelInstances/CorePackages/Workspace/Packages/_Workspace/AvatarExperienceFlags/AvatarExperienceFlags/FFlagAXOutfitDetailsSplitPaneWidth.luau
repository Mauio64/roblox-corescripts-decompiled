local parent = script:FindFirstAncestor("AvatarExperienceFlags").Parent
local SharedFlags = require(parent.SharedFlags)
local FFlagEnableSplitPane = SharedFlags.FFlagEnableSplitPane

return game:DefineFastFlag("AXOutfitDetailsSplitPaneWidth", false) and FFlagEnableSplitPane
