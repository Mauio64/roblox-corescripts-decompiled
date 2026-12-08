local CorePackages = game:GetService("CorePackages")
local Signals = require(CorePackages.Packages.Signals)
local createIECPublishPromptStore = require(script.createIECPublishPromptStore)

return Signals.createComputed(createIECPublishPromptStore)
