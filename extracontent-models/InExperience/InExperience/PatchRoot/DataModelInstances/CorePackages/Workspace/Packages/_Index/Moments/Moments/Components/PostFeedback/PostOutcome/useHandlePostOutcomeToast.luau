local Moments = script:FindFirstAncestor("Moments")
local parent = Moments.Parent

local React = require(parent.React)
local SharedFlags = require(parent.SharedFlags)
local MomentsGetMomentsUserStore = require(parent.DataHydration.MomentsGetMomentsUserStore)

local getLocalUserId = require(Moments.Utils.getLocalUserId)
local useMomentsTabIsVisible = require(Moments.Hooks.useMomentsTabIsVisible)
local dispatchPostOutcome = require(script.Parent.dispatchPostOutcome)
local findPostOutcomeRecord = require(script.Parent.findPostOutcomeRecord)
local sendrPostOutcomeToast = require(script.Parent.sendrPostOutcomeToast)

local Loggers = require(parent.Loggers)
local v = Loggers.Logger:new("Moments.Upload")

local FFlagMomentsHidePostOutcomeToast = SharedFlags.FFlagMomentsHidePostOutcomeToast

local function useHandlePostOutcomeToast()
	local v2 = useMomentsTabIsVisible()
	React.useEffect(function()
		if v2 then
			return sendrPostOutcomeToast.listen(function(p)
				local parsed = sendrPostOutcomeToast.parse(p)

				if parsed == nil then
					v:debug(
						"event=post_outcome_toast decision=shown reason=no_outcome hasLifecycleData={}",
						(tostring(p.lifecycleData ~= nil))
					)

					return
				end

				local localUserId = getLocalUserId()
				local v3

				if localUserId ~= nil then
					v3 = MomentsGetMomentsUserStore(false).getPendingUserMoments(false)[localUserId]
				end

				local postOutcomeRecord, matchedByCorrelationId = findPostOutcomeRecord(v3 or {}, parsed.correlationId)

				if localUserId == nil or postOutcomeRecord == nil then
					v:debug(
						"event=post_outcome_toast status={} decision=shown reason=unmatched correlationId={}",
						parsed.status,
						parsed.correlationId
					)
				else
					dispatchPostOutcome({
						outcome = parsed,
						record = postOutcomeRecord,
						userId = localUserId,
						matchedByCorrelationId = matchedByCorrelationId,
						hideToast = function()
							if FFlagMomentsHidePostOutcomeToast then
								return sendrPostOutcomeToast.dismiss(p)
							end

							return false
						end
					})
				end
			end)
		end

		return nil
	end, { v2 })
end

return useHandlePostOutcomeToast
