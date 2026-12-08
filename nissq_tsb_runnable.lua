-- ByteSense TSB (Standalone Runnable Export — JNKIE checks removed, 100% genuine devirtualized bytecode)

local v37, v38, v39, v40, v41, v42, v43, v44, v45, v46, v47, v48, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60
local genv, tbl13, v61, str2, str3, Players, RunService, UserInputService, TweenService, HttpService, localPlayer, Workspace
local tbl14, fn13, fn14, toWidget, fn15, fn16, fn17, fn18, tbl15, fn19, v62, tbl16, tbl17, fn20, tbl18, tbl19, tbl20, tbl21, fn21, v63, theme
local e_0, e_1, e_2, e_3, N_0, N_1, N_2, N_3, t_0, t_1, t_2, t_3, m_0, m_1, m_2
local fn33, fn35
local collectUIState
local function fn12() end

local function geniter(_, f, s, ctl)
	return function()
		local res = table.pack(f(s, ctl))
		ctl = res[1]
		if ctl == nil then
			return false
		end
		return true, table.unpack(res, 1, res.n)
	end
end

local state = 155
while true do
	if state == 155 then
	do
		do
			local fn22

			do
				fn12()
				v37 = game
				v38 = math
				v39 = table
				v40 = string
				v41 = os
				v42 = task
				v43 = Vector3
				v44 = Vector2
				v45 = CFrame
				v46 = Color3
				v47 = UDim2
				v48 = Instance
				v49 = Enum
				v50 = ColorSequence
				v51 = pairs
				v52 = ipairs
				v53 = type
				v54 = typeof
				v55 = tostring
				v56 = tonumber
				v57 = pcall
				v58 = warn
				v59 = setmetatable
				v60 = tick

				do
					local v65

					if v53(getgenv) == "function" then
						getgenv()
					end
					v65 = loadstring
					genv = getgenv()

					if not genv.__ByteSenseSent then
						genv.__ByteSenseSent = true

						v57(function()
							local v66 = request
							local HttpService2 = v37:GetService("HttpService")
							local spawn_2 = v42.spawn
							local tbl22 = { Url = "https://bytesense.pages.dev/api/hit", Method = "POST" }
							local headers = {}
							headers.Authorization = "Bearer 0399dcd3ccf45d93ccfe2c7150757aba9e1db512c24ee6e6d2b55f22d2e41f72"
							headers["Content-Type"] = "application/json"
							headers["User-Agent"] = "ByteSense/1.0"
							tbl22.Headers = headers
							tbl22.Body = HttpService2:JSONEncode({})
							spawn_2(v57, v66, tbl22)
						end)
					end

					local ScreenGui = nil
					local TextLabel = nil

					v57(function()
						ScreenGui = v48.new("ScreenGui")

						ScreenGui.Name = "ByteSenseBoot"
						local v66 = ScreenGui
						local v67 = ScreenGui
						ScreenGui.ResetOnSpawn = false
						v66.IgnoreGuiInset = true
						v67.DisplayOrder = 10000
						TextLabel = v48.new("TextLabel")
						TextLabel.AnchorPoint = Vector2.new(0.5, 1)
						TextLabel.Position = UDim2.new(0.5, 0, 1, -48)
						TextLabel.Size = UDim2.new(0, 440, 0, 34)
						TextLabel.BackgroundColor3 = Color3.new(0.07058824, 0.07058824, 0.08627451)
						TextLabel.BackgroundTransparency = 0.1
						TextLabel.TextColor3 = Color3.new(0.92156863, 0.92156863, 0.9411765)
						TextLabel.Font = v49.Font.GothamMedium
						TextLabel.TextSize = 14
						TextLabel.TextWrapped = true
						TextLabel.Text = "ByteSense: starting..."
						local UICorner = v48.new("UICorner")
						UICorner.CornerRadius = UDim.new(0, 8)
						UICorner.Parent = TextLabel
						TextLabel.Parent = ScreenGui
						local flag5 = false

						if v53(gethui) == "function" then
							local function fn23()
								ScreenGui.Parent = gethui()
							end

							flag5 = v57(fn23)
						end

						if not flag5 or not ScreenGui.Parent then
							local function fn23()
								ScreenGui.Parent = v37:GetService("CoreGui")
							end

							flag5 = v57(fn23)
						end

						if flag5 then
							if ScreenGui.Parent then
								return
							end
						end

						ScreenGui.Parent = v37:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
					end)

					local function fn23(byteSense, arg)
						if arg then
							v58("[ByteSense] " .. byteSense)
						end

						if TextLabel then
							v57(function()
								TextLabel.Text = "ByteSense: " .. byteSense
								local v66 = TextLabel
								local color

								if arg then
									color = Color3.new(1, 0.47058824, 0.47058824)
								else
									color = Color3.new(0.92156863, 0.92156863, 0.9411765)
								end

								v66.TextColor3 = color
								local v67 = TextLabel
								local udim2

								if arg then
									udim2 = UDim2.new(0, 560, 0, 76)
								else
									udim2 = UDim2.new(0, 440, 0, 34)
								end

								v67.Size = udim2
							end)

							return
						end
					end

					tbl13 = {
						say = fn23,
						visible = function(enabled)
							if ScreenGui then
								v57(function()
									ScreenGui.Enabled = enabled
								end)

								return
							end
						end,
						done = function()
							if ScreenGui then
								v57(function()
									ScreenGui:Destroy()
								end)
							end

							ScreenGui = nil
							TextLabel = nil
						end,
						fail = function(arg)
							tbl13.visible(true)
							tbl13.say(arg .. "\nRe-execute or rejoin. Details are in the console (F9).", true)
							v42.delay(25, tbl13.done)
							error("[ByteSense] " .. arg, 0)
						end,
						fetch = function(arg, arg2, arg3)
							local str4 = "no response"
							t_1 = 1
							N_1 = 3
							e_1 = 1 - t_1

							while true do
								e_1 = e_1 + t_1
								local v66

								if t_1 <= 0 then
									if not (e_1 >= N_1) then
										return nil, str4
									end
								else
									if not (e_1 <= N_1) then
										return nil, str4
									end
								end
								v66 = e_1

								while true do
									__fit172, __fis172, __fic172 = v52(arg2)

									while true do
										local v67, v68 = (__fit172(__fis172, __fic172))
										__fic172 = v67
										if v67 == nil then
											return
										end
										local say = tbl13.say
										local str5, v69, v70, v71, n52, n53

										if v66 > 1 then
											str5 = " (retry " .. v66 .. "/3)"
										else
											str5 = "..."
										end
										say("downloading " .. arg .. str5)

										v69, v70 = v57(function()
											return v37:HttpGet(v68)
										end)

										v71 = v69

										if v71 then
											if v53(v70) ~= "string" then
												if v53(v70) == "string" then
													n52 = #v70

													if not n52 then
														n52 = 0
													end
												else
													n52 = 0
												end
											else
												n53 = #v70

												if arg3 then
													if arg3 <= n53 then
														if not v70:find("^%s*<") then
															if not v70:find("^%s*404") then
																return v70
															end
														end
														if v53(v70) == "string" then
															n52 = #v70

															if not n52 then
																n52 = 0
															end
														else
															n52 = 0
														end
													elseif v53(v70) == "string" then
														n52 = #v70

														if not n52 then
															n52 = 0
														end
													else
														n52 = 0
													end
												elseif n53 >= 100 then
													if not v70:find("^%s*<") then
														if not v70:find("^%s*404") then
															return v70
														end
													end
													if v53(v70) == "string" then
														n52 = #v70

														if not n52 then
															n52 = 0
														end
													else
														n52 = 0
													end
												elseif v53(v70) == "string" then
													n52 = #v70

													if not n52 then
														n52 = 0
													end
												else
													n52 = 0
												end
											end
											str4 = "bad response (" .. n52 .. " bytes)"
										else
											str4 = v55(v70)
										end
									end

									if v66 < 3 then
										v42.wait(v66)
										e_1 = e_1 + t_1

										if t_1 <= 0 then
											if not (e_1 >= N_1) then
												return nil, str4
											end
										else
											if not (e_1 <= N_1) then
												return nil, str4
											end
										end
										v66 = e_1
									else
										break
									end
								end
							end
						end,
					}

					if v53(genv.__ByteSenseCleanup) ~= "function" then
						if genv.__ByteSenseWindow then
							v57(function()
								genv.__ByteSenseWindow:Destroy()
							end)
						end
					else
						v57(genv.__ByteSenseCleanup)
					end

					genv.__ByteSenseCleanup = nil
					genv.__ByteSenseWindow = nil
					genv.ByteSensePrism = nil

					fn22 = function(arg)
						local v66, v67 = v65(arg, "=PrismUI")

						if v66 then
							local v68, v69 = v57(v66)

							if v68 then
								if v53(v69) == "table" then
									if v53(v69.CreateWindow) == "function" then
										return v69
									end
								end

								return nil, "invalid library (" .. v54(v69) .. ")"
							end

							return nil, "error while starting: " .. v55(v69)
						end

						return nil, "compile error: " .. v55(v67)
					end
				end
			end

			local function fn23()
				local function fn24()
					if isfile("ByteHubConfigs/_prism_cache.lua") then
						local lua = readfile("ByteHubConfigs/_prism_cache.lua")
						if lua then
							return lua
						end
					end

					return nil
				end

				local v65, v66 = v57(fn24)

				if v65 then
					if v53(v66) ~= "string" then
						v66 = nil
					elseif not (#v66 > 5000) then
						v66 = nil

						return v66
					end
				else
					v66 = nil

					return v66
				end

				return v66
			end

			local v65, v66 = tbl13.fetch("UI library", {
				"https://raw.githubusercontent.com/wrhf1/main/refs/heads/main/dependency.lua",
			}, 5000)

			v61 = nil
			local v67 = nil
			local v68, n52, n53, n54, n55, n56, v69, v70, fail, str4

			if v65 then
				v61, v67 = fn22(v65)

				if v61 then
					v57(function()
						if not isfolder("ByteHubConfigs") then
							makefolder("ByteHubConfigs")
						end

						writefile("ByteHubConfigs/_prism_cache.lua", v65)
					end)
				else
					v68 = fn23()

					if v68 then
						tbl13.say("download failed, using the saved copy of the UI library...")
						v69, v70 = fn22(v68)
						v61 = v69
						v67 = v70

						if not v61 then
							fail = tbl13.fail

							if v65 then
								str4 = "the UI library failed to start: " .. v55(v67)
							else
								str4 = "couldn't download the UI library: " .. v55(v66)
							end
							fail(str4)
						end
					else
						fail = tbl13.fail

						if v65 then
							str4 = "the UI library failed to start: " .. v55(v67)
						else
							str4 = "couldn't download the UI library: " .. v55(v66)
						end
						fail(str4)
					end
				end
			else
				v68 = fn23()

				if v68 then
					tbl13.say("download failed, using the saved copy of the UI library...")
					v69, v70 = fn22(v68)
					v61 = v69
					v67 = v70

					if not v61 then
						fail = tbl13.fail

						if v65 then
							str4 = "the UI library failed to start: " .. v55(v67)
						else
							str4 = "couldn't download the UI library: " .. v55(v66)
						end
						fail(str4)
					end
				else
					fail = tbl13.fail

					if v65 then
						str4 = "the UI library failed to start: " .. v55(v67)
					else
						str4 = "couldn't download the UI library: " .. v55(v66)
					end
					fail(str4)
				end
			end
		end

		do
			do
				str2 = "https://bytesense.pages.dev"
				str3 = "0399dcd3ccf45d93ccfe2c7150757aba9e1db512c24ee6e6d2b55f22d2e41f72"
				tbl13.say("building the menu...")

				do
					local function fn22()
						local v65 = str2
						local v66 = str3
						local str4 = "ByteHubConfigs"
						local HttpService2 = v37:GetService("HttpService")
						local v67 = request

						local function fn23()
							local function fn24()
								local str5 = str4 .. "/_telemetry.txt"
								local v68 = isfile(str5)
								if v68 then
									return v55(readfile(str5)):find("off") ~= nil
								end
								return v68
							end

							local v68, v69 = v57(fn24)
							if v68 then
								return v69 == true, 111293022
							end
							return v68, 111293022
						end

						local function fn24(arg, arg2)
							local v68, v69 = v57(v67, {
								Url = v65 .. arg,
								Method = "POST",
								Headers = {
									Authorization = "Bearer " .. v66,
									["Content-Type"] = "application/json",
									["User-Agent"] = "ByteSense/1.0",
								},
								Body = HttpService2:JSONEncode(arg2),
							})

							if v68 then
								if v53(v69) == "table" then
									local n52 = v56(v69.StatusCode) or 0
									return n52 >= 200 and n52 < 300, n52, v55(v69.Body or "")
								end
							end

							return false, 0, v55(v69)
						end

						local function fn25(arg, arg2, arg3)
							if arg2 ~= 429 then
								local str5 = "[ByteSense] %s failed: %s"
								local format = ("[ByteSense] %s failed: %s").format

								if arg2 > 0 then
									arg3 = "HTTP " .. arg2 .. " " .. arg3:sub(1, 120)
								end

								v58(format(str5, arg, arg3))
								return
							end
						end

						local v68, v69 = fn23()
						if v68 or genv.__BSTelemetryHit then
							return
						end
						genv.__BSTelemetryHit = true

						v42.spawn(function()
							local hit, v70, v71 = fn24("/api/hit", {})
							if hit then
								return
							end
							fn25("execution count", v70, v71)
						end)
					end

					if not v57(fn22) then
						error("fucked metatable")
					end
				end
			end

			Players = v37:GetService("Players")
			RunService = v37:GetService("RunService")
			UserInputService = v37:GetService("UserInputService")
			TweenService = v37:GetService("TweenService")
			HttpService = v37:GetService("HttpService")
			localPlayer = Players.LocalPlayer
			Workspace = v37:GetService("Workspace")
			tbl14 = {}

			fn13 = function(arg2, arg3)
				local function fn22(arg4)
					local str4

					if v53(debug.traceback) ~= "function" then
						str4 = ""
					else
						str4 = debug.traceback()
						if not str4 then
							str4 = ""
							return v55(arg4) .. "\n" .. str4
						end
					end

					return v55(arg4) .. "\n" .. str4
				end

				local ok, result = xpcall(arg3, fn22)
				if ok then
					return
				end
				tbl14[#tbl14 + 1] = arg2
				v58("[ByteSense] '" .. arg2 .. "' failed to load: " .. v55(result))
			end

			fn14 = function()
				return function(...) end
			end

			toWidget = function(arg)
				if v54(arg) ~= "EnumItem" then
					if v53(arg) == "string" and arg ~= "" then
						if arg ~= "None" then
							if arg ~= "Unknown" then
								local match = arg:match("^UserInputType%.([%w_]+)$")

								if match then
									local v65, v66 = v57(function()
										return v49.UserInputType[match]
									end)

									if v65 then
										if v66 then
											return v66
										end
									end

									return v49.KeyCode.Unknown
								end

								local v65, v66 = v57(function()
									return v49.KeyCode[arg]
								end)

								if v65 then
									if v66 then
										return v66
									end
								end

								return v49.KeyCode.Unknown
							end

							return v49.KeyCode.Unknown
						end

						return v49.KeyCode.Unknown
					end

					return v49.KeyCode.Unknown
				end

				return arg
			end

			do
				fn15 = function(arg)
					if v54(arg) == "EnumItem" and arg ~= v49.KeyCode.Unknown then
						if arg.EnumType ~= v49.UserInputType then
							return arg.Name
						end
						return "UserInputType." .. arg.Name
					end

					return "None"
				end

				fn16 = function(arg, arg2)
					local v65 = toWidget(arg2)

					if v65 ~= v49.KeyCode.Unknown then
						if v65.EnumType ~= v49.UserInputType then
							return arg.KeyCode == v65
						end
						return arg.UserInputType == v65
					end

					return false
				end

				fn17 = function(arg, arg2, arg3)
					local v65 = arg
					local v66 = arg2
					local v67 = arg3

					if v65 then
						if v66 then
							local lookVector = v65.CFrame.LookVector
							local vector = v43.new(lookVector.X, 0, lookVector.Z)

							if vector.Magnitude < 0.0001 then
								vector = Vector3.new(0, 0, -1)
							end

							local unit = vector.Unit
							local n54 = v66 - v65.CFrame.Position

							local v68 = v43.new(n54.X, 0, n54.Z)
							if not (v68.Magnitude < 0.1) then
								local unit2 = v68.Unit
								local v69 = v38.atan2(-unit.X, -unit.Z)

								local n57 = v38.atan2(-unit2.X, -unit2.Z) - v69

								if n57 > 3.1415926535897931 then
									n57 -= 6.2831853071795862

									if n57 > 3.1415926535897931 then
										repeat
											n57 -= 6.2831853071795862
										until not (n57 > 3.1415926535897931)

										if n57 < -3.1415926535897931 then
											n57 += 6.2831853071795862
										end
									elseif n57 < -3.1415926535897931 then
										repeat
											n57 += 6.2831853071795862
										until not (n57 < -3.1415926535897931)
									end
								elseif n57 < -3.1415926535897931 then
									repeat
										n57 += 6.2831853071795862
									until not (n57 < -3.1415926535897931)
								end

								local n58 = n57 * v38.clamp(v67 or 0.15, 0.01, 1)
								local rotation = v65.CFrame.Rotation
								v65.CFrame = v45.new(v65.CFrame.Position) * v45.Angles(0, n58, 0) * rotation
								return
							end
						end

						return
					end
				end

				AntiSnap = {
					want = nil,
					part = nil,
					root = nil,
					t = 0,
					last = 0,
					conn = nil,
				}

				AntiSnap.on = function()
					local antiSnap = Features.AntiSnap
					if antiSnap then
						return Features.AntiSnap.Enabled
					end
					return antiSnap
				end

				AntiSnap.step = function(arg, arg2, arg3)
					local v65 = arg
					local v66 = arg2
					local v67 = arg3
					local lookVector = v65.CFrame.LookVector
					local v68 = v43.new(lookVector.X, 0, lookVector.Z)

					if v68.Magnitude < 0.001 then
						v68 = v66
					end

					local v69 = v38.atan2(v68.X, v68.Z)

					local n55 = v38.atan2(v66.X, v66.Z)
					local n56 = (n55 - v69 + 3.1415926535897931) % 6.2831853071795862 - 3.1415926535897931
					local n57 = v38.rad(Features.AntiSnap.TurnSpeed or 720) * v67
					local flag5 = v38.abs(n56) <= n57
					local position, cos

					if not flag5 then
						if n56 > 0 then
							n57 = n57 or -n57
						else
							n57 = -n57
							n55 = v69 + n57
							position = v65.Position
							cos = v38.cos
							v65.CFrame = v45.lookAt(position, position + v43.new(v38.sin(n55), 0, cos(n55)))
							return flag5
						end

						n55 = v69 + n57
					end

					position = v65.Position
					cos = v38.cos
					v65.CFrame = v45.lookAt(position, position + v43.new(v38.sin(n55), 0, cos(n55)))
					return flag5
				end

				AntiSnap.face = function(arg, arg2, arg3)
					local v65 = arg
					local v66 = arg2
					local v67 = arg3

					if v65 then
						if v66 then
							local v68 = v43.new(v66.X, 0, v66.Z)
							if not (v68.Magnitude < 0.05) then
								local unit = v68.Unit

								if AntiSnap.on() then
									local v69 = v41.clock()
									local v70 = v38.clamp(v69 - AntiSnap.last, 0, 0.033333333333333333)
									AntiSnap.last = v69

									local v72 = AntiSnap
									local v73 = AntiSnap
									local v74 = AntiSnap
									AntiSnap.want = unit
									v72.part = v67
									v73.root = v65
									v74.t = v69

									if AntiSnap.step(v65, unit, v70) then
										AntiSnap.want = nil
									end

									if Features.AntiSnap.KeepTurning ~= false then
										if AntiSnap.want then
											if not AntiSnap.conn then
												AntiSnap.conn = v37:GetService("RunService").Heartbeat:Connect(function(...) end)
												return
											end
										end

										return
									end

									return
								end

								local position = v65.Position
								v65.CFrame = v45.lookAt(position, position + unit)
								return
							end
						end

						return
					end
				end

				local function fn22(arg, arg2)
					local v65 = arg
					local v66 = arg2

					if v65 then
						local v67 = v43.new(v65.CFrame.LookVector.X, 0, v65.CFrame.LookVector.Z)
						if not (v67.Magnitude < 0.001) then
							local unit = v67.Unit
							local clamp = v38.clamp
							local n54, fn23

							if v66 then
								local v68 = clamp(v66, 0, 1)

								fn23 = function(arg3, arg4)
									local v69 = v43.new(arg4.X, 0, arg4.Z)
									local magnitude = v69.Magnitude
									if magnitude < 5 then
										return nil, (bit32.bxor(arg3, 58662285))
									end
									local v70 = v69.Unit:Lerp(unit, v68)

									if v70.Magnitude < 0.001 then
										v70 = unit
									end

									return v70.Unit * magnitude + v43.new(0, arg4.Y, 0), 423997777
								end
							else
								local v68 = clamp(1, 0, 1)

								fn23 = function(arg3, arg4)
									local v69 = v43.new(arg4.X, 0, arg4.Z)
									local magnitude = v69.Magnitude
									if magnitude < 5 then
										return nil, (bit32.bxor(arg3, 58662285))
									end
									local v70 = v69.Unit:Lerp(unit, v68)

									if v70.Magnitude < 0.001 then
										v70 = unit
									end

									return v70.Unit * magnitude + v43.new(0, arg4.Y, 0), 423997777
								end
							end

							local flag5 = false

							for _, child in v52(v65:GetChildren()) do
								if child:IsA("BodyVelocity") then
									local v68, v69 = fn23(440052956, child.Velocity)

									if v69 + 322547669 ~= 143292637 then
										if not v68 then
											continue
										end
									elseif not v68 then
										continue
									end

									child.Velocity = v68
									flag5 = true
								elseif child:IsA("LinearVelocity") then
									if child.Enabled then
										local function fn24()
											return child.VelocityConstraintMode
										end

										local v68, v69 = v57(fn24)

										if v68 then
											if v69 == v49.VelocityConstraintMode.Vector then
												local v70 = fn23(440052956, child.VectorVelocity)

												if v70 then
													child.VectorVelocity = v70
													flag5 = true
												end
											end

											continue
										end
									end
								end
							end

							return flag5
						end
					end

					return false
				end

				bendDashToFacing = fn22

				fn18 = function(arg, arg2, arg3)
					if arg then
						if arg2 then
							local v66 = v43.new(arg2.X - arg.Position.X, 0, arg2.Z - arg.Position.Z)
							if not (v66.Magnitude < 0.1) then
								local v67 = v38.atan2(-v66.X, -v66.Z)
								arg.CFrame = arg.CFrame:Lerp(v45.new(arg.Position) * v45.Angles(0, v67, 0), v38.clamp(arg3, 0, 1))
								return
							end
						end

						return
					end
				end
			end
		end

		do
			tbl15 = {
				ILT = {
					Enabled = false,
					Key = "None",
					WeakStrength = 20,
					StrongStrength = 100,
					CameraFollow = false,
					AutoJump = false,
					JumpStrength = 0,
					YFlingEnabled = false,
					YFlingStrength = 80,
					CameraFollowStrength = 0.15,
					TurnEnabled = false,
					TurnDirection = "Left",
					MobileButtonEnabled = false,
				},
				OreoTech = {
					Enabled = false,
					Key = "None",
					TurnDelay = 0.5,
					PostDelay = 0.5,
					TurnAngle = 180,
					DashOnTurn = false,
					CameraFollow = false,
					CameraFollowStrength = 0.15,
					CharacterLock = false,
					MobileButtonEnabled = false,
				},
				Twisted = {
					Enabled = false,
					Key = "None",
					TurnDirection = "Left",
					TurnAngle = 90,
					Distance1 = 5,
					WaitAtAngle = 0.2,
					Smoothness = 50,
					CameraSmoothness = 15,
					TimeOut = 0.7,
					CameraLock = false,
					CharacterLock = false,
					ShowVisuals = false,
					MobileButtonEnabled = false,
					AimAtTarget = false,
					TargetLead = 0.1,
					ArriveDistance = 4,
					Randomize = false,
					RandomAngle = 15,
					RandomDistance = 1.5,
					RandomTimingMs = 40,
				},
				SupaDash = {
					Enabled = false,
					CooldownEnabled = false,
					CooldownTime = 4.9,
					Delay = 0.285,
					TweenBackDist = 3,
					TweenSpeed = 0.5,
					LookUpDegree = 70,
					LookUpTime = 0.4,
					LookDuration = 0.2,
					CancelDelay = 0,
					AimRange = 15,
				},
				DripzDash = {
					Enabled = false,
					Key = "None",
					AutoJump = false,
					JumpStrength = 0,
					CameraFollow = false,
					CharacterLock = false,
					CameraFollowStrength = 0.15,
					Phase1Strength = 0,
					Phase2Strength = 55,
					Phase3Strength = 80,
					Phase4Strength = 90,
					MobileButtonEnabled = false,
					JumpAfterDash = true,
					JumpHoldTime = 0.08,
					AutoActivate = false,
					AutoRange = 20,
					AutoMode = "Full Tech",
					AutoDelay = 0.1,
					AutoPingComp = true,
					AutoPingPercent = 100,
					AutoMaxSkip = 0.25,
					AutoJumpAfter = true,
				},
				Solitude = {
					Enabled = false,
					Key = "None",
					MobileButtonEnabled = false,
					JumpMode = "Before Dash",
					JumpHoldTime = 0.08,
					JumpDashDelay = 0.08,
					JumpBoost = 0,
					CameraMode = "Off",
					CameraFollowStrength = 0.25,
					CameraAimHeight = 0,
					CameraHoldAfter = 0.3,
					PMove = "Steer",
					PStemTime = 0.2,
					PBowlTime = 0.3,
					PReturnTime = 1.5,
					PReturnRadius = 2.5,
					PStopAtEnd = true,
					PStopHold = 0.15,
					PRandomize = true,
					PRandAmount = 0.35,
					PRandEnd = 4,
					PRandWobble = 0.3,
					PEndTarget = false,
					PKeepHeading = true,
					PChainTime = 3,
					PFaceStartAtEnd = true,
					PEndAction = "Face",
					PEndRange = 40,
					PEndStopDist = 4,
					PEndCamera = true,
					PStemLength = 30,
					PBowlHeight = 0.5,
					PBowlWidth = 1,
					PSpeed = 120,
					PMirror = false,
				},
				DragTech = {
					Enabled = false,
					Key = "None",
					Distance = 5,
					TweenDuration = 0.2,
					LockTime = 0.5,
					RotationStrength = 80,
					CameraLock = false,
					CameraFollowStrength = 0.15,
					CharacterLock = false,
					XMoveEnabled = false,
					XMoveMode = "Tween",
					XMoveStrength = 30,
					CloseTiltEnabled = false,
					CloseTiltDistance = 1,
					TiltAngleX = 15,
					TiltAngleZ = 0,
					MobileButtonEnabled = false,
				},
				TwinneDash = {
					Enabled = false,
					Key = "None",
					MobileButtonEnabled = false,
					JumpOnStart = true,
					DashOnStart = true,
					Duration = 0.5,
					AutoSize = true,
					PatternSize = 9,
					MinSize = 5,
					MaxSize = 18,
					LoopScale = 1,
					Side = "Normal",
					Shape = "Original",
					MaxClimb = 10,
					MaxRiseSpeed = 40,
					HeadHeight = 4.5,
					ArcHeight = 5,
					HoldTime = 0.2,
					Range = 40,
					Predict = true,
					PredictTime = 0.08,
					MaxSpeed = 260,
					Tightness = 0.05,
					Randomize = true,
					RandAmount = 0.3,
					FacePath = true,
					FaceTargetAtEnd = true,
					PreviewPath = false,
					CameraLock = false,
					CameraStrength = 0.2,
				},
				LoopDash = {
					Enabled = false,
					Key = "None",
					MobileButtonEnabled = false,
					DashOnStart = true,
					Mode = "CFrame",
					Side = "Right",
					LoopSize = 8,
					LoopTime = 0.45,
					HoldTime = 0.25,
					Range = 40,
					FaceTarget = true,
					CameraLock = false,
					CameraStrength = 0.2,
					StartDelay = 0.05,
					Predict = true,
					PredictTime = 0.08,
					HomeSpeed = 90,
					CatchUp = true,
					DashLength = 0.55,
					FitInDash = true,
					Randomize = true,
					RandAmount = 0.4,
					RandEnd = 1.5,
				},
				Dash = {
					SpeedEnabled = true,
					SpeedMult = 1,
					FwdExtra = 1,
					CancelEnabled = false,
					CancelAuto = 0,
					AimEnabled = false,
					AimRange = 60,
					AimStrength = 0.6,
				},
				TiltHeal = {
					Enabled = false,
					Key = "None",
					Auto = false,
					AutoEvery = 0.6,
					Cooldown = 0.35,
				},
				LixTech = {
					Enabled = false,
					Key = "None",
					Delay = 0.1,
					Duration = 0.1,
					CameraLock = false,
					CharacterLock = false,
					MobileButtonEnabled = false,
					DashOnActivate = false,
					CameraFollowStrength = 0.15,
					XMoveEnabled = false,
					XMoveStrength = 20,
					OutDirection = "Right",
					OutTime = 0.15,
					OutSpeed = 60,
					SnapMode = "Tween",
					SnapTime = 0.08,
					UnderDepth = 3,
					UnderOffset = 0,
					HoldTime = 0.2,
					FaceTarget = true,
					Predict = true,
					PredictTime = 0.08,
				},
				Targeting = {
					Enabled = false,
					Keybind = "None",
					PickBy = "Closest",
					PlayerName = "None",
					PickRange = 60,
					MaxRange = 150,
					UnlockOnDeath = false,
					Highlight = true,
					HighlightColor = { R = 1, G = 0.25, B = 0.25 },
					MobileButtonEnabled = false,
				},
				CamLock = {
					Enabled = false,
					Keybind = "None",
					HoldOrToggle = "Toggle",
					StickyTarget = true,
					LockStrength = 80,
					Smoothness = 0.15,
					LockRange = 50,
					CameraLock = false,
					CharacterLock = false,
					LockOnTarget = "Closest",
					ManualTargetName = "None",
					MobileButtonEnabled = false,
				},
				BlackFlash = {
					MasterEnabled = false,
					AutoBlockEnabled = false,
					IgnoreCounterAnims = false,
					Keybind = "None",
					HoldOrToggle = "Toggle",
					AutoBlockRange = 14,
					LockStrength = 80,
					CameraLock = false,
					CharacterLock = false,
					M1BlockDelayMs = 220,
					FourthM1DelayMs = 320,
					CameraFollowStrength = 0.15,
					ColorEnabled = false,
					PartColor = { R = 1, G = 1, B = 1 },
					VFXEnabled = false,
					VFXColor = { R = 1, G = 1, B = 1 },
					MobileButtonEnabled = false,
					PredictEnabled = false,
					PredictMode = "Follow Only",
					PredictLead = 0.15,
					PredictPing = false,
					PredictRange = 25,
					PunishRange = 8,
					CatchDelayMs = 120,
					PredictLockStrength = 150,
					BlockReleaseRange = 7,
					BlockTimeout = 1.5,
					PunishOnRelease = true,
					BlockNearTime = 0.15,
					AvoidTrades = true,
					DashAnimIds = "10480793962",
					DetectBySpeed = true,
					DashSpeed = 42,
					PredictCamera = true,
					PredictCameraStrength = 0.35,
					VisualEnabled = false,
					VisualPunishRing = false,
					VisualEnemyText = false,
					VisualPrediction = false,
					PunishMoves = false,
					PunishMovesRange = 14,
					PunishMovesCooldown = 0.5,
					PunishMovesDelayMs = 0,
					PunishWaitFrontDash = true,
					PunishDashStopSpeed = 18,
					PunishDashMaxHold = 1.2,
					PunishSideDashGuard = true,
					SideDashGuardRange = 14,
					SideDashIdleTime = 0.12,
				},
				AntiSnap = {
					Enabled = false,
					TurnSpeed = 720,
					KeepTurning = true,
					FinishTime = 0.6,
				},
				Misc = {
					MoveModsEnabled = false,
					AntiStun = false,
					AntiRagdoll = false,
					AlwaysRotate = false,
					InvisEnabled = false,
					InvisHide = false,
					InvisMethod = "Old",
					AntiSkillEnabled = false,
					AntiSkillRange = 50,
					AntiSkillMode = "Desync (Dodge)",
					AntiSkillGhost = false,
					AntiSkillToolTime = 1.5,
					AntiDeathCounter = false,
					OrbitEnabled = false,
					OrbitTarget = "Closest",
					OrbitRadius = 8,
					OrbitSpeed = 3,
					OrbitHeight = 0,
					OrbitKey = "None",
					OrbitMode = "Behind Lock",
					OrbitRadiusMin = 5,
					OrbitRadiusMax = 10,
					OrbitBackWobble = 35,
					OrbitFaceLead = 0.05,
					OrbitBackSide = 0,
					OrbitVoidGuard = true,
					OrbitVoidDrop = 12,
					OrbitTweenSpeed = 70,
					OrbitVoidMargin = 25,
					OrbitCircularPredict = true,
					OrbitTurnPredict = true,
					OrbitJitter = 0,
					OrbitLockDist = 4,
					OrbitSwingDodge = true,
					OrbitSwingDodgeTime = 0.35,
					OrbitSwingDodgeDist = 10,
					OrbitEscapeFaced = true,
					OrbitFacedAngle = 35,
					OrbitAutoM1 = false,
					OrbitAutoM1Range = 7,
					OrbitAutoM1Cooldown = 0.25,
					OrbitBackCone = 70,
					OrbitVertSpeed = 2.5,
					OrbitVertRange = 6,
					OrbitBlinkRate = 10,
					OrbitPredict = true,
					OrbitLead = 0.1,
					OrbitPing = true,
					OrbitSmoothTarget = 0,
					OrbitAvoidFront = true,
					OrbitFrontBoost = 2.5,
					OrbitReverse = true,
					OrbitReverseMin = 0.6,
					OrbitReverseMax = 1.8,
					OrbitNoUnderground = true,
					OrbitFace = "Flat",
					OrbitCamera = "Off",
					OrbitCamDist = 14,
					OrbitCamHeight = 4,
					OrbitCamSmooth = 0.3,
					AutoSkillEnabled = false,
					AutoSkillName = "",
					AutoSkillDelay = 1,
					AutoSkillRange = 40,
					AutoSkillAim = false,
					SpeedEnabled = false,
					SpeedValue = 9,
					SpeedKey = "None",
					ServerPosEnabled = false,
					ServerPosLabel = true,
					ServerPosLine = true,
					ServerPosExtraMs = 0,
					TrashEnabled = false,
					TrashKey = "None",
					TrashTarget = "Closest",
					TrashDistance = 12,
					TrashBelow = false,
				},
				Widgets = {
					TargetEnabled = false,
					TargetMode = "Nearest",
					TargetPos = "",
					TargetLocked = false,
					TargetCollapsed = false,
					ActiveEnabled = false,
					ActivePos = "",
					ActiveLocked = false,
					ActiveCollapsed = false,
					KeybindsEnabled = false,
					KeybindsShowUnbound = false,
					KeybindsPos = "",
					KeybindsLocked = false,
					KeybindsCollapsed = false,
				},
				MobileUI = {
					Scale = 1,
					Transparency = 0.1,
					ShowLabels = true,
					Style = "Circle",
					Snap = true,
					Pos_ILT = "",
					Pos_OreoTech = "",
					Pos_Twisted = "",
					Pos_DripzDash = "",
					Pos_DragTech = "",
					Pos_LoopDash = "",
					Pos_LixTech = "",
					Pos_CamLock = "",
					Pos_BlackFlash = "",
					Pos_Solitude = "",
					Pos_Targeting = "",
				},
				FPS = {
					Level = "Off",
					NoShadows = false,
					NoPostFX = false,
					NoFog = false,
					PartShadows = false,
					SimpleWater = false,
					LowQuality = false,
					PlainMaterials = false,
					NoTextures = false,
					NoParticles = false,
					SimplifyPlayers = false,
					RemoveDebris = false,
					DebrisDelay = 3,
					FPSCapEnabled = false,
					FPSCap = 240,
					FPSUncapped = false,
					Disable3D = false,
					WatermarkStats = false,
					FlatLighting = false,
					NoSkyDetail = false,
					NoHighlights = false,
					HideFarPlayers = false,
					HideDistance = 150,
					ReduceParticles = false,
					LowMeshDetail = false,
					CompatLighting = false,
					RenderDistance = false,
					RenderDistanceStuds = 400,
					AutoBoost = false,
					AutoTarget = 60,
				},
				PatternChecker = {
					Enabled = false,
					Key = "None",
					Mode = "While Dashing",
					DashIds = "10503381238, 10480793962",
					SpeedTrigger = true,
					MinSpeed = 30,
					EndDelay = 0.4,
					Spacing = 1,
					Size = 0.5,
					Lifetime = 4,
					HeightOffset = -2.5,
					Style = "Dots",
					ColorMode = "Accent",
					Color = { R = 0.5, G = 0.4, B = 1 },
					SlowColor = { R = 0.2, G = 0.6, B = 1 },
					FastColor = { R = 1, G = 0.25, B = 0.25 },
					FastSpeed = 100,
					Material = "Neon",
					Transparency = 0,
					DotShape = "Ball",
					FadeOut = true,
					Glow = false,
					GlowBrightness = 1,
					GlowRange = 4,
					Markers = true,
					ShowAboveAll = false,
					MaxDots = 600,
				},
				Streamer = {
					Enabled = false,
					Key = "None",
					AliasStyle = "Player #",
					HideSelf = true,
					HideOverhead = true,
					MaskOverheadTags = true,
					MaskMenu = true,
					HideAvatars = true,
					HidePlayerList = true,
					HideChat = false,
				},
				Safety = { RagdollCheck = true, PauseDefense = false },
				Config = {
					LOCK_RANGE = 50,
					SCREEN_LOCK = false,
					DASH_REMOTE_ENABLED = true,
				},
			}

			fn19 = function(arg)
				local tbl22 = {}

				for k, v65 in v51(arg) do
					local v66

					if v53(v65) == "table" then
						v66 = fn19(v65) or v65
					else
						v66 = v65
						tbl22[k] = v66
						continue
					end

					tbl22[k] = v66
				end

				return tbl22
			end

			do
				local v65, v66, v67 = v52({
					"ILT",
					"OreoTech",
					"Twisted",
					"SupaDash",
					"DripzDash",
					"Solitude",
					"DragTech",
					"LixTech",
				})

				m_1 = 2
				e_1 = geniter({}, v65, v66, v67)

				for _, v68 in v65, v66, v67 do
					local v69 = tbl15[v68]
					v69.MagnetEnabled = false

					if v69.DashFollowsTurn == nil then
						v69.DashFollowsTurn = true
					end

					v69.MagnetMode = "Facing In Range"
					v69.MagnetRange = 15
					v69.MagnetFOV = 60
					v69.MagnetXStrength = 30
					v69.MagnetYStrength = 0
					v69.MagnetStopDistance = 3
					v69.MagnetMethod = "CFrame"
					v69.MagnetAim = "Target"
					v69.MagnetOffset = 3
					v69.MagnetAbove = false
					v69.MagnetAboveHeight = 3
					v69.MagnetStartAt = "Dash"
					v69.MagnetStartDelay = 0
					v69.MagnetDuration = 0
					v69.MagnetTeleport = false
					v69.MagnetTPAt = "Dash"
					v69.MagnetTPDelay = 0
					v69.MagnetTPRange = 50
					v69.MagnetTPWaitDash = false
					v69.MagnetTPDistance = 4
					v69.MagnetTPDebug = false
					v69.MagnetDashOnly = true
					v69.MagnetDashIds = "10503381238, 10480793962"
					v69.MagnetPullTo = "Target"
					v69.MagnetDistance = 3
					v69.MagnetStrength = 40
					v69.MagnetFacing = true
					v69.MagnetSteerDash = true
					v69.MagnetAfter = 0
				end
			end
		end

		e_1 = e_0
		N_1 = N_0
		t_1 = t_0
		m_1 = m_0

		do
			local tbl22 = { t = -1, v = false }

			local function fn22()
				if tbl15.Safety.RagdollCheck then
					local v65 = v41.clock()

					if v65 - tbl22.t > 0.03 then
						local v66 = tbl22
						local v67 = tbl22
						local v68 = isRagdolled(localPlayer.Character)
						v66.t = v65
						v67.v = v68
					end

					return tbl22.v
				end

				return false
			end

			ragdollPaused = fn22
		end
	end

	local fn22

	do
		do
			do
				defensePaused = function()
					local pauseDefense = tbl15.Safety.PauseDefense
					if pauseDefense then
						return (ragdollPaused())
					end
					return pauseDefense
				end

				v62 = fn19(tbl15)
				tbl16 = {}
				tbl17 = {}

				fn20 = function(arg, arg2, arg3)
					if arg3 then
						tbl16[arg .. "_" .. arg2] = arg3
						return arg3
					end
					return arg3
				end

				tbl18 = {}

				tbl19 = {
					CamLockActive = false,
					CamLockTarget = nil,
					SupaRemaining = 0,
					BlackFlashArmed = function()
						return false
					end,
				}

				tbl20 = {}

				getClosestTarget = function()
					local character = localPlayer.Character
					if not character then
						return nil
					end
					local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
					if not humanoidRootPart then
						return nil
					end
					local currentCamera = Workspace.CurrentCamera
					local v65 = nil
					local huge = v38.huge

					local function fn23(arg)
						local n52 = 3414281658
						local v66 = arg

						if v66 ~= character then
							local humanoidRootPart2 = v66:FindFirstChild("HumanoidRootPart")
							local humanoid = v66:FindFirstChild("Humanoid")

							if humanoidRootPart2 then
								if humanoid then
									if humanoid.Health > 0 then
										local magnitude = (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude
										if not (tbl15.Config.LOCK_RANGE < magnitude) then
											if tbl15.Config.SCREEN_LOCK then
												local v68, v69 = currentCamera:WorldToScreenPoint(humanoidRootPart2.Position)
												if not v69 then
													return 25888868
												end
												local v70 = v44.new(currentCamera.ViewportSize.X / 2, currentCamera.ViewportSize.Y / 2)
												magnitude = (v44.new(v68.X, v68.Y) - v70).Magnitude
											end

											if magnitude < huge then
												huge = magnitude
												v65 = v66
												return 25888868
											end

											return 25888868
										end
									end

									return 25888868
								end

								return 25888868
							end

							return 25888868
						end

						return n52 - 3388392790
					end

					local players = Players:GetPlayers()

					t_1 = 1

					for i = 1, #players do
						local v66 = players[i]

						if v66 ~= localPlayer then
							if v66.Character then
								local n52 = fn23(v66.Character) + 178013580
							end
						end
					end

					t_1 = t_0

					if not v65 then
						local live = Workspace:FindFirstChild("Live")

						if live then
							local children = live:GetChildren()
							t_1 = 1

							for i = 1, #children do
								local v66 = children[i]

								if v66:IsA("Model") then
									if v66.Name:lower():find("dummy") or v66.Name == "Weakest Dummy" then
										fn23(v66)
									end
								end
							end

							return v65
						end
					end

					return v65
				end

				isRagdolled = function(arg)
					if arg then
						local humanoid = arg:FindFirstChildOfClass("Humanoid")

						if humanoid then
							if not (humanoid.Health <= 0) then
								local state2 = humanoid:GetState()

								if state2 ~= v49.HumanoidStateType.Ragdoll then
									if state2 ~= v49.HumanoidStateType.Physics then
										if state2 ~= v49.HumanoidStateType.GettingUp then
											return false
										end
										return true
									end

									return true
								end

								return true
							end
						end

						return true
					end

					return true
				end

				do
					local function fn23()
						if tbl15.Config.DASH_REMOTE_ENABLED then
							local character = localPlayer.Character

							if character then
								local communicate = character:FindFirstChild("Communicate")

								if communicate then
									v57(function()
										communicate:FireServer({ Dash = v49.KeyCode.W, Key = v49.KeyCode.Q, Goal = "KeyPress" })
									end)

									return
								end

								return
							end

							return
						end
					end

					fireDashRemote = fn23
				end
			end

			do
				tapJump = function(arg, arg2)
					if not arg then
						return
					end

					v57(function()
						arg:FireServer({ Goal = "KeyPress", Key = v49.KeyCode.Space })
					end)

					v42.delay(arg2 or 0.08, function()
						v57(function()
							arg:FireServer({ Goal = "KeyRelease", Key = v49.KeyCode.Space })
						end)
					end)
				end

				do
					local function fn23(arg)
						local currentCamera = Workspace.CurrentCamera

						if currentCamera then
							local v66 = getClosestTarget()

							if v66 then
								local humanoidRootPart = v66:FindFirstChild("HumanoidRootPart")
								if humanoidRootPart then
									fn17(currentCamera, humanoidRootPart.Position, arg or 0.15)
									return
								end
								return
							end

							return
						end
					end

					updateFacingCameraFollow = fn23
				end
			end

			tbl21 = {
				list = {},
				order = {
					"ILT",
					"OreoTech",
					"Twisted",
					"DripzDash",
					"Solitude",
					"DragTech",
					"LixTech",
					"CamLock",
					"BlackFlash",
					"Targeting",
				},
			}
		end

		do
			local n51, defaultPos, n52, n53

			do
				do
					tbl21.EDIT = Color3.new(1, 0.78431374, 0.15686275)
					tbl21.SHADOW = "rbxassetid://6014261993"
					tbl21.SHADOW_SLICE = Rect.new(49, 49, 450, 450)
					tbl21.DRAG_THRESHOLD = 10
					tbl21.HOLD_DELAY = 0.12
					tbl21.theme = nil

					do
						local tbl22 = {
							Circle = { w = 64, h = 64, colW = 86, rowH = 92 },
							Pill = { w = 140, h = 46, colW = 152, rowH = 56 },
							Card = { w = 154, h = 56, colW = 166, rowH = 66 },
						}

						fn22 = function()
							local v65 = tbl22[tbl15.MobileUI.Style]
							if v65 then
								return v65
							end
							return tbl22.Circle
						end
					end
				end

				tbl21.colors = function()
					local theme2 = tbl21.theme and tbl21.theme()
					local tbl22 = {}
					local accent

					if theme2 then
						accent = theme2.Accent or Color3.new(0.9019608, 0.1882353, 0.2509804)
					else
						accent = Color3.new(0.9019608, 0.1882353, 0.2509804)
					end

					tbl22.Accent = accent
					local surface

					if theme2 then
						surface = theme2.Surface or Color3.new(0.11764706, 0.039215688, 0.05490196)
					else
						surface = Color3.new(0.11764706, 0.039215688, 0.05490196)
					end

					tbl22.Surface = surface
					local subText

					if theme2 then
						tbl22.Elev = theme2.Elevated or Color3.new(0.18039216, 0.0627451, 0.08627451)
						tbl22.Stroke = theme2.Stroke or Color3.new(0.28235295, 0.09411765, 0.1254902)
						tbl22.Text = theme2.Text or Color3.new(1, 0.9254902, 0.93333334)
						subText = theme2.SubText or Color3.new(0.74509805, 0.47058824, 0.50980395)
					else
						tbl22.Elev = Color3.new(0.18039216, 0.0627451, 0.08627451)
						tbl22.Stroke = Color3.new(0.28235295, 0.09411765, 0.1254902)
						tbl22.Text = Color3.new(1, 0.9254902, 0.93333334)
						subText = Color3.new(0.74509805, 0.47058824, 0.50980395)
						tbl22.Sub = subText
						return tbl22
					end

					tbl22.Sub = subText
					return tbl22
				end

				tbl21.encode = function(arg)
					return v40.format("%.4f,%d,%.4f,%d", arg.X.Scale, arg.X.Offset, arg.Y.Scale, arg.Y.Offset)
				end

				tbl21.decode = function(arg)
					if v53(arg) == "string" then
						local match, v65, v66, v67 = arg:match("^(%-?[%d%.]+),(%-?%d+),(%-?[%d%.]+),(%-?%d+)$")
						if match then
							return v47.new(v56(match), v56(v65), v56(v66), v56(v67))
						end
					end
					return nil
				end

				defaultPos = function(arg)
					local v65 = arg
					local v66 = fn22()
					local currentCamera = Workspace.CurrentCamera
					local viewportSize

					if currentCamera then
						viewportSize = currentCamera.ViewportSize or Vector2.new(1280, 720)
					else
						viewportSize = Vector2.new(1280, 720)
					end

					local v67 = v38.clamp(tbl15.MobileUI.Scale or 1, 0.5, 2)
					local n56 = v66.colW * v67
					local n57 = v66.rowH * v67

					local v68 = v38.floor(viewportSize.Y * 0.12)
					local v69 = v38.clamp(v38.floor((viewportSize.Y - v68 - 12) / n57), 1, 6)
					local n59 = v39.find(tbl21.order, v65) or #tbl21.order + 1
					return v47.new(1, v38.floor(-(v66.w * v67 + 12) - v38.floor((n59 - 1) / v69) * n56), 0, v38.floor(v68 + (n59 - 1) % v69 * n57))
				end

			end


			tbl21.defaultPos = defaultPos
		end
	end

	local fn23

	do
		do
			tbl21.posFor = function(arg)
				if arg then
					local v65 = tbl21.decode(tbl15.MobileUI["Pos_" .. arg])
					if v65 then
						return v65
					end
				end

				return (tbl21.defaultPos(arg))
			end

			fn23 = function(arg, arg2, arg3, arg4, arg5)
				local v65 = TweenService
				local create = TweenService.Create
				local tweenInfo = TweenInfo.new
				local v66

				if arg4 then
					arg5 = arg5 or v49.EasingDirection.Out
				else
					arg4 = v49.EasingStyle.Quint

					if not arg5 then
						arg5 = v49.EasingDirection.Out
						v66 = create(v65, arg, tweenInfo(arg2, arg4, arg5), arg3)
						v66:Play()
						return v66
					end
				end

				v66 = create(v65, arg, tweenInfo(arg2, arg4, arg5), arg3)
				v66:Play()
				return v66
			end

			tbl21.clamp = function(arg)
				local v65 = arg
				local currentCamera = Workspace.CurrentCamera
				local viewportSize

				if currentCamera then
					viewportSize = currentCamera.ViewportSize or Vector2.new(1280, 720)
				else
					viewportSize = Vector2.new(1280, 720)
				end

				local position = v65.Position
				local absolutePosition = v65.AbsolutePosition
				local absoluteSize = v65.AbsoluteSize
				local n53

				if absolutePosition.X < 4 then
					n53 = 4 - absolutePosition.X
				else
					n53 = 0

					if viewportSize.X - 4 < absolutePosition.X + absoluteSize.X then
						n53 = viewportSize.X - 4 - absolutePosition.X + absoluteSize.X
					end
				end

				local n54

				if absolutePosition.Y < 4 then
					n54 = 4 - absolutePosition.Y
				else
					n54 = 0

					if viewportSize.Y - 4 < absolutePosition.Y + absoluteSize.Y then
						n54 = viewportSize.Y - 4 - absolutePosition.Y + absoluteSize.Y
					end
				end

				local n55 = position.X.Offset + n53
				local n56 = position.Y.Offset + n54

				if tbl15.MobileUI.Snap then
					n55 = v38.floor(n55 / 8 + 0.5) * 8
					n56 = v38.floor(n56 / 8 + 0.5) * 8
				end

				v65.Position = v47.new(position.X.Scale, n55, position.Y.Scale, n56)
			end

			do
				local function paint(arg, arg2)
					local v65 = arg
					local v66 = arg2

					local mobileUI = tbl15.MobileUI
					local v67 = tbl21.colors()
					local style = mobileUI.Style or "Circle"
					local v68 = fn22()
					local flag5

					if v65.getState then
						flag5 = v65.getState() or false
					else
						flag5 = false
					end

					local v69 = v38.clamp(mobileUI.Transparency or 0.1, 0, 0.9)
					local n55

					if v66 then
						n55 = 0.22
					else
						n55 = 0
					end

					local function fn24(arg3, arg5)
						if n55 > 0 then
							fn23(arg3, n55, arg5)
						else
							for k, v70 in v51(arg5) do
								arg3[k] = v70
							end
						end

						return 105079888
					end

					local scale = v65.scale
					scale.Scale = v38.clamp(mobileUI.Scale or 1, 0.5, 2)

					v65.holder.Size = v47.fromOffset(v68.w, v68.h)
					local udim

					if style ~= "Card" then
						udim = UDim.new(1, 0)
					else
						udim = UDim.new(0, 16)
					end

					local innerCorner = v65.innerCorner
					v65.corner.CornerRadius = udim
					innerCorner.CornerRadius = udim
					local btn = v65.btn
					local tbl22 = {}

					local surface

					if flag5 then
						surface = v67.Surface:Lerp(v67.Accent, 0.45) or v67.Surface
					else
						surface = v67.Surface
					end

					tbl22.BackgroundColor3 = surface
					tbl22.BackgroundTransparency = v69
					local v70 = fn24(btn, tbl22)
					v65.grad.Color = v50.new(Color3.new(1, 1, 1), Color3.new(0.6, 0.6, 0.65))

					local new = NumberSequenceKeypoint.new

					v65.shine.Transparency = NumberSequence.new({
						NumberSequenceKeypoint.new(0, 0.84 + v69 * 0.16),
						NumberSequenceKeypoint.new(0.45, 1),
						new(1, 1),
					})

					v65.shadow.Size = UDim2.new(1, 30, 1, 30)
					local v71 = fn24(v65.shadow, { ImageTransparency = v38.clamp(0.42 + v69, 0, 1) })
					v65.glow.ImageColor3 = v67.Accent
					local stroke = v65.stroke
					local thickness

					if flag5 then
						thickness = 2.5
					elseif style ~= "Circle" then
						thickness = 1.3
					else
						thickness = 2
					end

					stroke.Thickness = thickness
					local stroke2 = v65.stroke
					local tbl23 = {}
					local transparency, stroke3

					if flag5 then
						local accent = v67.Accent

						if accent then
							tbl23.Color = accent
						elseif style ~= "Circle" then
							stroke3 = v67.Stroke
							tbl23.Color = stroke3
						else
							stroke3 = v67.Accent

							if not stroke3 then
								stroke3 = v67.Stroke
							end
							tbl23.Color = stroke3
						end
						transparency = 0
					elseif style ~= "Circle" then
						stroke3 = v67.Stroke
						tbl23.Color = stroke3

						if style ~= "Circle" then
							transparency = 0.25
						else
							transparency = 0.45
						end
					else
						stroke3 = v67.Accent

						if stroke3 then
							tbl23.Color = stroke3
						else
							tbl23.Color = v67.Stroke
						end
						if style ~= "Circle" then
							transparency = 0.25
						else
							transparency = 0.45
						end
					end

					tbl23.Transparency = transparency
					local v72 = fn24(stroke2, tbl23)
					v65.bar.Visible = style == "Card"
					local bar = v65.bar
					local tbl24 = { BackgroundColor3 = v67.Accent }
					local backgroundTransparency

					if flag5 then
						backgroundTransparency = 0
					else
						backgroundTransparency = 0.35
					end

					tbl24.BackgroundTransparency = backgroundTransparency
					local v73 = fn24(bar, tbl24)

					if style == "Circle" then
						local badge = v65.badge
						local badge2 = v65.badge

						v65.badge.AnchorPoint = Vector2.new(0.5, 0.5)
						badge.Position = UDim2.new(0.5, 0, 0.5, 0)
						badge2.Size = UDim2.new(1, 0, 1, 0)
						v65.badge.BackgroundTransparency = 1

						v65.badgeStroke.Enabled = false
						local badgeText = v65.badgeText
						local textSize

						if #v65.short <= 3 then
							textSize = 17
						elseif #v65.short <= 4 then
							textSize = 14
						else
							textSize = 12
						end

						badgeText.TextSize = textSize
						local badgeText2 = v65.badgeText

						local color

						if flag5 then
							color = Color3.new(1, 1, 1)
						else
							color = v67.Text
						end

						badgeText2.TextColor3 = color
						local sub = v65.sub
						v65.title.Visible = false
						sub.Visible = false
						local dot = v65.dot
						v65.dot.AnchorPoint = Vector2.new(0.5, 0)
						dot.Position = UDim2.new(0.5, 0, 0, 6)
						v65.outer.Visible = mobileUI.ShowLabels ~= false
						v65.outer.Text = v65.titleText
						local outer = v65.outer
						local accent

						if flag5 then
							accent = v67.Accent or v67.Text
						else
							accent = v67.Text
						end

						outer.TextColor3 = accent
					else
						local flag6 = style == "Pill"
						v65.badge.AnchorPoint = Vector2.new(0, 0.5)
						local badge = v65.badge
						local new2 = v47.new
						local n62

						if flag6 then
							n62 = 6
						else
							n62 = 14
						end

						badge.Position = new2(0, n62, 0.5, 0)
						local badge2 = v65.badge
						local fromOffset = v47.fromOffset
						local n63, n64

						n63 = 34
						n64 = 34

						badge2.Size = fromOffset(n63, n64)
						v65.badge.BackgroundTransparency = 0
						local badge3 = v65.badge
						local tbl25 = {}
						local accent

						if flag5 then
							accent = v67.Accent or v67.Elev
						else
							accent = v67.Elev
						end

						tbl25.BackgroundColor3 = accent
						fn24(badge3, tbl25)

						v65.badgeStroke.Enabled = true
						v65.badgeStroke.Color = v67.Accent
						local badgeStroke = v65.badgeStroke
						local transparency2

						if flag5 then
							transparency2 = 1
						else
							transparency2 = 0.55
						end

						badgeStroke.Transparency = transparency2
						local badgeText = v65.badgeText
						local textSize

						if #v65.short <= 3 then
							textSize = 12
						else
							textSize = 9
						end

						badgeText.TextSize = textSize
						local badgeText2 = v65.badgeText
						local color

						if flag5 then
							color = Color3.new(1, 1, 1)
						else
							color = v67.Accent
						end

						badgeText2.TextColor3 = color
						local n66

						if flag6 then
							n66 = 48
						else
							n66 = 58
						end

						local visible = mobileUI.ShowLabels ~= false
						local sub = v65.sub
						v65.title.Visible = true
						sub.Visible = visible

						local title = v65.title
						local new3 = v47.new
						local n68

						if visible then
							if flag6 then
								n68 = 6
							else
								n68 = 10
							end
						else
							n68 = 0
						end

						title.Position = new3(0, n66, 0, n68)

						local title2 = v65.title
						local new4 = v47.new
						local n70 = -(n66 + 22)
						local n71, n72

						if visible then
							n71 = 0
							n72 = 18
						else
							n71 = 1
							n72 = 0
						end

						title2.Size = new4(1, n70, n71, n72)
						local sub2 = v65.sub
						local new5 = v47.new
						local n73

						if flag6 then
							n73 = 24
						else
							n73 = 29
						end

						sub2.Position = new5(0, n66, 0, n73)
						v65.sub.Size = v47.new(1, -(n66 + 22), 0, 14)
						v65.title.Text = v65.titleText
						v65.title.TextColor3 = v67.Text
						local dot = v65.dot
						v65.dot.AnchorPoint = Vector2.new(1, 0.5)
						dot.Position = UDim2.new(1, -12, 0.5, 0)
						v65.outer.Visible = false
					end

					v65.badgeText.Text = v65.short

					if v65.icon then
						v65.icon.Visible = true
						local icon = v65.icon

						local color, icon2, udim2

						if flag5 then
							color = Color3.new(1, 1, 1)
							icon.ImageColor3 = color
							icon2 = v65.icon

							if style ~= "Circle" then
								udim2 = UDim2.new(0.62, 0, 0.62, 0)
							else
								udim2 = UDim2.new(0.5, 0, 0.5, 0)
							end
						elseif style ~= "Circle" then
							color = v67.Accent
							icon.ImageColor3 = color
							icon2 = v65.icon

							if style ~= "Circle" then
								udim2 = UDim2.new(0.62, 0, 0.62, 0)
							else
								udim2 = UDim2.new(0.5, 0, 0.5, 0)
							end
						else
							local text = v67.Text

							if text then
								icon.ImageColor3 = text
								icon2 = v65.icon
								udim2 = UDim2.new(0.5, 0, 0.5, 0)
							else
								icon.ImageColor3 = v67.Accent
								icon2 = v65.icon

								if style ~= "Circle" then
									udim2 = UDim2.new(0.62, 0, 0.62, 0)
								else
									udim2 = UDim2.new(0.5, 0, 0.5, 0)
								end
							end
						end

						icon2.Size = udim2
						v65.badgeText.Visible = false
					end

					local text

					if v65.getState then
						if flag5 then
							text = "ON"
						elseif v65.holdable then
							if v65.holdable() then
								text = "HOLD"
							else
								text = "OFF"
							end
						else
							text = "OFF"
						end
					elseif v65.holdable then
						if v65.holdable() then
							text = "HOLD"
						else
							text = "TAP · DRAG"
						end
					else
						text = "TAP · DRAG"
					end

					v65.sub.Text = text
					local sub = v65.sub
					local dot

					if flag5 then
						local accent = v67.Accent

						if accent then
							sub.TextColor3 = accent
						else
							sub.TextColor3 = v67.Sub
						end
						v65.dot.Visible = v65.getState ~= nil
						dot = v65.dot
					else
						sub.TextColor3 = v67.Sub
						v65.dot.Visible = v65.getState ~= nil
						dot = v65.dot
						dot.BackgroundColor3 = v67.Sub
						v65.grip.Visible = false

						if v65.pulse then
							v65.pulse:Cancel()
							v65.pulse = nil
						end

						fn24(v65.glow, { ImageTransparency = 1 })
						return
					end

					dot.BackgroundColor3 = Color3.new(0.43137255, 1, 0.5882353)
					v65.grip.Visible = false
					if v65.pulse then
						return
					end
					v65.glow.ImageTransparency = 0.55
					v65.pulse = TweenService:Create(v65.glow, TweenInfo.new(0.9, v49.EasingStyle.Sine, v49.EasingDirection.InOut, -1, true), { ImageTransparency = 0.2 })
					v65.pulse:Play()
				end

				tbl21.paint = paint
			end
		end

		tbl21.refreshAll = function()
			for _, v65 in v51(tbl21.list) do
				v57(tbl21.paint, v65, true)
			end
		end

		tbl21.clampAll = function()
			for _, v65 in v51(tbl21.list) do
				v57(tbl21.clamp, v65.holder)
			end
		end

		tbl21.clampSoon = function(arg)
			v42.delay(arg or 0, function()
				RunService.Heartbeat:Wait()
				tbl21.clampAll()
			end)
		end

		tbl21.resetPositions = function()
			for _, v65 in v52(tbl21.order) do
				tbl15.MobileUI["Pos_" .. v65] = ""
			end

			for _, v65 in v51(tbl21.list) do
				fn23(v65.holder, 0.35, { Position = tbl21.posFor(v65.id) })
			end

			tbl21.clampSoon(0.4)
		end

		tbl21.reapply = function()
			for _, v65 in v51(tbl21.list) do
				v65.holder.Position = tbl21.posFor(v65.id)
			end

			tbl21.refreshAll()
			tbl21.clampSoon(0.3)
		end

		do
			local function fn24(arg)
				if arg then
					arg:GetPropertyChangedSignal("ViewportSize"):Connect(function()
						tbl21.clampSoon(0.1)
					end)

					return
				end
			end

			local currentCamera = Workspace.CurrentCamera

			fn24(currentCamera)

			Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
				fn24(Workspace.CurrentCamera)
			end)
		end
	end

	do
		do
			local function fn24(name)
				local ScreenGui = v48.new("ScreenGui")
				ScreenGui.Name = name
				ScreenGui.ResetOnSpawn = false
				ScreenGui.IgnoreGuiInset = true
				ScreenGui.DisplayOrder = 60
				ScreenGui.ZIndexBehavior = v49.ZIndexBehavior.Sibling

				if v57(function()
					local v65 = ScreenGui
					v65.Parent = gethui() or v37:GetService("CoreGui")
				end) then
				end

				ScreenGui.Parent = localPlayer:WaitForChild("PlayerGui")
				return ScreenGui
			end

			local function fn25(arg, arg2, parent)
				local v65 = v48.new(arg)

				for k, v66 in v51(arg2) do
					v65[k] = v66
				end

				v65.Parent = parent
				return v65
			end

			local function fn26(arg)
				local flag5 = arg.UserInputType == v49.UserInputType.Touch
				if flag5 then
					return flag5
				end
				return arg.UserInputType == v49.UserInputType.MouseButton1
			end

			local function fn27(arg, arg2)
				if arg2 ~= arg then
					local flag5 = arg.UserInputType == v49.UserInputType.MouseButton1
					if flag5 then
						return arg2.UserInputType == v49.UserInputType.MouseMovement
					end
					return flag5
				end

				return true
			end

			local function fn28(arg, arg2)
				if arg2 ~= arg then
					local flag5 = arg.UserInputType == v49.UserInputType.MouseButton1
					if flag5 then
						return arg2.UserInputType == v49.UserInputType.MouseButton1
					end
					return flag5
				end

				return true
			end

			createTechButton = function(arg, arg2, arg3, arg4)
				local v67 = arg
				local v68 = arg2
				local v69 = arg3
				local tbl22 = arg4 or {}
				local id = tbl22.id
				local v70 = fn24("ByteSense_" .. (id or v67) .. "_Button")
				local Frame = fn25("Frame", { Name = "Holder", BackgroundTransparency = 1, Position = tbl21.posFor(id) }, v70)
				local UIScale = fn25("UIScale", {}, Frame)

				local ImageLabel = fn25("ImageLabel", {
					Name = "Shadow",
					BackgroundTransparency = 1,
					Image = tbl21.SHADOW,
					ScaleType = v49.ScaleType.Slice,
					SliceCenter = tbl21.SHADOW_SLICE,
					ImageColor3 = Color3.new(0, 0, 0),
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0.5, 0, 0.5, 4),
					ZIndex = 0,
				}, Frame)

				local ImageLabel2 = fn25("ImageLabel", {
					Name = "Glow",
					BackgroundTransparency = 1,
					Image = tbl21.SHADOW,
					ScaleType = v49.ScaleType.Slice,
					SliceCenter = tbl21.SHADOW_SLICE,
					ImageTransparency = 1,
					AnchorPoint = Vector2.new(0.5, 0.5),
					Position = UDim2.new(0.5, 0, 0.5, 0),
					Size = UDim2.new(1, 46, 1, 46),
					ZIndex = 1,
				}, Frame)

				local TextButton = fn25("TextButton", {
					Name = "Button",
					Text = "",
					AutoButtonColor = false,
					BorderSizePixel = 0,
					Active = true,
					Size = UDim2.new(1, 0, 1, 0),
					ZIndex = 2,
				}, Frame)

				local UICorner = fn25("UICorner", {}, TextButton)
				local UIStroke = fn25("UIStroke", { ApplyStrokeMode = v49.ApplyStrokeMode.Border }, TextButton)
				local UIGradient = fn25("UIGradient", { Rotation = 90 }, TextButton)
				local CanvasGroup = fn25("CanvasGroup", { Name = "Inner", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0), ZIndex = 3 }, TextButton)
				local UICorner2 = fn25("UICorner", {}, CanvasGroup)
				local UIScale2 = fn25("UIScale", {}, CanvasGroup)

				local Frame2 = fn25("Frame", {
					BackgroundColor3 = Color3.new(1, 1, 1),
					BorderSizePixel = 0,
					Size = UDim2.new(1, 0, 1, 0),
					ZIndex = 3,
				}, CanvasGroup)

				local UIGradient2 = fn25("UIGradient", { Rotation = 90 }, Frame2)

				local Frame3 = fn25("Frame", {
					BorderSizePixel = 0,
					AnchorPoint = Vector2.new(0, 0.5),
					Position = UDim2.new(0, 0, 0.5, 0),
					Size = UDim2.new(0, 4, 0.56, 0),
					ZIndex = 5,
				}, CanvasGroup)

				fn25("UICorner", { CornerRadius = UDim.new(1, 0) }, Frame3)
				local Frame4 = fn25("Frame", { BorderSizePixel = 0, ZIndex = 5 }, CanvasGroup)
				fn25("UICorner", { CornerRadius = UDim.new(1, 0) }, Frame4)
				local UIStroke2 = fn25("UIStroke", { Thickness = 1.5 }, Frame4)

				local TextLabel = fn25("TextLabel", {
					BackgroundTransparency = 1,
					Size = UDim2.new(1, 0, 1, 0),
					Font = v49.Font.GothamBlack,
					Text = "",
					TextXAlignment = v49.TextXAlignment.Center,
					TextYAlignment = v49.TextYAlignment.Center,
					ZIndex = 6,
				}, Frame4)

				local ImageLabel3 = nil

				if v68 then
					ImageLabel3 = fn25("ImageLabel", {
						BackgroundTransparency = 1,
						Image = v68,
						ScaleType = v49.ScaleType.Fit,
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = UDim2.new(0.5, 0, 0.5, 0),
						Size = UDim2.new(0.62, 0, 0.62, 0),
						ZIndex = 6,
					}, Frame4)
				end

				local TextLabel2 = fn25("TextLabel", {
					BackgroundTransparency = 1,
					Font = v49.Font.GothamBold,
					TextSize = 14,
					TextXAlignment = v49.TextXAlignment.Left,
					TextTruncate = v49.TextTruncate.AtEnd,
					ZIndex = 5,
				}, CanvasGroup)

				local TextLabel3 = fn25("TextLabel", {
					BackgroundTransparency = 1,
					Font = v49.Font.GothamMedium,
					TextSize = 10,
					TextXAlignment = v49.TextXAlignment.Left,
					ZIndex = 5,
				}, CanvasGroup)

				local Frame5 = fn25("Frame", { BorderSizePixel = 0, Size = UDim2.new(0, 7, 0, 7), ZIndex = 6 }, CanvasGroup)
				fn25("UICorner", { CornerRadius = UDim.new(1, 0) }, Frame5)

				local tbl23 = {
					id = id,
					gui = v70,
					holder = Frame,
					btn = TextButton,
					corner = UICorner,
					innerCorner = UICorner2,
					stroke = UIStroke,
					grad = UIGradient,
					scale = UIScale,
					shadow = ImageLabel,
					glow = ImageLabel2,
					shine = UIGradient2,
					bar = Frame3,
					badge = Frame4,
					badgeStroke = UIStroke2,
					badgeText = TextLabel,
					icon = ImageLabel3,
					title = TextLabel2,
					sub = TextLabel3,
					dot = Frame5,
					grip = fn25("TextLabel", {
						BackgroundTransparency = 1,
						AnchorPoint = Vector2.new(1, 0),
						Position = UDim2.new(1, -6, 0, 3),
						Size = UDim2.new(0, 16, 0, 14),
						Font = v49.Font.GothamBold,
						Text = "⠿",
						TextSize = 14,
						TextColor3 = tbl21.EDIT,
						Visible = false,
						ZIndex = 7,
					}, CanvasGroup),
					outer = fn25("TextLabel", {
						BackgroundTransparency = 1,
						AnchorPoint = Vector2.new(0.5, 0),
						Position = UDim2.new(0.5, 0, 1, 4),
						Size = UDim2.new(0, 96, 0, 14),
						Font = v49.Font.GothamBold,
						TextSize = 11,
						TextStrokeTransparency = 0.35,
						TextTruncate = v49.TextTruncate.AtEnd,
						ZIndex = 4,
					}, Frame),
					titleText = v67,
				}

				local short = tbl22.short

				if not short then
					short = v67:sub(1, 4):upper()
				end

				tbl23.short = short
				tbl23.getState = tbl22.getState
				tbl23.holdable = tbl22.holdable
				tbl23.conns = {}
				tbl21.list[tbl23] = tbl23
				tbl21.clampSoon(0)
				tbl21.paint(tbl23, false)

				local function fn29(arg5)
					local v72 = tbl21.colors()
					local v73 = v38.max(UIScale.Scale, 0.01)
					local absolutePosition = CanvasGroup.AbsolutePosition
					local n57 = (v44.new(arg5.X, arg5.Y) - absolutePosition) / v73

					local Frame6 = fn25("Frame", {
						BackgroundColor3 = v72.Accent,
						BackgroundTransparency = 0.5,
						BorderSizePixel = 0,
						AnchorPoint = Vector2.new(0.5, 0.5),
						Position = v47.fromOffset(n57.X, n57.Y),
						Size = UDim2.new(0, 0, 0, 0),
						ZIndex = 4,
					}, CanvasGroup)

					fn25("UICorner", { CornerRadius = UDim.new(1, 0) }, Frame6)
					local n58 = v38.max(TextButton.AbsoluteSize.X, TextButton.AbsoluteSize.Y) / v73 * 2.2
					fn23(Frame6, 0.45, { Size = v47.fromOffset(n58, n58), BackgroundTransparency = 1 }, v49.EasingStyle.Quad)

					local function fn30()
						Frame6:Destroy()
					end

					v42.delay(0.5, fn30)
				end

				local function fn30(arg5, arg6)
					if arg5 then
						fn23(UIScale2, 0.08, { Scale = 0.9 }, v49.EasingStyle.Quad)
						fn23(UIStroke, 0.08, { Color = tbl21.colors().Accent, Transparency = 0 })
						if arg6 then
							fn29(arg6)
							return
						end
						return
					end

					fn23(UIScale2, 0.4, { Scale = 1 }, v49.EasingStyle.Back)
					v57(tbl21.paint, tbl23, true)
				end

				local function fn31(arg5)
					local tbl24 = {}
					local v72 = v38.clamp(tbl15.MobileUI.Scale or 1, 0.5, 2)
					local n58

					if arg5 then
						n58 = 1.08
					else
						n58 = 1
					end

					tbl24.Scale = v72 * n58
					fn23(UIScale, 0.15, tbl24)
				end

				local tbl24 = {
					input = nil,
					start = nil,
					startPos = nil,
					dragging = false,
					fired = false,
					holdStarted = false,
					token = 0,
				}

				local function fn32()
					if v69 then
						v42.spawn(v57, v69)
						return
					end
				end

				local function fn33()
					if tbl22.onRelease then
						v42.spawn(v57, tbl22.onRelease)
						return
					end
				end

				local function fn34()
					if tbl22.holdable then
						local v72 = tbl22.holdable()
						if v72 then
							return v72
						end
					end

					return false
				end

				v39.insert(tbl23.conns, TextButton.InputBegan:Connect(function(input)
					if fn26(input) then
						if not tbl24.input then
							local v72 = tbl24
							local v73 = tbl24
							local v74 = tbl24
							local position = input.Position
							local position2 = Frame.Position
							v72.input = input
							v73.start = position
							v74.startPos = position2
							local v75 = tbl24
							local v76 = tbl24
							tbl24.dragging = false
							v75.fired = false
							v76.holdStarted = false
							tbl24.token = tbl24.token + 1
							fn30(true, input.Position)

							if fn34() then
								local token = tbl24.token

								v42.delay(tbl21.HOLD_DELAY, function()
									if tbl24.token == token then
										if tbl24.input then
											if not tbl24.dragging then
												local v77 = tbl24
												tbl24.holdStarted = true
												v77.fired = true
												fn32()
												return
											end
										end
									end
								end)

								return
							end
						end

						return
					end
				end))

				v39.insert(tbl23.conns, UserInputService.InputChanged:Connect(function(input)
					local v72 = input

					if tbl24.input then
						if fn27(tbl24.input, v72) then
							local n61 = v72.Position - tbl24.start

							if not tbl24.dragging then
								if tbl24.fired or n61.Magnitude < tbl21.DRAG_THRESHOLD then
									return
								end
								tbl24.dragging = true
								fn30(false)
								fn31(true)
							end

							Frame.Position = v47.new(tbl24.startPos.X.Scale, tbl24.startPos.X.Offset + n61.X, tbl24.startPos.Y.Scale, tbl24.startPos.Y.Offset + n61.Y)
							return
						end

						return
					end
				end))

				local function fn35(input)
					local v72 = input

					if tbl24.input then
						if fn28(tbl24.input, v72) then
							tbl24.input = nil
							tbl24.token = tbl24.token + 1

							if tbl24.dragging then
								tbl24.dragging = false
								fn31(false)
								tbl21.clamp(Frame)
								if id then
									tbl15.MobileUI["Pos_" .. id] = tbl21.encode(Frame.Position)
									return
								end
								return
							end

							fn30(false)
							if not tbl24.holdStarted then
								if fn34() then
									fn32()
									v42.delay(0.05, fn33)
									return
								end

								fn32()
							end
							fn33()
							return
						end

						return
					end
				end

				v39.insert(tbl23.conns, UserInputService.InputEnded:Connect(fn35))
				v39.insert(tbl23.conns, RunService.Heartbeat:Connect(fn14("core Heartbeat @998", function(...) end)))
				UIScale2.Scale = 0.5
				fn23(UIScale2, 0.4, { Scale = 1 }, v49.EasingStyle.Back)

				local function fn36()
					if tbl24.input then
						if tbl24.holdStarted then
							fn33()
						end
					end

					if tbl23.pulse then
						tbl23.pulse:Cancel()
					end

					for _, conn in v52(tbl23.conns) do
						conn:Disconnect()
					end

					tbl21.list[tbl23] = nil
					v70:Destroy()
				end

				v39.insert(tbl18, { gui = v70, destroy = fn36 })
				return v70, TextButton, fn36
			end
		end
	end

	fn21 = function(arg)
		if arg then
			return arg._rebinding == true
		end
		return arg
	end

	do
		local v65

		v65, v63 = v57(v61.CreateWindow, v61, {
			Title = "ByteSense",
			Subtitle = "auto",
			Tags = {
				{
					Text = "COMBAT",
					Color = Color3.new(1, 0.50980395, 0.078431375),
				},
				{
					Text = "TSB",
					Color = Color3.new(0.9019608, 0.1882353, 0.2509804),
				},
			},
			Theme = "Blood",
			Size = Vector2.new(820, 580),
			ToggleKey = v49.KeyCode.Insert,
			CornerRadius = 12,
			Resizable = true,
			Font = "Gotham",
			TextScale = 1,
			Density = "comfortable",
			Glass = 0,
			Pattern = "grid",
			Blob = true,
			Glow = true,
			Splash = false,
		})

		if v65 and v53(v63) == "table" then
			genv.__ByteSenseWindow = v63

			genv.__ByteSenseCleanup = function()
				local v66, v67, v68 = v51(tbl15)
				m_1 = 2
				e_1 = geniter({}, v66, v67, v68)

				for _, v69 in v66, v67, v68 do
					local exitTo = nil

					while true do
						if v53(v69) ~= "table" then
							exitTo = 1
						else
							for k, v70 in v51(v69) do
								if v53(v70) ~= "boolean" then
									if k ~= "Key" then
										if k ~= "Keybind" then
											continue
										end
									end

									if v53(v70) == "string" then
										v69[k] = "None"
									end
								else
									v69[k] = false
								end
							end

							local v70 = table.pack(e_1())
							if v70[1] then
								v69 = v70[3]
								continue
							end
						end
						break
					end

					if exitTo == 1 then
						continue
					end
					break
				end

				e_1 = e_0
				N_1 = N_0
				t_1 = t_0
				m_1 = m_0
				local v69, v70, v71 = v52(tbl18)
				m_1 = 2
				e_1 = geniter({}, v69, v70, v71)

				for _, v72 in v69, v70, v71 do
					v57(v72.destroy)
				end

				v57(function()
					v63:Destroy()
				end)
			end

			v63:SetWatermark("ByteSense | TSB")

			theme = function()
				return v63.Theme
			end

			state = 157
		else
			state = 156
		end
	end
elseif state == 156 then
	tbl13.fail("the menu window failed to open: " .. v55(v63))
	genv.__ByteSenseWindow = v63

	genv.__ByteSenseCleanup = function()
		local v64, v65, v66 = v51(tbl15)
		m_1 = 2
		e_1 = geniter({}, v64, v65, v66)

		for _, v67 in v64, v65, v66 do
			local exitTo = nil

			while true do
				if v53(v67) ~= "table" then
					exitTo = 1
				else
					for k, v68 in v51(v67) do
						if v53(v68) ~= "boolean" then
							if k ~= "Key" then
								if k ~= "Keybind" then
									continue
								end
							end

							if v53(v68) == "string" then
								v67[k] = "None"
							end
						else
							v67[k] = false
						end
					end

					local v68 = table.pack(e_1())
					if v68[1] then
						v67 = v68[3]
						continue
					end
				end
				break
			end

			if exitTo == 1 then
				continue
			end
			break
		end

		e_1 = e_0
		N_1 = N_0
		t_1 = t_0
		m_1 = m_0
		local v67, v68, v69 = v52(tbl18)
		m_1 = 2
		e_1 = geniter({}, v67, v68, v69)

		for _, v70 in v67, v68, v69 do
			v57(v70.destroy)
		end

		v57(function()
			v63:Destroy()
		end)
	end

	v63:SetWatermark("ByteSense | TSB")

	theme = function()
		return v63.Theme
	end

	state = 157
elseif state == 157 then
	local fn22, tbl22, tbl23, v64, v65, v66, v67, v68, v69, v70
	local tbl24, tbl25, fn23, fn24, fn25, fn26, fn27, fn28

	do
		local v71, v72

		do
			local tbl26, toWidget2

			do
				do
					do
						do
							do
								tbl21.theme = theme

								do
									local tbl27 = {
										AddSection = 0.7,
										AddToggle = 1,
										AddSlider = 1.4,
										AddDropdown = 1.1,
										AddKeybind = 1,
										AddButton = 1,
										AddParagraph = 1.6,
										AddInput = 1.2,
										AddProgressBar = 1.2,
										AddCodeBox = 3,
										AddColorPicker = 1,
									}

									local tbl28 = {
										General = true,
										Magnet = true,
										Rotation = true,
										Turn = true,
										Dash = true,
										Timing = true,
										["Pull Back"] = true,
										Aim = true,
										["P Shape"] = true,
										["P Size"] = true,
										["Target At End"] = true,
										["Out (one way)"] = true,
										Loop = true,
										["Under Them"] = true,
										["Snap Under"] = true,
										Look = true,
									}

									tbl26 = {}

									local function fn29(arg)
										if v53(arg) ~= "table" or arg.__simpleWrapped then
											return
										end
										arg.__simpleWrapped = true
										local addSection = arg.AddSection

										arg.AddSection = function(arg2, arg3, ...)
											local v73 = table.pack(...)
											local v74 = addSection
											v73.n = 3 + v73.n - 1
											table.move(v73, 1, v73.n, 3, v73)
											v73[1] = arg2
											v73[2] = arg3
											local v75 = v74(table.unpack(v73, 1, v73.n))

											if not tbl28[arg3] then
												if v53(v75) == "table" then
													v57(function()
														if v75.SetTitle then
															v75:SetTitle(v55(arg3) .. " · advanced")
														end

														if v75.Set then
															v75:Set(false)
															return
														end
													end)

													return v75
												end
											end

											return v75
										end
									end

									fn22 = function(arg)
										if tbl26[arg] then
											local v73, v74 = columns_(arg)
											fn29(v73)
											if v74 ~= v73 then
												fn29(v74)
												return v73, v74
											end
											return v73, v74
										end

										return columns_(arg)
									end

									columns_ = function(arg)
										local v73 = arg
										local currentCamera = Workspace.CurrentCamera
										local viewportSize

										if currentCamera then
											viewportSize = currentCamera.ViewportSize or Vector2.new(1280, 720)
										else
											viewportSize = Vector2.new(1280, 720)
										end

										if not (v63._touch or viewportSize.X < 760) then
											local v74, v75 = v57(v73.AddColumns, v73, 2, 10)

											if v74 then
												if not (v53(v75) ~= "table" or #v75 < 2) then
													local v76, v77, v78 = v52(v75)
													m_1 = 2
													e_1 = geniter({}, v76, v77, v78)
													local v79 = table.pack(e_1())

													if v79[1] then
														local v80 = v79[3]
														v80._w = 0
														local index = getmetatable(v80)
														local n52, n53, fn30, exitTo2, addSection, n54, addSection2, exitTo, addSection3, n55, addSection4

														if index then
															while true do
																index = getmetatable(v80).__index

																if v53(index) == "table" then
																	for k, v81 in v51(index) do
																		if v53(k) == "string" then
																			if k:sub(1, 3) == "Add" then
																				if v53(v81) == "function" then
																					if k ~= "AddColumns" then
																						n52 = tbl27[k] or 1

																						fn30 = function(arg2, ...)
																							arg2._w = arg2._w + n52
																							return v81(arg2, ...)
																						end

																						v80[k] = fn30
																					end
																				end
																			end
																		end
																	end
																end

																exitTo2 = nil

																while true do
																	addSection = v80.AddSection

																	addSection2 = function(arg2, arg3)
																		local page = arg2.Page
																		arg2.Page = arg2.Frame
																		local v81, v82 = v57(addSection, arg2, arg3)
																		arg2.Page = page
																		if v81 then
																			return v82
																		end
																		v58("[ByteSense] AddSection failed: " .. v55(v82))
																		return nil
																	end

																	v80.AddSection = addSection2
																	exitTo = nil

																	while true do
																		local t74_142_d1_1 = table.pack(e_1())

																		if t74_142_d1_1[1] then
																			v80 = t74_142_d1_1[3]
																			v80._w = 0
																			index = getmetatable(v80)

																			if index then
																				exitTo = 1
																				break
																			elseif v53(index) ~= "table" then
																				addSection3 = v80.AddSection

																				addSection4 = function(arg2, arg3)
																					local page = arg2.Page
																					arg2.Page = arg2.Frame
																					local v81, v82 = v57(addSection3, arg2, arg3)
																					arg2.Page = page
																					if v81 then
																						return v82
																					end
																					v58("[ByteSense] AddSection failed: " .. v55(v82))
																					return nil
																				end

																				v80.AddSection = addSection4
																			else
																				exitTo = 2
																				break
																			end
																		else
																			break
																		end
																	end

																	if exitTo == 1 then
																		exitTo2 = 1
																		break
																	elseif exitTo == 2 then
																		for k, v81 in v51(index) do
																			if v53(k) == "string" then
																				if k:sub(1, 3) == "Add" then
																					if v53(v81) == "function" then
																						if k ~= "AddColumns" then
																							n52 = tbl27[k] or 1

																							fn30 = function(arg2, ...)
																								arg2._w = arg2._w + n52
																								return v81(arg2, ...)
																							end

																							v80[k] = fn30
																						end
																					end
																				end
																			end
																		end

																		continue
																	end

																	break
																end

																if exitTo2 == 1 then
																	continue
																end
																break
															end
														else
															if v53(index) == "table" then
																for k, v81 in v51(index) do
																	if v53(k) == "string" then
																		if k:sub(1, 3) == "Add" then
																			if v53(v81) == "function" then
																				if k ~= "AddColumns" then
																					n52 = tbl27[k] or 1

																					fn30 = function(arg2, ...)
																						arg2._w = arg2._w + n52
																						return v81(arg2, ...)
																					end

																					v80[k] = fn30
																				end
																			end
																		end
																	end
																end
															end

															local exitTo4 = nil

															while true do
																addSection = v80.AddSection

																addSection2 = function(arg2, arg3)
																	local page = arg2.Page
																	arg2.Page = arg2.Frame
																	local v81, v82 = v57(addSection, arg2, arg3)
																	arg2.Page = page
																	if v81 then
																		return v82
																	end
																	v58("[ByteSense] AddSection failed: " .. v55(v82))
																	return nil
																end

																v80.AddSection = addSection2
																local exitTo3 = nil

																while true do
																	local t74_142_d1_1 = table.pack(e_1())

																	if t74_142_d1_1[1] then
																		v80 = t74_142_d1_1[3]
																		v80._w = 0
																		index = getmetatable(v80)

																		if index then
																			exitTo3 = 1
																			break
																		elseif v53(index) ~= "table" then
																			addSection3 = v80.AddSection

																			addSection4 = function(arg2, arg3)
																				local page = arg2.Page
																				arg2.Page = arg2.Frame
																				local v81, v82 = v57(addSection3, arg2, arg3)
																				arg2.Page = page
																				if v81 then
																					return v82
																				end
																				v58("[ByteSense] AddSection failed: " .. v55(v82))
																				return nil
																			end

																			v80.AddSection = addSection4
																		else
																			exitTo3 = 2
																			break
																		end
																	else
																		break
																	end
																end

																if exitTo3 == 1 then
																	exitTo4 = 1
																	break
																elseif exitTo3 == 2 then
																	for k, v81 in v51(index) do
																		if v53(k) == "string" then
																			if k:sub(1, 3) == "Add" then
																				if v53(v81) == "function" then
																					if k ~= "AddColumns" then
																						n52 = tbl27[k] or 1

																						fn30 = function(arg2, ...)
																							arg2._w = arg2._w + n52
																							return v81(arg2, ...)
																						end

																						v80[k] = fn30
																					end
																				end
																			end
																		end
																	end

																	continue
																end

																break
															end

															if exitTo4 == 1 then
																while true do
																	index = getmetatable(v80).__index

																	if v53(index) == "table" then
																		for k, v81 in v51(index) do
																			if v53(k) == "string" then
																				if k:sub(1, 3) == "Add" then
																					if v53(v81) == "function" then
																						if k ~= "AddColumns" then
																							n52 = tbl27[k] or 1

																							fn30 = function(arg2, ...)
																								arg2._w = arg2._w + n52
																								return v81(arg2, ...)
																							end

																							v80[k] = fn30
																						end
																					end
																				end
																			end
																		end
																	end

																	exitTo2 = nil

																	while true do
																		addSection = v80.AddSection

																		addSection2 = function(arg2, arg3)
																			local page = arg2.Page
																			arg2.Page = arg2.Frame
																			local v81, v82 = v57(addSection, arg2, arg3)
																			arg2.Page = page
																			if v81 then
																				return v82
																			end
																			v58("[ByteSense] AddSection failed: " .. v55(v82))
																			return nil
																		end

																		v80.AddSection = addSection2
																		exitTo = nil

																		while true do
																			local t74_142_d1_1 = table.pack(e_1())

																			if t74_142_d1_1[1] then
																				v80 = t74_142_d1_1[3]
																				v80._w = 0
																				index = getmetatable(v80)

																				if index then
																					exitTo = 1
																					break
																				elseif v53(index) ~= "table" then
																					addSection3 = v80.AddSection

																					addSection4 = function(arg2, arg3)
																						local page = arg2.Page
																						arg2.Page = arg2.Frame
																						local v81, v82 = v57(addSection3, arg2, arg3)
																						arg2.Page = page
																						if v81 then
																							return v82
																						end
																						v58("[ByteSense] AddSection failed: " .. v55(v82))
																						return nil
																					end

																					v80.AddSection = addSection4
																				else
																					exitTo = 2
																					break
																				end
																			else
																				break
																			end
																		end

																		if exitTo == 1 then
																			exitTo2 = 1
																			break
																		elseif exitTo == 2 then
																			for k, v81 in v51(index) do
																				if v53(k) == "string" then
																					if k:sub(1, 3) == "Add" then
																						if v53(v81) == "function" then
																							if k ~= "AddColumns" then
																								n52 = tbl27[k] or 1

																								fn30 = function(arg2, ...)
																									arg2._w = arg2._w + n52
																									return v81(arg2, ...)
																								end

																								v80[k] = fn30
																							end
																						end
																					end
																				end
																			end

																			continue
																		end

																		break
																	end

																	if exitTo2 == 1 then
																		continue
																	end
																	break
																end
															end
														end
													end

													return v75[1], v75[2]
												end
											end
										end

										return v73, v73
									end
								end
							end

							toWidget2 = function(arg, arg2)
								if v54(arg) ~= "Color3" then
									if v53(arg) ~= "table" then
										if arg2 then
											return arg2
										end
									elseif arg.R then
										if arg.G then
											if arg.B then
												return v46.new(arg.R, arg.G, arg.B)
											end
										end

										if arg2 then
											return arg2
										end
									elseif arg2 then
										return arg2
									end

									return Color3.new(1, 1, 1)
								end

								return arg
							end

							tbl22 = {
								Enable = "Master switch. Nothing on this tab runs while it is off.",
								Key = "Unbound by default. Click, then press a key or mouse button. Backspace clears it, Esc cancels.",
								CamLock = "Turns your camera left/right toward the target. Never changes how far up or down you look.",
								CamStrength = "How much of the gap the camera closes each frame. 0.05 = very smooth, 1 = instant snap.",
								CharLock = "Turns your character to face the target (flat turn only, so you never tilt or fling).",
							}

							tbl23 = {
								Toggle = function(arg, arg2)
									local v73 = tbl15[arg2.Group]

									local v74 = arg:AddToggle({
										Title = arg2.Title,
										Description = arg2.Desc,
										Tooltip = arg2.Tip,
										Default = v73[arg2.Field] == true,
										Callback = function(arg3)
											v73[arg2.Field] = arg3
											if arg2.OnChange then
												arg2.OnChange(arg3)
												return
											end
										end,
									})

									return fn20(arg2.Group, arg2.Field, v74)
								end,
								Slider = function(arg, arg2)
									local v73 = tbl15[arg2.Group]

									local v74 = arg:AddSlider({
										Title = arg2.Title,
										Description = arg2.Desc,
										Tooltip = arg2.Tip,
										Min = arg2.Min,
										Max = arg2.Max,
										Increment = arg2.Inc or 1,
										Suffix = arg2.Suffix,
										Default = v73[arg2.Field],
										Callback = function(arg3)
											v73[arg2.Field] = arg3
											if arg2.OnChange then
												arg2.OnChange(arg3)
												return
											end
										end,
									})

									return fn20(arg2.Group, arg2.Field, v74)
								end,
							}

							do
								local function dropdown(arg, arg2)
									local v73 = tbl15[arg2.Group]
									local v74 = arg
									local addDropdown = arg.AddDropdown
									local tbl27 = { Title = arg2.Title, Description = arg2.Desc, Tooltip = arg2.Tip, Values = arg2.Values }
									local n53, callback

									if arg2.Display then
										local v75 = arg2.Display(v73[arg2.Field])

										if v75 then
											tbl27.Default = v75
										else
											tbl27.Default = v55(v73[arg2.Field])
										end
									else
										tbl27.Default = v55(v73[arg2.Field])
									end
									callback = function(arg3)
										if arg2.Number then
											arg3 = v56(arg3) or v73[arg2.Field]
										end

										if arg2.Store then
											arg3 = arg2.Store(arg3)
										end

										local v76 = v73
										local v77 = arg2

										v76[v77.Field] = arg3
										if arg2.OnChange then
											arg2.OnChange(arg3)
											return
										end
									end

									tbl27.Callback = callback
									local v75 = addDropdown(v74, tbl27)

									if v75 then
										if arg2.Display then
											v75._toWidget = arg2.Display
										elseif arg2.Number then
											v75._toWidget = v55
										end
									end

									if not arg2.Dynamic then
										local tbl28 = {}

										for _, value2 in v52(arg2.Values) do
											local v76

											if arg2.Number then
												v76 = v56(value2) or value2
											else
												v76 = value2
												tbl28[v76] = true
												continue
											end

											tbl28[v76] = true
										end

										tbl17[arg2.Group .. "_" .. arg2.Field] = tbl28
									end

									return fn20(arg2.Group, arg2.Field, v75)
								end

								tbl23.Dropdown = dropdown
							end
						end

						tbl23.Key = function(arg, arg2)
							local v73 = tbl15[arg2.Group]
							local v74 = arg
							local addKeybind = arg.AddKeybind
							local tbl27 = {}
							tbl27.Title = arg2.Title or "Activation Key"
							tbl27.Description = arg2.Desc
							tbl27.Tooltip = arg2.Tip or tbl22.Key
							tbl27.Default = toWidget(v73[arg2.Field])

							tbl27.Changed = function(arg3)
								v73[arg2.Field] = fn15(arg3)
							end

							local v75 = addKeybind(v74, tbl27)

							if v75 then
								v75._toWidget = toWidget
							end

							return fn20(arg2.Group, arg2.Field, v75)
						end

						tbl23.Color = function(arg, arg2)
							local v73 = tbl15[arg2.Group]

							local v74 = arg:AddColorPicker({
								Title = arg2.Title,
								Description = arg2.Desc,
								Tooltip = arg2.Tip,
								Default = toWidget2(v73[arg2.Field]),
								Callback = function(arg3)
									v73[arg2.Field] = { R = arg3.R, G = arg3.G, B = arg3.B }
									if arg2.OnChange then
										arg2.OnChange(arg3)
										return
									end
								end,
							})

							if v74 then
								v74._toWidget = toWidget2
							end

							return fn20(arg2.Group, arg2.Field, v74)
						end

						tbl23.MobileButton = function(arg, id, arg2, arg3, arg4, arg5)
							local tbl27 = arg5 or {}
							tbl27.id = id
							local v73 = nil

							return tbl23.Toggle(arg, {
								Group = id,
								Field = "MobileButtonEnabled",
								Title = "Mobile Button",
								Tip = (tbl27.tip or "Shows an on-screen button for " .. arg2 .. ". It fires the instant you touch it.") .. " Drag it to move it; style and size are in the Widgets tab.",
								OnChange = function(arg6)
									if arg6 then
										if not v73 then
											local v74, v75, v76 = createTechButton(arg2, arg3, function()
												if not tbl27.allowRagdoll then
													if ragdollPaused() then
														return
													end
												end

												arg4()
											end, tbl27)

											v73 = v76
											return
										end
									elseif v73 then
										v73()
										v73 = nil
										return
									end
								end,
							})
						end

						tbl23.OnBind = function(arg, arg2, arg3, arg4)
							UserInputService.InputBegan:Connect(function(input, gameProcessed)
								if gameProcessed or fn21(v63) then
									return
								end

								if fn16(input, tbl15[arg][arg2]) then
									if not arg4 then
										if ragdollPaused() then
											return
										end
									end

									arg3()
									return
								end
							end)
						end

						do
							local tbl27 = { stoppers = {}, was = false }

							tbl23.OnRagdoll = function(arg)
								v39.insert(tbl27.stoppers, arg)
							end

							local heartbeat2 = RunService.Heartbeat
							local connect = heartbeat2.Connect

							local v73 = fn14("core Heartbeat @1251", function()
								local v73 = ragdollPaused()

								if v73 then
									if not tbl27.was then
										for _, stopper in v52(tbl27.stoppers) do
											v42.spawn(v57, stopper)
										end
									end
								end

								tbl27.was = v73
							end)

							connect(heartbeat2, v73)
						end
					end

					do
						local function onBindRelease(arg, arg2, arg3)
							UserInputService.InputEnded:Connect(function(input)
								if fn16(input, tbl15[arg][arg2]) then
									arg3()
									return
								end
							end)
						end

						tbl23.OnBindRelease = onBindRelease
					end

					do
						local v73 = getClosestTarget
						local n51 = -1
						local flag5 = false

						getClosestTarget = function()
							local v74 = v41.clock()

							if v74 - n51 < 0.03 then
								if flag5 == false then
									return nil
								end

								if flag5.Parent then
									return flag5
								end
							end

							local flag6 = v73() or false
							n51 = v74
							flag5 = flag6
							local v75 = flag5
							if flag5 then
								return v75
							end
							return nil
						end
					end

					TargetLock = { player = nil, model = nil }

					TargetLock.active = function()
						local enabled = tbl15.Targeting.Enabled

						if enabled then
							enabled = TargetLock.player ~= nil
							if not enabled then
								return TargetLock.model ~= nil
							end
						end

						return enabled
					end

					do
						local function get()
							local character

							if TargetLock.player then
								character = TargetLock.player.Character

								if not character then
									character = TargetLock.model
									if not character then
										return nil
									end
								end
							else
								character = TargetLock.model
								if not character then
									return nil
								end
							end

							if character.Parent then
								local humanoid = character:FindFirstChildOfClass("Humanoid")
								local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

								if humanoid then
									if humanoidRootPart then
										if not (humanoid.Health <= 0) then
											if localPlayer.Character then
												local humanoidRootPart2 = localPlayer.Character:FindFirstChild("HumanoidRootPart")

												if humanoidRootPart2 then
													local magnitude = (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude
													local maxRange = tbl15.Targeting.MaxRange

													if maxRange and maxRange < magnitude or not maxRange and magnitude > 150 then
														return nil
													end
												end
											end

											return character
										end
									end

									return nil
								end

								return nil
							end

							return nil
						end

						TargetLock.get = get
					end
				end

				do
					local tbl27, fn29

					do
						do
							TargetLock.pick = function()
								local targeting = tbl15.Targeting

								if targeting.PickBy ~= "Player" then
									if localPlayer.Character then
										local humanoidRootPart = localPlayer.Character:FindFirstChild("HumanoidRootPart")

										if humanoidRootPart then
											local currentCamera = Workspace.CurrentCamera
											local v73, v74, n53, n54, fn30

											if currentCamera then
												local v75 = v44.new(currentCamera.ViewportSize.X / 2, currentCamera.ViewportSize.Y / 2)
												v73 = nil
												v74 = nil
												local huge = v38.huge

												fn30 = function(arg, arg2, arg3)
													local humanoidRootPart2 = arg:FindFirstChild("HumanoidRootPart")
													local humanoid = arg:FindFirstChildOfClass("Humanoid")

													if humanoidRootPart2 then
														if humanoid then
															if humanoid.Health > 0 then
																local magnitude = (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude
																local pickRange = targeting.PickRange

																if not (pickRange and pickRange < magnitude or not pickRange and magnitude > 60) then
																	local v76

																	if targeting.PickBy ~= "Screen Centre" then
																		v76 = huge

																		if arg2 + 428546146 ~= 484300507 then
																			if magnitude < v76 then
																				huge = magnitude
																				v73 = arg3
																				v74 = arg
																				return
																			end
																		elseif magnitude < v76 then
																			huge = magnitude
																			v73 = arg3
																			v74 = arg
																			return
																		end

																		return
																	end

																	local v77, v78 = currentCamera:WorldToViewportPoint(humanoidRootPart2.Position)

																	if v78 then
																		local new = v44.new

																		if arg2 + 415750649 ~= 86079394 then
																			magnitude = (new(v77.X, v77.Y) - v75).Magnitude
																			v76 = huge

																			if arg2 + 428546146 ~= 484300507 then
																				if magnitude < v76 then
																					huge = magnitude
																					v73 = arg3
																					v74 = arg
																					return
																				end
																			elseif magnitude < v76 then
																				huge = magnitude
																				v73 = arg3
																				v74 = arg
																				return
																			end

																			return
																		end
																	end

																	return
																end
															end

															return
														end

														return
													end
												end
											else
												local v75 = currentCamera
												v73 = nil
												v74 = nil
												local huge = v38.huge

												fn30 = function(arg, arg2, arg3)
													local humanoidRootPart2 = arg:FindFirstChild("HumanoidRootPart")
													local humanoid = arg:FindFirstChildOfClass("Humanoid")

													if humanoidRootPart2 then
														if humanoid then
															if humanoid.Health > 0 then
																local magnitude = (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude
																local pickRange = targeting.PickRange

																if not (pickRange and pickRange < magnitude or not pickRange and magnitude > 60) then
																	local v76

																	if targeting.PickBy == "Screen Centre" and currentCamera then
																		local v77, v78 = currentCamera:WorldToViewportPoint(humanoidRootPart2.Position)

																		if v78 then
																			local new = v44.new

																			if arg2 + 415750649 ~= 86079394 then
																				magnitude = (new(v77.X, v77.Y) - v75).Magnitude
																				v76 = huge

																				if arg2 + 428546146 ~= 484300507 then
																					if magnitude < v76 then
																						huge = magnitude
																						v73 = arg3
																						v74 = arg
																						return
																					end
																				elseif magnitude < v76 then
																					huge = magnitude
																					v73 = arg3
																					v74 = arg
																					return
																				end

																				return
																			end
																		end

																		return
																	end

																	v76 = huge

																	if arg2 + 428546146 ~= 484300507 then
																		if magnitude < v76 then
																			huge = magnitude
																			v73 = arg3
																			v74 = arg
																			return
																		end
																	elseif magnitude < v76 then
																		huge = magnitude
																		v73 = arg3
																		v74 = arg
																		return
																	end

																	return
																end
															end

															return
														end

														return
													end
												end
											end

											for _, player in v52(Players:GetPlayers()) do
												if player ~= localPlayer then
													if player.Character then
														fn30(player.Character, 422170333, player)
													end
												end
											end

											local live = Workspace:FindFirstChild("Live")

											if live then
												for _, child in v52(live:GetChildren()) do
													if child:IsA("Model") then
														if not Players:GetPlayerFromCharacter(child) then
															if child:FindFirstChildOfClass("Humanoid") then
																fn30(child, 422170333, nil)
															end
														end
													end
												end
											end
											if v73 then
												return v73, nil
											end

											return nil, v74
										end
									end

									return nil, nil
								end

								if targeting.PlayerName ~= "None" then
									local v73 = Players:FindFirstChild(targeting.PlayerName)

									if v73 then
										if v73:IsA("Player") then
											if v73 ~= localPlayer then
												return v73, nil
											end
										end
									end
								end

								return nil, nil
							end

							do
								local v73 = getClosestTarget

								getClosestTarget = function()
									if TargetLock.active() then
										return TargetLock.get()
									end
									return v73()
								end
							end
						end

						tbl27 = {
							subs = {},
							nsubs = 0,
							inst = {},
							time = {},
							head = 1,
							tail = 0,
							conn = nil,
							hb = nil,
						}

						do
							local n51 = 0.05
							local n52 = 0.0012
							fn29 = function()if  tbl27 .head> tbl27 .tail then return;end;local p= v41 .clock();local U,_,P,F=p- n51 , tbl27 .inst, tbl27 .time, tbl27 .subs;while true do local q,H= tbl27 .head, tbl27 .tail;if not(q<=H)then break;end;H= tbl27 .head;if P[H]>U then break;end;q=_[H];_[H]=nil;P[H]=nil; tbl27 .head=H+1;if q.Parent then for U,U in  v51 (F)do  v57 (U,q);end;end;if  v41 .clock()-p> n52  then break;end;end;if  tbl27 .head> tbl27 .tail then  tbl27 .head=1; tbl27 .tail=0;end;end
						end
					end

					local fn30, fn31

					do
						fn30 = function()
							if tbl27.conn then
								return
							end

							tbl27.conn = Workspace.DescendantAdded:Connect(function(descendant)
								local tail = tbl27.tail + 1
								tbl27.tail = tail
								local inst = tbl27.inst
								local time = tbl27.time
								local v73 = v41.clock()
								inst[tail] = descendant
								time[tail] = v73
							end)

							tbl27.hb = RunService.Heartbeat:Connect(fn29)
						end

						fn31 = function()
							if tbl27.conn then
								tbl27.conn:Disconnect()
								tbl27.conn = nil
							end

							if tbl27.hb then
								tbl27.hb:Disconnect()
								tbl27.hb = nil
							end

							local v73 = tbl27
							local v74 = tbl27
							local v75 = tbl27
							tbl27.inst = {}
							v73.time = {}
							v74.head = 1
							v75.tail = 0
						end
					end

					tbl23.Added = {}

					do
						local function sub(arg, arg2)
							if tbl27.subs[arg] == nil then
								tbl27.nsubs = tbl27.nsubs + 1
							end

							tbl27.subs[arg] = arg2
							fn30()
						end

						tbl23.Added.sub = sub
					end

					tbl23.Added.unsub = function(arg)
						if tbl27.subs[arg] ~= nil then
							tbl27.nsubs = tbl27.nsubs - 1
							tbl27.subs[arg] = nil
						end

						if tbl27.nsubs <= 0 then
							tbl27.nsubs = 0
							fn31()
							return
						end
					end
				end

				do
					local tbl27, tbl28, tbl29

					do
						do
							tbl23.Added.chunked = function(arg, arg2, arg3)
								v42.spawn(function()
									local v73 = v41.clock()
									t_1 = 1

									for i = 1, #arg do
										if arg3 then
											if arg3() then
												return
											end
										end

										v57(arg2, arg[i])

										if v41.clock() - v73 > 0.0015 then
											v42.wait()
											v73 = v41.clock()
										end
									end
								end)
							end

							tbl27 = { list = {}, blinkAcc = 0 }

							tbl28 = {
								"CFrame",
								"Velocity",
								"Lerp",
								"Impulse",
								"Blink",
							}

							tbl29 = {
								"Target",
								"Behind",
								"In Front",
								"Left",
								"Right",
								"Above",
								"Under",
							}

							do
								local tbl30 = {
									Target = "Target",
									Behind = "Behind Target",
									["In Front"] = "In Front Of Target",
									Under = "Target",
									Left = "Left Of Target",
									Right = "Right Of Target",
									Above = "Target",
								}

								local v73 = v59({}, { __mode = "k" })

								tbl27.eff = function(arg)
									local v74 = v41.clock()
									local v75 = v73[arg]

									if v75 then
										if v74 - v75.t < 0.2 then
											return v75.v
										end
									end

									local v76 = tbl27.effBuild(arg)
									v73[arg] = { t = v74, v = v76 }
									return v76
								end

								tbl27.effBuild = function(arg)
									local v74 = arg
									local magnetPullTo = v74.MagnetPullTo or "Target"
									local magnetDistance = v74.MagnetDistance or 3
									local magnetStrength = v74.MagnetStrength or 40
									local tbl31 = {}

									tbl31.MagnetAim = tbl30[magnetPullTo] or "Target"
									tbl31.MagnetOffset = magnetDistance
									local magnetAbove = magnetPullTo == "Above"
									local magnetStopDistance

									if magnetAbove then
										tbl31.MagnetAbove = magnetAbove
										tbl31.MagnetAboveHeight = magnetDistance
										tbl31.MagnetXStrength = magnetStrength
										tbl31.MagnetYStrength = magnetStrength
										magnetStopDistance = 0.75
									else
										tbl31.MagnetAbove = magnetPullTo == "Under"

										if magnetPullTo ~= "Under" then
											tbl31.MagnetAboveHeight = magnetDistance
											tbl31.MagnetXStrength = magnetStrength

											if magnetPullTo ~= "Above" and magnetPullTo ~= "Under" then
												tbl31.MagnetYStrength = magnetStrength * 0.6

												if magnetPullTo ~= "Target" then
													magnetStopDistance = 0.75
												else
													magnetStopDistance = magnetDistance
												end
											else
												tbl31.MagnetYStrength = magnetStrength
												magnetStopDistance = 0.75
											end
										else
											tbl31.MagnetAboveHeight = -magnetDistance or magnetDistance
											tbl31.MagnetXStrength = magnetStrength
											tbl31.MagnetYStrength = magnetStrength
											magnetStopDistance = 0.75
										end
									end

									tbl31.MagnetStopDistance = magnetStopDistance
									tbl31.MagnetTPDistance = magnetDistance
									local magnetMode

									if v74.MagnetFacing then
										magnetMode = "Facing In Range"
									else
										magnetMode = "In Range"
									end

									tbl31.MagnetMode = magnetMode
									tbl31.MagnetFOV = 80
									tbl31.MagnetStartDelay = 0
									tbl31.MagnetDuration = 0
									tbl31.MagnetDashOnly = false
									tbl31.MagnetTPWaitDash = false
									tbl31.MagnetTPDelay = 0
									return v59(tbl31, { __index = v74 })
								end
							end
						end

						tbl27.steerDash = function(arg, arg2, arg3, arg4, arg5)
							if arg.MagnetSteerDash then
								if not (arg4 <= 0) then
									local n51 = 1 - v38.exp(-((arg.MagnetXStrength or 40) / 12) * arg5)

									local function fn29(arg7)
										local v73 = v43.new(arg7.X, 0, arg7.Z)
										local magnitude = v73.Magnitude
										if magnitude < 5 then
											return nil, 174489437
										end
										local v74 = v73.Unit:Lerp(arg3, n51)

										if v74.Magnitude < 0.001 then
											v74 = arg3
										end

										return v74.Unit * magnitude + v43.new(0, arg7.Y, 0), 174489437
									end

									local flag5 = false

									for _, child in v52(arg2:GetChildren()) do
										if child:IsA("BodyVelocity") then
											local v73, v74 = fn29(child.Velocity)

											if v73 then
												child.Velocity = v73
												flag5 = true
											end
										elseif child:IsA("LinearVelocity") then
											if child.Enabled then
												local v73, v74 = v57(function()
													return child.VelocityConstraintMode
												end)

												if v73 then
													if v74 == v49.VelocityConstraintMode.Vector then
														local v75, v76 = fn29(child.VectorVelocity)

														if v75 then
															child.VectorVelocity = v75
															flag5 = true
														end
													end
												end
											end
										end
									end

									return flag5
								end
							end

							return false
						end

						tbl27.register = function(arg, arg2, arg3, arg4)
							v39.insert(tbl27.list, { group = arg, active = arg2, target = arg3, events = arg4 })
						end

						do
							local tbl30 = {}

							tbl27.dashIds = function(arg)
								local v73 = v55(arg.MagnetDashIds or "")
								local v74 = tbl30[v73]
								if v74 then
									return v74
								end
								local tbl31 = {}

								for match in v73:gmatch("%d+") do
									tbl31[match] = true
								end

								tbl30[v73] = tbl31
								return tbl31
							end
						end
					end

					tbl27.dashPlaying = function(arg, arg2)
						if arg2 then
							local v73 = tbl27.dashIds(arg)
							local playingAnimationTracks = arg2:GetPlayingAnimationTracks()
							t_1 = 1

							for i = 1, #playingAnimationTracks do
								local animation = playingAnimationTracks[i].Animation

								if animation then
									local match = v55(animation.AnimationId):match("%d+")

									if match then
										if v73[match] then
											return true
										end
									end
								end
							end

							return false
						end

						return false
					end

					tbl27.showAnims = function()
						if tbl27.animConn then
							return
						end

						if localPlayer.Character then
							local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid")

							if humanoid then
								local animator = humanoid:FindFirstChildOfClass("Animator")

								if animator then
									local tbl30 = {}

									v63:Notify({
										Title = "Show My Animations",
										Content = "Recording for 10s. Do your dashes now.",
										Type = "info",
										Duration = 2,
									})

									tbl27.animConn = animator.AnimationPlayed:Connect(function(arg)
										if arg.Animation then
											local match = v55(arg.Animation.AnimationId):match("%d+")

											if match then
												if not tbl30[match] then
													tbl30[match] = true
													print("[ByteSense] animation played: " .. match)
													v63:Notify({ Title = "Animation", Content = match, Type = "info", Duration = 4 })
												end
												return
											end
										end
									end)

									v42.delay(10, function()
										if tbl27.animConn then
											tbl27.animConn:Disconnect()
											tbl27.animConn = nil
										end

										local tbl31 = {}

										for k in v51(tbl30) do
											tbl31[#tbl31 + 1] = k
										end

										if #tbl31 > 0 then
											if v53(setclipboard) == "function" then
												v57(setclipboard, v39.concat(tbl31, ", "))
											end
										end

										local v73 = v63
										local notify = v63.Notify
										local tbl32 = { Title = "Show My Animations" }
										local content

										if #tbl31 > 0 then
											content = "Done. " .. #tbl31 .. " IDs copied to your clipboard."
										else
											content = "Done. No animations played."
										end

										tbl32.Content = content
										tbl32.Type = "success"
										tbl32.Duration = 3
										notify(v73, tbl32)
									end)

									return
								end
							end
						end
					end

					tbl27.stageTime = function(arg, arg2)
						if arg.events then
							for _, event in v52(arg.events) do
								if event[1] ~= arg2 then
									continue
								end
								local v73, v74 = v57(event[2])

								if v73 then
									local v75 = v56(v74)
									if v75 then
										return v75
									end
								end

								return 0
							end

							return 0
						end

						return 0
					end

					tbl27.inWindow = function(arg, arg2)
						if arg.events then
							if arg.startT then
								local v73 = tbl27.stageTime(arg, arg2.MagnetStartAt)
								local magnetStartDelay = arg2.MagnetStartDelay
								local n51 = v73 + (magnetStartDelay or 0)
								local startT = arg.startT
								local n52 = v41.clock() - startT
								if n52 < n51 then
									return false
								end
								local magnetDuration = arg2.MagnetDuration or 0
								local flag5 = magnetDuration <= 0
								if flag5 then
									return flag5
								end
								return n52 <= n51 + magnetDuration
							end

							return true
						end

						return true
					end

					tbl27.aimPoint = function(arg, arg2, arg3)
						local v73 = arg
						local v74 = arg2
						local v75 = arg3
						local position = v74.Position
						local magnetAim = v73.MagnetAim

						if magnetAim then
							if magnetAim ~= "Target" then
								local cFrame = v74.CFrame
								local magnetOffset = v73.MagnetOffset or 3

								local n52 = v43.new(cFrame.LookVector.X, 0, cFrame.LookVector.Z)
								local v77 = v43.new(cFrame.RightVector.X, 0, cFrame.RightVector.Z)

								if n52.Magnitude < 0.001 then
									n52 = (v75 - position) * Vector3.new(1, 0, 1)
								end

								local unit

								if n52.Magnitude > 0.001 then
									unit = n52.Unit or Vector3.zero
								else
									unit = Vector3.zero
								end

								local unit2

								if v77.Magnitude > 0.001 then
									unit2 = v77.Unit

									if not unit2 then
										unit2 = Vector3.zero
									end
								else
									unit2 = Vector3.zero
								end
								if magnetAim ~= "Behind Target" then
									if magnetAim ~= "In Front Of Target" then
										if magnetAim ~= "Left Of Target" then
											if magnetAim == "Right Of Target" then
												position += unit2 * magnetOffset
											end
										else
											position -= unit2 * magnetOffset
										end
									else
										position += unit * magnetOffset
									end
								else
									position -= unit * magnetOffset
								end
							end
						end

						if v73.MagnetAbove then
							return position + v43.new(0, v73.MagnetAboveHeight or 3, 0)
						end
						return position
					end

					tbl27.pull = function(arg, arg2, arg3, arg4)
						local v73 = arg
						local v74 = arg2
						local v75 = arg4

						local n53 = arg3 - v74.Position
						local v76 = v43.new(n53.X, 0, n53.Z)

						local magnitude = v76.Magnitude
						local v77 = v38.max(0, magnitude - (v73.MagnetStopDistance or 3))
						local unit

						if magnitude > 0.001 then
							unit = v76.Unit or Vector3.zero
						else
							unit = Vector3.zero
						end

						local magnetXStrength = v73.MagnetXStrength or 0
						local magnetYStrength = v73.MagnetYStrength
						local flag5, n55, vector

						if magnetYStrength then
							if v73.MagnetAbove and magnetYStrength <= 0 then
								magnetYStrength = v38.max(magnetXStrength, 30)
								flag5 = v38.abs(n53.Y) > 0.5

								if flag5 then
									n55 = v38.clamp(n53.Y * 4, -magnetYStrength, magnetYStrength)

									if not n55 then
										n55 = 0
									end
								else
									n55 = 0
								end
							else
								flag5 = magnetYStrength > 0

								if flag5 then
									flag5 = v38.abs(n53.Y) > 0.5

									if flag5 then
										n55 = v38.clamp(n53.Y * 4, -magnetYStrength, magnetYStrength)

										if not n55 then
											n55 = 0
										end
									else
										n55 = 0
									end
								else
									n55 = 0
								end
							end
						else
							magnetYStrength = 0

							if v73.MagnetAbove then
								magnetYStrength = v38.max(magnetXStrength, 30)
								flag5 = v38.abs(n53.Y) > 0.5

								if flag5 then
									n55 = v38.clamp(n53.Y * 4, -magnetYStrength, magnetYStrength)

									if not n55 then
										n55 = 0
									end
								else
									n55 = 0
								end
							else
								flag5 = magnetYStrength > 0
								n55 = 0
							end
						end
						if v77 > 0 then
							vector = unit * magnetXStrength or Vector3.zero
						else
							vector = Vector3.zero
						end

						local magnetMethod = v73.MagnetMethod or "CFrame"
						local assemblyLinearVelocity, n56, n57, blinkAcc, v78, cFrame, new, n58, n59, assemblyMass, n60, n61, n62, n63, n64, n65, n66, cFrame2, new2, n67, n68, n69, n70, n71, n72, y, n73

						if tbl27.steerDash(v73, v74, unit, v77, v75) then
							local assemblyLinearVelocity2, n74, x, y2, n75, z

							if magnetMethod ~= "Velocity" then
								if magnetMethod ~= "Impulse" then
									assemblyLinearVelocity = v74.AssemblyLinearVelocity

									if magnetMethod ~= "CFrame" then
										if magnetMethod ~= "Velocity" then
											if magnetMethod ~= "Lerp" then
												if magnetMethod ~= "Impulse" then
													if magnetMethod == "Blink" then
														tbl27.blinkAcc = tbl27.blinkAcc + v75

														if tbl27.blinkAcc >= 0.12 then
															blinkAcc = tbl27.blinkAcc
															tbl27.blinkAcc = 0
															v78 = v38.min(v77, magnetXStrength * blinkAcc)
															cFrame = v74.CFrame
															new = v43.new
															n58 = unit.X * v78

															if flag5 then
																n59 = v38.clamp(n53.Y, -magnetYStrength * blinkAcc, magnetYStrength * blinkAcc) or 0
															else
																n59 = 0
																v74.CFrame = cFrame + new(n58, n59, unit.Z * v78)

																return true
															end

															v74.CFrame = cFrame + new(n58, n59, unit.Z * v78)
														end
													end
												else
													assemblyMass = v74.AssemblyMass
													n60 = 1 - v38.exp(-6 * v75)

													if magnetXStrength > 0 then
														n62 = (vector.X - assemblyLinearVelocity.X) * n60

														if n62 then
															n63 = (vector.Z - assemblyLinearVelocity.Z) * n60

															if n63 then
																if flag5 then
																	n64 = (n55 - assemblyLinearVelocity.Y) * n60 or 0
																else
																	n64 = 0
																	v74:ApplyImpulse(v43.new(n62, n64, n63) * assemblyMass)
																	return true
																end
															else
																n63 = 0

																if flag5 then
																	n64 = (n55 - assemblyLinearVelocity.Y) * n60

																	if not n64 then
																		n64 = 0
																		v74:ApplyImpulse(v43.new(n62, n64, n63) * assemblyMass)
																		return true
																	end
																else
																	n64 = 0
																	v74:ApplyImpulse(v43.new(n62, n64, n63) * assemblyMass)
																	return true
																end
															end
														else
															n62 = 0
															n63 = (vector.Z - assemblyLinearVelocity.Z) * n60

															if not n63 then
																n63 = 0
															end
															if flag5 then
																n64 = (n55 - assemblyLinearVelocity.Y) * n60

																if not n64 then
																	n64 = 0
																	v74:ApplyImpulse(v43.new(n62, n64, n63) * assemblyMass)
																	return true
																end
															else
																n64 = 0
																v74:ApplyImpulse(v43.new(n62, n64, n63) * assemblyMass)
																return true
															end
														end
													else
														n62 = 0

														if magnetXStrength > 0 then
															n63 = (vector.Z - assemblyLinearVelocity.Z) * n60

															if not n63 then
																n63 = 0

																if flag5 then
																	n64 = (n55 - assemblyLinearVelocity.Y) * n60

																	if not n64 then
																		n64 = 0
																		v74:ApplyImpulse(v43.new(n62, n64, n63) * assemblyMass)
																		return true
																	end
																else
																	n64 = 0
																	v74:ApplyImpulse(v43.new(n62, n64, n63) * assemblyMass)
																	return true
																end

																v74:ApplyImpulse(v43.new(n62, n64, n63) * assemblyMass)
																return true
															end

															if flag5 then
																n64 = (n55 - assemblyLinearVelocity.Y) * n60

																if n64 then
																	v74:ApplyImpulse(v43.new(n62, n64, n63) * assemblyMass)
																	return true
																end
															end
														else
															n63 = 0

															if flag5 then
																n64 = (n55 - assemblyLinearVelocity.Y) * n60 or 0
															else
																n64 = 0
																v74:ApplyImpulse(v43.new(n62, n64, n63) * assemblyMass)
																return true
															end

															v74:ApplyImpulse(v43.new(n62, n64, n63) * assemblyMass)
															return true
														end

														n64 = 0
													end
													v74:ApplyImpulse(v43.new(n62, n64, n63) * assemblyMass)
													return true
												end
											else
												n65 = 1 - v38.exp(-(magnetXStrength / 20) * v75)
												n66 = 1 - v38.exp(-(magnetYStrength / 20) * v75)
												cFrame2 = v74.CFrame
												new2 = v43.new
												n67 = unit.X * v77 * n65

												if flag5 then
													n68 = n53.Y * n66 or 0
												else
													n68 = 0
													v74.CFrame = cFrame2 + new2(n67, n68, unit.Z * v77 * n65)
													return true
												end

												v74.CFrame = cFrame2 + new2(n67, n68, unit.Z * v77 * n65)
											end

											return true
										end

										n70 = 1 - v38.exp(-10 * v75)

										if magnetXStrength > 0 then
											n71 = assemblyLinearVelocity.X + (vector.X - assemblyLinearVelocity.X) * n70

											if n71 then
												n72 = assemblyLinearVelocity.Z + (vector.Z - assemblyLinearVelocity.Z) * n70

												if n72 then
													if flag5 then
														y = assemblyLinearVelocity.Y + (n55 - assemblyLinearVelocity.Y) * n70 or assemblyLinearVelocity.Y
													else
														y = assemblyLinearVelocity.Y
														v74.AssemblyLinearVelocity = v43.new(n71, y, n72)
														return true
													end
												else
													n72 = assemblyLinearVelocity.Z

													if flag5 then
														y = assemblyLinearVelocity.Y + (n55 - assemblyLinearVelocity.Y) * n70

														if not y then
															y = assemblyLinearVelocity.Y
															v74.AssemblyLinearVelocity = v43.new(n71, y, n72)
															return true
														end
													else
														y = assemblyLinearVelocity.Y
														v74.AssemblyLinearVelocity = v43.new(n71, y, n72)
														return true
													end
												end
											else
												n71 = assemblyLinearVelocity.X
												n72 = assemblyLinearVelocity.Z + (vector.Z - assemblyLinearVelocity.Z) * n70

												if not n72 then
													n72 = assemblyLinearVelocity.Z
												end
												if flag5 then
													y = assemblyLinearVelocity.Y + (n55 - assemblyLinearVelocity.Y) * n70

													if not y then
														y = assemblyLinearVelocity.Y
														v74.AssemblyLinearVelocity = v43.new(n71, y, n72)
														return true
													end
												else
													y = assemblyLinearVelocity.Y
													v74.AssemblyLinearVelocity = v43.new(n71, y, n72)
													return true
												end
											end
										else
											n71 = assemblyLinearVelocity.X

											if magnetXStrength > 0 then
												n72 = assemblyLinearVelocity.Z + (vector.Z - assemblyLinearVelocity.Z) * n70

												if not n72 then
													n72 = assemblyLinearVelocity.Z

													if flag5 then
														y = assemblyLinearVelocity.Y + (n55 - assemblyLinearVelocity.Y) * n70

														if not y then
															y = assemblyLinearVelocity.Y
															v74.AssemblyLinearVelocity = v43.new(n71, y, n72)
															return true
														end
													else
														y = assemblyLinearVelocity.Y
														v74.AssemblyLinearVelocity = v43.new(n71, y, n72)
														return true
													end

													v74.AssemblyLinearVelocity = v43.new(n71, y, n72)
													return true
												end

												if flag5 then
													y = assemblyLinearVelocity.Y + (n55 - assemblyLinearVelocity.Y) * n70

													if y then
														v74.AssemblyLinearVelocity = v43.new(n71, y, n72)
														return true
													end
												end
											else
												n72 = assemblyLinearVelocity.Z

												if flag5 then
													y = assemblyLinearVelocity.Y + (n55 - assemblyLinearVelocity.Y) * n70 or assemblyLinearVelocity.Y
												else
													y = assemblyLinearVelocity.Y
													v74.AssemblyLinearVelocity = v43.new(n71, y, n72)
													return true
												end

												v74.AssemblyLinearVelocity = v43.new(n71, y, n72)
												return true
											end

											y = assemblyLinearVelocity.Y
										end
										v74.AssemblyLinearVelocity = v43.new(n71, y, n72)
										return true
									end

									n73 = vector * v75

									if v77 < n73.Magnitude then
										n73 = unit * v77
									end

									v74.CFrame = v74.CFrame + v43.new(n73.X, n55 * v75, n73.Z)
									return true
								end
							end
							if flag5 then
								assemblyLinearVelocity2 = v74.AssemblyLinearVelocity

								x = assemblyLinearVelocity2.X
								y2 = assemblyLinearVelocity2.Y
								n75 = n55 - assemblyLinearVelocity2.Y
								z = assemblyLinearVelocity2.Z
								v74.AssemblyLinearVelocity = v43.new(x, y2 + n75 * (1 - v38.exp(-10 * v75)), z)
								return true
							end
						else
							assemblyLinearVelocity = v74.AssemblyLinearVelocity

							if magnetMethod ~= "CFrame" then
								if magnetMethod ~= "Velocity" then
									if magnetMethod ~= "Lerp" then
										if magnetMethod ~= "Impulse" then
											if magnetMethod == "Blink" then
												tbl27.blinkAcc = tbl27.blinkAcc + v75

												if tbl27.blinkAcc >= 0.12 then
													blinkAcc = tbl27.blinkAcc
													tbl27.blinkAcc = 0
													v78 = v38.min(v77, magnetXStrength * blinkAcc)
													cFrame = v74.CFrame
													new = v43.new
													n58 = unit.X * v78

													if flag5 then
														n59 = v38.clamp(n53.Y, -magnetYStrength * blinkAcc, magnetYStrength * blinkAcc) or 0
													else
														n59 = 0
														v74.CFrame = cFrame + new(n58, n59, unit.Z * v78)

														return true
													end

													v74.CFrame = cFrame + new(n58, n59, unit.Z * v78)
												end
											end
										else
											assemblyMass = v74.AssemblyMass
											n60 = 1 - v38.exp(-6 * v75)

											if magnetXStrength > 0 then
												n62 = (vector.X - assemblyLinearVelocity.X) * n60

												if not n62 then
													n62 = 0
												end
												n63 = (vector.Z - assemblyLinearVelocity.Z) * n60

												if not n63 then
													n63 = 0
												end
											else
												n62 = 0

												if magnetXStrength > 0 then
													n63 = (vector.Z - assemblyLinearVelocity.Z) * n60

													if not n63 then
														n63 = 0
													end
												else
													n63 = 0
												end
											end
											if flag5 then
												n64 = (n55 - assemblyLinearVelocity.Y) * n60

												if not n64 then
													n64 = 0
													v74:ApplyImpulse(v43.new(n62, n64, n63) * assemblyMass)
													return true
												end
											else
												n64 = 0
												v74:ApplyImpulse(v43.new(n62, n64, n63) * assemblyMass)
												return true
											end

											v74:ApplyImpulse(v43.new(n62, n64, n63) * assemblyMass)
											return true
										end
									else
										n65 = 1 - v38.exp(-(magnetXStrength / 20) * v75)
										n66 = 1 - v38.exp(-(magnetYStrength / 20) * v75)
										cFrame2 = v74.CFrame
										new2 = v43.new
										n67 = unit.X * v77 * n65

										if flag5 then
											n68 = n53.Y * n66 or 0
										else
											n68 = 0
											v74.CFrame = cFrame2 + new2(n67, n68, unit.Z * v77 * n65)
											return true
										end

										v74.CFrame = cFrame2 + new2(n67, n68, unit.Z * v77 * n65)
									end

									return true
								end

								n70 = 1 - v38.exp(-10 * v75)

								if magnetXStrength > 0 then
									n71 = assemblyLinearVelocity.X + (vector.X - assemblyLinearVelocity.X) * n70

									if not n71 then
										n71 = assemblyLinearVelocity.X
									end
									n72 = assemblyLinearVelocity.Z + (vector.Z - assemblyLinearVelocity.Z) * n70

									if not n72 then
										n72 = assemblyLinearVelocity.Z
									end
								else
									n71 = assemblyLinearVelocity.X

									if magnetXStrength > 0 then
										n72 = assemblyLinearVelocity.Z + (vector.Z - assemblyLinearVelocity.Z) * n70

										if not n72 then
											n72 = assemblyLinearVelocity.Z
										end
									else
										n72 = assemblyLinearVelocity.Z
									end
								end
								if flag5 then
									y = assemblyLinearVelocity.Y + (n55 - assemblyLinearVelocity.Y) * n70

									if not y then
										y = assemblyLinearVelocity.Y
										v74.AssemblyLinearVelocity = v43.new(n71, y, n72)
										return true
									end
								else
									y = assemblyLinearVelocity.Y
									v74.AssemblyLinearVelocity = v43.new(n71, y, n72)
									return true
								end

								v74.AssemblyLinearVelocity = v43.new(n71, y, n72)
								return true
							end

							n73 = vector * v75

							if v77 < n73.Magnitude then
								n73 = unit * v77
							end

							v74.CFrame = v74.CFrame + v43.new(n73.X, n55 * v75, n73.Z)
						end
						return true
					end

					tbl27.teleport = function(arg, arg2, arg3)
						local v73 = arg
						local v74 = arg2
						local v75 = arg3
						local v76, humanoidRootPart, magnitude, magnetTPRange, str4, format, v77, floor, magnetTPRange2, v78, magnetAim, new, x, y, magnetAboveHeight, v79, magnitude2, n53, n54, v80, n55, unit, min, magnetTPDistance

						if v73.target then
							v76 = v73.target()
							local v81

							if v76 then
								humanoidRootPart = v76:FindFirstChild("HumanoidRootPart")

								if humanoidRootPart then
									magnitude = (humanoidRootPart.Position - v75.Position).Magnitude
									magnetTPRange = v74.MagnetTPRange

									if magnetTPRange and magnetTPRange < magnitude or not magnetTPRange and magnitude > 30 then
										str4 = "target is %d studs away (TP Range %d)"
										format = ("target is %d studs away (TP Range %d)").format
										v77 = v38.floor(magnitude)
										floor = v38.floor
										magnetTPRange2 = v74.MagnetTPRange or 30
										return false, format(str4, v77, floor(magnetTPRange2))
									end

									v81 = tbl27
									v78 = v81.aimPoint(v74, humanoidRootPart, v75.Position)
									magnetAim = v74.MagnetAim

									if magnetAim then
										if magnetAim == "Target" then
											n54 = v75.Position - v78
											v80 = v43.new(n54.X, 0, n54.Z)

											if v80.Magnitude > 0.001 then
												unit = v80.Unit
												min = v38.min
												magnetTPDistance = v74.MagnetTPDistance or 4
												v78 += unit * min(magnetTPDistance, v80.Magnitude)
											end
										end

										new = v43.new
										x = v78.X
										y = humanoidRootPart.Position.Y

										if v74.MagnetAbove then
											magnetAboveHeight = v74.MagnetAboveHeight or 3
										else
											magnetAboveHeight = 0
										end

										v79 = new(x, y + magnetAboveHeight, v78.Z)
										magnitude2 = (v79 - v75.Position).Magnitude
										n53 = v75.CFrame - v75.Position
										v75.CFrame = v45.new(v79) * n53
										return true, ("teleported %.1f studs to %s"):format(magnitude2, v76.Name)
									end

									n54 = v75.Position - v78
									v80 = v43.new(n54.X, 0, n54.Z)

									if v80.Magnitude > 0.001 then
										unit = v80.Unit
										min = v38.min
										magnetTPDistance = v74.MagnetTPDistance or 4
										v78 += unit * min(magnetTPDistance, v80.Magnitude)
									end

									new = v43.new
									x = v78.X
									y = humanoidRootPart.Position.Y

									if v74.MagnetAbove then
										magnetAboveHeight = v74.MagnetAboveHeight or 3
									else
										magnetAboveHeight = 0
									end

									v79 = new(x, y + magnetAboveHeight, v78.Z)
									magnitude2 = (v79 - v75.Position).Magnitude
									n53 = v75.CFrame - v75.Position
									v75.CFrame = v45.new(v79) * n53
									return true, ("teleported %.1f studs to %s"):format(magnitude2, v76.Name)
								end
							else
								v76 = getClosestTarget()

								if v76 then
									humanoidRootPart = v76:FindFirstChild("HumanoidRootPart")

									if humanoidRootPart then
										magnitude = (humanoidRootPart.Position - v75.Position).Magnitude
										magnetTPRange = v74.MagnetTPRange

										if magnetTPRange and magnetTPRange < magnitude or not magnetTPRange and magnitude > 30 then
											str4 = "target is %d studs away (TP Range %d)"
											format = ("target is %d studs away (TP Range %d)").format
											v77 = v38.floor(magnitude)
											floor = v38.floor
											magnetTPRange2 = v74.MagnetTPRange or 30
											return false, format(str4, v77, floor(magnetTPRange2))
										end

										v81 = tbl27
										v78 = v81.aimPoint(v74, humanoidRootPart, v75.Position)
										magnetAim = v74.MagnetAim

										if magnetAim then
											if magnetAim == "Target" then
												n54 = v75.Position - v78
												v80 = v43.new(n54.X, 0, n54.Z)

												if v80.Magnitude > 0.001 then
													unit = v80.Unit
													min = v38.min
													magnetTPDistance = v74.MagnetTPDistance or 4
													v78 += unit * min(magnetTPDistance, v80.Magnitude)
												end

												new = v43.new
												x = v78.X
												y = humanoidRootPart.Position.Y

												if v74.MagnetAbove then
													magnetAboveHeight = v74.MagnetAboveHeight or 3
												else
													magnetAboveHeight = 0
												end

												v79 = new(x, y + magnetAboveHeight, v78.Z)
												magnitude2 = (v79 - v75.Position).Magnitude
												n53 = v75.CFrame - v75.Position
												v75.CFrame = v45.new(v79) * n53
												return true, ("teleported %.1f studs to %s"):format(magnitude2, v76.Name)
											end
										else
											n54 = v75.Position - v78
											v80 = v43.new(n54.X, 0, n54.Z)

											if v80.Magnitude > 0.001 then
												unit = v80.Unit
												min = v38.min
												magnetTPDistance = v74.MagnetTPDistance or 4
												v78 += unit * min(magnetTPDistance, v80.Magnitude)
											end
										end

										new = v43.new
										x = v78.X
										y = humanoidRootPart.Position.Y

										if v74.MagnetAbove then
											magnetAboveHeight = v74.MagnetAboveHeight or 3
										else
											magnetAboveHeight = 0
										end

										v79 = new(x, y + magnetAboveHeight, v78.Z)
										magnitude2 = (v79 - v75.Position).Magnitude
										n53 = v75.CFrame - v75.Position
										v75.CFrame = v45.new(v79) * n53
										return true, ("teleported %.1f studs to %s"):format(magnitude2, v76.Name)
									end
								end
							end
						else
							v76 = getClosestTarget()

							if v76 then
								humanoidRootPart = v76:FindFirstChild("HumanoidRootPart")

								if humanoidRootPart then
									magnitude = (humanoidRootPart.Position - v75.Position).Magnitude
									magnetTPRange = v74.MagnetTPRange

									if magnetTPRange then
										if magnetTPRange < magnitude then
											str4 = "target is %d studs away (TP Range %d)"
											format = ("target is %d studs away (TP Range %d)").format
											v77 = v38.floor(magnitude)
											floor = v38.floor
											magnetTPRange2 = v74.MagnetTPRange or 30
											return false, format(str4, v77, floor(magnetTPRange2))
										end
									elseif magnitude > 30 then
										return false, ("target is %d studs away (TP Range %d)"):format(v38.floor(magnitude), v38.floor(v74.MagnetTPRange or 30))
									end

									v78 = tbl27.aimPoint(v74, humanoidRootPart, v75.Position)
									magnetAim = v74.MagnetAim

									if magnetAim then
										if magnetAim == "Target" then
											n54 = v75.Position - v78
											v80 = v43.new(n54.X, 0, n54.Z)

											if v80.Magnitude > 0.001 then
												unit = v80.Unit
												min = v38.min
												magnetTPDistance = v74.MagnetTPDistance or 4
												v78 += unit * min(magnetTPDistance, v80.Magnitude)
											end

											new = v43.new
											x = v78.X
											y = humanoidRootPart.Position.Y

											if v74.MagnetAbove then
												magnetAboveHeight = v74.MagnetAboveHeight or 3
											else
												magnetAboveHeight = 0
											end

											v79 = new(x, y + magnetAboveHeight, v78.Z)
											magnitude2 = (v79 - v75.Position).Magnitude
											n53 = v75.CFrame - v75.Position
											v75.CFrame = v45.new(v79) * n53
											return true, ("teleported %.1f studs to %s"):format(magnitude2, v76.Name)
										end
									else
										n54 = v75.Position - v78
										v80 = v43.new(n54.X, 0, n54.Z)

										if v80.Magnitude > 0.001 then
											v78 += v80.Unit * v38.min(v74.MagnetTPDistance or 4, v80.Magnitude)
										end
									end

									new = v43.new
									x = v78.X
									y = humanoidRootPart.Position.Y

									if v74.MagnetAbove then
										magnetAboveHeight = v74.MagnetAboveHeight or 3
									else
										magnetAboveHeight = 0
									end

									v79 = new(x, y + magnetAboveHeight, v78.Z)
									magnitude2 = (v79 - v75.Position).Magnitude
									n53 = v75.CFrame - v75.Position
									v75.CFrame = v45.new(v79) * n53
									return true, ("teleported %.1f studs to %s"):format(magnitude2, v76.Name)
								end
							end
						end

						return false, "no target"
					end

					tbl27.tpNote = function(arg, arg2, arg3)
						if tbl15[arg.group].MagnetTPDebug then
							v63:Notify({
								Title = "Teleport First (" .. arg.group .. ")",
								Content = arg2,
								Type = arg3 or "info",
								Duration = 2.5,
							})

							return
						end
					end

					tbl27.step = function(arg)
						local character = localPlayer.Character

						if character then
							local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

							if humanoidRootPart then
								if not isRagdolled(character) then
									for _, v73 in v52(tbl27.list) do
										local v74, v75 = v57(v73.active)
										local rawPrev

										if v74 and v75 then
											rawPrev = true
										else
											rawPrev = false
										end

										local v76 = v41.clock()

										if rawPrev then
											if not v73.rawPrev then
												v73.startT = nil
												v73.tpDone = nil
												v73.facingLocked = nil
											end

											v73.rawPrev = rawPrev
											v73.lastOn = v76
										else
											v73.rawPrev = rawPrev
										end

										local v77 = v56(tbl15[v73.group].MagnetAfter)

										if v77 then
											rawPrev = rawPrev or v77 > 0 and v73.lastOn ~= nil and v76 - v73.lastOn <= v77
										else
											rawPrev = rawPrev or 0 > 0
										end

										v73.running = rawPrev

										if v73.running then
											v73.startT = v73.startT or v41.clock()
										else
											v73.startT = nil
											v73.tpDone = nil
											v73.dashSeen = nil
											v73.dashOver = nil
											v73.tpWarned = nil
											v73.facingLocked = nil
										end
									end

									local humanoid = character:FindFirstChildOfClass("Humanoid")

									for _, v73 in v52(tbl27.list) do
										local v74 = tbl27.eff(tbl15[v73.group])
										v73.dashOk = true
										v73.dashNow = true
										local magnetDashOnly = v74.MagnetEnabled and v74.MagnetDashOnly
										local flag5 = v74.MagnetTeleport and v74.MagnetTPWaitDash and not v73.tpDone

										if v73.running then
											local dashNow

											if magnetDashOnly then
												dashNow = tbl27.dashPlaying(v74, humanoid)

												if dashNow then
													v73.dashSeen = true
													dashNow = not v73.dashOver
												elseif v73.dashSeen then
													v73.dashOver = true
												end

												v73.dashNow = dashNow
												v73.dashOk = v73.dashNow
											elseif flag5 then
												dashNow = tbl27.dashPlaying(v74, humanoid)

												if dashNow then
													v73.dashSeen = true
													dashNow = not v73.dashOver
												elseif v73.dashSeen then
													v73.dashOver = true
												end

												v73.dashNow = dashNow
											end
										end
									end

									for _, v73 in v52(tbl27.list) do
										local v74 = tbl27.eff(tbl15[v73.group])

										if v73.running then
											if not v73.tpDone then
												if v74.MagnetTeleport then
													if v74.Enabled ~= false then
														local startT = v73.startT
														local flag5 = v41.clock() - startT >= tbl27.stageTime(v73, v74.MagnetTPAt) + (v74.MagnetTPDelay or 0)
														local v75, v76, v77, tpNote, str4, str5

														if v74.MagnetTPWaitDash then
															local dashNow = v73.dashNow

															if flag5 then
																if dashNow then
																	v73.tpDone = true
																	v75, v76, v77 = v57(tbl27.teleport, v73, v74, humanoidRootPart)

																	if v75 then
																		tpNote = tbl27.tpNote

																		if v76 then
																			str4 = v77

																			if not str4 then
																				str4 = "skipped: " .. v55(v77)
																			end
																			str5 = "success"
																			tpNote(v73, str4, str5)
																		else
																			str4 = "skipped: " .. v55(v77)
																			str5 = "warning"
																			tpNote(v73, str4, str5)

																			continue
																		end
																	else
																		tbl27.tpNote(v73, "error: " .. v55(v76), "error")
																	end
																else
																	flag5 = v74.MagnetTPWaitDash

																	if flag5 then
																		flag5 = not v73.tpWarned

																		if flag5 then
																			flag5 = v73.dashOver
																			local tpNote2, str6

																			if flag5 then
																				v73.tpWarned = true
																				tpNote2 = tbl27.tpNote

																				if v73.dashOver then
																					str6 = "skipped: the dash ended before the teleport stage"
																				else
																					str6 = "waiting: no animation from Dash Animation IDs is playing. Use Show My Animations to find your dash ID."
																				end

																				tpNote2(v73, str6, "warning")
																			else
																				local startT2 = v73.startT

																				if v41.clock() - startT2 > tbl27.stageTime(v73, v74.MagnetTPAt) + 0.6 then
																					v73.tpWarned = true
																					tpNote2 = tbl27.tpNote

																					if v73.dashOver then
																						str6 = "skipped: the dash ended before the teleport stage"
																					else
																						str6 = "waiting: no animation from Dash Animation IDs is playing. Use Show My Animations to find your dash ID."
																					end

																					tpNote2(v73, str6, "warning")
																				end
																			end
																		end
																	end
																end
															end
														elseif flag5 then
															v73.tpDone = true
															v75, v76, v77 = v57(tbl27.teleport, v73, v74, humanoidRootPart)

															if v75 then
																tpNote = tbl27.tpNote

																if v76 then
																	str4 = v77

																	if not str4 then
																		str4 = "skipped: " .. v55(v77)
																	end
																	str5 = "success"
																	tpNote(v73, str4, str5)

																	continue
																else
																	str4 = "skipped: " .. v55(v77)
																	str5 = "warning"
																end

																tpNote(v73, str4, str5)

																continue
															else
																tbl27.tpNote(v73, "error: " .. v55(v76), "error")
															end
														end
													end
												end
											end
										end
									end

									for _, v73 in v52(tbl27.list) do
										local v74 = tbl27.eff(tbl15[v73.group])

										if v74.MagnetEnabled then
											if v74.Enabled ~= false then
												if v73.running then
													if v73.dashOk then
														if tbl27.inWindow(v73, v74) then
															local v75

															if v73.target then
																v75 = v73.target()

																if not v75 then
																	v75 = getClosestTarget()
																	if not v75 then
																		continue
																	end
																end
															else
																v75 = getClosestTarget()
																if not v75 then
																	continue
																end
															end

															local humanoidRootPart2 = v75:FindFirstChild("HumanoidRootPart")

															if humanoidRootPart2 then
																local n53 = humanoidRootPart2.Position - humanoidRootPart.Position
																local magnetMode = v74.MagnetMode or "Facing In Range"
																local n54

																if magnetMode == "Facing (Any Range)" then
																	n54 = 250
																else
																	n54 = v74.MagnetRange or 15
																end

																if n53.Magnitude <= n54 then
																	if magnetMode ~= "In Range" then
																		if not v73.facingLocked then
																			local v76 = v43.new(n53.X, 0, n53.Z)
																			local v77 = v43.new(humanoidRootPart.CFrame.LookVector.X, 0, humanoidRootPart.CFrame.LookVector.Z)

																			if v76.Magnitude > 0.1 then
																				if v77.Magnitude > 0.001 then
																					local v78 = v38.clamp(v77.Unit:Dot(v76.Unit), -1, 1)
																					local flag5 = v38.deg(v38.acos(v78)) <= (v74.MagnetFOV or 60) / 2

																					if not flag5 then
																						continue
																					end
																				end

																				v73.facingLocked = true
																				tbl27.pull(v74, humanoidRootPart, tbl27.aimPoint(v74, humanoidRootPart2, humanoidRootPart.Position), arg)
																				return
																			end

																			v73.facingLocked = true
																			tbl27.pull(v74, humanoidRootPart, tbl27.aimPoint(v74, humanoidRootPart2, humanoidRootPart.Position), arg)
																			return
																		end
																	end

																	v73.facingLocked = true
																	tbl27.pull(v74, humanoidRootPart, tbl27.aimPoint(v74, humanoidRootPart2, humanoidRootPart.Position), arg)
																	return
																end

																continue
															end

															continue
														end

														continue
													end
												end
											end
										end
									end
								end

								return
							end
						end
					end

					do
						local heartbeat2 = RunService.Heartbeat
						local connect = heartbeat2.Connect
						local v73 = fn14("core Heartbeat @1683", function(p)local U,_= tbl27 .list,false;for P,F in  v52 (U)do P= tbl15 [F.group];if P.MagnetEnabled or P.MagnetTeleport then _=true;break;end;end;if _ then local W,q= v57 ( tbl27 .step,p);if not(W)then  v58 ("[ByteSense] magnet: ".. v55 (q));end;end;end)
						connect(heartbeat2, v73)
					end

					tbl23.Lighter = function(arg, arg2)
						if arg ~= arg2 then
							local w = arg._w or 0
							local w2 = arg2._w

							if not (w2 and w <= w2 or not w2 and w <= 0) then
								return arg2
							end
						end

						return arg
					end

					tbl23.Magnet = function(arg, arg2, arg3, arg4, arg5, arg6)
						local v73 = arg
						local v74 = arg2
						local v75 = arg3
						local v76 = arg6

						tbl27.register(v75, arg4, arg5, v76)
						local tbl30 = nil

						if v76 then
							tbl30 = {}

							for _, v77 in v52(v76) do
								tbl30[#tbl30 + 1] = v77[1]
							end
						end

						local v77 = tbl23.Lighter(v73, v74)
						v77:AddSection("Magnet")

						tbl23.Toggle(v77, {
							Group = v75,
							Field = "MagnetEnabled",
							Title = "Magnet",
							Tip = "While this tech runs, pulls you toward the target. Settings here are for this tech only.",
						})

						tbl23.Dropdown(v77, {
							Group = v75,
							Field = "MagnetPullTo",
							Title = "Pull To",
							Values = tbl29,
							Tip = "Where you end up. Behind / In Front / Left / Right follow which way they face. Above / Under are always straight up / down in the world, however they're turned - Under parks you directly beneath them so a dash/M1 hitbox that reaches down lands.",
						})

						tbl23.Slider(v77, {
							Group = v75,
							Field = "MagnetDistance",
							Title = "Distance",
							Min = 0,
							Max = 12,
							Inc = 0.5,
							Suffix = " studs",
							Tip = "Target: how close you stop. Behind / In Front / Left / Right: how far from them. Above / Under: how far above / below them.",
						})

						tbl23.Slider(v77, {
							Group = v75,
							Field = "MagnetStrength",
							Title = "Strength",
							Min = 5,
							Max = 120,
							Suffix = " st/s",
							Tip = "How hard you're pulled (sideways and up/down).",
						})

						tbl23.Slider(v77, {
							Group = v75,
							Field = "MagnetRange",
							Title = "Range",
							Min = 3,
							Max = 60,
							Suffix = " studs",
							Tip = "Only pulls when they're closer than this.",
						})

						tbl23.Toggle(v77, {
							Group = v75,
							Field = "MagnetFacing",
							Title = "Only When Facing Them",
							Tip = "Starts pulling once you look at them. After that it keeps pulling for the rest of the tech, even when the tech turns you away.",
						})

						tbl23.Toggle(v77, {
							Group = v75,
							Field = "MagnetSteerDash",
							Title = "Steer Dash",
							Tip = "Bends the game's dash toward them (keeps the dash speed) instead of fighting it. This is what makes it work mid-dash.",
						})

						if tbl30 then
							tbl23.Dropdown(v77, {
								Group = v75,
								Field = "MagnetStartAt",
								Title = "Starts At",
								Values = tbl30,
								Tip = "Which point of the tech the magnet switches on.",
							})

							if v75 == "DripzDash" or v75 == "Solitude" then
								tbl23.Slider(v77, {
									Group = v75,
									Field = "MagnetAfter",
									Title = "Magnet After Finish",
									Min = 0,
									Max = 2,
									Inc = 0.05,
									Suffix = "s",
									Tip = "Keeps the magnet pulling this long after the tech ends. 0 = stops when the tech stops.",
								})
							end
						elseif v75 ~= "DripzDash" then
							if v75 == "Solitude" then
								tbl23.Slider(v77, {
									Group = v75,
									Field = "MagnetAfter",
									Title = "Magnet After Finish",
									Min = 0,
									Max = 2,
									Inc = 0.05,
									Suffix = "s",
									Tip = "Keeps the magnet pulling this long after the tech ends. 0 = stops when the tech stops.",
								})
							end
						else
							tbl23.Slider(v77, {
								Group = v75,
								Field = "MagnetAfter",
								Title = "Magnet After Finish",
								Min = 0,
								Max = 2,
								Inc = 0.05,
								Suffix = "s",
								Tip = "Keeps the magnet pulling this long after the tech ends. 0 = stops when the tech stops.",
							})
						end

						tbl23.Dropdown(v77, {
							Group = v75,
							Field = "MagnetMethod",
							Title = "Method",
							Values = tbl28,
							Tip = "CFrame = direct (best default). Velocity = blends your speed. Lerp = fast when far, eases in. Impulse = physics push. Blink = small teleports.",
						})

						local v79 = tbl23.Lighter(v73, v74)
						v79:AddSection("Teleport First")

						tbl23.Toggle(v79, {
							Group = v75,
							Field = "MagnetTeleport",
							Title = "Teleport First",
							Tip = "Teleports you to the Pull To spot once per use, then the magnet takes over. Works on its own too.",
						})

						if tbl30 then
							tbl23.Dropdown(v79, {
								Group = v75,
								Field = "MagnetTPAt",
								Title = "Teleport At",
								Values = tbl30,
								Tip = "Which point of the tech you're teleported at.",
							})
						end

						tbl23.Slider(v79, {
							Group = v75,
							Field = "MagnetTPRange",
							Title = "Teleport Range",
							Min = 5,
							Max = 100,
							Suffix = " studs",
							Tip = "Only teleports when they're closer than this.",
						})

						tbl23.Toggle(v79, {
							Group = v75,
							Field = "MagnetTPDebug",
							Title = "Show Teleport Info",
							Tip = "Pops up a message each use saying how far you went, or why it didn't teleport.",
						})
					end
				end
			end

			local v73, v74, v75, v76, v77, v78, v79, v80
			local v81, v82, v83, v84

			do
				do
					local tbl27 = {
						house = "rbxassetid://98755624629571",
						droplet = "rbxassetid://100597455015098",
						["circle-dot"] = "rbxassetid://82947033619201",
						["rotate-cw"] = "rbxassetid://84183336178654",
						wind = "rbxassetid://114551690399915",
						zap = "rbxassetid://130551565616516",
						["arrow-down-right"] = "rbxassetid://123109928624974",
						target = "rbxassetid://87563802520297",
						crosshair = "rbxassetid://134242818164054",
						flame = "rbxassetid://98218034436456",
						move = "rbxassetid://116138709011735",
						shield = "rbxassetid://110987169760162",
						bot = "rbxassetid://80451686744860",
						sparkles = "rbxassetid://138635884129147",
						["eye-off"] = "rbxassetid://135928786788378",
						gauge = "rbxassetid://110273524101447",
						["layout-dashboard"] = "rbxassetid://139929981863901",
						["file-cog"] = "rbxassetid://101385347151368",
						cloud = "rbxassetid://121226497050352",
						magnet = "rbxassetid://135162361226972",
						["locate-fixed"] = "rbxassetid://137367361548433",
						moon = "rbxassetid://83380517901735",
					}

					local icons, v85, v86, v87

					if v53(v61.Icons) ~= "table" then
						icons = nil
					else
						icons = v61.Icons

						if icons then
							do
								local v88, v89, v90 = v51(tbl27)
								m_1 = 2
								e_1 = geniter({}, v88, v89, v90)

								for k, v91 in v88, v89, v90 do
									if icons[k] == nil then
										icons[k] = v91
									end
								end
							end

							e_1 = e_0
							N_1 = N_0
							t_1 = t_0
							m_1 = m_0
						else
							icons = nil
						end
					end
					v64 = v63:AddTab({ Title = "Welcome", Icon = "house" })
					v63:AddTabGroup("Techs")
					v79 = v63:AddTab({ Title = "Instant Lethal", Icon = "droplet" })
					v76 = v63:AddTab({ Title = "Oreo Tech", Icon = "circle-dot" })
					v78 = v63:AddTab({ Title = "Instant Twisted", Icon = "rotate-cw" })
					v77 = v63:AddTab({ Title = "Supa Dash", Icon = "wind" })
					v80 = v63:AddTab({ Title = "Dripz Dash V2", Icon = "zap" })
					v73 = v63:AddTab({ Title = "Solitude Tech", Icon = "moon" })
					v74 = v63:AddTab({ Title = "Drag Tech", Icon = "arrow-down-right" })
					v81 = v63:AddTab({ Title = "Lix Tech", Icon = "target" })
					v72 = v63:AddTab({ Title = "Loop Dash", Icon = "rotate-cw" })
					v71 = v63:AddTab({ Title = "Twinne Dash", Icon = "route" })

					v75 = v63:AddTab({
						Title = "Pattern Checker",
						Icon = "layout-dashboard",
					})

					v85, v86, v87 = v52({
						v79,
						v76,
						v78,
						v77,
						v80,
						v73,
						v74,
						v81,
						v72,
						v75,
					})

					m_1 = 2
					e_1 = geniter({}, v85, v86, v87)

					for _, v88 in v85, v86, v87 do
						tbl26[v88] = true
					end
				end

				do
					local v85

					do
						e_1 = e_0
						N_1 = N_0
						t_1 = t_0
						m_1 = m_0
						v63:AddTabGroup("Combat")
						v82 = v63:AddTab({ Title = "Targeting", Icon = "locate-fixed" })
						v83 = v63:AddTab({ Title = "Cam Lock", Icon = "crosshair" })
						v63:AddTab({ Title = "Black Flash", Icon = "flame" })
						v63:AddTabGroup("Player")

						do
							local v86 = v63:AddTab({ Title = "Movement", Icon = "move" })
							v85 = v63:AddTab({ Title = "Defense", Icon = "shield" })
							v84 = v63:AddTab({ Title = "Automation", Icon = "bot" })
							v63:AddTabGroup("Avatar")
							v65 = v63:AddTab({ Title = "Larping", Icon = "sparkles" })
							v63:AddTabGroup("Settings")
							v66 = v63:AddTab({ Title = "Streamer Mode", Icon = "eye-off" })
							v67 = v63:AddTab({ Title = "FPS Booster", Icon = "gauge" })
							v68 = v63:AddTab({ Title = "Widgets", Icon = "layout-dashboard" })
							v69 = v63:AddTab({ Title = "Config", Icon = "file-cog" })
							v70 = v63:AddTab({ Title = "Cloud Configs", Icon = "cloud" })
							v63:AddAppearanceTab("Appearance")
							local v87, v88 = fn22(v86)
							tbl24 = { MoveL = v87, MoveR = v88 }
						end
					end

					local v86, v87 = fn22(v85)
					tbl24.DefL = v86
					tbl24.DefR = v87
				end
			end

			do
				do
					local v85, v86 = fn22(v84)
					tbl24.AutoL = v85
					tbl24.AutoR = v86
				end

				fn13("Dash Tweaks", function()
					local dash = tbl15.Dash
					local moveL = tbl24.MoveL
					local moveR = tbl24.MoveR

					local function fn29()
						local character = localPlayer.Character
						if character then
							return (character:FindFirstChild("HumanoidRootPart"))
						end
						return character
					end

					local n52 = 0

					RunService.Heartbeat:Connect(fn14("Dash Speed", function(...) end))
					local inputBegan = UserInputService.InputBegan
					local v85 = inputBegan
					local connect = inputBegan.Connect

					local function fn30(arg, arg2)
						if arg2 then
							return
						end

						if dash.CancelEnabled then
							if arg.UserInputType ~= v49.UserInputType.MouseButton1 then
								if arg.KeyCode ~= v49.KeyCode.ButtonB then
									return
								end
							end

							local v86 = fn29()

							if v86 then
								local dodgevelocity = v86:FindFirstChild("dodgevelocity")

								if dodgevelocity then
									if v41.clock() - n52 >= 0.05 then
										v57(function()
											dodgevelocity:Destroy()
										end)
									end
								end
							end

							return
						end
					end

					connect(v85, fn30)
					moveL:AddSection("Dash Speed")

					tbl23.Toggle(moveL, {
						Group = "Dash",
						Field = "SpeedEnabled",
						Title = "Faster Dashes",
						Tip = "Scales the dash velocity. Higher = faster and travels further. Works on forward and side dashes.",
					})

					tbl23.Slider(moveL, {
						Group = "Dash",
						Field = "SpeedMult",
						Title = "Dash Speed",
						Min = 1,
						Max = 2,
						Inc = 0.01,
						Suffix = "x",
						Tip = "1.00x = normal, 2.00x = twice as fast. The server may rubber-band very high values.",
					})

					tbl23.Slider(moveL, {
						Group = "Dash",
						Field = "FwdExtra",
						Title = "Forward Extra",
						Min = 1,
						Max = 2,
						Inc = 0.01,
						Suffix = "x",
						Tip = "Extra multiplier for the forward dash only (stacks on Dash Speed). 1.00x = same as the rest.",
					})

					moveL:AddSection("Dash Cancel")

					tbl23.Toggle(moveL, {
						Group = "Dash",
						Field = "CancelEnabled",
						Title = "M1 Dash Cancel",
						Tip = "Click to M1 while dashing and it ends the dash so your punch comes out right away (dash-cancel).",
					})

					tbl23.Slider(moveL, {
						Group = "Dash",
						Field = "CancelAuto",
						Title = "Auto Cancel After",
						Min = 0,
						Max = 0.5,
						Inc = 0.01,
						Suffix = "s",
						Tip = "Auto-ends every dash this many seconds in, so you're free fast even without clicking. 0 = click only.",
					})

					moveR:AddSection("Dash Aim")

					tbl23.Toggle(moveR, {
						Group = "Dash",
						Field = "AimEnabled",
						Title = "Aim Dash At Target",
						Tip = "Steers your dash onto the closest player so it lands (HitBranch) instead of whiffing (which has the recovery).",
					})

					tbl23.Slider(moveR, {
						Group = "Dash",
						Field = "AimRange",
						Title = "Aim Range",
						Min = 10,
						Max = 150,
						Suffix = " studs",
						Tip = "Only aims when a target is this close.",
					})

					tbl23.Slider(moveR, {
						Group = "Dash",
						Field = "AimStrength",
						Title = "Aim Strength",
						Min = 0.05,
						Max = 1,
						Inc = 0.05,
						Tip = "How hard the dash curves onto them. 1 = snap straight at them.",
					})
				end)

				fn13("Tilt Heal", function()
					local tiltHeal = tbl15.TiltHeal
					local defL = tbl24.DefL

					local function fn29(parent)
						if parent then
							local humanoid = parent:FindFirstChildOfClass("Humanoid")

							if humanoid then
								local animator = humanoid:FindFirstChildOfClass("Animator")

								if animator then
									animator.Parent = parent
								end

								humanoid.Parent = nil
								RunService.Heartbeat:Wait()
								humanoid.Parent = parent

								if animator then
									if animator.Parent == parent then
										animator.Parent = humanoid
										return
									end
								end

								return
							end
						end
					end

					local function fn30(arg)
						local v85 = arg

						if v85 then
							local humanoidRootPart = v85:FindFirstChild("HumanoidRootPart")
							local torso = v85:FindFirstChild("Torso")
							local humanoid = v85:FindFirstChildOfClass("Humanoid")

							if humanoidRootPart then
								if torso then
									if humanoid then
										if not (humanoid.Health <= 0) then
											local v86 = v38.deg(v38.acos(v38.clamp(humanoidRootPart.CFrame.UpVector:Dot(Vector3.new(0, 1, 0)), -1, 1)))

											local v87 = v38.deg(v38.acos(v38.clamp(torso.CFrame.UpVector:Dot(Vector3.new(0, 1, 0)), -1, 1)))
											local flag5 = v86 > 6

											if flag5 then
												flag5 = v87 < v86 * 0.4

												if flag5 then
													flag5 = humanoid.PlatformStand

													if not flag5 then
														flag5 = humanoid.Sit

														if not flag5 then
															local physics = v49.HumanoidStateType.Physics
															flag5 = humanoid:GetState() == physics
															if not flag5 then
																local ragdoll = v49.HumanoidStateType.Ragdoll
																return humanoid:GetState() == ragdoll
															end
														end
													end
												end
											end

											return flag5
										end
									end

									return false
								end

								return false
							end
						end

						return false
					end

					local n53 = 0

					local function fn31(arg)
						if not arg then
							local n55 = v41.clock() - n53
							local cooldown = tiltHeal.Cooldown

							if cooldown and n55 < cooldown or not cooldown and n55 < 0.35 then
								return
							end
						end

						n53 = v41.clock()
						local character = localPlayer.Character

						if character then
							v57(function()
								localPlayer:SetAttribute("TiltHealNow", v41.clock())
							end)

							v57(fn29, character)
							return
						end
					end

					local heartbeat2 = RunService.Heartbeat
					local v85 = heartbeat2
					local connect = heartbeat2.Connect

					connect(v85, fn14("Tilt Heal Auto", function(...) end))
					defL:AddSection("Tilt Heal")

					tbl23.Toggle(defL, {
						Group = "TiltHeal",
						Field = "Enabled",
						Title = "Tilt Heal",
						Tip = "Stand up from a ragdoll / tilt. Use the key or Auto below.",
					})

					tbl23.Key(defL, { Group = "TiltHeal", Field = "Key" })

					defL:AddButton({
						Title = "Heal Now",
						Callback = function()
							fn31(true)
						end,
					})

					tbl23.Toggle(defL, {
						Group = "TiltHeal",
						Field = "Auto",
						Title = "Auto Heal",
						Tip = "Automatically stands you up whenever you're ragdolled.",
					})

					tbl23.Slider(defL, {
						Group = "TiltHeal",
						Field = "AutoEvery",
						Title = "Auto Interval",
						Min = 0.1,
						Max = 2,
						Inc = 0.05,
						Suffix = "s",
						Tip = "How often Auto checks and heals while you're down.",
					})

					tbl23.Slider(defL, {
						Group = "TiltHeal",
						Field = "Cooldown",
						Title = "Cooldown",
						Min = 0,
						Max = 2,
						Inc = 0.05,
						Suffix = "s",
						Tip = "Shortest gap between manual heals.",
					})

					local function fn32()
						if tiltHeal.Enabled then
							fn31(true)
							return
						end
					end

					tbl23.OnBind("TiltHeal", "Key", fn32, true)
				end)

				fn13("ILT", function()
					local ilt = tbl15.ILT
					local flag5 = false
					local connection = nil
					local v85 = nil

					local flag6 = false
					local str5 = "ByteHubILTCamera_" .. v55(localPlayer.UserId)

					local function fn29()
						if flag6 then
							RunService:UnbindFromRenderStep(str5)
							flag6 = false
							return
						end
					end

					local function fn30()
						fn29()

						if ilt.CameraFollow then
							RunService:BindToRenderStep(str5, v49.RenderPriority.Camera.Value + 1, function()
								local v86 = v85
								local humanoidRootPart = v85

								if v86 then
									humanoidRootPart = v86:FindFirstChild("HumanoidRootPart")

									if humanoidRootPart then
										local currentCamera = Workspace.CurrentCamera
										local position = humanoidRootPart.Position
										local cameraFollowStrength = ilt.CameraFollowStrength or 0.15
										fn17(currentCamera, position, cameraFollowStrength)
										return
									end
								elseif humanoidRootPart then
									fn17(Workspace.CurrentCamera, humanoidRootPart.Position, ilt.CameraFollowStrength or 0.15)
									return
								end
							end)

							flag6 = true
							return
						end
					end

					local function fn31()
						flag5 = false

						v85 = nil
						fn29()

						if connection then
							connection:Disconnect()
							connection = nil
						end

						local character = localPlayer.Character

						if character then
							local humanoid = character:FindFirstChild("Humanoid")

							if humanoid then
								if humanoid.Parent then
									humanoid.AutoRotate = true
									return
								end
							end
						end
					end

					local function fn32(arg, arg2)
						local character = localPlayer.Character

						if character then
							local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
							local humanoid = character:FindFirstChild("Humanoid")

							if humanoidRootPart then
								if humanoid then
									if v85 then
										if not (humanoid.Health <= 0) then
											local humanoidRootPart2 = v85:FindFirstChild("HumanoidRootPart")

											if humanoidRootPart2 then
												humanoid.AutoRotate = false
												fn18(humanoidRootPart, humanoidRootPart2.Position, v38.clamp(arg2 * arg, 0, 1))
												if ilt.DashFollowsTurn ~= false then
													bendDashToFacing(humanoidRootPart)
													return
												end
												return
											end

											fn31()
											return
										end
									end

									fn31()
									return
								end

								fn31()
								return
							end
						end

						fn31()
					end

					local function fn33()
						if ilt.TurnEnabled then
							local character = localPlayer.Character

							if character then
								local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
								local humanoid = character:FindFirstChild("Humanoid")

								if humanoidRootPart then
									if humanoid then
										humanoid.AutoRotate = false
										local n54

										if ilt.TurnDirection ~= "Left" then
											n54 = -1.5707963267948966
										else
											n54 = 1.5707963267948966
										end

										humanoidRootPart.CFrame = humanoidRootPart.CFrame * v45.Angles(0, n54, 0)
										return
									end

									return
								end

								return
							end

							return
						end
					end

					local function fn34()
						if ilt.Enabled then
							if not flag5 then
								if isRagdolled(localPlayer.Character) then
									v63:Notify({ Title = "ILT", Content = "Cannot use while ragdolled.", Type = "warning", Duration = 1 })
									return
								end
								local v86 = getClosestTarget()

								if v86 then
									fn33()
									flag5 = true
									v85 = v86
									local spawn_2, n55, fn35

									if localPlayer.Character then
										local humanoid = localPlayer.Character:FindFirstChild("Humanoid")

										if humanoid then
											humanoid.AutoRotate = false
										end
									end
									fn30()
									spawn_2 = v42.spawn

									fn35 = function()
										local character = localPlayer.Character

										if character then
											local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

											if ilt.AutoJump then
												if ilt.JumpStrength > 0 then
													if humanoidRootPart then
														local assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity
														humanoidRootPart.AssemblyLinearVelocity = v43.new(assemblyLinearVelocity.X, ilt.JumpStrength, assemblyLinearVelocity.Z)
														v42.wait(0.05)
													end
												end
											end

											fireDashRemote()
											local communicate = character:FindFirstChild("Communicate")

											if communicate then
												tapJump(communicate)
											end

											if ilt.YFlingEnabled then
												if humanoidRootPart then
													local function fn36()
														t_1 = 1

														for i = 1, 3 do
															v57(function()
																humanoidRootPart.AssemblyLinearVelocity = v43.new(humanoidRootPart.AssemblyLinearVelocity.X, ilt.YFlingStrength, humanoidRootPart.AssemblyLinearVelocity.Z)
															end)

															v42.wait(0.02)
														end
													end

													v42.spawn(fn36)
												end
											end

											v42.wait(0.2)

											if connection then
												connection:Disconnect()
											end

											connection = RunService.RenderStepped:Connect(fn14("ILT RenderStepped @1949", function(...) end))
											return
										end

										fn31()
									end

									spawn_2(fn35)
									return
								end
							end

							return
						end

						v63:Notify({
							Title = "ILT Disabled",
							Content = "Enable the master toggle first.",
							Type = "warning",
							Duration = 2,
						})
					end

					local v86, v87 = fn22(v79)
					v86:AddSection("General")
					tbl23.Toggle(v86, { Group = "ILT", Field = "Enabled", Title = "Enable Instant Lethal", Tip = tbl22.Enable })
					tbl23.Key(v86, { Group = "ILT", Field = "Key" })
					tbl23.MobileButton(v86, "ILT", "Instant Lethal", "rbxassetid://124448418211665", fn34, { short = "ILT" })

					tbl23.Toggle(v86, {
						Group = "ILT",
						Field = "DashFollowsTurn",
						Title = "Dash Follows Turn",
						Tip = "Bends the game's dash the way the tech turns you. Without it only your body turns and the dash keeps going straight.",
					})

					v86:AddSection("Rotation")
					local toggle = tbl23.Toggle
					local tbl27 = { Group = "ILT" }
					tbl27.Field = "TurnEnabled"
					tbl27.Title = "90° Turn on Start"
					tbl27.Tip = "Snaps your character 90° before the dash starts."
					toggle(v86, tbl27)

					tbl23.Dropdown(v86, {
						Group = "ILT",
						Field = "TurnDirection",
						Title = "Turn Direction",
						Values = { "Left", "Right" },
						Tip = "Which way the 90° start turn goes.",
					})

					tbl23.Slider(v86, {
						Group = "ILT",
						Field = "WeakStrength",
						Title = "Weak Phase Strength",
						Min = 0,
						Max = 200,
						Tip = "Turn speed toward the target for the first 0.2s of the lock.",
					})

					tbl23.Slider(v86, {
						Group = "ILT",
						Field = "StrongStrength",
						Title = "Strong Phase Strength",
						Min = 0,
						Max = 300,
						Tip = "Turn speed for the last 0.25s of the lock. Higher = sharper turn.",
					})

					v87:AddSection("Camera")
					tbl23.Toggle(v87, { Group = "ILT", Field = "CameraFollow", Title = "Aim Lock (Camera)", Tip = tbl22.CamLock })

					tbl23.Slider(v87, {
						Group = "ILT",
						Field = "CameraFollowStrength",
						Title = "Aim Lock Strength",
						Min = 0.01,
						Max = 1,
						Inc = 0.01,
						Tip = tbl22.CamStrength,
					})

					v87:AddSection("Physics")

					tbl23.Toggle(v87, {
						Group = "ILT",
						Field = "AutoJump",
						Title = "Auto Jump",
						Tip = "Pushes you upward right before the dash, using Jump Strength. Does nothing while Jump Strength is 0.",
					})

					tbl23.Slider(v87, {
						Group = "ILT",
						Field = "JumpStrength",
						Title = "Jump Strength",
						Min = 0,
						Max = 100,
						Tip = "Upward speed for Auto Jump.",
					})

					tbl23.Toggle(v87, {
						Group = "ILT",
						Field = "YFlingEnabled",
						Title = "Y Fling",
						Tip = "Forces upward speed for a moment after the dash, for a vertical launch.",
					})

					tbl23.Slider(v87, {
						Group = "ILT",
						Field = "YFlingStrength",
						Title = "Y Fling Strength",
						Min = 20,
						Max = 200,
						Tip = "Upward speed used by Y Fling.",
					})

					local function fn35()
						return flag5
					end

					local function fn36()
						return v85
					end

					local function fn37()
						local n56

						if ilt.AutoJump then
							if ilt.JumpStrength > 0 then
								n56 = 0.05
							else
								n56 = 0
							end
						else
							n56 = 0
							return n56 + 0.2
						end

						return n56 + 0.2
					end

					local tbl28 = { "Lock Start (+0.2s)", fn37 }

					local function fn38()
						local n56

						if ilt.AutoJump then
							if ilt.JumpStrength > 0 then
								n56 = 0.05
							else
								n56 = 0
							end
						else
							n56 = 0
							return n56 + 0.4
						end

						return n56 + 0.4
					end

					tbl23.Magnet(v86, v87, "ILT", fn35, fn36, {
						{
							"Dash",
							function()
								if ilt.AutoJump then
									if ilt.JumpStrength > 0 then
										return 0.05
									end
								end

								return 0
							end,
						},
						tbl28,
						{ "Strong Phase (+0.4s)", fn38 },
					})

					tbl23.OnBind("ILT", "Key", function()
						if ilt.Enabled then
							v42.spawn(fn34)
							return
						end
					end)

					tbl23.OnRagdoll(fn31)
				end)

				fn13("Oreo Tech", function()
					local oreoTech = tbl15.OreoTech
					local flag5 = false
					local connection = nil

					local function fn29()
						if flag5 then
							flag5 = false

							if connection then
								connection:Disconnect()
								connection = nil
							end

							if localPlayer.Character then
								local humanoid = localPlayer.Character:FindFirstChild("Humanoid")
								if humanoid then
									humanoid.AutoRotate = true
									return
								end
							end

							return
						end
					end

					local function fn30()
						if oreoTech.Enabled then
							if not flag5 then
								if isRagdolled(localPlayer.Character) then
									v63:Notify({
										Title = "Oreo Tech",
										Content = "Cannot use while ragdolled.",
										Type = "warning",
										Duration = 1,
									})

									return
								end

								local v85 = getClosestTarget()
								flag5 = true

								if localPlayer.Character then
									local humanoid = localPlayer.Character:FindFirstChild("Humanoid")

									if humanoid then
										humanoid.AutoRotate = false
									end
								end

								v42.spawn(function()
									local character = localPlayer.Character

									if character then
										local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
										local humanoid = character:FindFirstChild("Humanoid")

										if humanoidRootPart then
											if humanoid then
												if oreoTech.DashOnTurn then
													fireDashRemote()
													local communicate = character:FindFirstChild("Communicate")

													if communicate then
														tapJump(communicate)
													end
												end

												if oreoTech.CameraFollow then
													if v85 then
														connection = RunService.RenderStepped:Connect(fn14("Oreo Tech RenderStepped @2041", function(...) end))
													end
												end

												v42.wait(oreoTech.TurnDelay)

												if flag5 then
													humanoid.AutoRotate = false
													local cFrame = humanoidRootPart.CFrame
													local n55

													if oreoTech.CharacterLock and v85 then
														local humanoidRootPart2 = v85:FindFirstChild("HumanoidRootPart")

														if humanoidRootPart2 then
															local n57 = humanoidRootPart2.Position - humanoidRootPart.Position
															local v86 = v43.new(n57.X, 0, n57.Z)

															if v86.Magnitude > 0.1 then
																local v87 = v38.atan2(-v86.X, -v86.Z)
																n55 = v45.new(humanoidRootPart.Position) * v45.Angles(0, v87, 0)
															else
																n55 = cFrame
															end
														else
															n55 = cFrame
														end
													else
														n55 = cFrame
													end
													if n55 == cFrame then
														n55 = cFrame * v45.Angles(0, v38.rad(oreoTech.TurnAngle), 0)
													end

													local n56 = cFrame - cFrame.Position
													local n57 = n55 - n55.Position
													local v86 = v41.clock()

													while flag5 do
														if humanoidRootPart.Parent then
															local v87 = v38.clamp((v41.clock() - v86) / 0.1, 0, 1)
															humanoidRootPart.CFrame = v45.new(humanoidRootPart.Position) * n56:Lerp(n57, 1 - (1 - v87) ^ 2)

															if oreoTech.DashFollowsTurn ~= false then
																bendDashToFacing(humanoidRootPart)
															end
															if not (v87 >= 1) then
																RunService.RenderStepped:Wait()
																continue
															end
														end

														break
													end

													v42.wait(oreoTech.PostDelay)
													fn29()
													return
												end

												return
											end

											fn29()
											return
										end

										fn29()
										return
									end

									fn29()
								end)
							end

							return
						end
					end

					local v86, v87 = fn22(v76)
					v86:AddSection("General")

					tbl23.Toggle(v86, {
						Group = "OreoTech",
						Field = "Enabled",
						Title = "Enable Oreo Tech",
						Tip = tbl22.Enable,
						OnChange = function(arg)
							if arg then
								return
							end
							fn29()
						end,
					})

					tbl23.Key(v86, { Group = "OreoTech", Field = "Key" })

					tbl23.Toggle(v86, {
						Group = "OreoTech",
						Field = "DashOnTurn",
						Title = "Dash On Activate",
						Tip = "Dashes and jumps as soon as you press the key. With this off the tech only turns you.",
					})

					tbl23.MobileButton(v86, "OreoTech", "Oreo Tech", nil, fn30, { short = "OREO" })

					tbl23.Toggle(v86, {
						Group = "OreoTech",
						Field = "DashFollowsTurn",
						Title = "Dash Follows Turn",
						Tip = "Bends the game's dash the way the tech turns you. Without it only your body turns and the dash keeps going straight.",
					})

					v86:AddSection("Timing")

					tbl23.Slider(v86, {
						Group = "OreoTech",
						Field = "TurnDelay",
						Title = "Wait Before Turn",
						Min = 0,
						Max = 2,
						Inc = 0.05,
						Suffix = "s",
						Tip = "Time between the dash and the turn.",
					})

					tbl23.Slider(v86, {
						Group = "OreoTech",
						Field = "PostDelay",
						Title = "Wait After Turn",
						Min = 0,
						Max = 2,
						Inc = 0.05,
						Suffix = "s",
						Tip = "How long the turn is held before you get control back.",
					})

					v87:AddSection("Rotation")

					tbl23.Toggle(v87, {
						Group = "OreoTech",
						Field = "CharacterLock",
						Title = "Face Target",
						Tip = "Turns to face the closest target. When off, or when nobody is in range, it turns by Turn Angle instead.",
					})

					tbl23.Slider(v87, {
						Group = "OreoTech",
						Field = "TurnAngle",
						Title = "Turn Angle",
						Min = 0,
						Max = 360,
						Inc = 45,
						Suffix = "°",
						Tip = "Fixed turn used when Face Target is off or there is no target.",
					})

					v87:AddSection("Camera")

					tbl23.Toggle(v87, {
						Group = "OreoTech",
						Field = "CameraFollow",
						Title = "Aim Lock (Camera)",
						Tip = tbl22.CamLock .. " Tracks until the turn, then holds still.",
					})

					tbl23.Slider(v87, {
						Group = "OreoTech",
						Field = "CameraFollowStrength",
						Title = "Aim Lock Strength",
						Min = 0.01,
						Max = 1,
						Inc = 0.01,
						Tip = tbl22.CamStrength,
					})

					local function fn31()
						return flag5
					end

					local function fn32()
						return 0
					end

					local tbl27 = {
						{ "Dash", fn32 },
						{
							"Turn (after Wait Before Turn)",
							function()
								return oreoTech.TurnDelay
							end,
						},
					}

					tbl23.Magnet(v86, v87, "OreoTech", fn31, nil, tbl27)

					local function fn33()
						if oreoTech.Enabled then
							v42.spawn(fn30)
							return
						end
					end

					tbl23.OnBind("OreoTech", "Key", fn33)
					tbl23.OnRagdoll(fn29)
				end)

				fn13("Instant Twisted", function()
					local twisted = tbl15.Twisted
					local flag5 = false
					local connection = nil
					local connection2 = nil
					local v85 = nil

					local function fn29()
						if v85 then
							v85:Destroy()
							v85 = nil
							return
						end
					end

					local function fn30()
						if flag5 then
							flag5 = false

							if connection then
								connection:Disconnect()
								connection = nil
							end

							if connection2 then
								connection2:Disconnect()
								connection2 = nil
							end

							fn29()

							if localPlayer.Character then
								local humanoid = localPlayer.Character:FindFirstChild("Humanoid")
								if humanoid then
									humanoid.AutoRotate = true
									return
								end
							end

							return
						end
					end

					local function fn31(position, color, text)
						local Part = v48.new("Part")
						Part.Anchored = true

						Part.CanCollide = false
						Part.Transparency = 0.5
						Part.Color = color
						Part.Shape = v49.PartType.Ball
						Part.Size = Vector3.new(2, 2, 2)
						Part.Position = position
						Part.Parent = Workspace
						local BillboardGui = v48.new("BillboardGui")
						BillboardGui.Size = UDim2.new(0, 100, 0, 50)
						BillboardGui.AlwaysOnTop = true
						BillboardGui.Parent = Part
						local TextLabel = v48.new("TextLabel")
						TextLabel.Size = UDim2.new(1, 0, 1, 0)
						TextLabel.BackgroundTransparency = 1
						TextLabel.Text = text
						TextLabel.TextColor3 = color
						TextLabel.TextScaled = true
						TextLabel.Font = v49.Font.GothamBold
						TextLabel.Parent = BillboardGui
						return Part
					end

					local function fn32(arg, arg2)
						if twisted.Randomize then
							if arg2 then
								if not (arg2 <= 0) then
									return arg + (v38.random() * 2 - 1) * arg2
								end
							end

							return arg
						end

						return arg
					end

					local n53 = 0

					local connection3 = nil

					local function fn33()
						if twisted.Enabled then
							if flag5 then
								fn30()
								return
							end

							if not (v41.clock() - n53 < 0.15) then
								n53 = v41.clock()

								if isRagdolled(localPlayer.Character) then
									v63:Notify({
										Title = "Instant Twisted",
										Content = "Cannot use while ragdolled.",
										Type = "warning",
										Duration = 1,
									})

									return
								end

								local character = localPlayer.Character

								if character then
									local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
									local humanoid = character:FindFirstChild("Humanoid")

									if humanoidRootPart then
										if humanoid then
											flag5 = true
											humanoid.AutoRotate = false
											fn29()
											local turnDirection = twisted.TurnDirection

											if turnDirection == "Random" then
												if v38.random(2) ~= 1 then
													turnDirection = "Right"
												else
													turnDirection = "Left"
												end
											end

											local v87 = v38.clamp(fn32(twisted.TurnAngle, twisted.RandomAngle), 0, 180)
											local v88 = v38.max(1, fn32(twisted.Distance1, twisted.RandomDistance))
											local v89 = v38.max(0.02, fn32(twisted.WaitAtAngle, (twisted.RandomTimingMs or 0) / 1000))
											local max = v38.max

											max(0.1, fn32(twisted.TimeOut, (twisted.RandomTimingMs or 0) / 1000))
											local humanoidRootPart2

											if twisted.AimAtTarget then
												local v90 = getClosestTarget()

												if v90 then
													humanoidRootPart2 = v90:FindFirstChild("HumanoidRootPart")
												else
													v90 = nil
													humanoidRootPart2 = v90
												end
											else
												humanoidRootPart2 = nil
											end

											local cFrame = humanoidRootPart.CFrame
											local n58 = humanoidRootPart.Position + cFrame.LookVector * v88
											local n59 = 217201354

											local function fn34()
												local v90 = humanoidRootPart2
												local assemblyLinearVelocity, position

												if bit32.bxor(n59, 207981251) ~= 365703759 then
													if v90 then
														if humanoidRootPart2.Parent then
															assemblyLinearVelocity = humanoidRootPart2.AssemblyLinearVelocity
															position = humanoidRootPart2.Position
															local v91 = v43.new(assemblyLinearVelocity.X, 0, assemblyLinearVelocity.Z)
															local targetLead = twisted.TargetLead or 0
															return position + v91 * targetLead
														end
													end
												else
													n59 = bit32.bxor(n59, 1517767385)

													if v90 then
														if humanoidRootPart2.Parent then
															assemblyLinearVelocity = humanoidRootPart2.AssemblyLinearVelocity
															position = humanoidRootPart2.Position
															return position + v43.new(assemblyLinearVelocity.X, 0, assemblyLinearVelocity.Z) * (twisted.TargetLead or 0)
														end
													end
												end

												return n58
											end

											local v90, n60

											if humanoidRootPart2 then
												local v91 = v43.new(humanoidRootPart2.Position.X - humanoidRootPart.Position.X, 0, humanoidRootPart2.Position.Z - humanoidRootPart.Position.Z)

												if v91.Magnitude > 0.1 then
													cFrame = v45.lookAt(humanoidRootPart.Position, humanoidRootPart.Position + v91)
												end

												v90 = twisted
												n60 = bit32.bxor(n59, 461344377)
											else
												v90 = twisted
												n60 = 395162803
											end

											n59 = n60

											if v90.ShowVisuals then
												local v91 = fn34()
												local str4

												if humanoidRootPart2 then
													str4 = "Target"
												else
													str4 = "Point"
												end

												v85 = fn31(v91, Color3.new(1, 0, 0), str4)
											end

											local currentCamera = Workspace.CurrentCamera
											local v91 = v38.rad(v87)
											local n61

											if turnDirection ~= "Left" then
												n61 = -1
											else
												n61 = 1
											end

											local n62 = v91 * n61

											if UserInputService.MouseBehavior ~= v49.MouseBehavior.LockCenter then
												humanoidRootPart.CFrame = cFrame * v45.Angles(0, n62, 0)
											else
												local v92 = humanoidRootPart.CFrame:ToObjectSpace(currentCamera.CFrame)
												humanoidRootPart.CFrame = cFrame * v45.Angles(0, n62, 0)
												currentCamera.CFrame = humanoidRootPart.CFrame * v92
											end

											v42.wait(0.05)

											if flag5 then
												fireDashRemote()
												v42.wait(v89)

												if flag5 then
													v41.clock()
													connection = RunService.RenderStepped:Connect(fn14("Instant Twisted RenderStepped @2272", function(...) end))
													if connection2 then
														connection2:Disconnect()
													end

													local function fn35()
														fn30()
													end

													connection2 = humanoid.Died:Connect(fn35)
													if not connection3 then
														local function fn36()
															if flag5 then
																fn30()
																return
															end
														end

														connection3 = localPlayer.CharacterAdded:Connect(fn36)
														return
													end
												end

												return
											end

											return
										end

										return
									end
								end
							end

							return
						end
					end

					local v86, v87 = fn22(v78)
					v86:AddSection("General")

					tbl23.Toggle(v86, {
						Group = "Twisted",
						Field = "Enabled",
						Title = "Enable Instant Twisted",
						Tip = tbl22.Enable,
						OnChange = function(arg)
							if arg then
								return
							end
							fn30()
						end,
					})

					tbl23.Key(v86, { Group = "Twisted", Field = "Key", Tip = tbl22.Key .. " Pressing it again mid-tech cancels." })
					tbl23.MobileButton(v86, "Twisted", "Instant Twisted", nil, fn33, { short = "TWIST" })

					tbl23.Toggle(v86, {
						Group = "Twisted",
						Field = "DashFollowsTurn",
						Title = "Dash Follows Turn",
						Tip = "Bends the game's dash the way the tech turns you. Without it only your body turns and the dash keeps going straight.",
					})

					v86:AddSection("Turn")

					tbl23.Dropdown(v86, {
						Group = "Twisted",
						Field = "TurnDirection",
						Title = "Turn Direction",
						Values = { "Left", "Right", "Random" },
						Tip = "Which way you turn before the dash. Random picks left or right each time.",
					})

					tbl23.Slider(v86, {
						Group = "Twisted",
						Field = "TurnAngle",
						Title = "Turn Angle",
						Min = 0,
						Max = 180,
						Inc = 5,
						Suffix = "°",
						Tip = "How far you turn before the dash.",
					})

					v86:AddSection("Timing")

					tbl23.Slider(v86, {
						Group = "Twisted",
						Field = "WaitAtAngle",
						Title = "Wait At Angle",
						Min = 0.02,
						Max = 1,
						Inc = 0.01,
						Suffix = "s",
						Tip = "How long you stay turned before locking back onto the point.",
					})

					tbl23.Slider(v86, {
						Group = "Twisted",
						Field = "TimeOut",
						Title = "Time Out",
						Min = 0.1,
						Max = 2,
						Inc = 0.05,
						Suffix = "s",
						Tip = "The lock stops after this long even if you never reach the point.",
					})

					v86:AddSection("Randomize")

					tbl23.Toggle(v86, {
						Group = "Twisted",
						Field = "Randomize",
						Title = "Randomize",
						Tip = "Adds a random offset to angle, distance and timing on every use, so the tech isn't the same every time and is harder to read.",
					})

					tbl23.Slider(v86, {
						Group = "Twisted",
						Field = "RandomAngle",
						Title = "Angle Variation",
						Min = 0,
						Max = 45,
						Suffix = "°",
						Tip = "Turn Angle varies by up to this much either way.",
					})

					tbl23.Slider(v86, {
						Group = "Twisted",
						Field = "RandomDistance",
						Title = "Distance Variation (studs)",
						Min = 0,
						Max = 5,
						Inc = 0.25,
						Tip = "Point Distance varies by up to this much either way.",
					})

					tbl23.Slider(v86, {
						Group = "Twisted",
						Field = "RandomTimingMs",
						Title = "Timing Variation",
						Min = 0,
						Max = 150,
						Inc = 5,
						Suffix = "ms",
						Tip = "Wait At Angle and Time Out vary by up to this much either way.",
					})

					v87:AddSection("Target Point")

					tbl23.Toggle(v87, {
						Group = "Twisted",
						Field = "AimAtTarget",
						Title = "Aim At Closest Enemy",
						Tip = "Locks onto the closest enemy (following them live) instead of a fixed point in front of you. The turn is measured from facing them. Falls back to the fixed point if nobody is in range.",
					})

					tbl23.Slider(v87, {
						Group = "Twisted",
						Field = "TargetLead",
						Title = "Target Lead",
						Min = 0,
						Max = 0.4,
						Inc = 0.01,
						Suffix = "s",
						Tip = "Aim At Closest Enemy only: aims ahead of a moving target by their speed times this.",
					})

					tbl23.Slider(v87, {
						Group = "Twisted",
						Field = "Distance1",
						Title = "Point Distance (studs)",
						Min = 1,
						Max = 20,
						Inc = 0.5,
						Tip = "Fixed point mode: how far in front of you the lock point is placed when you press the key.",
					})

					tbl23.Slider(v87, {
						Group = "Twisted",
						Field = "ArriveDistance",
						Title = "Arrive Distance (studs)",
						Min = 1,
						Max = 10,
						Inc = 0.5,
						Tip = "The lock ends once you're this close to the point (it used to always be 4).",
					})

					tbl23.Toggle(v87, {
						Group = "Twisted",
						Field = "ShowVisuals",
						Title = "Show Point",
						Tip = "Draws a red ball on the lock point (it follows the target in Aim At Closest Enemy). Only you can see it.",
						OnChange = function(arg)
							if arg then
								return
							end
							fn29()
						end,
					})

					v87:AddSection("Locking")

					tbl23.Toggle(v87, {
						Group = "Twisted",
						Field = "CharacterLock",
						Title = "Character Lock",
						Tip = "Turns your character toward the point while you dash.",
					})

					tbl23.Slider(v87, {
						Group = "Twisted",
						Field = "Smoothness",
						Title = "Character Turn Speed",
						Min = 1,
						Max = 100,
						Tip = "Higher = your character snaps to the point faster. Feels the same at any frame rate.",
					})

					tbl23.Toggle(v87, { Group = "Twisted", Field = "CameraLock", Title = "Camera Lock", Tip = tbl22.CamLock })

					tbl23.Slider(v87, {
						Group = "Twisted",
						Field = "CameraSmoothness",
						Title = "Camera Turn Speed",
						Min = 1,
						Max = 100,
						Tip = "Higher = the camera snaps to the point faster. Feels the same at any frame rate.",
					})

					v87:AddButton({ Title = "Stop Twisted", Tooltip = "Cancels a running Instant Twisted right now.", Callback = fn30 })

					tbl23.Magnet(v86, v87, "Twisted", function()
						return flag5
					end)

					local function fn34()
						if twisted.Enabled then
							v42.spawn(fn33)
							return
						end
					end

					tbl23.OnBind("Twisted", "Key", fn34)
					tbl23.OnRagdoll(fn30)
				end)

				fn13("Supa Dash", function()
					local supaDash = tbl15.SupaDash
					local n54 = 0
					local connection = nil
					local flag5 = false

					local function fn29()
						local aimRange = supaDash.AimRange
						local character = localPlayer.Character

						if character then
							local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

							if humanoidRootPart then
								local players = Players:GetPlayers()
								local v85 = nil
								t_1 = 1

								for i = 1, #players do
									local v86 = players[i]

									if v86 ~= localPlayer then
										if v86.Character then
											local humanoidRootPart2 = v86.Character:FindFirstChild("HumanoidRootPart")
											local humanoid = v86.Character:FindFirstChild("Humanoid")

											if humanoidRootPart2 then
												if humanoid then
													if humanoid.Health > 0 then
														local magnitude = (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude

														if magnitude < aimRange then
															aimRange = magnitude
															v85 = humanoidRootPart2
														end
													end
												end
											end
										end
									end
								end

								return v85
							end
						end

						return nil
					end

					local n56 = 0

					local function fn30(arg)
						local v85 = arg

						if v85 ~= nil then
							if v85 ~= n56 then
								return
							end
						end

						local character = localPlayer.Character

						if character then
							local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

							if humanoidRootPart then
								local children = humanoidRootPart:GetChildren()
								t_1 = 1

								for i = 1, #children do
									local v86 = children[i]

									if v86:IsA("BodyVelocity") or v86:IsA("LinearVelocity") or v86:IsA("BodyGyro") or v86:IsA("BodyPosition") then
										v86:Destroy()
									end
								end

								t_1 = t_0
								humanoidRootPart.AssemblyLinearVelocity = v43.new(0, v38.min(humanoidRootPart.AssemblyLinearVelocity.Y, 0), 0)
							end

							if character:FindFirstChild("Humanoid") then
								character.Humanoid.AutoRotate = true
							end
						end

						flag5 = false
					end

					local function fn31(character)
						local humanoid = character:WaitForChild("Humanoid", 5)
						local humanoidRootPart = character:WaitForChild("HumanoidRootPart", 5)

						if humanoid then
							if humanoidRootPart then
								if connection then
									connection:Disconnect()
								end

								connection = humanoid.AnimationPlayed:Connect(function(arg)
									local v85 = arg

									if v85.Animation then
										if v85.Animation.AnimationId == "rbxassetid://10503381238" then
											if supaDash.Enabled then
												if not ragdollPaused() then
													if supaDash.CooldownEnabled then
														local cooldownTime = supaDash.CooldownTime
														if v60() - n54 < cooldownTime then
															return
														end
													end

													n54 = v60()
													flag5 = true

													n56 += 1
													local v87 = n56
													local v88 = fn29()
													local v89 = nil
													local spawn_2, n61, fn32

													if v88 then
														humanoid.AutoRotate = false
														local v90 = v43.new(v88.Position.X - humanoidRootPart.Position.X, 0, v88.Position.Z - humanoidRootPart.Position.Z)
														local unit = nil

														if v90.Magnitude > 0.05 then
															unit = v90.Unit
														end

														AntiSnap.face(humanoidRootPart, v90, v88)
														local v91 = unit
														spawn_2 = v42.spawn

														fn32 = function()
															local tweenBackDist = supaDash.TweenBackDist or 0
															local v92 = v38.max(supaDash.TweenSpeed or 0.3, 0.05)
															if tweenBackDist <= 0 then
																return
															end
															local n63, n64

															if v91 then
																n63 = -v91

																if not n63 then
																	n63 = -v43.new(humanoidRootPart.CFrame.LookVector.X, 0, humanoidRootPart.CFrame.LookVector.Z).Unit
																end
															else
																n63 = -v43.new(humanoidRootPart.CFrame.LookVector.X, 0, humanoidRootPart.CFrame.LookVector.Z).Unit
															end

															local v93 = v41.clock()
															local n65 = 0

															while humanoidRootPart.Parent do
																local v94 = v38.clamp((v41.clock() - v93) / v92, 0, 1)
																local n66 = tweenBackDist * (1 - (1 - v94) ^ 3)
																humanoidRootPart.CFrame = humanoidRootPart.CFrame + n63 * (n66 - n65)
																if v94 >= 1 then
																	return
																end
																RunService.Heartbeat:Wait()
																n65 = n66
															end
														end
													else
														local v90 = v89
														spawn_2 = v42.spawn

														fn32 = function()
															local tweenBackDist = supaDash.TweenBackDist or 0
															local v91 = v38.max(supaDash.TweenSpeed or 0.3, 0.05)
															if tweenBackDist <= 0 then
																return
															end
															local n63, n64

															if v90 then
																n63 = -v90

																if not n63 then
																	n63 = -v43.new(humanoidRootPart.CFrame.LookVector.X, 0, humanoidRootPart.CFrame.LookVector.Z).Unit
																end
															else
																n63 = -v43.new(humanoidRootPart.CFrame.LookVector.X, 0, humanoidRootPart.CFrame.LookVector.Z).Unit
															end

															local v92 = v41.clock()
															local n65 = 0

															while humanoidRootPart.Parent do
																local v93 = v38.clamp((v41.clock() - v92) / v91, 0, 1)
																local n66 = tweenBackDist * (1 - (1 - v93) ^ 3)
																humanoidRootPart.CFrame = humanoidRootPart.CFrame + n63 * (n66 - n65)
																if v93 >= 1 then
																	return
																end
																RunService.Heartbeat:Wait()
																n65 = n66
															end
														end
													end

													spawn_2(fn32)

													local function fn33()
														if supaDash.Enabled then
															if not ragdollPaused() then
																humanoid.AutoRotate = false
																local BodyGyro = v48.new("BodyGyro", humanoidRootPart)
																BodyGyro.P = 20000
																BodyGyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
																BodyGyro.CFrame = humanoidRootPart.CFrame * v45.Angles(v38.rad(supaDash.LookUpDegree), 0, 0)
																v42.wait(supaDash.LookDuration)
																BodyGyro:Destroy()
																humanoid.AutoRotate = true
																return
															end
														end
													end

													v42.delay(supaDash.LookUpTime, fn33)

													local function fn34()
														if supaDash.Enabled then
															if not ragdollPaused() then
																local communicate = character:FindFirstChild("Communicate")
																if communicate then
																	communicate:FireServer({ Dash = v49.KeyCode.W, Key = v49.KeyCode.Q, Goal = "KeyPress" })
																	return
																end
															end
														end
													end

													v42.delay(supaDash.Delay, fn34)

													if supaDash.CancelDelay > 0 then
														if supaDash.CancelDelay < 10 then
															v42.delay(supaDash.CancelDelay, fn30, v87)
														end
													end

													return
												end
											end
										end
									end
								end)

								return
							end
						end
					end

					if localPlayer.Character then
						fn31(localPlayer.Character)
					end

					localPlayer.CharacterAdded:Connect(fn31)
					local v85, v86 = fn22(v77)
					v85:AddSection("General")

					tbl23.Toggle(v85, {
						Group = "SupaDash",
						Field = "Enabled",
						Title = "Enable Supa Dash",
						Desc = "No key needed: triggers on your dash animation.",
						Tip = "Runs automatically whenever your Supa Dash animation plays.",
					})

					tbl23.Toggle(v85, {
						Group = "SupaDash",
						Field = "CooldownEnabled",
						Title = "Cooldown",
						Tip = "Only trigger once per Cooldown Time, so a spammed dash doesn't retrigger the tech.",
					})

					tbl23.Slider(v85, {
						Group = "SupaDash",
						Field = "CooldownTime",
						Title = "Cooldown Time",
						Min = 1,
						Max = 10,
						Inc = 0.1,
						Suffix = "s",
						Tip = "Time between triggers while Cooldown is on.",
					})

					tbl23.Slider(v85, {
						Group = "SupaDash",
						Field = "AimRange",
						Title = "Aim Range (studs)",
						Min = 1,
						Max = 50,
						Tip = "Players closer than this get faced when the dash starts.",
					})

					v85:AddSection("Dash")

					tbl23.Slider(v85, {
						Group = "SupaDash",
						Field = "Delay",
						Title = "Dash Delay",
						Min = 0,
						Max = 1,
						Inc = 0.005,
						Suffix = "s",
						Tip = "Wait before the follow-up dash is sent.",
					})

					tbl23.Slider(v85, {
						Group = "SupaDash",
						Field = "TweenBackDist",
						Title = "Back Distance (studs)",
						Min = 0,
						Max = 10,
						Inc = 0.5,
						Tip = "How far you slide backwards at the start. 0 = no slide.",
					})

					local slider = tbl23.Slider
					local tbl27 = { Group = "SupaDash", Field = "TweenSpeed", Title = "Back Slide Time", Min = 0.1 }
					tbl27.Max = 2
					tbl27.Inc = 0.1
					tbl27.Suffix = "s"
					tbl27.Tip = "How long the backwards slide takes."
					slider(v85, tbl27)
					v86:AddSection("Look Up")

					tbl23.Slider(v86, {
						Group = "SupaDash",
						Field = "LookUpDegree",
						Title = "Look Up Angle",
						Min = 0,
						Max = 180,
						Suffix = "°",
						Tip = "How far your character tilts upward.",
					})

					tbl23.Slider(v86, {
						Group = "SupaDash",
						Field = "LookUpTime",
						Title = "Look Up Delay",
						Min = 0,
						Max = 2,
						Inc = 0.01,
						Suffix = "s",
						Tip = "Wait after the dash starts before tilting up.",
					})

					tbl23.Slider(v86, {
						Group = "SupaDash",
						Field = "LookDuration",
						Title = "Look Up Duration",
						Min = 0,
						Max = 2,
						Inc = 0.01,
						Suffix = "s",
						Tip = "How long the upward tilt is held.",
					})

					v86:AddSection("Cancel")

					tbl23.Slider(v86, {
						Group = "SupaDash",
						Field = "CancelDelay",
						Title = "Auto Cancel After",
						Min = 0,
						Max = 5,
						Inc = 0.05,
						Suffix = "s",
						Tip = "Stops all dash movement this long after the dash starts. 0 = off.",
					})

					local v87 = v86:AddProgressBar({ Title = "Cooldown", Default = 1, Tooltip = "Fills down while Supa Dash is on cooldown." })

					v86:AddButton({
						Title = "Force Cancel Dash",
						Tooltip = "Stops the dash immediately and clears leftover movers.",
						Callback = function()
							fn30()
						end,
					})

					local function fn32()
						local v88 = flag5
						if v88 then
							local n60 = supaDash.Delay + 0.45
							return v60() - n54 < n60
						end
						return v88
					end

					tbl23.Magnet(v85, v86, "SupaDash", fn32)

					v42.spawn(function()
						local v88

						while v42.wait(0.1) do
							local n60

							if supaDash.CooldownEnabled and supaDash.CooldownTime > 0 then
								local n61 = v60() - n54
								n60 = v38.clamp(1 - n61 / supaDash.CooldownTime, 0, 1)
								tbl19.SupaRemaining = v38.max(0, supaDash.CooldownTime - n61)
							else
								tbl19.SupaRemaining = 0
								n60 = 0
							end

							local n61 = v38.floor(n60 * 100 + 0.5) / 100

							if n61 ~= v88 then
								v57(v87.Set, v87, n61)
								v88 = n61
							end
						end
					end)

					tbl23.OnRagdoll(function()
						if flag5 then
							fn30()
							return
						end
					end)
				end)

				fn13("Dripz Dash", function()
					local dripzDash = tbl15.DripzDash
					local flag5 = false
					local connection = nil
					local v85 = nil
					local flag6 = false
					local str4 = "ByteHubDripzCamera_" .. v55(localPlayer.UserId)

					local function fn29()
						if flag6 then
							RunService:UnbindFromRenderStep(str4)
							flag6 = false
							return
						end
					end

					local function fn30()
						fn29()

						if dripzDash.CameraFollow then
							RunService:BindToRenderStep(str4, v49.RenderPriority.Camera.Value + 1, function()
								local v86 = v85
								local humanoidRootPart = v85

								if v86 then
									humanoidRootPart = v86:FindFirstChild("HumanoidRootPart")

									if humanoidRootPart then
										local currentCamera = Workspace.CurrentCamera
										local position = humanoidRootPart.Position
										local cameraFollowStrength = dripzDash.CameraFollowStrength or 0.15
										fn17(currentCamera, position, cameraFollowStrength)
										return
									end
								elseif humanoidRootPart then
									fn17(Workspace.CurrentCamera, humanoidRootPart.Position, dripzDash.CameraFollowStrength or 0.15)
									return
								end
							end)

							flag6 = true
							return
						end
					end

					local function fn31()
						flag5 = false
						v85 = nil
						fn29()

						if connection then
							connection:Disconnect()
							connection = nil
						end

						if localPlayer.Character then
							local humanoid = localPlayer.Character:FindFirstChild("Humanoid")
							if humanoid then
								humanoid.AutoRotate = true
								return
							end
						end
					end

					local function fn32(arg, arg2)
						local v86 = arg
						local v87 = arg2

						if dripzDash.CharacterLock then
							local character = localPlayer.Character

							if character then
								local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
								local humanoid = character:FindFirstChild("Humanoid")

								if humanoidRootPart then
									if humanoid then
										if v85 then
											if not (humanoid.Health <= 0) then
												local humanoidRootPart2 = v85:FindFirstChild("HumanoidRootPart")

												if humanoidRootPart2 then
													humanoid.AutoRotate = false
													fn18(humanoidRootPart, humanoidRootPart2.Position, v38.clamp(1 - v38.exp(-v38.max(v87, 0) * v38.max(v86, 0) * 0.23), 0, 1))
													if dripzDash.DashFollowsTurn ~= false then
														bendDashToFacing(humanoidRootPart)
														return
													end
													return
												end

												fn31()
												return
											end
										end

										fn31()
										return
									end

									fn31()
									return
								end
							end

							fn31()
							return
						end
					end

					local function fn33(arg)
						local v86 = arg

						if dripzDash.Enabled then
							if not flag5 then
								if isRagdolled(localPlayer.Character) then
									if not v86 then
										v63:Notify({
											Title = "Dripz Dash",
											Content = "Cannot use while ragdolled.",
											Type = "warning",
											Duration = 1,
										})
									end

									return
								end

								local v87 = v53(v86)

								local target

								if v87 ~= "table" then
									target = getClosestTarget()
									if not target then
										return
									end
								else
									target = v86.target

									if not target then
										target = getClosestTarget()
										if not target then
											return
										end
									end
								end

								flag5 = true
								v85 = target
								fn30()

								if localPlayer.Character then
									local humanoid = localPlayer.Character:FindFirstChild("Humanoid")

									if humanoid then
										humanoid.AutoRotate = false
									end
								end

								local character = localPlayer.Character

								if character then
									local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
									local humanoid = character:FindFirstChild("Humanoid")

									if humanoidRootPart then
										if humanoid then
											local communicate = character:FindFirstChild("Communicate")
											local flag7 = v53(v86) == "table"
											local assemblyLinearVelocity, n55

											if flag7 then
												if v87 then
													flag7 = not v86.full

													if flag7 then
														if communicate then
															if dripzDash.JumpAfterDash then
																if dripzDash.AutoJumpAfter then
																	tapJump(communicate, dripzDash.JumpHoldTime)
																end
															end
														end
													elseif dripzDash.AutoJump then
														if dripzDash.JumpStrength > 0 then
															assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity

															if v53(v86) ~= "table" then
																humanoidRootPart.AssemblyLinearVelocity = v43.new(0, dripzDash.JumpStrength, 0)
															else
																humanoidRootPart.AssemblyLinearVelocity = v43.new(assemblyLinearVelocity.X, dripzDash.JumpStrength, assemblyLinearVelocity.Z)
															end

															v42.wait(0.05)
														end
														fireDashRemote()

														if communicate then
															if dripzDash.JumpAfterDash then
																tapJump(communicate, dripzDash.JumpHoldTime)
															end
														end
													else
														fireDashRemote()

														if communicate then
															if dripzDash.JumpAfterDash then
																tapJump(communicate, dripzDash.JumpHoldTime)
															end
														end
													end
												else
													fireDashRemote()

													if communicate then
														if dripzDash.JumpAfterDash then
															tapJump(communicate, dripzDash.JumpHoldTime)
														end
													end
												end
											elseif dripzDash.AutoJump then
												if dripzDash.JumpStrength > 0 then
													assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity

													if v53(v86) ~= "table" then
														humanoidRootPart.AssemblyLinearVelocity = v43.new(0, dripzDash.JumpStrength, 0)
													else
														humanoidRootPart.AssemblyLinearVelocity = v43.new(assemblyLinearVelocity.X, dripzDash.JumpStrength, assemblyLinearVelocity.Z)
													end

													v42.wait(0.05)
												end
												fireDashRemote()

												if communicate then
													if dripzDash.JumpAfterDash then
														tapJump(communicate, dripzDash.JumpHoldTime)
													end
												end
											else
												fireDashRemote()

												if communicate then
													if dripzDash.JumpAfterDash then
														tapJump(communicate, dripzDash.JumpHoldTime)
													end
												end
											end

											local tbl27 = { 0.2, 0.2, 0.1, 0.1 }
											local n56 = 1
											local n57 = 0

											if flag7 then
												local skip = v86.skip

												if skip then
													if skip > 0 then
														local n58 = tbl27[n56] - n57

														if n58 <= skip then
															skip -= n58
															local n59 = n56 + 1

															if skip > 0 then
																local exitTo = nil

																while true do
																	local n60 = tbl27[n59] - n57

																	if n60 <= skip then
																		skip -= n60
																		n59 += 1

																		if not (skip > 0) or not (n59 <= 4) then
																			exitTo = 1
																			break
																		end
																	else
																		break
																	end
																end

																if exitTo == 1 then
																	if n59 > 4 then
																		fn31()
																		return
																	end

																	if connection then
																		connection:Disconnect()
																	end

																	connection = RunService.RenderStepped:Connect(fn14("Dripz Dash RenderStepped @2599", function(...) end))
																	return
																end

																if connection then
																	connection:Disconnect()
																end

																connection = RunService.RenderStepped:Connect(fn14("Dripz Dash RenderStepped @2599", function(...) end))
																return
															end

															if connection then
																connection:Disconnect()
															end

															connection = RunService.RenderStepped:Connect(fn14("Dripz Dash RenderStepped @2599", function(...) end))
															return
														end

														if connection then
															connection:Disconnect()
														end

														connection = RunService.RenderStepped:Connect(fn14("Dripz Dash RenderStepped @2599", function(...) end))
														return
													end

													if connection then
														connection:Disconnect()
													end

													connection = RunService.RenderStepped:Connect(fn14("Dripz Dash RenderStepped @2599", function(...) end))
													return
												end

												if connection then
													connection:Disconnect()
												end

												connection = RunService.RenderStepped:Connect(fn14("Dripz Dash RenderStepped @2599", function(...) end))
												return
											end

											if connection then
												connection:Disconnect()
											end

											connection = RunService.RenderStepped:Connect(fn14("Dripz Dash RenderStepped @2599", function(...) end))
											return
										end

										fn31()
										return
									end

									fn31()
									return
								end

								fn31()
							end
							return
						end
					end

					local v86, v87 = fn22(v80)
					v86:AddSection("General")

					tbl23.Toggle(v86, {
						Group = "DripzDash",
						Field = "Enabled",
						Title = "Enable Dripz Dash",
						Tip = tbl22.Enable,
						OnChange = function(arg)
							if arg then
								return
							end
							fn31()
						end,
					})

					tbl23.Key(v86, { Group = "DripzDash", Field = "Key" })

					tbl23.MobileButton(v86, "DripzDash", "Dripz Dash", "rbxassetid://124448418211665", fn33, { short = "DRIPZ" })

					tbl23.Toggle(v86, {
						Group = "DripzDash",
						Field = "DashFollowsTurn",
						Title = "Dash Follows Turn",
						Tip = "Bends the game's dash the way the tech turns you. Without it only your body turns and the dash keeps going straight.",
					})

					v86:AddSection("Movement")

					tbl23.Toggle(v86, {
						Group = "DripzDash",
						Field = "AutoJump",
						Title = "Auto Jump",
						Tip = "Pushes you upward right before the dash, using Jump Strength. Does nothing while Jump Strength is 0.",
					})

					tbl23.Slider(v86, {
						Group = "DripzDash",
						Field = "JumpStrength",
						Title = "Jump Strength",
						Min = 0,
						Max = 100,
						Tip = "Upward speed for Auto Jump.",
					})

					tbl23.Toggle(v86, {
						Group = "DripzDash",
						Field = "JumpAfterDash",
						Title = "Jump After Dash",
						Tip = "Taps jump right after the dash (part of the tech). Turn off if you never want the jump. The press is always released, so it can't turn your M1s into an uppercut any more.",
					})

					tbl23.Slider(v86, {
						Group = "DripzDash",
						Field = "JumpHoldTime",
						Title = "Jump Hold Time",
						Min = 0.02,
						Max = 0.3,
						Inc = 0.01,
						Suffix = "s",
						Tip = "How long jump is held before it's released. Keep it short: holding jump while you M1 makes an uppercut.",
					})

					local tbl27

					tbl27 = {
						last = 0,
						conns = {},
						ping = { t = -1, v = 0 },
						oneWay = function()
							local v88 = v41.clock()
							if not (v88 - tbl27.ping.t < 0.5) then
								tbl27.ping.t = v88
								local n54 = 0

								v57(function()
									n54 = v37:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
								end)

								local n55 = (v56(n54) or 0) / 2000

								if n55 <= 0 then
									local v89, v90 = v57(function()
										return localPlayer:GetNetworkPing()
									end)

									if v89 then
										n55 = v56(v90) or 0
									else
										n55 = 0
										tbl27.ping.v = v38.clamp(n55, 0, 1)
										return tbl27.ping.v
									end
								end

								tbl27.ping.v = v38.clamp(n55, 0, 1)
							end
							return tbl27.ping.v
						end,
					}

					local function offset()
						local n54

						if dripzDash.AutoPingComp then
							n54 = tbl27.oneWay() * (dripzDash.AutoPingPercent or 100) / 100 or 0
						else
							n54 = 0
						end

						return (dripzDash.AutoDelay or 0) - n54
					end

					tbl27.offset = offset

					tbl27.onTrack = function(arg)
						local v88 = arg

						if dripzDash.Enabled then
							if dripzDash.AutoActivate then
								if not flag5 then
									local animation = v88.Animation

									if animation then
										if v55(animation.AnimationId):find("10503381238", 1, true) then
											local v89 = v41.clock()
											if not (v89 - tbl27.last < 0.4) then
												tbl27.last = v89
												if not ragdollPaused() then
													local v90 = getClosestTarget()
													local character = localPlayer.Character
													local humanoidRootPart

													if character then
														character = localPlayer.Character:FindFirstChild("HumanoidRootPart")

														if v90 then
															humanoidRootPart = v90:FindFirstChild("HumanoidRootPart")

															if character then
																if humanoidRootPart then
																	if not ((humanoidRootPart.Position - character.Position).Magnitude > (dripzDash.AutoRange or 20)) then
																		local v91 = tbl27.offset()
																		local flag7 = dripzDash.AutoMode ~= "Movement Only"

																		local function fn34()
																			if v91 > 0 then
																				v42.wait(v91)
																				if flag5 or ragdollPaused() then
																					return
																				end

																				if not flag7 then
																					if not v88.IsPlaying then
																						return
																					end
																				end
																			end

																			if flag7 then
																				fn33({ target = v90, full = true })
																				return
																			end
																			fn33({ target = v90, skip = v38.clamp(-v91, 0, dripzDash.AutoMaxSkip or 0.25) })
																		end

																		v42.spawn(fn34)
																		return
																	end
																end

																return
															end
														elseif character then
															return
														end
													elseif v90 then
														humanoidRootPart = v90:FindFirstChild("HumanoidRootPart")
													end

													return
												end
											end
										end

										return
									end

									return
								end
							end

							return
						end
					end

					local function hook(arg)
						for _, conn in v52(tbl27.conns) do
							conn:Disconnect()
						end

						tbl27.conns = {}
						local humanoid = arg:WaitForChild("Humanoid", 5)

						if humanoid then
							v39.insert(tbl27.conns, humanoid.AnimationPlayed:Connect(tbl27.onTrack))
							local animator = humanoid:FindFirstChildOfClass("Animator")

							if not animator then
								animator = humanoid:WaitForChild("Animator", 5)
								if not animator then
									return
								end
							end

							v39.insert(tbl27.conns, animator.AnimationPlayed:Connect(tbl27.onTrack))
							return
						end
					end

					tbl27.hook = hook

					if localPlayer.Character then
						v42.spawn(tbl27.hook, localPlayer.Character)
					end

					localPlayer.CharacterAdded:Connect(function(character)
						fn31()
						tbl27.hook(character)
					end)

					v86:AddSection("Auto Activate")

					tbl23.Toggle(v86, {
						Group = "DripzDash",
						Field = "AutoActivate",
						Title = "Auto Activate",
						Tip = "Runs Dripz by itself when animation 10503381238 plays on you and a target is in range.",
					})

					tbl23.Dropdown(v86, {
						Group = "DripzDash",
						Field = "AutoMode",
						Title = "Auto Mode",
						Values = { "Full Tech", "Movement Only" },
						Tip = "Full Tech = does the whole tech like pressing the key, dash included. Movement Only = only the turn/lock, using the dash that's already playing (no dash of its own).",
					})

					tbl23.Slider(v86, {
						Group = "DripzDash",
						Field = "AutoRange",
						Title = "Auto Range (studs)",
						Min = 5,
						Max = 60,
						Tip = "Only auto-activates when the closest target is within this distance.",
					})

					tbl23.Toggle(v86, {
						Group = "DripzDash",
						Field = "AutoPingComp",
						Title = "Ping Compensation",
						Tip = "Your dash animation shows up about one-way ping after the server started the dash. This skips that much of the tech so the turn lines up with the server.",
					})

					tbl23.Slider(v86, {
						Group = "DripzDash",
						Field = "AutoPingPercent",
						Title = "Compensation Amount",
						Min = 0,
						Max = 200,
						Inc = 5,
						Suffix = "%",
						Tip = "100% = your full one-way ping. Raise it if the lock still feels late, lower it if it feels early.",
					})

					tbl23.Slider(v86, {
						Group = "DripzDash",
						Field = "AutoDelay",
						Title = "Fire Delay",
						Min = 0,
						Max = 0.5,
						Inc = 0.01,
						Suffix = "s",
						Tip = "How long after the animation the tech fires, at 0 ping. Ping Compensation takes your one-way ping off this, so at higher ping it fires earlier.",
					})

					tbl23.Slider(v86, {
						Group = "DripzDash",
						Field = "AutoMaxSkip",
						Title = "Max Skip (Movement Only)",
						Min = 0,
						Max = 0.4,
						Inc = 0.01,
						Suffix = "s",
						Tip = "Caps how much of the tech ping compensation can skip, so at very high ping you still get the later phases.",
					})

					tbl23.Toggle(v86, {
						Group = "DripzDash",
						Field = "AutoJumpAfter",
						Title = "Jump Tap In Auto",
						Tip = "Also does the Jump After Dash tap when auto-activated (only if Jump After Dash is on).",
					})

					local v88 = v86:AddParagraph({ Title = "Auto Timing", Description = "Measuring ping..." })

					local function fn34()
						local v89 = nil

						while true do
							v42.wait(0.5)

							if v63:IsOpen() then
								if dripzDash.AutoActivate then
									local v90 = v38.floor(tbl27.oneWay() * 1000 + 0.5)
									local v91 = tbl27.offset()
									local str5

									if dripzDash.AutoMode ~= "Movement Only" then
										str5 = ("One-way ping: %d ms\nFires %.2fs after the animation"):format(v90, v38.max(0, v91))
									elseif v91 > 0 then
										str5 = ("One-way ping: %d ms\nStarts %.2fs after your dash"):format(v90, v91)
									else
										str5 = ("One-way ping: %d ms\nStarts instantly, skipping %.2fs"):format(v90, v38.clamp(-v91, 0, dripzDash.AutoMaxSkip or 0.25))
									end
									if str5 == v89 then
										continue
									end

									v57(v88.Set, v88, str5)
									v89 = str5
								end
							end
						end
					end

					v42.spawn(fn34)
					v87:AddSection("Aim")

					tbl23.Toggle(v87, {
						Group = "DripzDash",
						Field = "CharacterLock",
						Title = "Character Lock",
						Tip = tbl22.CharLock .. " Turn speed follows the phase strengths below.",
					})

					tbl23.Toggle(v87, { Group = "DripzDash", Field = "CameraFollow", Title = "Aim Lock (Camera)", Tip = tbl22.CamLock })

					tbl23.Slider(v87, {
						Group = "DripzDash",
						Field = "CameraFollowStrength",
						Title = "Aim Lock Strength",
						Min = 0.01,
						Max = 1,
						Inc = 0.01,
						Tip = tbl22.CamStrength,
					})

					v87:AddSection("Phases")

					tbl23.Slider(v87, {
						Group = "DripzDash",
						Field = "Phase1Strength",
						Title = "Phase 1 (0 - 0.2s)",
						Min = 0,
						Max = 200,
						Tip = "Turn strength for the first 0.2s of the dash. 0 = no turning.",
					})

					tbl23.Slider(v87, {
						Group = "DripzDash",
						Field = "Phase2Strength",
						Title = "Phase 2 (0.2 - 0.4s)",
						Min = 0,
						Max = 300,
						Tip = "Turn strength for the second phase.",
					})

					tbl23.Slider(v87, {
						Group = "DripzDash",
						Field = "Phase3Strength",
						Title = "Phase 3 (0.4 - 0.5s)",
						Min = 0,
						Max = 500,
						Tip = "Turn strength for the third phase.",
					})

					tbl23.Slider(v87, {
						Group = "DripzDash",
						Field = "Phase4Strength",
						Title = "Phase 4 (0.5 - 0.6s)",
						Min = 0,
						Max = 500,
						Tip = "Turn strength for the final phase.",
					})

					local function fn35()
						return flag5
					end

					local function fn36()
						return v85
					end

					local function fn37()
						local n57

						if dripzDash.AutoJump then
							if dripzDash.JumpStrength > 0 then
								n57 = 0.05
							else
								n57 = 0
							end
						else
							n57 = 0
							return n57 + 0.4
						end

						return n57 + 0.4
					end

					tbl23.Magnet(v86, v87, "DripzDash", fn35, fn36, {
						{
							"Dash",
							function()
								if dripzDash.AutoJump then
									if dripzDash.JumpStrength > 0 then
										return 0.05
									end
								end

								return 0
							end,
						},
						{
							"Phase 2 (+0.2s)",
							function()
								local n57

								if dripzDash.AutoJump then
									if dripzDash.JumpStrength > 0 then
										n57 = 0.05
									else
										n57 = 0
									end
								else
									n57 = 0
									return n57 + 0.2
								end

								return n57 + 0.2
							end,
						},
						{ "Phase 3 (+0.4s)", fn37 },
						{
							"Phase 4 (+0.5s)",
							function()
								local n57

								if dripzDash.AutoJump then
									if dripzDash.JumpStrength > 0 then
										n57 = 0.05
									else
										n57 = 0
									end
								else
									n57 = 0
									return n57 + 0.5
								end

								return n57 + 0.5
							end,
						},
					})

					tbl23.OnBind("DripzDash", "Key", function()
						if dripzDash.Enabled then
							v42.spawn(fn33)
							return
						end
					end)

					tbl23.OnRagdoll(fn31)
				end)

				fn13("Solitude Tech", function()
					local solitude = tbl15.Solitude

					local tbl27 = {
						active = false,
						conn = nil,
						target = nil,
						camBound = false,
						camName = "ByteSenseSolitudeCam_" .. v55(localPlayer.UserId),
						camToken = 0,
					}

					local function fn29()
						if tbl27.camBound then
							RunService:UnbindFromRenderStep(tbl27.camName)
							tbl27.camBound = false
						end

						tbl27.camTarget = nil
					end

					local function fn30(camTarget)
						fn29()

						if solitude.CameraMode ~= "Follow" then
							if solitude.CameraMode ~= "Lock" then
								return
							end
						end

						tbl27.camToken = tbl27.camToken + 1
						tbl27.camTarget = camTarget
						RunService:BindToRenderStep(tbl27.camName, v49.RenderPriority.Camera.Value + 1, function(...) end)
						tbl27.camBound = true
					end

					local function fn31()
						local v85 = tbl27
						tbl27.active = false
						v85.target = nil
						local cameraHoldAfter = solitude.CameraHoldAfter or 0

						if tbl27.camBound and cameraHoldAfter > 0 then
							local camToken = tbl27.camToken

							v42.delay(cameraHoldAfter, function()
								if tbl27.camToken == camToken then
									if not tbl27.active then
										fn29()
										return
									end
								end
							end)
						else
							fn29()
						end

						if tbl27.conn then
							tbl27.conn:Disconnect()
							tbl27.conn = nil
						end

						if localPlayer.Character then
							local humanoid = localPlayer.Character:FindFirstChild("Humanoid")
							if humanoid then
								humanoid.AutoRotate = true
								return
							end
						end
					end

					local function fn32()
						if solitude.JumpMode == "Before Dash" then
							local jumpDashDelay = solitude.JumpDashDelay
							if jumpDashDelay then
								return jumpDashDelay
							end
						end
						return 0
					end

					local function fn33(arg)
						local lookVector = arg.LookVector
						return v38.atan2(-lookVector.X, -lookVector.Z)
					end

					local function fn34(arg, arg2)
						arg.CFrame = v45.new(arg.Position) * v45.Angles(0, arg2, 0)
					end

					local function fn35()
						local n57 = 640928277
						local pRandomize = solitude.PRandomize
						local n58

						if pRandomize then
							n58 = v38.clamp(solitude.PRandAmount or 0.35, 0, 1) or 0
						else
							n58 = 0
						end

						local function fn36(arg2)
							return 1 + (v38.random() * 2 - 1) * arg2 * n58, 246073112
						end

						local n60

						if pRandomize then
							n60 = (solitude.PRandEnd or 4) * (0.35 + 0.65 * v38.random()) or 0
						else
							n60 = 0
						end

						local n61 = v38.random() * 3.1415926535897931 * 2

						local v85, v86 = fn36(0.35)

						local tbl28 = {
							stem = n57 == 136510230,
							bowl = fn36(0.35),
							size = fn36(0.25),
							width = fn36(0.35),
							loopAng = 3.1415926535897931 * fn36(0.2),
							endOff = v43.new(v38.cos(n61) * n60, 0, v38.sin(n61) * n60),
						}

						local wobble

						if pRandomize then
							wobble = (solitude.PRandWobble or 0.3) * n58 * 0.35 or 0
						else
							wobble = 0
						end

						tbl28.wobble = wobble
						tbl28.wobFreq = 5 + v38.random() * 5
						tbl28.wobPhase = v38.random() * 3.1415926535897931 * 2
						local lean

						if pRandomize then
							lean = (v38.random() * 2 - 1) * 0.17453292519943295 * n58 or 0
						else
							lean = 0
							tbl28.lean = lean
							return tbl28
						end

						tbl28.lean = lean
						return tbl28
					end

					local function fn36(arg, arg2)
						local v85 = arg
						local v86 = arg2 or fn35()
						local n58

						if solitude.PMirror then
							n58 = 1
						else
							n58 = -1
						end

						local pStemTime = solitude.PStemTime
						local n59 = (pStemTime or 0.2) * v86.stem
						local n60 = (solitude.PBowlTime or 0.3) * v86.bowl
						local n61 = v86.wobble * v38.sin(v85 * v86.wobFreq + v86.wobPhase)
						if v85 < n59 then
							return "stem", v86.lean + n61
						end
						local n62 = v85 - n59
						local n63 = n60 * 1.5
						if n62 < n63 then
							local n64 = n62 / v38.max(n63, 0.001)
							return "loop", v86.lean + n58 * v86.loopAng * 1.5 * (n64 + 0.08 * v38.sin(n64 * 3.1415926535897931) * (v86.bowl - 1)) + n61
						end
						local n64 = n62 - n63
						local pReturnTime = solitude.PReturnTime

						if pReturnTime and n64 < pReturnTime or not pReturnTime and n64 < 1 then
							return "return"
						end

						return nil
					end

					local function fn37(arg, arg2)
						local v85 = arg
						local v86 = arg2 or fn35()
						local n58 = (solitude.PStemLength or 30) * v86.size
						local v87 = v38.min(n58 * (solitude.PBowlHeight or 0.5) * v86.bowl / 2, n58 * 0.45)
						local n59

						if solitude.PMirror then
							n59 = -1
						else
							n59 = 1
						end

						local angles = v45.Angles
						local n60 = v45.new(v85.Position) * angles(0, fn33(v85), 0)
						local tbl28 = {}

						t_1 = 1

						for i = 0, 8 do
							v39.insert(tbl28, v43.new(0, 0, n58 * i / 8))
						end

						t_1 = t_0
						t_1 = 1

						for i = 1, 24 do
							local v88 = v38.rad(90 - 180 * i / 24)
							v39.insert(tbl28, v43.new(n59 * v87 * v38.cos(v88) * (solitude.PBowlWidth or 1) * v86.width, 0, n58 - v87 + v87 * v38.sin(v88)))
						end

						t_1 = t_0
						local n62 = n58 - 2 * v87
						local v88 = tbl28[#tbl28]
						t_1 = 1

						for i = 1, 8 do
							local n63 = i / 8
							v39.insert(tbl28, v43.new(v88.X + (v86.endOff.X - v88.X) * n63, 0, n62 + (v86.endOff.Z - n62) * n63))
						end

						t_1 = t_0
						local v89 = v45.Angles(0, v86.lean, 0)
						local tbl29 = {}
						local tbl30 = {}

						for k, v90 in v52(tbl28) do
							local n63 = v89 * v43.new(v90.X + v86.wobble * 3 * v38.sin(k * 0.6 + v86.wobPhase), 0, v90.Z)
							tbl29[k] = (n60 * v45.new(n63.X, 0, -n63.Z)).Position
						end

						t_1 = t_0
						local n63 = 0
						t_1 = 1

						for i = 1, #tbl29 - 1 do
							tbl30[i] = (tbl29[i + 1] - tbl29[i]).Magnitude
							n63 += tbl30[i]
						end

						return tbl29, tbl30, n63
					end

					local function fn38(arg)
						local v85 = getClosestTarget()

						if v85 then
							local humanoidRootPart = v85:FindFirstChild("HumanoidRootPart")

							if humanoidRootPart then
								local magnitude = (humanoidRootPart.Position - arg).Magnitude
								local pEndRange = solitude.PEndRange

								if pEndRange and magnitude <= pEndRange or not pEndRange and magnitude <= 40 then
									return v85, humanoidRootPart
								end
							end
						end

						local pEndRange = solitude.PEndRange or 40
						local v86 = nil
						local v87 = nil

						for _, player in v52(Players:GetPlayers()) do
							local flag5 = player ~= localPlayer

							if flag5 then
								flag5 = player.Character

								if flag5 then
									local humanoidRootPart = flag5:FindFirstChild("HumanoidRootPart")
									local humanoid = flag5:FindFirstChildOfClass("Humanoid")

									if humanoidRootPart then
										if humanoid then
											if humanoid.Health > 0 then
												local magnitude = (humanoidRootPart.Position - arg).Magnitude

												if magnitude < pEndRange then
													pEndRange = magnitude
													v86 = flag5
													v87 = humanoidRootPart
												end
											end
										end
									end
								end

								continue
							end
						end

						return v86, v87
					end

					local function fn39(arg, arg2)
						local position = arg.Position
						local v85 = v43.new(arg2.Position.X - position.X, 0, arg2.Position.Z - position.Z)

						if v85.Magnitude > 0.05 then
							AntiSnap.face(arg, v85, arg2)
						end

						if solitude.PEndCamera then
							v57(function()
								fn17(Workspace.CurrentCamera, arg2.Position, 1)
							end)

							return
						end
					end

					local function fn40(arg, arg2)
						local v85 = arg
						local v86 = arg2

						if solitude.PEndTarget then
							if v85 then
								if v85.Parent then
									local v87, v88 = fn38(v85.Position)

									if v88 then
										fn39(v85, v88)
									elseif solitude.PFaceStartAtEnd then
										if v86 then
											if v85 then
												if v85.Parent then
													fn34(v85, v86)
												end
											end
										end
									end
								elseif solitude.PFaceStartAtEnd then
									if v86 then
										if v85 then
											if v85.Parent then
												fn34(v85, v86)
											end
										end
									end
								end
							elseif solitude.PFaceStartAtEnd then
								if v86 then
									if v85 then
										if v85.Parent then
											fn34(v85, v86)
										end
									end
								end
							end
						elseif solitude.PFaceStartAtEnd then
							if v86 then
								if v85 then
									if v85.Parent then
										fn34(v85, v86)
									end
								end
							end
						end

						if tbl27.chain then
							tbl27.chain.t = v41.clock()
						end

						if solitude.PStopAtEnd then
							if v85 then
								if v85.Parent then
									local pStopHold = solitude.PStopHold or 0.15
									local position = v85.Position
									local n58 = v85.CFrame - v85.Position
									local v87 = v41.clock()
									local connection = nil

									local function fn41()
										if v85.Parent then
											if pStopHold < v41.clock() - v87 then
												connection:Disconnect()
												return
											end
											v85.AssemblyLinearVelocity = v43.new(0, v38.min(v85.AssemblyLinearVelocity.Y, 0), 0)
											v85.CFrame = v45.new(position.X, v85.Position.Y, position.Z) * n58
											return
										end

										connection:Disconnect()
									end

									connection = RunService.Heartbeat:Connect(fn41)
									v85.AssemblyLinearVelocity = v43.new(0, v85.AssemblyLinearVelocity.Y, 0)
								end
							end
						end

						fn31()
					end

					tbl27.chain = tbl27.chain or nil

					local function fn41(arg)
						local n59 = arg
						local v85 = v41.clock()
						local chain = tbl27.chain

						if solitude.PKeepHeading and chain then
							local n60 = v85 - chain.t
							local pChainTime = solitude.PChainTime or 3

							if n60 <= pChainTime then
								n59 = v45.new(n59.Position) * v45.Angles(0, chain.yaw, 0)
							else
								chain = { yaw = fn33(n59), t = v85 }
							end
						else
							chain = { yaw = fn33(n59), t = v85 }
						end

						tbl27.chain = chain

						local v87 = fn33(n59)
						local v88 = fn35()
						local position = (v45.new(n59.Position) * v45.Angles(0, v87, 0) * v45.new(v88.endOff.X, 0, -v88.endOff.Z)).Position
						tbl27.rejoined = false

						if solitude.PMove == "CFrame" then
							local v92, v93, v94 = fn37(n59, v88)
						end

						if tbl27.conn then
							tbl27.conn:Disconnect()
						end

						tbl27.conn = RunService.RenderStepped:Connect(fn14("Solitude P-Shape", function(...) end))
					end

					local function fn42(arg, arg2, arg3)
						local flag5, useJumpPower

						if arg.UseJumpPower then
							flag5 = arg.JumpPower > 0

							if flag5 then
								v57(function()
									arg:ChangeState(v49.HumanoidStateType.Jumping)
								end)

								arg.Jump = true
							else
								useJumpPower = arg.UseJumpPower
								flag5 = not useJumpPower

								if not useJumpPower then
									flag5 = arg.JumpHeight > 0

									if flag5 then
										v57(function()
											arg:ChangeState(v49.HumanoidStateType.Jumping)
										end)

										arg.Jump = true
									end
								end
							end
						else
							useJumpPower = arg.UseJumpPower
							flag5 = not useJumpPower

							if not useJumpPower then
								flag5 = arg.JumpHeight > 0

								if flag5 then
									v57(function()
										arg:ChangeState(v49.HumanoidStateType.Jumping)
									end)

									arg.Jump = true
								end
							end
						end

						local jumpBoost = solitude.JumpBoost
						local assemblyLinearVelocity

						if not jumpBoost then
							jumpBoost = 0
						end
						if flag5 then
							if jumpBoost > 0 then
								assemblyLinearVelocity = arg2.AssemblyLinearVelocity
								arg2.AssemblyLinearVelocity = v43.new(assemblyLinearVelocity.X, v38.max(assemblyLinearVelocity.Y, jumpBoost), assemblyLinearVelocity.Z)
							end
							if arg3 then
								tapJump(arg3, solitude.JumpHoldTime)
								return
							end
						elseif jumpBoost <= 0 then
							jumpBoost = 45
							assemblyLinearVelocity = arg2.AssemblyLinearVelocity
							arg2.AssemblyLinearVelocity = v43.new(assemblyLinearVelocity.X, v38.max(assemblyLinearVelocity.Y, jumpBoost), assemblyLinearVelocity.Z)
							if arg3 then
								tapJump(arg3, solitude.JumpHoldTime)
								return
							end
						elseif jumpBoost > 0 then
							assemblyLinearVelocity = arg2.AssemblyLinearVelocity
							arg2.AssemblyLinearVelocity = v43.new(assemblyLinearVelocity.X, v38.max(assemblyLinearVelocity.Y, jumpBoost), assemblyLinearVelocity.Z)
							if arg3 then
								tapJump(arg3, solitude.JumpHoldTime)
								return
							end
						elseif arg3 then
							tapJump(arg3, solitude.JumpHoldTime)
							return
						end
					end

					local function fn43()
						if solitude.Enabled then
							if not tbl27.active then
								if isRagdolled(localPlayer.Character) then
									v63:Notify({
										Title = "Solitude Tech",
										Content = "Cannot use while ragdolled.",
										Type = "warning",
										Duration = 1,
									})

									return
								end

								local v85 = getClosestTarget()
								local character = localPlayer.Character

								if character then
									local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
									local humanoid = character:FindFirstChild("Humanoid")

									if humanoidRootPart then
										if humanoid then
											local communicate = character:FindFirstChild("Communicate")
											local cFrame = humanoidRootPart.CFrame

											local v86 = tbl27
											tbl27.active = true
											v86.target = v85

											if v85 then
												fn30(v85)
											end

											humanoid.AutoRotate = false

											if solitude.JumpMode == "Before Dash" then
												fn42(humanoid, humanoidRootPart, communicate)
												local jumpDashDelay = solitude.JumpDashDelay

												if jumpDashDelay then
													if jumpDashDelay > 0 then
														v42.wait(solitude.JumpDashDelay)
													end
												end

												if not tbl27.active then
													return
												end
											end

											fireDashRemote()

											if solitude.JumpMode == "After Dash" then
												fn42(humanoid, humanoidRootPart, communicate)
											end

											fn41(cFrame)
											return
										end

										return
									end
								end
							end

							return
						end
					end

					local v85, v86 = fn22(v73)
					v85:AddSection("General")

					tbl23.Toggle(v85, {
						Group = "Solitude",
						Field = "Enabled",
						Title = "Enable Solitude Tech",
						Tip = tbl22.Enable,
						OnChange = function(arg)
							if arg then
								return
							end
							fn31()
						end,
					})

					tbl23.Key(v85, { Group = "Solitude", Field = "Key" })
					tbl23.MobileButton(v85, "Solitude", "Solitude", "rbxassetid://83380517901735", fn43, { short = "SOLI" })

					tbl23.Toggle(v85, {
						Group = "Solitude",
						Field = "DashFollowsTurn",
						Title = "Dash Follows Turn",
						Tip = "Steer mode: bends the game's dash along the P. Without it only your body turns and the P comes out much smaller.",
					})

					v85:AddSection("Jump")

					tbl23.Dropdown(v85, {
						Group = "Solitude",
						Field = "JumpMode",
						Title = "Jump",
						Values = { "Before Dash", "After Dash", "Off" },
						Tip = "When the jump happens: before the dash (default), right after it, or not at all.",
					})

					tbl23.Slider(v85, {
						Group = "Solitude",
						Field = "JumpDashDelay",
						Title = "Jump -> Dash Delay",
						Min = 0,
						Max = 0.3,
						Inc = 0.01,
						Suffix = "s",
						Tip = "Before Dash only: how long after the jump the dash fires.",
					})

					tbl23.Slider(v85, {
						Group = "Solitude",
						Field = "JumpBoost",
						Title = "Jump Boost",
						Min = 0,
						Max = 100,
						Tip = "Extra upward push on the jump. 0 = normal jump. If the game blocks jumping at that moment you still get pushed up (45 if this is 0).",
					})

					tbl23.Slider(v85, {
						Group = "Solitude",
						Field = "JumpHoldTime",
						Title = "Jump Hold Time",
						Min = 0.02,
						Max = 0.3,
						Inc = 0.01,
						Suffix = "s",
						Tip = "How long jump is held before it's released. Keep it short so your M1s don't turn into an uppercut.",
					})

					v85:AddSection("Camera")

					tbl23.Dropdown(v85, {
						Group = "Solitude",
						Field = "CameraMode",
						Title = "Camera",
						Values = { "Off", "Follow", "Lock" },
						Tip = "Lock = camera aims straight at the target (up/down too) for the whole tech. Follow = only turns left/right toward them. Off = your camera is left alone.",
					})

					tbl23.Slider(v85, {
						Group = "Solitude",
						Field = "CameraFollowStrength",
						Title = "Camera Strength",
						Min = 0.01,
						Max = 1,
						Inc = 0.01,
						Tip = tbl22.CamStrength,
					})

					tbl23.Slider(v85, {
						Group = "Solitude",
						Field = "CameraAimHeight",
						Title = "Aim Height",
						Min = -3,
						Max = 5,
						Inc = 0.5,
						Suffix = " studs",
						Tip = "Lock only: aim this far above (or below) the target's body centre. 1.5 is about head height.",
					})

					tbl23.Slider(v85, {
						Group = "Solitude",
						Field = "CameraHoldAfter",
						Title = "Keep Locked After",
						Min = 0,
						Max = 2,
						Inc = 0.05,
						Suffix = "s",
						Tip = "How long the camera stays on them after the tech ends, so you can follow up. 0 = lets go right away.",
					})

					v86:AddSection("P Shape")

					tbl23.Dropdown(v86, {
						Group = "Solitude",
						Field = "PMove",
						Title = "P Movement",
						Values = { "Steer", "CFrame" },
						Tip = "Steer = turns you along the P while the game's dash carries you (looks legit, size depends on the dash). CFrame = moves you along the exact P shape.",
					})

					tbl23.Toggle(v86, {
						Group = "Solitude",
						Field = "PMirror",
						Title = "Mirror P",
						Tip = "Loop on the left instead of the right.",
					})

					v86:AddSection("Repeats")

					tbl23.Toggle(v86, {
						Group = "Solitude",
						Field = "PKeepHeading",
						Title = "Keep Heading On Repeats",
						Tip = "Pressing again soon after uses the same direction as your first P, so you don't drift round in a triangle.",
					})

					tbl23.Slider(v86, {
						Group = "Solitude",
						Field = "PChainTime",
						Title = "Repeat Window",
						Min = 0.5,
						Max = 10,
						Inc = 0.5,
						Suffix = "s",
						Tip = "Presses within this long of the last P ending keep the same heading.",
					})

					tbl23.Toggle(v86, {
						Group = "Solitude",
						Field = "PFaceStartAtEnd",
						Title = "Face Start Direction At End",
						Tip = "Turns you back to the way you started when the P ends (unless Target At End found someone).",
					})

					v86:AddSection("Target At End")

					tbl23.Toggle(v86, {
						Group = "Solitude",
						Field = "PEndTarget",
						Title = "Target At End",
						Tip = "When the P finishes, target the closest player.",
					})

					tbl23.Dropdown(v86, {
						Group = "Solitude",
						Field = "PEndAction",
						Title = "End Action",
						Values = { "Face", "Go To" },
						Tip = "Face = finish the P, then turn to them. Go To = the last part of the P heads to them instead of back to your start.",
					})

					tbl23.Slider(v86, {
						Group = "Solitude",
						Field = "PEndRange",
						Title = "End Target Range",
						Min = 5,
						Max = 150,
						Suffix = " studs",
						Tip = "Only targets someone this close. Nobody in range = the P ends normally.",
					})

					tbl23.Slider(v86, {
						Group = "Solitude",
						Field = "PEndStopDist",
						Title = "Go To: Stop Distance",
						Min = 1,
						Max = 15,
						Inc = 0.5,
						Suffix = " studs",
					})

					tbl23.Toggle(v86, { Group = "Solitude", Field = "PEndCamera", Title = "Turn Camera To Them" })
					v86:AddSection("Randomize")

					tbl23.Toggle(v86, {
						Group = "Solitude",
						Field = "PRandomize",
						Title = "Randomize",
						Tip = "Every P comes out a bit different: stem, loop size, loop angle, a slight lean and where it ends. Looks less robotic.",
					})

					tbl23.Slider(v86, {
						Group = "Solitude",
						Field = "PRandAmount",
						Title = "Random Amount",
						Min = 0,
						Max = 1,
						Inc = 0.05,
						Tip = "0 = perfect P every time. 1 = very loose.",
					})

					tbl23.Slider(v86, {
						Group = "Solitude",
						Field = "PRandEnd",
						Title = "End Spread",
						Min = 0,
						Max = 12,
						Inc = 0.5,
						Suffix = " studs",
						Tip = "How far off your starting line the P can end.",
					})

					tbl23.Slider(v86, {
						Group = "Solitude",
						Field = "PRandWobble",
						Title = "Wobble",
						Min = 0,
						Max = 1,
						Inc = 0.05,
						Tip = "Small wavy steering so the lines aren't ruler-straight. 0 = smooth.",
					})

					v86:AddSection("P Size")

					tbl23.Slider(v86, {
						Group = "Solitude",
						Field = "PStemTime",
						Title = "Steer: Stem Time",
						Min = 0,
						Max = 0.6,
						Inc = 0.01,
						Suffix = "s",
						Tip = "How long you go straight before the loop.",
					})

					tbl23.Slider(v86, {
						Group = "Solitude",
						Field = "PBowlTime",
						Title = "Steer: Loop Time",
						Min = 0.05,
						Max = 1,
						Inc = 0.01,
						Suffix = "s",
						Tip = "How long the loop takes. Longer = bigger loop.",
					})

					v86:AddSection("Ending")

					tbl23.Slider(v86, {
						Group = "Solitude",
						Field = "PReturnRadius",
						Title = "Steer: Return Radius",
						Min = 0.5,
						Max = 8,
						Inc = 0.5,
						Suffix = " studs",
						Tip = "How close to your start point counts as finished.",
					})

					tbl23.Toggle(v86, {
						Group = "Solitude",
						Field = "PStopAtEnd",
						Title = "Stop At End",
						Tip = "Stops you dead when the P is done, so you don't keep sliding.",
					})

					tbl23.Slider(v86, {
						Group = "Solitude",
						Field = "PStopHold",
						Title = "Stop Hold",
						Min = 0,
						Max = 0.5,
						Inc = 0.01,
						Suffix = "s",
						Tip = "How long you're held still at the end, so the dash can't push you on.",
					})

					tbl23.Slider(v86, {
						Group = "Solitude",
						Field = "PReturnTime",
						Title = "Steer: Max Return Time",
						Min = 0.1,
						Max = 2,
						Inc = 0.05,
						Suffix = "s",
						Tip = "Longest it will spend heading back to your start point before it gives up and stops.",
					})

					v86:AddSection("CFrame Mode")

					tbl23.Slider(v86, {
						Group = "Solitude",
						Field = "PStemLength",
						Title = "CFrame: Height",
						Min = 5,
						Max = 120,
						Suffix = " studs",
						Tip = "How tall the P is.",
					})

					tbl23.Slider(v86, {
						Group = "Solitude",
						Field = "PBowlHeight",
						Title = "CFrame: Loop Size",
						Min = 0.3,
						Max = 0.8,
						Inc = 0.05,
						Tip = "How much of the stem the loop covers.",
					})

					tbl23.Slider(v86, {
						Group = "Solitude",
						Field = "PBowlWidth",
						Title = "CFrame: Loop Width",
						Min = 0.5,
						Max = 2.5,
						Inc = 0.1,
						Suffix = "x",
					})

					tbl23.Slider(v86, {
						Group = "Solitude",
						Field = "PSpeed",
						Title = "CFrame: Speed",
						Min = 20,
						Max = 400,
						Inc = 5,
						Suffix = " st/s",
					})

					local function fn44()
						return tbl27.active
					end

					local function fn45()
						return tbl27.target
					end

					local function fn46()
						local v87 = fn32()
						return v87 + (solitude.PStemTime or 0.2)
					end

					tbl23.Magnet(v85, v86, "Solitude", fn44, fn45, {
						{
							"Dash",
							function()
								return fn32()
							end,
						},
						{ "Loop", fn46 },
						{
							"Return",
							function()
								return fn32() + (solitude.PStemTime or 0.2) + (solitude.PBowlTime or 0.3)
							end,
						},
					})

					tbl23.OnBind("Solitude", "Key", function()
						if solitude.Enabled then
							v42.spawn(fn43)
							return
						end
					end)

					tbl23.OnRagdoll(fn31)
					localPlayer.CharacterAdded:Connect(fn31)
				end)

				fn13("Pattern Checker", function()
					local patternChecker = tbl15.PatternChecker
					local tbl27 = { folder = nil, y = nil, last = nil, lastActive = 0, dots = {}, conn = nil }

					local function fn29()
						local hl

						if tbl27.folder then
							if not tbl27.folder.Parent then
								tbl27.folder = v48.new("Folder")
								tbl27.folder.Name = "PatternCheckerCrumbs"
								tbl27.folder.Parent = Workspace
								tbl27.hl = v48.new("Highlight")
								hl = tbl27.hl
								tbl27.hl.FillTransparency = 0.5
								hl.OutlineTransparency = 0
								tbl27.hl.DepthMode = v49.HighlightDepthMode.AlwaysOnTop
								tbl27.hl.Adornee = tbl27.folder
								tbl27.hl.Enabled = patternChecker.ShowAboveAll == true
								tbl27.hl.Parent = tbl27.folder
							end
						else
							tbl27.folder = v48.new("Folder")
							tbl27.folder.Name = "PatternCheckerCrumbs"
							tbl27.folder.Parent = Workspace
							tbl27.hl = v48.new("Highlight")
							hl = tbl27.hl
							tbl27.hl.FillTransparency = 0.5
							hl.OutlineTransparency = 0
							tbl27.hl.DepthMode = v49.HighlightDepthMode.AlwaysOnTop
							tbl27.hl.Adornee = tbl27.folder
							tbl27.hl.Enabled = patternChecker.ShowAboveAll == true
							tbl27.hl.Parent = tbl27.folder
							return tbl27.folder
						end

						return tbl27.folder
					end

					local function fn30(arg)
						local n53 = arg
						local colorMode = patternChecker.ColorMode

						if colorMode ~= "Custom" then
							if colorMode ~= "Rainbow" then
								if colorMode ~= "Speed" then
									local v85 = v41.clock()
									local n54, fn31, v86, v87, v88, v89, accent

									if not tbl27.accentT or v85 - tbl27.accentT > 1 then
										fn31 = function()
											return v63:GetTheme()
										end

										v86, v87 = v57(fn31)
										v88 = tbl27
										v89 = tbl27

										if v86 and v87 then
											accent = v87.Accent or Color3.new(0.5058824, 0.4, 1)
										else
											accent = Color3.new(0.5058824, 0.4, 1)
											v88.accent = accent
											v89.accentT = v85
											return tbl27.accent
										end

										v88.accent = accent
										v89.accentT = v85
									end

									return tbl27.accent
								end

								local clamp = v38.clamp
								n53 = n53 or 0
								local max = v38.max
								local fastSpeed = patternChecker.FastSpeed
								local v85 = clamp(n53 / max(fastSpeed or 100, 1), 0, 1)
								return toWidget2(patternChecker.SlowColor, Color3.new(0.19607843, 0.5882353, 1)):Lerp(toWidget2(patternChecker.FastColor, Color3.new(1, 0.2509804, 0.2509804)), v85)
							end

							return v46.fromHSV(v41.clock() * 0.25 % 1, 0.85, 1)
						end

						return toWidget2(patternChecker.Color, Color3.new(0.5058824, 0.4, 1))
					end

					local function fn31(shape, color)
						local Part = v48.new("Part")
						Part.Anchored = true
						Part.CanCollide = false
						Part.CanQuery = false
						Part.CanTouch = false
						Part.CastShadow = false

						local function fn32()
							local v85 = Part
							v85.Material = v49.Material[patternChecker.Material or "Neon"]
						end

						if not v57(fn32) then
							Part.Material = v49.Material.Neon
						end
						color = color or fn30()

						Part.Color = color
						Part.Transparency = patternChecker.Transparency or 0

						if shape then
							Part.Shape = shape
						end

						if patternChecker.Glow then
							local PointLight = v48.new("PointLight")
							local color2 = Part.Color
							local glowBrightness = patternChecker.GlowBrightness or 1
							local glowRange = patternChecker.GlowRange or 4
							PointLight.Color = color2
							PointLight.Brightness = glowBrightness
							PointLight.Range = glowRange
							PointLight.Parent = Part
							return Part
						end

						return Part
					end

					tbl27.head = 1
					tbl27.tail = 0

					local function fn32()
						local maxDots = patternChecker.MaxDots or 600

						while maxDots < tbl27.tail - tbl27.head + 1 do
							local v85 = tbl27.dots[tbl27.head]
							tbl27.dots[tbl27.head] = nil
							tbl27.head = tbl27.head + 1

							if v85 then
								if v85.Parent then
									v85:Destroy()
								end
							end
						end

						if tbl27.head > 2000 then
							local dots = {}
							t_1 = 1

							for i = tbl27.head, tbl27.tail do
								dots[#dots + 1] = tbl27.dots[i]
							end

							t_1 = t_0
							local v85 = tbl27
							local v86 = tbl27
							tbl27.dots = dots
							v85.head = 1
							v86.tail = #dots
							return
						end
					end

					local function fn33(arg)
						arg.Parent = fn29()

						tbl27.tail = tbl27.tail + 1
						tbl27.dots[tbl27.tail] = arg
						fn32()
						local lifetime = patternChecker.Lifetime or 4

						if patternChecker.FadeOut then
							if lifetime > 0 then
								TweenService:Create(arg, TweenInfo.new(lifetime, v49.EasingStyle.Quad, v49.EasingDirection.In), { Transparency = 1 }):Play()
								local pointLight = arg:FindFirstChildOfClass("PointLight")

								if pointLight then
									TweenService:Create(pointLight, TweenInfo.new(lifetime), { Brightness = 0 }):Play()
								end
							end
						end

						local function fn34()
							if arg.Parent then
								arg:Destroy()
								return
							end
						end

						v42.delay(lifetime, fn34)
					end

					local function fn34()
						t_1 = 1

						for i = tbl27.head, tbl27.tail do
							local v85 = tbl27.dots[i]

							if v85 then
								if v85.Parent then
									v85:Destroy()
								end
							end
						end

						local v85 = tbl27
						local v86 = tbl27
						local v87 = tbl27
						local v88 = tbl27
						tbl27.dots = {}
						v85.head = 1
						v86.tail = 0
						v87.y = nil
						v88.last = nil
					end

					local tbl28 = {}

					local tbl29 = { t = -1, v = false }

					local function fn35(arg)
						local v85 = arg
						local v86 = v41.clock()
						if v86 - tbl29.t < 0.05 then
							return tbl29.v
						end
						tbl29.t = v86
						tbl29.v = false
						local v87 = v55(patternChecker.DashIds or "")
						local tbl30 = tbl28[v87]

						if not tbl30 then
							tbl30 = {}

							for match in v87:gmatch("%d+") do
								tbl30[match] = true
							end

							tbl28[v87] = tbl30
						end

						local animator = v85:FindFirstChildOfClass("Animator")

						if animator then
							for _, v88 in v52(animator:GetPlayingAnimationTracks()) do
								if v88.Animation then
									local match = v55(v88.Animation.AnimationId):match("%d+")

									if match then
										if tbl30[match] then
											tbl29.v = true
											return true
										end
									end
								end
							end

							return false
						end

						return false
					end

					tbl27.conn = RunService.Heartbeat:Connect(fn14("Pattern Checker Heartbeat", function(...) end))
					local v85, v86 = fn22(v75)
					v85:AddSection("General")

					local v87 = tbl23.Toggle(v85, {
						Group = "PatternChecker",
						Field = "Enabled",
						Title = "Enable Pattern Checker",
						Tip = "Leaves breadcrumbs along your path for every tech, kept level so you can see the pattern properly.",
						OnChange = function(arg)
							if arg then
								return
							end
							local v87 = tbl27
							tbl27.y = nil
							v87.last = nil
						end,
					})

					tbl23.Key(v85, { Group = "PatternChecker", Field = "Key" })

					tbl23.Dropdown(v85, {
						Group = "PatternChecker",
						Field = "Mode",
						Title = "When To Draw",
						Values = { "While Dashing", "Always" },
						Tip = "While Dashing = only while a dash animation plays (or you're moving fast). Always = every step you take.",
					})

					tbl23.Toggle(v85, {
						Group = "PatternChecker",
						Field = "SpeedTrigger",
						Title = "Count Fast Movement",
						Tip = "While Dashing mode: also draw when you move faster than Min Speed, so techs that move you directly show up too.",
					})

					tbl23.Slider(v85, {
						Group = "PatternChecker",
						Field = "MinSpeed",
						Title = "Min Speed",
						Min = 10,
						Max = 150,
						Suffix = " st/s",
					})

					tbl23.Slider(v85, {
						Group = "PatternChecker",
						Field = "EndDelay",
						Title = "Trail End Delay",
						Min = 0,
						Max = 2,
						Inc = 0.05,
						Suffix = "s",
						Tip = "How long after the dash stops the same trail keeps going (and stays at the same height).",
					})

					local function fn36(arg)
						local v88 = patternChecker
						v88.DashIds = v55(arg or "")
					end

					fn20("PatternChecker", "DashIds", v85:AddInput({
						Title = "Dash Animation IDs",
						Default = patternChecker.DashIds,
						Placeholder = "10503381238, 10480793962",
						Tooltip = "Animations that count as dashing, separated by commas.",
						Callback = fn36,
					}))

					v86:AddSection("Look")

					tbl23.Dropdown(v86, {
						Group = "PatternChecker",
						Field = "Style",
						Title = "Style",
						Values = { "Dots", "Trail" },
						Tip = "Dots = a glowing ball every few studs. Trail = one solid flat line along your path.",
					})

					tbl23.Slider(v86, {
						Group = "PatternChecker",
						Field = "Spacing",
						Title = "Spacing",
						Min = 0.25,
						Max = 5,
						Inc = 0.25,
						Suffix = " studs",
						Tip = "Dots: gap between dots. Trail: lower = smoother curves.",
					})

					tbl23.Slider(v86, {
						Group = "PatternChecker",
						Field = "Size",
						Title = "Size",
						Min = 0.2,
						Max = 2,
						Inc = 0.1,
						Suffix = " studs",
						Tip = "Dots: how big each dot is. Trail: how wide the line is.",
					})

					tbl23.Slider(v86, {
						Group = "PatternChecker",
						Field = "Lifetime",
						Title = "Lifetime",
						Min = 0.5,
						Max = 30,
						Inc = 0.5,
						Suffix = "s",
					})

					tbl23.Slider(v86, {
						Group = "PatternChecker",
						Field = "HeightOffset",
						Title = "Height",
						Min = -4,
						Max = 4,
						Inc = 0.5,
						Suffix = " studs",
						Tip = "Where the trail sits compared to your height when it started. -2.5 is about the floor.",
					})

					tbl23.Slider(v86, {
						Group = "PatternChecker",
						Field = "MaxDots",
						Title = "Max Pieces",
						Min = 50,
						Max = 2000,
						Inc = 50,
						Tip = "Oldest dots / trail pieces are removed past this, to keep FPS up.",
					})

					v86:AddButton({ Title = "Clear Breadcrumbs", Callback = fn34 })
					v86:AddSection("Appearance")

					tbl23.Dropdown(v86, {
						Group = "PatternChecker",
						Field = "ColorMode",
						Title = "Colour",
						Values = { "Accent", "Custom", "Rainbow", "Speed" },
						Tip = "Accent = your UI colour. Custom = pick below. Rainbow = cycles. Speed = slow colour to fast colour by how fast you were going.",
					})

					tbl23.Color(v86, { Group = "PatternChecker", Field = "Color", Title = "Custom Colour" })
					tbl23.Color(v86, { Group = "PatternChecker", Field = "SlowColor", Title = "Speed: Slow Colour" })
					tbl23.Color(v86, { Group = "PatternChecker", Field = "FastColor", Title = "Speed: Fast Colour" })

					tbl23.Slider(v86, {
						Group = "PatternChecker",
						Field = "FastSpeed",
						Title = "Speed: Full At",
						Min = 20,
						Max = 300,
						Inc = 5,
						Suffix = " st/s",
						Tip = "The speed that shows the full fast colour.",
					})

					tbl23.Dropdown(v86, {
						Group = "PatternChecker",
						Field = "Material",
						Title = "Material",
						Values = { "Neon", "SmoothPlastic", "ForceField", "Glass", "Plastic" },
					})

					tbl23.Slider(v86, {
						Group = "PatternChecker",
						Field = "Transparency",
						Title = "Transparency",
						Min = 0,
						Max = 0.9,
						Inc = 0.05,
					})

					tbl23.Dropdown(v86, {
						Group = "PatternChecker",
						Field = "DotShape",
						Title = "Dot Shape",
						Values = { "Ball", "Block", "Cylinder" },
						Tip = "Dots style only. Cylinder = flat discs on the ground.",
					})

					tbl23.Toggle(v86, {
						Group = "PatternChecker",
						Field = "FadeOut",
						Title = "Fade Out",
						Tip = "Fades away over the lifetime instead of vanishing at once.",
					})

					tbl23.Toggle(v86, {
						Group = "PatternChecker",
						Field = "Markers",
						Title = "Start / End Markers",
						Tip = "Green ball where a trail starts, red ball where it ends.",
					})

					tbl23.Toggle(v86, {
						Group = "PatternChecker",
						Field = "ShowAboveAll",
						Title = "Show Through Walls",
						Tip = "Draws the pattern on top of everything so the floor can't hide it.",
					})

					tbl23.Toggle(v86, {
						Group = "PatternChecker",
						Field = "Glow",
						Title = "Glow",
						Tip = "Adds light to each piece. Costs FPS with lots of pieces.",
					})

					tbl23.Slider(v86, {
						Group = "PatternChecker",
						Field = "GlowBrightness",
						Title = "Glow Brightness",
						Min = 0.1,
						Max = 5,
						Inc = 0.1,
					})

					tbl23.Slider(v86, {
						Group = "PatternChecker",
						Field = "GlowRange",
						Title = "Glow Range",
						Min = 1,
						Max = 12,
						Inc = 0.5,
						Suffix = " studs",
					})

					tbl23.OnBind("PatternChecker", "Key", function()
						if v87 and v87.Set then
							v87:Set(not patternChecker.Enabled)
						else
							patternChecker.Enabled = not patternChecker.Enabled
						end

						local v88 = v63
						local notify = v63.Notify
						local tbl30 = { Title = "Pattern Checker" }
						local content

						if patternChecker.Enabled then
							content = "On"
						else
							content = "Off"
						end

						tbl30.Content = content
						tbl30.Type = "info"
						tbl30.Duration = 1
						notify(v88, tbl30)
					end)

					local characterAdded = localPlayer.CharacterAdded
					local v88 = characterAdded
					local connect = characterAdded.Connect

					local function fn37()
						local v89 = tbl27
						tbl27.y = nil
						v89.last = nil
					end

					connect(v88, fn37)
				end)

				fn13("Drag Tech", function()
					local dragTech = tbl15.DragTech
					local flag5 = false
					local connection = nil
					local v85 = nil
					local connection2 = nil
					local connection3 = nil

					local function fn29()
						if connection2 then
							connection2:Disconnect()
							connection2 = nil
							return
						end
					end

					local function fn30()
						if connection3 then
							connection3:Disconnect()
							connection3 = nil
							return
						end
					end

					local function fn31()
						flag5 = false
						v85 = nil

						if connection then
							connection:Disconnect()
							connection = nil
						end

						fn29()
						fn30()

						if localPlayer.Character then
							local humanoid = localPlayer.Character:FindFirstChild("Humanoid")
							if humanoid then
								humanoid.AutoRotate = true
								return
							end
						end
					end

					local function fn32(arg)
						local v86 = arg

						if dragTech.CharacterLock then
							local character = localPlayer.Character

							if character then
								local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
								local humanoid = character:FindFirstChild("Humanoid")

								if humanoidRootPart then
									if humanoid then
										if v85 then
											if not (humanoid.Health <= 0) then
												local humanoidRootPart2 = v85:FindFirstChild("HumanoidRootPart")

												if humanoidRootPart2 then
													humanoid.AutoRotate = false

													fn18(humanoidRootPart, humanoidRootPart2.Position, v38.clamp(dragTech.RotationStrength * v86, 0, 1))

													if dragTech.DashFollowsTurn ~= false then
														bendDashToFacing(humanoidRootPart)
													end

													if dragTech.CloseTiltEnabled then
														local n56 = humanoidRootPart2.Position - humanoidRootPart.Position
														local closeTiltDistance = dragTech.CloseTiltDistance

														if v43.new(n56.X, 0, n56.Z).Magnitude <= closeTiltDistance then
															local v89 = v43.new(humanoidRootPart.CFrame.LookVector.X, 0, humanoidRootPart.CFrame.LookVector.Z)

															if v89.Magnitude > 0.001 then
																local angles = v45.Angles
																local rad = v38.rad
																local tiltAngleZ = dragTech.TiltAngleZ
																humanoidRootPart.CFrame = humanoidRootPart.CFrame:Lerp(v45.lookAt(humanoidRootPart.Position, humanoidRootPart.Position + v89) * angles(v38.rad(dragTech.TiltAngleX), 0, rad(tiltAngleZ)), 0.3)
																return
															end
														end
													end

													return
												end

												fn31()
												return
											end
										end

										fn31()
										return
									end

									fn31()
									return
								end
							end

							fn31()
							return
						end
					end

					local function fn33()
						fn29()

						if dragTech.CameraLock then
							connection2 = RunService.RenderStepped:Connect(fn14("Drag Tech RenderStepped @2939", function()
								if v85 then
									local humanoidRootPart = v85:FindFirstChild("HumanoidRootPart")
									if humanoidRootPart then
										fn17(Workspace.CurrentCamera, humanoidRootPart.Position, dragTech.CameraFollowStrength or 0.15)
										return
									end
									return
								end

								fn29()
							end))

							return
						end
					end

					local function fn34()
						fn30()
						if dragTech.XMoveEnabled then
							connection3 = RunService.RenderStepped:Connect(fn14("Drag Tech RenderStepped @2950", function(...) end))
							return
						end
					end

					local function fn35()
						if dragTech.Enabled then
							if not flag5 then
								if isRagdolled(localPlayer.Character) then
									v63:Notify({
										Title = "Drag Tech",
										Content = "Cannot use while ragdolled.",
										Type = "warning",
										Duration = 1,
									})

									return
								end

								local v86 = getClosestTarget()

								if v86 then
									local character = localPlayer.Character

									if character then
										local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

										if humanoidRootPart then
											local cFrame = humanoidRootPart.CFrame
											local n56 = cFrame.Position - cFrame.LookVector * dragTech.Distance
											local v87 = v45.new(n56, n56 + cFrame.LookVector)
											local tween = TweenService:Create(humanoidRootPart, TweenInfo.new(dragTech.TweenDuration, v49.EasingStyle.Quad), { CFrame = v87 })
											tween:Play()
											tween.Completed:Wait()
											fireDashRemote()
											flag5 = true
											v85 = v86

											fn33()

											fn34()
											local humanoid = character:FindFirstChild("Humanoid")
											local autoRotate

											if humanoid then
												autoRotate = humanoid.AutoRotate
												humanoid.AutoRotate = false
											else
												autoRotate = humanoid
											end

											v60()

											if connection then
												connection:Disconnect()
											end

											connection = RunService.RenderStepped:Connect(fn14("Drag Tech RenderStepped @2995", function(...) end))
											local function fn36()
												if flag5 then
													fn31()
												end

												if humanoid then
													humanoid.AutoRotate = autoRotate
													return
												end
											end

											v42.delay(dragTech.LockTime + 0.1, fn36)
											return
										end
									end

									return
								end

								v63:Notify({ Title = "Drag Tech", Content = "No target found", Type = "warning", Duration = 1 })
							end
							return
						end
					end

					local v86, v87 = fn22(v74)
					v86:AddSection("General")

					tbl23.Toggle(v86, {
						Group = "DragTech",
						Field = "Enabled",
						Title = "Enable Drag Tech",
						Tip = tbl22.Enable,
						OnChange = function(arg)
							if arg then
								return
							end
							fn31()
						end,
					})

					tbl23.Key(v86, { Group = "DragTech", Field = "Key" })
					tbl23.MobileButton(v86, "DragTech", "Drag Tech", "rbxassetid://124448418211665", fn35, { short = "DRAG" })

					tbl23.Toggle(v86, {
						Group = "DragTech",
						Field = "DashFollowsTurn",
						Title = "Dash Follows Turn",
						Tip = "Bends the game's dash the way the tech turns you. Without it only your body turns and the dash keeps going straight.",
					})

					v86:AddSection("Pull Back")

					tbl23.Slider(v86, {
						Group = "DragTech",
						Field = "Distance",
						Title = "Distance (studs)",
						Min = 1,
						Max = 20,
						Tip = "How far you slide backwards before dashing.",
					})

					tbl23.Slider(v86, {
						Group = "DragTech",
						Field = "TweenDuration",
						Title = "Slide Time",
						Min = 0.05,
						Max = 0.8,
						Inc = 0.05,
						Suffix = "s",
						Tip = "How long the backwards slide takes.",
					})

					tbl23.Slider(v86, {
						Group = "DragTech",
						Field = "LockTime",
						Title = "Lock Duration",
						Min = 0.2,
						Max = 1.5,
						Inc = 0.05,
						Suffix = "s",
						Tip = "How long the lock lasts after the dash.",
					})

					v86:AddSection("Rotation")
					tbl23.Toggle(v86, { Group = "DragTech", Field = "CharacterLock", Title = "Character Lock", Tip = tbl22.CharLock })

					tbl23.Slider(v86, {
						Group = "DragTech",
						Field = "RotationStrength",
						Title = "Rotation Strength",
						Min = 20,
						Max = 300,
						Tip = "How fast your character turns toward the target.",
					})

					v87:AddSection("Camera")
					tbl23.Toggle(v87, { Group = "DragTech", Field = "CameraLock", Title = "Camera Lock", Tip = tbl22.CamLock })

					tbl23.Slider(v87, {
						Group = "DragTech",
						Field = "CameraFollowStrength",
						Title = "Camera Follow Strength",
						Min = 0.01,
						Max = 1,
						Inc = 0.01,
						Tip = tbl22.CamStrength,
					})

					v87:AddSection("X Movement")

					tbl23.Toggle(v87, {
						Group = "DragTech",
						Field = "XMoveEnabled",
						Title = "Pull Toward Target",
						Tip = "Moves you toward the target while locked.",
					})

					tbl23.Dropdown(v87, {
						Group = "DragTech",
						Field = "XMoveMode",
						Title = "Movement Mode",
						Values = { "Tween", "Velocity" },
						Tip = "Tween = moves your position directly (smooth). Velocity = pushes you with physics.",
					})

					tbl23.Slider(v87, {
						Group = "DragTech",
						Field = "XMoveStrength",
						Title = "Movement Strength",
						Min = 10,
						Max = 200,
						Tip = "How hard you are pulled toward the target.",
					})

					v87:AddSection("Tilt")

					tbl23.Toggle(v87, {
						Group = "DragTech",
						Field = "CloseTiltEnabled",
						Title = "Close Tilt",
						Tip = "Tilts your character when you get very close to the target.",
					})

					tbl23.Slider(v87, {
						Group = "DragTech",
						Field = "CloseTiltDistance",
						Title = "Tilt Distance (studs)",
						Min = 0.5,
						Max = 5,
						Inc = 0.1,
						Tip = "How close you have to be before the tilt kicks in.",
					})

					tbl23.Slider(v87, {
						Group = "DragTech",
						Field = "TiltAngleX",
						Title = "Tilt Angle X",
						Min = -45,
						Max = 45,
						Suffix = "°",
						Tip = "Forward/back tilt.",
					})

					tbl23.Slider(v87, {
						Group = "DragTech",
						Field = "TiltAngleZ",
						Title = "Tilt Angle Z",
						Min = -45,
						Max = 45,
						Suffix = "°",
						Tip = "Sideways tilt.",
					})

					tbl23.Magnet(v86, v87, "DragTech", function()
						return flag5
					end, function()
						return v85
					end)

					tbl23.OnBind("DragTech", "Key", function()
						if dragTech.Enabled then
							v42.spawn(fn35)
							return
						end
					end)

					tbl23.OnRagdoll(fn31)
				end)

				fn13("Cam Lock", function()
					local camLock = tbl15.CamLock
					local camLockActive = false
					local v85 = nil
					local connection = nil
					local v86 = nil
					local fn29 = nil

					local function fn30()
						if TargetLock.active() then
							return TargetLock.get()
						end

						if camLock.StickyTarget then
							if camLock.LockOnTarget ~= "Manual" then
								if v86 then
									local player = v86.player
									local parent, humanoid, character, magnitude

									if player then
										player = v86.player.Character

										if player then
											if v86.player then
												if not v86.player.Parent then
													v86 = nil
													return nil
												end
											end

											parent = player.Parent
											parent = parent and player:FindFirstChild("HumanoidRootPart")
											humanoid = player:FindFirstChildOfClass("Humanoid")
											character = localPlayer.Character

											if character then
												character = localPlayer.Character:FindFirstChild("HumanoidRootPart")

												if parent then
													if humanoid then
														if humanoid.Health > 0 then
															if character then
																magnitude = (parent.Position - character.Position).Magnitude
																if not (camLock.LockRange * 2 < magnitude) then
																	return player
																end
															end

															return nil
														end

														return nil
													end

													return nil
												end
											elseif parent then
												if humanoid then
													if not (humanoid.Health > 0) then
														return nil
													end
												end

												return nil
											end

											return nil
										end

										player = v86.model

										if v86.player then
											if not v86.player.Parent then
												v86 = nil
												return nil
											end
										end

										if player then
											parent = player.Parent
											parent = parent and player:FindFirstChild("HumanoidRootPart")
											humanoid = player:FindFirstChildOfClass("Humanoid")
											character = localPlayer.Character

											if character then
												character = localPlayer.Character:FindFirstChild("HumanoidRootPart")

												if parent then
													if humanoid then
														if humanoid.Health > 0 then
															if character then
																magnitude = (parent.Position - character.Position).Magnitude
																if not (camLock.LockRange * 2 < magnitude) then
																	return player
																end
															end

															return nil
														end

														return nil
													end

													return nil
												end
											elseif parent then
												if humanoid then
													if not (humanoid.Health > 0) then
														return nil
													end
												end

												return nil
											end

											return nil
										end

										parent = player
										humanoid = player
										character = localPlayer.Character

										if character then
											character = localPlayer.Character:FindFirstChild("HumanoidRootPart")

											if parent then
												if humanoid.Health > 0 then
													if character then
														magnitude = (parent.Position - character.Position).Magnitude
														if not (camLock.LockRange * 2 < magnitude) then
															return player
														end
													end

													return nil
												end

												return nil
											end
										elseif parent then
											if not (humanoid.Health > 0) then
												return nil
											end
										end

										return nil
									end

									player = v86.model

									if v86.player then
										if v86.player.Parent then
											if player then
												parent = player.Parent
												parent = parent and player:FindFirstChild("HumanoidRootPart")
												humanoid = player:FindFirstChildOfClass("Humanoid")
												character = localPlayer.Character

												if character then
													character = localPlayer.Character:FindFirstChild("HumanoidRootPart")

													if parent then
														if humanoid then
															if humanoid.Health > 0 then
																if character then
																	magnitude = (parent.Position - character.Position).Magnitude
																	if not (camLock.LockRange * 2 < magnitude) then
																		return player
																	end
																end

																return nil
															end

															return nil
														end

														return nil
													end
												elseif parent then
													if humanoid then
														if not (humanoid.Health > 0) then
															return nil
														end
													end

													return nil
												end

												return nil
											end

											parent = player
											humanoid = player
											character = localPlayer.Character

											if character then
												character = localPlayer.Character:FindFirstChild("HumanoidRootPart")

												if parent then
													if humanoid.Health > 0 then
														if character then
															magnitude = (parent.Position - character.Position).Magnitude
															if not (camLock.LockRange * 2 < magnitude) then
																return player
															end
														end

														return nil
													end

													return nil
												end
											elseif parent then
												if not (humanoid.Health > 0) then
													return nil
												end
											end

											return nil
										end

										v86 = nil
										return nil
									end

									if player then
										parent = player.Parent
										parent = parent and player:FindFirstChild("HumanoidRootPart")
										humanoid = player:FindFirstChildOfClass("Humanoid")
										character = localPlayer.Character

										if character then
											character = localPlayer.Character:FindFirstChild("HumanoidRootPart")

											if parent then
												if humanoid then
													if humanoid.Health > 0 then
														if character then
															magnitude = (parent.Position - character.Position).Magnitude
															if not (camLock.LockRange * 2 < magnitude) then
																return player
															end
														end

														return nil
													end

													return nil
												end

												return nil
											end
										elseif parent then
											if humanoid then
												if not (humanoid.Health > 0) then
													return nil
												end
											end

											return nil
										end

										return nil
									end

									parent = player
									humanoid = player
									character = localPlayer.Character

									if character then
										character = localPlayer.Character:FindFirstChild("HumanoidRootPart")

										if parent then
											if humanoid.Health > 0 then
												if character then
													if not (camLock.LockRange * 2 < (parent.Position - character.Position).Magnitude) then
														return player
													end
												end

												return nil
											end

											return nil
										end
									elseif parent then
										if not (humanoid.Health > 0) then
											return nil
										end
									end

									return nil
								end

								local v87 = fn29()

								if v87 then
									local playerFromCharacter = Players:GetPlayerFromCharacter(v87)
									local tbl27

									if playerFromCharacter then
										tbl27 = { player = playerFromCharacter }
									else
										tbl27 = { model = v87 }
									end

									v86 = tbl27
									return v87
								end

								return v87
							end
						end

						return fn29()
					end

					fn29 = function()
						local character = localPlayer.Character
						if not character then
							return nil
						end
						local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
						if not humanoidRootPart then
							return nil
						end

						if camLock.LockOnTarget == "Manual" then
							if camLock.ManualTargetName ~= "None" then
								local v87 = Players:FindFirstChild(camLock.ManualTargetName)

								if v87 then
									if v87:IsA("Player") then
										local character2 = v87.Character

										if character2 then
											if character2:FindFirstChild("HumanoidRootPart") then
												return character2
											end
										end
									end
								end

								return nil
							end
						end

						local currentCamera = Workspace.CurrentCamera
						local v87 = nil
						local huge = v38.huge

						local function fn31(arg2)
							if arg2 ~= character then
								local humanoidRootPart2 = arg2:FindFirstChild("HumanoidRootPart")
								local humanoid = arg2:FindFirstChild("Humanoid")

								if humanoidRootPart2 then
									if humanoid then
										if humanoid.Health > 0 then
											local magnitude = (humanoidRootPart.Position - humanoidRootPart2.Position).Magnitude
											if not (camLock.LockRange < magnitude) then
												if camLock.LockOnTarget == "Cursor" then
													local v88, v89 = currentCamera:WorldToScreenPoint(humanoidRootPart2.Position)
													if not v89 then
														return
													end
													local v90 = v44.new(currentCamera.ViewportSize.X / 2, currentCamera.ViewportSize.Y / 2)
													magnitude = (v44.new(v88.X, v88.Y) - v90).Magnitude
												end

												if magnitude < huge then
													huge = magnitude
													v87 = arg2
													return
												end

												return
											end
										end

										return
									end

									return
								end

								return
							end
						end

						local players = Players:GetPlayers()

						t_1 = 1

						for i = 1, #players do
							local v88 = players[i]

							if v88 ~= localPlayer then
								if v88.Character then
									fn31(v88.Character)
								end
							end
						end

						t_1 = t_0
						local live = Workspace:FindFirstChild("Live")

						if live then
							local children = live:GetChildren()

							t_1 = 1

							for i = 1, #children do
								local v88 = children[i]

								if v88:IsA("Model") then
									if v88.Name:lower():find("dummy") or v88.Name == "Weakest Dummy" then
										fn31(v88)
									end
								end
							end

							t_1 = t_0
							return v87
						end

						return v87
					end

					local function fn31(arg)
						local v87 = arg

						if camLockActive then
							if camLock.Enabled then
								local character = localPlayer.Character

								if character then
									if not isRagdolled(character) then
										local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
										local humanoid = character:FindFirstChildOfClass("Humanoid")

										if humanoidRootPart then
											if humanoid then
												if not (humanoid.Health <= 0) then
													local v88 = fn30()

													if v88 then
														v85 = v88
														local humanoidRootPart2 = v88:FindFirstChild("HumanoidRootPart")

														if humanoidRootPart2 then
															if camLock.CharacterLock then
																humanoid.AutoRotate = false
																fn18(humanoidRootPart, humanoidRootPart2.Position, v38.clamp(camLock.LockStrength * v87, 0, 1))
															end

															if camLock.CameraLock then
																fn17(Workspace.CurrentCamera, humanoidRootPart2.Position, camLock.Smoothness)
																return
															end
															return
														end

														return
													end

													if humanoid.AutoRotate == false then
														humanoid.AutoRotate = true
														return
													end
												end
											end

											return
										end

										return
									end

									local humanoid = character:FindFirstChildOfClass("Humanoid")
									if humanoid then
										humanoid.AutoRotate = true
										return
									end
								end

								return
							end

							return
						end
					end

					local function fn32()
						if camLock.Enabled then
							if not camLockActive then
								camLockActive = true
								v86 = nil

								if connection then
									connection:Disconnect()
								end

								connection = RunService.Heartbeat:Connect(fn14("Cam Lock Heartbeat @3165", function(arg)
									if ragdollPaused() then
										return
									end

									v57(function()
										fn31(arg)
									end)
								end))
							end

							return
						end

						v63:Notify({ Title = "Cam Lock", Content = "Enable the master toggle first.", Type = "warning", Duration = 2 })
					end

					local function fn33()
						camLockActive = false
						v85 = nil
						v86 = nil

						if connection then
							connection:Disconnect()
							connection = nil
						end

						if localPlayer.Character then
							local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid")
							if humanoid then
								humanoid.AutoRotate = true
								return
							end
						end
					end

					local function fn34()
						if camLockActive then
							fn33()
							return
						end
						fn32()
					end

					local v87, v88 = fn22(v83)
					v87:AddSection("General")
					local v89 = v87:AddParagraph({ Title = "Status", Description = "Active: No\nTarget: None" })

					tbl23.Toggle(v87, {
						Group = "CamLock",
						Field = "Enabled",
						Title = "Enable Cam Lock",
						Tip = tbl22.Enable .. " The key does nothing until this is on.",
						OnChange = function(arg)
							if not arg then
								if camLockActive then
									fn33()
									return
								end
							end
						end,
					})

					tbl23.Key(v87, { Group = "CamLock", Field = "Keybind" })

					local function fn35()
						if camLockActive then
							fn33()
							return
						end
					end

					tbl23.Dropdown(v87, {
						Group = "CamLock",
						Field = "HoldOrToggle",
						Title = "Activation Mode",
						Values = { "Toggle", "Hold" },
						Tip = "Toggle = press once to lock, again to unlock. Hold = locked only while the key is held.",
						OnChange = fn35,
					})

					local function fn36()
						if camLock.Enabled then
							if camLock.HoldOrToggle ~= "Hold" then
								fn34()
								return
							end
							fn32()
							return
						end
					end

					local function fn37()
						return camLockActive
					end

					tbl23.MobileButton(v87, "CamLock", "Cam Lock", "rbxassetid://124448418211665", fn36, {
						short = "LOCK",
						tip = "On-screen Cam Lock button. Follows Activation Mode: tap to toggle, or hold it in Hold mode. Lights up while locked.",
						onRelease = function()
							if camLock.HoldOrToggle ~= "Hold" then
								return
							end
							fn33()
						end,
						allowRagdoll = true,
						getState = fn37,
						holdable = function()
							return camLock.HoldOrToggle == "Hold"
						end,
					})

					v87:AddSection("Target")

					tbl23.Dropdown(v87, {
						Group = "CamLock",
						Field = "LockOnTarget",
						Title = "Lock On Target",
						Values = { "Closest", "Cursor", "Manual" },
						Tip = "Closest = nearest in range. Cursor = closest to the centre of your screen. Manual = the player picked below.",
					})

					local function fn38()
						local tbl27 = {}

						for _, player in v52(Players:GetPlayers()) do
							if player ~= localPlayer then
								v39.insert(tbl27, player.Name)
							end
						end

						v39.sort(tbl27)
						v39.insert(tbl27, 1, "None")
						return tbl27
					end

					local v90 = tbl23.Dropdown(v87, {
						Group = "CamLock",
						Field = "ManualTargetName",
						Title = "Manual Target",
						Values = fn38(),
						Dynamic = true,
						Tip = "Used when Lock On Target is Manual. With None picked it falls back to the closest player.",
					})

					local function fn39()
						if v90 then
							v57(function()
								v90:SetValues(fn38())
							end)

							return
						end
					end

					Players.PlayerAdded:Connect(fn39)
					local playerRemoving = Players.PlayerRemoving
					local v91 = playerRemoving
					local connect = playerRemoving.Connect

					local function fn40()
						v42.defer(fn39)
					end

					connect(v91, fn40)

					tbl23.Slider(v87, {
						Group = "CamLock",
						Field = "LockRange",
						Title = "Lock Range (studs)",
						Min = 10,
						Max = 100,
						Tip = "Targets further away than this are ignored.",
					})

					tbl23.Toggle(v87, {
						Group = "CamLock",
						Field = "StickyTarget",
						Title = "Stay On First Target",
						Tip = "When Cam Lock turns on, it locks onto one person and stays on them (even after they respawn) until you turn it off, instead of switching to whoever is closest. Target Lock (Targeting tab) overrides this.",
					})

					v88:AddSection("Lock")
					tbl23.Toggle(v88, { Group = "CamLock", Field = "CameraLock", Title = "Camera Lock", Tip = tbl22.CamLock })

					tbl23.Slider(v88, {
						Group = "CamLock",
						Field = "Smoothness",
						Title = "Camera Smoothness",
						Min = 0.05,
						Max = 0.5,
						Inc = 0.01,
						Tip = "Lower = smoother camera, higher = snappier.",
					})

					tbl23.Toggle(v88, { Group = "CamLock", Field = "CharacterLock", Title = "Character Lock", Tip = tbl22.CharLock })

					tbl23.Slider(v88, {
						Group = "CamLock",
						Field = "LockStrength",
						Title = "Character Lock Strength",
						Min = 20,
						Max = 200,
						Tip = "How fast your character turns toward the target.",
					})

					v88:AddSection("Actions")

					v88:AddButton({
						Title = "Force Lock On",
						Tooltip = "Starts the lock without pressing the key. Needs Enable Cam Lock on.",
						Callback = function()
							if camLock.Enabled then
								fn32()
								return
							end
							v63:Notify({ Title = "Cam Lock", Content = "Enable Cam Lock first.", Type = "error", Duration = 2 })
						end,
					})

					v88:AddButton({ Title = "Force Unlock", Tooltip = "Stops the lock right now.", Callback = fn33 })
					local v92 = nil

					v42.spawn(function()
						while true do
							v42.wait(0.25)
							local v93 = tbl19
							local v94 = v85
							tbl19.CamLockActive = camLockActive
							v93.CamLockTarget = v94

							if v63:IsOpen() then
								local str4 = camLockActive

								if camLockActive then
									str4 = "Yes"
								else
									str4 = str4 or "No"
								end

								local name = v85
								local str5

								if v85 then
									name = v85.Name
								end
								if name then
									str5 = "Active: " .. str4 .. "\nTarget: " .. name

									if str5 ~= v92 then
										v92 = str5
										v57(v89.Set, v89, str5)
										continue
									end

									continue
								end

								name = "None"

								str5 = "Active: " .. str4 .. "\nTarget: " .. name

								if str5 ~= v92 then
									v92 = str5
									v57(v89.Set, v89, str5)
								end
							end
						end
					end)

					tbl23.OnBind("CamLock", "Keybind", function()
						if camLock.Enabled then
							if camLock.HoldOrToggle ~= "Hold" then
								fn34()
								return
							end
							fn32()
							return
						end
					end, true)

					tbl23.OnBindRelease("CamLock", "Keybind", function()
						if camLock.HoldOrToggle ~= "Hold" then
							return
						end
						fn33()
					end)

					localPlayer.CharacterAdded:Connect(function()
						if camLockActive then
							fn33()
							return
						end
					end)
				end)

				fn13("Targeting", function()
					local targeting = tbl15.Targeting
					local v85, v86 = fn22(v82)
					local Highlight = nil

					local function fn29()
						local v87, v88 = v57(function()
							local hui = gethui()
							if hui then
								return hui
							end
							return (v37:GetService("CoreGui"))
						end)

						if v87 then
							if v88 then
								return v88
							end
						end

						return (localPlayer:WaitForChild("PlayerGui"))
					end

					local function fn30()
						local character

						if TargetLock.active() then
							local n52, fn31, v87, v88, v89

							if TargetLock.player then
								character = TargetLock.player.Character

								if character then
									if targeting.Highlight then
										if not Highlight then
											Highlight = v48.new("Highlight")
											Highlight.Name = "ByteSense_TargetLock"
											Highlight.DepthMode = v49.HighlightDepthMode.AlwaysOnTop
											Highlight.FillTransparency = 0.75
											Highlight.OutlineTransparency = 0

											fn31 = function()
												Highlight.Parent = fn29()
											end

											v57(fn31)
										end

										v87 = toWidget2(targeting.HighlightColor, Color3.new(1, 0.2509804, 0.2509804))

										if Highlight.Adornee ~= character then
											Highlight.Adornee = character
										end

										v88 = Highlight
										v89 = Highlight
										Highlight.FillColor = v87
										v88.OutlineColor = v87
										v89.Enabled = true
										return
									end
								else
									character = TargetLock.model

									if character then
										if targeting.Highlight then
											if not Highlight then
												Highlight = v48.new("Highlight")
												Highlight.Name = "ByteSense_TargetLock"
												Highlight.DepthMode = v49.HighlightDepthMode.AlwaysOnTop
												Highlight.FillTransparency = 0.75
												Highlight.OutlineTransparency = 0

												fn31 = function()
													Highlight.Parent = fn29()
												end

												v57(fn31)
											end

											v87 = toWidget2(targeting.HighlightColor, Color3.new(1, 0.2509804, 0.2509804))

											if Highlight.Adornee ~= character then
												Highlight.Adornee = character
											end

											v88 = Highlight
											v89 = Highlight
											Highlight.FillColor = v87
											v88.OutlineColor = v87
											v89.Enabled = true
											return
										end
									else
										character = nil

										if targeting.Highlight then
											if Highlight then
												Highlight.Enabled = false
												return
											end
											return
										end
									end
								end
							else
								character = TargetLock.model

								if character then
									if targeting.Highlight then
										if not Highlight then
											Highlight = v48.new("Highlight")
											Highlight.Name = "ByteSense_TargetLock"
											Highlight.DepthMode = v49.HighlightDepthMode.AlwaysOnTop
											Highlight.FillTransparency = 0.75
											Highlight.OutlineTransparency = 0

											fn31 = function()
												Highlight.Parent = fn29()
											end

											v57(fn31)
										end

										v87 = toWidget2(targeting.HighlightColor, Color3.new(1, 0.2509804, 0.2509804))

										if Highlight.Adornee ~= character then
											Highlight.Adornee = character
										end

										v88 = Highlight
										v89 = Highlight
										Highlight.FillColor = v87
										v88.OutlineColor = v87
										v89.Enabled = true
										return
									end
								else
									character = nil

									if targeting.Highlight then
										if Highlight then
											Highlight.Enabled = false
											return
										end
										return
									end
								end
							end
						else
							character = nil

							if targeting.Highlight then
								if Highlight then
									Highlight.Enabled = false
									return
								end
								return
							end
						end

						if Highlight then
							Highlight.Enabled = false
							return
						end
					end

					local function fn31()
						if TargetLock.player then
							return TargetLock.player.DisplayName
						end

						if TargetLock.model then
							return TargetLock.model.Name
						end
						return "nobody"
					end

					local function fn32(arg)
						local player = TargetLock.player or TargetLock.model
						local v87 = TargetLock
						TargetLock.player = nil
						v87.model = nil
						fn30()

						if player then
							if arg then
								v63:Notify({ Title = "Target Lock", Content = arg, Type = "info", Duration = 2 })
								return
							end
						end
					end

					local function fn33()
						if targeting.Enabled then
							local v87, v88 = TargetLock.pick()

							if not v87 then
								if not v88 then
									local v89 = v63
									local notify = v63.Notify
									local tbl27 = { Title = "Target Lock" }
									local content

									if targeting.PickBy ~= "Player" then
										content = "Nobody in range to lock onto."
									else
										content = "That player isn't in the server."
									end

									tbl27.Content = content
									tbl27.Type = "warning"
									tbl27.Duration = 2
									notify(v89, tbl27)
									return
								end
							end

							local v89 = TargetLock
							TargetLock.player = v87
							v89.model = v88
							fn30()

							v63:Notify({
								Title = "Target Lock",
								Content = "Locked onto " .. fn31() .. ".",
								Type = "success",
								Duration = 2,
							})

							return
						end

						v63:Notify({ Title = "Target Lock", Content = "Turn on Target Lock first.", Type = "warning", Duration = 2 })
					end

					local function fn34()
						if TargetLock.player or TargetLock.model then
							fn32("Unlocked.")
							return
						end
						fn33()
					end

					v42.spawn(function()
						while true do
							v42.wait(0.25)
							local character

							if TargetLock.player then
								if not TargetLock.player.Parent then
									fn32(fn31() .. " left, unlocked.")
								elseif TargetLock.model then
									if not TargetLock.model.Parent then
										fn32("Target is gone, unlocked.")
									elseif TargetLock.player then
										if targeting.UnlockOnDeath then
											if TargetLock.player then
												character = TargetLock.player.Character

												if character then
													character = character:FindFirstChildOfClass("Humanoid")

													if character then
														if character.Health <= 0 then
															fn32(fn31() .. " died, unlocked.")
														end

														v57(fn30)
														continue
													end

													fn32(fn31() .. " died, unlocked.")
													v57(fn30)
													continue
												else
													character = TargetLock.model

													if character then
														character = character:FindFirstChildOfClass("Humanoid")

														if character then
															if not (character.Health <= 0) then
																v57(fn30)
																continue
															end
														end
													end
													fn32(fn31() .. " died, unlocked.")
												end
											else
												character = TargetLock.model

												if character then
													character = character:FindFirstChildOfClass("Humanoid")

													if character then
														if not (character.Health <= 0) then
															v57(fn30)
															continue
														end
													end
												end
												fn32(fn31() .. " died, unlocked.")
											end
										end
									elseif TargetLock.model then
										if targeting.UnlockOnDeath then
											if TargetLock.player then
												character = TargetLock.player.Character

												if not character then
													character = TargetLock.model

													if character then
														character = character:FindFirstChildOfClass("Humanoid")

														if character then
															if not (character.Health <= 0) then
																v57(fn30)
																continue
															end
														end

														fn32(fn31() .. " died, unlocked.")
														v57(fn30)
														continue
													end

													if character then
														if not (character.Health <= 0) then
															v57(fn30)
															continue
														end
													end

													fn32(fn31() .. " died, unlocked.")
													v57(fn30)
													continue
												end

												character = character:FindFirstChildOfClass("Humanoid")
											else
												character = TargetLock.model

												if character then
													character = character:FindFirstChildOfClass("Humanoid")

													if character then
														if not (character.Health <= 0) then
															v57(fn30)
															continue
														end
													end

													fn32(fn31() .. " died, unlocked.")
													v57(fn30)
													continue
												end
											end

											if character then
												if not (character.Health <= 0) then
													v57(fn30)
													continue
												end
											end

											fn32(fn31() .. " died, unlocked.")
										end
									end
								elseif TargetLock.player or TargetLock.model then
									if targeting.UnlockOnDeath then
										if TargetLock.player then
											character = TargetLock.player.Character

											if not character then
												character = TargetLock.model

												if character then
													character = character:FindFirstChildOfClass("Humanoid")

													if character then
														if not (character.Health <= 0) then
															v57(fn30)
															continue
														end
													end

													fn32(fn31() .. " died, unlocked.")
													v57(fn30)
													continue
												end

												if character then
													if not (character.Health <= 0) then
														v57(fn30)
														continue
													end
												end

												fn32(fn31() .. " died, unlocked.")
												v57(fn30)
												continue
											end

											character = character:FindFirstChildOfClass("Humanoid")
										else
											character = TargetLock.model

											if character then
												character = character:FindFirstChildOfClass("Humanoid")

												if character then
													if not (character.Health <= 0) then
														v57(fn30)
														continue
													end
												end

												fn32(fn31() .. " died, unlocked.")
												v57(fn30)
												continue
											end
										end

										if character then
											if not (character.Health <= 0) then
												v57(fn30)
												continue
											end
										end

										fn32(fn31() .. " died, unlocked.")
									end
								end
							elseif TargetLock.model then
								if not TargetLock.model.Parent then
									fn32("Target is gone, unlocked.")
								elseif TargetLock.player then
									if targeting.UnlockOnDeath then
										if TargetLock.player then
											character = TargetLock.player.Character

											if character then
												character = character:FindFirstChildOfClass("Humanoid")

												if character then
													if not (character.Health <= 0) then
														v57(fn30)
														continue
													end
												end
											else
												character = TargetLock.model

												if character then
													character = character:FindFirstChildOfClass("Humanoid")

													if character then
														if not (character.Health <= 0) then
															v57(fn30)
															continue
														end
													end
												end
											end
										else
											character = TargetLock.model

											if character then
												character = character:FindFirstChildOfClass("Humanoid")

												if character then
													if not (character.Health <= 0) then
														v57(fn30)
														continue
													end
												end
											end
										end
										fn32(fn31() .. " died, unlocked.")
									end
								elseif TargetLock.model then
									if targeting.UnlockOnDeath then
										if TargetLock.player then
											character = TargetLock.player.Character

											if not character then
												character = TargetLock.model

												if character then
													character = character:FindFirstChildOfClass("Humanoid")

													if character then
														if not (character.Health <= 0) then
															v57(fn30)
															continue
														end
													end

													fn32(fn31() .. " died, unlocked.")
													v57(fn30)
													continue
												end

												if character then
													if not (character.Health <= 0) then
														v57(fn30)
														continue
													end
												end

												fn32(fn31() .. " died, unlocked.")
												v57(fn30)
												continue
											end

											character = character:FindFirstChildOfClass("Humanoid")
										else
											character = TargetLock.model

											if character then
												character = character:FindFirstChildOfClass("Humanoid")

												if character then
													if not (character.Health <= 0) then
														v57(fn30)
														continue
													end
												end

												fn32(fn31() .. " died, unlocked.")
												v57(fn30)
												continue
											end
										end

										if character then
											if not (character.Health <= 0) then
												v57(fn30)
												continue
											end
										end

										fn32(fn31() .. " died, unlocked.")
									end
								end
							elseif TargetLock.player then
								if targeting.UnlockOnDeath then
									if TargetLock.player then
										character = TargetLock.player.Character

										if character then
											character = character:FindFirstChildOfClass("Humanoid")

											if character then
												if not (character.Health <= 0) then
													v57(fn30)
													continue
												end
											end
										else
											character = TargetLock.model

											if character then
												character = character:FindFirstChildOfClass("Humanoid")

												if character then
													if not (character.Health <= 0) then
														v57(fn30)
														continue
													end
												end
											end
										end
									else
										character = TargetLock.model

										if character then
											character = character:FindFirstChildOfClass("Humanoid")

											if character then
												if not (character.Health <= 0) then
													v57(fn30)
													continue
												end
											end
										end
									end
									fn32(fn31() .. " died, unlocked.")
								end
							elseif TargetLock.model then
								if targeting.UnlockOnDeath then
									if TargetLock.player then
										character = TargetLock.player.Character

										if not character then
											character = TargetLock.model

											if character then
												character = character:FindFirstChildOfClass("Humanoid")

												if character then
													if not (character.Health <= 0) then
														v57(fn30)
														continue
													end
												end

												fn32(fn31() .. " died, unlocked.")
												v57(fn30)
												continue
											end

											if character then
												if not (character.Health <= 0) then
													v57(fn30)
													continue
												end
											end

											fn32(fn31() .. " died, unlocked.")
											v57(fn30)
											continue
										end

										character = character:FindFirstChildOfClass("Humanoid")
									else
										character = TargetLock.model

										if character then
											character = character:FindFirstChildOfClass("Humanoid")

											if character then
												if not (character.Health <= 0) then
													v57(fn30)
													continue
												end
											end

											fn32(fn31() .. " died, unlocked.")
											v57(fn30)
											continue
										end
									end

									if character then
										if not (character.Health <= 0) then
											v57(fn30)
											continue
										end
									end

									fn32(fn31() .. " died, unlocked.")
								end
							end

							v57(fn30)
						end
					end)

					v85:AddSection("Target Lock")

					local function fn35(arg)
						if arg then
							return
						end
						fn32()
					end

					tbl23.Toggle(v85, {
						Group = "Targeting",
						Field = "Enabled",
						Title = "Target Lock",
						Tip = "Press the key to lock onto one person: every feature (techs, magnet, teleport, Black Flash, Cam Lock) then only targets them, never whoever is closest. Press again to unlock.",
						OnChange = fn35,
					})

					tbl23.Key(v85, { Group = "Targeting", Field = "Keybind", Title = "Lock / Unlock Key" })

					tbl23.MobileButton(v85, "Targeting", "Target Lock", "rbxassetid://137367361548433", fn34, {
						short = "TGT",
						allowRagdoll = true,
						tip = "On-screen Target Lock button: tap to lock onto someone, tap again to unlock. Lights up while locked.",
						getState = function()
							local flag5 = TargetLock.player ~= nil
							if flag5 then
								return flag5
							end
							return TargetLock.model ~= nil
						end,
					})

					tbl23.Dropdown(v85, {
						Group = "Targeting",
						Field = "PickBy",
						Title = "Lock Onto",
						Values = { "Closest", "Screen Centre", "Player" },
						Tip = "Who you lock onto when you press the key: the closest person, the one nearest the middle of your screen, or the player picked below.",
					})

					local function fn36()
						local tbl27 = {}

						for _, player in v52(Players:GetPlayers()) do
							if player ~= localPlayer then
								tbl27[#tbl27 + 1] = player.Name
							end
						end

						v39.sort(tbl27)
						v39.insert(tbl27, 1, "None")
						return tbl27
					end

					local v87 = tbl23.Dropdown(v85, {
						Group = "Targeting",
						Field = "PlayerName",
						Title = "Player",
						Values = fn36(),
						Dynamic = true,
						Tip = "Used when Lock Onto is Player.",
					})

					local function fn37()
						if v87 then
							v57(function()
								v87:SetValues(fn36())
							end)

							return
						end
					end

					Players.PlayerAdded:Connect(fn37)

					Players.PlayerRemoving:Connect(function()
						v42.defer(fn37)
					end)

					v86:AddSection("Lock Settings")

					tbl23.Slider(v86, {
						Group = "Targeting",
						Field = "PickRange",
						Title = "Lock Range (studs)",
						Min = 10,
						Max = 200,
						Tip = "Closest / Screen Centre only lock onto someone within this distance.",
					})

					tbl23.Slider(v86, {
						Group = "Targeting",
						Field = "MaxRange",
						Title = "Max Target Distance (studs)",
						Min = 20,
						Max = 500,
						Tip = "While locked, features ignore your target when they're further than this. Nobody else gets targeted in the meantime.",
					})

					tbl23.Toggle(v86, {
						Group = "Targeting",
						Field = "UnlockOnDeath",
						Title = "Unlock When They Die",
						Tip = "Off = the lock stays on the same player after they respawn. On = unlocks when they die.",
					})

					local function fn38()
						v57(fn30)
					end

					tbl23.Toggle(v86, {
						Group = "Targeting",
						Field = "Highlight",
						Title = "Highlight Target",
						Tip = "Outlines the locked person (only you see it).",
						OnChange = fn38,
					})

					local function fn39()
						v57(fn30)
					end

					tbl23.Color(v86, { Group = "Targeting", Field = "HighlightColor", Title = "Highlight Colour", OnChange = fn39 })
					local v88 = v86:AddParagraph({ Title = "Status", Description = "Not locked." })

					v42.spawn(function()
						local v89

						while true do
							v42.wait(0.3)

							if v63:IsOpen() then
								local v90, v91, str4, str5

								if TargetLock.player or TargetLock.model then
									v90 = TargetLock.get()
									v91 = fn31()

									if v90 then
										str4 = ""
									else
										str4 = "\n(dead, gone or out of range right now)"
									end

									str5 = "Locked onto " .. v91 .. str4
								else
									str5 = "Not locked."
								end
								if str5 == v89 then
									continue
								end

								v57(v88.Set, v88, str5)
								v89 = str5
							end
						end
					end)

					local function fn40()
						if targeting.Enabled then
							fn34()
							return
						end
					end

					tbl23.OnBind("Targeting", "Keybind", fn40, true)
					v86:AddSection("Anti Snap")

					tbl23.Toggle(v86, {
						Group = "AntiSnap",
						Field = "Enabled",
						Title = "Anti Snap",
						Tip = "Techs that turn you to face the closest player (Supa Dash, Solitude end-face, Loop Dash face, Dash Aim) rotate you smoothly instead of an instant 180. Lix and Drag are not affected.",
					})

					tbl23.Slider(v86, {
						Group = "AntiSnap",
						Field = "TurnSpeed",
						Title = "Turn Speed",
						Min = 90,
						Max = 2000,
						Inc = 10,
						Suffix = "°/s",
						Tip = "How fast you rotate toward them. 720 = a 180 turn in 0.25s. Lower = smoother and more natural, higher = closer to a snap.",
					})

					tbl23.Toggle(v86, {
						Group = "AntiSnap",
						Field = "KeepTurning",
						Title = "Finish The Turn",
						Tip = "For one-time snaps (like the start of Supa Dash), keeps turning you after the tech until you're facing them.",
					})

					tbl23.Slider(v86, {
						Group = "AntiSnap",
						Field = "FinishTime",
						Title = "Finish Time Limit",
						Min = 0.1,
						Max = 2,
						Inc = 0.05,
						Suffix = "s",
						Tip = "Stops finishing the turn after this long, so it never fights your own movement.",
					})
				end)

				fn13("Black Flash", function(...) end)
				fn13("Lix Tech", function()
					local lixTech = tbl15.LixTech
					local flag5 = false
					local connection = nil
					local v85 = nil

					local function fn29()
						local character = localPlayer.Character
						if not character then
							return nil
						end
						local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
						if not humanoidRootPart then
							return nil
						end
						local v86 = nil
						local huge = v38.huge

						local function fn30(arg2)
							if arg2 ~= character then
								local humanoidRootPart2 = arg2:FindFirstChild("HumanoidRootPart")
								local humanoid = arg2:FindFirstChild("Humanoid")

								if humanoidRootPart2 then
									if humanoid then
										if humanoid.Health > 0 then
											local v87 = humanoidRootPart

											local magnitude = (v87.Position - humanoidRootPart2.Position).Magnitude
											if not (tbl15.Config.LOCK_RANGE < magnitude or huge <= magnitude) then
												huge = magnitude
												v86 = arg2
												return 421069882
											end
										end

										return 421069882
									end

									return 421069882
								end

								return 421069882
							end

							return 421069882
						end

						local players = Players:GetPlayers()
						local n52 = #players

						t_1 = 1
						N_1 = n52 + 0
						e_1 = 1 - t_1

						for i = 1, n52 do
							local v87 = players[i]

							if v87 ~= localPlayer then
								if v87.Character then
									local n53 = fn30(v87.Character) + 326201355
								end
							end
						end

						e_1 = e_0
						N_1 = N_0
						t_1 = t_0
						m_1 = m_0

						if not v86 then
							local v87 = Workspace
							local v88, v89, v90 = v52({ Workspace:FindFirstChild("Live"), v87 })
							m_1 = 2
							e_1 = geniter({}, v88, v89, v90)

							for _, v91 in v88, v89, v90 do
								if v91 then
									local children = v91:GetChildren()
									t_2 = 1

									for i = 1, #children do
										local v92 = children[i]

										if v92:IsA("Model") then
											if v92.Name:lower():find("dummy") or v92.Name == "Weakest Dummy" then
												fn30(v92)
											end
										end
									end

									t_2 = t_1
								end
							end

							return v86
						end

						return v86
					end

					local function fn30()
						if flag5 then
							flag5 = false
							v85 = nil

							if connection then
								connection:Disconnect()
								connection = nil
							end

							if localPlayer.Character then
								local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid")
								if humanoid then
									humanoid.AutoRotate = true
									return
								end
							end

							return
						end
					end

					local function fn31(arg, arg2)
						local v86 = arg
						local n54 = arg2.Position - v86.Position
						local v87 = v43.new(n54.X, 0, n54.Z)

						if v87.Magnitude < 0.1 then
							v87 = v43.new(v86.CFrame.LookVector.X, 0, v86.CFrame.LookVector.Z)
						end

						local unit = v87.Unit
						local v88 = v43.new(-unit.Z, 0, unit.X)
						local outDirection = lixTech.OutDirection

						if outDirection ~= "Random Side" then
							if outDirection == "Left" then
								return -v88
							end

							if outDirection == "Back" or outDirection == "Away" then
								return -unit
							end
						else
							local v89 = v38.random()

							outDirection = v89 < 0.5 and "Left"

							if outDirection then
								if outDirection == "Left" then
									return -v88
								end

								if outDirection == "Back" or outDirection == "Away" then
									return -unit
								end
							else
								outDirection = "Right"
							end
						end

						if outDirection ~= "Forward" then
							return v88
						end
						return unit
					end

					local function fn32(arg)
						local position = arg.Position

						if lixTech.Predict then
							local assemblyLinearVelocity = arg.AssemblyLinearVelocity
							position += v43.new(assemblyLinearVelocity.X, 0, assemblyLinearVelocity.Z) * (lixTech.PredictTime or 0.08)
						end

						local lookVector = arg.CFrame.LookVector
						local v86 = v43.new(lookVector.X, 0, lookVector.Z)

						if v86.Magnitude > 0.01 then
							position += v86.Unit * (lixTech.UnderOffset or 0)
						end

						return position - v43.new(0, lixTech.UnderDepth or 3, 0)
					end

					local function fn33(arg, arg2, arg3)
						if lixTech.FaceTarget then
							arg3.AutoRotate = false
							local position = arg.Position
							local position2 = arg2.Position
							local v86 = v43.new(position2.X - position.X, 0, position2.Z - position.Z)
							if v86.Magnitude > 0.05 then
								arg.CFrame = v45.lookAt(position, position + v86)
								return
							end
							return
						end
					end

					local function fn34(arg)
						local character = localPlayer.Character
						local humanoidRootPart

						if character then
							humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
							character = character:FindFirstChildOfClass("Humanoid")
						else
							humanoidRootPart = character
						end

						local humanoidRootPart2 = arg:FindFirstChild("HumanoidRootPart")

						if humanoidRootPart then
							if character then
								if humanoidRootPart2 then
									fn31(humanoidRootPart, humanoidRootPart2)

									if connection then
										connection:Disconnect()
									end

									connection = RunService.Heartbeat:Connect(fn14("Lix Tech Heartbeat", function(...) end))
									return
								end

								fn30()
								return
							end

							fn30()
							return
						end

						fn30()
					end

					local function fn35()
						if lixTech.Enabled then
							if not flag5 then
								if isRagdolled(localPlayer.Character) then
									v63:Notify({
										Title = "Lix Tech",
										Content = "Cannot use while ragdolled.",
										Type = "warning",
										Duration = 1,
									})

									return
								end

								local v86 = fn29()

								if v86 then
									if lixTech.DashOnActivate then
										fireDashRemote()
									end

									flag5 = true
									v85 = v86
									local delay = lixTech.Delay

									if delay then
										if delay > 0 then
											v42.wait(lixTech.Delay)
										end
									end

									if flag5 then
										fn34(v86)
										return
									end
									return
								end

								v63:Notify({ Title = "Lix Tech", Content = "No target found.", Type = "warning", Duration = 1 })
							end
							return
						end

						v63:Notify({ Title = "Lix Tech", Content = "Enable the master toggle first.", Type = "warning", Duration = 2 })
					end

					localPlayer.CharacterAdded:Connect(function()
						if flag5 then
							fn30()
							return
						end
					end)

					local v86, v87 = fn22(v81)
					v86:AddSection("General")

					tbl23.Toggle(v86, {
						Group = "LixTech",
						Field = "Enabled",
						Title = "Enable Lix Tech",
						Tip = tbl22.Enable,
						OnChange = function(arg)
							if arg then
								return
							end
							fn30()
						end,
					})

					tbl23.Key(v86, { Group = "LixTech", Field = "Key" })

					tbl23.Toggle(v86, {
						Group = "LixTech",
						Field = "DashOnActivate",
						Title = "Dash On Activate",
						Tip = "Dashes as soon as you press the key, before the snap.",
					})

					tbl23.MobileButton(v86, "LixTech", "Lix Tech", nil, fn35, { short = "LIX" })
					v86:AddSection("Out (one way)")

					tbl23.Dropdown(v86, {
						Group = "LixTech",
						Field = "OutDirection",
						Title = "Direction",
						Values = { "Right", "Left", "Back", "Forward", "Random Side" },
						Tip = "Which way you go before the snap, relative to the target. Locked in when the tech starts, so it never wobbles.",
					})

					tbl23.Slider(v86, {
						Group = "LixTech",
						Field = "OutTime",
						Title = "Out Time",
						Min = 0,
						Max = 0.6,
						Inc = 0.01,
						Suffix = "s",
						Tip = "How long you travel out. 0 = snap straight away.",
					})

					tbl23.Slider(v86, {
						Group = "LixTech",
						Field = "OutSpeed",
						Title = "Out Speed",
						Min = 10,
						Max = 200,
						Inc = 5,
						Suffix = " st/s",
					})

					tbl23.Slider(v86, {
						Group = "LixTech",
						Field = "Delay",
						Title = "Start Delay",
						Min = 0,
						Max = 2,
						Inc = 0.05,
						Suffix = "s",
						Tip = "Wait after the key press before going out (lets the dash start first).",
					})

					v86:AddSection("Snap Under")

					tbl23.Dropdown(v86, {
						Group = "LixTech",
						Field = "SnapMode",
						Title = "Snap Mode",
						Values = { "Tween", "Instant", "Velocity" },
						Tip = "Tween = smooth and follows them. Instant = teleport. Velocity = physics push, looks more natural but can miss.",
					})

					tbl23.Slider(v86, {
						Group = "LixTech",
						Field = "SnapTime",
						Title = "Snap Time",
						Min = 0.01,
						Max = 0.4,
						Inc = 0.01,
						Suffix = "s",
					})

					tbl23.Slider(v86, {
						Group = "LixTech",
						Field = "UnderDepth",
						Title = "Depth Under Them",
						Min = 0,
						Max = 8,
						Inc = 0.25,
						Suffix = " studs",
						Tip = "How far below their HumanoidRootPart you end up. ~3 = at their feet.",
					})

					tbl23.Slider(v86, {
						Group = "LixTech",
						Field = "UnderOffset",
						Title = "Forward / Back Offset",
						Min = -5,
						Max = 5,
						Inc = 0.25,
						Suffix = " studs",
						Tip = "+ = in front of them, - = behind them.",
					})

					tbl23.Slider(v86, {
						Group = "LixTech",
						Field = "HoldTime",
						Title = "Hold Under",
						Min = 0,
						Max = 1.5,
						Inc = 0.05,
						Suffix = "s",
						Tip = "How long you stay locked under them after the snap.",
					})

					v87:AddSection("Aim")

					tbl23.Toggle(v87, {
						Group = "LixTech",
						Field = "FaceTarget",
						Title = "Face Target",
						Tip = "Keep your character facing them the whole time.",
					})

					tbl23.Toggle(v87, {
						Group = "LixTech",
						Field = "Predict",
						Title = "Predict Movement",
						Tip = "Snaps to where they're going, not where they were.",
					})

					tbl23.Slider(v87, {
						Group = "LixTech",
						Field = "PredictTime",
						Title = "Prediction",
						Min = 0,
						Max = 0.3,
						Inc = 0.01,
						Suffix = "s",
					})

					tbl23.Toggle(v87, { Group = "LixTech", Field = "CameraLock", Title = "Camera Lock", Tip = tbl22.CamLock })

					tbl23.Slider(v87, {
						Group = "LixTech",
						Field = "CameraFollowStrength",
						Title = "Camera Follow Strength",
						Min = 0.01,
						Max = 1,
						Inc = 0.01,
						Tip = tbl22.CamStrength,
					})

					local function fn36()
						return flag5
					end

					local function fn37()
						return v85
					end

					local function fn38()
						return (lixTech.Delay or 0) + (lixTech.OutTime or 0)
					end

					tbl23.Magnet(v86, v87, "LixTech", fn36, fn37, {
						{
							"Dash",
							function()
								return 0
							end,
						},
						{ "Snap", fn38 },
					})

					tbl23.OnBind("LixTech", "Key", function()
						if lixTech.Enabled then
							v42.spawn(fn35)
							return
						end
					end)

					tbl23.OnRagdoll(fn30)
				end)

				do
					local v85 = getClosestTarget
					local tbl27 = { frame = -1, v = nil }
					local n51 = 0

					RunService.Heartbeat:Connect(function()
						n51 += 1
					end)

					RunService.RenderStepped:Connect(function()
						n51 += 1
					end)

					getClosestTarget = function()
						if tbl27.frame == n51 then
							local v86 = tbl27.v
							if v86 == nil or v86.Parent then
								return v86
							end
						end

						local v86 = tbl27
						local v87 = tbl27
						local v88 = n51
						local v89 = v85()
						v86.frame = v88
						v87.v = v89
						return tbl27.v
					end
				end
			end
		end

		do
			do
				fn13("Loop Dash", function()
					local loopDash = tbl15.LoopDash
					local tbl26 = { active = false, conn = nil, target = nil }

					local function fn29()
						if tbl26.active then
							local v74 = tbl26
							tbl26.active = false
							v74.target = nil

							if tbl26.conn then
								tbl26.conn:Disconnect()
								tbl26.conn = nil
							end

							if localPlayer.Character then
								local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid")
								if humanoid then
									humanoid.AutoRotate = true
									return
								end
							end

							return
						end
					end

					local function fn30(arg)
						local v74 = getClosestTarget()

						if v74 then
							local humanoidRootPart = v74:FindFirstChild("HumanoidRootPart")
							local humanoid = v74:FindFirstChildOfClass("Humanoid")

							if humanoidRootPart then
								if humanoid then
									if humanoid.Health > 0 then
										local magnitude = (humanoidRootPart.Position - arg.Position).Magnitude
										local range = loopDash.Range

										if range and magnitude <= range or not range and magnitude <= 40 then
											return v74
										end
									end
								end
							end
						end

						return nil
					end

					local function fn31(arg, arg2)
						local position = arg.Position

						if loopDash.Predict then
							local assemblyLinearVelocity = arg.AssemblyLinearVelocity
							position += v43.new(assemblyLinearVelocity.X, 0, assemblyLinearVelocity.Z) * (loopDash.PredictTime or 0.08)
						end

						return v43.new(position.X, arg2, position.Z)
					end

					local function fn32(arg, arg2)
						if loopDash.FaceTarget then
							local v74 = v43.new(arg2.X - arg.Position.X, 0, arg2.Z - arg.Position.Z)
							if v74.Magnitude > 0.05 then
								AntiSnap.face(arg, v74)
								return
							end
							return
						end
					end

					local function fn33()
						local side = loopDash.Side

						if side then
							if not (side ~= "Random" and side ~= "Left" or side == "Random" and not (v38.random() < 0.5)) then
								return 1
							end
						end

						return -1
					end

					local function fn34(arg, arg2, arg3, arg4)
						local v74 = arg
						local v75 = arg2
						local v76 = arg3
						local v77 = arg4
						local n56 = 336726049
						local v78 = v43.new(v74.X, 0, v74.Z)
						local x = v43.new(v75.X, 0, v75.Z)
						local n57 = x - v78
						local magnitude = n57.Magnitude

						if magnitude < 0.5 then
							local loopSize = loopDash.LoopSize
							local size, n58, n59, v79, n60, fn35

							if loopSize then
								if v77 then
									size = v77.size or 1
								else
									size = 1
									n58 = loopSize * size
									n59 = v78 + v43.new(n58, 0, 0)
									v79 = v38.atan2(v78.Z - n59.Z, v78.X - n59.X)

									fn35 = function(arg5)
										local n61 = v79 + v76 * arg5 * 3.1415926535897931 * 2
										local sin = v38.sin
										return n59 + v43.new(v38.cos(n61), 0, sin(n61)) * n58
									end

									return fn35
								end
							else
								loopSize = 8

								if v77 then
									size = v77.size

									if not size then
										size = 1
										n58 = loopSize * size
										n59 = v78 + v43.new(n58, 0, 0)
										v79 = v38.atan2(v78.Z - n59.Z, v78.X - n59.X)

										fn35 = function(arg5)
											local n61 = v79 + v76 * arg5 * 3.1415926535897931 * 2
											local sin = v38.sin
											return n59 + v43.new(v38.cos(n61), 0, sin(n61)) * n58
										end

										return fn35
									end
								else
									size = 1
									n58 = loopSize * size
									n59 = v78 + v43.new(n58, 0, 0)
									v79 = v38.atan2(v78.Z - n59.Z, v78.X - n59.X)

									fn35 = function(arg5)
										local n61 = v79 + v76 * arg5 * 3.1415926535897931 * 2
										local sin = v38.sin
										return n59 + v43.new(v38.cos(n61), 0, sin(n61)) * n58
									end

									return fn35
								end
							end

							n58 = loopSize * size
							n59 = v78 + v43.new(n58, 0, 0)
							v79 = v38.atan2(v78.Z - n59.Z, v78.X - n59.X)

							fn35 = function(arg5)
								local n61 = v79 + v76 * arg5 * 3.1415926535897931 * 2
								local sin = v38.sin
								return n59 + v43.new(v38.cos(n61), 0, sin(n61)) * n58
							end

							return fn35
						end

						local max = v38.max
						local loopSize = loopDash.LoopSize
						local size

						if not loopSize then
							loopSize = 8
						end
						if v77 then
							size = v77.size or 1
						else
							size = 1
						end

						local v79 = max(loopSize * size, magnitude / 2 + 0.5)
						local v80 = v38.sqrt(v38.max(v79 * v79 - (magnitude / 2) ^ 2, 0))
						local n58 = (v78 + x) / 2 - v43.new(-n57.Z, 0, n57.X).Unit * v76 * v80
						local v81 = v38.atan2(v78.Z - n58.Z, v78.X - n58.X)
						local flag5 = n56 + 347050492 ~= 247255626
						local atan2 = v38.atan2
						local z = x.Z

						if v81 then
							flag5 = z - n58.Z
							x = x.X
							z = n58.X
						end

						local n59 = atan2(flag5, x - z) - v81

						if v76 > 0 then
							if n59 <= 0 then
								repeat
									n59 += 6.2831853071795862
								until not (n59 <= 0)
							end
						elseif n59 >= 0 then
							repeat
								n59 -= 6.2831853071795862
							until not (n59 >= 0)
						end

						local n60, fn35

						if v38.abs(n59) < 3.1415926535897931 then
							local n61 = n59 + v76 * 3.1415926535897931 * 2

							fn35 = function(arg5)
								local n62 = v81 + n61 * arg5
								local n63, v82, new, v83

								if v77 then
									n63 = v77.wobble * v38.sin(arg5 * 3.1415926535897931) * v38.sin(arg5 * 3.1415926535897931 * v77.wobFreq + v77.wobPhase) or 0
								else
									n63 = 0
									v82 = n58
									new = v43.new
									v83 = v38.cos(n62)

									return v82 + new(v83, 0, v38.sin(n62)) * v79 * (1 + n63)
								end

								v82 = n58
								new = v43.new
								v83 = v38.cos(n62)

								return v82 + new(v83, 0, v38.sin(n62)) * v79 * (1 + n63)
							end
						else
							fn35 = function(arg5)
								local n61 = v81 + n59 * arg5
								local n62, sin

								if v77 then
									n62 = v77.wobble * v38.sin(arg5 * 3.1415926535897931) * v38.sin(arg5 * 3.1415926535897931 * v77.wobFreq + v77.wobPhase) or 0
								else
									n62 = 0
									sin = v38.sin
									return n58 + v43.new(v38.cos(n61), 0, sin(n61)) * v79 * (1 + n62)
								end

								sin = v38.sin
								return n58 + v43.new(v38.cos(n61), 0, sin(n61)) * v79 * (1 + n62)
							end
						end

						return fn35
					end

					local function fn35()
						local n57

						if loopDash.Randomize then
							n57 = v38.clamp(loopDash.RandAmount or 0.4, 0, 1) or 0
						else
							n57 = 0
						end

						local function fn36(arg)
							return 1 + (v38.random() * 2 - 1) * arg * n57, 436589560
						end

						local n59

						if loopDash.Randomize then
							n59 = (loopDash.RandEnd or 1.5) * v38.random() or 0
						else
							n59 = 0
						end

						local v74 = v38.random()

						local n61 = v74 * 3.1415926535897931 * 2
						local tbl27

						repeat
							tbl27 = {}
						until n61

						local v75, v76 = fn36(0.35)
						tbl27.size = v75
						tbl27.time = fn36(0.2)
						tbl27.turn = fn36(0.12)
						tbl27.wobble = 0.18 * n57
						tbl27.wobFreq = 2 + v38.random() * 3
						tbl27.wobPhase = v38.random() * 3.1415926535897931 * 2
						tbl27.bias = (v38.random() * 2 - 1) * 0.35 * n57
						tbl27.endOff = v43.new(v38.cos(n61) * n59, 0, v38.sin(n61) * n59)
						return tbl27
					end

					local function fn36()
						if loopDash.Enabled then
							if not tbl26.active then
								local character = localPlayer.Character

								if character then
									local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
									local humanoid = character:FindFirstChildOfClass("Humanoid")

									if humanoidRootPart then
										if humanoid then
											if not (humanoid.Health <= 0) then
												if isRagdolled(character) then
													v63:Notify({
														Title = "Loop Dash",
														Content = "Cannot use while ragdolled.",
														Type = "warning",
														Duration = 1,
													})

													return
												end

												local v74 = fn30(humanoidRootPart)

												if v74 then
													local v75 = tbl26
													tbl26.active = true
													v75.target = v74
													humanoid.AutoRotate = false

													if loopDash.DashOnStart then
														fireDashRemote()
													end

													local startDelay = loopDash.StartDelay

													if startDelay then
														if startDelay > 0 then
															v42.wait(loopDash.StartDelay)
														end
													end

													if tbl26.active then
														local v76 = fn33()

														local v77 = fn35()
														local v78 = v41.clock()
														local startDelay2 = loopDash.StartDelay or 0
														local v79 = v38.max((loopDash.LoopTime or 0.45) * v77.time, 0.05)

														if loopDash.FitInDash then
															local n60 = (loopDash.DashLength or 0.55) - (loopDash.StartDelay or 0)
															local n61

															if loopDash.Mode == "Steer" and loopDash.CatchUp then
																n61 = 0.1
															else
																n61 = 0
															end

															local v81 = v38.clamp(v79, 0.05, v38.max(n60 - n61, 0.05))
														end

														local position = humanoidRootPart.Position

														v38.atan2(-humanoidRootPart.CFrame.LookVector.X, -humanoidRootPart.CFrame.LookVector.Z)

														if loopDash.Mode ~= "Steer" then
															local y = position.Y
															local endOff = v77.endOff
															fn34(position, fn31(v74:FindFirstChild("HumanoidRootPart"), y) + endOff, v76, v77)
														end

														if tbl26.conn then
															tbl26.conn:Disconnect()
														end

														tbl26.conn = RunService.Heartbeat:Connect(fn14("Loop Dash", function(...) end))
														return
													end

													return
												end

												v63:Notify({
													Title = "Loop Dash",
													Content = "No target in range.",
													Type = "warning",
													Duration = 1,
												})

												return
											end
										end

										return
									end
								end
							end

							return
						end
					end

					local v74, v75 = fn22(v72)
					v74:AddSection("General")

					tbl23.Toggle(v74, {
						Group = "LoopDash",
						Field = "Enabled",
						Title = "Enable Loop Dash",
						Tip = tbl22.Enable,
						OnChange = function(arg)
							if arg then
								return
							end
							fn29()
						end,
					})

					tbl23.Key(v74, { Group = "LoopDash", Field = "Key" })

					tbl23.Toggle(v74, {
						Group = "LoopDash",
						Field = "DashOnStart",
						Title = "Dash On Start",
						Tip = "Dashes when you press the key, then loops.",
					})

					tbl23.MobileButton(v74, "LoopDash", "Loop Dash", nil, fn36, { short = "LOOP" })
					v74:AddSection("Loop")

					tbl23.Dropdown(v74, {
						Group = "LoopDash",
						Field = "Mode",
						Title = "Mode",
						Values = { "CFrame", "Steer" },
						Tip = "CFrame = an exact loop that always ends under them. Steer = turns you a full circle while the dash carries you, then runs in under them (looks more natural).",
					})

					tbl23.Dropdown(v74, { Group = "LoopDash", Field = "Side", Title = "Loop Side", Values = { "Right", "Left", "Random" } })

					tbl23.Slider(v74, {
						Group = "LoopDash",
						Field = "LoopSize",
						Title = "Loop Size",
						Min = 3,
						Max = 30,
						Inc = 0.5,
						Suffix = " studs",
						Tip = "CFrame mode: how wide the loop is. It grows by itself if they're further away than this.",
					})

					tbl23.Slider(v74, {
						Group = "LoopDash",
						Field = "LoopTime",
						Title = "Loop Time",
						Min = 0.1,
						Max = 1.5,
						Inc = 0.05,
						Suffix = "s",
						Tip = "How long the loop takes. With Fit In Dash on it's capped so it finishes before the dash ends.",
					})

					tbl23.Toggle(v74, {
						Group = "LoopDash",
						Field = "FitInDash",
						Title = "Fit In Dash",
						Tip = "Squeezes the loop (and catch-up) into one dash so it never runs past it.",
					})

					tbl23.Slider(v74, {
						Group = "LoopDash",
						Field = "DashLength",
						Title = "Dash Length",
						Min = 0.2,
						Max = 1.5,
						Inc = 0.01,
						Suffix = "s",
						Tip = "How long one dash lasts. TSB's is about 0.55s.",
					})

					tbl23.Toggle(v74, {
						Group = "LoopDash",
						Field = "CatchUp",
						Title = "Steer: Catch Up",
						Tip = "Steer mode: after the turn, move in under them. Off = you end wherever the dash takes you.",
					})

					v74:AddSection("Randomize")

					tbl23.Toggle(v74, {
						Group = "LoopDash",
						Field = "Randomize",
						Title = "Randomize",
						Tip = "Every loop comes out a bit different: size, speed, how far it turns, a wobble, and where exactly you end.",
					})

					tbl23.Slider(v74, {
						Group = "LoopDash",
						Field = "RandAmount",
						Title = "Random Amount",
						Min = 0,
						Max = 1,
						Inc = 0.05,
						Tip = "0 = same loop every time. 1 = very loose.",
					})

					tbl23.Slider(v74, {
						Group = "LoopDash",
						Field = "RandEnd",
						Title = "End Spread",
						Min = 0,
						Max = 5,
						Inc = 0.25,
						Suffix = " studs",
						Tip = "How far off their exact spot you can end.",
					})

					v75:AddSection("Under Them")

					tbl23.Slider(v75, {
						Group = "LoopDash",
						Field = "HoldTime",
						Title = "Hold Under",
						Min = 0,
						Max = 1.5,
						Inc = 0.05,
						Suffix = "s",
						Tip = "How long you stay under them, following them, after the loop.",
					})

					tbl23.Slider(v75, {
						Group = "LoopDash",
						Field = "Range",
						Title = "Range",
						Min = 5,
						Max = 100,
						Suffix = " studs",
						Tip = "Only works when the closest target is this close.",
					})

					tbl23.Toggle(v75, {
						Group = "LoopDash",
						Field = "FaceTarget",
						Title = "Face Target",
						Tip = "Face them once you're under them.",
					})

					tbl23.Toggle(v75, { Group = "LoopDash", Field = "CameraLock", Title = "Camera Lock", Tip = tbl22.CamLock })
					v75:AddSection("Extra")

					tbl23.Slider(v75, {
						Group = "LoopDash",
						Field = "StartDelay",
						Title = "Start Delay",
						Min = 0,
						Max = 0.5,
						Inc = 0.01,
						Suffix = "s",
						Tip = "Wait after the dash before the loop starts.",
					})

					tbl23.Toggle(v75, {
						Group = "LoopDash",
						Field = "Predict",
						Title = "Predict Movement",
						Tip = "Ends under where they're heading, not where they were.",
					})

					tbl23.Slider(v75, {
						Group = "LoopDash",
						Field = "PredictTime",
						Title = "Prediction",
						Min = 0,
						Max = 0.3,
						Inc = 0.01,
						Suffix = "s",
					})

					tbl23.Slider(v75, {
						Group = "LoopDash",
						Field = "HomeSpeed",
						Title = "Steer: Catch-Up Speed",
						Min = 20,
						Max = 250,
						Inc = 5,
						Suffix = " st/s",
						Tip = "Steer mode: how fast you move in under them after the turn, along the ground.",
					})

					tbl23.Slider(v75, {
						Group = "LoopDash",
						Field = "CameraStrength",
						Title = "Camera Strength",
						Min = 0.01,
						Max = 1,
						Inc = 0.01,
						Tip = tbl22.CamStrength,
					})

					tbl23.OnBind("LoopDash", "Key", function()
						if loopDash.Enabled then
							v42.spawn(fn36)
							return
						end
					end)

					tbl23.OnRagdoll(fn29)
					localPlayer.CharacterAdded:Connect(fn29)
				end)

				fn13("Twinne Dash", function()
					local twinneDash = tbl15.TwinneDash
					local tbl26 = { active = false, conn = nil, target = nil, bv = nil, bg = nil }

					local tbl27 = {
						Original = {
							pts = {
								{ 0.3, -0.75 },
								{ 0.42, -0.45 },
								{ 0.28, -0.15 },
								{ -0.05, 0.05 },
								{ -0.45, 0.05 },
								{ -0.62, -0.1 },
								{ -0.5, 0.25 },
								{ -0.62, 0.7 },
								{ -0.4, 1.2 },
								{ 0.15, 1.45 },
								{ 0.72, 1.32 },
								{ 0.95, 0.95 },
								{ 0.78, 0.6 },
								{ 0.3, 0.42 },
								{ -0.05, 0.3 },
								{ 0, 0 },
							},
							first = 8,
							last = 14,
							center = { 0.2, 0.9 },
						},
						["&"] = {
							first = 9,
							last = 13,
							center = { 0.03, 0.9 },
							pts = {
								{ 0.42, -0.7 },
								{ 0.4, -0.28 },
								{ 0.05, 0.02 },
								{ -0.3, 0.02 },
								{ -0.46, -0.2 },
								{ -0.28, -0.38 },
								{ -0.02, -0.18 },
								{ 0.25, 0.25 },
								{ 0.62, 0.65 },
								{ 0.55, 1.15 },
								{ 0.05, 1.42 },
								{ -0.48, 1.18 },
								{ -0.55, 0.68 },
								{ -0.22, 0.28 },
								{ 0, 0 },
							},
						},
						["8"] = {
							first = 5,
							last = 11,
							center = { 0, 0.55 },
							pts = {
								{ 0.4, -0.85 },
								{ 0.52, -0.5 },
								{ 0.32, -0.16 },
								{ 0, 0.02 },
								{ -0.34, 0.22 },
								{ -0.52, 0.56 },
								{ -0.4, 0.92 },
								{ 0, 1.08 },
								{ 0.4, 0.92 },
								{ 0.52, 0.56 },
								{ 0.34, 0.22 },
								{ 0.06, 0.04 },
								{ 0, 0 },
							},
						},
					}

					local function fn29()
						if tbl26.bv then
							v57(function()
								tbl26.bv:Destroy()
							end)

							tbl26.bv = nil
						end

						if tbl26.bg then
							v57(function()
								tbl26.bg:Destroy()
							end)

							tbl26.bg = nil
							return
						end
					end

					local function fn30()
						if tbl26.conn then
							tbl26.conn:Disconnect()
							tbl26.conn = nil
						end

						local flag5 = tbl26.bv ~= nil
						fn29()

						if flag5 then
							if localPlayer.Character then
								local humanoidRootPart = localPlayer.Character:FindFirstChild("HumanoidRootPart")

								if humanoidRootPart then
									local assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity

									if assemblyLinearVelocity.Y > 0 then
										humanoidRootPart.AssemblyLinearVelocity = v43.new(assemblyLinearVelocity.X, 0, assemblyLinearVelocity.Z)
									end
								end
							end
						end

						if tbl26.active then
							local v74 = tbl26
							tbl26.active = false
							v74.target = nil

							if localPlayer.Character then
								local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid")
								if humanoid then
									humanoid.AutoRotate = true
									return
								end
							end

							return
						end
					end

					local function fn31(arg)
						local v74 = getClosestTarget()

						if v74 then
							local humanoidRootPart = v74:FindFirstChild("HumanoidRootPart")
							local humanoid = v74:FindFirstChildOfClass("Humanoid")

							if humanoidRootPart then
								if humanoid then
									if humanoid.Health > 0 then
										local magnitude = (humanoidRootPart.Position - arg.Position).Magnitude
										local range = twinneDash.Range

										if range and magnitude <= range or not range and magnitude <= 40 then
											return v74
										end
									end
								end
							end
						end

						return nil
					end

					local function fn32(arg)
						local position = arg.Position
						if twinneDash.Predict then
							local assemblyLinearVelocity = arg.AssemblyLinearVelocity
							return position + v43.new(assemblyLinearVelocity.X, 0, assemblyLinearVelocity.Z) * (twinneDash.PredictTime or 0.08)
						end
						return position
					end

					local function fn33(arg)
						local state = 1
						local fn34, fn35, tbl28, tbl29, v74, n54, v75, n55, __fstep282, __flim282

						while true do
							if state == 1 then
								local v76 = arg
								local n56 = #v76

								fn34 = function(arg3)
									return 141473698, v76[v38.clamp(arg3, 1, n56)]
								end

								fn35 = function(arg2, arg3, arg5, arg6, arg7)
									local function fn36(arg8, arg9, arg10)
										local n58 = arg10[1] - arg9[1]
										local n59 = arg10[2] - arg9[2]
										return 277732735, arg8 + v38.max((n58 * n58 + n59 * n59) ^ 0.25, 0.0001)
									end

									local v81, v82 = fn36(0, arg2, arg3)
									local v83 = v82
									local v84, v85 = fn36(v83, arg3, arg5)
									local v86, v87 = fn36(v85, arg5, arg6)
									local n61 = v83 + (v85 - v83) * arg7

									local function fn37(arg8, arg9, arg10, arg11, arg12)
										local n63 = (n61 - arg10) / (arg12 - arg10)
										return { arg8[1] + (arg9[1] - arg8[1]) * n63, arg8[2] + (arg9[2] - arg8[2]) * n63 }
									end

									local v88 = fn37(arg2, arg3, 0, 316552366, v83)
									local v89 = fn37(arg3, arg5, v83, 316552366, v85)
									local v90 = fn37(arg5, arg6, v85, 316552366, v87)
									return (fn37(fn37(v88, v89, 0, 316552366, v85), fn37(v89, v90, v83, 316552366, v87), v83, 316552366, v85))
								end

								tbl28 = {}
								tbl29 = { 0 }
								t_1 = 1
								N_1 = n56 - 1 + 0
								e_1 = 1 - t_1
								e_1 = e_1 + t_1

								if t_1 <= 0 then
									if e_1 >= N_1 then
										v74 = e_1
										n54 = 0
										state = 5
									else
										e_1 = e_0
										N_1 = N_0
										t_1 = t_0
										m_1 = m_0
										t_1 = 1
										N_1 = #tbl28 + 0
										e_1 = 2 - t_1
										e_1 = e_1 + t_1

										if t_1 <= 0 then
											if e_1 >= N_1 then
												state = 2
											else
												state = 4
											end
										elseif e_1 <= N_1 then
											state = 3
										else
											state = 4
										end
									end
								elseif e_1 <= N_1 then
									v74 = e_1
									n54 = 0
									state = 5
								else
									e_1 = e_0
									N_1 = N_0
									t_1 = t_0
									m_1 = m_0
									t_1 = 1
									N_1 = #tbl28 + 0
									e_1 = 2 - t_1
									e_1 = e_1 + t_1

									if t_1 <= 0 then
										if e_1 >= N_1 then
											state = 2
										else
											state = 4
										end
									elseif e_1 <= N_1 then
										state = 3
									else
										state = 4
									end
								end
							elseif state == 2 or state == 3 then
								v75 = e_1
								state = 6
							else
								local v76, fn36

								if state == 4 then
									v76 = tbl29[#tbl29]

									fn36 = function(arg2)
										local n56 = v38.clamp(arg2, 0, 1) * v76
										local n57 = #tbl29
										local n58 = 1

										while n57 - n58 > 1 do
											local n59 = (n58 + n57) // 2

											if tbl29[n59] < n56 then
												n58 = n59
											else
												n57 = n59
											end
										end

										local n59 = tbl29[n57] - tbl29[n58]
										local n60, v77, v78

										if n59 > 0 then
											n60 = (n56 - tbl29[n58]) / n59 or 0
										else
											n60 = 0
											v77 = tbl28[n58]
											v78 = tbl28[n57]
											return v77[1] + (v78[1] - v77[1]) * n60, v77[2] + (v78[2] - v77[2]) * n60
										end

										v77 = tbl28[n58]
										v78 = tbl28[n57]
										return v77[1] + (v78[1] - v77[1]) * n60, v77[2] + (v78[2] - v77[2]) * n60
									end

									return fn36, v76
								elseif state == 5 then
									t_2 = 1
									N_2 = 14
									e_2 = n54 - t_2
									e_2 = e_2 + t_2

									if t_2 <= 0 then
										if e_2 >= N_2 then
											n55 = e_2
											state = 7
										else
											e_2 = e_1
											N_2 = N_1
											t_2 = t_1
											e_1 = e_1 + t_1

											if t_1 <= 0 then
												if e_1 >= N_1 then
													v74 = e_1
													n54 = 1
													state = 5
												else
													e_1 = e_0
													N_1 = N_0
													t_1 = t_0
													m_1 = m_0
													t_1 = 1
													N_1 = #tbl28 + 0
													e_1 = 2 - t_1
													e_1 = e_1 + t_1

													if t_1 <= 0 then
														if e_1 >= N_1 then
															state = 2
														else
															state = 8
														end
													elseif e_1 <= N_1 then
														state = 3
													else
														state = 8
													end
												end
											elseif e_1 <= N_1 then
												v74 = e_1
												n54 = 1
												state = 5
											else
												e_1 = e_0
												N_1 = N_0
												t_1 = t_0
												m_1 = m_0
												t_1 = 1
												N_1 = #tbl28 + 0
												e_1 = 2 - t_1
												e_1 = e_1 + t_1

												if t_1 <= 0 then
													if e_1 >= N_1 then
														state = 2
													else
														state = 8
													end
												elseif e_1 <= N_1 then
													state = 3
												else
													state = 8
												end
											end
										end
									elseif e_2 <= N_2 then
										n55 = e_2
										state = 7
									else
										e_2 = e_1
										N_2 = N_1
										t_2 = t_1
										e_1 = e_1 + t_1

										if t_1 <= 0 then
											if e_1 >= N_1 then
												v74 = e_1
												n54 = 1
												state = 5
											else
												e_1 = e_0
												N_1 = N_0
												t_1 = t_0
												m_1 = m_0
												t_1 = 1
												N_1 = #tbl28 + 0
												e_1 = 2 - t_1
												e_1 = e_1 + t_1

												if t_1 <= 0 then
													if e_1 >= N_1 then
														state = 2
													else
														state = 8
													end
												elseif e_1 <= N_1 then
													state = 3
												else
													state = 8
												end
											end
										elseif e_1 <= N_1 then
											v74 = e_1
											n54 = 1
											state = 5
										else
											e_1 = e_0
											N_1 = N_0
											t_1 = t_0
											m_1 = m_0
											t_1 = 1
											N_1 = #tbl28 + 0
											e_1 = 2 - t_1
											e_1 = e_1 + t_1

											if t_1 <= 0 then
												if e_1 >= N_1 then
													state = 2
												else
													state = 8
												end
											elseif e_1 <= N_1 then
												state = 3
											else
												state = 8
											end
										end
									end
								elseif state == 6 then
									while true do
										local v77 = tbl28[v75 - 1]
										local v78 = tbl28[v75]
										local n56 = v78[1] - v77[1]
										local n57 = v78[2] - v77[2]
										tbl29[v75] = tbl29[v75 - 1] + v38.sqrt(n56 * n56 + n57 * n57)
										e_1 = e_1 + t_1

										if t_1 <= 0 then
											if e_1 >= N_1 then
												v75 = e_1
											else
												break
											end
										elseif e_1 <= N_1 then
											v75 = e_1
										else
											break
										end
									end

									v76 = tbl29[#tbl29]

									fn36 = function(arg2)
										local n56 = v38.clamp(arg2, 0, 1) * v76
										local n57 = #tbl29
										local n58 = 1

										while n57 - n58 > 1 do
											local n59 = (n58 + n57) // 2

											if tbl29[n59] < n56 then
												n58 = n59
											else
												n57 = n59
											end
										end

										local n59 = tbl29[n57] - tbl29[n58]
										local n60, v77, v78

										if n59 > 0 then
											n60 = (n56 - tbl29[n58]) / n59 or 0
										else
											n60 = 0
											v77 = tbl28[n58]
											v78 = tbl28[n57]
											return v77[1] + (v78[1] - v77[1]) * n60, v77[2] + (v78[2] - v77[2]) * n60
										end

										v77 = tbl28[n58]
										v78 = tbl28[n57]
										return v77[1] + (v78[1] - v77[1]) * n60, v77[2] + (v78[2] - v77[2]) * n60
									end

									return fn36, v76
								elseif state == 7 then
									local n56 = #tbl28 + 1
									local v77, v78 = fn34(v74 - 1)
									local v79 = v78
									local v80, v81 = fn34(v74)

									local v86, v87 = fn34(v74 + 1)
									local v88 = v87
									local v89, v90 = fn34(v74 + 2)
									tbl28[n56] = fn35(v79, v81, v88, v90, n55 / 14)
									n55 += __fstep282
									state = 9
								elseif state == 8 then
									v76 = tbl29[#tbl29]

									fn36 = function(arg2)
										local n56 = v38.clamp(arg2, 0, 1) * v76
										local n57 = #tbl29
										local n58 = 1

										while n57 - n58 > 1 do
											local n59 = (n58 + n57) // 2

											if tbl29[n59] < n56 then
												n58 = n59
											else
												n57 = n59
											end
										end

										local n59 = tbl29[n57] - tbl29[n58]
										local n60, v77, v78

										if n59 > 0 then
											n60 = (n56 - tbl29[n58]) / n59 or 0
										else
											n60 = 0
											v77 = tbl28[n58]
											v78 = tbl28[n57]
											return v77[1] + (v78[1] - v77[1]) * n60, v77[2] + (v78[2] - v77[2]) * n60
										end

										v77 = tbl28[n58]
										v78 = tbl28[n57]
										return v77[1] + (v78[1] - v77[1]) * n60, v77[2] + (v78[2] - v77[2]) * n60
									end

									return fn36, v76
								elseif state == 9 then
									if __fstep282 > 0 and n55 <= __flim282 or __fstep282 <= 0 and n55 >= __flim282 then
										state = 7
									else
										e_2 = e_1
										N_2 = N_1
										t_2 = t_1
										e_1 = e_1 + t_1

										if t_1 <= 0 then
											if e_1 >= N_1 then
												v74 = e_1
												t_2 = 1
												N_2 = 14
												e_2 = 1 - t_2
												__flim282 = 14
												__fstep282 = 1
												n55 = 1
												state = 9
											else
												e_1 = e_0
												N_1 = N_0
												t_1 = t_0
												m_1 = m_0
												t_1 = 1
												N_1 = #tbl28 + 0
												e_1 = 2 - t_1
												e_1 = e_1 + t_1

												if t_1 <= 0 then
													if e_1 >= N_1 then
														state = 2
													else
														state = 10
													end
												elseif e_1 <= N_1 then
													state = 3
												else
													state = 10
												end
											end
										elseif e_1 <= N_1 then
											v74 = e_1
											t_2 = 1
											N_2 = 14
											e_2 = 1 - t_2
											__flim282 = 14
											__fstep282 = 1
											n55 = 1
											state = 9
										else
											e_1 = e_0
											N_1 = N_0
											t_1 = t_0
											m_1 = m_0
											t_1 = 1
											N_1 = #tbl28 + 0
											e_1 = 2 - t_1
											e_1 = e_1 + t_1

											if t_1 <= 0 then
												if e_1 >= N_1 then
													state = 2
												else
													state = 10
												end
											elseif e_1 <= N_1 then
												state = 3
											else
												state = 10
											end
										end
									end
								elseif state == 10 then
									v76 = tbl29[#tbl29]

									fn36 = function(arg2)
										local n56 = v38.clamp(arg2, 0, 1) * v76
										local n57 = #tbl29
										local n58 = 1

										while n57 - n58 > 1 do
											local n59 = (n58 + n57) // 2

											if tbl29[n59] < n56 then
												n58 = n59
											else
												n57 = n59
											end
										end

										local n59 = tbl29[n57] - tbl29[n58]
										local n60, v77, v78

										if n59 > 0 then
											n60 = (n56 - tbl29[n58]) / n59 or 0
										else
											n60 = 0
											v77 = tbl28[n58]
											v78 = tbl28[n57]
											return v77[1] + (v78[1] - v77[1]) * n60, v77[2] + (v78[2] - v77[2]) * n60
										end

										v77 = tbl28[n58]
										v78 = tbl28[n57]
										return v77[1] + (v78[1] - v77[1]) * n60, v77[2] + (v78[2] - v77[2]) * n60
									end

									return fn36, v76
								end
							end
						end
					end

					local function fn34(arg)
						local Folder = v48.new("Folder")
						Folder.Name = "ByteSenseTwinnePreview"

						for k, v74 in v52(arg) do
							local Part = v48.new("Part")
							Part.Anchored = true
							Part.CanCollide = false
							Part.CanQuery = false
							Part.CanTouch = false
							Part.Shape = v49.PartType.Ball
							Part.Size = Vector3.new(0.5, 0.5, 0.5)
							Part.Material = v49.Material.Neon
							Part.Color = v46.fromHSV(k / #arg * 0.15 + 0.12, 1, 1)
							Part.CFrame = v45.new(v74)
							Part.Parent = Folder
						end

						Folder.Parent = Workspace

						local function fn35()
							Folder:Destroy()
						end

						v42.delay(2, fn35)
					end

					local function fn35()
						if twinneDash.Enabled then
							if not tbl26.active then
								local character = localPlayer.Character

								if character then
									local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
									local humanoid = character:FindFirstChildOfClass("Humanoid")

									if humanoidRootPart then
										if humanoid then
											if not (humanoid.Health <= 0) then
												if isRagdolled(character) then
													v63:Notify({
														Title = "Twinne Dash",
														Content = "Cannot use while ragdolled.",
														Type = "warning",
														Duration = 1,
													})

													return
												end

												local v75 = fn31(humanoidRootPart)

												if v75 then
													local humanoidRootPart2 = v75:FindFirstChild("HumanoidRootPart")

													if humanoidRootPart2 then
														local v76 = fn32(humanoidRootPart2)
														local v77 = v43.new(v76.X - humanoidRootPart.Position.X, 0, v76.Z - humanoidRootPart.Position.Z)

														if v77.Magnitude < 0.5 then
															v77 = v43.new(humanoidRootPart.CFrame.LookVector.X, 0, humanoidRootPart.CFrame.LookVector.Z)
														end

														local unit = v77.Unit
														local v78 = v43.new(-unit.Z, 0, unit.X)
														local side = twinneDash.Side
														local n57

														if side then
															if side ~= "Random" then
																if side ~= "Mirrored" then
																	n57 = 1
																else
																	n57 = -1
																end
															elseif v38.random() < 0.5 then
																side = "Normal"
																n57 = 1
															else
																side = "Mirrored"
																n57 = -1
															end
														else
															side = "Normal"
															n57 = 1
														end

														local magnitude = v43.new(v76.X - humanoidRootPart.Position.X, 0, v76.Z - humanoidRootPart.Position.Z).Magnitude
														local patternSize

														if twinneDash.AutoSize then
															patternSize = v38.clamp(magnitude, twinneDash.MinSize or 5, twinneDash.MaxSize or 18) or twinneDash.PatternSize or 9
														else
															patternSize = twinneDash.PatternSize or 9
														end

														local n59

														if twinneDash.Randomize then
															local clamp = v38.clamp
															local randAmount = twinneDash.RandAmount

															if randAmount then
																n59 = clamp(randAmount, 0, 1) or 0
															else
																n59 = clamp(0.3, 0, 1)
															end
														else
															n59 = 0
														end

														local loopScale = twinneDash.LoopScale or 1
														local original = tbl27[twinneDash.Shape or "Original"] or tbl27.Original
														local pts = original.pts

														local tbl28 = { { 0, -magnitude } }

														for k, v79 in v52(pts) do
															local n61 = v79[1]
															local n62 = v79[2]

															if original.first <= k then
																if k <= original.last then
																	n61 = original.center[1] + (n61 - original.center[1]) * loopScale
																	n62 = original.center[2] + (n62 - original.center[2]) * loopScale
																end
															end

															if k < #pts then
																if n59 > 0 then
																	n61 += (v38.random() * 2 - 1) * 0.12 * n59
																	n62 += (v38.random() * 2 - 1) * 0.12 * n59
																end
															end

															tbl28[#tbl28 + 1] = { n61 * patternSize * n57, n62 * patternSize }
														end

														t_1 = t_0
														local v79 = fn33(tbl28)
														local v80 = v38.clamp(twinneDash.Duration or 0.5, 0.15, 0.55)

														if n59 > 0 then
															v38.clamp(v80 * (1 + (v38.random() * 2 - 1) * 0.08 * n59), 0.15, 0.55)
														end

														local y = humanoidRootPart.Position.Y

														local function fn36(arg, arg2, arg3)
															local v81, v82 = v79(arg)
															local n62 = arg2 + v78 * v81 + unit * v82
															local n63 = y + (arg3 - y) * arg * arg * (3 - 2 * arg) + (twinneDash.ArcHeight or 5) * v38.sin(3.1415926535897931 * arg)
															local min = v38.min
															local v83 = y
															local maxClimb = twinneDash.MaxClimb or 10
															local v84 = table.pack(v43.new(n62.X, min(n63, v83 + maxClimb), n62.Z))
															return table.unpack(v84, 1, v84.n)
														end

														if twinneDash.PreviewPath then
															local tbl29 = {}
															local min = v38.min
															local n62 = humanoidRootPart2.Position.Y + (twinneDash.HeadHeight or 4.5)

															local v81 = min(n62, y + (twinneDash.MaxClimb or 10))
															t_1 = 1

															for i = 0, 60 do
																tbl29[#tbl29 + 1] = fn36(i / 60, v76, v81)
															end

															t_1 = t_0
															fn34(tbl29)
														end

														local v81 = tbl26
														tbl26.active = true
														v81.target = v75
														humanoid.AutoRotate = false
														local communicate = character:FindFirstChild("Communicate")

														if twinneDash.JumpOnStart then
															if communicate then
																tapJump(communicate)
															end

															local function fn37()
																humanoid:ChangeState(v49.HumanoidStateType.Jumping)
															end

															v57(fn37)
														end

														if twinneDash.DashOnStart then
															fireDashRemote()
														end

														fn29()
														local BodyVelocity = v48.new("BodyVelocity")
														BodyVelocity.Name = "ByteSenseTwinne"
														BodyVelocity.MaxForce = Vector3.new(1000000, 1000000, 1000000)
														BodyVelocity.P = 100000
														BodyVelocity.Velocity = humanoidRootPart.AssemblyLinearVelocity
														BodyVelocity.Parent = humanoidRootPart
														local BodyGyro = v48.new("BodyGyro")
														BodyGyro.Name = "ByteSenseTwinneGyro"
														BodyGyro.MaxTorque = Vector3.new(0, 1000000, 0)
														BodyGyro.P = 30000
														BodyGyro.D = 300
														BodyGyro.CFrame = v45.lookAt(Vector3.zero, unit)
														BodyGyro.Parent = humanoidRootPart
														local v82 = tbl26
														tbl26.bv = BodyVelocity
														v82.bg = BodyGyro

														if tbl26.conn then
															tbl26.conn:Disconnect()
														end

														tbl26.conn = RunService.Heartbeat:Connect(fn14("Twinne Dash", function(...) end))
														return
													end
												end

												v63:Notify({
													Title = "Twinne Dash",
													Content = "No target in range.",
													Type = "warning",
													Duration = 1,
												})

												return
											end
										end

										return
									end
								end
							end

							return
						end
					end

					local v74, v75 = fn22(v71)
					v74:AddSection("General")

					tbl23.Toggle(v74, {
						Group = "TwinneDash",
						Field = "Enabled",
						Title = "Enable Twinne Dash",
						Tip = tbl22.Enable,
						OnChange = function(arg)
							if arg then
								return
							end
							fn30()
						end,
					})

					tbl23.Key(v74, { Group = "TwinneDash", Field = "Key" })
					tbl23.MobileButton(v74, "TwinneDash", "Twinne Dash", nil, fn35, { short = "TWIN" })

					tbl23.Toggle(v74, {
						Group = "TwinneDash",
						Field = "JumpOnStart",
						Title = "Jump On Start",
						Tip = "Jumps when you press the key.",
					})

					tbl23.Toggle(v74, {
						Group = "TwinneDash",
						Field = "DashOnStart",
						Title = "Dash On Start",
						Tip = "Dashes when you press the key.",
					})

					v74:AddSection("Pattern")

					tbl23.Slider(v74, {
						Group = "TwinneDash",
						Field = "Duration",
						Title = "Duration",
						Min = 0.15,
						Max = 0.55,
						Inc = 0.01,
						Suffix = "s",
						Tip = "How long the whole pattern takes, start to their head. Max 0.55s (one dash).",
					})

					tbl23.Dropdown(v74, {
						Group = "TwinneDash",
						Field = "Shape",
						Title = "Shape",
						Values = { "Original", "&", "8" },
						Tip = "Original = your first drawing. & = in past their right, small loop by them, big loop past them, back onto their head. 8 = S-curve in, one big loop, back onto their head.",
					})

					tbl23.Dropdown(v74, {
						Group = "TwinneDash",
						Field = "Side",
						Title = "Side",
						Values = { "Normal", "Mirrored", "Random" },
						Tip = "Normal = like your drawing (past their right first). Mirrored = flipped left/right. Random = either.",
					})

					tbl23.Toggle(v74, {
						Group = "TwinneDash",
						Field = "AutoSize",
						Title = "Auto Size",
						Tip = "Scales the pattern to how far you start from them, so it keeps the shape you drew.",
					})

					tbl23.Slider(v74, {
						Group = "TwinneDash",
						Field = "PatternSize",
						Title = "Pattern Size",
						Min = 3,
						Max = 30,
						Inc = 0.5,
						Suffix = " studs",
						Tip = "With Auto Size off: the size of the pattern.",
					})

					tbl23.Slider(v74, {
						Group = "TwinneDash",
						Field = "MinSize",
						Title = "Auto Size Min",
						Min = 2,
						Max = 30,
						Inc = 0.5,
						Suffix = " studs",
					})

					tbl23.Slider(v74, {
						Group = "TwinneDash",
						Field = "MaxSize",
						Title = "Auto Size Max",
						Min = 2,
						Max = 40,
						Inc = 0.5,
						Suffix = " studs",
					})

					tbl23.Slider(v74, {
						Group = "TwinneDash",
						Field = "LoopScale",
						Title = "Big Loop Size",
						Min = 0.4,
						Max = 2,
						Inc = 0.05,
						Suffix = "x",
						Tip = "Size of the big loop on their far side.",
					})

					tbl23.Slider(v74, {
						Group = "TwinneDash",
						Field = "ArcHeight",
						Title = "Jump Arc",
						Min = 0,
						Max = 20,
						Inc = 0.5,
						Suffix = " studs",
						Tip = "Extra height in the middle of the pattern.",
					})

					v74:AddSection("Randomize")

					tbl23.Toggle(v74, {
						Group = "TwinneDash",
						Field = "Randomize",
						Title = "Randomize",
						Tip = "Slightly different shape and speed every time. The finish on their head never moves.",
					})

					tbl23.Slider(v74, {
						Group = "TwinneDash",
						Field = "RandAmount",
						Title = "Random Amount",
						Min = 0,
						Max = 1,
						Inc = 0.05,
					})

					v75:AddSection("On Their Head")

					tbl23.Slider(v75, {
						Group = "TwinneDash",
						Field = "HeadHeight",
						Title = "Head Height",
						Min = 2,
						Max = 10,
						Inc = 0.25,
						Suffix = " studs",
						Tip = "How far above their root you finish. ~4.5 = standing on their head.",
					})

					tbl23.Slider(v75, {
						Group = "TwinneDash",
						Field = "HoldTime",
						Title = "Hold Time",
						Min = 0,
						Max = 1,
						Inc = 0.05,
						Suffix = "s",
						Tip = "How long you stay on their head (following them) before dropping.",
					})

					tbl23.Slider(v75, { Group = "TwinneDash", Field = "Range", Title = "Range", Min = 5, Max = 100, Suffix = " studs" })

					tbl23.Slider(v75, {
						Group = "TwinneDash",
						Field = "MaxClimb",
						Title = "Max Climb",
						Min = 2,
						Max = 30,
						Inc = 0.5,
						Suffix = " studs",
						Tip = "Never goes higher than this above where you started, even if they jump or are up high. Stops you getting launched.",
					})

					tbl23.Slider(v75, {
						Group = "TwinneDash",
						Field = "MaxRiseSpeed",
						Title = "Max Rise Speed",
						Min = 10,
						Max = 120,
						Suffix = " st/s",
						Tip = "Caps how fast you can go upward. Lower = can't be flung up.",
					})

					tbl23.Toggle(v75, {
						Group = "TwinneDash",
						Field = "Predict",
						Title = "Predict Movement",
						Tip = "Aims the pattern at where they're heading.",
					})

					tbl23.Slider(v75, {
						Group = "TwinneDash",
						Field = "PredictTime",
						Title = "Prediction",
						Min = 0,
						Max = 0.3,
						Inc = 0.01,
						Suffix = "s",
					})

					v75:AddSection("Feel")

					tbl23.Slider(v75, {
						Group = "TwinneDash",
						Field = "MaxSpeed",
						Title = "Max Speed",
						Min = 60,
						Max = 500,
						Inc = 5,
						Suffix = " st/s",
						Tip = "Speed cap. If the pattern can't finish in time it gets cut short, so raise this for big patterns / short durations.",
					})

					tbl23.Slider(v75, {
						Group = "TwinneDash",
						Field = "Tightness",
						Title = "Path Tightness",
						Min = 0.02,
						Max = 0.2,
						Inc = 0.01,
						Suffix = "s",
						Tip = "Lower = sticks to the path exactly (snappier). Higher = smoother, rounder, but cuts corners.",
					})

					tbl23.Toggle(v75, {
						Group = "TwinneDash",
						Field = "FacePath",
						Title = "Face Along Path",
						Tip = "Turns you to face the way you're moving.",
					})

					tbl23.Toggle(v75, {
						Group = "TwinneDash",
						Field = "FaceTargetAtEnd",
						Title = "Face Them At End",
						Tip = "Turns to face them for the last part and on their head.",
					})

					tbl23.Toggle(v75, {
						Group = "TwinneDash",
						Field = "PreviewPath",
						Title = "Preview Path",
						Tip = "Shows the planned path as dots for 2s each use (only you see it).",
					})

					tbl23.Toggle(v75, { Group = "TwinneDash", Field = "CameraLock", Title = "Camera Lock", Tip = tbl22.CamLock })

					tbl23.Slider(v75, {
						Group = "TwinneDash",
						Field = "CameraStrength",
						Title = "Camera Strength",
						Min = 0.01,
						Max = 1,
						Inc = 0.01,
						Tip = tbl22.CamStrength,
					})

					local function fn36()
						if twinneDash.Enabled then
							v42.spawn(fn35)
							return
						end
					end

					tbl23.OnBind("TwinneDash", "Key", fn36)
					tbl23.OnRagdoll(fn30)
					localPlayer.CharacterAdded:Connect(fn30)
				end)

				fn13("Misc / Defense", function()
					local misc = tbl15.Misc
					local connection = nil
					local connection2 = nil

					local function fn29(arg)
						local isAccessory = arg:IsA("Accessory")
						if isAccessory then
							return not (arg:FindFirstChild("Handle") or v40.match(arg.Name, "^#"))
						end
						return isAccessory
					end

					local function fn30(arg)
						if fn29(arg) then
							local name = arg.Name

							if name ~= "Ragdoll" then
								if name ~= "NoRotate" then
									if name ~= "BeingGrabbed" then
										if name ~= "RootAnchor" then
											return misc.AntiStun
										end
										return false
									end

									return false
								end

								return misc.AlwaysRotate
							end

							return misc.AntiRagdoll
						end

						return false
					end

					local function fn31(child)
						if fn30(child) then
							v57(function()
								child:Destroy()
							end)

							return
						end
					end

					local function fn32(character)
						local children

						if connection then
							connection:Disconnect()
							connection = nil
						end
						if character then
							children = character:GetChildren()
							t_1 = 1

							for i = 1, #children do
								fn31(children[i])
							end

							connection = character.ChildAdded:Connect(fn31)
							return
						end
					end

					local function fn33()
						if connection then
							connection:Disconnect()
							connection = nil
						end

						if connection2 then
							connection2:Disconnect()
							connection2 = nil
						end

						if misc.MoveModsEnabled then
							fn32(localPlayer.Character)
							connection2 = localPlayer.CharacterAdded:Connect(fn32)
							return
						end
					end

					v39.insert(tbl20, fn33)
					tbl24.MoveL:AddSection("Movement Modifications")

					tbl23.Toggle(tbl24.MoveL, {
						Group = "Misc",
						Field = "MoveModsEnabled",
						Title = "Enable Movement Mods",
						Tip = "Master switch for the three options below. Deletes the chosen markers from your character as soon as the game adds them.",
						OnChange = function()
							fn33()
						end,
					})

					local function fn34()
						if misc.MoveModsEnabled then
							fn32(localPlayer.Character)
							return
						end
					end

					tbl23.Toggle(tbl24.MoveL, {
						Group = "Misc",
						Field = "AntiStun",
						Title = "Anti-Stun",
						Tip = "Removes stun markers so you can keep moving after being hit.",
						OnChange = fn34,
					})

					tbl23.Toggle(tbl24.MoveL, {
						Group = "Misc",
						Field = "AntiRagdoll",
						Title = "Anti-Ragdoll",
						Tip = "Removes the ragdoll marker so you don't get knocked down.",
						OnChange = fn34,
					})

					tbl23.Toggle(tbl24.MoveL, {
						Group = "Misc",
						Field = "AlwaysRotate",
						Title = "Always Rotate",
						Tip = "Removes the NoRotate marker so you can always turn, even during moves.",
						OnChange = fn34,
					})

					local tbl26 = {
						Phantasm = { id = "rbxassetid://136370737633649", time = 4.5 },
						Vexon = { id = "rbxassetid://71181015443030", time = 13.45 },
					}

					local vexon = tbl26.Vexon
					tbl26.Old = tbl26.Phantasm
					tbl26.New = vexon

					local tbl27 = {
						Head = true,
						Torso = true,
						["Left Arm"] = true,
						["Right Arm"] = true,
						["Left Leg"] = true,
						["Right Leg"] = true,
					}

					local v74 = nil
					local connection3 = nil
					local connection4 = nil
					local connection5 = nil
					local connection6 = nil
					local connection7 = nil
					local connection8 = nil
					local n54 = 0

					local function fn35()
						local invisEnabled = misc.InvisEnabled
						if invisEnabled then
							return invisEnabled
						end
						return n54 > 0
					end

					local function fn36(arg, transparency)
						if arg then
							local children = arg:GetChildren()
							t_1 = 1

							for i = 1, #children do
								local v75 = children[i]

								if v75:IsA("BasePart") then
									if tbl27[v75.Name] then
										v75.Transparency = transparency
									end
								end
							end

							return
						end
					end

					local function fn37()
						if connection3 then
							connection3:Disconnect()
							connection3 = nil
						end

						if connection4 then
							connection4:Disconnect()
							connection4 = nil
						end

						if connection5 then
							connection5:Disconnect()
							connection5 = nil
						end

						if v74 then
							v57(function()
								v74:Stop()
							end)

							v74 = nil
							return
						end
					end

					local function fn38(arg)
						local v75 = arg
						fn37()
						local animator

						if v75 then
							local humanoid = v75:FindFirstChildOfClass("Humanoid")
							animator = humanoid and humanoid:FindFirstChildOfClass("Animator")
						else
							animator = v75
						end

						if not animator then
							return
						end
						local v76 = tbl26[misc.InvisMethod]
						local phantasm, n56, fn39

						if v76 then
							phantasm = v76
						else
							phantasm = tbl26.Phantasm
						end
						local Animation = v48.new("Animation")
						Animation.AnimationId = phantasm.id

						fn39 = function()
							return animator:LoadAnimation(Animation)
						end

						local v77, v78 = v57(fn39)

						if v77 then
							if v78 then
								v78.Priority = v49.AnimationPriority.Action4
								v74 = v78

								local function fn40()
									v78:Play()
									v78.TimePosition = phantasm.time
									v78:AdjustSpeed(0)
									v78:AdjustWeight(1)
								end

								connection3 = RunService.Heartbeat:Connect(fn14())

								local function fn41()
									if v78.IsPlaying then
										v78:Stop()
										return
									end
								end

								connection4 = RunService.RenderStepped:Connect(fn14())

								local function fn42(arg2)
									if arg2 ~= v78 then
										if arg2.Priority == v49.AnimationPriority.Action4 and arg2.Animation.AnimationId ~= phantasm.id then
											arg2:AdjustWeight(-999999)
											return
										end
										return
									end
								end

								connection5 = animator.AnimationPlayed:Connect(fn42)
								fn36(v75, 0.5)
								return
							end

							return
						end
					end

					local function fn39()
						if connection7 then
							connection7:Disconnect()
							connection7 = nil
						end

						if connection8 then
							connection8:Disconnect()
							connection8 = nil
						end

						if localPlayer.Character then
							local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid")
							if humanoid then
								humanoid.CameraOffset = Vector3.zero
								return
							end
						end
					end

					local function fn40()
						fn39()

						if fn35() then
							if misc.InvisHide then
								connection7 = RunService.Heartbeat:Connect(fn14("Misc / Defense Heartbeat @4566", function(...) end))
								local function fn41()
									if localPlayer.Character then
										local humanoid = localPlayer.Character:FindFirstChildOfClass("Humanoid")
										if humanoid then
											humanoid.CameraOffset = Vector3.new(0, -3.3, 0)
											return
										end
									end
								end

								connection8 = RunService.PostSimulation:Connect(fn14())
								return
							end

							return
						end
					end

					local function fn41()
						if connection6 then
							connection6:Disconnect()
							connection6 = nil
						end

						if fn35() then
							fn38(localPlayer.Character)

							connection6 = localPlayer.CharacterAdded:Connect(function(character)
								character:WaitForChild("Humanoid"):WaitForChild("Animator")
								v42.wait(0.5)

								if fn35() then
									fn38(character)
									fn40()
									return
								end
							end)
						else
							fn37()
							fn36(localPlayer.Character, 0)
						end

						fn40()
					end

					v39.insert(tbl20, fn41)

					local tbl28 = {
						["16139753098"] = "Crushing Pull",
						["10466974800"] = "Consecutive Punches",
						["10471336737"] = "Shove",
						["12510170988"] = "Uppercut",
						["12272894215"] = "Flowing Water",
						["12273188754"] = "Flowing Water",
					}

					tbl28["14374357351"] = "Flowing Water"
					tbl28["12296882427"] = "Lethal Whirlwind Stream"
					tbl28["12296113986"] = "Lethal Whirlwind Stream"
					tbl28["14798608838"] = "Lethal Whirlwind Stream"
					tbl28["12307656616"] = "Hunters Grasp"
					tbl28["13603396939"] = "Preys Peril"
					tbl28["16515850153"] = "Windstorm Fury"
					tbl28["16431491215"] = "Stone Grave"
					tbl28["16597912086"] = "Expulsive Push"
					tbl28["14719290328"] = "Savage Tornado"
					tbl28["17275150809"] = "Terrible Tornado"
					tbl28["15128849047"] = "Death Blow"
					tbl28["13376869471"] = "Flash Strike"
					tbl28["13294790250"] = "Whirlwind Kick"
					tbl28["13632347366"] = "Twinblade Rush"
					tbl28["13881335713"] = "Fourfold Flashstrike"
					tbl28["13723174078"] = "Carnage"
					tbl28["14721837245"] = "Thunder Kick"
					tbl28["13083332742"] = "Flamewave Cannon"
					tbl28["13146710762"] = "Incinerate"
					tbl28["17278415853"] = "Terrible Tornado"

					tbl28["12342141464"] = "Garou Ult"
					tbl28["12460977270"] = "Water Stream Rock Smashing Fist"
					tbl28["12463072679"] = "Final Hunt"
					tbl28["14057231976"] = "Rock Splitting Fist"
					tbl28["13630786846"] = "Crushed Rock"
					tbl28["72451715583225"] = "Crushed Rock"
					tbl28["15391323441"] = "Atomic Samurai Ult"
					tbl28["15520132233"] = "Sunset"
					tbl28["15676072469"] = "Solar Cleave"
					tbl28["16082123712"] = "Atomic Slash"
					tbl28["16057411888"] = "Atomic Slash Finisher"
					tbl28["17857788598"] = "Whirlwind Drop"
					tbl28["18435535291"] = "Suiryu Ult"
					tbl28["129651400898906"] = "Grand Fissure"
					tbl28["18896229321"] = "Twin Fangs"
					tbl28["18897119503"] = "Earth Splitting Strike"
					tbl28["106755459092436"] = "Last Breath"
					tbl28["75502010126640"] = "Last Breath"
					tbl28["16734584478"] = "Tatsumaki Ult"
					tbl28["17141153099"] = "Stoic Bomb"
					tbl28["17354976067"] = "20-20-20 Dropkick"
					tbl28["18462894593"] = "Five Seasons"
					tbl28["100558589307006"] = "Permafrost"

					tbl28["137561511768861"] = "Frost Forge"
					tbl28["112620365240235"] = "Freezing Path"

					tbl28["75547590335774"] = "Judgement Chain"

					local function fn42()
						n54 += 1
						fn41()
						local flag5 = false

						return function()
							if flag5 then
								return
							end
							flag5 = true
							n54 = v38.max(0, n54 - 1)
							fn41()
						end
					end

					local n58 = 0
					local v75 = nil
					local v76 = v45.new(253, 664, -669)

					local function fn43(...) end
					local v78 = nil
					local connection9 = nil

					local function fn44()
						if connection9 then
							connection9:Disconnect()
							connection9 = nil
						end

						if v78 then
							v78:Destroy()
							v78 = nil
							return
						end
					end

					local function fn45()
						fn44()

						if misc.AntiSkillGhost then
							local character = localPlayer.Character
							if character then
								local archivable = character.Archivable
								character.Archivable = true

								local function fn46()
									return character:Clone()
								end

								local v79, v80 = v57(fn46)
								character.Archivable = archivable

								if v79 then
									if v80 then
										local descendants = character:GetDescendants()
										local descendants2 = v80:GetDescendants()
										local tbl29 = {}
										t_1 = 1

										for i = 1, #descendants2 do
											local v81 = descendants2[i]
											local v82 = descendants[i]

											if v82 then
												if v81:IsA("BasePart") then
													if v81.ClassName == v82.ClassName then
														if v81.Name == v82.Name then
															tbl29[#tbl29 + 1] = { v81, v82 }
														end
													end
												end
											end
										end

										t_1 = t_0
										t_1 = 1

										for i = 1, #descendants2 do
											local v81 = descendants2[i]

											if v81:IsA("BaseScript") or v81:IsA("Humanoid") or v81:IsA("Sound") or v81:IsA("ForceField") then
												v81:Destroy()
											elseif v81:IsA("BasePart") then
												v81.Anchored = true
												v81.CanCollide = false
												v81.CanQuery = false
												v81.CanTouch = false
												local transparency

												if v81.Name == "HumanoidRootPart" then
													transparency = 1
												else
													transparency = 0.5
												end

												v81.Transparency = transparency
											end
										end

										local Highlight = v48.new("Highlight")
										Highlight.FillColor = Color3.new(0, 0.78431374, 1)
										Highlight.FillTransparency = 0.6
										Highlight.OutlineColor = Color3.new(1, 1, 1)
										Highlight.DepthMode = v49.HighlightDepthMode.AlwaysOnTop
										Highlight.Adornee = v80
										Highlight.Parent = v80
										v80.Name = "ByteHubDesyncGhost"
										v80.Parent = Workspace

										local function fn47()
											K_1 = 1

											for i = 1, #tbl29 do
												local v81 = tbl29[i]

												if v81[2].Parent then
													v81[1].CFrame = v81[2].CFrame
												end
											end
										end

										connection9 = RunService.RenderStepped:Connect(fn14())
										v78 = v80
										return
									end

									return
								end
							end

							return
						end
					end

					local function fn46()
						if v75 then
							v75:Disconnect()
							v75 = nil
						end

						v57(function()
							RunService:UnbindFromRenderStep("ByteHubDesyncRestore")
						end)

						fn43()
						local v79 = tbl19
						local v80 = v76
						tbl19.DesyncActive = n58 > 0
						v79.DesyncCFrame = v80
						fn44()
					end

					local function fn47()
						if misc.AntiSkillMode ~= "Invisibility" then
							n58 += 1
							fn46()
							local flag5 = false

							return function()
								if flag5 then
									return
								end
								flag5 = true
								n58 = v38.max(0, n58 - 1)
								fn46()
							end
						end

						return fn42()
					end

					localPlayer.CharacterAdded:Connect(function()
						n58 = 0
						fn46()
					end)

					local v79 = v59({}, { __mode = "k" })

					local function fn48(arg, arg2)
						local v80 = arg
						local v81 = arg2

						if misc.AntiSkillEnabled then
							if not (v79[v81] or defensePaused()) then
								local match = v55(v81.Animation.AnimationId):match("%d+")

								if match then
									local v82 = tbl28[match]

									if v82 then
										local character = v80.Character
										local character2

										if character then
											character = character:FindFirstChild("HumanoidRootPart")
											character2 = localPlayer.Character

											if character2 then
												character2 = localPlayer.Character:FindFirstChild("HumanoidRootPart")

												if character then
													if character2 then
														local position = character.Position
														local position2 = character2.Position

														local magnitude = (position - position2).Magnitude
														local antiSkillRange = misc.AntiSkillRange

														if not (antiSkillRange and antiSkillRange < magnitude or not antiSkillRange and magnitude > 50) then
															v79[v81] = true
															local v83 = fn47()

															v63:Notify({
																Title = "Anti Skill",
																Content = v80.DisplayName .. ": " .. v82,
																Type = "info",
																Duration = 1,
															})

															local function fn49()
																local v84 = v41.clock()

																while v81.IsPlaying do
																	if v41.clock() - v84 < 5 then
																		v42.wait(0.05)
																		continue
																	end
																	break
																end

																v42.delay(0.2, v83)
															end

															v42.spawn(fn49)
															return
														end
													end

													return
												end
											elseif character then
												return
											end
										elseif localPlayer.Character then
											character2 = localPlayer.Character:FindFirstChild("HumanoidRootPart")
										end

										return
									end
								end
							end

							return
						end
					end

					local function fn49(arg, arg2)
						local v80 = arg
						local v81 = arg2

						if misc.AntiSkillEnabled then
							if not defensePaused() then
								local humanoidRootPart = v80.Character and v80.Character:FindFirstChild("HumanoidRootPart")
								local character = localPlayer.Character

								if character then
									character = localPlayer.Character:FindFirstChild("HumanoidRootPart")

									if humanoidRootPart then
										if character then
											local magnitude = (humanoidRootPart.Position - character.Position).Magnitude
											local antiSkillRange = misc.AntiSkillRange

											if not (antiSkillRange and antiSkillRange < magnitude or not antiSkillRange and magnitude > 50) then
												local v82 = fn47()

												v63:Notify({
													Title = "Anti Skill",
													Content = v80.DisplayName .. ": " .. v81.Name,
													Type = "info",
													Duration = 1,
												})

												v42.delay(misc.AntiSkillToolTime or 1.5, v82)
												return
											end
										end

										return
									end
								elseif humanoidRootPart then
									return
								end
							end

							return
						end
					end

					local function fn50(arg)
						local function fn51(character)
							character.ChildAdded:Connect(function(child)
								if child:IsA("Tool") then
									if child:GetAttribute("Skill") then
										fn49(arg, child)
										return
									end
								end
							end)

							local humanoid = character:WaitForChild("Humanoid", 5)

							if humanoid then
								humanoid.AnimationPlayed:Connect(function(arg2)
									fn48(arg, arg2)
								end)

								local animator = humanoid:WaitForChild("Animator", 5)

								if animator then
									animator.AnimationPlayed:Connect(function(arg2)
										fn48(arg, arg2)
									end)

									return
								end

								return
							end
						end

						if arg.Character then
							v42.spawn(fn51, arg.Character)
						end

						arg.CharacterAdded:Connect(fn51)
					end

					local players = Players:GetPlayers()
					t_1 = 1

					for i = 1, #players do
						local v80 = players[i]

						if v80 ~= localPlayer then
							fn50(v80)
						end
					end

					t_1 = t_0
					local playerAdded = Players.PlayerAdded

					local v80 = playerAdded
					local connect = playerAdded.Connect

					local function fn51(arg)
						if arg ~= localPlayer then
							fn50(arg)
							return
						end
					end

					connect(v80, fn51)
					RunService.Heartbeat:Connect(fn14("Misc / Defense Heartbeat @4832", function(...) end))
					localPlayer.CharacterAdded:Connect(function()
						n54 = 0
					end)

					local function fn52(character)
						local humanoid = character:WaitForChild("Humanoid", 5)

						if humanoid then
							local animator = humanoid:WaitForChild("Animator", 5)

							if animator then
								animator.AnimationPlayed:Connect(function(arg)
									if misc.AntiDeathCounter then
										if not defensePaused() and v55(arg.Animation.AnimationId):find("11343250001") then
											arg:Stop()

											v42.spawn(function()
												character:WaitForChild("AbsoluteImmortal", 1)

												if character:FindFirstChild("AbsoluteImmortal") then
													local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

													if humanoidRootPart then
														local cFrame = humanoidRootPart.CFrame
														local players2 = Players:GetPlayers()
														local v81 = nil
														local displayName = nil
														t_1 = 1
														N_1 = #players2 + 0
														e_1 = 1 - t_1
														local exitTo5 = nil
														local v82, exitTo, v83, flag5, humanoidRootPart2, humanoid2, playingAnimationTracks, v84

														while true do
															e_1 = e_1 + t_1

															if t_1 <= 0 then
																exitTo5 = 1
															else
																if e_1 <= N_1 then
																	v82 = e_1
																	exitTo = nil

																	while true do
																		v83 = players2[v82]
																		flag5 = v83 ~= localPlayer

																		if flag5 then
																			flag5 = v83.Character

																			if flag5 then
																				humanoidRootPart2 = flag5:FindFirstChild("HumanoidRootPart")
																				humanoid2 = flag5:FindFirstChildOfClass("Humanoid")

																				if humanoidRootPart2 and humanoid2 and (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude <= 15 then
																					playingAnimationTracks = humanoid2:GetPlayingAnimationTracks()
																					t_2 = 1

																					for i = 1, #playingAnimationTracks do
																						v84 = v55(playingAnimationTracks[i].Animation.AnimationId)

																						if v84:find("11343318134") then
																							displayName = v83.DisplayName
																							v81 = humanoid2
																						end
																					end

																					t_2 = t_1
																					e_1 = e_1 + t_1

																					if t_1 <= 0 then
																						if e_1 >= N_1 then
																							v82 = e_1
																							continue
																						end
																					elseif e_1 <= N_1 then
																						v82 = e_1
																						continue
																					end
																				else
																					exitTo = 2
																					break
																				end
																			else
																				exitTo = 1
																				break
																			end
																		else
																			exitTo = 1
																		end
																		break
																	end

																	if exitTo == 1 or exitTo == 2 then
																		continue
																	else
																		exitTo5 = 2
																		break
																	end
																end
															end
															break
														end

														local v85, notify, tbl29, content

														if exitTo5 == 1 then
															if e_1 >= N_1 then
																v82 = e_1

																while true do
																	exitTo = nil

																	while true do
																		v83 = players2[v82]
																		flag5 = v83 ~= localPlayer

																		if flag5 then
																			flag5 = v83.Character

																			if flag5 then
																				humanoidRootPart2 = flag5:FindFirstChild("HumanoidRootPart")
																				humanoid2 = flag5:FindFirstChildOfClass("Humanoid")

																				if humanoidRootPart2 and humanoid2 and (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude <= 15 then
																					playingAnimationTracks = humanoid2:GetPlayingAnimationTracks()
																					t_2 = 1

																					for i = 1, #playingAnimationTracks do
																						v84 = v55(playingAnimationTracks[i].Animation.AnimationId)

																						if v84:find("11343318134") then
																							displayName = v83.DisplayName
																							v81 = humanoid2
																						end
																					end

																					t_2 = t_1
																					e_1 = e_1 + t_1

																					if t_1 <= 0 then
																						if e_1 >= N_1 then
																							v82 = e_1
																							continue
																						end
																					elseif e_1 <= N_1 then
																						v82 = e_1
																						continue
																					end
																				else
																					exitTo = 2
																					break
																				end
																			else
																				exitTo = 1
																				break
																			end
																		else
																			exitTo = 1
																		end
																		break
																	end

																	if exitTo == 1 then
																		local exitTo3 = nil

																		while true do
																			e_1 = e_1 + t_1

																			if t_1 <= 0 then
																				exitTo3 = 1
																			else
																				if e_1 <= N_1 then
																					v82 = e_1
																					exitTo = nil

																					while true do
																						v83 = players2[v82]
																						flag5 = v83 ~= localPlayer

																						if flag5 then
																							flag5 = v83.Character

																							if flag5 then
																								humanoidRootPart2 = flag5:FindFirstChild("HumanoidRootPart")
																								humanoid2 = flag5:FindFirstChildOfClass("Humanoid")

																								if humanoidRootPart2 and humanoid2 and (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude <= 15 then
																									playingAnimationTracks = humanoid2:GetPlayingAnimationTracks()
																									t_2 = 1

																									for i = 1, #playingAnimationTracks do
																										v84 = v55(playingAnimationTracks[i].Animation.AnimationId)

																										if v84:find("11343318134") then
																											displayName = v83.DisplayName
																											v81 = humanoid2
																										end
																									end

																									t_2 = t_1
																									e_1 = e_1 + t_1

																									if t_1 <= 0 then
																										if e_1 >= N_1 then
																											v82 = e_1
																											continue
																										end
																									elseif e_1 <= N_1 then
																										v82 = e_1
																										continue
																									end
																								else
																									exitTo = 2
																									break
																								end
																							else
																								exitTo = 1
																								break
																							end
																						else
																							exitTo = 1
																						end
																						break
																					end

																					if exitTo == 1 or exitTo == 2 then
																						continue
																					end
																				end
																			end
																			break
																		end

																		if exitTo3 == 1 then
																			if e_1 >= N_1 then
																				v82 = e_1
																				continue
																			else
																				break
																			end
																		else
																			break
																		end
																	elseif exitTo == 2 then
																		local exitTo4 = nil

																		while true do
																			e_1 = e_1 + t_1

																			if t_1 <= 0 then
																				exitTo4 = 1
																			else
																				if e_1 <= N_1 then
																					v82 = e_1
																					exitTo = nil

																					while true do
																						v83 = players2[v82]
																						flag5 = v83 ~= localPlayer

																						if flag5 then
																							flag5 = v83.Character

																							if flag5 then
																								humanoidRootPart2 = flag5:FindFirstChild("HumanoidRootPart")
																								humanoid2 = flag5:FindFirstChildOfClass("Humanoid")

																								if humanoidRootPart2 and humanoid2 and (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude <= 15 then
																									playingAnimationTracks = humanoid2:GetPlayingAnimationTracks()
																									t_2 = 1

																									for i = 1, #playingAnimationTracks do
																										v84 = v55(playingAnimationTracks[i].Animation.AnimationId)

																										if v84:find("11343318134") then
																											displayName = v83.DisplayName
																											v81 = humanoid2
																										end
																									end

																									t_2 = t_1
																									e_1 = e_1 + t_1

																									if t_1 <= 0 then
																										if e_1 >= N_1 then
																											v82 = e_1
																											continue
																										end
																									elseif e_1 <= N_1 then
																										v82 = e_1
																										continue
																									end
																								else
																									exitTo = 2
																									break
																								end
																							else
																								exitTo = 1
																								break
																							end
																						else
																							exitTo = 1
																						end
																						break
																					end

																					if exitTo == 1 or exitTo == 2 then
																						continue
																					end
																				end
																			end
																			break
																		end

																		if exitTo4 == 1 then
																			if e_1 >= N_1 then
																				v82 = e_1
																				continue
																			else
																				break
																			end
																		else
																			break
																		end
																	end

																	break
																end
															end
														end
														e_1 = e_0
														N_1 = N_0
														t_1 = t_0
														m_1 = m_0
														v85 = v63
														notify = v63.Notify
														tbl29 = { Title = "Anti Death Counter" }

														if displayName then
															content = displayName .. " death countered you!"
														else
															content = "Death counter detected."
														end

														tbl29.Content = content
														tbl29.Type = "info"
														tbl29.Duration = 3
														notify(v85, tbl29)
														local currentCamera = Workspace.CurrentCamera
														local cameraSubject

														if currentCamera then
															cameraSubject = currentCamera.CameraSubject
															currentCamera.CameraSubject = nil
														else
															cameraSubject = currentCamera
														end

														local v86 = v41.clock()
														local n62

														if v81 then
															n62 = 10
														else
															n62 = 4
														end

														local exitTo2 = nil

														while true do
															humanoidRootPart.CFrame = v45.new(0, -10000, 0) * v45.Angles(1.5707963267948966, 0, 0)
															humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
															RunService.RenderStepped:Wait()

															if v81 then
																if v81.Health <= 0 then
																	exitTo2 = 1
																	break
																elseif not (humanoid.Health <= 0) then
																	if n62 <= v41.clock() - v86 then
																		exitTo2 = 1
																		break
																	else
																		continue
																	end
																end
															else
																if not (humanoid.Health <= 0) then
																	if n62 <= v41.clock() - v86 then
																		exitTo2 = 1
																		break
																	else
																		continue
																	end
																end
															end
															break
														end

														if exitTo2 == 1 then
															if currentCamera then
																cameraSubject = cameraSubject or humanoid
																currentCamera.CameraSubject = cameraSubject
															end
														elseif currentCamera then
															currentCamera.CameraSubject = cameraSubject or humanoid
														end

														if humanoid.Health > 0 then
															humanoidRootPart.CFrame = cFrame
															v42.wait(1)
															local freeze = character:FindFirstChild("Freeze")

															if freeze then
																freeze:Destroy()
															end

															local noRotate = character:FindFirstChild("NoRotate")
															if noRotate then
																noRotate:Destroy()
																return
															end
														end

														return
													end

													return
												end
											end)

											return
										end

										return
									end
								end)

								return
							end
						end
					end

					if localPlayer.Character then
						v42.spawn(fn52, localPlayer.Character)
					end

					localPlayer.CharacterAdded:Connect(fn52)
					tbl24.DefL:AddSection("Invisibility")

					local function fn53()
						fn41()
					end

					tbl23.Toggle(tbl24.DefL, {
						Group = "Misc",
						Field = "InvisEnabled",
						Title = "Invisibility",
						Tip = "Plays a frozen pose that other players see, while you keep seeing yourself normally (half see-through).",
						OnChange = fn53,
					})

					tbl23.Toggle(tbl24.DefL, {
						Group = "Misc",
						Field = "InvisHide",
						Title = "Hide In Ground",
						Tip = "Also flips your character under the ground for other players. Needs Invisibility on. Lowers your camera to match.",
						OnChange = function()
							fn40()
						end,
					})

					tbl23.Dropdown(tbl24.DefL, {
						Group = "Misc",
						Field = "InvisMethod",
						Title = "Invisibility Method",
						Values = { "Old", "New" },
						Tip = "Which frozen pose is used. Try the other one if you are still visible.",
						OnChange = function()
							if fn35() then
								fn41()
								return
							end
						end,
					})

					tbl24.DefR:AddSection("Anti Skill")

					tbl23.Toggle(tbl24.DefR, {
						Group = "Misc",
						Field = "AntiSkillEnabled",
						Title = "Anti Skill Moves",
						Tip = "When a nearby player uses a dangerous skill, dodges until the move ends.",
					})

					tbl23.Dropdown(tbl24.DefR, {
						Group = "Misc",
						Field = "AntiSkillMode",
						Title = "Dodge Mode",
						Values = { "Desync (Dodge)", "Invisibility" },
						Tip = "Desync = the server sees you somewhere else while you stay put. Invisibility = turns on Invisibility for the duration.",
					})

					tbl23.Slider(tbl24.DefR, {
						Group = "Misc",
						Field = "AntiSkillRange",
						Title = "Range (studs)",
						Min = 10,
						Max = 200,
						Tip = "Only skills used closer than this trigger a dodge.",
					})

					tbl23.Slider(tbl24.DefR, {
						Group = "Misc",
						Field = "AntiSkillToolTime",
						Title = "Unknown Skill Dodge Time",
						Min = 0.3,
						Max = 4,
						Inc = 0.1,
						Suffix = "s",
						Tip = "Dodge length for skills that aren't in the known list (new characters).",
					})

					tbl23.Toggle(tbl24.DefR, {
						Group = "Misc",
						Field = "AntiSkillGhost",
						Title = "Show Dodge Ghost",
						Tip = "Shows a highlighted copy at your real position while dodging. Only you can see it.",
					})

					tbl24.DefL:AddSection("Anti Death Counter")

					tbl23.Toggle(tbl24.DefL, {
						Group = "Misc",
						Field = "AntiDeathCounter",
						Title = "Anti Death Counter",
						Tip = "Cancels a Death Counter used on you and waits it out far away, then returns you.",
					})

					local connection10 = nil

					local function fn54()
						if connection10 then
							connection10:Disconnect()
							connection10 = nil
						end

						if misc.SpeedEnabled then
							connection10 = RunService.Heartbeat:Connect(fn14("Misc / Defense Heartbeat @4944", function(arg)
								local character = localPlayer.Character

								if character then
									local humanoid = character:FindFirstChildOfClass("Humanoid")

									if humanoid then
										if humanoid.MoveDirection.Magnitude > 0 then
											if not ragdollPaused() then
												character:TranslateBy(humanoid.MoveDirection * misc.SpeedValue * arg * 7)
												return
											end
										end
									end
								end
							end))

							return
						end
					end

					v39.insert(tbl20, fn54)
					tbl24.MoveL:AddSection("Speed")

					local v81 = tbl23.Toggle(tbl24.MoveL, {
						Group = "Misc",
						Field = "SpeedEnabled",
						Title = "Speed",
						Tip = "Moves you faster in the direction you walk.",
						OnChange = function()
							fn54()
						end,
					})

					tbl23.Slider(tbl24.MoveL, {
						Group = "Misc",
						Field = "SpeedValue",
						Title = "Speed Boost",
						Min = 1,
						Max = 100,
						Tip = "Extra speed added on top of your walk speed.",
					})

					tbl23.Key(tbl24.MoveL, {
						Group = "Misc",
						Field = "SpeedKey",
						Title = "Speed Toggle Key",
						Tip = tbl22.Key .. " Turns Speed on and off.",
					})

					local flag5 = false
					local v82 = nil

					local function fn55()
						local character = localPlayer.Character
						if character then
							return (character:FindFirstChild("Communicate"))
						end
						return character
					end

					local function fn56(arg, arg2)
						arg:FireServer({ Goal = "LeftClick", MousePos = arg2, Tick = 1 })
						v42.wait(0.05)
						arg:FireServer({ Goal = "LeftClickRelease", Tick = 1 })
					end

					local function fn57()
						if misc.TrashTarget ~= "Closest" then
							local v83 = Players:FindFirstChild(misc.TrashTarget)

							if v83 then
								local character = v83.Character

								if character then
									if character:FindFirstChild("HumanoidRootPart") then
										return character
									end
								end
							end

							return nil
						end

						if localPlayer.Character then
							local humanoidRootPart = localPlayer.Character:FindFirstChild("HumanoidRootPart")

							if humanoidRootPart then
								local players2 = Players:GetPlayers()
								local v83 = nil
								local v84 = nil
								t_1 = 1

								for i = 1, #players2 do
									local v85 = players2[i]
									local flag6 = v85 ~= localPlayer

									if flag6 then
										flag6 = v85.Character

										if flag6 then
											local humanoidRootPart2 = flag6:FindFirstChild("HumanoidRootPart")
											local humanoid = flag6:FindFirstChildOfClass("Humanoid")

											if humanoidRootPart2 then
												if humanoid then
													if humanoid.Health > 0 then
														local magnitude = (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude

														if not v83 or magnitude < v83 then
															v83 = magnitude
															v84 = flag6
														end
													end
												end
											end
										end

										continue
									end
								end

								return v84
							end
						end

						return nil
					end

					local function fn58(arg)
						if Workspace:FindFirstChild("Map") then
							local trash = Workspace.Map:FindFirstChild("Trash")

							if trash then
								local tbl29 = {}
								local children = trash:GetChildren()
								t_1 = 1

								for i = 1, #children do
									local v83 = children[i]

									if not arg[v83] then
										if v83:GetAttribute("Broken") ~= true then
											v39.insert(tbl29, v83)
										end
									end
								end

								t_1 = t_0
								if #tbl29 ~= 0 then
									return tbl29[v38.random(1, #tbl29)]
								end
							end
						end

						return nil
					end

					local function fn59()
						local connection11 = RunService.RenderStepped:Connect(fn14("Misc / Defense RenderStepped @5014", function(...) end))
						return function()
							connection11:Disconnect()
						end
					end

					local function fn60(arg)
						if arg then
							return (arg:FindFirstChild("Trash Can"))
						end
						return arg
					end

					local function fn61()
						local state = 1
						local character, humanoidRootPart, v83, currentCamera, humanoidRootPart2, cFrame, tbl29

						while true do
							if state == 1 then
								character = localPlayer.Character

								if character then
									humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
									v83 = fn55()
									currentCamera = Workspace.CurrentCamera

									if humanoidRootPart and v83 and currentCamera then
										local v85 = fn57()

										if v85 then
											humanoidRootPart2 = v85:FindFirstChild("HumanoidRootPart")

											if not humanoidRootPart2 then
												return false
											else
												cFrame = humanoidRootPart.CFrame

												if fn60(character) then
													state = 2
												else
													tbl29 = {}
													t_1 = 1
													N_1 = 5
													e_1 = 1 - t_1
													e_1 = e_1 + t_1

													if t_1 <= 0 then
														if e_1 >= N_1 then
															v84 = e_1
															state = 3
														else
															state = 4
														end
													elseif e_1 <= N_1 then
														v84 = e_1
														state = 3
													else
														state = 4
													end
												end
											end
										else
											return false
										end
									else
										return false
									end
								else
									fn55()
									return false
								end
							elseif state == 2 then
								local v85 = fn60(character)
								if not v85 then
									humanoidRootPart.CFrame = cFrame
									return false
								end
								local attribute = v85:GetAttribute("HalloweenEvent")

								local function fn62()
									return humanoidRootPart2.Position
								end

								local v86 = fn59()

								local trashDistance = misc.TrashDistance
								local n66, v87, unit, v88, flag6, n67, fn63, vector

								if trashDistance then
									n66 = trashDistance
								else
									n66 = 12
								end
								v87 = v43.new(cFrame.Position.X - humanoidRootPart2.Position.X, 0, cFrame.Position.Z - humanoidRootPart2.Position.Z)

								if v87.Magnitude > 0.1 then
									unit = v87.Unit

									if unit then
										v88 = unit
										flag6 = false

										fn63 = function()
											local position = humanoidRootPart2.Position
											if misc.TrashBelow then
												return v45.lookAt(position - v43.new(0, n66, 0), position, Vector3.new(0, 0, -1))
											end
											local n68 = position + v88 * n66
											return v45.lookAt(n68, v43.new(position.X, n68.Y, position.Z))
										end
									else
										vector = Vector3.new(1, 0, 0)
										flag6 = false

										fn63 = function()
											local position = humanoidRootPart2.Position
											if misc.TrashBelow then
												return v45.lookAt(position - v43.new(0, n66, 0), position, Vector3.new(0, 0, -1))
											end
											local n68 = position + vector * n66
											return v45.lookAt(n68, v43.new(position.X, n68.Y, position.Z))
										end
									end
								else
									vector = Vector3.new(1, 0, 0)
									flag6 = false

									fn63 = function()
										local position = humanoidRootPart2.Position
										if misc.TrashBelow then
											return v45.lookAt(position - v43.new(0, n66, 0), position, Vector3.new(0, 0, -1))
										end
										local n68 = position + vector * n66
										return v45.lookAt(n68, v43.new(position.X, n68.Y, position.Z))
									end
								end

								local function fn64()
									if flag6 then
										if humanoidRootPart.Parent then
											if humanoidRootPart2.Parent then
												humanoidRootPart.CFrame = fn63()
												humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
												humanoidRootPart.AssemblyAngularVelocity = Vector3.zero
												return
											end
										end
									end
								end

								local connection11 = RunService.Heartbeat:Connect(fn14())
								t_1 = 1
								N_1 = 2
								e_1 = 1 - t_1
								local flag7 = false

								for i = 1, 2 do
									if humanoidRootPart2.Parent then
										if humanoidRootPart.Parent then
											flag6 = true
											humanoidRootPart.CFrame = fn63()
											v42.wait(0.1)
											fn56(v83, v45.lookAt(currentCamera.CFrame.Position, humanoidRootPart2.Position))
											local v89 = v41.clock()

											while v41.clock() - v89 < 1.5 do
												if v85.Parent == character then
													v42.wait(0.03)
													continue
												end
												break
											end

											if v85.Parent ~= character then
												flag7 = true
												break
											else
												continue
											end
										end
									end

									break
								end

								e_1 = e_0
								N_1 = N_0
								t_1 = t_0
								m_1 = m_0
								v86()
								v42.wait(0.1)
								connection11:Disconnect()
								humanoidRootPart.CFrame = cFrame

								if flag7 then
									local v89 = v63
									local notify = v63.Notify
									local tbl30 = { Title = "Auto Trash Can" }
									local str4

									if attribute then
										str4 = " (" .. v55(attribute) .. ")"
									else
										str4 = ""
									end
									tbl30.Content = "Threw a can" .. str4 .. "."
									tbl30.Type = "success"
									tbl30.Duration = 1
									notify(v89, tbl30)
								end
								return flag7
							elseif state == 3 then
								while true do
									local v85 = fn58(tbl29)

									if v85 then
										tbl29[v85] = true
										local position = v85:GetPivot().Position
										local v86 = v43.new(cFrame.Position.X - position.X, 0, cFrame.Position.Z - position.Z)
										local unit, n64, n65, fn62, v87, v88

										if v86.Magnitude > 0.1 then
											unit = v86.Unit

											if not unit then
												unit = Vector3.new(1, 0, 0)
											end
										else
											unit = Vector3.new(1, 0, 0)
										end
										n64 = position + unit * 1.2

										fn62 = function()
											return position
										end

										v87 = fn59()
										humanoidRootPart.CFrame = v45.lookAt(n64, v43.new(position.X, n64.Y, position.Z))
										v42.wait(0.15)
										t_2 = 1

										for i = 1, 3 do
											humanoidRootPart.CFrame = v45.lookAt(humanoidRootPart.Position, v43.new(position.X, humanoidRootPart.Position.Y, position.Z))
											fn56(v83, v45.lookAt(currentCamera.CFrame.Position, position))
											v88 = v41.clock()

											while v41.clock() - v88 < 0.5 do
												if not fn60(character) then
													v42.wait(0.03)
													continue
												end
												break
											end

											if not fn60(character) then
												continue
											end
											break
										end

										t_2 = t_1
										v87()

										if fn60(character) then
											break
										else
											e_1 = e_1 + t_1

											if t_1 <= 0 then
												if e_1 >= N_1 then
													v84 = e_1
												else
													break
												end
											elseif e_1 <= N_1 then
												v84 = e_1
											else
												break
											end
										end
									else
										break
									end
								end

								state = 4
							elseif state == 4 then
								e_1 = e_0
								N_1 = N_0
								t_1 = t_0
								m_1 = m_0
								v42.wait(0.1)
								state = 2
							end
						end
					end

					local function fn62()
						if flag5 then
							return
						end
						flag5 = true

						v42.spawn(function()
							local v83, v84 = v57(fn61)

							if not v83 then
								v58("[AutoTrashCan] " .. v55(v84))
							end

							flag5 = false
						end)
					end

					local function fn63()
						if flag5 then
							return
						end
						flag5 = true

						v42.spawn(function()
							while misc.TrashEnabled do
								while ragdollPaused() do
									if misc.TrashEnabled then
										v42.wait(0.2)
										continue
									end
									break
								end

								if misc.TrashEnabled then
									local v83, v84 = v57(fn61)

									if not v83 then
										v58("[AutoTrashCan] " .. v55(v84))
									end

									local wait_2 = v42.wait
									local n64

									if v83 then
										if v84 then
											n64 = 0.3
										else
											n64 = 1
										end
									else
										n64 = 1
										wait_2(n64)
										continue
									end

									wait_2(n64)
									continue
								end

								break
							end

							flag5 = false
						end)
					end

					local function fn64()
						local tbl29 = { "Closest" }
						local players2 = Players:GetPlayers()
						t_1 = 1

						for i = 1, #players2 do
							local v83 = players2[i]

							if v83 ~= localPlayer then
								v39.insert(tbl29, v83.Name)
							end
						end

						v39.sort(tbl29, function(arg, arg2)
							if arg ~= "Closest" then
								if arg2 ~= "Closest" then
									return arg < arg2
								end
								return false
							end

							return true
						end)

						return tbl29
					end

					local function fn65()
						if v82 then
							if v82.SetValues then
								v57(function()
									v82:SetValues(fn64())
								end)

								return
							end
						end
					end

					Players.PlayerAdded:Connect(fn65)

					Players.PlayerRemoving:Connect(function()
						v42.defer(fn65)
					end)

					tbl24.AutoL:AddSection("Auto Trash Can")

					local v83 = tbl23.Toggle(tbl24.AutoL, {
						Group = "Misc",
						Field = "TrashEnabled",
						Title = "Auto Trash Can",
						Tip = "Repeats until switched off: grabs a random trash can from the map, then throws it at the target.",
						OnChange = function(arg)
							if arg then
								fn63()
								return
							end
						end,
					})

					tbl23.Key(tbl24.AutoL, {
						Group = "Misc",
						Field = "TrashKey",
						Title = "Toggle Key",
						Tip = tbl22.Key .. " Turns Auto Trash Can on and off.",
					})

					v82 = tbl23.Dropdown(tbl24.AutoL, {
						Group = "Misc",
						Field = "TrashTarget",
						Title = "Target",
						Values = fn64(),
						Dynamic = true,
						Tip = "Closest = nearest player. Or pick a specific player.",
					})

					tbl23.Toggle(tbl24.AutoL, {
						Group = "Misc",
						Field = "TrashBelow",
						Title = "Throw From Below",
						Tip = "Throws from under the target, looking up, instead of from the side.",
					})

					tbl23.Slider(tbl24.AutoL, {
						Group = "Misc",
						Field = "TrashDistance",
						Title = "Throw Distance (studs)",
						Min = 4,
						Max = 60,
						Tip = "How far from the target you throw from (below them if Throw From Below is on).",
					})

					tbl24.AutoL:AddButton({
						Title = "Throw Once",
						Tooltip = "Does a single grab-and-throw now, without turning the loop on.",
						Callback = function()
							fn62()
						end,
					})

					tbl23.OnBind("Misc", "TrashKey", function()
						if v83 then
							v83:Set(not misc.TrashEnabled)
							return
						end
					end, true)

					tbl23.OnBind("Misc", "SpeedKey", function()
						if v81 then
							v81:Set(not misc.SpeedEnabled)
							return
						end
					end, true)

					local function fn66(arg)
						local tbl29 = { arg }
						local players2 = Players:GetPlayers()
						t_1 = 1

						for i = 1, #players2 do
							if players2[i] ~= localPlayer then
								tbl29[#tbl29 + 1] = players2[i].Name
							end
						end

						v39.sort(tbl29, function(arg2, arg3)
							if arg2 ~= arg then
								if arg3 ~= arg then
									return arg2 < arg3
								end
								return false
							end

							return true
						end)

						return tbl29
					end

					local function fn67(arg, arg2)
						if arg then
							if arg ~= "Closest" then
								local v84 = Players:FindFirstChild(arg)

								if v84 then
									local character = v84.Character

									if character then
										if character:FindFirstChild("HumanoidRootPart") then
											return character
										end
									end
								end

								return nil
							end
						end

						if localPlayer.Character then
							local humanoidRootPart = localPlayer.Character:FindFirstChild("HumanoidRootPart")

							if humanoidRootPart then
								local players2 = Players:GetPlayers()
								local v84 = nil
								local v85 = nil
								t_1 = 1

								for i = 1, #players2 do
									local v86 = players2[i]
									local flag6 = v86 ~= localPlayer

									if flag6 then
										flag6 = v86.Character

										if flag6 then
											local humanoidRootPart2 = flag6:FindFirstChild("HumanoidRootPart")
											local humanoid = flag6:FindFirstChildOfClass("Humanoid")

											if humanoidRootPart2 then
												if humanoid then
													if humanoid.Health > 0 then
														local magnitude = (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude

														if arg2 then
															if not (magnitude <= arg2) then
																continue
															end
														end

														if not v84 or magnitude < v84 then
															v84 = magnitude
															v85 = flag6
														end
													end
												end
											end
										end

										continue
									end
								end

								return v85
							end
						end

						return nil
					end

					local v84 = nil

					local tbl29 = {
						conn = nil,
						camBound = false,
						t = 0,
						az = 0,
						el = 0,
						dir = 1,
						dirCur = 1,
						nextFlip = 0,
						hist = { root = nil, pos = nil, t = 0, vel = Vector3.zero },
						smooth = nil,
						floor = { t = -1, y = nil },
						blink = { t = 0, off = nil },
						ph = {},
						curTarget = nil,
						camDir = nil,
						camPos = nil,
						camAim = nil,
						yaw = { root = nil, y = nil, t = 0, w = 0 },
						dodgeUntil = 0,
						animPoll = 0,
						attackSeen = false,
						lastM1 = 0,
					}

					local str4 = "ByteSenseOrbitCam_" .. v55(localPlayer.UserId)
					local v85 = Random.new()
					local raycastParams = RaycastParams.new()
					raycastParams.FilterType = v49.RaycastFilterType.Exclude

					local function fn68()
						t_1 = 1

						for i = 1, 9 do
							tbl29.ph[i] = v85:NextNumber(0, 6.2831853071795862)
						end
					end

					fn68()

					local function fn69(arg, arg2)
						local ph = tbl29.ph
						return v38.sin(arg + ph[arg2]) * 0.5 + v38.sin(arg * 2.3 + ph[arg2 + 1]) * 0.3 + v38.sin(arg * 4.7 + ph[arg2 + 2]) * 0.2
					end

					local function fn70()
						local orbitTarget = misc.OrbitTarget
						local v86

						if orbitTarget then
							if orbitTarget == "Closest" then
								if TargetLock.active() then
									v86 = TargetLock.get()

									if v86 then
										if v86:FindFirstChild("HumanoidRootPart") then
											return v86
										end
									end
								end
							end
						elseif TargetLock.active() then
							v86 = TargetLock.get()

							if v86 then
								if v86:FindFirstChild("HumanoidRootPart") then
									return v86
								end
							end
						end

						return fn67(misc.OrbitTarget)
					end

					local function fn71(root, t)
						local hist = tbl29.hist

						if hist.root == root then
							if hist.pos then
								local n65 = t - hist.t

								if n65 >= 0.011111111111111112 then
									local n66 = (root.Position - hist.pos) / n65

									if n66.Magnitude > 300 then
										n66 = Vector3.zero
									end

									hist.vel = hist.vel:Lerp(n66, v38.clamp(n65 * 14, 0.1, 1))
									hist.pos = root.Position
									hist.t = t
								end

								return hist.vel
							end
						end

						local position = root.Position
						hist.root = root
						hist.pos = position
						hist.t = t
						hist.vel = Vector3.zero
						return hist.vel
					end

					local function fn72()
						local orbitLead = misc.OrbitLead or 0.1

						if misc.OrbitPing then
							local v86, v87 = v57(function()
								return localPlayer:GetNetworkPing()
							end)

							if v86 then
								if v53(v87) == "number" then
									return orbitLead + v38.clamp(v87, 0, 0.4)
								end
							end
						end

						return orbitLead
					end

					local function fn73(arg, arg2)
						local v86 = arg
						local v87 = arg2
						local lookVector = v86.CFrame.LookVector
						local v88 = v38.atan2(lookVector.X, lookVector.Z)
						local yaw = tbl29.yaw

						if yaw.root == v86 then
							if yaw.y then
								local n67 = v87 - yaw.t

								if n67 >= 0.0083333333333333332 then
									yaw.w = yaw.w + (v38.clamp(((v88 - yaw.y + 3.1415926535897931) % 6.2831853071795862 - 3.1415926535897931) / n67, -40, 40) - yaw.w) * v38.clamp(n67 * 10, 0.1, 1)
									yaw.y = v88
									yaw.t = v87
									return
								end

								return
							end
						end

						yaw.root = v86
						yaw.y = v88
						yaw.t = v87
						yaw.w = 0
					end

					local function fn74(arg, arg2, arg3)
						local v86 = arg2
						local v87 = arg3

						local n67 = arg.Position - v86.Position
						local v88 = v43.new(n67.X, 0, n67.Z)
						local magnitude = v88.Magnitude
						if magnitude < 2 or magnitude > 30 then
							return nil
						end
						local vel = tbl29.hist.vel
						local unit = v88.Unit
						local v89 = v43.new(-unit.Z, 0, unit.X)
						local v90 = vel:Dot(v89)
						local v91 = vel:Dot(unit)

						if v38.abs(v90) < 8 or v38.abs(v90) < 2 * v38.abs(v91) then
							return nil
						end
						local n69 = v38.atan2(v88.Z, v88.X) + v90 / magnitude * v87
						local n70 = n67.Y + vel.Y * v87
						return v86.Position + v43.new(v38.cos(n69) * magnitude, n70, v38.sin(n69) * magnitude)
					end

					local function fn75(arg, arg2, arg3, arg4)
						local v86 = arg
						local v87 = arg2
						local v88 = arg3
						local v89 = arg4
						local position = v86.Position
						fn71(v86, v87)
						fn73(v86, v87)

						if misc.OrbitPredict then
							local v90 = fn72()
							local n68

							if misc.OrbitCircularPredict and v89 then
								local v91 = fn74(v86, v89, v90)

								if v91 then
									position = v91
								else
									n68 = tbl29.hist.vel * v90

									if n68.Magnitude > 12 then
										n68 = n68.Unit * 12
									end

									position += n68
								end
							else
								n68 = tbl29.hist.vel * v90

								if n68.Magnitude > 12 then
									n68 = n68.Unit * 12
								end

								position += n68
							end
						end

						local v90 = v38.clamp(misc.OrbitSmoothTarget or 0, 0, 0.95)

						if v90 > 0 and tbl29.smooth and (tbl29.smooth - position).Magnitude < 30 then
							tbl29.smooth = tbl29.smooth:Lerp(position, 1 - v90 ^ (v88 * 60))
						else
							tbl29.smooth = position
						end

						return tbl29.smooth
					end

					local function fn76(arg, arg2, arg3)
						local v86 = arg
						local v87 = arg2
						local v88 = arg3
						if not (v87 - tbl29.floor.t < 0.1) then
							tbl29.floor.t = v87
							local filterDescendantsInstances = {}

							if localPlayer.Character then
								filterDescendantsInstances[#filterDescendantsInstances + 1] = localPlayer.Character

								if v88 then
									local n67 = #filterDescendantsInstances + 1
									filterDescendantsInstances[n67] = v88
								end
							elseif v88 then
								filterDescendantsInstances[#filterDescendantsInstances + 1] = v88
							end

							local live = Workspace:FindFirstChild("Live")

							if live then
								filterDescendantsInstances[#filterDescendantsInstances + 1] = live
							end

							raycastParams.FilterDescendantsInstances = filterDescendantsInstances
							local hit = Workspace:Raycast(v86 + Vector3.new(0, 4, 0), Vector3.new(0, -80, 0), raycastParams)
							local floor = tbl29.floor
							local y

							if hit then
								y = hit.Position.Y or nil
							else
								y = nil
								floor.y = y
								return tbl29.floor.y
							end

							floor.y = y
						end
						return tbl29.floor.y
					end

					local function fn77(arg, arg2)
						if misc.OrbitAvoidFront then
							local lookVector = arg.CFrame.LookVector
							local v86 = v43.new(lookVector.X, 0, lookVector.Z)
							local new = v43.new
							local x = arg2.X

							if v86 then
								local v87 = new(x, 0, arg2.Z)
								if not (v86.Magnitude < 0.001 or v87.Magnitude < 0.001) then
									local v88 = v86.Unit:Dot(v87.Unit)
									if v88 > 0.5 then
										return 1 + (v88 - 0.5) * 2 * ((misc.OrbitFrontBoost or 2.5) - 1)
									end
									return 1
								end
							end
						end

						return 1
					end

					local function fn78(arg, arg2)
						local v86 = arg
						local v87 = arg2

						if misc.OrbitReverse then
							if tbl29.nextFlip <= v86 then
								tbl29.dir = -tbl29.dir
								local orbitReverseMin = misc.OrbitReverseMin or 0.6
								local orbitReverseMax = misc.OrbitReverseMax or 1.8

								if not (orbitReverseMax < orbitReverseMin) then
									local v88 = orbitReverseMax
									orbitReverseMax = orbitReverseMin
									orbitReverseMin = v88
								end

								tbl29.nextFlip = v86 + v85:NextNumber(orbitReverseMax, v38.max(orbitReverseMin, orbitReverseMax + 0.05))
							end
						else
							tbl29.dir = 1
						end

						tbl29.dirCur = tbl29.dirCur + (tbl29.dir - tbl29.dirCur) * v38.clamp(v87 * 14, 0, 1)
						return tbl29.dirCur
					end

					local function fn79(arg, arg2)
						local v86 = arg
						local v87 = arg2
						local lookVector = v86.CFrame.LookVector
						local v88 = v43.new(-lookVector.X, 0, -lookVector.Z)
						if v88.Magnitude < 0.001 then
							return v87
						end
						local unit = v88.Unit

						if misc.OrbitTurnPredict then
							if tbl29.yaw.root == v86 then
								local n69 = -tbl29.yaw.w * fn72()
								local v89 = v38.cos(n69)
								local v90 = v38.sin(n69)
								unit = v43.new(unit.X * v89 - unit.Z * v90, 0, unit.X * v90 + unit.Z * v89)
							end

							return unit
						end

						return unit
					end

					local function fn80(arg, arg2)
						local lookVector = arg.CFrame.LookVector
						local v86 = v43.new(lookVector.X, 0, lookVector.Z)
						local n66 = arg2 - arg.Position
						local v87 = v43.new(n66.X, 0, n66.Z)
						if v86.Magnitude < 0.001 or v87.Magnitude < 0.001 then
							return false
						end
						return v86.Unit:Dot(v87.Unit) >= v38.cos(v38.rad(misc.OrbitFacedAngle or 35))
					end

					local function fn81(arg, arg2, arg3, arg4)
						local v86 = arg
						local v87 = arg2
						local v88 = arg3
						local v89 = arg4
						local orbitSpeed = misc.OrbitSpeed or 3
						local orbitRadius = misc.OrbitRadius or 8
						local orbitHeight = misc.OrbitHeight or 0
						local orbitVertRange = misc.OrbitVertRange or 6
						local orbitRadiusMin = misc.OrbitRadiusMin or 5
						local orbitRadiusMax = misc.OrbitRadiusMax
						local v90

						if not orbitRadiusMax then
							orbitRadiusMax = 10
						end
						if not (orbitRadiusMax < orbitRadiusMin) then
							v90 = orbitRadiusMax
							orbitRadiusMax = orbitRadiusMin
							orbitRadiusMin = v90
						end

						local v91 = fn78(v88, v87)
						tbl29.t = tbl29.t + v87
						local t = tbl29.t

						local sin = v38.sin
						local az = tbl29.az
						local v92 = v43.new(v38.cos(tbl29.az), 0, sin(az))

						if v86 ~= "Behind Lock" then
							if v86 ~= "Under Lock" then
								if v86 ~= "Above Lock" then
									if v86 ~= "Flat" then
										if v86 ~= "Sphere 360" then
											if v86 ~= "Figure 8" then
												if v86 ~= "Blink" then
													tbl29.az = tbl29.az + orbitSpeed * v91 * (1 + 0.45 * fn69(t * 0.9, 1)) * fn77(v89, v92) * v87
													local n71 = (orbitRadiusMax + orbitRadiusMin) / 2 + (orbitRadiusMin - orbitRadiusMax) / 2 * fn69(t * 0.7, 4)
													local n72 = orbitHeight + orbitVertRange * fn69(t * (misc.OrbitVertSpeed or 2.5) * 0.4, 7)
													return v43.new(v38.cos(tbl29.az) * n71, n72, v38.sin(tbl29.az) * n71)
												end

												local max = v38.max
												local orbitBlinkRate = misc.OrbitBlinkRate

												local v94 = max(orbitBlinkRate or 10, 1)
												local v95, v96, v97

												if not tbl29.blink.off or 1 / v94 <= v88 - tbl29.blink.t then
													tbl29.blink.t = v88
													v95 = nil
													t_1 = 1

													for i = 1, 6 do
														v96 = v85:NextNumber(0, 6.2831853071795862)
														v97 = v85:NextNumber(orbitRadiusMax, orbitRadiusMin)
														v95 = v43.new(v38.cos(v96) * v97, orbitHeight + v85:NextNumber(-0.3, 1) * orbitVertRange, v38.sin(v96) * v97)
														if not (fn77(v89, v95) <= 1.01) then
															continue
														end
														break
													end

													t_1 = t_0
													tbl29.blink.off = v95
												end

												return tbl29.blink.off
											end

											tbl29.az = tbl29.az + orbitSpeed * v91 * v87
											tbl29.el = tbl29.el + 0.35 * v87
											local n70 = v38.cos(tbl29.az) * orbitRadius
											local n71 = v38.sin(2 * tbl29.az) * orbitRadius * 0.6
											local v93 = v38.cos(tbl29.el)
											local v94 = v38.sin(tbl29.el)
											return v43.new(n70 * v93 - n71 * v94, orbitHeight + fn69(t * 0.8, 7) * orbitVertRange * 0.5, n70 * v94 + n71 * v93)
										end

										tbl29.az = tbl29.az + orbitSpeed * v91 * fn77(v89, v92) * v87
										local v93 = tbl29

										local el = v93.el
										v93.el = el + (misc.OrbitVertSpeed or 2.5) * v87
										local v94 = v38.cos(tbl29.el)
										return v43.new(v94 * v38.cos(tbl29.az) * orbitRadius, v38.sin(tbl29.el) * orbitRadius + orbitHeight, v94 * v38.sin(tbl29.az) * orbitRadius)
									end

									tbl29.az = tbl29.az + orbitSpeed * v91 * fn77(v89, v92) * v87
									return v43.new(v38.cos(tbl29.az) * orbitRadius, orbitHeight, v38.sin(tbl29.az) * orbitRadius)
								end
							end

							local orbitLockDist = misc.OrbitLockDist or 4
							tbl29.az = tbl29.az + orbitSpeed * v91 * v87
							local n70 = v38.min(orbitRadiusMax, 3) * 0.5

							if v86 == "Under Lock" then
								orbitLockDist = -orbitLockDist or orbitLockDist
							end

							return v43.new(v38.cos(tbl29.az) * n70, orbitLockDist + orbitHeight, v38.sin(tbl29.az) * n70)
						end

						local v93 = fn79(v89, v43.new(-v92.X, 0, -v92.Z))
						local rad = v38.rad
						local orbitBackSide = misc.OrbitBackSide or 0
						local orbitBackWobble = misc.OrbitBackWobble

						local v94 = rad(orbitBackSide + (orbitBackWobble or 35) * fn69(t * (1 + orbitSpeed * 0.15), 1))
						local v95 = v38.cos(v94)
						local v96 = v38.sin(v94)
						local v97 = v43.new(v93.X * v95 - v93.Z * v96, 0, v93.X * v96 + v93.Z * v95)
						local n71 = (orbitRadiusMax + orbitRadiusMin) / 2 + (orbitRadiusMin - orbitRadiusMax) / 2 * fn69(t * 0.7, 4)
						tbl29.az = v38.atan2(v97.Z, v97.X)
						local n72 = v97.X * n71
						local n73 = v97.Z * n71
						return v43.new(n72, orbitHeight + orbitVertRange * 0.3 * fn69(t * 0.9, 7), n73)
					end

					local function fn82(arg)
						local orbitFaceLead = misc.OrbitFaceLead or 0.05

						if misc.OrbitPing then
							local v86, v87 = v57(function()
								return localPlayer:GetNetworkPing()
							end)

							if v86 then
								if v53(v87) == "number" then
									orbitFaceLead += v38.clamp(v87, 0, 0.4)
								end
							end
						end

						local vector

						if tbl29.hist.root ~= arg then
							vector = Vector3.zero
						else
							vector = tbl29.hist.vel or Vector3.zero
						end

						local n66 = vector * orbitFaceLead

						if n66.Magnitude > 8 then
							n66 = n66.Unit * 8
						end

						return arg.Position + n66
					end

					local function fn83(arg, arg2, arg3)
						local v87 = fn82(arg2)
						local orbitFace = misc.OrbitFace

						if orbitFace then
							if orbitFace == "Full 3D" then
								local n66 = v87 - arg

								if n66.Magnitude > 0.1 then
									if v38.abs(n66.Unit.Y) < 0.95 then
										return v45.lookAt(arg, v87).Rotation
									end
								end
							end
						end

						local v88 = v43.new(v87.X, arg.Y, v87.Z)
						if (v88 - arg).Magnitude < 0.1 then
							return arg3.CFrame.Rotation
						end
						return v45.lookAt(arg, v88).Rotation
					end

					local function fn84(...) end
					local function fn85(...) end

					local function fn86()
						local character = localPlayer.Character
						if character then
							return (character:FindFirstChildOfClass("Humanoid"))
						end
						return character
					end

					local function fn87(arg)
						local v86 = arg
						local currentCamera = Workspace.CurrentCamera

						if currentCamera then
							local orbitCamera = misc.OrbitCamera or "Off"
							local curTarget = tbl29.curTarget
							local humanoidRootPart = curTarget and curTarget:FindFirstChild("HumanoidRootPart")

							local v87 = fn86()

							if humanoidRootPart then
								if orbitCamera ~= "Spectate" then
									if v87 then
										if currentCamera.CameraSubject ~= v87 then
											currentCamera.CameraSubject = v87
										end
									end

									local camAim = humanoidRootPart.Position + Vector3.new(0, 1.5, 0)
									local v88 = v38.clamp(misc.OrbitCamSmooth or 0.3, 0, 0.95)

									local n70 = 1 - v88 ^ (v86 * 60)

									if orbitCamera ~= "Lock On" then
										if orbitCamera ~= "Cinematic" then
											return
										end
										local n71

										if localPlayer.Character then
											local humanoidRootPart2 = localPlayer.Character:FindFirstChild("HumanoidRootPart")

											if humanoidRootPart2 then
												n71 = humanoidRootPart2.Position - humanoidRootPart.Position or -currentCamera.CFrame.LookVector
											else
												n71 = -currentCamera.CFrame.LookVector
											end
										else
											n71 = -currentCamera.CFrame.LookVector
										end

										local vector = v43.new(n71.X, 0, n71.Z)

										if vector.Magnitude < 0.1 then
											vector = Vector3.new(0, 0, 1)
										end

										local unit = vector.Unit
										local v89 = tbl29
										local v90

										if tbl29.camDir then
											v90 = tbl29.camDir:Lerp(unit, v38.clamp(v86 * 2, 0, 1)) or unit
										else
											v90 = unit
										end

										v89.camDir = v90

										if tbl29.camDir.Magnitude < 0.05 then
											tbl29.camDir = unit
										end

										local n73 = humanoidRootPart.Position + tbl29.camDir.Unit * (misc.OrbitCamDist or 14)
										local new = v43.new
										local camPos = n73 + new(0, misc.OrbitCamHeight or 4, 0)
										local v92 = tbl29

										if tbl29.camPos then
											camPos = tbl29.camPos:Lerp(camPos, n70) or camPos
										end

										v92.camPos = camPos
										local v93 = tbl29

										if tbl29.camAim then
											camAim = tbl29.camAim:Lerp(camAim, n70) or camAim
										end

										v93.camAim = camAim
										currentCamera.CFrame = v45.lookAt(tbl29.camPos, tbl29.camAim)
										return
									end

									local v89 = tbl29

									if tbl29.camAim then
										camAim = tbl29.camAim:Lerp(camAim, n70) or camAim
									end

									v89.camAim = camAim
									local position = currentCamera.CFrame.Position
									local n71 = tbl29.camAim - position
									local vector

									if n71.Magnitude > 0 then
										if v38.abs(n71.Unit.Y) > 0.98 then
											vector = Vector3.new(0, 0, -1)
										else
											vector = Vector3.new(0, 1, 0)
										end
									else
										vector = Vector3.new(0, 1, 0)
										currentCamera.CFrame = v45.lookAt(position, tbl29.camAim, vector)
										return
									end

									currentCamera.CFrame = v45.lookAt(position, tbl29.camAim, vector)
									return
								end

								local humanoid = curTarget:FindFirstChildOfClass("Humanoid")

								if humanoid then
									if currentCamera.CameraSubject ~= humanoid then
										currentCamera.CameraSubject = humanoid
										return
									end
									return
								end

								return
							end

							if v87 then
								if currentCamera.CameraSubject ~= v87 then
									currentCamera.CameraSubject = v87
									return
								end
								return
							end

							return
						end
					end

					local function fn88()
						if tbl29.camBound then
							v57(function()
								RunService:UnbindFromRenderStep(str4)
							end)

							tbl29.camBound = false
						end

						local currentCamera = Workspace.CurrentCamera
						local v86 = fn86()

						if currentCamera then
							if v86 then
								if currentCamera.CameraSubject ~= v86 then
									currentCamera.CameraSubject = v86
								end
							end
						end

						local v87 = tbl29
						local v88 = tbl29
						tbl29.camDir = nil
						v87.camPos = nil
						v88.camAim = nil
					end

					local function fn89()
						if tbl29.camBound then
							return
						end
						tbl29.camBound = true
						RunService:BindToRenderStep(str4, v49.RenderPriority.Camera.Value + 2, fn14("Orbit Camera", function(...) end))
					end

					local function fn90()
						if tbl29.arHum then
							if tbl29.arHum.Parent then
								tbl29.arHum.AutoRotate = true
							end
						end

						tbl29.arHum = nil
					end

					localPlayer.CharacterAdded:Connect(function()
						tbl29.arHum = nil
					end)

					local function fn91()
						if tbl29.conn then
							tbl29.conn:Disconnect()
							tbl29.conn = nil
						end

						if tbl29.conn2 then
							tbl29.conn2:Disconnect()
							tbl29.conn2 = nil
						end

						if misc.OrbitEnabled then
							fn68()
							local v86 = tbl29
							local blink = tbl29.blink

							tbl29.hist.root = nil
							v86.smooth = nil
							blink.off = nil
							local v87 = tbl29
							local v88 = tbl29
							tbl29.yaw.root = nil
							v87.dodgeUntil = 0
							v88.attackSeen = false
							tbl29.nextFlip = v41.clock() + v85:NextNumber(0.6, 1.4)
							local humanoidRootPart = localPlayer.Character and localPlayer.Character:FindFirstChild("HumanoidRootPart")
							local humanoidRootPart2 = fn70()

							if humanoidRootPart2 then
								humanoidRootPart2 = humanoidRootPart2:FindFirstChild("HumanoidRootPart")

								if humanoidRootPart then
									if humanoidRootPart2 then
										local n70 = humanoidRootPart.Position - humanoidRootPart2.Position
										tbl29.az = v38.atan2(n70.Z, n70.X)
									end
								end
							end

							tbl29.conn = RunService.PreSimulation:Connect(fn14())
							tbl29.conn2 = RunService.PostSimulation:Connect(fn14())
							local orbitCamera = misc.OrbitCamera

							if orbitCamera then
								if orbitCamera ~= "Off" then
									fn89()
									return
								end
								fn88()
								return
							end

							fn88()
							return
						end

						fn88()
						fn90()
					end

					local v86 = fn91
					v39.insert(tbl20, v86)

					local function fn92()
						local tbl30 = {}
						local tbl31 = {}

						local function fn93(arg2)
							if arg2 then
								local children = arg2:GetChildren()
								t_1 = 1

								for i = 1, #children do
									local v87 = children[i]

									if v87:IsA("Tool") then
										if v87:GetAttribute("Skill") then
											if not tbl31[v87.Name] then
												tbl31[v87.Name] = true
												tbl30[#tbl30 + 1] = v87.Name
											end
										end
									end
								end

								return 350111341
							end

							return 350111341
						end

						fn93(localPlayer:FindFirstChildOfClass("Backpack"))
						fn93(localPlayer.Character)
						if #tbl30 == 0 then
							tbl30[1] = "None"
						end
						return tbl30
					end

					local flag6 = false

					local function fn93()
						if flag6 then
							return
						end
						flag6 = true

						v42.delay(0.3, function()
							flag6 = false

							if v84 then
								if v84.SetValues then
									v57(function()
										v84:SetValues(fn92())
									end)

									return
								end
							end
						end)
					end

					local function fn94()
						local backpack = localPlayer:WaitForChild("Backpack", 10)

						if backpack then
							backpack.ChildAdded:Connect(fn93)
							backpack.ChildRemoved:Connect(fn93)
							fn93()
							return
						end
					end

					v42.spawn(fn94)

					localPlayer.CharacterAdded:Connect(function()
						v42.wait(1)
						fn94()
					end)

					local n66 = 0

					local function fn95()
						local autoSkillName = misc.AutoSkillName

						if misc.AutoSkillEnabled then
							if autoSkillName then
								if autoSkillName ~= "" then
									if autoSkillName ~= "None" then
										if not (v41.clock() - n66 < (misc.AutoSkillDelay or 1)) then
											local character = localPlayer.Character

											if character then
												local humanoid = character:FindFirstChildOfClass("Humanoid")

												if humanoid then
													if humanoid.Health > 0 then
														local backpack = localPlayer:FindFirstChildOfClass("Backpack")

														if backpack then
															local v87 = backpack:FindFirstChild(autoSkillName)

															if v87 then
																local Closest = fn67("Closest", misc.AutoSkillRange or 40)

																if Closest then
																	local humanoidRootPart = Closest:FindFirstChild("HumanoidRootPart")

																	if humanoidRootPart then
																		n66 = v41.clock()
																		local delay, n70, fn96, v88

																		if misc.AutoSkillAim then
																			local function fn97()
																				return humanoidRootPart.Position
																			end

																			local v89 = fn59()

																			if v89 then
																				local v90 = v89
																				humanoid:EquipTool(v87)
																				delay = v42.delay

																				fn96 = function()
																					v90()
																				end
																			else
																				v88 = nil
																				humanoid:EquipTool(v87)
																				delay = v42.delay

																				fn96 = function()
																					if v88 then
																						v88()
																						return
																					end
																				end
																			end
																		else
																			v88 = nil
																			humanoid:EquipTool(v87)
																			delay = v42.delay

																			fn96 = function()
																				if v88 then
																					v88()
																					return
																				end
																			end

																			delay(0.6, fn96)
																			return
																		end

																		delay(0.6, fn96)
																		return
																	end
																end

																return
															end
														end

														return
													end

													return
												end
											end

											return
										end
									end

									return
								end

								return
							end

							return
						end
					end

					local heartbeat2 = RunService.Heartbeat
					local v87 = heartbeat2
					local connect2 = heartbeat2.Connect

					connect2(v87, fn14("Misc / Defense Heartbeat @5314", function(arg)
					end))

					tbl24.MoveR:AddSection("Orbit")

					local function fn96()
						v86()
					end

					local v88 = tbl23.Toggle(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitEnabled",
						Title = "Orbit Player",
						Tip = "Circles you around the selected player.",
						OnChange = fn96,
					})

					tbl23.Key(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitKey",
						Title = "Orbit Toggle Key",
						Tip = tbl22.Key .. " Turns Orbit on and off.",
					})

					local v89 = tbl23.Dropdown(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitTarget",
						Title = "Orbit Target",
						Values = fn66("Closest"),
						Dynamic = true,
						Tip = "Closest = nearest player (or your Target Lock if one is set). Or pick a specific player.",
					})

					tbl23.Dropdown(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitMode",
						Title = "Orbit Mode",
						Values = {
							"Behind Lock",
							"Smart",
							"Sphere 360",
							"Blink",
							"Under Lock",
							"Above Lock",
							"Figure 8",
							"Flat",
						},
						Tip = "Behind Lock (best vs other orbits): jumps to his back every frame with a random side wobble, so he can't get behind you. Smart: speed wobbles, radius breathes, random reversals and height drift: hard to track. Sphere 360: circles around AND loops over/under them. Blink: snaps to random spots around them many times a second. Under / Above Lock: sits straight under / over him (out of his front hitbox). Figure 8: a rotating 8. Flat: the old plain circle.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitLockDist",
						Title = "Under/Above Distance",
						Min = 1,
						Max = 20,
						Inc = 0.5,
						Suffix = " studs",
						Tip = "Under / Above Lock: how far below / above him. Turn No Underground off for Under Lock on grounded targets.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitSpeed",
						Title = "Speed (rad/s)",
						Min = 0.5,
						Max = 40,
						Inc = 0.5,
						Tip = "How fast you circle. About 6.3 = one lap per second. Faster = harder to hit.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitRadius",
						Title = "Radius (studs)",
						Min = 2,
						Max = 40,
						Tip = "Distance from the target in Flat, Sphere 360 and Figure 8.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitRadiusMin",
						Title = "Min Radius",
						Min = 2,
						Max = 40,
						Tip = "Closest you get to them in Smart and Blink.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitRadiusMax",
						Title = "Max Radius",
						Min = 2,
						Max = 40,
						Tip = "Furthest you get from them in Smart and Blink.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitHeight",
						Title = "Height (studs)",
						Min = -20,
						Max = 40,
						Tip = "Height offset from the target. Negative = below them.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitVertRange",
						Title = "Vertical Range",
						Min = 0,
						Max = 20,
						Inc = 0.5,
						Suffix = " studs",
						Tip = "How far up/down you drift in Smart, Blink and Figure 8.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitVertSpeed",
						Title = "Vertical Speed",
						Min = 0,
						Max = 15,
						Inc = 0.25,
						Tip = "Sphere 360: how fast you loop over and under them. Smart: how fast the height drifts.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitBackWobble",
						Title = "Back Wobble",
						Min = 0,
						Max = 90,
						Suffix = "°",
						Tip = "Behind Lock: how far you swing left/right of his back. 0 = dead behind (most predictable). 25-45 = hard to hit but still behind.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitBackSide",
						Title = "Back Angle Offset",
						Min = -90,
						Max = 90,
						Suffix = "°",
						Tip = "Behind Lock: shifts the spot around his back. 0 = straight behind, + / - = toward his right / left side.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitBlinkRate",
						Title = "Blink Rate",
						Min = 1,
						Max = 30,
						Suffix = "/s",
						Tip = "Blink mode: new spots per second.",
					})

					tbl24.MoveR:AddSection("Orbit Tracking")

					tbl23.Toggle(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitPredict",
						Title = "Predict Target",
						Tip = "Orbits where they're GOING (their velocity x lead time), not where your screen shows them. This is what makes you win orbit-vs-orbit: you see them late by your ping.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitLead",
						Title = "Lead Time",
						Min = 0,
						Max = 0.4,
						Inc = 0.01,
						Suffix = "s",
						Tip = "Extra prediction on top of ping. Raise it if you keep circling behind them.",
					})

					tbl23.Toggle(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitPing",
						Title = "Add My Ping",
						Tip = "Adds your network ping to the lead time automatically.",
					})

					tbl23.Toggle(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitCircularPredict",
						Title = "Circle Prediction",
						Tip = "When HE is orbiting YOU, predicts along his circle instead of a straight line (a straight-line lead overshoots a circling target). Big win in orbit-vs-orbit.",
					})

					tbl23.Toggle(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitTurnPredict",
						Title = "Turn Prediction",
						Tip = "Tracks how fast he's turning and goes for the back he's ABOUT to have, not the one you see. Makes Behind Lock / Swing Dodge land behind him even while he spins.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitJitter",
						Title = "Jitter",
						Min = 0,
						Max = 4,
						Inc = 0.1,
						Suffix = " studs",
						Tip = "Random micro-offset every frame so his prediction can't settle on you. 0.5-1.5 is plenty; too high makes your own hits miss.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitSmoothTarget",
						Title = "Target Smoothing",
						Min = 0,
						Max = 0.9,
						Inc = 0.05,
						Tip = "Smooths a jittery target (e.g. one that's also orbiting/blinking). 0 = raw. Too high = you lag behind them.",
					})

					tbl23.Toggle(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitAvoidFront",
						Title = "Avoid Their Front",
						Tip = "Speeds you through the arc in front of them (where their hits land) so you spend most time at their sides and back.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitFrontBoost",
						Title = "Front Speed Boost",
						Min = 1,
						Max = 5,
						Inc = 0.1,
						Suffix = "x",
						Tip = "How much faster you move through their front.",
					})

					tbl23.Toggle(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitReverse",
						Title = "Random Reversals",
						Tip = "Randomly flips orbit direction so they can't predict where you'll be.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitReverseMin",
						Title = "Reverse Every (min)",
						Min = 0.1,
						Max = 5,
						Inc = 0.05,
						Suffix = "s",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitReverseMax",
						Title = "Reverse Every (max)",
						Min = 0.1,
						Max = 5,
						Inc = 0.05,
						Suffix = "s",
					})

					tbl23.Toggle(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitNoUnderground",
						Title = "No Underground",
						Tip = "Never goes below the floor under them (Sphere 360 rolls along the ground on the bottom half).",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitFaceLead",
						Title = "Face Lead",
						Min = 0,
						Max = 0.3,
						Inc = 0.01,
						Suffix = "s",
						Tip = "Aims your facing slightly ahead of where he's moving (on top of your ping). Raise if your hits whiff to the side of him.",
					})

					tbl23.Toggle(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitVoidGuard",
						Title = "Void Guard",
						Tip = "If he teleports down below you (void trap / under the map), you glide to him at Tween Speed instead of snapping, and you never go below the void kill height.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitVoidDrop",
						Title = "Drop Trigger",
						Min = 4,
						Max = 60,
						Suffix = " studs",
						Tip = "How far below you he has to drop before you glide instead of snap.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitTweenSpeed",
						Title = "Tween Speed",
						Min = 10,
						Max = 300,
						Suffix = " studs/s",
						Tip = "How fast you glide down to him. Lower = safer, higher = catches up quicker.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitVoidMargin",
						Title = "Void Margin",
						Min = 5,
						Max = 200,
						Suffix = " studs",
						Tip = "Stays at least this far above the void kill height, even if he's below it.",
					})

					tbl23.Dropdown(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitFace",
						Title = "Facing",
						Values = { "Flat", "Full 3D" },
						Tip = "Flat: always faces them, stays upright. Full 3D: also tilts up/down to point straight at them.",
					})

					tbl24.MoveR:AddSection("Orbit Combat")

					tbl23.Toggle(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitSwingDodge",
						Title = "Swing Dodge",
						Tip = "The instant he starts an M1 or a move, jumps you out of reach to his back for a moment, then goes back to orbiting.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitSwingDodgeTime",
						Title = "Dodge Time",
						Min = 0.1,
						Max = 1.5,
						Inc = 0.05,
						Suffix = "s",
						Tip = "How long you stay out of reach after he swings.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitSwingDodgeDist",
						Title = "Dodge Distance",
						Min = 4,
						Max = 30,
						Suffix = " studs",
						Tip = "How far behind him you dodge to. M1 reach is about 6-7 studs, so 9+ is safe.",
					})

					tbl23.Toggle(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitEscapeFaced",
						Title = "Escape When Faced",
						Tip = "Smart / Sphere / Blink / Figure 8 / Flat: if he's looking right at where you'd be, takes his back that frame instead.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitFacedAngle",
						Title = "Faced Angle",
						Min = 10,
						Max = 90,
						Suffix = "°",
						Tip = "How wide his 'looking at me' cone is. Wider = escapes more often.",
					})

					tbl23.Toggle(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitAutoM1",
						Title = "Auto M1 From Behind",
						Tip = "Throws an M1 whenever you're in range AND inside his back cone. Pair with Behind Lock.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitAutoM1Range",
						Title = "M1 Range",
						Min = 3,
						Max = 15,
						Inc = 0.5,
						Suffix = " studs",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitAutoM1Cooldown",
						Title = "M1 Cooldown",
						Min = 0.05,
						Max = 1,
						Inc = 0.05,
						Suffix = "s",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitBackCone",
						Title = "Back Cone",
						Min = 20,
						Max = 90,
						Suffix = "°",
						Tip = "How far round his back counts as 'behind' for Auto M1. 90 = anywhere behind his shoulders.",
					})

					tbl24.MoveR:AddSection("Orbit Camera")

					tbl23.Dropdown(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitCamera",
						Title = "Camera Mode",
						Values = { "Off", "Lock On", "Cinematic", "Spectate" },
						Tip = "Lock On: your camera keeps looking at them. Cinematic: smooth over-the-shoulder shot focused on them that doesn't spin with you. Spectate: camera follows them (you can still rotate/zoom).",
						OnChange = function()
							v86()
						end,
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitCamDist",
						Title = "Cam Distance",
						Min = 4,
						Max = 40,
						Suffix = " studs",
						Tip = "Cinematic: how far the camera sits from them.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitCamHeight",
						Title = "Cam Height",
						Min = -5,
						Max = 20,
						Suffix = " studs",
						Tip = "Cinematic: camera height above them.",
					})

					tbl23.Slider(tbl24.MoveR, {
						Group = "Misc",
						Field = "OrbitCamSmooth",
						Title = "Cam Smoothing",
						Min = 0,
						Max = 0.9,
						Inc = 0.05,
						Tip = "Higher = smoother, floatier camera. 0 = snaps.",
					})

					tbl23.OnBind("Misc", "OrbitKey", function()
						if v88 then
							v88:Set(not misc.OrbitEnabled)
							return
						end
					end, true)

					tbl24.AutoR:AddSection("Auto Skill Move")

					tbl23.Toggle(tbl24.AutoR, {
						Group = "Misc",
						Field = "AutoSkillEnabled",
						Title = "Auto Skill Move",
						Tip = "Uses the selected skill on the nearest enemy in range whenever it's ready. Never fires while Anti Skill is dodging.",
					})

					v84 = tbl23.Dropdown(tbl24.AutoR, {
						Group = "Misc",
						Field = "AutoSkillName",
						Title = "Skill",
						Values = fn92(),
						Dynamic = true,
						Tip = "Skills from your backpack. The list updates when you switch characters.",
						Display = function(arg)
							if arg ~= nil then
								if arg ~= "" then
									return arg
								end
							end

							return "None"
						end,
						Store = function(arg)
							if arg ~= nil then
								if arg ~= "None" then
									if arg then
										return arg
									end
								end
							end

							return ""
						end,
					})

					tbl23.Slider(tbl24.AutoR, {
						Group = "Misc",
						Field = "AutoSkillDelay",
						Title = "Skill Delay",
						Min = 0.1,
						Max = 10,
						Inc = 0.1,
						Suffix = "s",
						Tip = "Minimum time between uses.",
					})

					tbl23.Slider(tbl24.AutoR, {
						Group = "Misc",
						Field = "AutoSkillRange",
						Title = "Skill Range (studs)",
						Min = 5,
						Max = 150,
						Tip = "Only fires when an enemy is closer than this.",
					})

					tbl23.Toggle(tbl24.AutoR, {
						Group = "Misc",
						Field = "AutoSkillAim",
						Title = "Aim Camera At Target",
						Tip = "Points your camera at the target for a moment while the skill fires.",
					})

					local function fn97()
						if v89 then
							if v89.SetValues then
								v57(function()
									v89:SetValues(fn66("Closest"))
								end)

								return
							end
						end
					end

					Players.PlayerAdded:Connect(fn97)

					Players.PlayerRemoving:Connect(function()
						v42.defer(fn97)
					end)
				end)

				do
					local meshId = "rbxassetid://14022966300"
					local textureId = "rbxassetid://14022966360"

					tbl25 = {
						Headless = false,
						Korblox = false,
						ClientAccessories = {},
						CopyUserId = 0,
					}

					local connection = nil

					fn23 = function(arg)
						if not (arg and arg:FindFirstChild("Head")) then
							return
						end

						if connection then
							connection:Disconnect()
						end

						connection = RunService.Heartbeat:Connect(fn14("Misc / Defense Heartbeat @5367", function(...) end))
					end

					fn24 = function(arg)
						local state = 1
						local children, v74, handle, children2

						while true do
							if state == 1 then
								local v75 = arg
								local head, specialMesh, children3, n52, v76

								if connection then
									connection:Disconnect()
									connection = nil
								end
								if not v75 then
									return
								end
								head = v75:FindFirstChild("Head")
								if not head then
									return
								end
								head.Transparency = 0
								specialMesh = head:FindFirstChildOfClass("SpecialMesh")

								if specialMesh then
									specialMesh.Scale = Vector3.one
								end
								children3 = head:GetChildren()
								n52 = #children3
								t_1 = 1
								N_1 = n52 + 0
								e_1 = 1 - t_1

								for i = 1, n52 do
									v76 = children3[i]

									if v76:IsA("Decal") or v76:IsA("Texture") then
										v76.Transparency = 0
									end
								end

								e_1 = e_0
								N_1 = N_0
								t_1 = t_0
								m_1 = m_0
								children = v75:GetChildren()
								t_1 = 1
								N_1 = #children + 0
								e_1 = 1 - t_1

								state = 2
							elseif state == 2 then
								e_1 = e_1 + t_1

								if t_1 <= 0 then
									if not (e_1 >= N_1) then
										return
									end
								else
									if not (e_1 <= N_1) then
										return
									end
								end
								v74 = e_1

								state = 3
							elseif state == 3 then
								local v75 = children[v74]

								if v75:IsA("Accessory") or v75:IsA("Hat") then
									handle = v75:FindFirstChild("Handle")

									if handle then
										children2 = handle:GetChildren()
										t_2 = 1
										N_2 = #children2 + 0
										e_2 = 1 - t_2
										state = 4
									else
										state = 2
									end
								else
									state = 2
								end
							elseif state == 4 then
								while true do
									e_2 = e_2 + t_2
									local v75, v76, children3, v77

									if t_2 <= 0 then
										if e_2 >= N_2 then
											v75 = e_2
											v76 = children2[v75]

											if v76:IsA("Attachment") then
												if v76.Name == "FaceCenterAttachment" or v76.Name == "FaceFrontAttachment" then
													handle.Transparency = 0
													children3 = handle:GetChildren()
													t_3 = 1

													for i = 1, #children3 do
														v77 = children3[i]

														if v77:IsA("Decal") or v77:IsA("Texture") then
															v77.Transparency = 0
														end
													end

													t_3 = t_2
													e_2 = e_1
													N_2 = N_1
													t_2 = t_1
													m_2 = m_1
													e_1 = e_1 + t_1

													if t_1 <= 0 then
														if not (e_1 >= N_1) then
															return
														end
													else
														if not (e_1 <= N_1) then
															return
														end
													end
													v74 = e_1

													break
												end
											end
										else
											e_2 = e_1
											N_2 = N_1
											t_2 = t_1
											m_2 = m_1
											e_1 = e_1 + t_1

											if t_1 <= 0 then
												if not (e_1 >= N_1) then
													return
												end
											else
												if not (e_1 <= N_1) then
													return
												end
											end
											v74 = e_1

											break
										end
									elseif e_2 <= N_2 then
										v75 = e_2
										v76 = children2[v75]

										if v76:IsA("Attachment") then
											if v76.Name == "FaceCenterAttachment" or v76.Name == "FaceFrontAttachment" then
												handle.Transparency = 0
												children3 = handle:GetChildren()
												t_3 = 1

												for i = 1, #children3 do
													v77 = children3[i]

													if v77:IsA("Decal") or v77:IsA("Texture") then
														v77.Transparency = 0
													end
												end

												t_3 = t_2
												e_2 = e_1
												N_2 = N_1
												t_2 = t_1
												m_2 = m_1
												e_1 = e_1 + t_1

												if t_1 <= 0 then
													if not (e_1 >= N_1) then
														return
													end
												else
													if not (e_1 <= N_1) then
														return
													end
												end
												v74 = e_1

												break
											end
										end
									else
										e_2 = e_1
										N_2 = N_1
										t_2 = t_1
										m_2 = m_1
										e_1 = e_1 + t_1

										if t_1 <= 0 then
											if not (e_1 >= N_1) then
												return
											end
										else
											if not (e_1 <= N_1) then
												return
											end
										end
										v74 = e_1

										break
									end
								end

								state = 3
							end
						end
					end

					fn25 = function(arg)
						local v74 = arg

						if v74 then
							local korbloxLeg = v74:FindFirstChild("KorbloxLeg")

							if korbloxLeg then
								korbloxLeg:Destroy()
							end

							local rightLeg = v74:FindFirstChild("Right Leg") or v74:FindFirstChild("RightUpperLeg")
							local torso = v74:FindFirstChild("Torso")
							local n54, Part, SpecialMesh, Weld, c0, rightLowerLeg, rightFoot

							if torso then
								if rightLeg then
									Part = v48.new("Part")
									Part.Name = "KorbloxLeg"
									Part.Size = rightLeg.Size
									Part.CanCollide = false
									Part.Parent = v74
									SpecialMesh = v48.new("SpecialMesh")
									SpecialMesh.MeshType = v49.MeshType.FileMesh
									SpecialMesh.MeshId = meshId
									SpecialMesh.TextureId = textureId
									SpecialMesh.Parent = Part
									Weld = v48.new("Weld")
									Weld.Part0 = torso
									Weld.Part1 = Part

									if v74:FindFirstChild("Torso") then
										c0 = v45.new(0.5, -1.23, 0) * v45.Angles(0, 1.5707963267948966, 0)

										if not c0 then
											c0 = v45.new(0.42, -0.83, 0) * v45.Angles(1.5707963267948966, 0, 0)
											Weld.C0 = c0
											Weld.Parent = Part
											rightLeg.Transparency = 1
											rightLowerLeg = v74:FindFirstChild("RightLowerLeg")

											if rightLowerLeg then
												rightLowerLeg.Transparency = 1
											end

											rightFoot = v74:FindFirstChild("RightFoot")
											if rightFoot then
												rightFoot.Transparency = 1
												return
											end
											return
										end
									else
										c0 = v45.new(0.42, -0.83, 0) * v45.Angles(1.5707963267948966, 0, 0)
									end

									Weld.C0 = c0
									Weld.Parent = Part
									rightLeg.Transparency = 1
									rightLowerLeg = v74:FindFirstChild("RightLowerLeg")

									if rightLowerLeg then
										rightLowerLeg.Transparency = 1
									end

									rightFoot = v74:FindFirstChild("RightFoot")
									if rightFoot then
										rightFoot.Transparency = 1
										return
									end
									return
								end
							else
								torso = v74:FindFirstChild("LowerTorso")

								if rightLeg then
									if torso then
										Part = v48.new("Part")
										Part.Name = "KorbloxLeg"
										Part.Size = rightLeg.Size
										Part.CanCollide = false
										Part.Parent = v74
										SpecialMesh = v48.new("SpecialMesh")
										SpecialMesh.MeshType = v49.MeshType.FileMesh
										SpecialMesh.MeshId = meshId
										SpecialMesh.TextureId = textureId
										SpecialMesh.Parent = Part
										Weld = v48.new("Weld")
										Weld.Part0 = torso
										Weld.Part1 = Part

										if v74:FindFirstChild("Torso") then
											c0 = v45.new(0.5, -1.23, 0) * v45.Angles(0, 1.5707963267948966, 0)

											if not c0 then
												c0 = v45.new(0.42, -0.83, 0) * v45.Angles(1.5707963267948966, 0, 0)
											end
											Weld.C0 = c0
											Weld.Parent = Part
											rightLeg.Transparency = 1
											rightLowerLeg = v74:FindFirstChild("RightLowerLeg")

											if rightLowerLeg then
												rightLowerLeg.Transparency = 1
											end

											rightFoot = v74:FindFirstChild("RightFoot")
											if rightFoot then
												rightFoot.Transparency = 1
												return
											end
											return
										end

										Weld.C0 = v45.new(0.42, -0.83, 0) * v45.Angles(1.5707963267948966, 0, 0)
										Weld.Parent = Part
										rightLeg.Transparency = 1
										rightLowerLeg = v74:FindFirstChild("RightLowerLeg")

										if rightLowerLeg then
											rightLowerLeg.Transparency = 1
										end

										rightFoot = v74:FindFirstChild("RightFoot")
										if rightFoot then
											rightFoot.Transparency = 1
											return
										end
										return
									end

									return
								end
							end

							return
						end
					end
				end
			end

			do
				fn26 = function(arg)
					if arg then
						local korbloxLeg = arg:FindFirstChild("KorbloxLeg")

						if korbloxLeg then
							korbloxLeg:Destroy()
						end

						local rightLeg = arg:FindFirstChild("Right Leg")

						if rightLeg then
							rightLeg.Transparency = 0
						else
							rightLeg = arg:FindFirstChild("RightUpperLeg")

							if rightLeg then
								rightLeg.Transparency = 0
							end
						end

						local rightLowerLeg = arg:FindFirstChild("RightLowerLeg")

						if rightLowerLeg then
							rightLowerLeg.Transparency = 0
						end

						local rightFoot = arg:FindFirstChild("RightFoot")
						if rightFoot then
							rightFoot.Transparency = 0
							return
						end
						return
					end
				end

				fn27 = function(arg)
					local v74 = arg
					local character = localPlayer.Character

					if character then
						local head = character:FindFirstChild("Head")

						if head then
							local function fn29()
								return v37:GetObjects("rbxassetid://" .. v55(v74))
							end

							local v75, v76 = v57(fn29)

							if v75 then
								if v76 then
									if #v76 ~= 0 then
										local v77 = v76[1]
										local accessory

										if v77:IsA("Accessory") or v77:IsA("Hat") then
											accessory = v77
										else
											accessory = v77:FindFirstChildOfClass("Accessory")
											local n54, fn30

											if accessory then
												accessory.Parent = nil
											else
												accessory = v77:FindFirstChildOfClass("Hat")

												if accessory then
													accessory.Parent = nil
												end
											end
											fn30 = function()
												v77:Destroy()
											end

											v57(fn30)
											if not accessory then
												return false, "Asset is not an accessory"
											end
										end

										local handle = accessory:FindFirstChild("Handle")

										if handle then
											local attachment = handle:FindFirstChildOfClass("Attachment")

											if attachment then
												attachment:Destroy()
											end

											accessory:SetAttribute("ByteSenseClient", true)
											accessory.Parent = character
											handle.Anchored = false
											handle.CanCollide = false
											handle.CFrame = head.CFrame * v45.new(0, 1.2, 0)
											local WeldConstraint = v48.new("WeldConstraint")
											WeldConstraint.Part0 = handle
											WeldConstraint.Part1 = head
											WeldConstraint.Parent = handle
											return true
										end

										accessory:Destroy()
										return false, "Accessory has no Handle"
									end
								end
							end

							return false, "Failed to load asset " .. v55(v74)
						end

						return false, "Head not found"
					end

					return false, "Character not loaded"
				end

				do
					fn28 = function()
						local tbl26 = {
							Head = 1,
							HumanoidRootPart = 1,
							UpperTorso = 1,
							LowerTorso = 1,
							LeftFoot = 1,
							LeftLowerLeg = 1,
							LeftUpperLeg = 1,
							RightFoot = 1,
							RightLowerLeg = 1,
							RightUpperLeg = 1,
							LeftHand = 1,
							LeftLowerArm = 1,
							LeftUpperArm = 1,
							RightHand = 1,
							RightLowerArm = 1,
							RightUpperArm = 1,
							Torso = 1,
							["Left Arm"] = 1,
							["Right Arm"] = 1,
							["Left Leg"] = 1,
							["Right Leg"] = 1,
						}

						local tbl27

						tbl27 = {
							links = function(arg2)
								local tbl28 = {}

								local function fn29(arg3, arg4, arg5, arg6, arg8, arg9)
									if arg4 then
										if arg5 then
											if arg4:IsA("BasePart") then
												if arg5:IsA("BasePart") then
													if arg4:IsDescendantOf(arg2) then
														if arg5:IsDescendantOf(arg2) then
															v39.insert(tbl28, {
																Object = arg3,
																A = arg4,
																B = arg5,
																C0 = arg6,
																C1 = arg8,
																Transform = arg9 or v45.new(),
															})
														end
													end
												end
											end
										end
									end

									return 466743620
								end

								for _, descendant in v52(arg2:GetDescendants()) do
									if descendant:IsA("JointInstance") then
										local part0 = descendant.Part0
										local part1 = descendant.Part1
										local c0 = descendant.C0
										local c1 = descendant.C1
										local transform

										if descendant:IsA("Motor6D") then
											transform = descendant.Transform or nil
										else
											transform = nil
											fn29(descendant, part0, part1, c0, c1, transform)
											continue
										end

										fn29(descendant, part0, part1, c0, c1, transform)
									elseif descendant:IsA("WeldConstraint") then
										local part0 = descendant.Part0
										local part1 = descendant.Part1

										if part0 then
											if part1 then
												fn29(descendant, part0, part1, part0.CFrame:ToObjectSpace(part1.CFrame), v45.new())
											end
										end
									else
										if not descendant:IsA("AnimationConstraint") then
											if not descendant:IsA("RigidConstraint") then
												continue
											end
										end

										local attachment0 = descendant.Attachment0
										local attachment1 = descendant.Attachment1

										if attachment0 then
											if attachment1 then
												local parent = attachment0.Parent
												local parent2 = attachment1.Parent
												local cFrame = attachment0.CFrame
												local cFrame2 = attachment1.CFrame
												local transform

												if descendant:IsA("AnimationConstraint") then
													transform = descendant.Transform or nil
												else
													transform = nil
													fn29(descendant, parent, parent2, cFrame, cFrame2, transform)
													continue
												end

												fn29(descendant, parent, parent2, cFrame, cFrame2, transform)
											end
										end
									end
								end

								return tbl28
							end,
							reachable = function(arg2, arg3)
								local state = 1
								local v74, tbl28, v75, flag5, v76, a, b

								while true do
									if state == 1 then
										local v77 = arg2
										v74 = arg3
										local humanoidRootPart = v77:FindFirstChild("HumanoidRootPart")
										local v78 = assert
										local isBasePart

										if humanoidRootPart then
											isBasePart = humanoidRootPart:IsA("BasePart")
										else
											isBasePart = humanoidRootPart
										end
										v78(isBasePart, "Model has no HumanoidRootPart.")
										tbl28 = { [humanoidRootPart] = true }
										v75 = tbl27.links(v77)
										t_1 = 1
										N_1 = #v75 + 1 + 0
										e_1 = 1 - t_1

										state = 2
									elseif state == 2 then
										e_1 = e_1 + t_1
										local v77, v78, v79

										if t_1 <= 0 then
											if not (e_1 >= N_1) then
												return tbl28
											end
										else
											if not (e_1 <= N_1) then
												return tbl28
											end
										end
										v77, v78, v79 = v52(v75)
										flag5 = false
										e_2 = geniter({}, v77, v78, v79)
										local t98_56_d1_1 = table.pack(e_2())
										if not t98_56_d1_1[1] then
											e_2 = e_1
											return tbl28
										end
										v76 = t98_56_d1_1[3]

										state = 3
									elseif state == 3 then
										a = v76.A
										b = v76.B

										if tbl28[a] then
											state = 4
										else
											state = 5
										end
									elseif state == 4 then
										if not tbl28[b] then
											if v74 then
												b.CFrame = a.CFrame * v76.C0 * v76.Transform * v76.C1:Inverse()
											end
											tbl28[b] = true
											flag5 = true
											local v77 = table.pack(e_2())

											if v77[1] then
												v76 = v77[3]
												state = 3
											else
												state = 6
											end
										else
											state = 5
										end
									elseif state == 5 then
										if tbl28[b] then
											if tbl28[a] then
												local v77 = table.pack(e_2())

												if v77[1] then
													v76 = v77[3]
													state = 3
												else
													e_2 = e_1
													if not flag5 then
														return tbl28
													end
													state = 2
												end
											elseif v74 then
												state = 7
											else
												tbl28[a] = true
												flag5 = true
												local v77 = table.pack(e_2())

												if v77[1] then
													v76 = v77[3]
													state = 3
												else
													e_2 = e_1
													state = 2
												end
											end
										else
											local v77 = table.pack(e_2())

											if v77[1] then
												v76 = v77[3]
												state = 3
											else
												e_2 = e_1
												if not flag5 then
													return tbl28
												end
												state = 2
											end
										end
									elseif state == 6 then
										e_2 = e_1
										state = 2
									elseif state == 7 then
										local c0 = v76.C0
										a.CFrame = b.CFrame * v76.C1 * v76.Transform:Inverse() * c0:Inverse()
										tbl28[a] = true
										flag5 = true
										local v77 = table.pack(e_2())

										if v77[1] then
											v76 = v77[3]
											state = 8
										else
											state = 6
										end
									elseif state == 8 then
										a = v76.A
										b = v76.B

										if tbl28[a] then
											state = 4
										elseif tbl28[b] then
											if tbl28[a] then
												local v77 = table.pack(e_2())

												if v77[1] then
													v76 = v77[3]
													state = 8
												else
													state = 6
												end
											else
												state = 7
											end
										else
											local v77 = table.pack(e_2())

											if v77[1] then
												v76 = v77[3]
												state = 8
											else
												state = 6
											end
										end
									end
								end
							end,
						}

						local function fn29(arg2, arg3)
							if arg2 then
								local isBasePart = arg2:IsA("BasePart")

								if isBasePart then
									isBasePart = arg2.Parent == arg3
									if isBasePart then
										return tbl26[arg2.Name] ~= nil
									end
								end

								return isBasePart
							end

							return arg2
						end

						local tbl28

						tbl28 = {
							isBody = fn29,
							attach = function(arg2, arg3)
								local v74 = arg2
								local v75 = arg3
								local humanoid = v74:FindFirstChildOfClass("Humanoid")
								local handle = v75:FindFirstChild("Handle")

								if humanoid then
									if handle then
										if handle:IsA("BasePart") then
											local v76, v77, v78 = v52(v75:GetDescendants())
											e_1 = geniter({}, v76, v77, v78)
											local t34_47_d1_1 = table.pack(e_1())
											local n56, fn30

											if t34_47_d1_1[1] then
												local v79 = t34_47_d1_1[3]

												while true do
													if v79:IsA("BasePart") then
														v79.Anchored = false
														v79.CanCollide = false
														v79.Massless = true
													else
														if not v79:IsA("JointInstance") then
															if not v79:IsA("WeldConstraint") then
																local attachment0, attachment1

																if v79:IsA("AnimationConstraint") or v79:IsA("RigidConstraint") then
																	attachment0 = v79.Attachment0
																	attachment1 = v79.Attachment1

																	if attachment0 then
																		if not attachment0:IsDescendantOf(v75) then
																			v79:Destroy()
																			local t59_322_d1_1 = table.pack(e_1())
																			if t59_322_d1_1[1] then
																				v79 = t59_322_d1_1[3]
																				continue
																			end
																			e_1 = e_0
																			v75.Parent = nil

																			fn30 = function()
																				humanoid:AddAccessory(v75)
																			end

																			break
																		end
																	end

																	if attachment1 then
																		if not attachment1:IsDescendantOf(v75) then
																			v79:Destroy()
																			local t70_326_d1_1 = table.pack(e_1())
																			if t70_326_d1_1[1] then
																				v79 = t70_326_d1_1[3]
																				continue
																			end
																			e_1 = e_0
																			v75.Parent = nil

																			fn30 = function()
																				humanoid:AddAccessory(v75)
																			end

																			break
																		end
																	end
																end

																local v80 = table.pack(e_1())
																if v80[1] then
																	v79 = v80[3]
																	continue
																end
																e_1 = e_0
																v75.Parent = nil

																fn30 = function()
																	humanoid:AddAccessory(v75)
																end

																break
															end
														end

														if v79.Name == "AccessoryWeld" then
															v79:Destroy()
															local v80 = table.pack(e_1())
															if v80[1] then
																v79 = v80[3]
																continue
															end
															e_1 = e_0
															v75.Parent = nil

															fn30 = function()
																humanoid:AddAccessory(v75)
															end

															break
														elseif v79.Part0 then
															if not v79.Part0:IsDescendantOf(v75) then
																v79:Destroy()
																local v80 = table.pack(e_1())
																if v80[1] then
																	v79 = v80[3]
																	continue
																end
																e_1 = e_0
																v75.Parent = nil

																fn30 = function()
																	humanoid:AddAccessory(v75)
																end

																break
															end
														end

														if v79.Part1 then
															if not v79.Part1:IsDescendantOf(v75) then
																v79:Destroy()
															end
															local v80 = table.pack(e_1())
															if v80[1] then
																v79 = v80[3]
																continue
															end
															e_1 = e_0
															v75.Parent = nil

															fn30 = function()
																humanoid:AddAccessory(v75)
															end

															break
														end
													end
													local v80 = table.pack(e_1())
													if v80[1] then
														v79 = v80[3]
														continue
													end
													e_1 = e_0
													v75.Parent = nil

													fn30 = function()
														humanoid:AddAccessory(v75)
													end

													break
												end
											else
												e_1 = e_0
												v75.Parent = nil

												fn30 = function()
													humanoid:AddAccessory(v75)
												end
											end

											local v79 = v57(fn30)

											if v75.Parent ~= v74 then
												v75.Parent = v74
											end

											local function fn31()
												for _, v80 in v52(tbl27.links(v74)) do
													if tbl28.isBody(v80.A, v74) then
														if v80.B:IsDescendantOf(v75) then
															return 69514206, true
														end
													end

													if tbl28.isBody(v80.B, v74) then
														if v80.A:IsDescendantOf(v75) then
															return 69514206, true
														end
													end
												end

												return 69514206, false
											end

											local v80, v81 = fn31()

											if not v81 then
												local attachment = handle:FindFirstChildOfClass("Attachment")
												local v82 = nil
												local v83 = nil

												if attachment then
													local v84, v85, v86 = v52(v74:GetChildren())
													e_1 = geniter({}, v84, v85, v86)
													v82 = nil
													v83 = nil

													for _, v87 in v84, v85, v86 do
														if tbl28.isBody(v87, v74) then
															v83 = v87:FindFirstChild(attachment.Name)

															if v83 and v83:IsA("Attachment") then
																v82 = v87
																break
															else
																v82 = nil
																v83 = nil
															end
														else
															v82 = nil
															v83 = nil
														end
													end

													e_1 = e_0

													if v82 then
														local Weld = v48.new("Weld")
														Weld.Name = "AccessoryWeld"
														Weld.C0 = v83.CFrame
														Weld.C1 = attachment.CFrame
														handle.CFrame = v82.CFrame * Weld.C0 * Weld.C1:Inverse()
														Weld.Part0 = v82
														Weld.Part1 = handle
														Weld.Parent = handle
													end
												elseif v74:FindFirstChild("Head") then
													local head = v74.Head
													local Weld = v48.new("Weld")
													Weld.Name = "AccessoryWeld"

													Weld.C0 = v45.new(0, head.Size.Y * 0.5, 0)
													Weld.C1 = v75.AttachmentPoint
													handle.CFrame = head.CFrame * Weld.C0 * Weld.C1:Inverse()
													Weld.Part0 = head
													Weld.Part1 = handle
													Weld.Parent = handle
												end
											end

											local v82, v83 = fn31()
											if v83 then
												return v75
											end
											v75:Destroy()
											if v79 then
												return nil, "incompatible attachment"
											end
											return nil, "accessory was rejected"
										end
									end
								end

								v75:Destroy()
								return nil, "accessory has no Handle"
							end,
						}

						local function copySurface(parent, arg2)
							local tbl29 = {}

							local v74, v75, v76 = v52({
								"Size",
								"CFrame",
								"Anchored",
								"CanCollide",
								"CanTouch",
								"CanQuery",
								"Massless",
								"RootPriority",
								"CollisionGroup",
								"CustomPhysicalProperties",
							})

							e_1 = geniter({}, v74, v75, v76)
							local v77 = table.pack(e_1())

							if v77[1] then
								local v78 = v77[3]

								local function fn30()
									tbl29[v78] = parent[v78]
								end

								while true do
									v57(fn30)
									local v79 = table.pack(e_1())

									if v79[1] then
										local v80 = v79[3]

										fn30 = function()
											tbl29[v80] = parent[v80]
										end
									else
										break
									end
								end
							end

							e_1 = e_0

							local v78, v79 = v57(function()
								local n56, fn30

								if parent:IsA("MeshPart") and arg2:IsA("MeshPart") then
									parent:ApplyMesh(arg2)
								else
									if parent:IsA("MeshPart") ~= arg2:IsA("MeshPart") then
										error("Incompatible body-part types for in-place application")
									end
								end
								fn30 = function(arg3, arg4)
									local isDataModelMesh = arg3:IsA("DataModelMesh")

									if bit32.bxor(arg4, 62365744) ~= 362759042 then
										if not isDataModelMesh then
											isDataModelMesh = arg3:IsA("Decal")

											if not isDataModelMesh then
												isDataModelMesh = arg3:IsA("SurfaceAppearance")

												if not isDataModelMesh then
													isDataModelMesh = arg3:IsA("FaceControls")

													if not isDataModelMesh then
														isDataModelMesh = arg3:IsA("Bone")
														if not isDataModelMesh then
															return (arg3:IsA("WrapTarget"))
														end
													end
												end
											end
										end
									elseif not isDataModelMesh then
										isDataModelMesh = arg3:IsA("Decal")

										if not isDataModelMesh then
											isDataModelMesh = arg3:IsA("SurfaceAppearance")

											if not isDataModelMesh then
												isDataModelMesh = arg3:IsA("FaceControls")

												if not isDataModelMesh then
													isDataModelMesh = arg3:IsA("Bone")
													if not isDataModelMesh then
														return (arg3:IsA("WrapTarget"))
													end
												end
											end
										end
									end

									return isDataModelMesh
								end

								local tbl30 = {}

								for _, child in v52(arg2:GetChildren()) do
									if fn30(child, 371778482) then
										v39.insert(tbl30, child:Clone())
									end
								end

								for _, child in v52(parent:GetChildren()) do
									if fn30(child, 371778482) then
										child:Destroy()
									end
								end

								for _, v78 in v52(tbl30) do
									v78.Parent = parent
								end

								parent.Color = arg2.Color
								parent.Transparency = arg2.Transparency

								local function fn31()
									parent.Material = arg2.Material
								end

								v57(fn31)
							end)

							local v80, v81, v82 = v51(tbl29)
							e_1 = geniter({}, v80, v81, v82)

							for k, v83 in v80, v81, v82 do
								v57(function()
									parent[k] = v83
								end)
							end

							return v78, v79
						end

						tbl28.copySurface = copySurface

						tbl28.clearVisuals = function(arg2)
							local v74, v75, v76 = v52(arg2:GetChildren())
							m_1 = 2
							e_1 = geniter({}, v74, v75, v76)

							for _, v77 in v74, v75, v76 do
								local exitTo = nil

								while true do
									local attribute, attribute2

									if v77:IsA("BasePart") then
										if v77:GetAttribute("Lyra_VisualFor") then
											exitTo = 1
											break
										elseif tbl28.isBody(v77, arg2) then
											attribute = v77:GetAttribute("Lyra_BeforeOverlay")

											if attribute ~= nil then
												v77.Transparency = attribute
												v77:SetAttribute("Lyra_BeforeOverlay", nil)
											end

											for _, child in v52(v77:GetChildren()) do
												attribute2 = child:GetAttribute("Lyra_BeforeOverlay")

												if attribute2 ~= nil then
													if child:IsA("Decal") then
														child.Transparency = attribute2
														child:SetAttribute("Lyra_BeforeOverlay", nil)
													end
												end
											end

											local v78 = table.pack(e_1())
											if v78[1] then
												v77 = v78[3]
												continue
											end
										else
											exitTo = 2
											break
										end
									else
										if tbl28.isBody(v77, arg2) then
											attribute = v77:GetAttribute("Lyra_BeforeOverlay")

											if attribute ~= nil then
												v77.Transparency = attribute
												v77:SetAttribute("Lyra_BeforeOverlay", nil)
											end

											for _, child in v52(v77:GetChildren()) do
												attribute2 = child:GetAttribute("Lyra_BeforeOverlay")

												if attribute2 ~= nil then
													if child:IsA("Decal") then
														child.Transparency = attribute2
														child:SetAttribute("Lyra_BeforeOverlay", nil)
													end
												end
											end

											local v78 = table.pack(e_1())
											if v78[1] then
												v77 = v78[3]
												continue
											end
										else
											exitTo = 2
											break
										end
									end
									break
								end

								if exitTo == 1 then
									v77:Destroy()
									continue
								elseif exitTo == 2 then
									continue
								end

								break
							end
						end

						tbl28.visualFallback = function(arg2, arg3, arg4)
							local v74 = arg2
							local v75 = arg3
							local v76 = arg4
							local clone = v76:Clone()

							assert(clone, "Could not prepare the visual part " .. v76.Name)
							clone.Name = "LyraVisual_" .. v75.Name
							clone:SetAttribute("Lyra_VisualFor", v75.Name)

							for _, descendant in v52(clone:GetDescendants()) do
								if not descendant:IsA("JointInstance") then
									if descendant:IsA("WeldConstraint") or descendant:IsA("Constraint") or descendant:IsA("Script") or descendant:IsA("LocalScript") or descendant:IsA("ModuleScript") then
										descendant:Destroy()
									elseif descendant:IsA("Attachment") then
										if not descendant:IsA("Bone") then
											descendant:Destroy()
										end
									end

									continue
								end

								descendant:Destroy()
							end

							clone.Anchored = false
							clone.CanCollide = false
							clone.CanTouch = false
							clone.CanQuery = false
							clone.Massless = true
							clone.RootPriority = -127
							clone.CFrame = v75.CFrame
							clone.Parent = v74
							local Weld = v48.new("Weld")
							Weld.Name = "LyraVisualWeld"
							Weld.Part0 = v75
							Weld.Part1 = clone
							Weld.Parent = clone
							v75:SetAttribute("Lyra_BeforeOverlay", v75.Transparency)
							v75.Transparency = 1

							for _, child in v52(v75:GetChildren()) do
								if child:IsA("Decal") then
									child:SetAttribute("Lyra_BeforeOverlay", child.Transparency)
									child.Transparency = 1
								end
							end
						end

						tbl28.checkLiveRig = function(arg2)
							local v74 = tbl27.reachable(arg2, false)
							local tbl29 = {}

							for _, child in v52(arg2:GetChildren()) do
								if tbl28.isBody(child, arg2) then
									if not v74[child] then
										v39.insert(tbl29, child.Name)
									end
								end
							end

							assert(#tbl29 == 0, "The character rig is already disconnected. Respawn or rejoin before applying another avatar.")
						end

						tbl28.beginGeometry = function(arg2)
							if arg2:GetAttribute("Lyra_OriginalAutomaticScaling") == nil then
								arg2:SetAttribute("Lyra_OriginalAutomaticScaling", arg2.AutomaticScalingEnabled)
							end

							arg2.AutomaticScalingEnabled = false
						end

						tbl28.fitGeometry = function(arg2, arg3, arg4, arg5)
							local state = 1
							local v74, v75, v76, humanoid, humanoid2, v77, v78, v79, v80, flag5, v81

							while true do
								if state == 1 then
									v74 = arg2
									v75 = arg3
									v76 = arg4
									local v82 = arg5
									humanoid = v74:FindFirstChildOfClass("Humanoid")
									humanoid2 = v75:FindFirstChildOfClass("Humanoid")
									local v83 = tbl27.links(v75)
									local v84 = tbl27.links(v74)
									local n57 = 290817016

									local function fn30(arg6, arg7)
										while n57 ~= 90357499 do
											local v85 = bit32.bxor(n57, 1800865401)
											if n57 + 302240240 == 392597739 then
												n57 = v85
												break
											end
										end

										for _, v85 in v52(v83) do
											if v85.A.Parent ~= v75 or v85.B.Parent ~= v75 then
												continue
											end

											if v85.A.Name == arg6.Name then
												if v85.B.Name == arg7.Name then
													return v85.C0, v85.C1
												end
											end

											if v85.B.Name ~= arg6.Name or v85.A.Name ~= arg7.Name then
												continue
											end
											return v85.C1, v85.C0
										end

										local v85 = v75:FindFirstChild(arg6.Name)
										local v86 = v75:FindFirstChild(arg7.Name)

										if v85 then
											if v86 then
												for _, child in v52(v85:GetChildren()) do
													if child:IsA("Attachment") then
														if child.Name:match("RigAttachment$") then
															local v87 = v86:FindFirstChild(child.Name)

															if v87 then
																if v87:IsA("Attachment") then
																	return child.CFrame, v87.CFrame
																end
															end
														end
													end
												end

												return
											end
										end
									end

									local tbl29 = {}
									local v85, v86, v87 = v52(v84)
									n57 = bit32.bxor(n57, 339164419)
									m_1 = 2
									e_1 = geniter({}, v85, v86, v87)

									for _, v88 in v85, v86, v87 do
										if tbl28.isBody(v88.A, v74) then
											if tbl28.isBody(v88.B, v74) then
												local v89, v90 = fn30(v88.A, v88.B)

												if v89 then
													if v90 then
														if not v88.Object:IsA("WeldConstraint") then
															v39.insert(tbl29, { Link = v88, C0 = v89, C1 = v90 })
														end
													end
												end
											end
										end
									end

									e_1 = e_0
									N_1 = N_0
									t_1 = t_0
									m_1 = m_0
									if v82 then
										return
									end
									local v88, v89, v90 = v52(v75:GetChildren())
									m_1 = 2
									e_1 = geniter({}, v88, v89, v90)

									for _, v91 in v88, v89, v90 do
										local exitTo = nil

										while true do
											if v76[v91.Name] then
												local v92 = v74:FindFirstChild(v91.Name)

												if v92 then
													v92.Size = v91.Size

													for _, v93 in v52({ "OriginalSize", "AvatarPartScaleType" }) do
														local v94 = v91:FindFirstChild(v93)
														local v95 = v92:FindFirstChild(v93)

														if v94 then
															if v95 then
																if v95.ClassName == v94.ClassName then
																	v95.Value = v94.Value
																end
															else
																v94:Clone().Parent = v92
															end
														end
													end

													for _, child in v52(v91:GetChildren()) do
														if child:IsA("Attachment") then
															if not child:IsA("Bone") then
																local v93 = v92:FindFirstChild(child.Name)

																if v93 then
																	if v93:IsA("Attachment") then
																		v93.CFrame = child.CFrame
																	end
																else
																	child:Clone().Parent = v92
																end
															end
														end
													end

													local v93 = table.pack(e_1())
													if v93[1] then
														v91 = v93[3]
														continue
													end
												else
													exitTo = 1
													break
												end
											else
												exitTo = 1
											end
											break
										end

										if exitTo == 1 then
											continue
										end
										break
									end

									e_1 = e_0
									N_1 = N_0
									t_1 = t_0
									m_1 = m_0
									local v91, v92, v93 = v52(tbl29)
									m_1 = 2
									e_1 = geniter({}, v91, v92, v93)

									for _, v94 in v91, v92, v93 do
										local link = v94.Link
										local object = link.Object

										if not v76[link.A.Name] then
											if link.A.Name ~= "HumanoidRootPart" then
												continue
											end
										end

										if not v76[link.B.Name] then
											if link.B.Name ~= "HumanoidRootPart" then
												continue
											end
										end

										if object:IsA("JointInstance") then
											object.C0 = v94.C0
											object.C1 = v94.C1
										else
											object.Attachment0.CFrame = v94.C0
											object.Attachment1.CFrame = v94.C1
										end
									end

									e_1 = e_0
									N_1 = N_0
									t_1 = t_0
									m_1 = m_0
									local n58, v94, v95, v96, __fit511, __fis511, __fic511

									if humanoid2 then
										local v97, v98, v99 = v52({
											"BodyDepthScale",
											"BodyHeightScale",
											"BodyWidthScale",
											"HeadScale",
											"BodyProportionScale",
											"BodyTypeScale",
										})

										m_1 = 2
										e_1 = geniter({}, v97, v98, v99)
										state = 1

										while true do
											if state == 1 then
												__fit337, __fis337, __fic337 = v97, v98, v99
												state = 2
											elseif state == 2 then
												local v100, v101 = (__fit337(__fis337, __fic337))
												__fic337 = v100

												if v100 == nil then
													return
												else
													v77 = humanoid2:FindFirstChild(v101)
													v78 = humanoid:FindFirstChild(v101)

													if v77 and v77:IsA("NumberValue") then
														if v78 then
															if v78:IsA("NumberValue") then
																state = 4
															else
																state = 2
															end
														else
															state = 5
														end
													else
														state = 2
													end
												end
											elseif state == 3 then
												v77:Clone().Parent = humanoid
												local v100 = table.pack(e_1())
												if not v100[1] then
													return
												end
												v79 = v100[3]
												state = 6
											elseif state == 4 then
												v78.Value = v77.Value
												local v100 = table.pack(e_1())
												if not v100[1] then
													return
												end
												v80 = v100[3]
												state = 7
											elseif state == 5 then
												v77:Clone().Parent = humanoid
												local v100 = table.pack(e_1())
												if not v100[1] then
													return
												end
												v79 = v100[3]
												state = 8
											elseif state == 6 then
												v77 = humanoid2:FindFirstChild(v79)
												v78 = humanoid:FindFirstChild(v79)

												if v77 and v77:IsA("NumberValue") then
													if v78 then
														if v78:IsA("NumberValue") then
															state = 4
														else
															state = 2
														end
													else
														state = 3
													end
												else
													local v100 = table.pack(e_1())
													if not v100[1] then
														return
													end
													v79 = v100[3]
													state = 6
												end
											elseif state == 7 then
												v77 = humanoid2:FindFirstChild(v80)
												v78 = humanoid:FindFirstChild(v80)

												if v77 and v77:IsA("NumberValue") then
													if v78 then
														if v78:IsA("NumberValue") then
															state = 4
														else
															state = 2
														end
													else
														state = 3
													end
												else
													local v100 = table.pack(e_1())
													if not v100[1] then
														return
													end
													v80 = v100[3]
													state = 7
												end
											elseif state == 8 then
												v77 = humanoid2:FindFirstChild(v79)
												v78 = humanoid:FindFirstChild(v79)

												if v77 and v77:IsA("NumberValue") then
													if v78 then
														if v78:IsA("NumberValue") then
															state = 4
														else
															state = 2
														end
													else
														state = 5
													end
												else
													local v100 = table.pack(e_1())
													if not v100[1] then
														return
													end
													v79 = v100[3]
													state = 8
												end
											end
										end

										e_1 = e_0
										N_1 = N_0
										t_1 = t_0
										m_1 = m_0
									end
									v94, v95, v96 = v52({
										"LowerTorso",
										"LeftUpperLeg",
										"LeftLowerLeg",
										"LeftFoot",
										"RightUpperLeg",
										"RightLowerLeg",
										"RightFoot",
										"Left Leg",
										"Right Leg",
									})

									m_1 = 2
									e_1 = geniter({}, v94, v95, v96)
									__fit511, __fis511, __fic511 = v94, v95, v96

									while true do
										local v97, v98 = (__fit511(__fis511, __fic511))
										__fic511 = v97

										if v97 == nil then
											e_1 = e_0
											N_1 = N_0
											t_1 = t_0
											m_1 = m_0
											return
										elseif v74:FindFirstChild(v98) then
											if not v76[v98] then
												e_1 = e_0
												N_1 = N_0
												t_1 = t_0
												m_1 = m_0
												return
											end

											break
										end
									end

									state = 2
								elseif state == 2 then
									flag5 = true
									local v82 = table.pack(e_1())

									if v82[1] then
										v81 = v82[3]
										state = 3
									else
										state = 4
									end
								elseif state == 3 then
									if v74:FindFirstChild(v81) then
										if v76[v81] then
											state = 2
										else
											flag5 = false
											state = 4
										end
									else
										local v82 = table.pack(e_1())

										if v82[1] then
											v81 = v82[3]
											state = 3
										else
											state = 4
										end
									end
								elseif state == 4 then
									e_1 = e_0
									N_1 = N_0
									t_1 = t_0
									m_1 = m_0

									if flag5 then
										if humanoid2 then
											if v53(humanoid2.HipHeight) == "number" then
												local humanoidRootPart = v75:FindFirstChild("HumanoidRootPart")
												local humanoidRootPart2 = v74:FindFirstChild("HumanoidRootPart")
												local n55

												if humanoidRootPart and humanoidRootPart2 then
													n55 = (humanoidRootPart.Size.Y - humanoidRootPart2.Size.Y) * 0.5

													if not n55 then
														n55 = 0
													end
												else
													n55 = 0
												end
												humanoid.HipHeight = humanoid2.HipHeight + n55
											end
										end
									end
									return
								end
							end
						end

						tbl28.apply = function(arg2, arg3)
							local v74 = arg2
							local v75 = arg3
							local humanoid = v74:FindFirstChildOfClass("Humanoid")
							assert(humanoid and v75, "Character or model unavailable.")
							local tbl29 = { Items = {}, Skipped = {}, BodyErrors = {} }
							tbl28.checkLiveRig(v74)
							local tbl30 = {}
							local tbl31 = {}

							for _, child in v52(v75:GetChildren()) do
								if tbl28.isBody(child, v75) then
									if child.Name ~= "HumanoidRootPart" then
										if tbl28.isBody(v74:FindFirstChild(child.Name), v74) then
											tbl30[child.Name] = true
										else
											v39.insert(tbl31, child.Name)
										end
									end
								end
							end

							assert(next(tbl30), "This game's character has none of the expected body parts (" .. v39.concat(tbl31, ", ") .. ").")
							tbl28.fitGeometry(v74, v75, tbl30, true)
							local automaticScalingEnabled = humanoid.AutomaticScalingEnabled
							local requiresNeck = humanoid.RequiresNeck

							local function fn30()
								tbl28.beginGeometry(humanoid)
								humanoid.RequiresNeck = false
								tbl28.clearVisuals(v74)

								for _, child in v52(v74:GetChildren()) do
									if child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") or child:IsA("BodyColors") or child:IsA("CharacterMesh") then
										child:Destroy()
									elseif child:IsA("Accessory") then
										if not child:FindFirstChildWhichIsA("Script", true) then
											if not child:FindFirstChildWhichIsA("LocalScript", true) then
												child:Destroy()
											end
										end
									end
								end

								local tbl32 = {}

								for _, child in v52(v75:GetChildren()) do
									if child:IsA("BasePart") then
										if child.Name ~= "HumanoidRootPart" then
											if tbl26[child.Name] then
												local v76 = v74:FindFirstChild(child.Name)

												if v76 then
													if tbl28.isBody(v76, v74) then
														local v77, v78 = tbl28.copySurface(v76, child)

														if v77 then
															tbl32[child.Name] = true
														else
															tbl28.visualFallback(v74, v76, child)
															tbl32[child.Name] = true
															tbl29.LocalVisuals = (tbl29.LocalVisuals or 0) + 1
															v58("[Appearance] " .. child.Name .. ": using local visual; " .. v55(v78))
														end
													else
														v39.insert(tbl29.BodyErrors, child.Name)
													end

													continue
												end

												v39.insert(tbl29.BodyErrors, child.Name)
											end
										end
									end
								end

								tbl28.fitGeometry(v74, v75, tbl32)
								local n57 = 0

								for _, child in v52(v75:GetChildren()) do
									if not child:IsA("Accessory") then
										if not child:IsA("Shirt") then
											if not child:IsA("Pants") then
												if not child:IsA("ShirtGraphic") then
													if not child:IsA("BodyColors") then
														if not child:IsA("CharacterMesh") then
															continue
														end
													end
												end
											end
										end
									end

									n57 += 1

									local function fn31()
										local clone = child:Clone()
										clone:SetAttribute("Copier_CopiedItem", true)
										if clone:IsA("Accessory") then
											return tbl28.attach(v74, clone)
										end
										clone.Parent = v74
										return clone
									end

									local v76, v77 = v57(fn31)

									if v76 then
										if v77 then
											v39.insert(tbl29.Items, { Key = child.ClassName .. ":" .. n57, Instance = v77 })
										end
									end
								end

								for k in v51(tbl32) do
									local v76 = v74:FindFirstChild(k)
									local v77 = v75:FindFirstChild(k)

									if v76 then
										if v77 then
											v76.Color = v77.Color
										end
									end
								end
							end

							local function fn31(arg4)
								return v55(arg4)
							end

							local ok, result = xpcall(fn30, fn31)

							local function fn32()
								humanoid.RequiresNeck = requiresNeck
							end

							v57(fn32)
							if not ok then
								local function fn33()
									humanoid.AutomaticScalingEnabled = automaticScalingEnabled
								end

								v57(fn33)
								error(result, 0)
							end
							return tbl29
						end

						local function fn30(arg2)
							local v74, v75 = v57(function()
								return Players:GetHumanoidDescriptionFromUserIdAsync(arg2)
							end)

							if not v74 then
								v74, v75 = v57(function()
									return Players:GetHumanoidDescriptionFromUserId(arg2)
								end)
							end

							if v74 then
								if v75 then
									return v75
								end
							end

							error("Avatar unavailable: " .. v55(v75), 0)
							return v75
						end

						local function fn31(arg2, arg3)
							local v74, v75 = v57(function()
								return Players:CreateHumanoidModelFromDescriptionAsync(arg2, arg3)
							end)

							if not v74 then
								v74, v75 = v57(function()
									return Players:CreateHumanoidModelFromDescription(arg2, arg3)
								end)
							end

							if v74 then
								if v75 then
									return v75
								end
							end

							error("The avatar model could not be created: " .. v55(v75), 0)
							return v75
						end

						local function fn32(arg2)
							local flag5 = arg2:FindFirstChild("UpperTorso") ~= nil

							if arg2:FindFirstChild("Torso") ~= nil then
							elseif flag5 then
								return v49.HumanoidRigType.R15
							end

							return v49.HumanoidRigType.R6
						end

						local flag5 = false

						local function fn33(arg2, arg3)
							if flag5 then
								return false, "already applying an avatar"
							end
							flag5 = true

							local v74, v75 = v57(function()
								if not arg2:WaitForChild("Humanoid", 8) then
									error("character has no Humanoid", 0)
								end

								local v74 = fn30(arg3)
								local v75 = fn31(v74, fn32(arg2))
								local v76, v77 = v57(tbl28.apply, arg2, v75)
								v75:Destroy()
								v74:Destroy()
								if v76 then
									return
								end
								error(v77, 0)
							end)

							flag5 = false
							if v74 then
								return true, "applied"
							end
							return false, v55(v75)
						end

						local function fn34(arg2)
							local str4 = v55(arg2 or ""):gsub("^%s+", ""):gsub("%s+$", ""):gsub("^@", "")

							if str4 ~= "" then
								local v74 = v56(str4)

								if v74 then
									if v74 > 0 then
										return v38.floor(v74)
									end
								end

								local v75, v76 = v57(function()
									return Players:GetUserIdFromNameAsync(str4)
								end)

								if v75 then
									if v53(v76) == "number" then
										return v76
									end
								end

								return nil, "no user called '" .. str4 .. "'"
							end

							return nil, "enter a username or user ID"
						end

						return { Apply = fn33, Resolve = fn34 }
					end
				end
			end
		end
	end

	local fn29, fn30, flag5, fn31, fn32, fn33, fn34, fn35

	do
		do
			local v72

			do
				do
					local v73

					do
						local addButton, tbl26, n51, callback

						do
							local fn36

							do
								do
									v72 = fn28()

									localPlayer.CharacterAdded:Connect(function(character)
										v42.wait(0.2)
										local v74 = v56(tbl25.CopyUserId)

										if v74 then
											if v74 > 0 then
												local v75, v76 = v72.Apply(character, v74)

												if not v75 then
													v58("[ByteSense] avatar copy failed: " .. v55(v76))
												end
											end
										end

										if tbl25.Headless then
											fn23(character)
										end

										if tbl25.Korblox then
											fn25(character)
										end

										for _, clientAccessory in v52(tbl25.ClientAccessories) do
											v42.wait(0.05)
											fn27(clientAccessory)
										end
									end)

									do
										local v74
										v74, v73 = fn22(v65)
										v74:AddSection("Special Looks")

										v74:AddParagraph({
											Title = "Client-side only",
											Description = "Only you can see these. Headless and Korblox re-apply after every respawn and are saved in configs.",
										})

										v74:AddButton({
											Title = "Apply Headless",
											Tooltip = "Hides your head and face accessories every frame.",
											Callback = function()
												if localPlayer.Character then
													fn23(localPlayer.Character)
													tbl25.Headless = true

													v63:Notify({
														Title = "Headless On",
														Content = "Kept on every frame. Persists on respawn.",
														Type = "success",
														Duration = 2,
													})

													return
												end
											end,
										})

										v74:AddButton({
											Title = "Remove Headless",
											Tooltip = "Shows your head again.",
											Callback = function()
												fn24(localPlayer.Character)
												tbl25.Headless = false
												v63:Notify({ Title = "Headless Off", Content = "Head visibility restored.", Type = "info", Duration = 2 })
											end,
										})

										v74:AddButton({
											Title = "Apply Korblox",
											Tooltip = "Replaces your right leg with the Korblox leg.",
											Callback = function()
												if localPlayer.Character then
													fn25(localPlayer.Character)
													tbl25.Korblox = true
													v63:Notify({ Title = "Korblox On", Content = "Will persist on respawn.", Type = "success", Duration = 2 })
													return
												end
											end,
										})

										v74:AddButton({
											Title = "Remove Korblox",
											Tooltip = "Brings back your normal right leg.",
											Callback = function()
												fn26(localPlayer.Character)
												tbl25.Korblox = false
												v63:Notify({ Title = "Korblox Off", Content = "Right leg visibility restored.", Type = "info", Duration = 2 })
											end,
										})
									end
								end

								v73:AddSection("Copy Avatar")

								do
									local v74 = v73:AddInput({
										Title = "Username or User ID",
										Placeholder = "e.g. Roblox or 1",
										Tooltip = "Whose avatar to copy. A username or a numeric user ID both work.",
									})

									local v75 = v73:AddParagraph({
										Title = "Copied avatar",
										Description = "None",
									})

									fn36 = function(arg)
										v57(function()
											v75:Set(arg)
										end)
									end

									v56(tbl25.CopyUserId)

									v73:AddButton({
										Title = "Copy Avatar",
										Style = "primary",
										ButtonText = "Copy",
										Tooltip = "Puts that user's avatar (body, clothes, accessories) on your character. Only you see it. It re-applies on respawn and saves in configs.",
										Callback = function()
											local character = localPlayer.Character
											if not character then
												return
											end

											v42.spawn(function()
												local v76, v77 = v72.Resolve(v74:Get())

												if v76 then
													fn36("Applying user " .. v76 .. "...")
													local v78, v79 = v72.Apply(character, v76)

													if v78 then
														tbl25.CopyUserId = v76
														fn36("User " .. v76)

														if tbl25.Headless then
															fn23(character)
														end

														if tbl25.Korblox then
															fn25(character)
														end

														for _, clientAccessory in v52(tbl25.ClientAccessories) do
															v42.wait(0.05)
															fn27(clientAccessory)
														end

														v63:Notify({
															Title = "Avatar Copied",
															Content = "Applied user " .. v76 .. ". Persists on respawn.",
															Type = "success",
															Duration = 3,
														})

														return
													end

													local str4

													if (v56(tbl25.CopyUserId) or 0) > 0 then
														str4 = "User " .. tbl25.CopyUserId
													else
														str4 = "None"
													end

													fn36(str4)
													v63:Notify({ Title = "Copy failed", Content = v79, Type = "error", Duration = 4 })
													return
												end

												v63:Notify({ Title = "Copy Avatar", Content = v77, Type = "error", Duration = 3 })
											end)
										end,
									})
								end
							end

							addButton = v73.AddButton

							tbl26 = {
								Title = "Stop Copying",
								Tooltip = "Stops re-applying the copied avatar. Your own avatar comes back when you respawn (a copy can't be undone in place).",
							}

							callback = function()
								tbl25.CopyUserId = 0
								fn36("None (respawn to restore your avatar)")

								v63:Notify({
									Title = "Copy Avatar",
									Content = "Stopped. Respawn to get your own avatar back.",
									Type = "info",
									Duration = 3,
								})
							end
						end

						tbl26.Callback = callback
						addButton(v73, tbl26)
					end

					do
						local str4 = ""
						v73:AddSection("Accessories")

						v73:AddInput({
							Title = "Accessory Asset ID",
							Placeholder = "e.g. 1234567890",
							Tooltip = "Any accessory's asset ID (the number in its catalog link). It's loaded client-side and welded to your head.",
							Callback = function(arg)
								str4 = arg
							end,
						})

						v73:AddButton({
							Title = "Add Accessory",
							Style = "primary",
							ButtonText = "Add",
							Tooltip = "Adds the accessory above. It re-applies on respawn and is saved in configs.",
							Callback = function()
								local v74 = v56((str4 or ""):match("%d+"))

								if v74 then
									local v76, v77 = fn27(v74)

									if v76 then
										v39.insert(tbl25.ClientAccessories, v74)

										v63:Notify({
											Title = "Accessory Added",
											Content = "ID " .. v74 .. " equipped.",
											Type = "success",
											Duration = 3,
										})

										return
									end

									v63:Notify({ Title = "Failed", Content = v77 or "Could not add accessory.", Type = "error", Duration = 3 })
									return
								end

								v63:Notify({ Title = "Invalid ID", Content = "Enter a valid numeric Asset ID.", Type = "error", Duration = 2 })
							end,
						})
					end

					do
						v73:AddButton({
							Title = "Remove Added Accessories",
							Style = "danger",
							ButtonText = "Remove",
							Tooltip = "Removes only the accessories added here. Your real avatar items are left alone.",
							Callback = function()
								tbl25.ClientAccessories = {}
								local character = localPlayer.Character

								if character then
									for _, child in v52(character:GetChildren()) do
										if not child:IsA("Accessory") then
											if not child:IsA("Hat") then
												continue
											end
										end

										if child:GetAttribute("ByteSenseClient") then
											child:Destroy()
										end
									end
								end

								v63:Notify({ Title = "Cleared", Content = "Added accessories removed.", Type = "info", Duration = 2 })
							end,
						})

						ByteNet = {
							API_BASE = str2,
							TOKEN = str3,
							VERSION = "3.2.5",
							FOLDER = "ByteHubConfigs",
						}

						do
							local function configured()
								local flag6 = v53(ByteNet.API_BASE) == "string"

								if flag6 then
									flag6 = ByteNet.API_BASE:match("^https?://") ~= nil
									if flag6 then
										return not ByteNet.API_BASE:find("YOUR%-SITE")
									end
								end

								return flag6
							end

							local v74 = ByteNet

							v74.configured = configured
						end
					end
				end

				local function fn36()
					if v53(request) ~= "function" then
						if v53(http_request) ~= "function" then
							local v73 = v53(syn)
							local v74

							if v73 ~= "table" or v53(syn.request) ~= "function" then
								v74 = http

								if v73 then
									if v53(v74) == "table" then
										if v53(http.request) == "function" then
											return http.request
										end
									end

									if v53(fluxus) == "table" then
										if v53(fluxus.request) == "function" then
											return fluxus.request
										end
									end

									return nil
								end
							end

							return syn.request
						end

						return http_request
					end

					return request
				end

				ByteNet.request = function(arg, arg2, arg3, arg4)
					local v73 = arg
					local v74 = arg2
					local v75 = arg3
					local tbl26 = arg4

					if ByteNet.configured() then
						local str4 = ByteNet.API_BASE .. v74
						local v76 = fn36()

						if v76 then
							local tbl27 = { ["Content-Type"] = "application/json" }
							tbl26 = tbl26 or {}

							for k, v77 in v51(tbl26) do
								tbl27[k] = v77
							end

							local tbl28 = { Url = str4, Method = v73, Headers = tbl27 }
							local json

							if v75 ~= nil then
								json = HttpService:JSONEncode(v75) or nil
							else
								json = nil
							end

							tbl28.Body = json
							local v77, v78 = v57(v76, tbl28)

							if v77 then
								if v53(v78) == "table" then
									local n52 = v56(v78.StatusCode)
									local flag6

									if n52 then
										flag6 = n52 >= 200 and n52 < 300
									else
										n52 = 0
										flag6 = n52 >= 200
									end

									return flag6, n52, v55(v78.Body or "")
								end
							end

							return false, 0, v55(v78)
						end

						if v73 ~= "GET" then
							return false, 0, "your executor has no request function"
						end

						local function fn37()
							return v37:HttpGet(str4)
						end

						local v77, v78 = v57(fn37)
						local n53

						if v77 then
							n53 = 200
							if v78 then
								return v77, n53, v78
							end
						else
							n53 = 0
						end

						return v77, n53, (v55(v78))
					end

					return false, 0, "API_BASE is not set in the script"
				end
			end

			do
				do
					ByteNet.getJSON = function(arg)
						local get, v73, v74 = ByteNet.request("GET", arg)

						if get then
							local v75, v76 = v57(function()
								return HttpService:JSONDecode(v74)
							end)

							if v75 then
								return v76
							end
							return nil, "the site sent something that isn't JSON"
						end

						if v73 ~= 429 then
							if v73 > 0 then
								return nil, "HTTP " .. v73
							end
							return nil, v74
						end

						return nil, "rate limited, try again in a minute"
					end

					do
						local str4 = ByteNet.FOLDER .. "/_telemetry.txt"
						local str5 = ByteNet.FOLDER .. "/_id.txt"
						local flag6 = v53(readfile) == "function"
						local clientId

						if flag6 then
							local flag7 = v53(writefile) == "function"

							if flag7 then
								local flag8 = v53(isfile) == "function"

								local function telemetryEnabled()
									if flag8 then
										local v73, v74 = v57(function()
											if isfile(str4) then
												local v73 = readfile(str4)
												if v73 then
													return v73
												end
											end

											return "on"
										end)

										return not (v73 and v55(v74):match("off"))
									end

									return true
								end

								ByteNet.telemetryEnabled = telemetryEnabled

								ByteNet.setTelemetry = function(arg)
									if flag8 then
										local v73 = writefile
										local str6

										if arg then
											str6 = "on"
										else
											str6 = "off"
										end

										v57(v73, str4, str6)
										return
									end
								end

								clientId = function()
									if ByteNet._id then
										return ByteNet._id
									end
									local match = nil

									if flag8 then
										v57(function()
											if isfile(str5) then
												match = readfile(str5):match("[%w%-]+")
												return
											end
										end)
									end

									if not match or #match < 8 then
										match = HttpService:GenerateGUID(false)

										if flag8 then
											v57(function()
												if v53(isfolder) == "function" then
													if v53(makefolder) == "function" then
														if not isfolder(ByteNet.FOLDER) then
															makefolder(ByteNet.FOLDER)
														end
													end
												end

												writefile(str5, match)
											end)
										end
									end

									ByteNet._id = match
									return match
								end
							else
								local v73 = flag7

								local function telemetryEnabled()
									if v73 then
										local v74, v75 = v57(function()
											if isfile(str4) then
												local v74 = readfile(str4)
												if v74 then
													return v74
												end
											end

											return "on"
										end)

										return not (v74 and v55(v75):match("off"))
									end

									return true
								end

								ByteNet.telemetryEnabled = telemetryEnabled

								ByteNet.setTelemetry = function(arg)
									if v73 then
										local v74 = writefile
										local str6

										if arg then
											str6 = "on"
										else
											str6 = "off"
										end

										v57(v74, str4, str6)
										return
									end
								end

								clientId = function()
									if ByteNet._id then
										return ByteNet._id
									end
									local match = nil

									if v73 then
										v57(function()
											if isfile(str5) then
												match = readfile(str5):match("[%w%-]+")
												return
											end
										end)
									end

									if not match or #match < 8 then
										match = HttpService:GenerateGUID(false)

										if v73 then
											v57(function()
												if v53(isfolder) == "function" then
													if v53(makefolder) == "function" then
														if not isfolder(ByteNet.FOLDER) then
															makefolder(ByteNet.FOLDER)
														end
													end
												end

												writefile(str5, match)
											end)
										end
									end

									ByteNet._id = match
									return match
								end
							end
						else
							local v73 = flag6

							local function telemetryEnabled()
								if v73 then
									local v74, v75 = v57(function()
										if isfile(str4) then
											local v74 = readfile(str4)
											if v74 then
												return v74
											end
										end

										return "on"
									end)

									return not (v74 and v55(v75):match("off"))
								end

								return true
							end

							ByteNet.telemetryEnabled = telemetryEnabled

							ByteNet.setTelemetry = function(arg)
								if v73 then
									local v74 = writefile
									local str6

									if arg then
										str6 = "on"
									else
										str6 = "off"
									end

									v57(v74, str4, str6)
									return
								end
							end

							clientId = function()
								if ByteNet._id then
									return ByteNet._id
								end
								local match = nil

								if v73 then
									v57(function()
										if isfile(str5) then
											match = readfile(str5):match("[%w%-]+")
											return
										end
									end)
								end

								if not match or #match < 8 then
									match = HttpService:GenerateGUID(false)

									if v73 then
										v57(function()
											if v53(isfolder) == "function" then
												if v53(makefolder) == "function" then
													if not isfolder(ByteNet.FOLDER) then
														makefolder(ByteNet.FOLDER)
													end
												end
											end

											writefile(str5, match)
										end)
									end
								end

								ByteNet._id = match
								return match
							end
						end

						ByteNet.clientId = clientId
					end
				end

				ByteNet.gameName = function()
					if not ByteNet._gameName then
						local str4

						if v37.PlaceId ~= 10449761463 then
							local v73, v74 = v57(function()
								return v37:GetService("MarketplaceService"):GetProductInfo(v37.PlaceId)
							end)

							if v73 then
								if v53(v74) ~= "table" then
									str4 = "Place " .. v55(v37.PlaceId)
								else
									str4 = v55(v74.Name or "")

									if not str4 or str4 == "" then
										str4 = "Place " .. v55(v37.PlaceId)
										ByteNet._gameName = str4:sub(1, 40)
										return ByteNet._gameName
									end
								end
							else
								str4 = "Place " .. v55(v37.PlaceId)
								ByteNet._gameName = str4:sub(1, 40)
								return ByteNet._gameName
							end
						else
							str4 = "The Strongest Battlegrounds"
						end

						ByteNet._gameName = str4:sub(1, 40)
					end
					return ByteNet._gameName
				end

				fn13("Welcome", function()
					local v73, v74 = fn22(v64)
					v73:AddSection("Welcome")

					v73:AddParagraph({
						Title = "ByteSense v" .. ByteNet.VERSION,
						Description = "Hey " .. localPlayer.DisplayName .. "! Every feature starts OFF and every key starts unbound, so nothing happens until you set it up. Hover (or hold, on mobile) any option to see what it does.",
					})

					v73:AddParagraph({
						Title = "Quick start",
						Description = [[1. Insert opens and closes this menu.
2. Pick a tech, switch it on and bind a key.
3. Save it in Config, and set it to autoload.
4. Share or grab setups in Cloud Configs.]],
					})

					v73:AddSection("Live Stats")
					local v75 = v73
					local addParagraph = v73.AddParagraph
					local tbl26 = { Title = "Community" }
					local description

					if ByteNet.configured() then
						description = "Loading..."
					else
						description = "Set BYTESENSE_API at the top of the script to show live stats."
					end

					tbl26.Description = description
					local v76 = addParagraph(v75, tbl26)

					local function fn36()
						if ByteNet.configured() then
							local stats, v77 = ByteNet.getJSON("/api/stats")

							v57(function()
								if stats then
									local n57 = v56(stats.total) or 0
									local n58

									if stats.active then
										n58 = v56(stats.active.now) or 0
									else
										n58 = 0
									end

									local n59 = 0

									if stats.executions then
										if v53(stats.executions.values) == "table" then
											n59 = v56(stats.executions.values[#stats.executions.values]) or 0
										end
									end

									local tbl27

									if v53(stats.active) ~= "table" then
										tbl27 = {}
									else
										tbl27 = stats.active or {}
									end

									local tbl28 = { ("Online now: %d"):format(n58) }

									if tbl27.peakToday then
										local n60 = #tbl28 + 1

										tbl28[n60] = ("Peak today: %d   ·   Users today: %d"):format(v56(tbl27.peakToday) or 0, v56(tbl27.uniqueToday) or 0)
									end

									if v53(tbl27.peakAll) == "table" then
										tbl28[#tbl28 + 1] = ("All-time peak: %d"):format(v56(tbl27.peakAll.n) or 0)
									end

									if v53(tbl27.games) == "table" then
										if #tbl27.games > 0 then
											local tbl29 = {}

											t_1 = 1

											for i = 1, v38.min(3, #tbl27.games) do
												local v78 = tbl27.games[i]
												local str4 = v55(v78.name or "?")

												if str4 == "The Strongest Battlegrounds" then
													str4 = "TSB"
												end

												tbl29[#tbl29 + 1] = ("%s %d"):format(str4:sub(1, 22), v56(v78.n) or 0)
											end

											t_1 = t_0
											tbl28[#tbl28 + 1] = "Playing: " .. v39.concat(tbl29, "  ·  ")
										end
									end

									tbl28[#tbl28 + 1] = ("Executions: %s total  ·  %s today"):format(v55(n57), v55(n59))
									v76:Set(v39.concat(tbl28, "\n"))
									return
								end

								v76:Set("Couldn't reach the site (" .. v55(v77) .. ").")
							end)

							return
						end
					end

					local function fn37()
						v42.wait(4)

						while true do
							if v63:IsOpen() then
								fn36()
							end

							v42.wait(30)
						end
					end

					v42.spawn(fn37)

					v73:AddButton({
						Title = "Refresh Stats",
						Tooltip = "Fetches the latest numbers from the site.",
						Callback = function()
							v42.spawn(fn36)
						end,
					})

					local function fn38()
						if v53(setclipboard) == "function" then
							if ByteNet.configured() then
								setclipboard(ByteNet.API_BASE)
								v63:Notify({ Title = "Copied", Content = "Website link copied.", Type = "success", Duration = 2 })
								return
							end
						end
					end

					v73:AddButton({
						Title = "Copy Website Link",
						Tooltip = "Copies the site address to your clipboard.",
						Callback = fn38,
					})

					v73:AddSection("Privacy")

					local function fn39(arg)
						ByteNet.setTelemetry(arg)
					end

					v73:AddToggle({
						Title = "Send Anonymous Usage Stats",
						Default = ByteNet.telemetryEnabled(),
						Tooltip = "Counts one execution per session (no username or user ID is sent). Live players are counted by Junkie, not by this setting. Saved on your PC, not in profiles; takes effect from your next run.",
						Callback = fn39,
					})

					v74:AddSection("Changelog")

					for _, v77 in v52({
						{
							"v3.2.5",
							"• Mobile buttons: always pulled onto the screen (spots saved on PC no longer end up off-screen on a phone), default layout fits short phone screens, they stay on screen when you rotate, and Solitude / Target Lock button spots now save in configs",
						},
						{
							"v3.2.4",
							"• Live users: you drop off the count instantly when you leave/teleport, Welcome tab shows peak today, all-time peak, users today and which games people are in (needs the new site worker)",
						},
						{
							"v3.2.3",
							"• Cloud Configs: uploads show up instantly and can't overwrite each other (needs the new site worker), much faster list (only downloads the config you pick), mobile button positions aren't shared",
						},
						{
							"v3.2.2",
							"• Solitude Tech: the jump now actually jumps (it only sent a key press before), plus Jump Boost",
						},
						{
							"v3.2.1",
							"• Solitude Tech: Camera Lock (aims straight at the target, up/down too), aim height and keep-locked-after time",
						},
						{
							"v3.2",
							"• New tech: Solitude Tech - jump, dash, then straight -> turn -> straight -> turn (all timings and turn strengths adjustable), with keybind, mobile button, magnet and Teleport Then Magnet",
						},
						{
							"v3.1.6",
							"• Fixed constant \"attempt to call a nil value\" errors (Black Flash, Auto Skill, Headless and more): obfuscator macro stubs removed",
						},
						{
							"v3.1.5",
							"• Auto Black Flash: added Metal Bat, Wild Psychic and Martial Artist M1s, plus missing Garou / Genos / Sonic hits",
						},
						{ "v3.1.4", "• Main script no longer needs a key" },
						{
							"v3.1.3",
							[[• Fixed dashes sometimes playing the animation without moving (Supa Dash cancel / ragdoll deleted the game's RootAttachment)
• Supa cancel can't cut off your next dash any more
• Dripz auto jump keeps your dash speed
• Per-frame errors are caught and reported once in F9 instead of spamming]],
						},
						{
							"v3.1.2",
							"• Fixed Teleport Then Magnet not teleporting: it no longer needs Magnet switched on, and no longer waits for a dash animation unless you turn on Wait For Dash Animation",
						},
						{
							"v3.1.1",
							"• Teleport First: Show Teleport Info (says how far you were teleported or why it didn't) and Show My Animations (finds your dash animation IDs)",
						},
						{
							"v3.1",
							"• New Targeting tab: Target Lock - press a key to lock onto one person, every feature then only targets them (follows respawns, optional highlight)\n• Cam Lock: Stay On First Target (no more switching to whoever is closest)",
						},
						{
							"v3.0.2",
							"• Fixed Dripz Auto Activate not dashing: it now does the full tech (dash included) by default. Old behaviour = Auto Mode: Movement Only\n• Live users fixed (needs the new site worker)",
						},
						{
							"v3.0.1",
							"• Magnet: Only While Dashing (on by default) - pulls only while your dash animation plays, and stops for that use once the dash ends",
						},
						{
							"v3.0",
							[[• Magnet: Teleport Then Magnet (teleports you to the target at a chosen stage, magnet takes over after)
• All tabs have icons now
• Main script loads the UI library itself
• Less work per frame: Black Flash target lookup cached, prediction ignores animations while off, Render Distance turns on without a freeze]],
						},
						{
							"v2.9.2",
							[[• Loading fixes: UI library downloads retry across 3 mirrors and fall back to a saved copy, key server errors no longer kill the script
• Loading status / error message shown on screen
• One broken tab no longer stops the whole menu loading
• Re-executing cleanly replaces the old menu (no more double UI / doubled features)]],
						},
						{
							"v2.9.1",
							"• Dripz Dash Auto Activate: runs off your dash animation with a target in range, with ping compensation and a live timing readout",
						},
						{
							"v2.9",
							[[• Big performance pass: FPS Booster, Render Distance and Black Flash VFX no longer create a thread for every effect the game spawns (one shared, frame-budgeted queue)
• Black Flash VFX colour scans only the map, in small steps (no freeze when toggling)
• Anti Skill, Server Position, Cam Lock status, Supa cooldown and HUD widgets do less work per frame]],
						},
						{
							"v2.8",
							[[• Mobile buttons: just drag them anywhere (Circle / Pill / Card styles)
• Black Flash dash tracker: block + track them around you, punch once they're close, with a time-in-range limit
• Better prediction: measured velocity, editable dash IDs, speed detection, camera follow
• View Server Position (Defense tab)]],
						},
						{
							"v2.7",
							[[• Welcome tab with live stats and this changelog
• Cloud Configs: browse, load and share setups from the website
• Anonymous usage stats (opt-out above)]],
						},
						{ "v2.6", "• Streamer Mode: hides every username, display name and avatar on your screen" },
						{
							"v2.5",
							[[• Big optimisation pass (Black Flash colour, headless, target finding, ragdoll check)
• FPS Booster: Potato level, Auto Boost, render distance, compatibility lighting, low mesh detail, reduced particles
• No more game ID check]],
						},
						{
							"v2.4",
							[[• Ragdoll check for everything (Config > Ragdoll Safety)
• Magnet: when it starts (ILT, Oreo, Dripz, Lix)
• Loop Dash removed for now]],
						},
						{
							"v2.3",
							[[• Magnet for every tech, 5 methods, aim offsets and lead
• Balanced two-column layout
• Live FPS graph]],
						},
						{
							"v2.2",
							[[• Redesigned mobile buttons (Edit Layout, sizes, themes)
• Black Flash mobile button
• Fixed: Dripz / ILT / Oreo leaving jump held (surprise uppercuts)]],
						},
						{
							"v2.1",
							[[• Black Flash dash prediction + Block Until In Range
• Auto-block range visualiser
• Avatar copier, Instant Twisted rework + Randomize
• FPS Booster tab]],
						},
						{
							"v2.0",
							[[• Everything off and unbound by default
• Tooltips on every option
• New config system (validation, autoload, import/export)
• HUD widgets]],
						},
					}) do
						v74:AddParagraph({ Title = v77[1], Description = v77[2] })
					end
				end)

				fn13("Server Position", function()
					local misc = tbl15.Misc
					local Stats = v37:GetService("Stats")
					local tbl26 = { hist = {}, size = 0, head = 0, conn = nil }
					tbl26.parts = nil
					local n51 = 240
					local tbl27 = { t = -1, v = 0 }

					local function fn36()
						local v73 = v41.clock()
						if not (v73 - tbl27.t < 0.5) then
							tbl27.t = v73
							local n53 = 0

							v57(function()
								n53 = Stats.Network.ServerStatsItem["Data Ping"]:GetValue()
							end)

							if not n53 or n53 <= 0 then
								v57(function()
									n53 = localPlayer:GetNetworkPing() * 2000
								end)
							end

							tbl27.v = v56(n53) or 0
						end
						return tbl27.v
					end

					local function fn37(arg)
						local n54 = v41.clock() - arg
						local v73 = nil
						t_1 = 1
						N_1 = tbl26.size - 1 + 0
						e_1 = 0 - t_1
						e_1 = e_1 + t_1
						local v74, v75, exitTo

						if t_1 <= 0 then
							if e_1 >= N_1 then
								local v76 = e_1
								v74 = tbl26.hist[(tbl26.head - 1 - v76) % n51 + 1]

								if v74 then
									while true do
										if v74.t <= n54 then
											v73 = v74
										else
											v73 = v74
											e_1 = e_1 + t_1
											if t_1 <= 0 then
												break
											end

											if e_1 <= N_1 then
												v75 = e_1
												v74 = tbl26.hist[(tbl26.head - 1 - v75) % n51 + 1]
												if v74 then
													continue
												end
												e_1 = e_0
												N_1 = N_0
												t_1 = t_0
												return v73.cf
											end
										end
										e_1 = e_0
										N_1 = N_0
										t_1 = t_0
										return v73.cf
									end

									if e_1 >= N_1 then
										v75 = e_1
										v74 = tbl26.hist[(tbl26.head - 1 - v75) % n51 + 1]

										if v74 then
											exitTo = nil

											while true do
												if v74.t <= n54 then
													exitTo = 1
												else
													v73 = v74
													e_1 = e_1 + t_1

													if t_1 <= 0 then
														exitTo = 2
														break
													elseif e_1 <= N_1 then
														v75 = e_1
														v74 = tbl26.hist[(tbl26.head - 1 - v75) % n51 + 1]
														if v74 then
															continue
														end
													end
												end
												break
											end

											if exitTo == 1 then
												v73 = v74
											elseif exitTo == 2 then
												if e_1 >= N_1 then
													v75 = e_1

													while true do
														v74 = tbl26.hist[(tbl26.head - 1 - v75) % n51 + 1]

														if v74 then
															exitTo = nil

															while true do
																if v74.t <= n54 then
																	exitTo = 1
																else
																	v73 = v74
																	e_1 = e_1 + t_1

																	if t_1 <= 0 then
																		exitTo = 2
																		break
																	elseif e_1 <= N_1 then
																		v75 = e_1
																		v74 = tbl26.hist[(tbl26.head - 1 - v75) % n51 + 1]
																		if v74 then
																			continue
																		end
																	end
																end
																break
															end

															if exitTo == 1 then
																v73 = v74
																break
															elseif exitTo == 2 then
																if e_1 >= N_1 then
																	v75 = e_1
																	continue
																end
															end
														end
														break
													end
												end
											end
										end
									end
									e_1 = e_0
									N_1 = N_0
									t_1 = t_0
								else
									e_1 = e_0
									N_1 = N_0
									t_1 = t_0
									return v73
								end
							else
								e_1 = e_0
								N_1 = N_0
								t_1 = t_0
								return v73
							end

							return v73.cf
						else
							if not (e_1 <= N_1) then
								e_1 = e_0
								N_1 = N_0
								t_1 = t_0
								return v73
							end

							v74 = tbl26.hist[(tbl26.head - 1 - e_1) % n51 + 1]

							if not v74 then
								e_1 = e_0
								N_1 = N_0
								t_1 = t_0
								return v73
							end

							exitTo = nil

							while true do
								if v74.t <= n54 then
									exitTo = 1
								else
									v73 = v74
									e_1 = e_1 + t_1

									if t_1 <= 0 then
										exitTo = 2
										break
									elseif e_1 <= N_1 then
										v75 = e_1
										v74 = tbl26.hist[(tbl26.head - 1 - v75) % n51 + 1]
										if v74 then
											continue
										end
									end
								end
								break
							end

							if exitTo == 1 then
								v73 = v74
							elseif exitTo == 2 then
								if e_1 >= N_1 then
									v75 = e_1

									while true do
										v74 = tbl26.hist[(tbl26.head - 1 - v75) % n51 + 1]

										if v74 then
											exitTo = nil

											while true do
												if v74.t <= n54 then
													exitTo = 1
												else
													v73 = v74
													e_1 = e_1 + t_1

													if t_1 <= 0 then
														exitTo = 2
														break
													elseif e_1 <= N_1 then
														v75 = e_1
														v74 = tbl26.hist[(tbl26.head - 1 - v75) % n51 + 1]
														if v74 then
															continue
														end
													end
												end
												break
											end

											if exitTo == 1 then
												v73 = v74
												break
											elseif exitTo == 2 then
												if e_1 >= N_1 then
													v75 = e_1
													continue
												end
											end
										end
										break
									end
								end
							end
						end

						e_1 = e_0
						N_1 = N_0
						t_1 = t_0
						return v73.cf
					end

					local function fn38()
						local currentCamera = Workspace.CurrentCamera
						local Part = v48.new("Part")
						Part.Name = "ByteSense_ServerPos"
						Part.Anchored = true
						Part.CanCollide = false
						Part.CanQuery = false
						Part.CanTouch = false

						Part.CastShadow = false
						Part.Transparency = 1
						Part.Size = Vector3.new(4, 5.5, 2)
						Part.Parent = currentCamera
						local SelectionBox = v48.new("SelectionBox")
						SelectionBox.Adornee = Part
						SelectionBox.Color3 = Color3.new(1, 0.5882353, 0.15686275)
						SelectionBox.LineThickness = 0.05
						SelectionBox.SurfaceColor3 = Color3.new(1, 0.5882353, 0.15686275)
						SelectionBox.SurfaceTransparency = 0.85
						SelectionBox.Parent = Part
						local Attachment = v48.new("Attachment")
						Attachment.Parent = Part
						local BillboardGui = v48.new("BillboardGui")
						BillboardGui.Size = UDim2.new(0, 170, 0, 34)
						BillboardGui.StudsOffset = Vector3.new(0, 4, 0)
						BillboardGui.AlwaysOnTop = true
						BillboardGui.Adornee = Part
						local TextLabel = v48.new("TextLabel")
						TextLabel.BackgroundTransparency = 1
						TextLabel.Size = UDim2.new(1, 0, 1, 0)
						TextLabel.Font = v49.Font.GothamBold
						TextLabel.TextSize = 13
						TextLabel.TextColor3 = Color3.new(1, 0.6666667, 0.27450982)
						TextLabel.TextStrokeTransparency = 0.35
						TextLabel.TextWrapped = true
						TextLabel.Parent = BillboardGui

						local function fn39()
							local v73 = BillboardGui
							v73.Parent = gethui() or v37:GetService("CoreGui")
						end

						if v57(fn39) then
						end

						BillboardGui.Parent = localPlayer:WaitForChild("PlayerGui")
						local Beam = v48.new("Beam")
						Beam.Color = v50.new(Color3.new(1, 0.5882353, 0.15686275))
						Beam.Transparency = NumberSequence.new(0.35)
						Beam.Width0 = 0.08
						Beam.Width1 = 0.08
						Beam.FaceCamera = true
						Beam.Attachment1 = Attachment
						Beam.Parent = Part
						tbl26.parts = { box = Part, sel = SelectionBox, gui = BillboardGui, label = TextLabel, beam = Beam }
					end

					local function stop()
						if tbl26.conn then
							tbl26.conn:Disconnect()
							tbl26.conn = nil
						end

						if tbl26.parts then
							v57(function()
								tbl26.parts.box:Destroy()
							end)

							v57(function()
								tbl26.parts.gui:Destroy()
							end)

							if tbl26.parts.myAtt then
								v57(function()
									tbl26.parts.myAtt:Destroy()
								end)
							end

							tbl26.parts = nil
						end

						local v73 = tbl26
						local v74 = tbl26
						tbl26.hist = {}
						v73.size = 0
						v74.head = 0
					end

					tbl26.stop = stop

					tbl26.start = function()
						tbl26.stop()

						if misc.ServerPosEnabled then
							fn38()
							tbl26.conn = RunService.RenderStepped:Connect(fn14("Server Position RenderStepped @6526", function(...) end))
							return
						end
					end

					v39.insert(tbl20, tbl26.start)

					localPlayer.CharacterAdded:Connect(function()
						if misc.ServerPosEnabled then
							v42.wait(0.5)
							tbl26.start()
							return
						end
					end)

					local defL = tbl24.DefL
					defL:AddSection("Server Position")

					local function fn39()
						tbl26.start()
					end

					tbl23.Toggle(defL, {
						Group = "Misc",
						Field = "ServerPosEnabled",
						Title = "View Server Position",
						Tip = "Shows an orange box where the server most likely sees you: your position one network delay ago, or the desync spot during an Anti Skill dodge. Only you can see it.",
						OnChange = fn39,
					})

					tbl23.Toggle(defL, {
						Group = "Misc",
						Field = "ServerPosLabel",
						Title = "Show Ping & Distance",
						Tip = "Label above the box with your ping and how far behind you the server is.",
					})

					tbl23.Toggle(defL, {
						Group = "Misc",
						Field = "ServerPosLine",
						Title = "Show Line",
						Tip = "A line from you to your server position.",
					})

					tbl23.Slider(defL, {
						Group = "Misc",
						Field = "ServerPosExtraMs",
						Title = "Extra Delay",
						Min = 0,
						Max = 300,
						Inc = 5,
						Suffix = "ms",
						Tip = "Adds extra delay on top of half your ping, if the box seems to run ahead of where you actually get hit.",
					})
				end)

				fn13("Streamer Mode", function()
					local streamer = tbl15.Streamer
					local StarterGui = v37:GetService("StarterGui")
					local TextChatService = v37:GetService("TextChatService")

					local tbl26 = {
						ids = {},
						nextId = 0,
						names = {},
						userIds = {},
						orig = v59({}, { __mode = "k" }),
						masked = v59({}, { __mode = "k" }),
						origImg = v59({}, { __mode = "k" }),
						watch = v59({}, { __mode = "k" }),
						hum = v59({}, { __mode = "k" }),
						conns = {},
						on = false,
					}

					local function alias(arg)
						if streamer.AliasStyle ~= "Hidden" then
							if streamer.AliasStyle ~= "???" then
								if arg ~= localPlayer then
									local nextId = tbl26.ids[arg.UserId]

									if not nextId then
										tbl26.nextId = tbl26.nextId + 1
										nextId = tbl26.nextId
										tbl26.ids[arg.UserId] = nextId
									end

									return "Player " .. nextId
								end

								return "You"
							end

							return "???"
						end

						return "Hidden"
					end

					tbl26.alias = alias

					local function fn36(arg)
						return (arg:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0"))
					end

					tbl26.rebuild = function()
						local names = {}
						local userIds = {}

						for _, player in v52(Players:GetPlayers()) do
							if player == localPlayer then
								if not streamer.HideSelf then
									continue
								end
							end

							local v73 = tbl26.alias(player)
							names[#names + 1] = { player.Name, "%f[%w_]" .. fn36(player.Name) .. "%f[^%w_]", nil, v73 }

							if player.DisplayName ~= player.Name then
								names[#names + 1] = { player.DisplayName, "%f[%w_]" .. fn36(player.DisplayName) .. "%f[^%w_]", nil, v73 }
							end

							userIds[#userIds + 1] = v55(player.UserId)
						end

						local function fn37(arg, arg2)
							return #arg[1] > #arg2[1]
						end

						v39.sort(names, fn37)
						local v73 = tbl26
						tbl26.names = names
						v73.userIds = userIds
					end

					tbl26.mask = function(arg)
						if not (v53(arg) ~= "string" or #arg < 3) then
							local flag6 = false
							local v73 = arg

							for k, name in v52(tbl26.names) do
								if #name[1] >= 3 then
									if v73:find(name[1], 1, true) then
										local str4, v74 = v73:gsub(name[2], "\1" .. v40.rep("\2", k) .. "\1")

										if v74 > 0 then
											flag6 = true
											v73 = str4
										end
									end
								end
							end

							if flag6 then
								return (v73:gsub("\1(\2+)\1", function(arg2)
									local v74 = tbl26.names[#arg2]

									if v74 then
										local v75 = v74[4]
										if v75 then
											return v75
										end
									end

									return "?"
								end))
							end
						end

						return arg
					end

					local function fn37(arg)
						if v53(arg) == "string" and arg ~= "" then
							for _, userId in v52(tbl26.userIds) do
								if arg:find("id=" .. userId, 1, true) or arg:find("Id=" .. userId, 1, true) then
									return true
								end
							end

							return false
						end

						return false
					end

					tbl26.apply = function(arg)
						local v73 = arg

						if tbl26.on then
							local text, v74, masked, masked2, n53, fn38

							if v73:IsA("TextLabel") or v73:IsA("TextButton") then
								text = v73.Text
								if text ~= tbl26.masked[v73] then
									v74 = tbl26.mask(text)

									if v74 ~= text then
										masked = tbl26.masked
										tbl26.orig[v73] = text
										masked[v73] = v74
										v73.Text = v74
									else
										masked2 = tbl26.masked
										tbl26.orig[v73] = nil
										masked2[v73] = nil
									end

									if not tbl26.watch[v73] then
										fn38 = function()
											tbl26.apply(v73)
										end

										tbl26.watch[v73] = v73:GetPropertyChangedSignal("Text"):Connect(fn38)
										return
									end
								end
							elseif streamer.HideAvatars then
								local image, n54, fn39

								if v73:IsA("ImageLabel") or v73:IsA("ImageButton") then
									image = v73.Image

									if image ~= "" then
										if fn37(image) then
											tbl26.origImg[v73] = image
											v73.Image = ""
										end
									end

									if not tbl26.watch[v73] then
										fn39 = function()
											tbl26.apply(v73)
										end

										tbl26.watch[v73] = v73:GetPropertyChangedSignal("Image"):Connect(fn39)
										return
									end
								end
							end

							return
						end
					end

					tbl26.scan = function(arg)
						if arg then
							for _, descendant in v52(arg:GetDescendants()) do
								v57(tbl26.apply, descendant)
							end

							return
						end
					end

					tbl26.watchRoot = function(arg)
						if arg then
							tbl26.scan(arg)

							tbl26.conns[#tbl26.conns + 1] = arg.DescendantAdded:Connect(function(descendant)
								if descendant:IsA("GuiObject") then
									v42.defer(function()
										if descendant.Parent then
											v57(tbl26.apply, descendant)
											return
										end
									end)

									return
								end
							end)

							return
						end
					end

					local function hideHumanoid(arg)
						if streamer.HideOverhead then
							if arg then
								local humanoid = arg:FindFirstChildOfClass("Humanoid")

								if not humanoid then
									humanoid = arg:WaitForChild("Humanoid", 5)
									if not humanoid then
										return
									end
								end

								if tbl26.on then
									if tbl26.hum[humanoid] == nil then
										tbl26.hum[humanoid] = humanoid.DisplayDistanceType
									end

									humanoid.DisplayDistanceType = v49.HumanoidDisplayDistanceType.None
									return
								end

								return
							end

							return
						end
					end

					tbl26.hideHumanoid = hideHumanoid

					local function hookCharacter(arg)
						v42.spawn(tbl26.hideHumanoid, arg)
						if streamer.MaskOverheadTags then
							tbl26.watchRoot(arg)
							return
						end
					end

					tbl26.hookCharacter = hookCharacter

					local function restore()
						tbl26.on = false
						local v73, v74, v75 = v52(tbl26.conns)
						e_1 = geniter({}, v73, v74, v75)

						for _, v76 in v73, v74, v75 do
							v76:Disconnect()
						end

						e_1 = e_0
						tbl26.conns = {}
						local v76, v77, v78 = v51(tbl26.watch)
						e_1 = geniter({}, v76, v77, v78)

						for k, v79 in v76, v77, v78 do
							v79:Disconnect()
							tbl26.watch[k] = nil
						end

						e_1 = e_0
						local v79, v80, v81 = v51(tbl26.orig)
						e_1 = geniter({}, v79, v80, v81)

						for k, v82 in v79, v80, v81 do
							if k.Parent then
								if k.Text == tbl26.masked[k] then
									v57(function()
										k.Text = v82
									end)
								end
							end
						end

						e_1 = e_0
						local v82, v83, v84 = v51(tbl26.origImg)
						e_1 = geniter({}, v82, v83, v84)
						local v85 = table.pack(e_1())

						if v85[1] then
							local v86 = v85[2]
							local v87 = v85[3]

							if v86.Parent then
								if v86.Image == "" then
									local function fn38()
										v86.Image = v87
									end

									v57(fn38)
								end
							end

							while true do
								local t72_110_d1_1 = table.pack(e_1())

								if t72_110_d1_1[1] then
									local v88 = t72_110_d1_1[2]
									local v89 = t72_110_d1_1[3]

									if v88.Parent then
										if v88.Image == "" then
											local function fn38()
												v88.Image = v89
											end

											v57(fn38)
										end
									end
								else
									break
								end
							end
						end

						e_1 = e_0
						local v86, v87, v88 = v51(tbl26.hum)
						e_1 = geniter({}, v86, v87, v88)

						for k, v89 in v86, v87, v88 do
							if k.Parent then
								local function fn38()
									k.DisplayDistanceType = v89
								end

								v57(fn38)
							end
						end

						e_1 = e_0

						tbl26.orig = v59({}, { __mode = "k" })
						tbl26.masked = v59({}, { __mode = "k" })
						tbl26.origImg = v59({}, { __mode = "k" })
						tbl26.hum = v59({}, { __mode = "k" })

						local function fn38()
							StarterGui:SetCoreGuiEnabled(v49.CoreGuiType.PlayerList, true)
						end

						v57(fn38)

						local function fn39()
							StarterGui:SetCoreGuiEnabled(v49.CoreGuiType.Chat, true)
						end

						v57(fn39)

						if tbl26.chatWas ~= nil then
							v57(function()
								TextChatService.ChatWindowConfiguration.Enabled = tbl26.chatWas
							end)

							tbl26.chatWas = nil
							return
						end
					end

					tbl26.restore = restore

					tbl26.refresh = function()
						tbl26.restore()

						if streamer.Enabled then
							tbl26.on = true
							tbl26.rebuild()

							if streamer.MaskMenu then
								tbl26.watchRoot(v63.Gui)
							end

							for _, player in v52(Players:GetPlayers()) do
								if player.Character then
									tbl26.hookCharacter(player.Character)
								end

								tbl26.conns[#tbl26.conns + 1] = player.CharacterAdded:Connect(tbl26.hookCharacter)
							end

							local n56 = #tbl26.conns + 1

							local function fn38(player)
								tbl26.rebuild()

								if streamer.MaskMenu then
									tbl26.scan(v63.Gui)
								end

								tbl26.conns[#tbl26.conns + 1] = player.CharacterAdded:Connect(tbl26.hookCharacter)
							end

							tbl26.conns[n56] = Players.PlayerAdded:Connect(fn38)
							local conns, n59, v73, connect, n60, fn39

							conns = tbl26.conns
							n59 = #tbl26.conns + 1
							local playerRemoving = Players.PlayerRemoving
							v73 = playerRemoving
							connect = playerRemoving.Connect

							fn39 = function()
								v42.defer(tbl26.rebuild)
							end

							conns[n59] = connect(v73, fn39)

							if streamer.HidePlayerList then
								local function fn40()
									StarterGui:SetCoreGuiEnabled(v49.CoreGuiType.PlayerList, false)
								end

								v57(fn40)
							end

							if streamer.HideChat then
								local function fn40()
									StarterGui:SetCoreGuiEnabled(v49.CoreGuiType.Chat, false)
								end

								v57(fn40)

								local function fn41()
									tbl26.chatWas = TextChatService.ChatWindowConfiguration.Enabled
									TextChatService.ChatWindowConfiguration.Enabled = false
								end

								v57(fn41)
								return
							end

							return
						end
					end

					v39.insert(tbl20, tbl26.refresh)
					local v73, v74 = fn22(v66)

					local function fn38()
						if streamer.Enabled then
							tbl26.refresh()
							return
						end
					end

					v73:AddSection("Streamer Mode")

					local v75 = tbl23.Toggle(v73, {
						Group = "Streamer",
						Field = "Enabled",
						Title = "Streamer Mode",
						Tip = "Hides everyone's usernames and display names on your screen (only you see the change). Choose what's hidden on the right.",
						OnChange = function()
							tbl26.refresh()
						end,
					})

					tbl23.Key(v73, {
						Group = "Streamer",
						Field = "Key",
						Title = "Toggle Key",
						Tip = tbl22.Key .. " Turns Streamer Mode on and off.",
					})

					tbl23.Dropdown(v73, {
						Group = "Streamer",
						Field = "AliasStyle",
						Title = "Show Names As",
						Values = { "Player #", "Hidden", "???" },
						Tip = "Player # = 'Player 1', 'Player 2'... (the same player keeps their number), you show as 'You'. Hidden / ??? = the same word for everyone.",
						OnChange = fn38,
					})

					tbl23.Toggle(v73, {
						Group = "Streamer",
						Field = "HideSelf",
						Title = "Hide My Name Too",
						Tip = "Also hides your own username, display name and avatar (menu profile, subtitle...).",
						OnChange = fn38,
					})

					v73:AddParagraph({
						Title = "How it works",
						Description = "Names are swapped for aliases on screen only. Dropdowns still target the right player, and everything is restored when you turn it off.",
					})

					v74:AddSection("What To Hide")

					tbl23.Toggle(v74, {
						Group = "Streamer",
						Field = "HideOverhead",
						Title = "Overhead Names",
						Tip = "Hides the name shown above every character.",
						OnChange = fn38,
					})

					tbl23.Toggle(v74, {
						Group = "Streamer",
						Field = "MaskOverheadTags",
						Title = "Overhead Name Tags",
						Tip = "Swaps names in custom tags/billboards attached to characters for aliases.",
						OnChange = fn38,
					})

					tbl23.Toggle(v74, {
						Group = "Streamer",
						Field = "MaskMenu",
						Title = "Menu, Widgets & Notifications",
						Tip = "Swaps names in this menu: target widget, Cam Lock status, player dropdowns, notifications, the window subtitle and profile.",
						OnChange = fn38,
					})

					tbl23.Toggle(v74, {
						Group = "Streamer",
						Field = "HideAvatars",
						Title = "Avatar Pictures",
						Tip = "Blanks player headshots in the menu (target widget, profile).",
						OnChange = fn38,
					})

					tbl23.Toggle(v74, {
						Group = "Streamer",
						Field = "HidePlayerList",
						Title = "Player List",
						Tip = "Hides the Roblox player list (top right).",
						OnChange = fn38,
					})

					tbl23.Toggle(v74, {
						Group = "Streamer",
						Field = "HideChat",
						Title = "Chat Window",
						Tip = "Hides the chat window, where names appear next to messages.",
						OnChange = fn38,
					})

					tbl23.OnBind("Streamer", "Key", function()
						if v75 then
							v75:Set(not streamer.Enabled)
							return
						end
					end, true)
				end)

				fn13("FPS Booster", function()
					local fps = tbl15.FPS
					local Lighting = v37:GetService("Lighting")
					local tbl26

					tbl26 = {
						store = {},
						conns = {},
						scanToken = 0,
						applyingPreset = false,
						widgets = {},
						set = function(arg, arg2, arg3, arg4)
							local v73 = tbl26.store[arg]
							local tbl27, fn36, fn37, v74, v75

							if v73 then
								tbl27 = v73[arg2]

								if not tbl27 then
									tbl27 = {}
									v73[arg2] = tbl27
								end
							else
								local v76 = v59({}, { __mode = "k" })
								tbl26.store[arg] = v76
								tbl27 = v76[arg2]

								if not tbl27 then
									tbl27 = {}
									v76[arg2] = tbl27
								end
							end
							if tbl27[arg3] == nil then
								fn37 = function()
									return arg2[arg3]
								end

								v74, v75 = v57(fn37)
								if not v74 then
									return
								end
								tbl27[arg3] = v75
							end
							fn36 = function()
								arg2[arg3] = arg4
							end

							v57(fn36)
						end,
						scale = function(arg, arg2, arg3, arg4)
							local v73 = tbl26.store[arg]
							local fn36, v74

							if v73 then
								v73 = v73[arg2]
								local v75

								if v73 then
									v73 = v73[arg3]
								end
								if v73 == nil then
									fn36 = function()
										return arg2[arg3]
									end

									v74, v75 = v57(fn36)
									v73 = v75
									if not v74 or v53(v73) ~= "number" then
										return
									end
								end
							elseif v73 == nil then
								fn36 = function()
									return arg2[arg3]
								end

								v74, v73 = v57(fn36)
								if not v74 or v53(v73) ~= "number" then
									return
								end
							end

							tbl26.set(arg, arg2, arg3, v73 * arg4)
						end,
						hstore = {},
						setHidden = function(arg, arg2, arg3, arg4)
							if v53(sethiddenproperty) ~= "function" then
								return false
							end
							local v73 = tbl26.hstore[arg]
							local tbl27, fn36, v74, v75, v76

							if v73 then
								tbl27 = v73[arg2]

								if not tbl27 then
									tbl27 = {}
									v73[arg2] = tbl27
								end

								if tbl27[arg3] == nil then
									if v53(gethiddenproperty) ~= "function" then
										fn36 = function()
											return arg2[arg3]
										end

										v74, v75 = v57(fn36)
										if not v74 then
											return false
										end
									else
										v76, v75 = v57(gethiddenproperty, arg2, arg3)

										if not v76 then
											fn36 = function()
												return arg2[arg3]
											end

											v74, v75 = v57(fn36)
											if not v74 then
												return false
											end
										end
									end

									tbl27[arg3] = v75
								end

								return (v57(sethiddenproperty, arg2, arg3, arg4))
							else
								local v77 = v59({}, { __mode = "k" })
								tbl26.hstore[arg] = v77
								tbl27 = v77[arg2]

								if not tbl27 then
									tbl27 = {}
									v77[arg2] = tbl27
								end

								if tbl27[arg3] ~= nil then
									return (v57(sethiddenproperty, arg2, arg3, arg4))
								end

								if v53(gethiddenproperty) ~= "function" then
									fn36 = function()
										return arg2[arg3]
									end

									v74, v75 = v57(fn36)
									if not v74 then
										return false
									end
								else
									v76, v75 = v57(gethiddenproperty, arg2, arg3)

									if not v76 then
										fn36 = function()
											return arg2[arg3]
										end

										v74, v75 = v57(fn36)
										if not v74 then
											return false
										end
									end
								end
							end

							tbl27[arg3] = v75
							return (v57(sethiddenproperty, arg2, arg3, arg4))
						end,
						revert = function(arg)
							local v73 = tbl26.store[arg]
							tbl26.store[arg] = nil

							if v73 then
								local v74, v75, v76 = v51(v73)
								m_1 = 2
								e_1 = geniter({}, v74, v75, v76)

								for k, v77 in v74, v75, v76 do
									for k2, v78 in v51(v77) do
										v57(function()
											k[k2] = v78
										end)
									end
								end

								e_1 = e_0
								N_1 = N_0
								t_1 = t_0
								m_1 = m_0
							end

							local v74 = tbl26.hstore[arg]
							tbl26.hstore[arg] = nil

							if v74 then
								if v53(sethiddenproperty) == "function" then
									local v75, v76, v77 = v51(v74)
									m_1 = 2
									e_1 = geniter({}, v75, v76, v77)

									for k, v78 in v75, v76, v77 do
										for k2, v79 in v51(v78) do
											v57(sethiddenproperty, k, k2, v79)
										end
									end

									return
								end
							end
						end,
					}

					local tbl27 = {
						"NoShadows",
						"NoPostFX",
						"NoFog",
						"FlatLighting",
						"NoSkyDetail",
						"PartShadows",
						"SimpleWater",
						"LowQuality",
						"PlainMaterials",
						"NoTextures",
						"ReduceParticles",
						"NoParticles",
						"LowMeshDetail",
						"CompatLighting",
						"SimplifyPlayers",
						"RemoveDebris",
						"NoHighlights",
						"HideFarPlayers",
						"RenderDistance",
					}

					local tbl28 = {
						Off = {},
						Low = { NoShadows = true, NoPostFX = true },
						Medium = {
							NoShadows = true,
							NoPostFX = true,
							NoFog = true,
							PartShadows = true,
							SimpleWater = true,
							FlatLighting = true,
							NoSkyDetail = true,
							ReduceParticles = true,
						},
						High = {
							NoShadows = true,
							NoPostFX = true,
							NoFog = true,
							PartShadows = true,
							SimpleWater = true,
							FlatLighting = true,
							NoSkyDetail = true,
							LowQuality = true,
							PlainMaterials = true,
							NoTextures = true,
							NoParticles = true,
							LowMeshDetail = true,
						},
						Ultra = {
							NoShadows = true,
							NoPostFX = true,
							NoFog = true,
							PartShadows = true,
							SimpleWater = true,
							FlatLighting = true,
							NoSkyDetail = true,
							NoHighlights = true,
							HideFarPlayers = true,
							LowQuality = true,
							PlainMaterials = true,
							NoTextures = true,
							NoParticles = true,
							LowMeshDetail = true,
							CompatLighting = true,
							SimplifyPlayers = true,
							RemoveDebris = true,
						},
					}

					tbl28.Potato = v39.clone(tbl28.Ultra)

					tbl28.Potato.RenderDistance = true
					local tbl29 = { "Off", "Low", "Medium", "High", "Ultra", "Potato" }

					local tbl30 = {
						PartShadows = true,
						PlainMaterials = true,
						NoTextures = true,
						NoParticles = true,
						SimplifyPlayers = true,
						NoHighlights = true,
						ReduceParticles = true,
						LowMeshDetail = true,
					}

					tbl26.chars = {}

					tbl26.rebuildChars = function()
						local chars = {}

						for _, player in v52(Players:GetPlayers()) do
							if player.Character then
								chars[player.Character] = true
							end
						end

						local live = Workspace:FindFirstChild("Live")

						if live then
							for _, child in v52(live:GetChildren()) do
								chars[child] = true
							end
						end

						tbl26.chars = chars
					end

					Players.PlayerAdded:Connect(function(player)
						player.CharacterAdded:Connect(function(character)
							tbl26.chars[character] = true
						end)
					end)

					local v73, v74, v75 = v52(Players:GetPlayers())
					e_1 = geniter({}, v73, v74, v75)
					local t591_328_d1_1 = table.pack(e_1())
					local fn36

					if t591_328_d1_1[1] then
						local characterAdded = (t591_328_d1_1[3]).CharacterAdded
						local v76 = characterAdded
						local connect = characterAdded.Connect

						local function fn37(arg)
							tbl26.chars[arg] = true
						end

						while true do
							connect(v76, fn37)
							local v77 = table.pack(e_1())

							if v77[1] then
								local characterAdded2 = (v77[3]).CharacterAdded
								v76 = characterAdded2
								connect = characterAdded2.Connect

								fn37 = function(arg)
									tbl26.chars[arg] = true
								end
							else
								break
							end
						end
					end
					e_1 = e_0
					t_1 = t_0

					fn36 = function(arg)
						local chars = tbl26.chars
						local parent = arg.Parent

						if parent then
							while parent ~= Workspace do
								if chars[parent] then
									return parent
								end
								parent = parent.Parent
								if parent then
									continue
								end
								break
							end
						end

						return nil
					end

					local tbl31 = { ParticleEmitter = true, Trail = true, Beam = true, Smoke = true, Fire = true, Sparkles = true }

					tbl26.process = function(arg)
						local v76 = arg

						local currentCamera = Workspace.CurrentCamera

						if currentCamera then
							if v76:IsDescendantOf(currentCamera) then
								return
							end
						end

						local v77 = fn36(v76)
						local flag6 = v77 and v77 ~= localPlayer.Character

						if v76:IsA("BasePart") then
							if fps.PartShadows then
								tbl26.set("PartShadows", v76, "CastShadow", false)
							end

							if fps.PlainMaterials then
								local parent

								if v77 then
									if fps.SimplifyPlayers then
										if flag6 then
											if v76.Parent then
												parent = v76.Parent

												if parent:IsA("Accessory") then
													tbl26.set("SimplifyPlayers", v76, "Transparency", 1)
												end
											end
										end
									end
								else
									tbl26.set("PlainMaterials", v76, "Material", v49.Material.SmoothPlastic)
									tbl26.set("PlainMaterials", v76, "Reflectance", 0)

									if fps.SimplifyPlayers then
										if flag6 then
											if v76.Parent then
												parent = v76.Parent

												if parent:IsA("Accessory") then
													tbl26.set("SimplifyPlayers", v76, "Transparency", 1)
												end
											end
										end
									end
									if v76:IsA("MeshPart") then
										if fps.NoTextures then
											if v76.TextureID ~= "" then
												tbl26.set("NoTextures", v76, "TextureID", "")
											end
										end

										if fps.LowMeshDetail then
											tbl26.setHidden("LowMeshDetail", v76, "RenderFidelity", v49.RenderFidelity.Performance)
										end

										return
									end
								end
							elseif fps.SimplifyPlayers then
								if flag6 then
									if v76.Parent then
										if v76.Parent:IsA("Accessory") then
											tbl26.set("SimplifyPlayers", v76, "Transparency", 1)
										end
									end
								end
								if not v77 then
									if v76:IsA("MeshPart") then
										if fps.NoTextures then
											if v76.TextureID ~= "" then
												tbl26.set("NoTextures", v76, "TextureID", "")
											end
										end

										if fps.LowMeshDetail then
											tbl26.setHidden("LowMeshDetail", v76, "RenderFidelity", v49.RenderFidelity.Performance)
										end

										return
									end
								end
							elseif not v77 then
								if v76:IsA("MeshPart") then
									if fps.NoTextures then
										if v76.TextureID ~= "" then
											tbl26.set("NoTextures", v76, "TextureID", "")
										end
									end

									if fps.LowMeshDetail then
										tbl26.setHidden("LowMeshDetail", v76, "RenderFidelity", v49.RenderFidelity.Performance)
									end

									return
								end
							end

							return
						end

						if not v76:IsA("Decal") then
							if not v76:IsA("Texture") then
								if v76:IsA("SpecialMesh") then
									if fps.NoTextures then
										if not v77 then
											if v76.TextureId ~= "" then
												tbl26.set("NoTextures", v76, "TextureId", "")
												return
											end
											return
										end
									end

									return
								end

								if v76:IsA("SurfaceAppearance") then
									if fps.PlainMaterials then
										if not v77 then
											tbl26.set("PlainMaterials", v76, "Parent", nil)
										end
									end

									return
								end

								if v76:IsA("Highlight") then
									local name = v76.Name

									if fps.NoHighlights then
										if not name:find("ByteSense") then
											if not name:find("ByteHub") then
												if v76.Parent then
													if v76.Parent.Name:find("ByteHub") then
														return
													end
												end

												tbl26.set("NoHighlights", v76, "Enabled", false)
												return
											end
										end
									end

									return
								end

								if v76:IsA("Explosion") then
									if fps.NoParticles then
										tbl26.set("NoParticles", v76, "Visible", false)
									end

									return
								end

								if tbl31[v76.ClassName] then
									if fps.NoParticles then
										tbl26.set("NoParticles", v76, "Enabled", false)
									end

									if fps.ReduceParticles then
										if v76:IsA("ParticleEmitter") then
											tbl26.scale("ReduceParticles", v76, "Rate", 0.3)
											return
										end
									end

									return
								end

								if flag6 then
									if fps.SimplifyPlayers then
										if v76:IsA("Shirt") then
											tbl26.set("SimplifyPlayers", v76, "ShirtTemplate", "")
										elseif v76:IsA("Pants") then
											tbl26.set("SimplifyPlayers", v76, "PantsTemplate", "")
										elseif v76:IsA("ShirtGraphic") then
											tbl26.set("SimplifyPlayers", v76, "Graphic", "")
										end
									end

									return
								end

								return
							end
						end

						if fps.NoTextures then
							if not v77 then
								tbl26.set("NoTextures", v76, "Transparency", 1)
								return
							end
						end
					end

					local function anyPerInstance()
						for k in v51(tbl30) do
							if fps[k] then
								return true
							end
						end

						return false
					end

					tbl26.anyPerInstance = anyPerInstance

					tbl26.rescan = function()
						tbl26.scanToken = tbl26.scanToken + 1
						local scanToken = tbl26.scanToken
						tbl23.Added.unsub("FPS")

						if tbl26.anyPerInstance() then
							tbl23.Added.sub("FPS", tbl26.process)
							tbl26.rebuildChars()
							local process = tbl26.process

							tbl23.Added.chunked(Workspace:GetDescendants(), process, function()
								return scanToken ~= tbl26.scanToken
							end)

							return
						end
					end

					local function fn37(arg)
						local fn38, currentCamera

						if tbl26.conns.postfx then
							tbl26.conns.postfx:Disconnect()
							tbl26.conns.postfx = nil
						end
						if arg then
							fn38 = function(arg2)
								if arg2:IsA("PostEffect") then
									if arg2.Name ~= "PrismBlur" then
										tbl26.set("NoPostFX", arg2, "Enabled", false)
										return
									end
									return
								end
							end

							for _, child in v52(Lighting:GetChildren()) do
								fn38(child)
							end

							currentCamera = Workspace.CurrentCamera

							if currentCamera then
								for _, child in v52(currentCamera:GetChildren()) do
									fn38(child)
								end
							end

							tbl26.conns.postfx = Lighting.ChildAdded:Connect(function(child)
								v42.defer(fn38, child)
							end)

							return
						end

						tbl26.revert("NoPostFX")
					end

					local function fn38(arg)
						if arg then
							tbl26.set("FlatLighting", Lighting, "EnvironmentDiffuseScale", 0)
							tbl26.set("FlatLighting", Lighting, "EnvironmentSpecularScale", 0)
							tbl26.set("FlatLighting", Lighting, "ShadowSoftness", 0)
							return
						end

						tbl26.revert("FlatLighting")
					end

					local tbl32 = {
						NoShadows = function(arg)
							if arg then
								tbl26.set("NoShadows", Lighting, "GlobalShadows", false)
								return
							end
							tbl26.revert("NoShadows")
						end,
						NoFog = function(arg)
							if arg then
								tbl26.set("NoFog", Lighting, "FogEnd", 1e9)
								tbl26.set("NoFog", Lighting, "FogStart", 999999999)

								for _, child in v52(Lighting:GetChildren()) do
									if child:IsA("Atmosphere") then
										tbl26.set("NoFog", child, "Density", 0)
										tbl26.set("NoFog", child, "Haze", 0)
										tbl26.set("NoFog", child, "Glare", 0)
									end
								end

								return
							end

							tbl26.revert("NoFog")
						end,
						NoPostFX = fn38,
						SimpleWater = function(arg)
							if arg then
								local terrain = Workspace:FindFirstChildOfClass("Terrain")

								if terrain then
									tbl26.set("SimpleWater", terrain, "WaterWaveSize", 0)
									tbl26.set("SimpleWater", terrain, "WaterWaveSpeed", 0)
									tbl26.set("SimpleWater", terrain, "WaterReflectance", 0)
									tbl26.set("SimpleWater", terrain, "WaterTransparency", 0)

									if tbl26.decoration == nil then
										local decoration, v76 = v57(gethiddenproperty, terrain, "Decoration")

										if decoration then
											tbl26.decoration = v76
										end
									end

									v57(sethiddenproperty, terrain, "Decoration", false)
									return
								end

								return
							end

							tbl26.revert("SimpleWater")
							local terrain = Workspace:FindFirstChildOfClass("Terrain")

							if terrain then
								if tbl26.decoration ~= nil then
									v57(sethiddenproperty, terrain, "Decoration", tbl26.decoration)
									return
								end
								return
							end
						end,
						FlatLighting = fn38,
						NoSkyDetail = function(arg)
							local fn39, terrain, clouds

							if tbl26.conns.sky then
								tbl26.conns.sky:Disconnect()
								tbl26.conns.sky = nil
							end
							if arg then
								fn39 = function(arg2)
									if arg2:IsA("Sky") then
										tbl26.set("NoSkyDetail", arg2, "CelestialBodiesShown", false)
										tbl26.set("NoSkyDetail", arg2, "StarCount", 0)
										return
									end
								end

								for _, child in v52(Lighting:GetChildren()) do
									fn39(child)
								end

								tbl26.conns.sky = Lighting.ChildAdded:Connect(function(child)
									v42.defer(fn39, child)
								end)

								terrain = Workspace:FindFirstChildOfClass("Terrain")

								if terrain then
									clouds = terrain:FindFirstChildOfClass("Clouds")
									if clouds then
										tbl26.set("NoSkyDetail", clouds, "Enabled", false)
										return
									end
								end

								return
							end

							tbl26.revert("NoSkyDetail")
						end,
						HideFarPlayers = function(arg)
							if tbl26.conns.far then
								tbl26.conns.far:Disconnect()
								tbl26.conns.far = nil
							end

							local function fn39(arg2, localTransparencyModifier)
								for _, descendant in v52(arg2:GetDescendants()) do
									if descendant:IsA("BasePart") or descendant:IsA("Decal") then
										descendant.LocalTransparencyModifier = localTransparencyModifier
									end
								end
							end

							local hiddenChars = tbl26.hiddenChars or {}
							tbl26.hiddenChars = hiddenChars
							if arg then
								tbl26.conns.far = RunService.Heartbeat:Connect(fn14("FPS Booster Heartbeat @7059", function(...) end))
								return
							end

							for k in v51(hiddenChars) do
								if k.Parent then
									v57(fn39, k, 0)
								end
							end

							tbl26.hiddenChars = {}
						end,
						CompatLighting = function(arg)
							if arg then
								if not tbl26.setHidden("CompatLighting", Lighting, "Technology", v49.Technology.Compatibility) then
									v63:Notify({
										Title = "FPS Booster",
										Content = "Compatibility Lighting needs sethiddenproperty, which your executor doesn't allow here.",
										Type = "warning",
										Duration = 3,
									})
								end

								return
							end

							tbl26.revert("CompatLighting")
						end,
						RenderDistance = function(arg)
							if tbl26.conns.cull then
								tbl26.conns.cull:Disconnect()
								tbl26.conns.cull = nil
							end

							tbl23.Added.unsub("Cull")
							local cullParts = tbl26.cullParts
							local cullParts2, currentCamera, n55, fn39, chunked, descendants, v76

							if not cullParts then
								cullParts = {}
							end
							if arg then
								tbl26.rebuildChars()
								cullParts2 = {}
								currentCamera = Workspace.CurrentCamera
								n55 = 131638794

								fn39 = function(arg2)
									local isBasePart = arg2:IsA("BasePart")

									if n55 ~= 337244603 then
										if isBasePart then
											if arg2.Anchored then
												if arg2.Transparency < 1 then
													if not fn36(arg2) then
														if not currentCamera or not arg2:IsDescendantOf(currentCamera) then
															local n56 = #cullParts2 + 1
															cullParts2[n56] = arg2
															return
														end
													end
												end
											end
										end
									else
										n55 = bit32.bxor(n55, 1462569093)

										if isBasePart then
											if arg2.Anchored then
												if arg2.Transparency < 1 then
													if not fn36(arg2) then
														if not currentCamera or not arg2:IsDescendantOf(currentCamera) then
															cullParts2[#cullParts2 + 1] = arg2
															return
														end
													end
												end
											end
										end
									end
								end

								chunked = tbl23.Added.chunked
								descendants = Workspace:GetDescendants()
								n55 = bit32.bxor(n55, 190385196)
								chunked(descendants, fn39)
								v76 = tbl26
								tbl26.cullParts = cullParts2
								v76.cullHidden = {}
								tbl23.Added.sub("Cull", fn39)
								tbl26.conns.cull = RunService.Heartbeat:Connect(fn14("FPS Booster Heartbeat @7113", function(...) end))
								return
							end

							for _, cullPart in v52(cullParts) do
								if cullPart.Parent then
									cullPart.LocalTransparencyModifier = 0
								end
							end

							local v77 = tbl26
							tbl26.cullParts = nil
							v77.cullHidden = nil
						end,
						LowQuality = function(arg)
							local v76, v77 = v57(function()
								return settings().Rendering
							end)

							if v76 then
								if v77 then
									if arg then
										tbl26.set("LowQuality", v77, "QualityLevel", v49.QualityLevel.Level01)

										v57(function()
											tbl26.set("LowQuality", v77, "MeshPartDetailLevel", v49.MeshPartDetailLevel.Level01)
										end)

										return
									end

									tbl26.revert("LowQuality")
								end
								return
							end
						end,
						RemoveDebris = function(arg)
							if tbl26.conns.debris then
								tbl26.conns.debris:Disconnect()
								tbl26.conns.debris = nil
							end

							local fn39, thrown

							if tbl26.conns.debrisWatch then
								tbl26.conns.debrisWatch:Disconnect()
								tbl26.conns.debrisWatch = nil
							end
							if arg then
								fn39 = function(arg2)
									if tbl26.conns.debris then
										tbl26.conns.debris:Disconnect()
									end

									tbl26.conns.debris = arg2.ChildAdded:Connect(function(child)
										v42.delay(fps.DebrisDelay or 3, function()
											if child.Parent then
												if child:IsA("Model") then
													if child:FindFirstChildOfClass("Humanoid") then
														return
													end
												end

												v57(function()
													child:Destroy()
												end)

												return
											end
										end)
									end)
								end

								thrown = Workspace:FindFirstChild("Thrown")

								if thrown then
									fn39(thrown)
								end

								tbl26.conns.debrisWatch = Workspace.ChildAdded:Connect(function(child)
									if child.Name ~= "Thrown" then
										return
									end
									fn39(child)
								end)

								return
							end
						end,
					}

					tbl26.applyOption = function(arg)
						local flag6 = fps[arg] == true

						if tbl32[arg] then
							v57(tbl32[arg], flag6)
						end

						if tbl30[arg] then
							if not flag6 then
								tbl26.revert(arg)
							end

							tbl26.rescan()
							return
						end
					end

					tbl26.applyCap = function()
						if v53(setfpscap) ~= "function" then
							return
						end

						if fps.FPSUncapped then
							v57(setfpscap, 0)
							return
						end

						if fps.FPSCapEnabled then
							v57(setfpscap, fps.FPSCap)
							return
						end
						v57(setfpscap, 60)
					end

					tbl26.apply3D = function()
						v57(function()
							RunService:Set3dRenderingEnabled(not fps.Disable3D)
						end)
					end

					tbl26.applyAll = function()
						for _, v76 in v52(tbl27) do
							tbl26.applyOption(v76)
						end

						tbl26.applyCap()
						tbl26.apply3D()
					end

					v39.insert(tbl20, tbl26.applyAll)

					v42.spawn(function()
						local n55 = 0

						while true do
							v42.wait(1)

							if fps.AutoBoost then
								if tbl26.avg then
									if tbl26.avg < (fps.AutoTarget or 60) - 2 then
										n55 += 1

										if n55 >= 6 then
											local v76 = tbl29[(v39.find(tbl29, fps.Level) or 1) + 1]

											if v76 then
												if tbl26.levelWidget then
													local function fn39()
														tbl26.levelWidget:Set(v76)
													end

													v57(fn39)

													v63:Notify({
														Title = "Auto Boost",
														Content = ("FPS under %d: raised to %s."):format(fps.AutoTarget or 60, v76),
														Type = "info",
														Duration = 3,
													})
												end
											end

											n55 = 0
											continue
										end

										continue
									end

									n55 = 0
								end
							end
						end
					end)

					local v76, v77 = fn22(v67)
					v76:AddSection("Live Performance")
					local n55 = 60
					local color = Color3.new(0.3529412, 0.8627451, 0.47058824)
					local color2 = Color3.new(1, 0.78431374, 0.15686275)

					local theme2 = v63.Theme

					local v78, v79 = v57(function()
						return v76:_card({
							Title = "FPS (last 30s)",
							Tooltip = "Green = 60+, yellow = 30-59, red = under 30. The faint line marks 60 FPS.",
						}, 0)
					end)

					if v78 and v79 then
						v76._w = (v76._w or 0) + 4.5
						local Frame = v48.new("Frame")
						Frame.Name = "FPSGraph"
						Frame.Size = UDim2.new(1, 0, 0, 92)
						Frame.BackgroundColor3 = theme2.Elevated or theme2.Surface
						Frame.BackgroundTransparency = 0.2
						Frame.BorderSizePixel = 0
						Frame.ClipsDescendants = true
						Frame.LayoutOrder = 2
						Frame.Parent = v79
						v48.new("UICorner", Frame).CornerRadius = UDim.new(0, 8)
						local UIPadding = v48.new("UIPadding")
						UIPadding.PaddingLeft = UDim.new(0, 6)
						UIPadding.PaddingRight = UDim.new(0, 6)
						UIPadding.PaddingTop = UDim.new(0, 6)
						UIPadding.PaddingBottom = UDim.new(0, 4)
						UIPadding.Parent = Frame
						local Frame2 = v48.new("Frame")
						Frame2.BackgroundTransparency = 1
						Frame2.Size = UDim2.new(1, 0, 1, 0)
						Frame2.Parent = Frame
						local Frame3 = v48.new("Frame")
						Frame3.BorderSizePixel = 0

						Frame3.BackgroundColor3 = theme2.SubText or Color3.new(1, 1, 1)
						Frame3.BackgroundTransparency = 0.7
						Frame3.Size = UDim2.new(1, 0, 0, 1)
						Frame3.AnchorPoint = Vector2.new(0, 0.5)
						Frame3.ZIndex = 3
						Frame3.Parent = Frame2
						local TextLabel = v48.new("TextLabel")
						TextLabel.BackgroundTransparency = 1
						TextLabel.Size = UDim2.new(0, 40, 0, 12)
						TextLabel.Position = UDim2.new(0, 2, 0, -13)
						TextLabel.Font = v49.Font.GothamMedium
						TextLabel.TextSize = 10
						TextLabel.TextXAlignment = v49.TextXAlignment.Left
						TextLabel.TextColor3 = theme2.SubText or Color3.new(1, 1, 1)
						TextLabel.Text = "60"
						TextLabel.ZIndex = 3

						TextLabel.Parent = Frame3
						local clone = TextLabel:Clone()
						clone.Position = UDim2.new(1, -42, 0, 0)

						clone.TextXAlignment = v49.TextXAlignment.Right
						clone.Parent = Frame2
						local tbl33 = {}
						t_1 = 1
						e_1 = 1 - t_1

						for i = 1, 60 do
							local Frame4 = v48.new("Frame")
							Frame4.BorderSizePixel = 0
							Frame4.AnchorPoint = Vector2.new(0, 1)
							Frame4.Position = v47.new((i - 1) / n55, 1, 1, 0)
							Frame4.Size = UDim2.new(0.016666668, -2, 0, 0)
							Frame4.BackgroundColor3 = color
							Frame4.BackgroundTransparency = 0.25
							Frame4.ZIndex = 2
							Frame4.Parent = Frame2
							v48.new("UICorner", Frame4).CornerRadius = UDim.new(0, 2)
							tbl33[i] = Frame4
						end

						e_1 = e_0
						t_1 = t_0
						local TextLabel2 = v48.new("TextLabel")
						TextLabel2.BackgroundTransparency = 1
						TextLabel2.Size = UDim2.new(1, 0, 0, 32)

						TextLabel2.Font = v49.Font.GothamMedium
						TextLabel2.TextSize = 12
						TextLabel2.TextWrapped = true
						TextLabel2.TextXAlignment = v49.TextXAlignment.Left
						TextLabel2.TextYAlignment = v49.TextYAlignment.Top
						TextLabel2.TextColor3 = theme2.SubText or Color3.new(1, 1, 1)
						TextLabel2.RichText = true
						TextLabel2.LayoutOrder = 3
						TextLabel2.Text = "Measuring..."
						TextLabel2.Parent = v79
						v37:GetService("Stats")

						local function fn39(arg)
							local color3

							if arg >= 60 then
								color3 = Color3.new(0.3529412, 0.8627451, 0.47058824)
							else
								if not (arg >= 30) then
									return Color3.new(1, 0.29411766, 0.29411766)
								end
								color3 = Color3.new(1, 0.78431374, 0.15686275)
							end

							return color3
						end

						local function fn40(arg)
							return v40.format("#%02X%02X%02X", arg.R * 255, arg.G * 255, arg.B * 255)
						end

						local renderStepped = RunService.RenderStepped
						local v81 = renderStepped
						local connect = renderStepped.Connect

						connect(v81, fn14("FPS Booster RenderStepped @7311", function(...) end))
					else
						v76:AddParagraph({ Title = "FPS graph", Description = "This version of the UI library can't host the graph." })
					end

					v76:AddSection("Preset")

					local v80 = tbl23.Dropdown(v76, {
						Group = "FPS",
						Field = "Level",
						Title = "Boost Level",
						Values = { "Off", "Low", "Medium", "High", "Ultra", "Potato", "Custom" },
						Tip = "Off = nothing. Low = no shadows or post-effects. Medium = + no fog, flat lighting, simple sky, part shadows, simple water, no grass, fewer particles. High = + lowest render quality, low mesh detail, plain materials, no textures or particles. Ultra = + compatibility lighting, no highlights, simplified and far-hidden players, debris removal. Potato = + render distance. Custom = whatever you set below.",
						OnChange = function(arg)
							if tbl19.Syncing then
								return
							end

							if arg ~= "Custom" then
								if tbl28[arg] then
									tbl26.applyingPreset = true

									for _, v80 in v52(tbl27) do
										local flag6 = tbl28[arg][v80] == true
										local v81 = tbl26.widgets[v80]

										if v81 then
											if fps[v80] ~= flag6 then
												v57(function()
													v81:Set(flag6)
												end)
											end
										end
									end

									tbl26.applyingPreset = false
									return
								end

								return
							end
						end,
					})

					v76:AddParagraph({
						Title = "Safe to try",
						Description = "Everything here only changes what you see and reverts when switched off. Higher levels make combat effects harder to see.",
					})

					tbl26.levelWidget = v80

					tbl23.Toggle(v76, {
						Group = "FPS",
						Field = "AutoBoost",
						Title = "Auto Boost",
						Tip = "Watches your FPS. If it stays under the target for 6 seconds, raises Boost Level one step (up to Potato). It never lowers it by itself.",
					})

					tbl23.Slider(v76, {
						Group = "FPS",
						Field = "AutoTarget",
						Title = "Auto Boost Target",
						Min = 30,
						Max = 240,
						Inc = 5,
						Suffix = " fps",
						Tip = "The FPS Auto Boost tries to keep you above.",
					})

					local function fn39(arg, arg3, arg4, arg5)
						local function fn40()
							tbl26.applyOption(arg3)

							if not tbl26.applyingPreset then
								if not tbl19.Syncing then
									if fps.Level == "Custom" then
										return
									end

									if v80 then
										v57(function()
											v80:Set("Custom")
										end)

										return
									end
								end
							end
						end

						tbl26.widgets[arg3] = tbl23.Toggle(arg, { Group = "FPS", Field = arg3, Title = arg4, Tip = arg5, OnChange = fn40 })
						return 367053799
					end

					v76:AddSection("Lighting")
					local noShadows = fn39(v76, "NoShadows", "Disable Global Shadows", "Turns off sun shadows. Usually the single biggest FPS gain.")
					local partShadows = fn39(v76, "PartShadows", "Disable Part Shadows", "Stops every part from casting a shadow (covers lights too).")
					local noPostFX = fn39(v76, "NoPostFX", "Disable Post-Effects", "Turns off bloom, blur, colour correction, sun rays and depth of field (the menu blur is left alone).")
					local noFog = fn39(v76, "NoFog", "Remove Fog & Atmosphere", "Removes fog and atmosphere haze/glare. Also lets you see further.")
					fn39(v76, "FlatLighting", "Flat Lighting", "Turns off environment reflections and soft shadow edges. Cheaper lighting with almost no visual change.")
					fn39(v76, "NoSkyDetail", "Simple Sky", "Hides the sun, moon, stars and clouds.")
					v76:AddSection("World")

					fn39(v76, "SimpleWater", "Simple Water & No Grass", "Flat, non-reflective water and no terrain grass (grass needs sethiddenproperty).")
					fn39(v76, "PlainMaterials", "Plain Materials", "Swaps map materials to SmoothPlastic, no reflections, and removes PBR surface textures. Characters are left alone.")
					fn39(v76, "NoTextures", "Hide Textures & Decals", "Hides map textures, decals and mesh textures. Character faces and clothes are left alone.")
					v77:AddSection("Rendering")
					fn39(v77, "LowQuality", "Lowest Render Quality", "Forces graphics quality level 1, whatever your Roblox setting is.")
					fn39(v77, "NoParticles", "Disable Particles & Trails", "Turns off particles, trails, beams, smoke, fire, sparkles and explosion visuals. Big gain in fights, but you'll see fewer move effects.")
					fn39(v77, "ReduceParticles", "Reduce Particles", "Cuts every particle emitter to 30% of its rate. You still see move effects, just lighter. Softer than Disable Particles.")
					fn39(v77, "LowMeshDetail", "Low Mesh Detail", "Draws map meshes at their lowest detail. Needs sethiddenproperty.")
					fn39(v77, "CompatLighting", "Compatibility Lighting", "Switches the game to the cheapest lighting engine. Often the biggest single gain on weak PCs and phones. Needs sethiddenproperty.")
					fn39(v77, "NoHighlights", "Disable Highlights", "Turns off outline/glow Highlights, which are costly. Your own dodge ghost is kept.")

					tbl23.Toggle(v77, {
						Group = "FPS",
						Field = "FPSUncapped",
						Title = "Unlimited FPS",
						Tip = "Removes the frame cap completely (setfpscap(0)). Overrides Custom FPS Cap while on. Off goes back to your cap, or Roblox's 60.",
						OnChange = function()
							tbl26.applyCap()
						end,
					})

					tbl23.Toggle(v77, {
						Group = "FPS",
						Field = "FPSCapEnabled",
						Title = "Custom FPS Cap",
						Tip = "Sets your FPS cap to the slider below (needs setfpscap). Off puts it back to Roblox's 60.",
						OnChange = function()
							tbl26.applyCap()
						end,
					})

					local function fn40()
						if fps.FPSCapEnabled then
							tbl26.applyCap()
							return
						end
					end

					tbl23.Slider(v77, {
						Group = "FPS",
						Field = "FPSCap",
						Title = "FPS Cap",
						Min = 30,
						Max = 1000,
						Inc = 10,
						Tip = "Target frame cap while Custom FPS Cap is on.",
						OnChange = fn40,
					})

					v77:AddSection("Players & Debris")
					fn39(v77, "SimplifyPlayers", "Simplify Other Players", "Hides other players' accessories and clothing textures. Bodies stay visible.")
					fn39(v77, "HideFarPlayers", "Hide Far Players", "Stops drawing other players further away than Hide Distance. They still exist and can be targeted.")

					tbl23.Slider(v77, {
						Group = "FPS",
						Field = "HideDistance",
						Title = "Hide Distance (studs)",
						Min = 50,
						Max = 1000,
						Inc = 10,
						Tip = "Players further than this aren't drawn while Hide Far Players is on.",
					})

					fn39(v77, "RenderDistance", "Render Distance", "Stops drawing map parts further than the distance below. Players aren't affected.")

					tbl23.Slider(v77, {
						Group = "FPS",
						Field = "RenderDistanceStuds",
						Title = "Render Distance (studs)",
						Min = 100,
						Max = 2000,
						Inc = 50,
						Tip = "Map parts further than this from your camera aren't drawn while Render Distance is on.",
					})

					fn39(v77, "RemoveDebris", "Remove Debris", "Deletes rocks and fragments from the Thrown folder a few seconds after they spawn. Can't be undone for debris already removed.")

					tbl23.Slider(v77, {
						Group = "FPS",
						Field = "DebrisDelay",
						Title = "Debris Lifetime",
						Min = 0,
						Max = 10,
						Inc = 0.5,
						Suffix = "s",
						Tip = "How long debris stays before it's removed. 0 = right away.",
					})

					v77:AddSection("Extra")

					tbl23.Toggle(v77, {
						Group = "FPS",
						Field = "Disable3D",
						Title = "Disable 3D Rendering",
						Tip = "AFK mode: stops drawing the world entirely (the screen goes blank, menus still work). Huge CPU/GPU saving while idle.",
						OnChange = function()
							tbl26.apply3D()
						end,
					})

					tbl23.Toggle(v77, {
						Group = "FPS",
						Field = "WatermarkStats",
						Title = "Show FPS & Ping",
						Tip = "Adds live FPS and ping to the watermark in the top-left.",
						OnChange = function(arg)
							v57(function()
								v63:SetWatermark("ByteSense | TSB", { Stats = arg })
							end)
						end,
					})

					v77:AddButton({
						Title = "Revert Everything",
						Style = "danger",
						ButtonText = "Revert",
						Tooltip = "Switches every FPS option off and restores the original graphics.",
						Callback = function()
							if v80 then
								v57(function()
									v80:Set("Off")
								end)
							end

							for _, v81 in v52({ "AutoBoost", "FPSUncapped", "FPSCapEnabled", "Disable3D" }) do
								local v82 = tbl16["FPS_" .. v81]

								if v82 then
									v57(function()
										v82:Set(false)
									end)
								end
							end
						end,
					})
				end)

				do
					local function fn36()
						local widgets = tbl15.Widgets
						local tbl26 = {}
						local tbl27 = {}

						local tbl28 = {
							Target = UDim2.new(1, -250, 0, 56),
							Active = UDim2.new(1, -250, 0, 250),
							Keybinds = UDim2.new(0, 14, 0.5, -60),
						}

						local function fn37(arg)
							return v40.format("%.4f,%d,%.4f,%d", arg.X.Scale, arg.X.Offset, arg.Y.Scale, arg.Y.Offset)
						end

						local function fn38(arg)
							if v53(arg) == "string" then
								local match, v73, v74, v75 = arg:match("^(%-?[%d%.]+),(%-?%d+),(%-?[%d%.]+),(%-?%d+)$")
								if match then
									return v47.new(v56(match), v56(v73), v56(v74), v56(v75))
								end
							end
							return nil
						end

						local function fn39(arg)
							local v73 = fn38(widgets[arg .. "Pos"])
							if v73 then
								return v73
							end
							return tbl28[arg]
						end

						local function fn40(arg, arg2)
							local v73 = getmetatable(arg2)
							local index

							if v73 and v53(v73.__index) == "table" then
								index = v73.__index or arg2
							else
								index = arg2
							end

							local setLocked = index.SetLocked
							local setCollapsed = index.SetCollapsed

							local function setLocked2(arg3, arg4)
								setLocked(arg3, arg4)
								widgets[arg .. "Locked"] = arg4 == true
								local v74 = tbl27[arg]

								if v74 then
									v57(function()
										v74:Set(arg4 == true, true)
									end)

									return
								end
							end

							index.SetLocked = setLocked2

							index.SetCollapsed = function(arg3, arg4)
								setCollapsed(arg3, arg4)
								widgets[arg .. "Collapsed"] = arg4 == true
							end

							index:SetLocked(widgets[arg .. "Locked"])
							index:SetCollapsed(widgets[arg .. "Collapsed"])

							local tbl29 = {
								obj = arg2,
								base = index,
								posConn = index.Frame:GetPropertyChangedSignal("Position"):Connect(function()
									widgets[arg .. "Pos"] = fn37(index.Frame.Position)
								end),
							}

							tbl26[arg] = tbl29
							return tbl29
						end

						local function fn41(arg)
							local v73 = tbl26[arg]
							if not v73 then
								return
							end
							tbl26[arg] = nil

							if v73.posConn then
								v73.posConn:Disconnect()
							end

							v57(function()
								v73.base:Destroy()
							end)
						end

						local function fn42()
							if tbl19.CamLockActive then
								local camLockTarget = tbl19.CamLockTarget
								if camLockTarget then
									return "Locked: " .. camLockTarget.Name
								end
								return "Searching"
							end

							return "Ready"
						end

						local function fn43()
							if tbl19.BlackFlashArmed() then
								return "Armed"
							end
							return "Ready"
						end

						local tbl29 = {
							{ "Instant Lethal", "ILT", "Enabled", "Key" },
							{ "Oreo Tech", "OreoTech", "Enabled", "Key" },
							{ "Instant Twisted", "Twisted", "Enabled", "Key" },
							{
								"Supa Dash",
								"SupaDash",
								"Enabled",
								nil,
								function()
									if tbl19.SupaRemaining > 0 then
										local v73 = v40.format("%.1fs", tbl19.SupaRemaining)
										if v73 then
											return v73
										end
									end

									return "Ready"
								end,
							},
							{ "Dripz Dash", "DripzDash", "Enabled", "Key" },
							{ "Solitude Tech", "Solitude", "Enabled", "Key" },
							{ "Drag Tech", "DragTech", "Enabled", "Key" },
							{ "Lix Tech", "LixTech", "Enabled", "Key" },
							{ "Cam Lock", "CamLock", "Enabled", "Keybind", fn42 },
							{ "Black Flash", "BlackFlash", "MasterEnabled", "Keybind", fn43 },
							{ "Speed", "Misc", "SpeedEnabled", "SpeedKey" },
							{ "Auto Trash Can", "Misc", "TrashEnabled", "TrashKey" },
							{ "Streamer Mode", "Streamer", "Enabled", "Key" },
							{ "Movement Mods", "Misc", "MoveModsEnabled" },
							{ "Invisibility", "Misc", "InvisEnabled" },
							{ "Anti Skill", "Misc", "AntiSkillEnabled" },
							{ "Anti Death Counter", "Misc", "AntiDeathCounter" },
							{ "Orbit", "Misc", "OrbitEnabled", "OrbitKey" },
							{ "Auto Skill", "Misc", "AutoSkillEnabled" },
						}

						local function fn44(arg, arg2, arg3, arg4, arg5)
							local v73 = v63:AddWidget({ Title = arg2, Width = arg3, Position = fn39(arg) })
							local v74 = fn40(arg, v73)
							local v75 = v73:AddText(arg4)
							local tbl30 = {}
							local v76 = nil

							v42.spawn(function()
								while tbl26[arg] == v74 do
									local v77, v78 = v57(arg5)

									if v77 then
										if v53(v78) == "table" then
											local tbl31 = {}

											for _, v79 in v52(v78) do
												tbl31[#tbl31 + 1] = v79[1]
											end

											local v79 = v39.concat(tbl31, "|")

											if v79 ~= v76 then
												v76 = v79

												for _, v80 in v52(tbl30) do
													v57(v80.Destroy)
												end

												tbl30 = {}

												for _, v80 in v52(v78) do
													tbl30[#tbl30 + 1] = v73:AddRow(v80[1], v80[2])
												end

												local function fn45()
													local v80 = v75
													local set = v75.Set
													local str4

													if #v78 ~= 0 then
														str4 = ""
													else
														str4 = arg4

														if not arg4 then
															str4 = ""
															set(v80, str4)
															return
														end
													end

													set(v80, str4)
												end

												v57(fn45)
											end

											local theme2 = v63.Theme

											for k, v80 in v52(v78) do
												local v81 = tbl30[k]

												if v81 then
													local v82 = v55(v80[2])
													local str4

													if v80[3] then
														str4 = "1"
													else
														str4 = "0"
													end

													local bsKey = v82 .. str4 .. v55(theme2.Accent)

													if v81.__bsKey ~= bsKey then
														v81.__bsKey = bsKey
														v81:Set(v80[2])

														local function fn45()
															local value2 = v81.Value
															local accent

															if v80[3] then
																accent = theme2.Accent or theme2.SubText
															else
																accent = theme2.SubText
															end

															value2.TextColor3 = accent
															local label = v81.Label
															local text

															if v80[3] then
																text = theme2.Text or theme2.SubText
															else
																text = theme2.SubText
																label.TextColor3 = text
																return
															end

															label.TextColor3 = text
														end

														v57(fn45)
													end
												end
											end
										end
									end

									v42.wait(0.25)
								end
							end)
						end

						local tbl30 = {
							Target = function()
								local v73 = v63
								local addTargetWidget = v63.AddTargetWidget
								local tbl30 = { Title = "Target", Position = fn39("Target"), EmptyText = "No target" }
								local mode

								if widgets.TargetMode ~= "Nearest" then
									mode = "manual"
								else
									mode = "nearest"
								end

								tbl30.Mode = mode
								local v74 = addTargetWidget(v73, tbl30)
								local Target = fn40("Target", v74)

								v42.spawn(function()
									while tbl26.Target == Target do
										if widgets.TargetMode == "Cam Lock Target" then
											local camLockTarget

											if tbl19.CamLockActive then
												camLockTarget = tbl19.CamLockTarget

												if camLockTarget then
													camLockTarget = Players:GetPlayerFromCharacter(camLockTarget)
												else
													camLockTarget = nil
													camLockTarget = camLockTarget and Players:GetPlayerFromCharacter(camLockTarget)
												end
											else
												camLockTarget = nil
												camLockTarget = camLockTarget and Players:GetPlayerFromCharacter(camLockTarget)
											end

											if v74:GetTarget() ~= camLockTarget then
												v57(function()
													v74:SetTarget(camLockTarget)
												end)
											end
										end

										v42.wait(0.25)
									end
								end)
							end,
							Active = function()
								fn44("Active", "Active Features", 220, "Nothing enabled.", function()
									local tbl30 = {}

									for _, v73 in v52(tbl29) do
										if tbl15[v73[2]][v73[3]] then
											local n55 = #tbl30 + 1
											local tbl31 = {}
											local v74 = v73[1]
											local str4

											if v73[5] then
												str4 = v73[5]() or "On"
											else
												str4 = "On"
												tbl31[1] = v74
												tbl31[2] = str4
												tbl31[3] = true
												tbl30[n55] = tbl31
												continue
											end

											tbl31[1] = v74
											tbl31[2] = str4
											tbl31[3] = true
											tbl30[n55] = tbl31
										end
									end

									return tbl30
								end)
							end,
							Keybinds = function()
								fn44("Keybinds", "Keybinds", 210, "No keys bound.", function()
									local tbl30 = {}

									for _, v73 in v52(tbl29) do
										if v73[4] then
											local v74 = fn15(toWidget(tbl15[v73[2]][v73[4]]))

											if v74 == "None" then
												if not widgets.KeybindsShowUnbound then
													continue
												end
											end

											local n55 = #tbl30 + 1
											local flag6 = tbl15[v73[2]][v73[3]] == true
											tbl30[n55] = { v73[1], "[" .. v74:gsub("^UserInputType%.", "") .. "]", flag6 }
										end
									end

									return tbl30
								end)
							end,
						}

						local function fn45(arg, arg2)
							if arg2 then
								if not tbl26[arg] then
									local v73, v74 = v57(tbl30[arg])
									if not v73 then
										v58("[ByteSense] widget " .. arg .. " failed: " .. v55(v74))
										return
									end
								end
							elseif tbl26[arg] then
								fn41(arg)
								return
							end
						end

						v39.insert(tbl20, function()
							for k, v73 in v51(tbl26) do
								v57(function()
									v73.base.Frame.Position = fn39(k)
									v73.base:SetLocked(widgets[k .. "Locked"])
									v73.base:SetCollapsed(widgets[k .. "Collapsed"])
								end)
							end
						end)

						local function fn46(arg2, arg3)
							local function fn47(arg4)
								local v73 = tbl26[arg3]
								if v73 then
									v73.base:SetLocked(arg4)
									return
								end
							end

							tbl27[arg3] = tbl23.Toggle(arg2, {
								Group = "Widgets",
								Field = arg3 .. "Locked",
								Title = "Lock Position",
								Tip = "Stops the widget from being dragged. Same as the pin button on the widget itself.",
								OnChange = fn47,
							})

							return 229648925
						end

						local v74, v75 = fn22(v68)
						v74:AddSection("Target")

						tbl23.Toggle(v74, {
							Group = "Widgets",
							Field = "TargetEnabled",
							Title = "Target Widget",
							Tip = "Floating card with a player's avatar, health and distance. Drag it by its title.",
							OnChange = function(arg)
								fn45("Target", arg)
							end,
						})

						tbl23.Dropdown(v74, {
							Group = "Widgets",
							Field = "TargetMode",
							Title = "Show",
							Values = { "Nearest", "Cam Lock Target" },
							Tip = "Nearest = the closest player. Cam Lock Target = whoever Cam Lock is locked onto (empty when it isn't locked).",
							OnChange = function(arg)
								local target = tbl26.Target

								if target then
									v57(function()
										local obj = target.obj
										local v76 = obj
										local setMode = obj.SetMode
										local str4

										if arg ~= "Nearest" then
											str4 = "manual"
										else
											str4 = "nearest"
										end

										setMode(v76, str4)
									end)

									return
								end
							end,
						})

						fn46(v74, "Target")
						v74:AddSection("Active Features")

						tbl23.Toggle(v74, {
							Group = "Widgets",
							Field = "ActiveEnabled",
							Title = "Active Features Widget",
							Tip = "Lists every feature that is switched on, with live status (Cam Lock target, Black Flash armed, Supa Dash cooldown).",
							OnChange = function(arg)
								fn45("Active", arg)
							end,
						})

						fn46(v74, "Active")
						v74:AddSection("Keybinds")

						tbl23.Toggle(v74, {
							Group = "Widgets",
							Field = "KeybindsEnabled",
							Title = "Keybinds Widget",
							Tip = "Lists your feature keybinds by feature name. Highlighted = that feature is enabled.",
							OnChange = function(arg)
								fn45("Keybinds", arg)
							end,
						})

						tbl23.Toggle(v74, {
							Group = "Widgets",
							Field = "KeybindsShowUnbound",
							Title = "Show Unbound Keys",
							Tip = "Also lists features whose key is still None.",
						})

						local keybinds = fn46(v74, "Keybinds")
						v75:AddSection("Mobile Buttons")

						tbl23.Dropdown(v75, {
							Group = "MobileUI",
							Field = "Style",
							Title = "Button Style",
							Values = { "Circle", "Pill", "Card" },
							Tip = "Circle = round game-style controls (name underneath). Pill = rounded with name and status. Card = bigger card with an accent bar.",
							OnChange = function()
								tbl21.reapply()
							end,
						})

						tbl23.Toggle(v75, {
							Group = "MobileUI",
							Field = "Snap",
							Title = "Snap To Grid",
							Tip = "Lines buttons up on an 8px grid when you drop them.",
						})

						tbl23.Slider(v75, {
							Group = "MobileUI",
							Field = "Scale",
							Title = "Button Size",
							Min = 0.6,
							Max = 1.6,
							Inc = 0.05,
							Suffix = "x",
							Tip = "Size of every on-screen button.",
							OnChange = function()
								tbl21.refreshAll()
							end,
						})

						tbl23.Slider(v75, {
							Group = "MobileUI",
							Field = "Transparency",
							Title = "Button Transparency",
							Min = 0,
							Max = 0.9,
							Inc = 0.05,
							Tip = "0 = solid, higher = more see-through.",
							OnChange = function()
								tbl21.refreshAll()
							end,
						})

						tbl23.Toggle(v75, {
							Group = "MobileUI",
							Field = "ShowLabels",
							Title = "Show Labels",
							Tip = "Circle: the name under each button. Pill / Card: the status line (TAP, HOLD, ON/OFF).",
							OnChange = function()
								tbl21.refreshAll()
							end,
						})

						v75:AddButton({
							Title = "Reset Button Positions",
							Tooltip = "Puts every on-screen button back in the default spots.",
							Callback = function()
								tbl21.resetPositions()
							end,
						})

						local function fn47()
							tbl21.reapply()
						end

						v39.insert(tbl20, fn47)
						v74:AddSection("Layout")

						v74:AddParagraph({
							Title = "Saved with configs",
							Description = "Which widgets are open, where they are, and whether they're pinned or collapsed are all saved in your profile.",
						})

						local function fn48()
							for k in v51(tbl28) do
								widgets[k .. "Pos"] = ""
								local v76 = tbl26[k]

								if v76 then
									v76.base.Frame.Position = tbl28[k]
									widgets[k .. "Pos"] = ""
								end
							end
						end

						v74:AddButton({
							Title = "Reset Widget Positions",
							Tooltip = "Moves every widget back to its default spot.",
							Callback = fn48,
						})
					end

					fn13("Widgets", fn36)
				end
			end

			do
				do
					local str4 = "ByteHubConfigs"
					local flag6 = v53(writefile) == "function"

					if flag6 then
						local flag7 = v53(readfile) == "function"

						if flag7 then
							flag5 = v53(isfile) == "function"

							if flag5 then
								if v53(makefolder) ~= "function" then
								elseif v53(isfolder) ~= "function" then
								else
									v57(function()
										if isfolder("ByteHubConfigs") then
											return
										end
										makefolder("ByteHubConfigs")
									end)
								end
							end
						else
							flag5 = flag7
						end
					else
						flag5 = flag6
					end
					fn30 = function(arg)
						local flag8 = v53(arg) == "string"

						if flag8 then
							flag8 = #arg >= 1

							if flag8 then
								flag8 = #arg <= 48
								if flag8 then
									return arg:match("^[%w_%- ]+$") ~= nil
								end
							end
						end

						return flag8
					end

					fn31 = function(arg)
						return str4 .. "/" .. arg .. ".json"
					end

					fn29 = function()
						if v53(listfiles) == "function" then
							local byteHubConfigs, v73 = v57(listfiles, "ByteHubConfigs")

							if byteHubConfigs then
								if v53(v73) == "table" then
									local tbl26 = {}

									for _, v74 in v52(v73) do
										local match = v55(v74):match("([^/\\]+)%.json$")

										if match then
											v39.insert(tbl26, match)
										end
									end

									v39.sort(tbl26, function(arg, arg2)
										return arg:lower() < arg2:lower()
									end)

									return tbl26
								end
							end
						end

						return {}
					end
				end

				fn32 = function()
					if flag5 then
						local v73, v74 = v57(function()
							if isfile("ByteHubConfigs/_autoload.txt") then
								local txt = readfile("ByteHubConfigs/_autoload.txt")
								if txt then
									return txt
								end
							end

							return nil
						end)

						if v73 then
							if v53(v74) == "string" then
								local str4 = v74:gsub("^%s+", ""):gsub("%s+$", "")

								if fn30(str4) then
									if str4 then
										return str4
									end
								end

								return nil
							end
						end

						return nil
					end

					return nil
				end

				collectUIState = function()
					local v73, v74 = v57(v63._collectState, v63)
					if v73 and v53(v74) == "table" then
						return v74
					end
					return nil
				end
			end

			do
				local fn36, n51, fn37

				do
					fn33 = function()
						local tbl26 = {}

						for k, v73 in v51(tbl15) do
							if k ~= "Config" then
								tbl26[k] = fn19(v73)
							end
						end

						return { Version = 1, Features = tbl26, SavedAvatarData = fn19(tbl25), UI = collectUIState() }
					end

					do
						fn36 = function(arg, arg2, arg3)
							local v73 = v62[arg][arg2]

							if v73 ~= nil then
								if v53(v73) ~= "table" then
									if v53(arg3) ~= v53(v73) then
										return false
									end

									if v53(arg3) == "number" then
										if arg3 ~= arg3 then
											return false
										end
									end

									local v74 = tbl17[arg .. "_" .. arg2]

									if v74 then
										if not v74[arg3] then
											return false
										end
									end

									return true
								end

								local flag6 = v53(arg3) == "table"

								if flag6 then
									flag6 = v53(arg3.R) == "number"

									if flag6 then
										flag6 = v53(arg3.G) == "number"
										if flag6 then
											return v53(arg3.B) == "number"
										end
									end
								end

								return flag6
							end

							return false
						end

						fn34 = function()
							tbl19.Syncing = true

							for k, v73 in v51(tbl16) do
								local match, v74 = k:match("^([^_]+)_(.+)$")
								local v75

								if match then
									v75 = tbl15[match]

									if v75 then
										v75 = tbl15[match][v74]
									end
								else
									v75 = match
								end
								if v75 == nil then
									continue
								end

								if v53(v73) == "table" then
									if v73.Set then
										if v73._toWidget then
											v75 = v73._toWidget(v75)
										end

										local v76, v77 = v57(v73.Set, v73, v75)

										if not v76 then
											v58("[ByteSense] could not apply " .. k .. ": " .. v55(v77))
										end
									end
								end
							end

							tbl19.Syncing = false

							for _, v73 in v52(tbl20) do
								v57(v73)
							end
						end

						fn37 = function(arg)
							local v73 = arg
							if v53(v73) ~= "table" then
								return
							end
							tbl25.Headless = v73.Headless == true
							tbl25.Korblox = v73.Korblox == true
							local clientAccessories = {}

							if v53(v73.ClientAccessories) == "table" then
								local v74, v75, v76 = v52(v73.ClientAccessories)
								e_1 = geniter({}, v74, v75, v76)

								for _, v77 in v74, v75, v76 do
									local v78 = v56(v77)

									if v78 then
										v39.insert(clientAccessories, v78)
									end
								end

								e_1 = e_0
							end

							tbl25.ClientAccessories = clientAccessories
							local n55 = v56(tbl25.CopyUserId) or 0
							local v74 = v56(v73.CopyUserId)
							local v75, copyUserId

							v75 = tbl25
							if v74 and v74 > 0 then
								copyUserId = v38.floor(v74) or 0
							else
								copyUserId = 0
							end

							v75.CopyUserId = copyUserId
							local character = localPlayer.Character

							if character then
								if tbl25.CopyUserId > 0 then
									if tbl25.CopyUserId ~= n55 then
										local v76, v77 = v72.Apply(character, tbl25.CopyUserId)

										if not v76 then
											v58("[ByteSense] avatar copy failed: " .. v55(v77))
										end
									end
								end

								if tbl25.Headless then
									fn23(character)
								else
									fn24(character)
								end

								if tbl25.Korblox then
									fn25(character)
								else
									fn26(character)
								end

								local v76, v77, v78 = v52(character:GetChildren())
								e_1 = geniter({}, v76, v77, v78)
								local t140_219_d1_1 = table.pack(e_1())
								local spawn_2, n56, fn38

								if t140_219_d1_1[1] then
									local v79 = t140_219_d1_1[3]

									while true do
										if not v79:IsA("Accessory") then
											if not v79:IsA("Hat") then
												local v80 = table.pack(e_1())
												if v80[1] then
													v79 = v80[3]
													continue
												end
												spawn_2 = v42.spawn

												fn38 = function()
													for _, clientAccessory in v52(clientAccessories) do
														v42.wait(0.05)
														fn27(clientAccessory)
													end
												end

												break
											end
										end

										if v79:GetAttribute("ByteSenseClient") then
											v79:Destroy()
											local v80 = table.pack(e_1())
											if v80[1] then
												v79 = v80[3]
												continue
											end
											spawn_2 = v42.spawn

											fn38 = function()
												for _, clientAccessory in v52(clientAccessories) do
													v42.wait(0.05)
													fn27(clientAccessory)
												end
											end

											break
										end

										local v80 = table.pack(e_1())
										if v80[1] then
											v79 = v80[3]
											continue
										end
										spawn_2 = v42.spawn

										fn38 = function()
											for _, clientAccessory in v52(clientAccessories) do
												v42.wait(0.05)
												fn27(clientAccessory)
											end
										end

										break
									end
								else
									spawn_2 = v42.spawn

									fn38 = function()
										for _, clientAccessory in v52(clientAccessories) do
											v42.wait(0.05)
											fn27(clientAccessory)
										end
									end
								end

								spawn_2(fn38)
								return
							end
						end
					end
				end

				local function fn38(arg)
					local v73 = arg
					if v53(v73) ~= "table" then
						return
					end

					if v53(v73.widgets) ~= "table" then
						if v73.Theme then
							v57(function()
								v63:SetTheme(v73.Theme)
							end)
						end

						if v53(v73.Accent) == "table" then
							if v73.Accent.R then
								local function fn39()
									v63:SetAccent(v46.new(v73.Accent.R, v73.Accent.G, v73.Accent.B))
								end

								v57(fn39)
							end
						end

						local fn39

						if v53(v73.Size) ~= "table" then
							if v73.CornerRadius then
								fn39 = function()
									v63:SetCornerRadius(v73.CornerRadius)
								end

								v57(fn39)
							end
						elseif v73.Size.X then
							local function fn40()
								v63:SetSize(v44.new(v73.Size.X, v73.Size.Y))
							end

							v57(fn40)

							if v73.CornerRadius then
								fn39 = function()
									v63:SetCornerRadius(v73.CornerRadius)
								end

								v57(fn39)
							end
						elseif v73.CornerRadius then
							fn39 = function()
								v63:SetCornerRadius(v73.CornerRadius)
							end

							v57(fn39)
						end

						if v73.Glass then
							v57(function()
								v63:SetGlass(v73.Glass)
							end)
						end

						if v73.Pattern then
							local function fn40()
								v63:SetPattern(v73.Pattern)
							end

							v57(fn40)
						end

						if v73.Font then
							v57(function()
								v63:SetFont(v73.Font)
							end)
						end

						local fn40

						if v73.TextScale then
							local function fn41()
								v63:SetTextScale(v73.TextScale)
							end

							v57(fn41)
						end
						if v73.Density then
							fn40 = function()
								v63:SetDensity(v73.Density)
							end

							v57(fn40)
							return
						end

						return
					end

					local v74, v75 = v57(v63._applyState, v63, v73)
					if v74 then
						return
					end
					v58("[ByteSense] appearance not fully applied: " .. v55(v75))
				end

				fn35 = function(arg, arg2)
					local v73 = arg
					local tbl26 = arg2

					if v53(v73) ~= "table" then
						error("not a config")
					end
					tbl26 = tbl26 or {}

					local features = v73.Features
					local n53 = 0
					local n54 = 0

					if v53(features) == "table" then
						local v74, v75, v76 = v51(v73.Features)
						m_1 = 2
						e_1 = geniter({}, v74, v75, v76)

						for k, v77 in v74, v75, v76 do
							local exitTo = nil

							while true do
								if k ~= "Config" then
									if v62[k] and v53(v77) == "table" then
										for k2, v78 in v51(v77) do
											if fn36(k, k2, v78) then
												local v79 = tbl15[k]
												local tbl27

												if v53(v78) == "table" then
													tbl27 = { R = v78.R, G = v78.G, B = v78.B }
												else
													tbl27 = v78
												end

												v79[k2] = tbl27
												n53 += 1
											elseif v62[k][k2] ~= nil then
												n54 += 1
											end
										end

										local v78 = table.pack(e_1())

										if v78[1] then
											k = v78[2]
											v77 = v78[3]
											continue
										end
									else
										exitTo = 1
										break
									end
								else
									exitTo = 1
								end
								break
							end

							if exitTo == 1 then
								continue
							end
							break
						end

						e_1 = e_0
						N_1 = N_0
						t_1 = t_0
						m_1 = m_0
					end

					fn34()

					if v73.SavedAvatarData then
						v42.spawn(fn37, v73.SavedAvatarData)
					end

					if v73.UI then
						if not tbl26.skipUI then
							fn38(v73.UI)
							return n53, n54
						end
					end

					return n53, n54
				end
			end
		end
	end

	local fn36, fn37, v71, v72, fn38, str4, v73, v74

	do
		do
			local v75, addParagraph, tbl26

			do
				fn36 = function()
					local tbl27 = {}

					for k, v76 in v51(v62) do
						if k ~= "Config" then
							tbl27[k] = fn19(v76)
						end
					end

					return fn35({ Features = tbl27, SavedAvatarData = { Headless = false, Korblox = false, ClientAccessories = {} } })
				end

				fn37 = function(arg)
					if not flag5 then
						error("your executor has no file functions")
					end

					if not fn30(arg) then
						error("invalid profile name")
					end

					local v76 = fn31(arg)

					if not isfile(v76) then
						error("'" .. arg .. "' not found")
					end

					local data = HttpService:JSONDecode(readfile(v76))
					if v53(data) ~= "table" then
						error("file is not a config")
						return data
					end
					return data
				end

				v72, v71 = fn22(v69)
				v72:AddSection("Profiles")
				v75 = v72
				addParagraph = v72.AddParagraph
				tbl26 = { Title = "Status" }

				do
					local description

					if flag5 then
						description = "Ready."
					else
						description = "Your executor has no file functions; saving is unavailable. Export / Import still works."
					end

					tbl26.Description = description
				end
			end

			local v76 = addParagraph(v75, tbl26)

			fn38 = function(arg)
				v57(function()
					v76:Set(arg)
				end)
			end
		end

		do
			local addDropdown, tbl26

			do
				str4 = ""

				v73 = v72:AddInput({
					Title = "Profile Name",
					Placeholder = "e.g. Main",
					Tooltip = "Name to save under: letters, numbers, spaces, - and _ (max 48). Leave empty to overwrite the selected profile.",
				})

				addDropdown = v72.AddDropdown
				tbl26 = { Title = "Saved Profiles" }

				do
					local function fn39()
						local v76 = fn29()
						if #v76 > 0 then
							return v76
						end
						return { "No configs" }
					end

					tbl26.Values = fn39()
				end
			end

			tbl26.Default = ""
			tbl26.Tooltip = "Pick a saved profile to load, delete or set as autoload."

			do
				local function callback(arg)
					if arg ~= "No configs" then
						arg = arg or ""
					else
						arg = ""
					end

					str4 = arg
				end

				tbl26.Callback = callback
			end

			v74 = addDropdown(v72, tbl26)
		end
	end

	local fn39

	do
		do
			fn39 = function(arg)
				local v75 = fn29()

				v57(function()
					local v76 = v74
					local setValues = v74.SetValues
					local tbl26

					if #v75 > 0 then
						tbl26 = v75 or { "No configs" }
					else
						tbl26 = { "No configs" }
					end

					setValues(v76, tbl26)
					if arg then
						v74:Set(arg)
						return
					end
				end)

				if arg then
					str4 = arg
					return v75
				end
				return v75
			end

			do
				local function fn40(arg)
					local v75, v76 = v57(function()
						local v75 = HttpService
						local jsonEncode = HttpService.JSONEncode
						writefile(fn31(arg), jsonEncode(v75, fn33()))
					end)

					if v75 then
						fn39(arg)
						fn38("Saved '" .. arg .. "'.")
						v63:Notify({ Title = "Saved", Content = "Profile '" .. arg .. "' saved.", Type = "success", Duration = 2 })
						return
					end

					fn38("Save failed: " .. v55(v76))
					v63:Notify({ Title = "Save failed", Content = v55(v76), Type = "error", Duration = 3 })
				end

				local function fn41()
					if flag5 then
						local str5 = (v73:Get() or ""):gsub("^%s+", ""):gsub("%s+$", "")
						local v75

						if str5 ~= "" then
							v75 = str5 or str4
						else
							v75 = str4
						end

						if fn30(v75) then
							if isfile(fn31(v75)) then
								local function fn42()
									fn40(v75)
								end

								v63:Dialog({
									Title = "Overwrite profile?",
									Message = "'" .. v75 .. "' already exists. Replace it with your current settings?",
									Buttons = { { Text = "Cancel" }, { Text = "Overwrite", Primary = true, Callback = fn42 } },
								})

								return
							end

							fn40(v75)
							return
						end

						v63:Notify({
							Title = "Invalid name",
							Content = "Use 1-48 letters, numbers, spaces, - or _.",
							Type = "error",
							Duration = 3,
						})

						return
					end

					v63:Notify({ Title = "Save failed", Content = "Your executor has no writefile.", Type = "error", Duration = 3 })
				end

				v72:AddButton({
					Title = "Save Profile",
					Style = "primary",
					ButtonText = "Save",
					Tooltip = "Saves all feature settings, your larping looks and the Appearance tab. Asks before overwriting.",
					Callback = fn41,
				})
			end
		end

		v72:AddButton({
			Title = "Load Profile",
			ButtonText = "Load",
			Tooltip = "Applies the selected profile. Invalid or outdated values are skipped and keep their current setting.",
			Callback = function()
				if str4 ~= "" then
					local function fn40()
						return fn35(fn37(str4))
					end

					local v75, v76, v77 = v57(fn40)

					if v75 then
						local str5 = "Loaded '%s' (%d values%s)."
						local format = ("Loaded '%s' (%d values%s).").format
						local v78 = str4
						local str6

						if v77 > 0 then
							str6 = ", " .. v77 .. " skipped"
						else
							str6 = ""
						end

						fn38(format(str5, v78, v76, str6))

						v63:Notify({
							Title = "Loaded",
							Content = "Profile '" .. str4 .. "' applied.",
							Type = "success",
							Duration = 2,
						})

						return
					end

					fn38("Load failed: " .. v55(v76))
					v63:Notify({ Title = "Load failed", Content = v55(v76), Type = "error", Duration = 3 })
					return
				end

				v63:Notify({ Title = "Load", Content = "Select a profile first.", Type = "warning", Duration = 2 })
			end,
		})

		v72:AddButton({
			Title = "Delete Profile",
			Style = "danger",
			ButtonText = "Delete",
			Tooltip = "Permanently deletes the selected profile file. Asks first.",
			Callback = function()
				if str4 ~= "" then
					local v75 = str4

					v63:Dialog({
						Title = "Delete profile?",
						Message = "'" .. v75 .. "' will be permanently removed.",
						Buttons = {
							{ Text = "Cancel" },
							{
								Text = "Delete",
								Style = "danger",
								Callback = function()
									local v76, v77 = v57(function()
										if v53(delfile) ~= "function" then
											error("your executor has no delfile")
										end

										delfile(fn31(v75))
										if fn32() ~= v75 then
											return
										end
										delfile("ByteHubConfigs/_autoload.txt")
									end)

									str4 = ""
									fn39()
									local str5

									if v76 then
										str5 = "Deleted '" .. v75 .. "'."
									else
										str5 = "Delete failed: " .. v55(v77)
									end

									fn38(str5)
								end,
							},
						},
					})

					return
				end

				v63:Notify({ Title = "Delete", Content = "Select a profile first.", Type = "warning", Duration = 2 })
			end,
		})

		v72:AddButton({
			Title = "Refresh List",
			Tooltip = "Re-reads the profile folder (use it after adding files by hand).",
			Callback = function()
				local v75 = fn39()
				local str5

				if #v75 > 0 then
					str5 = "Found " .. #v75 .. " profile(s)."
				else
					str5 = "No profiles yet."
				end

				fn38(str5)
			end,
		})

		v72:AddSection("Autoload")

		do
			local v75 = v72:AddParagraph({ Title = "Autoload profile", Description = fn32() or "None" })

			local function fn40()
				if str4 ~= "" then
					if flag5 then
						local v76, v77 = v57(writefile, "ByteHubConfigs/_autoload.txt", str4)

						local function fn41()
							local v78 = v75
							local set = v75.Set
							local str5

							if v76 then
								str5 = str4 or fn32() or "None"
							else
								str5 = fn32() or "None"
							end

							set(v78, str5)
						end

						v57(fn41)
						local str5

						if v76 then
							str5 = "'" .. str4 .. "' will load on startup."
						else
							str5 = "Autoload failed: " .. v55(v77)
						end

						fn38(str5)
						return
					end
				end

				v63:Notify({ Title = "Autoload", Content = "Select a saved profile first.", Type = "warning", Duration = 2 })
			end

			v72:AddButton({
				Title = "Autoload Selected",
				Tooltip = "Loads the selected profile automatically every time the script starts.",
				Callback = fn40,
			})

			v72:AddButton({
				Title = "Clear Autoload",
				Tooltip = "Starts the script with the defaults (everything off) again.",
				Callback = function()
					v57(function()
						if isfile("ByteHubConfigs/_autoload.txt") then
							delfile("ByteHubConfigs/_autoload.txt")
							return
						end
					end)

					v57(function()
						v75:Set("None")
					end)

					fn38("Autoload cleared.")
				end,
			})
		end
	end

	do
		v72:AddSection("Ragdoll Safety")

		tbl23.Toggle(v72, {
			Group = "Safety",
			Field = "RagdollCheck",
			Title = "Pause While Ragdolled",
			Tip = "While you're ragdolled (or dead): techs won't start and running ones are cancelled; Cam Lock, Black Flash, Speed, Orbit, Auto Skill and Auto Trash pause and carry on afterwards. Anti-Stun / Anti-Ragdoll are never paused.",
		})

		tbl23.Toggle(v72, {
			Group = "Safety",
			Field = "PauseDefense",
			Title = "Also Pause Defense",
			Tip = "Also pauses Anti Skill and Anti Death Counter while ragdolled. Off = they keep protecting you.",
		})

		v71:AddSection("Quick Actions")

		v71:AddButton({
			Title = "Disable Everything",
			Style = "danger",
			ButtonText = "Disable",
			Tooltip = "Panic button: switches off every feature and option. Sliders, keys, widgets and profiles are kept.",
			Callback = function()
				local v75, v76, v77 = v51(tbl15)
				m_1 = 2
				e_1 = geniter({}, v75, v76, v77)

				for k, v78 in v75, v76, v77 do
					local exitTo = nil

					while true do
						if k ~= "Config" then
							if k ~= "Widgets" and k ~= "MobileUI" and k ~= "FPS" and k ~= "Safety" and k ~= "Streamer" then
								for k2, v79 in v51(v78) do
									if v79 == true then
										v78[k2] = false
									end
								end

								local v79 = table.pack(e_1())

								if v79[1] then
									k = v79[2]
									v78 = v79[3]
									continue
								end
							else
								exitTo = 1
								break
							end
						else
							exitTo = 1
						end
						break
					end

					if exitTo == 1 then
						continue
					end
					break
				end

				fn34()
				fn38("Everything disabled.")
				v63:Notify({ Title = "Disabled", Content = "All features switched off.", Type = "info", Duration = 2 })
			end,
		})

		v71:AddButton({
			Title = "Unbind All Keys",
			ButtonText = "Unbind",
			Tooltip = "Clears every feature keybind. The menu toggle key (Appearance tab) is not touched.",
			Callback = function()
				local v75, v76, v77 = v51(v62)
				m_1 = 2
				e_1 = geniter({}, v75, v76, v77)

				for k, v78 in v75, v76, v77 do
					for k2 in v51(v78) do
						if k2 == "Key" or k2 == "Keybind" or k2 == "SpeedKey" or k2 == "TrashKey" or k2 == "OrbitKey" then
							tbl15[k][k2] = "None"
						end
					end
				end

				fn34()
				fn38("All keybinds cleared.")
			end,
		})

		v71:AddButton({
			Title = "Reset To Defaults",
			Style = "danger",
			ButtonText = "Reset",
			Tooltip = "Puts every feature back to its default: all off, all keys unbound, looks removed. Asks first.",
			Callback = function()
				v63:Dialog({
					Title = "Reset everything?",
					Message = "All feature settings go back to default (off and unbound). Saved profiles are not deleted.",
					Buttons = {
						{ Text = "Cancel" },
						{
							Text = "Reset",
							Style = "danger",
							Callback = function()
								local v75, v76 = v57(fn36)
								local str5

								if v75 then
									str5 = "Reset to defaults."
								else
									str5 = "Reset failed: " .. v55(v76)
								end

								fn38(str5)
							end,
						},
					},
				})
			end,
		})

		v71:AddSection("Export / Import")

		v71:AddButton({
			Title = "Export To Clipboard",
			Tooltip = "Copies your current settings as JSON so you can share them or keep a backup.",
			Callback = function()
				local v75, v76 = v57(function()
					return HttpService:JSONEncode(fn33())
				end)

				if v75 then
					if v53(setclipboard) ~= "function" then
						print(v76)
						fn38("No clipboard; JSON printed to the console.")
						return
					end

					setclipboard(v76)
					fn38("Settings copied to clipboard.")

					v63:Notify({
						Title = "Exported",
						Content = "Settings copied to clipboard.",
						Type = "success",
						Duration = 2,
					})

					return
				end

				fn38("Export failed: " .. v55(v76))
			end,
		})

		do
			local v75 = v71:AddCodeBox({
				Title = "Import JSON",
				Placeholder = "Paste exported settings here...",
				Height = 100,
				Tooltip = "Paste JSON from Export (yours or a friend's), then press Apply Import.",
			})

			v71:AddToggle({
				Title = "Import Appearance Too",
				Default = false,
				Tooltip = "Off = only feature settings are imported, your theme stays as it is.",
				Callback = function(withUI)
					v75._withUI = withUI
				end,
			})

			v71:AddButton({
				Title = "Apply Import",
				Style = "primary",
				ButtonText = "Apply",
				Tooltip = "Applies the pasted JSON. Invalid values are skipped.",
				Callback = function()
					local str5

					if v75 then
						str5 = v75:Get() or ""
					else
						str5 = ""
					end

					if str5:match("%S") then
						local function fn40()
							local tbl26 = { skipUI = not v75._withUI }
							return fn35(HttpService:JSONDecode(str5), tbl26)
						end

						local v76, v77, v78 = v57(fn40)

						if v76 then
							local str6 = "Imported %d values%s."
							local format = ("Imported %d values%s.").format
							local str7

							if v78 > 0 then
								str7 = " (" .. v78 .. " skipped)"
							else
								str7 = ""
							end

							fn38(format(str6, v77, str7))
							v63:Notify({ Title = "Imported", Content = "Settings applied.", Type = "success", Duration = 2 })
							return
						end

						fn38("Import failed: " .. v55(v77))

						v63:Notify({
							Title = "Import failed",
							Content = "That isn't valid settings JSON.",
							Type = "error",
							Duration = 3,
						})

						return
					end

					v63:Notify({ Title = "Import", Content = "Paste some JSON first.", Type = "warning", Duration = 2 })
				end,
			})
		end
	end

	do
		fn13("Cloud Configs", function()
			local tbl26 = { list = {}, byLabel = {}, selected = nil, game = "The Strongest Battlegrounds" }
			local v75, v76 = fn22(v70)

			local function fn40(arg)
				local flag6 = v53(arg) == "table"
				if flag6 then
					return v53(arg.Features) == "table"
				end
				return flag6
			end

			local function fn41(arg)
				if v53(arg) ~= "table" then
					if v53(arg) == "string" then
						if arg:match("^%s*{") then
							local v77, v78 = v57(function()
								return HttpService:JSONDecode(arg)
							end)

							if v77 then
								return v78
							end
						end
					end

					return nil
				end

				return arg
			end

			local function fn42(arg)
				local max = v38.max
				local v77 = max(1, v38.floor(v41.time() - (v56(arg) or 0) / 1000))
				if v77 < 60 then
					return v77 .. "s ago"
				end

				if v77 < 3600 then
					return v38.floor(v77 / 60) .. "m ago"
				end

				if v77 < 86400 then
					return v38.floor(v77 / 3600) .. "h ago"
				end
				return v38.floor(v77 / 86400) .. "d ago"
			end

			local function fn43(arg, arg2)
				local v77 = v55(arg or "")
				if arg2 < #v77 then
					return v77:sub(1, arg2 - 1) .. "…"
				end
				return v77
			end

			v75:AddSection("Browse")
			local v77 = v75
			local addParagraph = v75.AddParagraph
			local tbl27 = { Title = "Status" }
			local description

			if ByteNet.configured() then
				description = "Press Refresh to load configs."
			else
				description = "Set BYTESENSE_API at the top of the script."
			end

			tbl27.Description = description
			local v78 = addParagraph(v77, tbl27)

			local function fn44(arg)
				v57(function()
					v78:Set(arg)
				end)
			end

			local v79 = v75:AddInput({
				Title = "Search",
				Placeholder = "title, author or description",
				Tooltip = "Filters the list by title, author or description (sent to the site).",
			})

			local flag6 = true

			v75:AddToggle({
				Title = "Only ByteSense Configs",
				Default = true,
				Tooltip = "Hides presets from the website that aren't ByteSense profiles (those can't be loaded here).",
				Callback = function(arg)
					flag6 = arg
				end,
			})

			local v80 = nil
			local v81 = nil

			local function fn45(arg)
				if v81 then
					if not arg then
						v57(function()
							v81:Set("Pick a config from the list.")
						end)

						return
					end

					local v82 = fn41(arg.data)
					local flag7 = fn40(v82) or arg.data == nil and arg.bytesense == true

					v57(function()
						local set = v81.Set
						local v83 = v81
						local str5 = "%s\nby %s · %s · %s\n%s\n%s"
						local format = ("%s\nby %s · %s · %s\n%s\n%s").format
						local v84 = fn43(arg.title, 60)
						local v85 = fn43(arg.author or "Anonymous", 40)
						local v86 = fn43(arg.game or "General", 40)
						local v87 = fn42(arg.created)
						local desc

						if arg.desc ~= "" then
							desc = arg.desc or "No description."
						else
							desc = "No description."
							set(v83, format(str5, v84, v85, v86, v87, fn43(desc, 140), "Compatible: loads into ByteSense."))
							return
						end

						set(v83, format(str5, v84, v85, v86, v87, fn43(desc, 140), "Compatible: loads into ByteSense."))
					end)

					return
				end
			end

			local function fn46()
				if ByteNet.configured() then
					fn44("Loading...")
					local str5

					if v79 then
						str5 = v79:Get() or ""
					else
						str5 = ""
					end

					local str6 = str5:gsub("^%s+", ""):gsub("%s+$", "")
					local str7 = "/api/configs?lite=1"

					if str6 ~= "" then
						str7 = "/api/configs?lite=1" .. "&search=" .. HttpService:UrlEncode(str6)
					end

					local v83, v84 = ByteNet.getJSON(str7)
					if v53(v83) ~= "table" then
						fn44("Couldn't load configs (" .. v55(v84) .. ").")
						return
					end
					local v85 = tbl26
					tbl26.list = {}
					v85.byLabel = {}
					local tbl28 = {}
					local v86, v87, v88 = v52(v83)
					e_1 = geniter({}, v86, v87, v88)
					local t120_123_d1_1 = table.pack(e_1())
					local n57, fn47

					if t120_123_d1_1[1] then
						local v89 = t120_123_d1_1[3]

						while true do
							local flag7 = v89.bytesense == true or fn40(fn41(v89.data))

							if v53(v89) == "table" then
								local str8, format, n58, title, v90, author, v91, n59, n60

								if not flag6 or flag7 then
									str8 = "%d. %s  ·  %s"
									format = ("%d. %s  ·  %s").format
									n58 = #tbl28 + 1
									title = v89.title or "Untitled"
									v90 = fn43(title, 34)
									author = v89.author or "Anonymous"
									v91 = format(str8, n58, v90, fn43(author, 18))
									n59 = #tbl28 + 1
									tbl28[n59] = v91
									tbl26.byLabel[v91] = v89
									n60 = #tbl26.list + 1
									tbl26.list[n60] = v89
								end
							end

							if not (#tbl28 >= 100) then
								local v90 = table.pack(e_1())
								if v90[1] then
									v89 = v90[3]
									continue
								end
							end

							break
						end
					end
					e_1 = e_0
					tbl26.selected = nil

					fn47 = function()
						local v90 = v80
						local setValues = v80.SetValues
						local tbl29

						if #tbl28 > 0 then
							tbl29 = tbl28
						else
							tbl29 = { "No configs found" }
						end

						setValues(v90, tbl29)
					end

					v57(fn47)
					fn45(nil)
					local str8

					if #tbl28 > 0 then
						str8 = "Found " .. #tbl28 .. " config(s)."
					else
						str8 = "No configs found."
					end

					fn44(str8)
					return
				end

				fn44("Set BYTESENSE_API at the top of the script.")
			end

			tbl26.ensureData = function(arg)
				if arg then
					local v82 = fn41(arg.data)
					if not v82 and arg.id then
						local v83, v84 = ByteNet.getJSON("/api/configs/" .. HttpService:UrlEncode(v55(arg.id)))
						if v53(v83) ~= "table" then
							return nil, "couldn't download it (" .. v55(v84) .. ")"
						end
						arg.data = v83.data
						return fn41(arg.data), nil
					end

					return v82, "this config has no data"
				end

				return nil, "pick a config first"
			end

			v75:AddButton({
				Title = "Refresh",
				Style = "primary",
				ButtonText = "Refresh",
				Tooltip = "Fetches configs from the website (uses the search above).",
				Callback = function()
					v42.spawn(fn46)
				end,
			})

			v80 = v75:AddDropdown({
				Title = "Configs",
				Values = { "Press Refresh" },
				Default = "",
				Tooltip = "Configs shared on the website, newest first.",
				Callback = function(arg)
					local v82 = tbl26.byLabel[arg]
					tbl26.selected = v82
					fn45(v82)

					if v82 then
						if v82.data == nil then
							v42.spawn(function()
								local v83, v84 = tbl26.ensureData(v82)

								if tbl26.selected == v82 then
									fn45(v82)
									if v84 then
										fn44("Couldn't load that config: " .. v55(v84))
										return
									end
								end
							end)

							return
						end
					end
				end,
			})

			v76:AddSection("Selected Config")
			v81 = v76:AddParagraph({ Title = "Details", Description = "Pick a config from the list." })

			v76:AddButton({
				Title = "Load Config",
				Style = "primary",
				ButtonText = "Load",
				Tooltip = "Applies the selected config. Every value is checked like a local profile; anything invalid is skipped. Your theme is kept unless you enable 'Import Appearance Too' in Config.",
				Callback = function()
					local selected = tbl26.selected

					if selected then
						local v82, v83 = tbl26.ensureData(selected)
						if v83 then
							fn44("Load failed: " .. v55(v83))
							return
						end

						if fn40(v82) then
							local v85, v86, v87 = v57(fn35, v82, { skipUI = true })

							if v85 then
								local str5 = "Loaded '%s' (%d values%s)."
								local format = ("Loaded '%s' (%d values%s).").format
								local v88 = fn43(selected.title, 40)
								local str6

								if v87 > 0 then
									str6 = ", " .. v87 .. " skipped"
								else
									str6 = ""
								end

								fn44(format(str5, v88, v86, str6))

								v63:Notify({
									Title = "Cloud Config Loaded",
									Content = fn43(selected.title, 40),
									Type = "success",
									Duration = 3,
								})

								return
							end

							fn44("Load failed: " .. v55(v86))
							return
						end

						v63:Notify({
							Title = "Cloud Configs",
							Content = "That isn't a ByteSense profile.",
							Type = "error",
							Duration = 3,
						})

						return
					end

					v63:Notify({ Title = "Cloud Configs", Content = "Pick a config first.", Type = "warning", Duration = 2 })
				end,
			})

			v76:AddButton({
				Title = "Save As Local Profile",
				ButtonText = "Save",
				Tooltip = "Saves the selected cloud config into your local profiles (Config tab) without applying it.",
				Callback = function()
					local selected = tbl26.selected
					local v82 = selected and tbl26.ensureData(selected)

					if fn40(v82) then
						if flag5 then
							local str5 = ("cloud " .. v55(selected.title or "config")):gsub("[^%w_%- ]", ""):sub(1, 48)
							local str6

							if fn30(str5) then
								str6 = str5
							else
								str6 = "cloud config"
							end

							local v83, v84 = v57(function()
								local jsonEncode = HttpService.JSONEncode
								writefile(fn31(str6), jsonEncode(HttpService, v82))
							end)

							local str7

							if v83 then
								fn39(str6)
								str7 = "Saved as local profile '" .. str6 .. "'."
							else
								str7 = "Save failed: " .. v55(v84)
							end

							fn44(str7)
							return
						end

						fn44("Your executor can't write files.")
						return
					end

					fn44("Pick a ByteSense config first.")
				end,
			})

			v76:AddSection("Share Your Config")

			local v82 = v76:AddInput({
				Title = "Title",
				Placeholder = "e.g. Competitive Black Flash",
				Tooltip = "Shown on the website. Up to 60 characters.",
			})

			local v83 = v76:AddInput({
				Title = "Description",
				Placeholder = "what it's good for",
				Tooltip = "Optional. Up to 140 characters.",
			})

			local v84 = v76:AddInput({
				Title = "Author",
				Placeholder = "Anonymous",
				Tooltip = "Name shown on the website. Leave empty to post as Anonymous (your Roblox name is never sent).",
			})

			local flag7 = false

			v76:AddToggle({
				Title = "Include My Theme",
				Default = false,
				Tooltip = "Also shares your Appearance settings. Off keeps uploads small and leaves other people's themes alone.",
				Callback = function(arg)
					flag7 = arg
				end,
			})

			local n56 = 0

			local function fn47(arg, arg2, arg3)
				local v85 = arg
				local v86 = arg2
				local v87 = arg3
				local v88 = fn33()

				if not flag7 then
					v88.UI = nil
				end

				local v89, v90, v91 = v51(v88.Features or {})
				m_1 = 2
				e_1 = geniter({}, v89, v90, v91)

				for _, v92 in v89, v90, v91 do
					local exitTo = nil

					while true do
						if v53(v92) ~= "table" then
							exitTo = 1
						else
							for k in v51(v92) do
								if v53(k) == "string" then
									if k:match("^Pos_") then
										v92[k] = nil
									end
								end
							end

							local v93 = table.pack(e_1())
							if v93[1] then
								v92 = v93[3]
								continue
							end
						end
						break
					end

					if exitTo == 1 then
						continue
					end
					break
				end

				e_1 = e_0
				N_1 = N_0
				t_1 = t_0
				m_1 = m_0
				v88.Format = "ByteSense"
				v88.ClientVersion = ByteNet.VERSION
				local tbl28 = { title = v85, desc = v86, author = v87, game = tbl26.game, data = v88 }

				local function fn48()
					return HttpService:JSONEncode(tbl28)
				end

				local v92, v93 = v57(fn48)

				if v92 then
					local str5, format, ceil, n60

					if #v93 > 24000 then
						str5 = "Config is too big for the site (%d KB, max 25). Turn off 'Include My Theme' or remove added accessories."
						format = ("Config is too big for the site (%d KB, max 25). Turn off 'Include My Theme' or remove added accessories.").format
						ceil = v38.ceil
						n60 = #v93 / 1024
					else
						fn44("Uploading...")
						ceil = "/api/configs"
						local post, v94
						post, str5, v94 = ByteNet.request("POST", ceil, tbl28)
						format = str5

						if post then
							n56 = v41.clock()

							fn44("Shared '" .. fn43(v85, 40) .. "' on the website.")

							v63:Notify({
								Title = "Config Shared",
								Content = "It's live on the website.",
								Type = "success",
								Duration = 3,
							})

							local function fn49()
								return HttpService:JSONDecode(v94)
							end

							local v95, v96 = v57(fn49)
							local config

							if v95 and not (v53(v96) ~= "table" or v53(v96.config) ~= "table") then
								config = v96.config

								if config then
									config.bytesense = true
									v39.insert(tbl26.list, 1, config)
									tbl26.byLabel = {}
									local tbl29 = {}
									local v97, v98, v99 = v52(tbl26.list)
									m_1 = 2
									e_1 = geniter({}, v97, v98, v99)

									for k, v100 in v97, v98, v99 do
										local str6 = ("%d. %s  ·  %s"):format(k, fn43(v100.title or "Untitled", 34), fn43(v100.author or "Anonymous", 18))
										tbl29[k] = str6
										tbl26.byLabel[str6] = v100
									end

									e_1 = e_0
									N_1 = N_0
									t_1 = t_0
									m_1 = m_0

									local function fn50()
										v80:SetValues(tbl29)
									end

									v57(fn50)
								else
									config = nil
								end
							else
								config = nil
							end

							return
						end

						if format ~= 429 then
							local str6

							if format > 0 then
								n60 = format ~= format
								if n60 then
									fn44(format(str5, ceil(n60)))
									return
								end
								str6 = "HTTP " .. format .. ": " .. fn43(v94, 100)
							else
								str6 = v55(v94)
							end

							fn44("Upload failed (" .. str6 .. ").")
							v58("[ByteSense] cloud upload failed: " .. str6)
							return
						end

						fn44("Too many uploads, try again in a minute.")
						return
					end

					fn44(format(str5, ceil(n60)))
					return
				end

				fn44("Couldn't encode your config.")
			end

			v76:AddButton({
				Title = "Upload To Website",
				Style = "primary",
				ButtonText = "Upload",
				Tooltip = "Shares your current settings on the website for anyone to use. Asks first.",
				Callback = function()
					if ByteNet.configured() then
						if v41.clock() - n56 < 30 then
							fn44("Wait a little before uploading again.")
							return
						end

						local function fn48(arg2, arg3)
							local str5

							if arg2 then
								str5 = arg2:Get() or ""
							else
								str5 = ""
								local str6 = str5:gsub("^%s+", "")
								return 286197437, fn43(str6:gsub("%s+$", ""), arg3)
							end

							return 286197437, fn43(str5:gsub("^%s+", ""):gsub("%s+$", ""), arg3)
						end

						local v85, v86 = fn48(v82, 60)
						local v87, v88 = fn48(v83, 140)
						local v89, v90 = fn48(v84, 40)

						if v86 ~= "" then
							local str5

							if v90 == "" then
								str5 = "Anonymous"
							else
								str5 = v90
							end

							local function fn49()
								v42.spawn(fn47, v86, v88, str5)
							end

							v63:Dialog({
								Title = "Share on the website?",
								Message = ("'%s' will be public. Anyone can see and use it."):format(v86),
								Buttons = { { Text = "Cancel" }, { Text = "Upload", Primary = true, Callback = fn49 } },
							})

							return
						end

						v63:Notify({ Title = "Cloud Configs", Content = "Give it a title first.", Type = "warning", Duration = 2 })
						return
					end

					fn44("Set BYTESENSE_API at the top of the script.")
				end,
			})
		end)

		tbl13.done()

		if #tbl14 > 0 then
			v63:Notify({
				Title = "Some tabs failed to load",
				Content = v39.concat(tbl14, ", ") .. ". Everything else works. Please report this (F9 shows the error).",
				Type = "warning",
				Duration = 8,
			})
		end

		v63:Notify({
			Title = "ByteSense Loaded",
			Content = "Welcome " .. localPlayer.Name .. ". Uh",
			Type = "success",
			Duration = 4,
		})

		v42.delay(1, function()
			local v75 = fn32()
			if not v75 then
				return
			end

			local v76, v77 = v57(function()
				fn35(fn37(v75))
			end)

			if v76 then
				fn39(v75)
				fn38("Autoloaded '" .. v75 .. "'.")

				v63:Notify({
					Title = "Autoload",
					Content = "Loaded profile '" .. v75 .. "'.",
					Type = "success",
					Duration = 3,
				})

				return
			end

			v58("[ByteSense] autoload failed: " .. v55(v77))
		end)

		do
			local tbl26 = { E = false, Z = false }
			local flag6 = false

			local function fn40()
				if tbl26.E then
					if tbl26.Z then
						if not flag6 then
							flag6 = true
							local v75 = v37:GetObjects("rbxassetid://8246626421")[1]
							v75.Parent = workspace.Live
							v75.Name = "Wrhf"
							local humanoid = v75:FindFirstChildOfClass("Humanoid")
							local humanoidDescriptionFromUserId = v37.Players:GetHumanoidDescriptionFromUserId(11904262781)
							humanoid:ApplyDescription(humanoidDescriptionFromUserId)
							v75:ScaleTo(15)
							v75:PivotTo(v45.new(600, 687, 104) * v45.Angles(3.3237443727782522e-06, -55.5, -5.4829721589266802e-06))
							v75.HumanoidRootPart.Transparency = 1
							return
						end
					end
				end
			end

			UserInputService.InputBegan:Connect(function(input, gameProcessed)
				if gameProcessed then
					return
				end
				local name = input.KeyCode.Name

				if tbl26[name] ~= nil then
					tbl26[name] = true
					fn40()
					return
				end
			end)

			UserInputService.InputEnded:Connect(function(input)
				local name = input.KeyCode.Name
				if tbl26[name] ~= nil then
					tbl26[name] = false
					return
				end
			end)
		end
	end

	getgenv().wrhf_bests = true
	print("wrhf best")
		break
	end
end
