local HttpService = game:GetService("HttpService")

local FFlagRoCaptchaTrace = require(script.Parent.FFlagRoCaptchaTrace)

local v = { chunk = true, summary = true }

local function defaultIsPlayer(player)
	return typeof(player) == "Instance" and player:IsA("Player")
end

local function defaultGetUserId(p)
	return p.UserId
end

local function defaultGenerateGuid()
	return HttpService:GenerateGUID(false)
end

local function defaultWarn(p: string)
	warn(p)
end

local function isSuccess(p: number?): boolean -- 2 equivalent calls inferred from this helper
	return p ~= nil and p >= 200 and p < 300
end

local function isRetryable(p: number?): boolean
	return p == nil or p == 429 or p >= 500
end

local function describeFailure(p: number?, flag: boolean) -- 1 equivalent call inferred from this helper
	if flag then
		return "timeout"
	end

	if p then
		return string.format("HTTP %d", p)
	end

	return "no response"
end

local function isInteger(value): boolean -- 2 equivalent calls inferred from this helper
	return type(value) == "number" and value > -1e999 and value < 1e999 and value % 1 == 0
end

local function validateChunk(data)
	if type(data) ~= "table" then
		return nil, "bad_chunk"
	end

	local kind = data.kind

	if type(kind) ~= "string" or not v[kind] then
		return nil, "bad_chunk"
	end

	local index = data.index

	if type(index) ~= "number" then
		return nil, "bad_chunk"
	end

	if not (isInteger(index) and not (index < 0 or index > 40)) then -- inferred equivalent call
		return nil, "bad_chunk"
	end

	local format = data.format

	if type(format) ~= "string" or format == "" then
		return nil, "bad_chunk"
	end

	local version = data.version

	if type(version) ~= "number" then
		return nil, "bad_chunk"
	end

	if not isInteger(version) then -- inferred equivalent call
		return nil, "bad_chunk"
	end

	local payload = data.payload

	if type(payload) ~= "string" or payload == "" then
		return nil, "bad_chunk"
	end

	if #payload > 16384 then
		return nil, "too_large"
	end

	if utf8.len(payload) == nil then
		return nil, "bad_chunk"
	end

	return {
		kind = kind,
		index = index,
		format = format,
		version = version,
		payload = payload
	}, nil
end

return {
	mount = function(data)
		if not FFlagRoCaptchaTrace then
			return nil
		end

		local generateGuid = data.generateGuid or defaultGenerateGuid
		local delay = data.delay or task.delay
		local cancel = data.cancel or task.cancel
		local wait = data.wait or task.wait
		local Warn = data.warn or defaultWarn
		local isPlayer = data.isPlayer or defaultIsPlayer

		local getUserId = data.getUserId or defaultGetUserId

		local v2 = {}

		local v3 = 0

		local function hold(p) -- 2 equivalent calls inferred from this helper
			p.holds += 1
			v3 += 1
		end

		local function release(p) -- 2 equivalent calls inferred from this helper
			p.holds -= 1
			v3 -= 1
		end

		local function sleep(p: number) -- 1 equivalent call inferred from this helper
			local thread = coroutine.running()
			delay(p, function()
				task.spawn(thread)
			end)
			coroutine.yield()
		end

		local function postOnce(p, jsonEncode: string)
			local flag = false
			local v4 = nil
			local v5 = false
			local thread = coroutine.running()

			local function finish(result: number?, flag2: boolean) -- 2 equivalent calls inferred from this helper
				if flag then
					return
				end

				flag = true
				v4 = result
				v5 = flag2

				if coroutine.status(thread) == "suspended" then
					task.spawn(thread)
				end
			end

			hold(p) -- inferred equivalent call
			task.spawn(function()
				local success, result = pcall(data.postTrace, data.traceUrl, jsonEncode)
				release(p) -- inferred equivalent call

				if not success then
					result = nil
				end

				finish(result, false) -- inferred equivalent call
			end)

			if flag then
				return v4, v5
			end

			local v6 = delay(10, function()
				finish(nil, true) -- inferred equivalent call
			end)
			coroutine.yield()

			if v6 and coroutine.status(v6) == "suspended" then
				cancel(v6)
			end

			return v4, v5
		end

		local function onInvoke(p, p2)
			if not isPlayer(p) then
				return { ok = false, reason = "no_session" }
			end

			local v4 = v2[p]

			if not v4 then
				return { ok = false, reason = "no_session" }
			end

			local v5, reason = validateChunk(p2)

			if not v5 then
				return { ok = false, reason = reason }
			end

			if v4.holds > 0 then
				return { ok = false, reason = "busy" }
			end

			if v4.uploadCount >= 41 or v4.attemptCount >= 82 then
				return { ok = false, reason = "rate_limited" }
			end

			local v6 = #v5.payload
			local jsonEncode = HttpService:JSONEncode({
				challengeId = v4.challengeId,
				userId = v4.userId,
				recordingId = v4.recordingId,
				jobId = data.getJobId(),
				placeId = data.getPlaceId(),
				kind = v5.kind,
				index = v5.index,
				format = v5.format,
				version = v5.version,
				payload = v5.payload
			})
			hold(v4) -- inferred equivalent call
			local count = 0
			local reason2 = "http_error"
			local v7, v8

			repeat
				count += 1
				v4.attemptCount += 1
				v7, v8 = postOnce(v4, jsonEncode)
				local v9 = v4.ending and 1 or 2

				if isSuccess(v7) or v7 ~= nil and v7 ~= 429 and not (v7 >= 500) or v9 <= count then -- inferred equivalent call
					break
				end

				if v4.attemptCount >= 82 then
					reason2 = "rate_limited"
					break
				end

				sleep(2 + math.random() * 0.5) -- inferred equivalent call
			until v4.ending

			release(v4) -- inferred equivalent call

			if isSuccess(v7) then -- inferred equivalent call
				v4.uploadCount += 1
				return { ok = true }
			end

			Warn((string.format(
				"[RoCaptcha] trace failed: reason=%s last=%s attempts=%d bytes=%d",
				reason2,
				describeFailure(v7, v8), -- inferred equivalent call
				count,
				v6
			)))
			return { ok = false, reason = reason2 }
		end

		data.bindToClose(function()
			while v3 > 0 do
				wait()
			end
		end)

		local roCaptchaTrace = Instance.new("BindableFunction")
		roCaptchaTrace.Name = "RoCaptchaTrace"
		roCaptchaTrace.OnInvoke = onInvoke

		roCaptchaTrace.Parent = data.ServerStorage
		return {
			startSession = function(p, challengeId: string)
				if v2[p] ~= nil then
					return
				end

				v2[p] = {
					challengeId = challengeId,
					userId = getUserId(p),
					recordingId = generateGuid(),
					uploadCount = 0,
					attemptCount = 0,
					holds = 0,
					ending = false
				}
			end,
			endSession = function(p)
				local v4 = v2[p]

				if v4 and not v4.ending then
					v4.ending = true
					delay(30, function()
						if v2[p] == v4 then
							v2[p] = nil
						end
					end)
				end
			end
		}
	end
}
