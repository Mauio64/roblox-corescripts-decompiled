local Signals = require("@game/CorePackages/Workspace/Packages/_Workspace/AvatarExperienceSearch/Signals")

local createTrendingSearchQueriesStore = require("@game/CorePackages/Workspace/Packages/_Index/AvatarExperienceSearch/AvatarExperienceSearch/Stores/GetTrendingSearchQueriesStore/createTrendingSearchQueriesStore")

return Signals.createComputed(createTrendingSearchQueriesStore)
