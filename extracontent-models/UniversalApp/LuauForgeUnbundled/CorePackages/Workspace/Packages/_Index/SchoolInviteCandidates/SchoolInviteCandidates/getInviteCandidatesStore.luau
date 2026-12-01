local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/SchoolInviteCandidates/Signals")

local createInviteCandidatesStore = require("@game/CorePackages/Workspace/Packages/_Index/SchoolInviteCandidates/SchoolInviteCandidates/createInviteCandidatesStore")

return Signals.createComputed(createInviteCandidatesStore)
