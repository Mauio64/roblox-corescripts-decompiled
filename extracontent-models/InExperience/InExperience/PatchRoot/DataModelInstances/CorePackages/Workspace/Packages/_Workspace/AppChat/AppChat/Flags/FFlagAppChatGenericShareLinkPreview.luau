local AppChat = script:FindFirstAncestor("AppChat")

local FFlagAppChatGenericShareLinkCard = require(AppChat.Flags.FFlagAppChatGenericShareLinkCard)

return game:DefineFastFlag("AppChatGenericShareLinkPreview", false) and FFlagAppChatGenericShareLinkCard
