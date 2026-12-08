local TrustedContacts = script:FindFirstAncestor("TrustedContacts")
local parent = TrustedContacts.Parent
local JestConfigs = require(parent.Dev.JestConfigs)

return {
	displayName = "TrustedContacts",
	testMatch = { "**/*.test" },
	setupFilesAfterEnv = {
		JestConfigs.setupFiles.LogHandler,
		JestConfigs.setupFiles.UIBloxInitializer,
		JestConfigs.setupFiles.createPromiseRejectionHandler(),
		TrustedContacts.TestHelpers.NetworkImplHandler,
		JestConfigs.setupFiles.RemoveLeakedScreenGuis,
		JestConfigs.setupFiles.RetryTimes
	}
}
