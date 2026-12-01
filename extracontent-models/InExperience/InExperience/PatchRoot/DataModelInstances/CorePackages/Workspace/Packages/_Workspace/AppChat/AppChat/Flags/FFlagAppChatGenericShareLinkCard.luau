local AppChat = script:FindFirstAncestor("AppChat")

local FFlagAppChatShareLinkV2Fallbacks = require(AppChat.Flags.FFlagAppChatShareLinkV2Fallbacks)

return game:DefineFastFlag("AppChatGenericShareLinkCard", false) and FFlagAppChatShareLinkV2Fallbacks
