

shared.glory = {
    ["Main"] = {
        ["Authentication"] = {
            ["Script Key"] = " Put your key here ";
        };

        ["Checks"] = {
            ["Visible"] = {
                ["Enabled"] = true;
                ["Type"] = "Normal" --[[ Normal / Muzzle { Normal = seen from your camera, Muzzle = your gun's muzzle can actually hit them and they're in range } ]];
            };

            ["Visible When Locking"] = false --[[ If you want to lock on through walls, set this to false ]];
            ["Knocked"] = true;
            ["Grabbed"] = true;
            ["Crew"] = true;
            ["Friend"] = false;
            ["Forcefield"] = false;

            ["Local"] = { --[[ Checks applied to yourself ]]
                ["Knocked"] = true;
                ["Grabbed"] = false;
                ["Forcefield"] = false;
                ["Typing"] = true;
            };
        };
    };

    ["Keybinds"] = {
        ["Combat"] = {
            ["Target"] = "C";
            ["Trigger Bot"] = "V";
        };

        ["Character"] = {
            ["Speed"] = "T";
            ["Jump Power"] = "J";
            ["Wall Jump"] = "Y";
            ["Inventory Sorter"] = "F2";
            ["Panic Ground"] = "X";
        };

        ["Visuals"] = {
            ["ESP"] = "P";
            ["Overlay"] = "K";
        };
    };

    ["Combat"] = {
        ["Camlock"] = {
            ["Enabled"] = true;

            ["Targeting"] = "Target" --[[ Target / Automatic ]];
            ["Activation"] = "Toggle" --[[ Hold / Toggle ]];

            ["Weapon Whitelist"] = {
                ["Enabled"] = false --[[ false = works all the time ]];

                ["Weapons"] = {
                    "[Double-Barrel SG]";
                    "[Revolver]";
                    "[TacticalShotgun]";
                };
            };

            ["Hit Location"] = {
                ["Part"] = { "Head" } --[[ Any R15 Parts, aims at whichever listed part is nearest your cursor, Closest = every part ]];
                ["Point"] = {true; 100} --[[ Enabled, Scale ( Percentage ) { Aims at the point on the chosen part nearest your cursor, 100 = across the entire part, 50 = around 50% of the center } ]];
            };

            ["Prediction"] = {
                ["Enabled"] = false;

                ["Value"] = {
                    ["X"] = 0;
                    ["Y"] = 0;
                    ["Z"] = 0;
                };
            };

            ["Camera Mode"] = { --[[ false = camlock will not work in said camera mode ]]
                ["First Person"] = true;
                ["Third Person"] = true;
                ["Shift Locked"] = true;
            };


            ["Snappiness"] = {
                ["Enabled"] = false;
                ["Ramp"] = {false; 0.5} --[[ Enabled, Value ( seconds ) ]];

                ["Value"] = { --[[ 0 = Smooth, 1 = Blatant, vice versa ]]
                    ["X"] = 0.1;
                    ["Y"] = 0.1;
                };

                ["Easing"] = {
                    ["Style"] = "Linear" --[[ https://create.roblox.com/docs/reference/engine/enums/EasingStyle ]];
                    ["Direction"] = "InOut" --[[ In / Out / InOut ]];
                };
            };

            ["FOV"] = {
                ["Enabled"] = false;
                ["Visible"] = false;
                ["Color"] = Color3.fromRGB(255, 255, 255);

                ["Size"] = { --[[ Measured around the target, 100 = 1 stud ]]
                    ["Left Width"] = 20;
                    ["Right Width"] = 20;
                    ["Upper Height"] = 20;
                    ["Lower Height"] = 20;
                };
            };
        };

        ["Silent Aim"] = {
            ["Enabled"] = true;
            ["Targeting"] = "Target" --[[ Target / Automatic ]];
            ["Hit Chance"] = 100 --[[ Percentage ]];

            ["Weapon Whitelist"] = {
                ["Enabled"] = true --[[ false = redirects with anything held ]];

                ["Weapons"] = {
                    "[Double-Barrel SG]";
                    "[Revolver]";
                    "[TacticalShotgun]";
                };
            };

            ["Hit Location"] = {
                ["Part"] = { "Closest" } --[[ Any R15 Parts, aims at whichever listed part is nearest your cursor, Closest = every part ]];
                ["Point"] = {true; 55} --[[ Enabled, Scale ( Percentage ) { Aims at the point on the chosen part nearest your cursor, 100 = across the entire part, 50 = around 50% of the center } ]];

                ["Range Based"] = { --[[ Overrides Part by distance, Close parts within Distance studs, Far parts past it ]]
                    ["Enabled"] = false;
                    ["Distance"] = 75;
                    ["Close"] = { "Head" };
                    ["Far"] = { "UpperTorso", "HumanoidRootPart" };
                };
            };

            ["Prediction"] = {
                ["Enabled"] = false;
                ["Mode"] = "Regular" --[[ Regular / Automatic ]];

                ["Value"] = { --[[ Regular only ]]
                    ["X"] = 0;
                    ["Y"] = 0;
                    ["Z"] = 0;
                };

                ["Scale"] = 1 --[[ Automatic only ]];
            };

            ["FOV"] = {
                ["Enabled"] = false;
                ["Visible"] = false;
                ["Color"] = Color3.fromRGB(255, 255, 255);

                ["Size"] = { --[[ Measured around the target, 100 = 1 stud ]]
                    ["Left Width"] = 20;
                    ["Right Width"] = 20;
                    ["Upper Height"] = 20;
                    ["Lower Height"] = 20;
                };
            };
        };

        ["Trigger Bot"] = {
            ["Enabled"] = true;

            ["Settings"] = {
                ["Targeting"] = "Target" --[[ Target / Automatic ]];
                ["Activation"] = "Toggle" --[[ Hold / Toggle ]];
                ["Fire When"] = "FOV" --[[ FOV / Crosshair ]];
            };

            ["Weapon Whitelist"] = {
                ["Enabled"] = true --[[ false = fires with anything held ]];

                ["Weapons"] = {
                    "[Double-Barrel SG]";
                    "[Revolver]";
                    "[TacticalShotgun]";
                };
            };

            ["Delay"] = { --[[ Milliseconds between shots, per weapon ]]
                ["[Double-Barrel SG]"] = 0;
                ["[Revolver]"] = 0;
                ["[TacticalShotgun]"] = 0;
            };

            ["FOV"] = {
                ["Enabled"] = false;
                ["Visible"] = false;
                ["Color"] = Color3.fromRGB(255, 255, 255);

                ["Size"] = { --[[ Measured around the target, 100 = 1 stud ]]
                    ["Left Width"] = 20;
                    ["Right Width"] = 20;
                    ["Upper Height"] = 20;
                    ["Lower Height"] = 20;
                };
            };
        };
    };

    ["Gun Modifications"] = {
        ["Spread"] = {
            ["Enabled"] = true;

            ["Weapons"] = { --[[ Min, Max { 1 = Normal Spread, 0 = No Spread } ]]
                ["[Double-Barrel SG]"] = {0; 0};
                ["[TacticalShotgun]"] = {0; 0};
            };
        };

        ["Damage"] = {
            ["Enabled"] = true;

            ["Weapons"] = { --[[ Full / High / Normal / Minimum ]]
                ["[Double-Barrel SG]"] = "Full";
                ["[Revolver]"] = "Full";
                ["[TacticalShotgun]"] = "Full";
            };
        };

        ["Delay"] = {
            ["Enabled"] = true;

            ["Weapons"] = { --[[ Percentage of normal delay { 100 = Normal, 50 = Half, 0 = No Delay } ]]
                ["[Double-Barrel SG]"] = 0;
                ["[Revolver]"] = 0;
                ["[TacticalShotgun]"] = 0;
                ["[Deagle]"] = 0;
            };
        };

        ["Wallbang"] = {
            ["Enabled"] = true;
            ["Trigger Bot"] = false --[[ Trigger Bot also fires whenever a wallbang on your target is available ]];
        };

        ["Auto Shoot"] = { -- [[ Self explanatory ]]
            ["Enabled"] = true;

            ["Auto Reload"] = { --[[ Only reloads when your gun isn't already full ]]
                ["Enabled"] = true;
                ["Empty"] = true --[[ As soon as your gun is empty ]];
                ["Target Down"] = true --[[ When the player you were shooting gets knocked, dies or leaves ]];
                ["No Target"] = false --[[ Whenever there is nobody to shoot ]];
            };

            ["Shots Per Frame"] = 1 --[[ How many times it shoots every frame, having this too high may cause frame drops { recommend 1 through 10 }]];
        };
    };

    ["Character"] = {
        ["Speed"] = {
            ["Enabled"] = true;

            ["Settings"] = {
                ["Activation"] = "Toggle" --[[ Hold / Toggle ]];
                ["Mode"] = "Velocity" --[[ Multiply / Normal / Velocity ]];
                ["Lerp Speed"] = 0.35 --[[ Velocity only, how fast you speed up, higher = snappier ]];
            };

            ["Value"] = { --[[ Multiply = times your normal speed ( 1 = Normal Speed ), Normal = your walk speed is set to this value ( 16 = Default ), Velocity = how fast you slide in studs per second ]]
                ["Normal"] = 1250;
                ["Shooting"] = 1250;
                ["Reloading"] = 1250;
                ["Low Health"] = 1250;
            };
        };

        ["Jump Power"] = {
            ["Enabled"] = false;

            ["Settings"] = {
                ["Activation"] = "Toggle" --[[ Hold / Toggle ]];
                ["Mode"] = "Multiply" --[[ Multiply / Normal ]];
            };

            ["Value"] = { --[[ Multiply = times your normal jump ( 1 = Normal Jump ), Normal = your jump power is set to this value ]]
                ["Normal"] = 1.5;
                ["Shooting"] = 1.5;
                ["Reloading"] = 1.5;
                ["Low Health"] = 1.5;
            };
        };

        ["Wall Jump"] = {
            ["Enabled"] = true;

            ["Multiplier"] = { --[[ 1 = Normal Jump Power ]]
                ["Normal"] = 1.2;
                ["Shooting"] = 1.2;
                ["Reloading"] = 1.2;
                ["Low Health"] = 1.2;
            };
        };

        ["Misc"] = {
            ["No Jump Cooldown"] = true;
            ["No Tripping"] = true;
        };

        ["Void Save"] = { --[[ Makes sure you don't fall out of the map ]]
            ["Enabled"] = false;
            ["Depth"] = 1e6 --[[ How far down to look for ground ]];

            ["Teleport Away"] = {
                ["Enabled"] = false;
                ["Samples"] = 12 --[[ Points to scan for ground ]];
                ["Radius"] = 1500 --[[ How far out to scan ]];
            };
        };

        ["Panic Ground"] = { --[[ Teleports you down when you press the keybind ]]
            ["Enabled"] = true;
            ["Stabilize"] = true --[[ So you don't bounce back up after teleporting down]];
        };

        ["Anti Stomp"] = {
            ["Enabled"] = true;
        };

        ["Inventory Sorter"] = {
            ["Enabled"] = true;

            ["Order"] = { --[[ Slot order from 1 to 10, "" = fill the slot with whatever is left over ]]
                "[Double-Barrel SG]";
                "[Revolver]";
                "[TacticalShotgun]";
                "[Knife]";
                "[Katana]" --[[ For void falls games]];
            };
        };
    };

    ["Visuals"] = {
        ["ESP"] = {
            ["Enabled"] = true;

            ["Name"] = {
                ["Enabled"] = true;
                ["Text Size"] = 8;

                ["Colors"] = {
                    ["Normal"] = Color3.fromRGB(255, 255, 255);
                    ["Target"] = Color3.fromRGB(235, 145, 160);
                };
            };

            ["Bars"] = { --[[ Side { Left / Right / Bottom }, Gradient { Full, Empty } ]]
                ["Health"] = {
                    ["Enabled"] = true;
                    ["Side"] = "Bottom";
                    ["Gradient"] = {Color3.fromRGB(0, 255, 60); Color3.fromRGB(255, 0, 0)};
                };

                ["Armor"] = {
                    ["Enabled"] = true;
                    ["Side"] = "Bottom";
                    ["Gradient"] = {Color3.fromRGB(0, 200, 255); Color3.fromRGB(0, 50, 255)};
                };
            };
        };

        ["Overlay"] = {
            ["Enabled"] = true;
            ["Style"] = "Side" --[[ Side / Stacked ]];

            ["Display"] = {
                ["Content"] = "/getglory";
                ["Brand"] = "glory.cc" --[[ Stacked only ]];

                ["Position"] = {
                    ["X"] = -20;
                    ["Y"] = 0;
                };

                ["Font"] = 3 --[[ https://create.roblox.com/docs/reference/engine/enums/Font ]];
                ["Text Size"] = 16;
                ["Active Only"] = false --[[ Side only, hides disabled features ]];
            };

            ["Colors"] = {
                ["Text"] = Color3.fromRGB(180, 180, 180);
                ["Accent"] = Color3.fromRGB(180, 140, 255);
                ["Enabled"] = Color3.fromRGB(255, 255, 255);
                ["Disabled"] = Color3.fromRGB(100, 100, 100);
            };
        };
    };

    ["Cosmetics"] = {
        ["Skin Changer"] = {
            ["Enabled"] = true;
            ["Unlock All"] = false --[[ Shows every skin as owned in the skins menu ]];

            ["Skins"] = { --[[ Weapon = Skin Name ]]
                ["[Double-Barrel SG]"] = "Galaxy";
                ["[Revolver]"] = "DH-Stars II";
                ["[TacticalShotgun]"] = "Galaxy";
                ["[Knife]"] = "Bitcoin";
            };

            ["Bullet Beams"] = { --[[ Hood Customs only, Weapon = Beam Name ]]
            };
        };

        ["Avatar Changer"] = {
            ["Enabled"] = false;
            ["Target"] = "" --[[ Username or UserId ]];

            ["Appearance"] = {
                ["Skinny"] = false;
                ["Headless"] = false;
                ["Korblox"] = false;
            };
        };
    };
}
local glory = {}
local LPH_NO_VIRTUALIZE = function(fn)
	return fn
end
glory.b = function()
	return true
end
glory.c = function()
	return true
end
glory.e = function()
	local mod_d = glory.d()
	local now = os.clock
	local M = {}
	M.list = {}
	M.active = nil
	M.allows = function(feature, fallback)
		local active = M.active
		local features = active and active.features
		local value = features and features[feature]
		if value == nil then
			return fallback
		end
		return value
	end
	M.resolve = function(path)
		local segments = string.split(path, ".")
		local ok, current = pcall(mod_d.get, segments[1])
		if not ok then
			return nil
		end
		for i = 2, #segments do
			if not current then
				break
			end
			current = current:FindFirstChild(segments[i])
		end
		return current
	end
	M.await = function(paths, deadline)
		while true do
			local unresolved
			for _, path in paths do
				if not M.resolve(path) then
					unresolved = path
					break
				end
			end
			if not unresolved then
				return nil
			end
			if deadline <= now() then
				return unresolved
			end
			task.wait(0.25)
		end
	end
	M.attempt = function(name, fn, ...)
		local ok, err = pcall(fn, ...)
		if not ok then
			warn("[Glory] " .. name .. " did not start: " .. tostring(err))
		end
		return ok
	end
	local function score(entry)
		if entry.places and table.find(entry.places, game.PlaceId) then
			return math.huge
		end
		local paths = entry.paths
		if not paths or #paths == 0 then
			return 0
		end
		if M.await(paths, 0) then
			return 0
		end
		for _, path in entry.excludes or {} do
			if M.resolve(path) then
				return 0
			end
		end
		return #paths
	end
	M.register = function(entry)
		table.insert(M.list, entry)
		return entry
	end
	M.detect = function(timeout)
		timeout = timeout or 15
		local deadline = now() + timeout
		while true do
			local best
			local bestScore = 0
			local tied = false
			for _, entry in M.list do
				local entryScore = score(entry)
				if bestScore < entryScore then
					tied = false
					bestScore = entryScore
					best = entry
				elseif 0 < entryScore and entryScore == bestScore then
					tied = true
				end
			end
			if best and not tied then
				return best
			end
			task.wait(0.25)
			if deadline <= now() then
				return nil
			end
		end
	end
	M.run = function(owner, timeout)
		local entry = M.detect(timeout)
		if entry then
			M.active = entry
			task.spawn(M.attempt, entry.name, entry.start, owner)
		end
		return entry
	end
	return M
end
glory.d = function()
	local getService = game.GetService
	local cloneRef = cloneref or function(instance)
		return instance
	end
	local M = { _cache = {} }
	local cache = M._cache
	M.get = function(serviceName)
		local cached = cache[serviceName]
		if cached then
			return cached
		end
		local service = cloneRef(getService(game, serviceName))
		cache[serviceName] = service
		return service
	end
	return M
end
glory.at = function()
	local mod_j = glory.j()
	local mod_y = glory.y()
	local mod_F = glory.F()
	local mod_T = glory.T()
	local mod_W = glory.W()
	local mod_ab = glory.ab()
	local mod_ac = glory.ac()
	local mod_ad = glory.ad()
	local mod_ae = glory.ae()
	local mod_i = glory.i()
	local mod_ap = glory.ap()
	local mod_aq = glory.aq()
	local mod_P = glory.P()
	local mod_z = glory.z()
	local mod_af = glory.af()
	local mod_ag = glory.ag()
	local mod_al = glory.al()
	local mod_ar = glory.ar()
	local mod_am = glory.am()
	local mod_as = glory.as()
	local mod_an = glory.an()
	local M = {}
	M._maid = nil
	M.init = function()
		local maid = mod_i.new()
		M._maid = maid
		for _, feature in {
			{ "Profiler", mod_z },
			{ "Player List", mod_P },
			{ "Camlock", mod_T },
			{ "Trigger Bot", mod_al },
			{ "Silent Aim", mod_af },
			{ "Speed", mod_ag },
			{ "Velocity Fly", mod_am },
			{ "Jump Power", mod_ae },
			{ "Wall Jump", mod_an },
			{ "No Jump Cooldown", mod_ad },
			{ "No Tripping", mod_ar },
			{ "Inventory Sorter", mod_ac },
			{ "Panic Ground", mod_aq },
			{ "Void Save", mod_as },
			{ "Anti Stomp", mod_j },
			{ "ESP", mod_W },
			{ "Overlay", mod_ap },
			{ "Avatar Changer", mod_y },
			{ "Desync", mod_F },
		} do
			local ok, err = pcall(feature[2].start, maid)
			if not ok then
				warn("[Glory] " .. feature[1] .. " did not start: " .. tostring(err))
			end
		end
	end
	return M
end
glory.j = function()
	local mod_f = glory.f()
	local mod_e = glory.e()
	local mod_i = glory.i()
	local localPlayer = glory.d().get("Players").LocalPlayer
	local M = {}
	M._characterMaid = mod_i.new()
	local function isEnabled()
		local player = shared.glory
		if player then
			player = player.Character
			if player then
				player = player["Anti Stomp"]
			end
		end
		return player ~= nil and player.Enabled == true and mod_e.allows("Anti Stomp", true)
	end
	local function onChanged(character, humanoid)
		if isEnabled() and humanoid.Parent and 0 < humanoid.Health and mod_f.isKnocked(character) then
			humanoid.Health = 0
		end
	end
	local function onCharacterAdded(character)
		local maid = M._characterMaid
		maid:DoCleaning()
		maid:GiveTask(task.spawn(function()
			local humanoid = character:WaitForChild("Humanoid", 15)
			if not humanoid or not humanoid:IsA("Humanoid") or not character.Parent then
				return
			end
			local function changed()
				onChanged(character, humanoid)
			end
			maid:GiveTask(character:GetAttributeChangedSignal("Knocked"):Connect(changed))
			changed()
			local bodyEffects = character:FindFirstChild("BodyEffects")
			if not bodyEffects then
				if character:GetAttribute("Knocked") == nil then
					bodyEffects = character:WaitForChild("BodyEffects", 15)
				end
				if not bodyEffects then
					return
				end
			end
			local ko = bodyEffects:WaitForChild("K.O", 15)
			if not (ko and ko:IsA("ValueBase") and character.Parent) then
				return
			end
			maid:GiveTask(ko.Changed:Connect(changed))
			changed()
		end))
		maid:GiveTask(character.AncestryChanged:Connect(function()
			if not character.Parent then
				maid:DoCleaning()
			end
		end))
	end
	M.start = function(maid)
		maid:GiveTask(localPlayer.CharacterAdded:Connect(onCharacterAdded))
		if localPlayer.Character then
			onCharacterAdded(localPlayer.Character)
		end
		maid:GiveTask(M._characterMaid)
	end
	return M
end
glory.f = function()
	local localPlayer = glory.d().get("Players").LocalPlayer
	local spawn = task.spawn
	local now = os.clock
	local NONE = table.freeze({})
	local M = {
		_friends = setmetatable({}, { __mode = "k" }),
		_crews = setmetatable({}, { __mode = "k" }),
		_crewsAt = setmetatable({}, { __mode = "k" }),
		_ranked = setmetatable({}, { __mode = "k" }),
		_rankedAt = setmetatable({}, { __mode = "k" }),
	}
	local friends = M._friends
	local crews = M._crews
	local crewsAt = M._crewsAt
	local ranked = M._ranked
	local rankedAt = M._rankedAt
	M.isAlive = function(character)
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		return humanoid ~= nil and humanoid.Health > 0
	end
	M.isKnocked = function(character)
		if character:GetAttribute("Knocked") == true then
			return true
		end
		local bodyEffects = character:FindFirstChild("BodyEffects")
		local ko = bodyEffects and bodyEffects:FindFirstChild("K.O")
		return ko ~= nil and ko.Value == true
	end
	M.isGrabbed = function(character)
		return character:FindFirstChild("GRABBING_CONSTRAINT") ~= nil
	end
	M.hasForcefield = function(character)
		return character:FindFirstChildOfClass("ForceField") ~= nil
	end
	local function rankedMatch(player, other)
		local matchId, team = player:GetAttribute("RankedMatchId"), player:GetAttribute("RankedTeam")
		return type(matchId) == "string"
			and matchId ~= ""
			and matchId == other:GetAttribute("RankedMatchId")
			and (team == 1 or team == 2)
			and team == other:GetAttribute("RankedTeam")
	end
	M.isRankedTeammate = function(player, other)
		if player ~= localPlayer then
			return rankedMatch(player, other)
		end
		local time, cachedAt = now(), rankedAt[other]
		if cachedAt and time - cachedAt < 1 then
			return ranked[other] == true
		end
		local result = rankedMatch(player, other)
		ranked[other] = result
		rankedAt[other] = time
		return result
	end
	local function resolveCrew(character)
		local dataFolder = character:FindFirstChild("DataFolder")
		local information = dataFolder and dataFolder:FindFirstChild("Information")
		local crew = information and information:FindFirstChild("Crew")
		if crew then
			local value = crew.Value
			if value == "" or value == 0 then
				return nil
			end
			return value
		end
		if character.Neutral then
			return nil
		end
		return character.Team
	end
	M.crewOf = function(character)
		local time, cachedAt = now(), crewsAt[character]
		if cachedAt and time - cachedAt < 1 then
			local cached = crews[character]
			if cached == NONE then
				return nil
			end
			return cached
		end
		local crew = resolveCrew(character)
		if crew == nil then
			crews[character] = NONE
		else
			crews[character] = crew
		end
		crewsAt[character] = time
		return crew
	end
	M.isFriend = function(player)
		local cached = friends[player]
		if cached == nil then
			friends[player] = false
			spawn(function()
				local ok, result = pcall(localPlayer.IsFriendsWith, localPlayer, player.UserId)
				friends[player] = ok and result == true
			end)
			return false
		end
		return cached
	end
	return M
end
glory.i = function()
	local mod_h = glory.h()
	local running = coroutine.running
	local setmetatable = setmetatable
	local getmetatable = getmetatable
	local cancel = task.cancel
	local defer = task.defer
	local destroy = game.Destroy
	local connectionClass = mod_h._Connection
	local M = {}
	M.is = function(value)
		return type(value) == "table" and getmetatable(value) == M
	end
	M.new = function()
		return setmetatable({ _tasks = {} }, M)
	end
	M.__index = function(self, key)
		return M[key] or self._tasks[key]
	end
	M.__newindex = function(self, key, value)
		if M[key] then
			return
		end
		local tasks = self._tasks
		local previous = tasks[key]
		if previous == value then
			return
		end
		tasks[key] = value
		if previous ~= nil then
			M.clean(previous)
		end
	end
	M.clean = function(item)
		local itemType = type(item)
		if itemType == "function" then
			item()
		elseif itemType == "thread" then
			if running() ~= item then
				if not pcall(cancel, item) then
					defer(cancel, item)
				end
			else
				defer(cancel, item)
			end
		elseif typeof(item) == "Instance" then
			destroy(item)
		elseif typeof(item) == "RBXScriptConnection" then
			item:Disconnect()
		elseif itemType == "table" then
			if getmetatable(item) == connectionClass then
				item:Disconnect()
			elseif item.Destroy then
				item:Destroy()
			elseif item.Disconnect then
				item:Disconnect()
			end
		end
	end
	M.Add = function(self, item)
		local tasks = self._tasks
		tasks[#tasks + 1] = item
		return item
	end
	M.GiveTask = M.Add
	M.DoCleaning = function(self)
		local tasks, clean = self._tasks, M.clean
		local index, item = next(tasks)
		while item ~= nil do
			tasks[index] = nil
			clean(item)
			index, item = next(tasks)
		end
	end
	M.Destroy = M.DoCleaning
	return M
end
glory.h = function()
	local mod_g = glory.g()
	local setmetatable = setmetatable
	local running = coroutine.running
	local yield = coroutine.yield
	local spawn = task.spawn
	local M = {}
	M.__index = M
	M._Connection = mod_g
	M.new = function()
		return setmetatable({ _connections = {} }, M)
	end
	M.Connect = function(self, callback)
		local connection = mod_g.new(self, callback)
		local connections = self._connections
		connections[#connections + 1] = connection
		return connection
	end
	M.Once = function(self, callback)
		local connection
		connection = M.Connect(self, function(...)
			mod_g.Disconnect(connection)
			callback(...)
		end)
		return connection
	end
	M.Fire = function(self, ...)
		local connections = self._connections
		for i = #connections, 1, -1 do
			local connection = connections[i]
			if not (connection and connection.connected) then
				break
			end
			spawn(connection._callback, ...)
		end
	end
	M.Wait = function(self)
		local thread = running()
		M.Once(self, function(...)
			spawn(thread, ...)
		end)
		return yield()
	end
	M.DisconnectAll = function(self)
		local connections = self._connections
		for i = 1, #connections do
			connections[i].connected = false
		end
		table.clear(connections)
	end
	M._disconnect = function(self, connection)
		local connections = self._connections
		local index = table.find(connections, connection)
		if not index then
			return
		end
		local last = #connections
		connections[index] = connections[last]
		connections[last] = nil
	end
	return M
end
glory.g = function()
	local M = {}
	M.__index = M
	M.new = function(signal, callback)
		return setmetatable({ connected = true, _signal = signal, _callback = callback }, M)
	end
	M.Disconnect = function(connection)
		if not connection.connected then
			return
		end
		connection.connected = false
		connection._signal:_disconnect(connection)
	end
	return M
end
glory.y = function()
	local mod_x = glory.x()
	local mod_r = glory.r()
	local mod_k = glory.k()
	local mod_v = glory.v()
	local mod_d = glory.d()
	local runService = mod_d.get("RunService")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local M = {}
	M._started = false
	M._watcher = nil
	M._currentCharacter = nil
	local function waitForRig(character)
		local humanoid = character:WaitForChild("Humanoid", 10)
		if not humanoid or not humanoid:IsA("Humanoid") then
			return false
		end
		if humanoid.RigType ~= Enum.HumanoidRigType.R15 then
			return true
		end
		local deadline = os.clock() + 2
		while os.clock() < deadline do
			if M._currentCharacter ~= character or not character.Parent then
				return false
			end
			local ready = character:FindFirstChild("Animate") ~= nil
			if ready then
				for _, partName in mod_k.BodyPartNames do
					if not character:FindFirstChild(partName) then
						ready = false
						break
					end
				end
				if ready then
					return true
				end
			end
			runService.Heartbeat:Wait()
		end
		return character.Parent ~= nil
	end
	local function watchSettings(character)
		if M._watcher then
			task.cancel(M._watcher)
			M._watcher = nil
		end
		local lastSignature = mod_r.signature(mod_r.settings())
		M._watcher = task.spawn(function()
			local current = M._currentCharacter
			while not (current ~= character or not character.Parent) do
				task.wait(0.25)
				local settings = mod_r.settings()
				local signature = mod_r.signature(settings)
				if signature ~= lastSignature then
					lastSignature = signature
					mod_v.revert(character)
					if mod_r.hasWork(settings) then
						mod_x.process(character)
					end
				end
				current = M._currentCharacter
			end
		end)
	end
	local function onCharacter(character)
		M._currentCharacter = character
		mod_v.clear()
		if not waitForRig(character) then
			return
		end
		if M._currentCharacter ~= character or not character.Parent then
			return
		end
		if mod_r.hasWork(mod_r.settings()) then
			mod_x.process(character)
		end
		watchSettings(character)
	end
	M.start = function(maid)
		M.stop()
		M._started = true
		maid:GiveTask(localPlayer.CharacterAdded:Connect(function(character)
			task.spawn(onCharacter, character)
		end))
		local character = localPlayer.Character
		if character then
			task.spawn(onCharacter, character)
		end
		maid:GiveTask(M.stop)
	end
	M.stop = function()
		if not M._started then
			return
		end
		M._started = false
		if M._watcher then
			task.cancel(M._watcher)
			M._watcher = nil
		end
		if M._currentCharacter then
			mod_v.revert(M._currentCharacter)
		end
		M._currentCharacter = nil
	end
	return M
end
glory.x = function()
	local mod_m = glory.m()
	local mod_p = glory.p()
	local mod_q = glory.q()
	local mod_r = glory.r()
	local mod_k = glory.k()
	local mod_s = glory.s()
	local mod_t = glory.t()
	local mod_u = glory.u()
	local mod_v = glory.v()
	local mod_l = glory.l()
	local mod_w = glory.w()
	local M = {}
	M.target = function(character, settings)
		local userId = mod_l.resolveUserId(settings.target)
		if not userId then
			return nil
		end
		local description = mod_l.fetchDescription(userId)
		if not description then
			return nil
		end
		if settings.enabled and settings.skinny then
			for _, scaleEntry in mod_k.ScaleMap do
				local scaleName = scaleEntry[2]
				local scale = mod_k.SkinnyScale[scaleEntry[1]]
				pcall(function()
					description[scaleName] = scale
				end)
			end
		end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		local rigType = humanoid and humanoid.RigType
		local dummy = mod_l.createDummy(description, rigType)
		if not dummy then
			return nil
		end
		local faceChanged = false
		if settings.body then
			faceChanged = mod_p.applyParts(character, dummy)
		end
		if settings.clothing or settings.accessories then
			local appearance = mod_l.fetchAppearance(userId)
			mod_q.apply(character, appearance or dummy, settings.clothing, settings.accessories)
			if appearance then
				appearance:Destroy()
			end
		end
		if settings.colors then
			mod_p.applyColors(character, dummy)
		end
		if settings.face then
			mod_s.apply(character, dummy)
		end
		if settings.animations or settings.emotes then
			mod_m.applyTarget(character, description, userId, dummy, settings)
		end
		dummy:Destroy()
		if faceChanged then
			mod_m.restart(character)
		end
		return description
	end
	M.process = function(character)
		if not character or not character.Parent then
			return
		end
		local settings = mod_r.settings()
		if not mod_r.hasWork(settings) then
			return
		end
		mod_v.save(character)
		if settings.enabled then
			if settings.target and settings.target ~= "" then
				M.target(character, settings)
			end
			mod_w.apply(character, settings.skinny)
		end
		if settings.headless then
			mod_t.apply(character, settings.headlessMode ~= "Basic")
		end
		if settings.korblox then
			mod_u.apply(character, settings.enabled and settings.skinny)
		end
	end
	return M
end
glory.m = function()
	local mod_k = glory.k()
	local mod_l = glory.l()
	local players = glory.d().get("Players")
	local M = {}
	local function assetIdOf(emote)
		if type(emote) ~= "table" then
			return emote
		end
		local id = emote.AssetId
		if not id then
			id = emote.id
			if not id then
				return emote[1]
			end
		end
		return id
	end
	local function firstAnimationId(animate)
		if animate then
			if animate:IsA("Animation") then
				return mod_l.toNumericId(animate.AnimationId)
			end
			for _, descendant in animate:GetDescendants() do
				if descendant:IsA("Animation") then
					return mod_l.toNumericId(descendant.AnimationId)
				end
			end
		end
		return nil
	end
	M.fromDescription = function(description)
		local animations = {}
		local emotes = {}
		for property, state in mod_k.DescriptionAnimations do
			local ok, value = pcall(function()
				return description[property]
			end)
			local id
			if ok then
				id = mod_l.toNumericId(value)
			end
			if id then
				animations[state] = id
			end
		end
		local ok, emoteList = pcall(description.GetEmotes, description)
		if ok and type(emoteList) == "table" then
			for index, emote in emoteList do
				local id = mod_l.toNumericId(assetIdOf(emote))
				if id then
					emotes[index] = id
				end
			end
		end
		return animations, emotes
	end
	M.fromAnimate = function(animate)
		local animations = {}
		if animate then
			for _, child in animate:GetChildren() do
				if mod_k.MovementStates[child.Name] then
					local id = firstAnimationId(child)
					if id then
						animations[child.Name] = id
					end
				end
			end
		end
		return animations
	end
	M.targetLiveAnimate = function(userId)
		local ok, player = pcall(players.GetPlayerByUserId, players, userId)
		if not (ok and player and player.Character) then
			return nil
		end
		return player.Character:FindFirstChild("Animate")
	end
	M.updateLocalDescription = function(humanoid, description, settings)
		local humanoidDescription = humanoid:FindFirstChildOfClass("HumanoidDescription")
		if not humanoidDescription or not description then
			return
		end
		if settings.emotes then
			pcall(function()
				humanoidDescription:SetEmotes(description:GetEmotes())
			end)
			pcall(function()
				humanoidDescription:SetEquippedEmotes(description:GetEquippedEmotes())
			end)
		end
		if not settings.animations then
			return
		end
		for _, property in mod_k.AnimationProperties do
			local ok, value = pcall(function()
				return description[property]
			end)
			if ok and value and tonumber(value) and 0 < tonumber(value) then
				pcall(function()
					humanoidDescription[property] = value
				end)
			end
		end
	end
	local function replaceAnimations(container, assetId)
		local replaced = false
		for _, child in container:GetChildren() do
			if not child:IsA("Animation") then
				continue
			end
			local animation = Instance.new("Animation")
			animation.Name = child.Name
			animation.AnimationId = string.format("rbxassetid://%d", assetId)
			for _, grandchild in child:GetChildren() do
				grandchild:Clone().Parent = animation
			end
			animation.Parent = container
			child:Destroy()
			replaced = true
		end
		if replaced then
			return
		end
		local animation = Instance.new("Animation")
		animation.Name = container.Name
		animation.AnimationId = string.format("rbxassetid://%d", assetId)
		animation.Parent = container
	end
	local function setAnimation(instance, assetId)
		if instance:IsA("Animation") then
			local animation = Instance.new("Animation")
			animation.Name = instance.Name
			animation.AnimationId = string.format("rbxassetid://%d", assetId)
			animation.Parent = instance.Parent
			instance:Destroy()
		else
			replaceAnimations(instance, assetId)
		end
	end
	M.apply = function(animate, animations, emotes)
		if not animate then
			return
		end
		if animations then
			for name, assetId in animations do
				local child = animate:FindFirstChild(name)
				if child then
					setAnimation(child, assetId)
				end
			end
		end
		if emotes then
			for name, assetId in emotes do
				local child = animate:FindFirstChild(name)
				if child then
					setAnimation(child, assetId)
				end
			end
		end
	end
	M.restart = function(character)
		local animate = character:FindFirstChild("Animate")
		if not animate or not animate:IsA("LocalScript") then
			return
		end
		animate.Disabled = true
		task.wait()
		animate.Disabled = false
	end
	M.applyTarget = function(character, description, userId, dummy, settings)
		local animate = character:FindFirstChild("Animate")
		if not animate then
			return
		end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		local descriptionAnimations, descriptionEmotes = M.fromDescription(description)
		local emotes = descriptionEmotes
		if humanoid then
			M.updateLocalDescription(humanoid, description, settings)
		end
		if settings.animations then
			if dummy then
				local dummyAnimate = dummy:FindFirstChild("Animate")
				if dummyAnimate then
					for name, id in M.fromAnimate(dummyAnimate) do
						descriptionAnimations[name] = id
					end
				end
			end
			local liveAnimate = M.targetLiveAnimate(userId)
			if liveAnimate then
				for name, id in M.fromAnimate(liveAnimate) do
					descriptionAnimations[name] = id
				end
			end
			if not settings.emotes then
				emotes = nil
			end
			M.apply(animate, descriptionAnimations, emotes)
		else
			if not settings.emotes then
				emotes = nil
			end
			M.apply(animate, nil, emotes)
		end
	end
	M.restore = function(character, saved)
		local animate = character:FindFirstChild("Animate")
		local source
		if saved then
			source = saved.animate
		else
			source = saved
		end
		local restored = false
		if animate and source then
			for _, child in animate:GetChildren() do
				child:Destroy()
			end
			for _, child in source:GetChildren() do
				child:Clone().Parent = animate
			end
			restored = true
		end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if humanoid then
			local humanoidDescription = humanoid:FindFirstChildOfClass("HumanoidDescription")
			if humanoidDescription and saved then
				if saved.emotes then
					pcall(function()
						humanoidDescription:SetEmotes(saved.emotes)
					end)
					restored = true
				end
				if saved.equipped_emotes then
					pcall(function()
						humanoidDescription:SetEquippedEmotes(saved.equipped_emotes)
					end)
					return true
				end
			end
		end
		return restored
	end
	return M
end
glory.k = function()
	return {
		BodyPartNames = {
			"Head",
			"UpperTorso",
			"LowerTorso",
			"LeftUpperArm",
			"LeftLowerArm",
			"LeftHand",
			"RightUpperArm",
			"RightLowerArm",
			"RightHand",
			"LeftUpperLeg",
			"LeftLowerLeg",
			"LeftFoot",
			"RightUpperLeg",
			"RightLowerLeg",
			"RightFoot",
		},
		ScaleMap = {
			{ "BodyDepthScale", "DepthScale" },
			{ "BodyHeightScale", "HeightScale" },
			{ "BodyWidthScale", "WidthScale" },
			{ "HeadScale", "HeadScale" },
			{ "BodyTypeScale", "BodyTypeScale" },
			{ "BodyProportionScale", "ProportionScale" },
		},
		SkinnyScale = {
			BodyWidthScale = 0.52,
			BodyDepthScale = 0.52,
			BodyHeightScale = 1,
			HeadScale = 1,
			BodyTypeScale = 0,
			BodyProportionScale = 0,
		},
		KorbloxLeg = 139607718,
		MovementStates = {
			idle = true,
			walk = true,
			run = true,
			jump = true,
			fall = true,
			climb = true,
			swim = true,
			swimidle = true,
		},
		DescriptionAnimations = {
			IdleAnimation = "idle",
			WalkAnimation = "walk",
			RunAnimation = "run",
			JumpAnimation = "jump",
			FallAnimation = "fall",
			ClimbAnimation = "climb",
			SwimAnimation = "swim",
			SwimIdleAnimation = "swimidle",
		},
		AnimationProperties = {
			"IdleAnimation",
			"WalkAnimation",
			"RunAnimation",
			"JumpAnimation",
			"FallAnimation",
			"ClimbAnimation",
			"SwimAnimation",
			"SwimIdleAnimation",
		},
		DefaultParts = { "Body", "Clothing", "Accessories", "Colors", "Face", "Animations", "Emotes" },
	}
end
glory.l = function()
	local players = glory.d().get("Players")
	return {
		toNumericId = function(value)
			if value ~= nil then
				local digits = string.match(tostring(value), "%d+")
				if not digits then
					return nil
				end
				local id = tonumber(digits)
				if not id then
					return nil
				end
				if 0 < id then
					return id
				end
			end
			return nil
		end,
		resolveUserId = function(value)
			if type(value) == "number" then
				if 0 < value then
					return value
				end
			else
				if type(value) ~= "string" then
					return nil
				end
				if value == "" then
					return nil
				end
				local asNumber = tonumber(value)
				if asNumber and 0 < asNumber then
					return asNumber
				end
				local ok, id = pcall(players.GetUserIdFromNameAsync, players, value)
				if not ok then
					return nil
				end
				if type(id) ~= "number" then
					return nil
				end
				if 0 < id then
					return id
				end
			end
			return nil
		end,
		fetchDescription = function(userId)
			local ok, description = pcall(players.GetHumanoidDescriptionFromUserId, players, userId)
			if ok and description then
				return description
			end
			local okAsync, descriptionAsync = pcall(players.GetHumanoidDescriptionFromUserIdAsync, players, userId)
			if okAsync and descriptionAsync then
				return descriptionAsync
			end
			return nil
		end,
		fetchAppearance = function(userId)
			local ok, appearance = pcall(players.GetCharacterAppearanceAsync, players, userId)
			if ok and appearance then
				return appearance
			end
			return nil
		end,
		createDummy = function(description, rigType)
			rigType = rigType or Enum.HumanoidRigType.R15
			local ok, model = pcall(players.CreateHumanoidModelFromDescription, players, description, rigType)
			if ok and model then
				return model
			end
			local okAsync, modelAsync = pcall(players.CreateHumanoidModelFromDescriptionAsync, players, description, rigType)
			if okAsync and modelAsync then
				return modelAsync
			end
			return nil
		end,
	}
end
glory.p = function()
	local mod_k = glory.k()
	local mod_n = glory.n()
	local mod_o = glory.o()
	return {
		applyParts = function(target, source)
			local faceChanged = false
			for _, partName in mod_k.BodyPartNames do
				local targetPart = target:FindFirstChild(partName)
				local sourcePart = source:FindFirstChild(partName)
				if targetPart and sourcePart and targetPart:IsA("MeshPart") and sourcePart:IsA("MeshPart") then
					mod_o.transfer(targetPart, sourcePart)
					if partName == "Head" and mod_o.syncFaceRig(targetPart, sourcePart) then
						faceChanged = true
					end
				end
			end
			mod_n.rebuild(target)
			return faceChanged
		end,
		applyColors = function(target, source)
			local targetColors = target:FindFirstChildOfClass("BodyColors")
			local sourceColors = source:FindFirstChildOfClass("BodyColors")
			if not sourceColors then
				return
			end
			if not targetColors then
				targetColors = Instance.new("BodyColors")
				targetColors.Parent = target
			end
			targetColors.HeadColor3 = sourceColors.HeadColor3
			targetColors.TorsoColor3 = sourceColors.TorsoColor3
			targetColors.LeftArmColor3 = sourceColors.LeftArmColor3
			targetColors.RightArmColor3 = sourceColors.RightArmColor3
			targetColors.LeftLegColor3 = sourceColors.LeftLegColor3
			targetColors.RightLegColor3 = sourceColors.RightLegColor3
		end,
	}
end
glory.n = function()
	return {
		rebuild = function(model, filter)
			for _, descendant in model:GetDescendants() do
				if not descendant:IsA("Motor6D") then
					continue
				end
				local part0, part1 = descendant.Part0, descendant.Part1
				if filter then
					if filter[descendant.Name] and part0 and part1 then
						local rigName = descendant.Name .. "RigAttachment"
						local attachment0 = part0:FindFirstChild(rigName)
						local attachment1 = part1:FindFirstChild(rigName)
						if attachment0 and attachment1 and attachment0:IsA("Attachment") and attachment1:IsA("Attachment") then
							descendant.C0 = attachment0.CFrame
							descendant.C1 = attachment1.CFrame
						end
					end
					continue
				end
				if part0 and part1 then
					local rigName = descendant.Name .. "RigAttachment"
					local attachment0 = part0:FindFirstChild(rigName)
					local attachment1 = part1:FindFirstChild(rigName)
					if attachment0 and attachment1 and attachment0:IsA("Attachment") and attachment1:IsA("Attachment") then
						descendant.C0 = attachment0.CFrame
						descendant.C1 = attachment1.CFrame
					end
				end
			end
		end,
	}
end
glory.o = function()
	return {
		isDynamicHead = function(part)
			return part ~= nil and part:IsA("MeshPart") and part:FindFirstChildOfClass("FaceControls") ~= nil
		end,
		syncFaceRig = function(target, source)
			local changed = false
			for _, child in target:GetChildren() do
				if child:IsA("FaceControls") or child:IsA("WrapTarget") or child:IsA("WrapLayer") then
					child:Destroy()
					changed = true
				end
			end
			if source then
				for _, child in source:GetChildren() do
					if child:IsA("FaceControls") or child:IsA("WrapTarget") or child:IsA("WrapLayer") then
						child:Clone().Parent = target
						changed = true
					end
				end
			end
			return changed
		end,
		transfer = function(target, source)
			if not pcall(function()
				target:ApplyMesh(source)
			end) then
				pcall(function()
					target.MeshId = source.MeshId
				end)
			end
			pcall(function()
				target.TextureID = source.TextureID
			end)
			pcall(function()
				target.Size = source.Size
			end)
			for _, child in target:GetChildren() do
				if child:IsA("Attachment") or child:IsA("WrapTarget") or child:IsA("WrapLayer") then
					child:Destroy()
				end
			end
			for _, child in source:GetChildren() do
				if child:IsA("Attachment") or child:IsA("WrapTarget") or child:IsA("WrapLayer") then
					child:Clone().Parent = target
				end
			end
			local sourceScale = source:FindFirstChild("AvatarPartScaleType")
			local targetScale = target:FindFirstChild("AvatarPartScaleType")
			if sourceScale and sourceScale:IsA("StringValue") then
				if not targetScale then
					targetScale = Instance.new("StringValue")
					targetScale.Name = "AvatarPartScaleType"
					targetScale.Parent = target
				end
				targetScale.Value = sourceScale.Value
				return
			end
			if targetScale then
				targetScale:Destroy()
			end
		end,
		setHidden = function(part, hidden)
			if not part then
				return
			end
			part.Transparency = if hidden then 1 else 0
			for _, descendant in part:GetDescendants() do
				if descendant:IsA("Decal") or descendant:IsA("Texture") then
					descendant.Transparency = if hidden then 1 else 0
				end
			end
		end,
	}
end
glory.q = function()
	local M = {}
	M.weldAccessory = function(character, humanoid, accessory)
		local handle = accessory:FindFirstChild("Handle")
		if handle then
			if not handle:IsA("BasePart") then
				return false
			end
			handle.Anchored = false
			handle.CanCollide = false
			for _, child in handle:GetChildren() do
				if child:IsA("JointInstance") then
					child:Destroy()
				end
			end
			local attachment = handle:FindFirstChildOfClass("Attachment")
			if attachment then
				for _, part in character:GetChildren() do
					if not part:IsA("BasePart") then
						continue
					end
					local targetAttachment = part:FindFirstChild(attachment.Name)
					if targetAttachment and targetAttachment:IsA("Attachment") then
						local weld = Instance.new("Weld")
						weld.Name = "AccessoryWeld"
						weld.Part0 = handle
						weld.Part1 = part
						weld.C0 = attachment.CFrame
						weld.C1 = targetAttachment.CFrame
						weld.Parent = handle
						accessory.Parent = character
						return true
					end
				end
			end
			if humanoid then
				return pcall(function()
					humanoid:AddAccessory(accessory)
				end)
			end
		end
		return false
	end
	M.apply = function(character, source, clothing, accessories)
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		for _, child in character:GetChildren() do
			local isAccessory = child:IsA("Accessory")
			local isClothing = child:IsA("Shirt")
			if not isClothing then
				isClothing = child:IsA("Pants")
				if not isClothing then
					isClothing = child:IsA("ShirtGraphic")
					if isAccessory then
						if accessories then
							child:Destroy()
							continue
						end
						if isClothing and clothing then
							child:Destroy()
							continue
						end
					elseif isClothing and clothing then
						child:Destroy()
					end
					continue
				end
			end
			if isAccessory then
				if accessories then
					child:Destroy()
				elseif isClothing and clothing then
					child:Destroy()
				end
			elseif isClothing and clothing then
				child:Destroy()
			end
		end
		for _, item in source:GetChildren() do
			local className = item.ClassName
			if clothing and (className == "Shirt" or className == "Pants" or className == "ShirtGraphic") then
				item:Clone().Parent = character
			elseif accessories and className == "Accessory" then
				M.weldAccessory(character, humanoid, item:Clone())
			end
		end
	end
	return M
end
glory.r = function()
	local mod_k = glory.k()
	local M = {}
	local function includes(list, value)
		return table.find(list, value) ~= nil
	end
	M.read = function()
		local ui = shared.glory
		if ui then
			ui = ui.Cosmetics
			if ui then
				return ui["Avatar Changer"]
			end
		end
		return ui
	end
	M.settings = function()
		local raw = M.read()
		if not raw then
			return {
				enabled = false,
				target = "",
				skinny = false,
				headless = false,
				headlessMode = "Remove Accessories",
				korblox = false,
				body = false,
				clothing = false,
				accessories = false,
				colors = false,
				face = false,
				animations = false,
				emotes = false,
			}
		end
		local appearance
		if type(raw.Appearance) ~= "table" then
			appearance = {}
		else
			appearance = raw.Appearance
		end
		local parts = raw.Copy or raw.Parts or mod_k.DefaultParts
		if type(parts) ~= "table" then
			parts = mod_k.DefaultParts
		end
		local settings = {
			enabled = raw.Enabled == true,
			target = raw.Target or "",
			skinny = appearance.Skinny == true or raw.Skinny == true,
			headless = appearance.Headless == true or raw.Headless == true,
			headlessMode = appearance["Headless Mode"] or appearance.HeadlessMode or raw["Headless Mode"] or "Remove Accessories",
			korblox = appearance.Korblox == true or raw.Korblox == true,
		}
		settings.body = includes(parts, "Body")
		settings.clothing = includes(parts, "Clothing")
		settings.accessories = includes(parts, "Accessories")
		settings.colors = includes(parts, "Colors")
		settings.face = includes(parts, "Face")
		settings.animations = includes(parts, "Animations")
		settings.emotes = includes(parts, "Emotes")
		return settings
	end
	M.signature = function(settings)
		if not settings then
			return ""
		end
		return table.concat({
			tostring(settings.enabled),
			tostring(settings.target),
			tostring(settings.skinny),
			tostring(settings.headless),
			tostring(settings.headlessMode),
			tostring(settings.korblox),
			tostring(settings.body),
			tostring(settings.clothing),
			tostring(settings.accessories),
			tostring(settings.colors),
			tostring(settings.face),
			tostring(settings.animations),
			tostring(settings.emotes),
		}, "|")
	end
	M.hasWork = function(settings)
		if not settings then
			return false
		end
		if settings.headless or settings.korblox then
			return true
		end
		if not settings.enabled then
			return false
		end
		if
			(settings.body
				or settings.clothing
				or settings.accessories
				or settings.colors
				or settings.face
				or settings.animations
				or settings.emotes)
			and settings.target ~= nil
		then
			if settings.target ~= "" then
				return true
			end
		end
		return settings.skinny
	end
	return M
end
glory.s = function()
	local mod_o = glory.o()
	return {
		apply = function(character, source)
			local head = character:FindFirstChild("Head")
			local sourceHead = source:FindFirstChild("Head")
			if not head or not sourceHead then
				return
			end
			if mod_o.isDynamicHead(head) then
				return
			end
			local decal = head:FindFirstChildOfClass("Decal")
			local sourceDecal = sourceHead:FindFirstChildOfClass("Decal")
			if decal then
				if sourceDecal then
					decal.Texture = sourceDecal.Texture
					return
				end
			elseif sourceDecal then
				sourceDecal:Clone().Parent = head
				return
			end
			if decal then
				decal:Destroy()
			end
		end,
	}
end
glory.t = function()
	local mod_o = glory.o()
	return {
		apply = function(character, hideAccessories)
			local head = character:FindFirstChild("Head")
			if not head or not head:IsA("BasePart") then
				return
			end
			for _, child in head:GetChildren() do
				if
					child:IsA("FaceControls")
					or child:IsA("WrapTarget")
					or child:IsA("WrapLayer")
					or child:IsA("Decal")
					or child:IsA("Texture")
				then
					child:Destroy()
				end
			end
			mod_o.setHidden(head, true)
			if not hideAccessories then
				return
			end
			for _, child in character:GetChildren() do
				if not child:IsA("Accessory") then
					continue
				end
				local handle = child:FindFirstChild("Handle")
				if not handle then
					continue
				end
				local attachment = handle:FindFirstChildOfClass("Attachment")
				if attachment and attachment:IsA("Attachment") then
					local name = attachment.Name
					if (string.find(name, "Hat") or string.find(name, "Hair") or string.find(name, "Face")) and handle:IsA("BasePart") then
						mod_o.setHidden(handle, true)
					end
				end
			end
		end,
	}
end
glory.u = function()
	local mod_k = glory.k()
	local mod_n = glory.n()
	local mod_o = glory.o()
	local mod_l = glory.l()
	local joints = {}
	joints.RightHip = true
	joints.RightKnee = true
	joints.RightAnkle = true
	return {
		apply = function(character, skinny)
			local description = Instance.new("HumanoidDescription")
			description.RightLeg = mod_k.KorbloxLeg
			if skinny then
				for _, scaleEntry in mod_k.ScaleMap do
					local scaleName = scaleEntry[2]
					local scale = mod_k.SkinnyScale[scaleEntry[1]]
					pcall(function()
						description[scaleName] = scale
					end)
				end
			end
			local dummy = mod_l.createDummy(description)
			if not dummy then
				return
			end
			local characterUpperLeg = character:FindFirstChild("RightUpperLeg")
			local dummyUpperLeg = dummy:FindFirstChild("RightUpperLeg")
			if characterUpperLeg and dummyUpperLeg and characterUpperLeg:IsA("MeshPart") and dummyUpperLeg:IsA("MeshPart") then
				mod_o.transfer(characterUpperLeg, dummyUpperLeg)
			end
			local lowerLeg = character:FindFirstChild("RightLowerLeg")
			local foot = character:FindFirstChild("RightFoot")
			if lowerLeg and lowerLeg:IsA("BasePart") then
				mod_o.setHidden(lowerLeg, true)
			end
			if not foot then
				mod_n.rebuild(character, joints)
				dummy:Destroy()
				return
			end
			if foot:IsA("BasePart") then
				mod_o.setHidden(foot, true)
			end
			mod_n.rebuild(character, joints)
			dummy:Destroy()
		end,
	}
end
glory.v = function()
	local mod_m = glory.m()
	local mod_q = glory.q()
	local mod_k = glory.k()
	local mod_n = glory.n()
	local mod_o = glory.o()
	local M = {}
	M._saved = nil
	M.hasSaved = function()
		return M._saved ~= nil
	end
	M.clear = function()
		M._saved = nil
	end
	M.save = function(character)
		if M._saved then
			return
		end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		local snapshot = {}
		snapshot.accessories = {}
		snapshot.clothing = {}
		snapshot.body_parts = {}
		snapshot.body_colors = nil
		snapshot.scales = {}
		snapshot.transparencies = {}
		snapshot.face_texture = nil
		snapshot.animate = nil
		snapshot.emotes = nil
		snapshot.equipped_emotes = nil
		for _, child in character:GetChildren() do
			if child:IsA("Accessory") then
				table.insert(snapshot.accessories, child:Clone())
			elseif child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") then
				table.insert(snapshot.clothing, child:Clone())
			end
		end
		for _, partName in mod_k.BodyPartNames do
			local part = character:FindFirstChild(partName)
			if part and part:IsA("BasePart") then
				snapshot.transparencies[partName] = part.Transparency
				if part:IsA("MeshPart") then
					snapshot.body_parts[partName] = part:Clone()
				end
			end
		end
		local bodyColors = character:FindFirstChildOfClass("BodyColors")
		if bodyColors then
			snapshot.body_colors = {
				HeadColor3 = bodyColors.HeadColor3,
				TorsoColor3 = bodyColors.TorsoColor3,
				LeftArmColor3 = bodyColors.LeftArmColor3,
				RightArmColor3 = bodyColors.RightArmColor3,
				LeftLegColor3 = bodyColors.LeftLegColor3,
				RightLegColor3 = bodyColors.RightLegColor3,
			}
		end
		local faceTexture
		if not humanoid then
			local head = character:FindFirstChild("Head")
			if head then
				local decal = head:FindFirstChildOfClass("Decal")
				faceTexture = decal and decal.Texture or ""
				snapshot.face_texture = faceTexture
			end
			local animate = character:FindFirstChild("Animate")
			if animate then
				snapshot.animate = animate:Clone()
			end
			M._saved = snapshot
			return
		end
		for _, scaleEntry in mod_k.ScaleMap do
			local scale = humanoid:FindFirstChild(scaleEntry[1])
			if scale and scale:IsA("NumberValue") then
				snapshot.scales[scaleEntry[1]] = scale.Value
			end
		end
		local head = character:FindFirstChild("Head")
		if head then
			local decal = head:FindFirstChildOfClass("Decal")
			faceTexture = decal and decal.Texture or ""
			snapshot.face_texture = faceTexture
		end
		local animate = character:FindFirstChild("Animate")
		if animate then
			snapshot.animate = animate:Clone()
		end
		local humanoidDescription = humanoid:FindFirstChildOfClass("HumanoidDescription")
		if humanoidDescription then
			pcall(function()
				snapshot.emotes = humanoidDescription:GetEmotes()
			end)
			pcall(function()
				snapshot.equipped_emotes = humanoidDescription:GetEquippedEmotes()
			end)
		end
		M._saved = snapshot
	end
	M.revert = function(character)
		local snapshot = M._saved
		if not snapshot then
			return
		end
		M._saved = nil
		if not character or not character.Parent then
			return
		end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		for _, child in character:GetChildren() do
			if child:IsA("Accessory") or child:IsA("Shirt") or child:IsA("Pants") or child:IsA("ShirtGraphic") then
				child:Destroy()
			end
		end
		local faceChanged = false
		for _, partName in mod_k.BodyPartNames do
			local part = character:FindFirstChild(partName)
			if not (part and part:IsA("BasePart")) then
				continue
			end
			local savedPart = snapshot.body_parts[partName]
			if savedPart and part:IsA("MeshPart") and savedPart:IsA("MeshPart") then
				mod_o.transfer(part, savedPart)
				if partName == "Head" and mod_o.syncFaceRig(part, savedPart) then
					faceChanged = true
				end
			end
			local transparency = snapshot.transparencies[partName]
			if transparency ~= nil then
				mod_o.setHidden(part, false)
				part.Transparency = transparency
			end
		end
		local head = character:FindFirstChild("Head")
		if head and snapshot.face_texture ~= nil and not mod_o.isDynamicHead(head) then
			local decal = head:FindFirstChildOfClass("Decal")
			if snapshot.face_texture ~= "" then
				if decal then
					decal.Texture = snapshot.face_texture
				else
					local newDecal = Instance.new("Decal")
					newDecal.Name = "face"
					newDecal.Texture = snapshot.face_texture
					newDecal.Parent = head
				end
			elseif decal then
				decal:Destroy()
			end
		end
		mod_n.rebuild(character)
		for _, clothing in snapshot.clothing do
			clothing:Clone().Parent = character
		end
		for _, accessory in snapshot.accessories do
			mod_q.weldAccessory(character, humanoid, accessory:Clone())
		end
		local bodyColors = character:FindFirstChildOfClass("BodyColors")
		if bodyColors and snapshot.body_colors then
			for property, value in snapshot.body_colors do
				pcall(function()
					bodyColors[property] = value
				end)
			end
		end
		if not humanoid then
			if mod_m.restore(character, snapshot) or faceChanged then
				mod_m.restart(character)
			end
			return
		end
		for scaleName, value in snapshot.scales do
			local scale = humanoid:FindFirstChild(scaleName)
			if scale and scale:IsA("NumberValue") then
				pcall(function()
					scale.Value = value
				end)
			end
		end
		if mod_m.restore(character, snapshot) then
			mod_m.restart(character)
		elseif faceChanged then
			mod_m.restart(character)
		end
	end
	return M
end
glory.w = function()
	local mod_k = glory.k()
	return {
		apply = function(character, skinny)
			if not skinny then
				return
			end
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if not humanoid then
				return
			end
			for _, scaleEntry in mod_k.ScaleMap do
				local scaleName = scaleEntry[1]
				local scaleValue = humanoid:FindFirstChild(scaleName)
				if not scaleValue then
					local numberValue = Instance.new("NumberValue")
					numberValue.Name = scaleName
					numberValue.Parent = humanoid
					scaleValue = numberValue
				end
				local target = mod_k.SkinnyScale[scaleName]
				if target ~= nil and 0 <= target and scaleValue:IsA("NumberValue") then
					pcall(function()
						scaleValue.Value = target
					end)
				end
			end
		end,
	}
end
glory.F = function()
	local mod_z = glory.z()
	local mod_B = glory.B()
	local mod_C = glory.C()
	local mod_d = glory.d()
	local mod_D = glory.D()
	local mod_E = glory.E()
	local RunService = mod_d.get("RunService")
	local UserInputService = mod_d.get("UserInputService")
	local Workspace = mod_d.get("Workspace")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local matches = mod_C.matches
	local vector3New = Vector3.new
	local zeroVector = Vector3.zero
	local hugeVector = Vector3.one * 65536
	local white = Color3.new(1, 1, 1)
	local M = {}
	M.active = false
	M._saved = nil
	M._slot = {}
	M._ball = nil
	local function getCharacterAndKeybinds()
		local glory = shared.glory
		local character = glory and glory.Character
		local keybinds = glory and glory.Keybinds
		return character and character.Desync, keybinds and keybinds.Character
	end
	local function getEnabledSetting(settings, mode)
		local value = settings and settings.Enabled and (settings.Mode or "Velocity") == mode and settings[mode]
		return if type(value) == "table" then if value.Enabled then value else nil else nil
	end
	local function detachBall()
		local ball = M._ball
		if ball and ball.Parent then
			ball.Parent = nil
		end
	end
	local function updateBallVisual(config, root, velocity)
		local visualize, ball = config.Visualize, M._ball
		if ball then
			if type(visualize) ~= "table" then
				detachBall()
				return
			elseif not visualize.Enabled then
				detachBall()
				return
			end
		else
			detachBall()
			return
		end
		local size, color = math.max(tonumber(visualize.Size) or 2, 0.05), visualize.Color or white
		if ball.Size.X ~= size then
			ball.Size = Vector3.one * size
		end
		if ball.Color ~= color then
			ball.Color = color
		end
		ball.CFrame = CFrame.new(root.Position + velocity * 0.13)
		if not ball.Parent then
			ball.Parent = Workspace:FindFirstChild("Ignored") or Workspace
		end
	end
	local function computeVelocity(config, currentVelocity)
		local method, power = config.Method, tonumber(config.Power) or 5
		if method == "Standby" then
			return hugeVector
		elseif method == "Multiply" then
			return currentVelocity * power
		elseif method == "Custom" then
			local custom = config.Custom
			return if type(custom) == "table" then vector3New(tonumber(custom.X) or 0, tonumber(custom.Y) or 0, tonumber(custom.Z) or 0) else nil
		elseif method == "Under" then
			return vector3New(0, -power, 0)
		elseif method == "Over" then
			return vector3New(0, power, 0)
		elseif method == "Zero" then
			return zeroVector
		end
		return nil
	end
	local function onRenderStepped()
		local saved = M._saved
		if saved then
			M._saved = nil
			if saved.root.Parent then
				saved.root.AssemblyLinearVelocity = saved.linear
				saved.root.AssemblyAngularVelocity = saved.angular
			end
		end
	end
	local function onCharacterRemoving()
		onRenderStepped()
		detachBall()
	end
	local function onHeartbeat()
		local velocitySetting = getEnabledSetting(getCharacterAndKeybinds(), "Velocity")
		local character, humanoid, root = mod_E.humanoid()
		if velocitySetting then
			if M.active then
				if humanoid then
					if not root then
						onCharacterRemoving()
						return
					end
				else
					onCharacterRemoving()
					return
				end
			else
				onCharacterRemoving()
				return
			end
		else
			onCharacterRemoving()
			return
		end
		if humanoid.Health <= (tonumber(velocitySetting["Health Cutoff"]) or 0) then
			onCharacterRemoving()
			return
		end
		local method, linear = velocitySetting.Method, root.AssemblyLinearVelocity
		local newVelocity = computeVelocity(velocitySetting, linear)
		if not newVelocity then
			detachBall()
			return
		end
		local slot = M._slot
		slot.root, slot.linear, slot.angular = root, linear, root.AssemblyAngularVelocity
		M._saved = slot
		root.Velocity = newVelocity
		if method == "Standby" then
			root.RotVelocity = hugeVector
		end
		updateBallVisual(velocitySetting, root, newVelocity)
	end
	local function onInputBegan(input, gameProcessed)
		local desync, keybind = getCharacterAndKeybinds()
		if gameProcessed then
			return
		end
		if not desync then
			return
		end
		if not desync.Enabled then
			return
		end
		if keybind and matches(input, keybind.Desync) then
			M.active = mod_E.option(desync, "Activation") == "Hold" or not M.active
		end
	end
	local function onInputEnded(input)
		local desync, keybind = getCharacterAndKeybinds()
		if desync and keybind and mod_E.option(desync, "Activation") == "Hold" and matches(input, keybind.Desync) then
			M.active = false
		end
	end
	M.start = function(maid)
		local part = mod_B.createInstance("Part", {
			RandomizedName = true,
			Shape = Enum.PartType.Ball,
			Material = Enum.Material.Neon,
			Size = Vector3.one * 2,
			Color = white,
			Transparency = 0.35,
			Anchored = true,
			CanCollide = false,
			CanQuery = false,
			CanTouch = false,
			CastShadow = false,
			Massless = true,
		})
		M._ball = maid:GiveTask(part)
		maid:GiveTask(UserInputService.InputBegan:Connect(onInputBegan))
		maid:GiveTask(UserInputService.InputEnded:Connect(onInputEnded))
		maid:GiveTask(RunService.Heartbeat:Connect(mod_z.wrap("Desync", onHeartbeat)))
		maid:GiveTask(RunService.RenderStepped:Connect(onRenderStepped))
		maid:GiveTask(localPlayer.CharacterRemoving:Connect(onCharacterRemoving))
		maid:GiveTask(function()
			M.active = false
			onCharacterRemoving()
			M._ball = nil
		end)
		mod_D.start(maid, nil)
	end
	return M
end
glory.z = function()
	local clock = os.clock
	local M = {}
	M.enabled = shared.glory_profile == true
	M._stats = {}
	local function recordStat(stats, startedAt, ...)
		local elapsed = clock() - startedAt
		stats.total = stats.total + elapsed
		stats.count = stats.count + 1
		if elapsed > stats.peak then
			stats.peak = elapsed
		end
	end
	M.wrap = function(name, fn)
		if not M.enabled then
			return fn
		end
		if not M._stats[name] then
			M._stats[name] = { total = 0, count = 0, peak = 0 }
		end
		return nil
	end
	local function report()
		local rows = {}
		local totalAverage = 0
		for name, stats in M._stats do
			if 0 < stats.count then
				local average = stats.total / stats.count * 1000
				totalAverage = totalAverage + average
				rows[#rows + 1] = { name, average, stats.peak * 1000, stats.count }
			end
			stats.total = 0
			stats.count = 0
			stats.peak = 0
		end
		table.sort(rows, function(a, b)
			return a[2] > b[2]
		end)
		local lines = { string.format("[Glory] profile over %ds, %.3f ms per frame total", 5, totalAverage) }
		for _, row in rows do
			lines[#lines + 1] = string.format("  %-18s avg %.3f ms  peak %.3f ms  calls %d", row[1], row[2], row[3], row[4])
		end
		print(table.concat(lines, "\n"))
	end
	M.start = function(maid)
		if not M.enabled then
			return
		end
		maid:GiveTask(function()
			error("LuaIDA: Devirt failed nigga")
		end)
		task.spawn(function()
			while true do
				task.wait(5)
				report()
			end
		end)
	end
	return M
end
glory.B = function()
	local mod_A = glory.A()
	local instanceNew = Instance.new
	local randomString = mod_A.randomString
	return {
		createInstance = function(className, properties, parent)
			local instance = instanceNew(className)
			if properties then
				for key, value in pairs(properties) do
					if key ~= "RandomizedName" then
						instance[key] = value
					elseif value then
						instance.Name = randomString(16)
					end
				end
			end
			if parent then
				instance.Parent = parent
			end
			return instance
		end,
	}
end
glory.A = function()
	local random = Random.new()
	return {
		randomString = function(length)
			local chars = table.create(length)
			for i = 1, length do
				local index = random:NextInteger(1, 62)
				chars[i] = string.sub("abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789", index, index)
			end
			return table.concat(chars)
		end,
	}
end
glory.C = function()
	local overrides = {}
	overrides.MB1 = Enum.UserInputType.MouseButton1
	overrides.MB2 = Enum.UserInputType.MouseButton2
	overrides.MB3 = Enum.UserInputType.MouseButton3
	local M = {}
	M._cache = {}
	local cache = M._cache
	local function keyCodeFromName(name)
		return Enum.KeyCode[name]
	end
	M.resolve = function(name)
		if type(name) ~= "string" then
			return nil
		end
		local cached = cache[name]
		if cached ~= nil then
			if cached then
				return cached
			end
			return nil
		end
		local resolved = overrides[name]
		if not resolved then
			local ok, result = pcall(keyCodeFromName, name)
			resolved = result
			if not (ok and resolved) then
				resolved = nil
			end
		end
		cache[name] = if resolved then resolved else false
		return resolved
	end
	M.matches = function(input, name)
		local resolved = M.resolve(name)
		if not resolved then
			return false
		end
		local keyMatches = input.KeyCode == resolved
		if input.KeyCode == resolved then
			return keyMatches
		end
		return input.UserInputType == resolved
	end
	return M
end
glory.D = LPH_NO_VIRTUALIZE(function()
	local mod_B = glory.B()
	local mod_z = glory.z()
	local mod_d = glory.d()
	local RunService = mod_d.get("RunService")
	local Workspace = mod_d.get("Workspace")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local clock = os.clock
	local white = Color3.new(1, 1, 1)
	local M = {}
	M.active = false
	M._wanted = nil
	M._method = nil
	M._activatedAt = 0
	M._current = nil
	M._server = nil
	M._last = nil
	M._lastKeepalive = 0
	M._queue = {}
	M._ours = {}
	M._ball = nil
	local function getRakNet()
		local glory = shared.glory
		local character = glory and glory.Character
		local desync = character and character.Desync
		local raknetConfig = desync and desync.RakNet
		return if type(raknetConfig) == "table" then raknetConfig else nil
	end
	local function getRakNetSection(name)
		local raknetConfig = getRakNet()
		local section = raknetConfig and raknetConfig[name]
		return if type(section) == "table" then section else {}
	end
	local function isSupportedExecutor()
		if identifyexecutor == nil then
			return false
		end
		local name = identifyexecutor():lower()
		for _, supported in { "volt", "potassium", "wave", "synapse z", "madium", "real", "isaeva", "sirhurt", "macsploit", "opiumware" } do
			if name:find(supported, 1, true) then
				return true
			end
		end
		return false
	end
	local sendPacket = kept_5735(nil, { M }, nil)
	local function flushQueue()
		local queue = M._queue
		for i = 1, #queue, 1 do
			sendPacket(queue[i])
		end
		table.clear(queue)
	end
	local function makePacketRecord(packet)
		return {
			data = packet.AsString,
			priority = packet.Priority,
			reliability = packet.Reliability,
			channel = packet.OrderingChannel,
			time = clock(),
			position = M._current,
		}
	end
	local function shouldBlock(method)
		if method == "Freeze" then
			return true
		elseif method == "Pulse" then
			local pulse = getRakNetSection("Pulse")
			local block = tonumber(pulse.Block) or 0.5
			local cycle = block + (tonumber(pulse.Release) or 0.1)
			return cycle <= 0 or (clock() - M._activatedAt) % cycle < block
		end
		return false
	end
	local function setActive(enabled)
		if enabled == M.active then
			return
		end
		if not enabled then
			if M._method == "Delay" then
				flushQueue()
			else
				table.clear(M._queue)
			end
		end
		local raknetConfig = getRakNet()
		M.active = enabled
		M._method = if enabled then if raknetConfig then raknetConfig.Method else nil else nil
		M._activatedAt = clock()
		M._lastKeepalive = M._activatedAt
	end
	local function onSend(packet)
		local raknetConfig = getRakNet()
		if not raknetConfig or packet.PacketId ~= 161 then
			return
		end
		local data, ours = packet.AsString, M._ours
		if ours[data] then
			ours[data] = nil
			return
		end
		if not M.active then
			M._last = makePacketRecord(packet)
			M._server = M._current
			return
		end
		local method = M._method
		if method == "Delay" then
			local queue = M._queue
			if #queue < (tonumber(raknetConfig["Max Queue"]) or 600) then
				queue[#queue + 1] = makePacketRecord(packet)
			end
			packet:Block()
			return
		end
		if shouldBlock(method) then
			packet:Block()
		else
			M._last = makePacketRecord(packet)
			M._server = M._current
		end
	end
	local function flushDelayedQueue()
		local queue, cutoff = M._queue, clock() - (tonumber(getRakNetSection("Delay").Time) or 0.5)
		local count, lastSent = #queue, 0
		for i = 1, count, 1 do
			if queue[i].time > cutoff then
				break
			end
			sendPacket(queue[i])
			lastSent = i
		end
		if lastSent > 0 then
			local length = #queue
			table.move(queue, lastSent + 1, length, 1)
			for i = length - lastSent + 1, length, 1 do
				queue[i] = nil
			end
		end
	end
	local function updateVisual()
		local ball, visualize, serverPosition = M._ball, getRakNetSection("Visualize"), M._server
		if not ball then
			return
		end
		if M.active then
			if visualize.Enabled then
				if serverPosition then
					local size, color = math.max(tonumber(visualize.Size) or 2, 0.05), visualize.Color or white
					if ball.Size.X ~= size then
						ball.Size = Vector3.one * size
					end
					if ball.Color ~= color then
						ball.Color = color
					end
					ball.CFrame = CFrame.new(serverPosition)
					if not ball.Parent then
						ball.Parent = Workspace:FindFirstChild("Ignored") or Workspace
					end
				elseif ball.Parent then
					ball.Parent = nil
				end
			elseif ball.Parent then
				ball.Parent = nil
			end
		elseif ball.Parent then
			ball.Parent = nil
		end
	end
	local function onHeartbeat()
		local raknetConfig, character = getRakNet(), localPlayer.Character
		local root = character and character:FindFirstChild("HumanoidRootPart")
		M._current = root and root.Position
		local wanted = M._wanted
		if M.active ~= (wanted ~= nil and wanted()) then
			setActive(not M.active)
		end
		if M.active and raknetConfig and raknetConfig.Method ~= M._method then
			setActive(false)
			setActive(true)
		end
		local method = M._method
		if M.active and method == "Delay" then
			flushDelayedQueue()
		end
		local keepalive, last = tonumber(getRakNetSection("Freeze").Keepalive) or 0, M._last
		if M.active and method == "Freeze" and keepalive > 0 and last and clock() - M._lastKeepalive >= keepalive then
			local serverPosition = M._server
			M._lastKeepalive = clock()
			sendPacket(last)
			M._server = serverPosition
		end
		updateVisual()
	end
	M.start = function(maid, wanted)
		if not isSupportedExecutor() then
			return
		end
		if raknet then
			if raknet.add_send_hook then
				if not raknet.send then
					warn("[Glory] your executor has no raknet library, RakNet desync can't run")
					return
				end
				if raknet.is_enabled() then
					M._ball = maid:GiveTask(mod_B.createInstance("Part", {
						RandomizedName = true,
						Shape = Enum.PartType.Ball,
						Material = Enum.Material.Neon,
						Size = Vector3.one * 2,
						Color = white,
						Transparency = 0.35,
						Anchored = true,
						CanCollide = false,
						CanQuery = false,
						CanTouch = false,
						CastShadow = false,
						Massless = true,
					}))
					M._wanted = wanted
					raknet.add_send_hook(onSend)
					maid:GiveTask(RunService.Heartbeat:Connect(mod_z.wrap("RakNet Desync", onHeartbeat)))
					maid:GiveTask(localPlayer.CharacterRemoving:Connect(function()
						table.clear(M._queue)
						setActive(false)
					end))
					maid:GiveTask(function()
						setActive(false)
						raknet.remove_send_hook(onSend)
						table.clear(M._ours)
						M._ball = nil
						M._wanted = nil
					end)
					return
				end
				warn("[Glory] turn on the RakNet setting in your executor to use RakNet desync")
			else
				warn("[Glory] your executor has no raknet library, RakNet desync can't run")
			end
			return
		end
		warn("[Glory] your executor has no raknet library, RakNet desync can't run")
	end
	return M
end)
glory.E = function()
	local mod_d = glory.d()
	local UserInputService = mod_d.get("UserInputService")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local mouseButton1 = Enum.UserInputType.MouseButton1
	local clock = os.clock
	local M = {}
	M.humanoid = function()
		local character = localPlayer.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local root = character and character:FindFirstChild("HumanoidRootPart")
		if not humanoid or not root then
			return nil, nil, nil
		end
		return character, humanoid, root
	end
	M.isReloading = function(character)
		local bodyEffects = character:FindFirstChild("BodyEffects")
		local reload = bodyEffects and bodyEffects:FindFirstChild("Reload")
		return reload ~= nil and reload.Value == true
	end
	M.isShooting = function(character)
		local lastShotAt = character:GetAttribute("LocalLastGunShotAt")
		if type(lastShotAt) == "number" and clock() - lastShotAt < 0.5 then
			return true
		end
		return character:FindFirstChildOfClass("Tool") ~= nil and UserInputService:IsMouseButtonPressed(mouseButton1) and UserInputService:GetFocusedTextBox() == nil
	end
	M.option = function(config, key)
		local settings = config.Settings
		if type(settings) == "table" and settings[key] ~= nil then
			return settings[key]
		end
		return config[key]
	end
	M.multiplier = function(settings, character, humanoid, fallback)
		local default = fallback or 1
		if type(settings) ~= "table" then
			return default
		end
		local value = (if humanoid.Health <= humanoid.MaxHealth * 0.55 then settings["Low Health"] else if M.isReloading(character) then settings.Reloading else if M.isShooting(character) then settings.Shooting else nil) or settings.Normal
		return if type(value) == "number" then value else default
	end
	return M
end
glory.T = function()
	return glory.S()
end
glory.S = function()
	local mod_G = glory.G()
	local mod_z = glory.z()
	local mod_I = glory.I()
	local mod_K = glory.K()
	local mod_M = glory.M()
	local mod_C = glory.C()
	local mod_N = glory.N()
	local mod_L = glory.L()
	local mod_d = glory.d()
	local mod_R = glory.R()
	local RunService = mod_d.get("RunService")
	local UserInputService = mod_d.get("UserInputService")
	local Workspace = mod_d.get("Workspace")
	local matches = mod_C.matches
	local clock = os.clock
	local M = {}
	M.active = false
	M.target = nil
	M.aimedTarget = nil
	M.rampStart = 0
	M.visual = nil
	local function getConfig()
		local glory = shared.glory
		local main = glory and glory.Main
		local keybinds = glory and glory.Keybinds
		local combat = glory and glory.Combat
		return combat and combat.Camlock, main and main.Checks, keybinds and keybinds.Combat
	end
	local function drawAround(fov, camera, target)
		local root
		if target then
			local _, rootPart = mod_R.rootOf(target)
			root = rootPart
		end
		M.visual:around(fov, camera, root)
	end
	local function onRender(dt)
		local camlock, checks, combat = getConfig()
		if not camlock or not camlock.Enabled then
			M.aimedTarget = nil
			mod_I.reset()
			M.visual:hide()
			return
		end
		local camera, cursor = Workspace.CurrentCamera, mod_L.cursor()
		local visible = mod_K.visible(combat)
		local target = M.target
		if target and target.Parent == nil then
			M.target = nil
			target = nil
		end
		local candidate = if camlock.Targeting == "Automatic" then mod_R.closest(combat, camlock.FOV, camera, cursor, visible) else target and (if mod_R.isValid(combat, target, camera, visible) then target else nil)
		local fov = camlock.FOV
		drawAround(fov, camera, candidate or (if fov then if fov.Enabled then if fov.Visible then mod_R.closest(combat, nil, camera, cursor, false) else candidate else candidate else candidate))
		if not M.active then
			M.aimedTarget = nil
			mod_I.reset()
			return
		end
		if not candidate then
			M.aimedTarget = nil
			return
		end
		local _, targetRoot = mod_R.rootOf(candidate)
		if targetRoot and not mod_R.inFov(fov, camera, cursor, targetRoot) then
			M.aimedTarget = nil
			return
		end
		if not mod_K.passesLocal(combat, camlock["Weapon Whitelist"], camlock["Camera Mode"]) then
			M.aimedTarget = nil
			return
		end
		local targetPart, targetRoot2 = mod_R.rootOf(candidate)
		if not targetPart or not targetRoot2 then
			return
		end
		local prediction = camlock.Prediction
		local aimPoint, part, hitPart = mod_R.aimPoint(camlock["Hit Location"], prediction, camera, targetPart, targetRoot2, cursor)
		if aimPoint and hitPart then
			local predictionValue = prediction and prediction.Enabled and prediction.Value
			local height, offset = mod_G.height(targetPart, targetRoot2, aimPoint, hitPart, predictionValue and tonumber(predictionValue.Y) or 0)
			aimPoint = mod_N.correct(camlock["Point Correction"], camera.CFrame.Position, targetPart, offset, height, part)
		end
		if not aimPoint then
			return
		end
		if M.aimedTarget ~= candidate then
			M.aimedTarget, M.rampStart = candidate, clock()
		end
		mod_I.step(camera, aimPoint, camlock, clock() - M.rampStart, dt, candidate)
	end
	local function stop()
		M.active = false
		M.target = nil
	end
	local function startLocking(camlockConfig, combatKeybinds)
		local camera, cursor = Workspace.CurrentCamera, mod_L.cursor()
		if camlockConfig.Targeting == "Automatic" then
			M.active = true
		else
			local visibleWhenLocking = combatKeybinds ~= nil and combatKeybinds["Visible When Locking"] == true
			M.target = mod_R.closest(combatKeybinds, nil, camera, cursor, visibleWhenLocking)
			M.active = M.target ~= nil
		end
		M.rampStart = clock()
	end
	local function onInputBegan(input, gameProcessed)
		local camlock, checks, combat = getConfig()
		if gameProcessed then
			return
		end
		if not camlock then
			return
		end
		if not combat then
			return
		end
		if not matches(input, combat.Target) then
			return
		end
		if camlock.Activation == "Hold" then
			startLocking(camlock, checks)
		elseif M.active then
			stop()
		else
			startLocking(camlock, checks)
		end
	end
	local function onInputEnded(input)
		local camlock, checks, combat = getConfig()
		if camlock and combat and camlock.Activation == "Hold" and matches(input, combat.Target) then
			stop()
		end
	end
	M.start = function(maid)
		M.visual = maid:GiveTask(mod_M.new())
		maid:GiveTask(UserInputService.InputBegan:Connect(onInputBegan))
		maid:GiveTask(UserInputService.InputEnded:Connect(onInputEnded))
		RunService:BindToRenderStep("GloryCamlock", Enum.RenderPriority.Camera.Value + 1, mod_z.wrap("Camlock", onRender))
		maid:GiveTask(function()
			RunService:UnbindFromRenderStep("GloryCamlock")
			M.active = false
			M.target = nil
			M.aimedTarget = nil
			mod_I.reset()
		end)
	end
	return M
end
glory.G = function()
	return {
		height = function(targetPart, targetRoot, aimPoint, hitPoint, offset)
			return aimPoint, hitPoint
		end,
		skips = function(part, otherPart)
			return false
		end,
		cursorOn = function(a, b, c)
			return false
		end,
		visualizing = function()
			return false
		end,
		draw = function(a, b, c) end,
		start = function() end,
	}
end
glory.I = function()
	local mod_H = glory.H()
	return {
		step = function(camera, aimPoint, config, dt, target, _)
			mod_H.step(camera, aimPoint, config and config.Snappiness, dt, target)
		end,
		reset = function() end,
	}
end
glory.H = function()
	local TweenService = glory.d().get("TweenService")
	local cframeLookAt = CFrame.lookAt
	local vector3New = Vector3.new
	local M = { _enums = {} }
	local enumCache = M._enums
	local function getEnum(enumType, key, fallback)
		if type(key) ~= "string" then
			return fallback
		end
		local cacheKey = tostring(enumType) .. key
		local cached = enumCache[cacheKey]
		if cached == nil then
			local ok, value = pcall(function()
				return enumType[key]
			end)
			cached = ok and value or false
			enumCache[cacheKey] = cached
		end
		return cached or fallback
	end
	local function rampValue(config, elapsed)
		local ramp = config.Ramp
		local duration = type(ramp) == "table" and ramp[1] and ramp[2]
		if type(duration) ~= "number" or duration <= 0 then
			return 1
		end
		local easing = config.Easing or {}
		local style = getEnum(Enum.EasingStyle, easing.Style, Enum.EasingStyle.Linear)
		local direction = getEnum(Enum.EasingDirection, easing.Direction, Enum.EasingDirection.InOut)
		return TweenService:GetValue(math.clamp(elapsed / duration, 0, 1), style, direction)
	end
	local function smoothing(value, factor, dt)
		return 1 - (1 - math.clamp(value * factor, 0, 1)) ^ (dt * 60)
	end
	M.step = function(camera, aimPoint, snappiness, elapsed, dt)
		local cframe = camera.CFrame
		local position, focus = cframe.Position, camera.Focus.Position
		local focusDistance = (position - focus).Magnitude
		local isFirstPerson = focusDistance > 1
		local delta = aimPoint - (if isFirstPerson then focus else position)
		if delta.Magnitude < 0.001 then
			return
		end
		local unit = delta.Unit
		local lookVector = cframe.LookVector
		local yaw, pitch = math.atan2(-lookVector.X, -lookVector.Z), math.asin(math.clamp(lookVector.Y, -1, 1))
		local yawDelta = (math.atan2(-unit.X, -unit.Z) - yaw + 3.141592653589793) % 6.283185307179586 - 3.141592653589793
		local pitchDelta = math.asin(math.clamp(unit.Y, -1, 1)) - pitch
		local yawScale, pitchScale = 1, 1
		if snappiness and snappiness.Enabled then
			local value, ramp = snappiness.Value or {}, rampValue(snappiness, elapsed)
			local xScale, yScale = smoothing(value.X or 1, ramp, dt), smoothing(value.Y or 1, ramp, dt)
			yawScale, pitchScale = xScale, yScale
		end
		local newYaw = yaw + yawDelta * yawScale
		local newPitch = math.clamp(pitch + pitchDelta * pitchScale, -1.5, 1.5)
		local cosPitch = math.cos(newPitch)
		local direction = vector3New(-math.sin(newYaw) * cosPitch, math.sin(newPitch), -math.cos(newYaw) * cosPitch)
		local origin = if isFirstPerson then focus - direction * focusDistance else position
		camera.CFrame = cframeLookAt(origin, origin + direction)
	end
	return M
end
glory.K = function()
	local mod_f = glory.f()
	local mod_d = glory.d()
	local mod_J = glory.J()
	local UserInputService = mod_d.get("UserInputService")
	local Workspace = mod_d.get("Workspace")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local isAlive = mod_f.isAlive
	local isKnocked = mod_f.isKnocked
	local isGrabbed = mod_f.isGrabbed
	local hasForcefield = mod_f.hasForcefield
	local crewOf = mod_f.crewOf
	local isFriend = mod_f.isFriend
	local lockCenter = Enum.MouseBehavior.LockCenter
	local M = {}
	M.visible = function(config)
		local visible = config and config.Visible
		if type(visible) == "table" then
			return visible.Enabled == true, visible.Type == "Muzzle"
		end
		return visible == true, false
	end
	M.cameraMode = function()
		local camera = Workspace.CurrentCamera
		if (camera.CFrame.Position - camera.Focus.Position).Magnitude < 1 then
			return "First Person"
		end
		return if UserInputService.MouseBehavior == lockCenter then "Shift Locked" else "Third Person"
	end
	M.passesLocal = function(config, whitelist, cameraModes)
		local character = localPlayer.Character
		if not character or not isAlive(character) then
			return false, "you have no living character"
		end
		local checks = config and config.Local
		if checks then
			if checks.Knocked and isKnocked(character) then
				return false, "you are knocked (Checks.Local.Knocked)"
			elseif checks.Grabbed and isGrabbed(character) then
				return false, "you are grabbed (Checks.Local.Grabbed)"
			elseif checks.Forcefield and hasForcefield(character) then
				return false, "you have a forcefield (Checks.Local.Forcefield)"
			elseif checks.Typing then
				if UserInputService:GetFocusedTextBox() ~= nil then
					return false, "you are typing (Checks.Local.Typing)"
				end
			end
		end
		local mode = M.cameraMode()
		if cameraModes and cameraModes[mode] == false then
			return false, "camera mode " .. mode .. " is disabled (Camera Mode)"
		end
		if whitelist and whitelist.Enabled then
			local tool, weapons = character:FindFirstChildOfClass("Tool"), whitelist.Weapons
			if tool then
				if not mod_J.listed(weapons, tool.Name) then
					return false, "held tool " .. tool.Name .. " is not in Weapon Whitelist.Weapons"
				end
			else
				return false, "no tool held (Weapon Whitelist.Enabled is true)"
			end
		end
		return true, nil
	end
	M.passesTarget = function(checks, player, targetCharacter)
		if not isAlive(targetCharacter) then
			return false, "dead or no humanoid"
		end
		if checks then
			if checks.Knocked and isKnocked(targetCharacter) then
				return false, "knocked (Checks.Knocked)"
			elseif checks.Grabbed and isGrabbed(targetCharacter) then
				return false, "grabbed (Checks.Grabbed)"
			elseif checks.Forcefield and hasForcefield(targetCharacter) then
				return false, "forcefield (Checks.Forcefield)"
			elseif checks.Friend then
				if isFriend(player) then
					return false, "friend (Checks.Friend)"
				end
			end
			if checks.Crew then
				if mod_f.isRankedTeammate(localPlayer, player) then
					return false, "ranked teammate (Checks.Crew)"
				end
				local crew = crewOf(player)
				if crew ~= nil and crew == crewOf(localPlayer) then
					return false, "same crew/team " .. tostring(crew) .. " (Checks.Crew)"
				end
			end
		end
		return true, nil
	end
	return M
end
glory.J = function()
	local aliases = {}
	aliases.db = "doublebarrelsg"
	aliases.dbsg = "doublebarrelsg"
	aliases.doublebarrel = "doublebarrelsg"
	aliases.doublebarrelshotgun = "doublebarrelsg"
	aliases.tac = "tacticalshotgun"
	aliases.tactical = "tacticalshotgun"
	aliases.tacsg = "tacticalshotgun"
	aliases.tacticalsg = "tacticalshotgun"
	aliases.rev = "revolver"
	aliases.ak = "ak47"
	aliases.drum = "drumgun"
	aliases.drumsg = "drumshotgun"
	aliases.sg = "shotgun"
	aliases.pump = "shotgun"
	aliases.silenced = "silencer"
	aliases.suppressor = "silencer"
	aliases.uzi = "smg"
	aliases.sawedoff = "doublebarrelsg"
	aliases.sglock = "glock"
	aliases.type17 = "glock"
	aliases.usp = "glock"
	local prefixes = {}
	prefixes[1] = "hitscan"
	prefixes[2] = "aimlock"
	local M = {}
	M._bracketed = {}
	M._keys = {}
	local bracketedCache = M._bracketed
	local keyCache = M._keys
	M.bracketed = function(name)
		local cached = bracketedCache[name]
		if not cached then
			local formatted = if string.sub(name, 1, 1) == "[" then name else "[" .. name .. "]"
			bracketedCache[name] = formatted
			cached = formatted
		end
		return cached
	end
	M.key = function(name)
		local cached = keyCache[name]
		if not cached then
			local normalized = string.gsub(string.lower(name), "[^%w]", "")
			for _, prefix in prefixes do
				if #normalized > #prefix and string.sub(normalized, 1, #prefix) == prefix then
					normalized = string.sub(normalized, #prefix + 1)
					break
				end
			end
			cached = aliases[normalized] or normalized
			keyCache[name] = cached
		end
		return cached
	end
	M.matches = function(a, b)
		if a == b then
			return true
		end
		local keyA, keyB = M.key(a), M.key(b)
		if keyA == keyB then
			return true
		end
		local shorter, longer
		if #keyA > #keyB then
			shorter, longer = keyB, keyA
		else
			shorter, longer = keyA, keyB
		end
		if #shorter < 3 or string.sub(longer, 1, #shorter) ~= shorter then
			return false
		end
		return string.find(string.sub(longer, #shorter + 1), "^%d+$") ~= nil
	end
	M.lookup = function(t, key)
		if type(t) == "table" then
			local value = t[key]
			local found = if value == nil then t[M.bracketed(key)] else value
			if found ~= nil then
				return found
			end
			for entryKey, entryValue in t do
				if type(entryKey) == "string" and M.matches(entryKey, key) then
					return entryValue
				end
			end
		end
		return nil
	end
	M.listed = host.function5826(nil, { table.find, M }, nil)
	return M
end
glory.M = function()
	local mod_B = glory.B()
	local mod_L = glory.L()
	local players = glory.d().get("Players")
	local createInstance = mod_B.createInstance
	local project = mod_L.project
	local boxExtents = mod_L.boxExtents
	local newVector2 = Vector2.new
	local fromOffset = UDim2.fromOffset
	local white = Color3.new(1, 1, 1)
	local Box = {}
	Box.__index = Box
	Box.new = function()
		local screenGui = createInstance("ScreenGui", {
			RandomizedName = true,
			ResetOnSpawn = false,
			IgnoreGuiInset = true,
			ScreenInsets = Enum.ScreenInsets.None,
			DisplayOrder = 10,
		}, players.LocalPlayer:WaitForChild("PlayerGui"))
		local frame = createInstance("Frame", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AnchorPoint = newVector2(0, 0),
			Visible = false,
		}, screenGui)
		return setmetatable({
			_screenGui = screenGui,
			_frame = frame,
			_stroke = createInstance("UIStroke", { Color = white, Thickness = 1 }, frame),
			_visible = false,
			_x = 0,
			_y = 0,
			_width = 0,
			_height = 0,
			_color = white,
		}, Box)
	end
	Box.hide = function(self)
		if self._visible then
			self._visible = false
			self._frame.Visible = false
		end
	end
	Box.show = function(self, cursor, left, right, upper, lower, color)
		local frame = self._frame
		local x, y = cursor.X - left, cursor.Y - upper
		local width, height = left + right, upper + lower
		if x ~= self._x or y ~= self._y then
			self._x = x
			self._y = y
			frame.Position = fromOffset(x, y)
		end
		if width ~= self._width or height ~= self._height then
			self._width = width
			self._height = height
			frame.Size = fromOffset(width, height)
		end
		local strokeColor = color or white
		if strokeColor ~= self._color then
			self._color = strokeColor
			self._stroke.Color = strokeColor
		end
		if not self._visible then
			self._visible = true
			frame.Visible = true
		end
	end
	Box.around = function(self, guiObject, camera, targetPart)
		local cursorPosition
		local depth = 0
		if targetPart and guiObject and guiObject.Enabled and guiObject.Visible then
			cursorPosition, depth = project(camera, targetPart.Position)
		end
		if not cursorPosition then
			Box.hide(self)
			return
		end
		local left, right, upper, lower = boxExtents(camera, guiObject.Size, depth)
		Box.show(self, cursorPosition, left, right, upper, lower, guiObject.Color)
	end
	Box.Destroy = function(self)
		self._screenGui:Destroy()
	end
	return Box
end
glory.L = LPH_NO_VIRTUALIZE(function()
	local mod_d = glory.d()
	local userInputService = mod_d.get("UserInputService")
	local workspace = mod_d.get("Workspace")
	local lockCenter = Enum.MouseBehavior.LockCenter
	local newVector2 = Vector2.new
	local Projection = {}
	Projection.cursor = function()
		if userInputService.MouseBehavior == lockCenter then
			return workspace.CurrentCamera.ViewportSize * 0.5
		end
		return userInputService:GetMouseLocation()
	end
	Projection.project = function(camera, worldPosition)
		local viewportPosition, onScreen = camera:WorldToViewportPoint(worldPosition)
		if not onScreen then
			return nil, 0
		end
		return newVector2(viewportPosition.X, viewportPosition.Y), viewportPosition.Z
	end
	Projection.focal = function(camera)
		return camera.ViewportSize.Y * 0.5 / math.tan(math.rad(camera.FieldOfView) * 0.5) * 2
	end
	Projection.extentsAt = host.function5845(nil, nil, nil)
	Projection.boxExtents = function(camera, size, depth)
		if not size or depth <= 0 then
			return 0, 0, 0, 0
		end
		local scale = Projection.focal(camera) / depth
		return (size["Left Width"] or 0) * scale,
			(size["Right Width"] or 0) * scale,
			(size["Upper Height"] or 0) * scale,
			(size["Lower Height"] or 0) * scale
	end
	Projection.inBox = function(point, center, left, right, upper, lower)
		local offsetX, offsetY = center.X - point.X, center.Y - point.Y
		return offsetX >= -left and offsetX <= right and offsetY >= -upper and offsetY <= lower
	end
	return Projection
end)
glory.N = function()
	return {
		eye = function(part)
			return part.CFrame.Position
		end,
		correct = function(self, origin, direction, position, value, extra)
			return value
		end,
	}
end
glory.R = function()
	local mod_G = glory.G()
	local mod_K = glory.K()
	local mod_O = glory.O()
	local mod_P = glory.P()
	local mod_L = glory.L()
	local mod_Q = glory.Q()
	local others = mod_P.others
	local passesTarget = mod_K.passesTarget
	local isVisible = mod_Q.isVisible
	local project = mod_L.project
	local boxExtents = mod_L.boxExtents
	local inBox = mod_L.inBox
	local extentsAt = mod_L.extentsAt
	local now = os.clock
	local newVector3 = Vector3.new
	local TargetFinder = {}
	TargetFinder._parts = setmetatable({}, { __mode = "k" })
	TargetFinder._roots = setmetatable({}, { __mode = "k" })
	TargetFinder._candidates = table.create(16)
	TargetFinder._distances = table.create(16)
	TargetFinder._visibleResults = setmetatable({}, { __mode = "k" })
	TargetFinder._visibleStamps = setmetatable({}, { __mode = "k" })
	local partsCache = TargetFinder._parts
	local rootsCache = TargetFinder._roots
	local candidates = TargetFinder._candidates
	local distances = TargetFinder._distances
	local visibleResults = TargetFinder._visibleResults
	local visibleStamps = TargetFinder._visibleStamps
	local closestCache = {}
	local closestCacheSlot1 = { at = -1 }
	local closestCacheSlot2 = { at = -1 }
	local closestCacheSlot3 = { at = -1 }
	closestCache[1] = { at = -1 }
	closestCache[2] = closestCacheSlot1
	closestCache[3] = closestCacheSlot2
	closestCache[4] = closestCacheSlot3
	local closestCacheIndex = 1
	local findRoot = function(character)
		local cached = rootsCache[character]
		if cached and cached.Parent == character then
			return cached
		end
		local root = character:FindFirstChild("HumanoidRootPart")
		if root and root:IsA("BasePart") then
			rootsCache[character] = root
			return root
		end
		rootsCache[character] = nil
		return nil
	end
	TargetFinder.rootOf = function(player)
		local character = player.Character
		local root = character and findRoot(character)
		return if root then character else nil, root
	end
	TargetFinder.isValid = function(player, targetPlayer, camera, checkVisibility)
		local character, root = TargetFinder.rootOf(targetPlayer)
		if not character or not passesTarget(player, targetPlayer, character) then
			return false
		end
		if not checkVisibility then
			return true
		end
		local _, whitelisted = mod_K.visible(player)
		if whitelisted then
			local result = mod_O.check(character)
			if result ~= nil then
				return result
			end
		end
		local timestamp, lastStamp = now(), visibleStamps[character]
		if lastStamp then
			local age, cachedResult = timestamp - lastStamp, visibleResults[character] == true
			if age <= 0.002 or visibleResults[character] ~= true and age <= 0.016666666666666666 then
				return cachedResult
			end
		end
		local visible = isVisible(camera.CFrame.Position, root.Position, character)
		visibleStamps[character] = timestamp
		visibleResults[character] = visible
		return visible
	end
	TargetFinder.inFov = function(guiObject, camera, point, targetPart)
		local size = guiObject and guiObject.Enabled and guiObject.Size
		if not size then
			return true
		end
		local cursorPosition, depth = project(camera, targetPart.Position)
		return cursorPosition ~= nil and inBox(cursorPosition, point, boxExtents(camera, size, depth))
	end
	local findClosest = function(player, guiObject, camera, cursor, checkVisibility)
		local size = guiObject and guiObject.Enabled and guiObject.Size
		local focal = if size then mod_L.focal(camera) else 0
		local cursorX, cursorY = cursor.X, cursor.Y
		local candidateCount = #others
		local foundCount = 0
		for index = 1, candidateCount do
			local otherPlayer = others[index]
			local character = otherPlayer.Character
			local root = character and findRoot(character)
			if root then
				local viewportPosition, onScreen = camera:WorldToViewportPoint(root.Position)
				if onScreen then
					local offsetX, offsetY = cursorX - viewportPosition.X, cursorY - viewportPosition.Y
					local inside = true
					if size then
						local left, right, upper, lower = extentsAt(size, focal, viewportPosition.Z)
						inside = offsetX >= -left and offsetX <= right and offsetY >= -upper and offsetY <= lower
					end
					if inside then
						foundCount = foundCount + 1
						candidates[foundCount] = otherPlayer
						distances[foundCount] = offsetX * offsetX + offsetY * offsetY
					end
				end
			end
		end
		local best = nil
		for _ = 1, foundCount do
			local bestDistance, bestIndex = math.huge, 0
			for index = 1, foundCount do
				local distance = distances[index]
				if distance < bestDistance then
					bestDistance, bestIndex = distance, index
				end
			end
			if bestIndex == 0 then
				break
			end
			distances[bestIndex] = math.huge
			local candidate = candidates[bestIndex]
			if TargetFinder.isValid(player, candidate, camera, checkVisibility) then
				best = candidate
				break
			end
		end
		table.clear(candidates)
		table.clear(distances)
		return best
	end
	TargetFinder.closest = function(player, guiObject, camera, cursor, checkVisibility)
		local timestamp, cameraCFrame = now(), camera.CFrame
		local wantVisible, slotCount = checkVisibility == true, #closestCache
		for index = 1, slotCount do
			local slot = closestCache[index]
			if timestamp - slot.at <= 0.002
				and slot.checks == player
				and slot.fov == guiObject
				and slot.visible == (checkVisibility == true)
				and slot.cursor == cursor
				and slot.cframe == cameraCFrame
			then
				return slot.result
			end
		end
		local result, slot = findClosest(player, guiObject, camera, cursor, wantVisible), closestCache[closestCacheIndex]
		closestCacheIndex = closestCacheIndex % #closestCache + 1
		slot.at = timestamp
		slot.checks = player
		slot.fov = guiObject
		slot.visible = wantVisible
		slot.cursor = cursor
		slot.cframe = cameraCFrame
		slot.result = result
		return result
	end
	local getCharacterParts = function(character)
		local cached = partsCache[character]
		if cached and cached[1] and cached[1].Parent == character then
			return cached
		end
		local parts = {}
		for _, child in character:GetChildren() do
			if child:IsA("BasePart") and child.Name ~= "HumanoidRootPart" then
				parts[#parts + 1] = child
			end
		end
		partsCache[character] = parts
		return parts
	end
	local pickClosestPart = function(camera, character, targetPoint, partNames)
		local useAllParts = table.find(partNames, "Closest") ~= nil
		local names = if useAllParts then getCharacterParts(character) else partNames
		local count = #names
		local bestPart = nil
		local bestDistance = math.huge
		for index = 1, count do
			local name = names[index]
			local part = if useAllParts then name else character:FindFirstChild(name)
			if part and part:IsA("BasePart") then
				local projected = project(camera, part.Position)
				local distance = if projected then (projected - targetPoint).Magnitude else math.huge
				if bestPart then
					if distance < bestDistance then
						bestPart, bestDistance = part, distance
					end
				else
					bestPart, bestDistance = part, distance
				end
			end
		end
		return bestPart
	end
	local clipAxis = function(origin, direction, halfExtent, tMin, tMax)
		if math.abs(direction) < 1e-8 then
			return if math.abs(origin) <= halfExtent then tMin else nil, tMax
		end
		local enter, exit = (-halfExtent - origin) / direction, (halfExtent - origin) / direction
		if enter > exit then
			enter, exit = exit, enter
		end
		local near, far = math.max(tMin, enter), math.min(tMax, exit)
		return if near <= far then near else nil, far
	end
	local projectToBox = function(camera, part, cursor, fraction)
		if fraction <= 0 then
			return part.Position
		end
		local ray = camera:ViewportPointToRay(cursor.X, cursor.Y)
		local partCFrame = part.CFrame
		local halfSize = part.Size * (0.5 * fraction)
		local localOrigin, localDirection = partCFrame:PointToObjectSpace(ray.Origin), partCFrame:VectorToObjectSpace(ray.Direction)
		local tEnter, tExit = clipAxis(localOrigin.X, localDirection.X, halfSize.X, -math.huge, math.huge)
		if tEnter then
			tEnter, tExit = clipAxis(localOrigin.Y, localDirection.Y, halfSize.Y, tEnter, tExit)
		end
		if tEnter then
			tEnter, tExit = clipAxis(localOrigin.Z, localDirection.Z, halfSize.Z, tEnter, tExit)
		end
		if tEnter and tExit >= 0 then
			return partCFrame:PointToWorldSpace(localOrigin + localDirection * math.max(tEnter, 0))
		end
		local closestPoint = localOrigin + localDirection * -localOrigin:Dot(localDirection)
		local clampedX = math.clamp(closestPoint.X, -halfSize.X, halfSize.X)
		local clampedY = math.clamp(closestPoint.Y, -halfSize.Y, halfSize.Y)
		local clampedZ = math.clamp(closestPoint.Z, -halfSize.Z, halfSize.Z)
		return partCFrame:PointToWorldSpace(LPH_RUNTIME:qB((LPH_RUNTIME[109](newVector3(clampedX, clampedY, clampedZ)))))
	end
	TargetFinder.aimPoint = function(settings, prediction, camera, targetPlayer, defaultPart, cursor)
		local partOption, pointOption = settings and settings.Part, settings and settings.Point
		if type(pointOption) == "table" and pointOption[1] and pointOption[3] and mod_G.cursorOn(camera, targetPlayer, cursor) then
			return nil, nil, nil
		end
		local part = if type(partOption) == "table" then pickClosestPart(camera, targetPlayer, cursor, partOption) or defaultPart else defaultPart
		local position = part.Position
		local point
		if type(pointOption) == "table" then
			if pointOption[1] then
				point = projectToBox(camera, part, cursor, math.clamp((pointOption[2] or 100) / 100, 0, 1))
			else
				point = position
			end
		else
			point = position
		end
		local velocity = prediction and prediction.Enabled and prediction.Value
		local aim = if velocity
			then point + defaultPart.AssemblyLinearVelocity * newVector3(velocity.X or 0, velocity.Y or 0, velocity.Z or 0)
			else point
		return aim, part, point
	end
	return TargetFinder
end
glory.O = function()
	local now = os.clock
	local VisibilityCache = {}
	VisibilityCache.resolve = nil
	VisibilityCache._results = setmetatable({}, { __mode = "k" })
	VisibilityCache._stamps = setmetatable({}, { __mode = "k" })
	local results = VisibilityCache._results
	local stamps = VisibilityCache._stamps
	VisibilityCache.check = function(target)
		local resolve = VisibilityCache.resolve
		if not resolve then
			return nil
		end
		local timestamp, lastStamp = now(), stamps[target]
		if lastStamp then
			local age, cached = timestamp - lastStamp, results[target]
			if age <= 0.002 or cached == false and age <= 0.016666666666666666 then
				return if cached == "none" then nil else cached
			end
		end
		local value = resolve(target)
		stamps[target] = timestamp
		results[target] = if value == nil then "none" else value
		return value
	end
	return VisibilityCache
end
glory.P = function()
	local players = glory.d().get("Players")
	local localPlayer = players.LocalPlayer
	local PlayerList = {}
	PlayerList.others = {}
	PlayerList._started = false
	local others = PlayerList.others
	local function onPlayerAdded(player)
		if player ~= localPlayer and not table.find(others, player) then
			others[#others + 1] = player
		end
	end
	local function onPlayerRemoving(player)
		local index = table.find(others, player)
		if index then
			table.remove(others, index)
		end
	end
	PlayerList.start = function(maid)
		if PlayerList._started then
			return
		end
		PlayerList._started = true
		maid:GiveTask(players.PlayerAdded:Connect(onPlayerAdded))
		maid:GiveTask(players.PlayerRemoving:Connect(onPlayerRemoving))
		for _, player in players:GetPlayers() do
			onPlayerAdded(player)
		end
		maid:GiveTask(function()
			table.clear(others)
			PlayerList._started = false
		end)
	end
	return PlayerList
end
glory.Q = function()
	local mod_d = glory.d()
	local players = mod_d.get("Players")
	local workspace = mod_d.get("Workspace")
	local localPlayer = players.LocalPlayer
	local newRaycastParams = RaycastParams.new
	local raycastParams = newRaycastParams()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.IgnoreWater = true
	local Raycaster = {}
	Raycaster._character = nil
	local refreshFilter = function()
		local character = localPlayer.Character
		if character == Raycaster._character then
			return
		end
		Raycaster._character = character
		local filter = { character }
		local ignored = workspace:FindFirstChild("Ignored")
		local bush = workspace:FindFirstChild("Bush")
		if ignored then
			filter[#filter + 1] = ignored
		end
		if bush then
			filter[#filter + 1] = bush
		end
		raycastParams.FilterDescendantsInstances = filter
	end
	Raycaster.isVisible = function(origin, target, character)
		refreshFilter()
		local result = workspace:Raycast(origin, target - origin, raycastParams)
		if result == nil or result.Instance:IsDescendantOf(character) then
			return true, nil
		end
		return false, result.Instance
	end
	Raycaster.cast = function(origin, direction)
		refreshFilter()
		return workspace:Raycast(origin, direction, raycastParams)
	end
	return Raycaster
end
glory.W = LPH_NO_VIRTUALIZE(function()
	local mod_z = glory.z()
	local mod_S = glory.S()
	local mod_V = glory.V()
	local mod_B = glory.B()
	local mod_C = glory.C()
	local mod_d = glory.d()
	local players = mod_d.get("Players")
	local runService = mod_d.get("RunService")
	local userInputService = mod_d.get("UserInputService")
	local workspace = mod_d.get("Workspace")
	local localPlayer = players.LocalPlayer
	local matches = mod_C.matches
	local white = Color3.new(1, 1, 1)
	local Esp = {}
	Esp.toggled = true
	Esp.entries = {}
	Esp._list = {}
	Esp._screenGui = nil
	Esp._shown = false
	Esp._maxArmor = 100
	local entries = Esp.entries
	local list = Esp._list
	local getSettings = function()
		local glory = shared.glory
		local keybinds, visuals = glory and glory.Keybinds, glory and glory.Visuals
		return visuals and visuals.ESP, keybinds and keybinds.Visuals
	end
	local function onPlayerAdded(player)
		if player == localPlayer then
			return
		end
		if entries[player] then
			return
		end
		local entry = mod_V.new(player, Esp._screenGui)
		entries[player] = entry
		list[#list + 1] = entry
	end
	local function onPlayerRemoving(player)
		local entry = entries[player]
		if not entry then
			return
		end
		entries[player] = nil
		local index = table.find(list, entry)
		if index then
			list[index] = list[#list]
			list[#list] = nil
		end
		entry:Destroy()
	end
	local hideAll = function()
		if not Esp._shown then
			return
		end
		Esp._shown = false
		for index = 1, #list do
			list[index]:hide()
		end
	end
	local drawBar = function(bar, settings, index, width, fraction, nameOffset, textWidth)
		if settings then
			if not settings.Enabled then
				bar:hide()
				return index
			end
		else
			bar:hide()
			return index
		end
		bar:show(settings.Side or "Left", index, width, fraction, settings.Gradient, nameOffset, textWidth)
		return index + 1
	end
	local render = function()
		local esp, keybinds = getSettings()
		if esp then
			if esp.Enabled then
				if not Esp.toggled then
					hideAll()
					return
				end
			else
				hideAll()
				return
			end
		else
			hideAll()
			return
		end
		Esp._shown = true
		local camera = workspace.CurrentCamera
		local focal = camera.ViewportSize.Y * 0.5 / math.tan(math.rad(camera.FieldOfView) * 0.5)
		local nameSettings = esp.Name
		local nameEnabled = nameSettings and nameSettings.Enabled
		local nameColors = nameSettings and nameSettings.Colors
		local textSize = nameSettings and nameSettings["Text Size"] or 8
		local bars = esp.Bars
		local healthSettings, armorSettings = bars and bars.Health, bars and bars.Armor
		local sameSide = healthSettings and armorSettings and healthSettings.Enabled and (healthSettings.Side or "Left") == (armorSettings.Side or "Left")
		local nameOffset = if nameEnabled then mod_V.nameGap + math.floor(textSize) + 2 else 0
		local targetPlayer = mod_S.target
		local count = #list
		for index = 1, count do
			local entry = list[index]
			local humanoid = entry:refresh() and entry.humanoid
			local health = humanoid and humanoid.Health or 0
			local screenPosition
			if health > 0 then
				local viewportPosition, onScreen = camera:WorldToViewportPoint(entry.rootPart.Position)
				if not onScreen then
					entry:hide()
					continue
				end
				screenPosition = viewportPosition
			else
				entry:hide()
				continue
			end
			local scale = focal / screenPosition.Z
			local width = math.max(math.floor(4 * scale + 0.5), 2)
			local height = math.max(math.floor(6 * scale + 0.5), 3)
			entry:place(math.floor(screenPosition.X - width * 0.5 + 0.5), math.floor(screenPosition.Y - 2.8 * scale + 0.5), width, height)
			local textWidth = if nameEnabled then entry:textWidth(textSize) + 24 else nil
			local barIndex = drawBar(entry.health, healthSettings, 0, width, math.clamp(health / humanoid.MaxHealth, 0, 1), nameOffset, textWidth)
			local armorBar = entry.armor
			if armorBar then
				local armorValue = armorBar.Value
				if armorValue > Esp._maxArmor then
					Esp._maxArmor = armorValue
				end
				local armorIndex = if sameSide then barIndex else 0
				drawBar(entry.armorBar, armorSettings, armorIndex, width, math.clamp(armorValue / Esp._maxArmor, 0, 1), nameOffset, textWidth)
			else
				entry.armorBar:hide()
			end
			if nameEnabled then
				entry:showName(textSize, nameColors and (if entry.player == targetPlayer then nameColors.Target else nameColors.Normal) or white)
			else
				entry:hideName()
			end
		end
	end
	local function onInputBegan(input, processed)
		local esp, keybinds = getSettings()
		if processed then
			return
		end
		if not esp then
			return
		end
		if not esp.Enabled then
			return
		end
		if keybinds and matches(input, keybinds.ESP) then
			Esp.toggled = not Esp.toggled
		end
	end
	Esp.start = function(maid)
		Esp._screenGui = maid:GiveTask(mod_B.createInstance("ScreenGui", {
			RandomizedName = true,
			ResetOnSpawn = false,
			IgnoreGuiInset = true,
			ScreenInsets = Enum.ScreenInsets.None,
			DisplayOrder = 9,
		}, localPlayer:WaitForChild("PlayerGui")))
		for _, player in players:GetPlayers() do
			onPlayerAdded(player)
		end
		maid:GiveTask(players.PlayerAdded:Connect(onPlayerAdded))
		maid:GiveTask(players.PlayerRemoving:Connect(onPlayerRemoving))
		maid:GiveTask(userInputService.InputBegan:Connect(onInputBegan))
		runService:BindToRenderStep("GloryEsp", Enum.RenderPriority.Camera.Value + 4, mod_z.wrap("ESP", render))
		maid:GiveTask(function()
			runService:UnbindFromRenderStep("GloryEsp")
			for player in entries do
				onPlayerRemoving(player)
			end
		end)
	end
	return Esp
end)
glory.V = LPH_NO_VIRTUALIZE(function()
	local mod_U = glory.U()
	local mod_B = glory.B()
	local textService = glory.d().get("TextService")
	local createInstance = mod_B.createInstance
	local fromOffset = UDim2.fromOffset
	local newVector2 = Vector2.new
	local black = Color3.new(0, 0, 0)
	local white = Color3.new(1, 1, 1)
	local now = os.clock
	local hugeVector = Vector2.new(10000, 10000)
	local Nameplate = {}
	Nameplate.nameGap = 2
	Nameplate.__index = Nameplate
	Nameplate.new = function(player, parent)
		local container = createInstance("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, Size = fromOffset(0, 0) }, parent)
		local anchor = newVector2(0.5, 0)
		local position = UDim2.new(0.5, 0, 1, 2)
		local label = createInstance("TextLabel", {
			BackgroundTransparency = 1,
			BorderSizePixel = 0,
			AnchorPoint = anchor,
			Position = position,
			Font = Enum.Font.Legacy,
			Text = player.DisplayName,
			TextColor3 = white,
			TextStrokeColor3 = black,
			TextStrokeTransparency = 0,
			TextYAlignment = Enum.TextYAlignment.Top,
			Visible = false,
		}, container)
		local entry = {
			player = player,
			character = nil,
			humanoid = nil,
			rootPart = nil,
			armor = nil,
			_armorCheckedAt = -1,
			health = mod_U.new(container),
			armorBar = mod_U.new(container),
			_container = container,
			_x = 0,
			_y = 0,
			_width = 0,
			_height = 0,
			_label = label,
			_labelVisible = false,
		}
		local measuredSize = not position
		if position then
			entry._textSize = 0
			measuredSize = 0
		end
		entry._measuredSize = measuredSize
		entry._textWidth = 0
		entry._color = white
		return setmetatable(entry, Nameplate)
	end
	Nameplate.textWidth = function(self, textSize)
		local floored = math.floor(textSize)
		if self._measuredSize ~= floored then
			local ok, size = pcall(textService.GetTextSize, textService, self._label.Text, floored, Enum.Font.Legacy, hugeVector)
			self._measuredSize = floored
			self._textWidth = if ok then math.floor(size.X + 0.5) else 0
		end
		return self._textWidth
	end
	Nameplate.refresh = function(self)
		local character, rootPart, humanoid = self.player.Character, self.rootPart, self.humanoid
		if character == self.character and rootPart and rootPart.Parent == character and humanoid and humanoid.Parent == character then
			if not self.armor then
				local timestamp = now()
				if timestamp - self._armorCheckedAt >= 0.5 then
					self._armorCheckedAt = timestamp
					local bodyEffects = character:FindFirstChild("BodyEffects")
					self.armor = bodyEffects and bodyEffects:FindFirstChild("Armor")
				end
			end
			return true
		end
		self._armorCheckedAt = now()
		self.character = character
		self.humanoid = character and character:FindFirstChildOfClass("Humanoid")
		self.rootPart = character and (character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart or character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso"))
		local bodyEffects = character and character:FindFirstChild("BodyEffects")
		self.armor = bodyEffects and bodyEffects:FindFirstChild("Armor")
		return self.humanoid ~= nil and self.rootPart ~= nil
	end
	Nameplate.place = function(self, x, y, width, height)
		local container = self._container
		if x ~= self._x or y ~= self._y then
			self._x = x
			self._y = y
			container.Position = fromOffset(x, y)
		end
		if width ~= self._width or height ~= self._height then
			self._width = width
			self._height = height
			container.Size = fromOffset(width, height)
		end
	end
	Nameplate.hideName = function(self)
		if self._labelVisible then
			self._labelVisible = false
			self._label.Visible = false
		end
	end
	Nameplate.showName = function(self, textSize, color)
		local label = self._label
		local floored = math.floor(textSize)
		if floored ~= self._textSize then
			self._textSize = floored
			label.TextSize = floored
			label.Size = fromOffset(200, floored + 2)
		end
		if color ~= self._color then
			self._color = color
			label.TextColor3 = color
		end
		if not self._labelVisible then
			self._labelVisible = true
			label.Visible = true
		end
	end
	Nameplate.hide = function(self)
		Nameplate.hideName(self)
		self.health:hide()
		self.armorBar:hide()
	end
	Nameplate.Destroy = function(self)
		self._container:Destroy()
	end
	return Nameplate
end)
glory.U = function()
	local createInstance = glory.B().createInstance
	local newUDim2 = UDim2.new
	local fromOffset = UDim2.fromOffset
	local newVector2 = Vector2.new
	local black = Color3.new(0, 0, 0)
	local white = Color3.new(1, 1, 1)
	local zero = newVector2(0, 0)
	local halfTop = newVector2(0.5, 0)
	local Bar = {}
	Bar.gap = 2
	Bar.bottomStep = 4
	Bar.__index = Bar
	Bar.new = function(parent)
		local outline = createInstance("Frame", { BackgroundColor3 = black, BorderSizePixel = 0, Visible = false }, parent)
		return setmetatable({
			_outline = outline,
			_fill = createInstance("Frame", { BackgroundColor3 = white, BorderSizePixel = 0 }, outline),
			_visible = false,
			_side = nil,
			_index = -1,
			_length = -1,
			_bottomOffset = -1,
			_fraction = -1,
		}, Bar)
	end
	Bar.hide = function(self)
		if self._visible then
			self._visible = false
			self._outline.Visible = false
		end
	end
	Bar.show = function(self, side, index, width, fraction, gradient, bottomOffset, textWidth)
		local notBottom = side ~= "Bottom"
		local length
		if notBottom then
			length = 0
		elseif textWidth then
			if textWidth > 0 then
				length = math.floor(textWidth)
			elseif width >= 24 then
				length = 0
			else
				length = 24
			end
		elseif width >= 24 then
			length = 0
		else
			length = 24
		end
		local flooredOffset = math.floor(bottomOffset)
		if side ~= self._side or index ~= self._index or length ~= self._length or flooredOffset ~= self._bottomOffset then
			local outline = self._outline
			self._side = side
			self._index = index
			self._length = length
			self._bottomOffset = flooredOffset
			if side ~= "Bottom" then
				outline.AnchorPoint = zero
				outline.Position = if side == "Right" then newUDim2(1, 2 + index * 4, 0, -1) else newUDim2(0, -(5 + index * 4), 0, -1)
				outline.Size = newUDim2(0, 3, 1, 2)
			else
				outline.AnchorPoint = halfTop
				outline.Position = newUDim2(0.5, 0, 1, 2 + flooredOffset + index * Bar.bottomStep)
				outline.Size = if length > 0 then fromOffset(length + 2, 3) else newUDim2(1, 2, 0, 3)
			end
			if self._side == nil or self._side == "Bottom" ~= not (side ~= "Bottom") then
				self._fraction = -1
			end
		end
		if fraction ~= self._fraction then
			self._fraction = fraction
			local fill = self._fill
			if side ~= "Bottom" then
				fill.Position = newUDim2(0, 1, 1 - fraction, 2 * fraction - 1)
				fill.Size = newUDim2(0, 1, fraction, -2 * fraction)
			else
				fill.Position = fromOffset(1, 1)
				fill.Size = newUDim2(fraction, -2 * fraction, 0, 1)
			end
			local baseColor = gradient and gradient[1] or white
			fill.BackgroundColor3 = (gradient and gradient[2] or baseColor):Lerp(baseColor, fraction)
		end
		if not self._visible then
			self._visible = true
			self._outline.Visible = true
		end
	end
	return Bar
end
glory.ab = function()
	local mod_z = glory.z()
	local mod_X = glory.X()
	local mod_e = glory.e()
	local mod_Y = glory.Y()
	local mod_P = glory.P()
	local mod__ = glory._
	local mod_Z = glory.Z()
	local mod_d = glory.d()
	local mod_aa = glory.aa()
	local runService = mod_d.get("RunService")
	local newVector3 = Vector3.new
	local Prediction = {}
	Prediction._roots = setmetatable({}, { __mode = "k" })
	local roots = Prediction._roots
	local others = mod_P.others
	local track = mod_aa.track
	local findRoot = function(character)
		local cached = roots[character]
		if cached and cached.Parent == character then
			return cached
		end
		local root = character:FindFirstChild("HumanoidRootPart")
		if root and root:IsA("BasePart") then
			roots[character] = root
			return root
		end
		roots[character] = nil
		return nil
	end
	local trackOtherPlayers = function()
		for index = 1, #others do
			local character = others[index].Character
			local root = character and findRoot(character)
			if root then
				track(root, root.Position)
			end
		end
	end
	Prediction.solve = function(character, targetPoint, travelTime, extra)
		if travelTime ~= travelTime or travelTime <= 0 or travelTime == math.huge then
			return targetPoint
		end
		local root = character:FindFirstChild("HumanoidRootPart")
		if not root then
			return targetPoint
		end
		local velocity, quality, delay, error, _, hasArc = mod_aa.estimate(root)
		if not velocity then
			return targetPoint
		end
		local speed = velocity.Magnitude
		if speed < mod_aa.minSpeed or speed > mod_aa.maxSpeed or error > 3 + speed * 0.01 or quality < 0.3 then
			return targetPoint
		end
		local leadTime = travelTime + math.clamp(delay, 0, 0.25)
		local projected = mod_X.project(velocity, hasArc, leadTime)
		if projected.X ~= projected.X or projected.Y ~= projected.Y or projected.Z ~= projected.Z then
			return targetPoint
		end
		local distance = projected.Magnitude
		local offset = if distance > 120 then projected * (120 / distance) else projected
		local result = targetPoint + offset
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		local arcFlag = if hasArc then 1 else 0
		mod__.record(character, root, humanoid, extra, velocity, error, leadTime, travelTime, quality, arcFlag, 1, offset.Magnitude, targetPoint, result, mod_aa.tracks[root])
		return result
	end
	Prediction.apply = function(targetPoint, character, extra)
		local travelTime = math.min(4, 0.05 + mod_Y.roundTripTime() + mod_Y.frameAverage * 0.5)
		if travelTime ~= travelTime or travelTime <= 0 then
			return targetPoint
		end
		return Prediction.solve(character, targetPoint, travelTime, extra)
	end
	Prediction.lead = function(targetPoint, character, extra)
		return nil
	end
	Prediction.watch = function(character)
		local root = character:FindFirstChild("HumanoidRootPart")
		if root and root:IsA("BasePart") then
			mod_aa.track(root, root.Position)
		end
	end
	Prediction.start = function(maid)
	end
	return Prediction
end
glory.X = function()
	local rotate = function(vector, axis, angle)
		local cosAngle, sinAngle = math.cos(angle), math.sin(angle)
		return vector * cosAngle + axis:Cross(vector) * sinAngle + axis * axis:Dot(vector) * (1 - cosAngle)
	end
	local fitArc = function(earlier, middle, later)
		local toMiddle, toLater = middle[2] - earlier[2], later[2] - earlier[2]
		local normal = toMiddle:Cross(toLater)
		local normalLengthSq = normal:Dot(normal)
		if normalLengthSq < 1e-8 or toMiddle.Magnitude < 0.05 or toLater.Magnitude < 0.0001 then
			return nil
		end
		local center = earlier[2] + (toLater:Cross(normal) * toMiddle:Dot(toMiddle) + normal:Cross(toMiddle) * toLater:Dot(toLater)) / (2 * normalLengthSq)
		local axis = normal / math.sqrt(normalLengthSq)
		local toCenterEarlier, toCenterMiddle, toCenterLater = earlier[2] - center, middle[2] - center, later[2] - center
		local dtEarlier, dtLater = middle[1] - earlier[1], later[1] - middle[1]
		if dtEarlier <= 0 or dtLater <= 0 then
			return nil
		end
		local angleEarlier = math.atan2(axis:Dot(toCenterEarlier:Cross(toCenterMiddle)), toCenterEarlier:Dot(toCenterMiddle))
		local angleLater = math.atan2(axis:Dot(toCenterMiddle:Cross(toCenterLater)), toCenterMiddle:Dot(toCenterLater))
		if angleEarlier < 0.01 or angleLater < 0.01 or angleEarlier > 1.2 or angleLater > 1.2 then
			return nil
		end
		local omegaEarlier, omegaLater = angleEarlier / dtEarlier, angleLater / dtLater
		if math.abs(omegaEarlier - omegaLater) > 0.15 * math.max(omegaEarlier, omegaLater) then
			return nil
		end
		local omega = (angleEarlier + angleLater) / (dtEarlier + dtLater)
		if omega ~= omega or omega * toCenterLater.Magnitude > 6000 then
			return nil
		end
		return { center = center, axis = axis, omega = omega, radial = toCenterLater }
	end
	return {
		fit = function(history)
			local count = #history
			local newest = history[count]
			if history.arcAt ~= newest[1] then
				history.arcAt = newest[1]
				history.arc = nil
				local picked = history.Picked
				if picked then
					table.clear(picked)
				else
					picked = table.create(5)
					history.Picked = picked
				end
				for index = count, 1, -1 do
					local sample = history[index]
					if #picked == 0 or picked[#picked][1] - sample[1] >= 0.025 then
						picked[#picked + 1] = sample
						if #picked == 5 then
							break
						end
					end
				end
				if #picked < 5 then
					return nil
				end
				local newerFit = fitArc(picked[5], picked[4], picked[3])
				if not newerFit then
					return nil
				end
				local slope = (picked[3][2] - picked[4][2]) / (picked[3][1] - picked[4][1])
				local residual, linearResidual = 0, 0
				for index = 2, 1, -1 do
					local sample = picked[index]
					local dt = sample[1] - picked[3][1]
					local predicted = newerFit.center + rotate(newerFit.radial, newerFit.axis, newerFit.omega * dt)
					residual = math.max(residual, (sample[2] - predicted).Magnitude)
					linearResidual = math.max(linearResidual, (sample[2] - picked[3][2] - slope * dt).Magnitude)
				end
				if linearResidual < 0.15 or residual > 0.5 * linearResidual or residual > 1 then
					return nil
				end
				local olderFit = fitArc(picked[3], picked[2], picked[1])
				if not olderFit or olderFit.axis:Dot(newerFit.axis) < 0.98 or math.abs(olderFit.omega - newerFit.omega) > 0.25 * newerFit.omega then
					return nil
				end
				history.arc = { centerOffset = olderFit.center - newest[2], axis = olderFit.axis, omega = olderFit.omega }
			end
			return history.arc
		end,
		project = function(velocity, arc, time)
			if arc and time >= 0 and time <= 0.65 then
				local centerOffset, offset = arc.centerOffset, rotate(-arc.centerOffset, arc.axis, arc.omega * time)
				return centerOffset + offset
			end
			return velocity * time
		end,
	}
end
glory.Y = LPH_NO_VIRTUALIZE(function()
	local mod_d = glory.d()
	local localPlayer = mod_d.get("Players").LocalPlayer
	local now = os.clock
	local M = {}
	M.frameTime = 0.016666666666666666
	M.frameAverage = 0.016666666666666666
	M.pingAverage = nil
	M.pingDeviation = nil
	M.roundTrip = nil
	M._roundTripRead = 0
	M._dataPingItem = nil
	local function dataPingItem()
		local item = M._dataPingItem
		if not item then
			local ok, result = pcall(function()
				return mod_d.get("Stats").Network.ServerStatsItem["Data Ping"]
			end)
			item = ok and result or nil
			M._dataPingItem = item
		end
		return item
	end
	M.step = function(dt)
		local frameTime
		if dt ~= dt or dt <= 0 or dt > 0.5 then
			frameTime = M.frameAverage
		else
			frameTime = dt
		end
		M.frameTime = frameTime
		local alpha = 1 - math.exp(-frameTime / 0.2)
		local ok, ping = pcall(localPlayer.GetNetworkPing, localPlayer)
		local rawPing = (ok and type(ping) == "number") and ping or 0
		local sample
		if rawPing ~= rawPing or rawPing < 0 or rawPing > 2 then
			sample = M.pingAverage or 0
		else
			sample = rawPing
		end
		local average = M.pingAverage
		if average then
			local diff = math.abs(sample - average)
			local deviation = M.pingDeviation
			if deviation then
				M.pingDeviation = deviation + (diff - deviation) * alpha * 0.4
			else
				M.pingDeviation = diff
			end
			M.pingAverage = average + (sample - average) * alpha
		else
			M.pingAverage = sample
			M.pingDeviation = 0
		end
		M.frameAverage = M.frameAverage + (frameTime - M.frameAverage) * alpha
		local time = now()
		if time - M._roundTripRead >= 0.25 then
			M._roundTripRead = time
			local item = dataPingItem()
			local readOk, value = false
			if item then
				readOk, value = pcall(item.GetValue, item)
			end
			local roundTrip
			if readOk and type(value) == "number" and value == value then
				roundTrip = value / 1000
			else
				roundTrip = M.pingAverage or 0.1
			end
			M.roundTrip = math.clamp(roundTrip, 0, 1)
		end
	end
	M.get = function()
		if not M.pingAverage then
			M.step(M.frameTime)
		end
		return M.pingAverage, M.frameAverage
	end
	M.roundTripTime = function()
		if not M.roundTrip then
			M.step(M.frameTime)
		end
		return M.roundTrip or 0.1
	end
	return M
end)
glory._ = function()
	return {}
end
glory.Z = function()
	local mod_Y = glory.Y()
	local localPlayer = glory.d().get("Players").LocalPlayer
	local now = os.clock
	local rewindSteps = { 0, 1.5, 3, 4.5, 5.5 }
	local state = {}
	state.lastShift = 0
	state.lastReason = "none"
	state._history = { head = 0, count = 0, root = nil }
	state._sweepIndex = 0
	local history = state._history
	state.record = function()
		local character = localPlayer.Character
		local rootPart = character and character:FindFirstChild("HumanoidRootPart")
		if not rootPart then
			history.root = nil
			history.head = 0
			history.count = 0
			return
		end
		local timestamp, position, newest = now(), rootPart.Position, history[history.head]
		if history.root ~= rootPart or history.count == 0 or not newest then
			history.root = rootPart
			history.head = 0
			history.count = 0
		else
			local age = timestamp - newest.t
			if age < 0 then
				history.head = 0
				history.count = 0
			elseif age > 0.25 then
				history.head = 0
				history.count = 0
			elseif (position - newest.pos).Magnitude > math.max(30, 20000 * age) then
				history.head = 0
				history.count = 0
			elseif age < 0.004166666666666667 then
				return
			end
		end
		history.head = history.head % 128 + 1
		local entry = history[history.head] or {}
		entry.t = timestamp
		entry.pos = position
		history[history.head] = entry
		history.count = math.min(history.count + 1, 128)
	end
	local positionAt = function(time)
		local lastOffset = history.count - 1
		local newer = nil
		for offset = 0, lastOffset, 1 do
			local entry = history[(history.head - 1 - offset) % 128 + 1]
			if entry.t <= time then
				if newer then
					return entry.pos:Lerp(newer.pos, (time - entry.t) / (newer.t - entry.t))
				end
				return if entry.t == time then entry.pos else nil
			end
			newer = entry
		end
		return nil
	end
	local clipToSphere = function(from, to, center, radius)
		local offset = from - center
		local outside = offset:Dot(offset) - radius * radius
		if outside <= 0 then
			return from
		end
		local direction = to - from
		local lengthSq, projection = direction:Dot(direction), offset:Dot(direction)
		local discriminant = projection * projection - lengthSq * outside
		if lengthSq < 1e-6 or discriminant < 0 then
			return nil
		end
		local t = (-projection - math.sqrt(discriminant)) / lengthSq
		return if t >= 0 then if t <= 1 then from + direction * t else nil else nil
	end
	state.serverOrigin = function(origin, target, character, range, blocked)
		state.lastShift = 0
		state.lastReason = "none"
		local rootPart = history.root
		if not character or not target or not rootPart or not rootPart.Parent or history.count < 2 then
			state.lastReason = "no-history"
			return origin
		end
		local roundTrip, velocity = math.clamp(mod_Y.roundTripTime(), 0, 0.45), rootPart.AssemblyLinearVelocity.Magnitude
		if velocity > 600 then
			local step = math.clamp(8 / velocity, 0.001, 0.01)
			state._sweepIndex = state._sweepIndex % 21 + 1
			local sweepIndex = state._sweepIndex - 1
			local direction = if sweepIndex % 2 == 1 then 1 else -1
			roundTrip = math.clamp(roundTrip + math.ceil(sweepIndex / 2) * step * direction, 0, 0.45)
		end
		local rewound = positionAt(now() - roundTrip)
		if not rewound then
			state.lastReason = "no-history"
			return origin
		end
		local delta = rewound - rootPart.Position
		local distance, radius = delta.Magnitude, rootPart.Size.Magnitude * 0.5
		if distance <= radius then
			state.lastReason = "not-moving"
			return origin
		end
		local candidate = origin + delta * (1 - radius / distance)
		if range then
			candidate = clipToSphere(candidate, origin, target, range - 1)
			if not candidate then
				state.lastReason = "out-of-range"
				return origin
			end
		end
		local correction = origin - candidate
		local magnitude, result = correction.Magnitude, nil
		for _, step in rewindSteps do
			local point = if step > 0 then if magnitude > 0.001 then candidate + correction.Unit * math.min(step, magnitude) else candidate else candidate
			if (if range then (target - point).Magnitude <= range + 0.5 else not range) and not blocked(origin, character, point) and not blocked(point, character, target) then
				result = point
				break
			end
			if step >= magnitude then
				break
			end
		end
		if not result then
			state.lastReason = "blocked"
			return origin
		end
		state.lastShift = (result - origin).Magnitude
		state.lastReason = "rewound"
		return result
	end
	return state
end
glory.aa = function()
	local mod_X = glory.X()
	local now = os.clock
	local ZERO = Vector3.new(0, 0, 0)
	local M = {}
	M.maxSpeed = 6000
	M.minSpeed = 3
	M.tracks = setmetatable({}, { __mode = "k" })
	local tracks = M.tracks
	local function reset(track, time, position)
		local gaps = track.gaps or {}
		local picked = track.Picked
		if picked then
			table.clear(picked)
		end
		table.clear(track)
		track.gaps = gaps
		track.Picked = picked
		track[1] = { time, position }
		track.seen = time
		track.cadence = 0.05
		track.arc = nil
		track.arcAt = nil
	end
	M.track = function(part, position)
		local time, track = now(), tracks[part]
		if not track then
			track = {}
			tracks[part] = track
			reset(track, time, position)
			return track
		end
		local seen = track.seen or time
		if time - seen > 0.45 then
			reset(track, time, position)
		else
			track.seen = time
			local count = #track
			local last = track[count]
			local distance = (position - last[2]).Magnitude
			if distance > math.max(30, 6000 * math.max(0, time - last[1])) then
				reset(track, time, position)
				return track
			end
			if distance <= 0.01 or time <= last[1] then
				return track
			end
			if time - last[1] > math.clamp((track.cadence or 0.05) * 3, 0.15, 0.3) then
				reset(track, seen, last[2])
				track.seen = time
				count = 1
			end
			if count >= 48 then
				local oldest = table.remove(track, 1)
				oldest[1] = time
				oldest[2] = position
				track[count] = oldest
			else
				count = count + 1
				track[count] = { time, position }
			end
			local gaps = track.gaps
			table.clear(gaps)
			for i = count, math.max(2, count - 7), -1 do
				gaps[#gaps + 1] = track[i][1] - track[i - 1][1]
			end
			if #gaps > 0 then
				table.sort(gaps)
				track.cadence = gaps[math.ceil(#gaps / 2)]
			end
		end
		return track
	end
	local function fitLine(history, window)
		local count = #history
		local last = history[count]
		local baseTime, basePosition = last[1], last[2]
		local samples, sumT, sumTT = 0, 0, 0
		local sumD, sumTD = ZERO, ZERO
		for i = count, 1, -1 do
			local point = history[i]
			local dt = point[1] - baseTime
			if -dt > window then
				break
			end
			local dd = point[2] - basePosition
			samples = samples + 1
			sumT = sumT + dt
			sumTT = sumTT + dt * dt
			sumD = sumD + dd
			sumTD = sumTD + dd * dt
		end
		local denom = samples * sumTT - sumT * sumT
		if samples < 2 or denom < 1e-7 then
			return nil, 0
		end
		local slope = (sumTD * samples - sumD * sumT) / denom
		local intercept = (sumD - slope * sumT) / samples
		local maxError = 0
		for i = count, 1, -1 do
			local point = history[i]
			local dt = point[1] - baseTime
			if -dt > window then
				break
			end
			local error = (point[2] - basePosition - intercept - slope * dt).Magnitude
			if error > maxError then
				maxError = error
			end
		end
		return slope, maxError
	end
	M.estimate = function(part)
		local track = M.track(part, part.Position)
		local count = #track
		local last, time = track[count], now()
		local age = math.max(0, time - last[1])
		local cadence = track.cadence or 0.05
		if age > (if count < 4 then 0.15 else math.clamp(cadence * 1.5, 0.04, 0.15)) then
			return ZERO, 1, 0, 0, 0, nil
		end
		if count < 4 or last[1] - track[1][1] < 0.025 then
			return nil, 0, 0, 0, 0, nil
		end
		local window = math.max(0.045, last[1] - track[count - 2][1] + 0.00001)
		local velocity, residual = fitLine(track, window)
		local longVelocity = fitLine(track, math.max(0.12, window))
		if not velocity or not longVelocity then
			return nil, 0, 0, 0, 0, nil
		end
		local speed = velocity.Magnitude
		if speed > 6000 then
			reset(track, time, part.Position)
			return nil, 0, 0, 0, 0, nil
		end
		if speed < 3 then
			return ZERO, 1, 0, residual, 0, nil
		end
		local longSpeed = longVelocity.Magnitude
		local alignment = if longSpeed > 3 then velocity:Dot(longVelocity) / (speed * longSpeed) else 1
		local confidence, trusted
		if alignment < 0.5 then
			confidence = 0.35
		elseif speed < longSpeed * 0.6 then
			confidence = 0.5
		else
			confidence, trusted = 1, true
			if longSpeed > 3 then
				confidence = math.clamp(1 - (velocity - longVelocity).Magnitude / math.max(speed, longSpeed), 0.2, 1)
				trusted = confidence >= 0.5
			end
		end
		local assemblyVelocity = part.AssemblyLinearVelocity
		local assemblySpeed = assemblyVelocity.Magnitude
		local result = velocity
		if trusted and assemblySpeed > 3 and assemblySpeed < 6000 then
			local ratio = assemblySpeed / speed
			if assemblyVelocity:Dot(velocity) / (assemblySpeed * speed) > 0.9 and ratio >= 0.75 and ratio <= 1.25 then
				result = velocity:Lerp(assemblyVelocity, 0.25)
			end
		end
		return result, confidence, age, residual, (result - longVelocity).Magnitude, mod_X.fit(track)
	end
	return M
end
glory.ac = function()
	local mod_B = glory.B()
	local mod_C = glory.C()
	local mod_d = glory.d()
	local mod_J = glory.J()
	local httpService = mod_d.get("HttpService")
	local userInputService = mod_d.get("UserInputService")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local matches = mod_C.matches
	local destroy = game.Destroy
	local M = {}
	M._sorting = false
	M._thread = nil
	local function setParent(instance, parent)
		instance.Parent = parent
	end
	local function safeSetParent(instance, parent)
		return (pcall(setParent, instance, parent))
	end
	local function getSorterState()
		local glory = shared.glory
		if not glory then
			return nil, nil
		end
		local sorter = glory.Character
		local keybinds = glory.Keybinds
		if sorter then
			sorter = sorter["Inventory Sorter"]
		end
		if not keybinds then
			return sorter, keybinds
		end
		local other = keybinds.Other
		if other then
			return sorter, other
		end
		return sorter, keybinds.Character
	end
	local function takeToolByName(tools, name)
		for index, tool in tools do
			if tool.Name == name then
				table.remove(tools, index)
				return tool
			end
		end
		for index, tool in tools do
			if mod_J.matches(tool.Name, name) then
				table.remove(tools, index)
				return tool
			end
		end
		return nil
	end
	local function createPlaceholder()
		return mod_B.createInstance("Tool", { RandomizedName = true, RequiresHandle = false, CanBeDropped = false })
	end
	local function getToolCategory(tool)
		if not tool:FindFirstChild("Eat") then
			if tool:FindFirstChild("Drink") then
				return "FOOD"
			end
			if tool.Name ~= "[Lettuce]" then
				return tool.Name
			end
		end
		return "FOOD"
	end
	local function getHotbar()
		local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
		if playerGui then
			playerGui = playerGui:FindFirstChild("BackpackUI")
			if playerGui then
				playerGui = playerGui:FindFirstChild("Backpack")
				if playerGui then
					return playerGui:FindFirstChild("Hotbar")
				end
			end
		end
		return playerGui
	end
	local function getHotbarSlots(hotbar)
		if hotbar then
			local count = 0
			for _, child in hotbar:GetChildren() do
				if tonumber(child.Name) then
					count = count + 1
				end
			end
			if 0 < count then
				return math.min(count, 10)
			end
		end
		return 10
	end
	local function writeHotbarLayout(items, count)
		local layout = {}
		for index = 1, count do
			local tool = items[index]
			if tool then
				layout[tostring(index)] = getToolCategory(tool)
			end
		end
		local ok, encoded = pcall(httpService.JSONEncode, httpService, layout)
		if not ok then
			return
		end
		if localPlayer:GetAttribute("HotbarLayout") ~= encoded then
			localPlayer:SetAttribute("HotbarLayout", encoded)
		end
	end
	local function clearPlaceholders(placeholders)
		for _, placeholder in placeholders do
			pcall(destroy, placeholder)
		end
		table.clear(placeholders)
		M._sorting = false
		M._thread = nil
	end
	local function performSort(order)
		local backpack = localPlayer:FindFirstChildOfClass("Backpack")
		local character = localPlayer.Character
		local humanoid = character and character:FindFirstChildOfClass("Humanoid")
		local placeholders = {}
		if backpack then
			local slotCount = getHotbarSlots(getHotbar())
			local equippedTool = character and character:FindFirstChildOfClass("Tool")
			if equippedTool and humanoid then
				humanoid:UnequipTools()
			end
			local available = {}
			local slots = table.create(slotCount)
			for _, child in backpack:GetChildren() do
				if child:IsA("Tool") and safeSetParent(child, nil) then
					available[#available + 1] = child
				end
			end
			for index = 1, slotCount do
				local name = order[index]
				if type(name) == "string" and name ~= "" then
					local tool = takeToolByName(available, name)
					if tool then
						slots[index] = tool
					end
				end
			end
			for index = 1, slotCount do
				if not slots[index] and #available > 0 and order[index] == "" then
					slots[index] = table.remove(available, 1)
				end
			end
			writeHotbarLayout(slots, slotCount)
			task.wait()
			local targetBackpack = localPlayer:FindFirstChildOfClass("Backpack") or backpack
			for index = 1, slotCount do
				local tool = slots[index]
				if tool then
					safeSetParent(tool, targetBackpack)
				else
					local placeholder = createPlaceholder()
					placeholders[#placeholders + 1] = placeholder
					safeSetParent(placeholder, targetBackpack)
				end
			end
			for _, tool in available do
				safeSetParent(tool, targetBackpack)
			end
			if equippedTool and humanoid and humanoid.Parent and equippedTool.Parent == targetBackpack then
				humanoid:EquipTool(equippedTool)
			end
			task.delay(0.05, clearPlaceholders, placeholders)
		else
			clearPlaceholders(placeholders)
		end
	end
	M.sort = function(order)
		if M._sorting then
			return
		end
		if type(order) == "table" then
			M._sorting = true
			M._thread = task.spawn(function()
				if not pcall(performSort, order) then
					M._sorting = false
					M._thread = nil
				end
			end)
		end
	end
	local function onInputBegan(input, gameProcessed)
		local sorter, keybindTarget = getSorterState()
		if gameProcessed then
			return
		end
		if not sorter then
			return
		end
		if not sorter.Enabled then
			return
		end
		if keybindTarget and matches(input, keybindTarget["Inventory Sorter"]) then
			M.sort(sorter.Order)
		end
	end
	M.start = function(maid)
		maid:GiveTask(userInputService.InputBegan:Connect(onInputBegan))
		maid:GiveTask(function()
			local thread = M._thread
			if thread and coroutine.status(thread) == "suspended" then
				pcall(task.cancel, thread)
			end
			M._sorting = false
			M._thread = nil
		end)
	end
	return M
end
glory.ad = function()
	local mod_z = glory.z()
	local mod_f = glory.f()
	local mod_d = glory.d()
	local mod_E = glory.E()
	local runService = mod_d.get("RunService")
	local M = {}
	M._humanoid = nil
	M._connection = nil
	M._power = 0
	local function noJumpCooldownEnabled()
		local glory = shared.glory
		local character = glory and glory.Character
		local misc = character and character.Misc
		return misc ~= nil and misc["No Jump Cooldown"] == true
	end
	local function disconnect()
		local connection = M._connection
		if connection then
			connection:Disconnect()
			M._connection = nil
		end
		M._humanoid = nil
	end
	local function onJumpPowerChanged(humanoid)
		local jumpPower = humanoid.JumpPower
		if jumpPower > 0 then
			M._power = jumpPower
			return
		end
		local parent = humanoid.Parent
		if noJumpCooldownEnabled() and M._power > 0 and parent and humanoid.Health > 0 and not mod_f.isKnocked(parent) then
			humanoid.JumpPower = M._power
		end
	end
	local function bindHumanoid(humanoid)
		disconnect()
		M._humanoid = humanoid
		M._power = humanoid.JumpPower
		M._connection = humanoid:GetPropertyChangedSignal("JumpPower"):Connect(function()
			onJumpPowerChanged(humanoid)
		end)
	end
	local function update()
		local _, humanoid = mod_E.humanoid()
		if not humanoid then
			return
		end
		if humanoid ~= M._humanoid then
			bindHumanoid(humanoid)
		end
		onJumpPowerChanged(humanoid)
	end
	M.start = function(maid)
		maid:GiveTask(runService.Heartbeat:Connect(mod_z.wrap("Jump Cooldown", update)))
		maid:GiveTask(disconnect)
	end
	return M
end
glory.ae = function()
	local mod_z = glory.z()
	local mod_C = glory.C()
	local mod_i = glory.i()
	local mod_d = glory.d()
	local mod_E = glory.E()
	local runService = mod_d.get("RunService")
	local userInputService = mod_d.get("UserInputService")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local matches = mod_C.matches
	local M = {}
	M.active = false
	M._characterMaid = mod_i.new()
	M._humanoid = nil
	M._property = "JumpPower"
	M._base = 0
	M._applied = 0
	M._written = {}
	local written = M._written
	local function getJumpPowerSettings()
		local glory = shared.glory
		local character = glory and glory.Character
		local keybinds = glory and glory.Keybinds
		return character and character["Jump Power"], keybinds and keybinds.Character
	end
	local function nearlyEqual(a, b)
		return math.abs(a - b) <= 0.001
	end
	local function applyJumpPower()
		local humanoid = M._humanoid
		if not humanoid or not humanoid.Parent then
			return
		end
		local property = M._property
		local current = humanoid[property]
		if current <= 0 then
			return
		end
		local setting, base = getJumpPowerSettings(), M._base
		local target
		if setting then
			if setting.Enabled then
				if M.active then
					local value = setting.Value
					local isNormalMode = mod_E.option(setting, "Mode") == "Normal"
					if type(value) == "number" then
						target = if isNormalMode then value else base * value
					elseif type(value) == "table" then
						local character = humanoid.Parent
						target = if isNormalMode then mod_E.multiplier(value, character, humanoid, base) else base * mod_E.multiplier(value, character, humanoid)
					else
						target = base
					end
				else
					target = base
				end
			else
				target = base
			end
		else
			target = base
		end
		M._applied = target
		if target ~= base then
			written[target] = true
		end
		if not nearlyEqual(current, target) then
			humanoid[property] = target
		end
	end
	local function onPropertyChanged()
		local humanoid = M._humanoid
		if not humanoid then
			return
		end
		local current = humanoid[M._property]
		if current <= 0 or nearlyEqual(current, M._applied) or written[current] then
			return
		end
		M._base = current
		applyJumpPower()
	end
	local function onCharacterAdded(character)
		if func_f210(253) <= 7599 then
			local maid = M._characterMaid
			maid:DoCleaning()
			M._humanoid = nil
			maid:GiveTask(task.spawn(function()
				local humanoid = character:WaitForChild("Humanoid", 15)
				if not humanoid then
					return
				end
				if not humanoid:IsA("Humanoid") then
					return
				end
				if not character.Parent then
					return
				end
				local property = if humanoid.UseJumpPower then "JumpPower" else "JumpHeight"
				local current = humanoid[property]
				M._humanoid = humanoid
				M._property = property
				M._base = current
				M._applied = current
				table.clear(written)
				maid:GiveTask(humanoid:GetPropertyChangedSignal(property):Connect(onPropertyChanged))
				applyJumpPower()
			end))
			maid:GiveTask(character.AncestryChanged:Connect(function()
				if character.Parent then
					return
				end
				maid:DoCleaning()
				M._humanoid = nil
			end))
		else
			while true do
			end
		end
	end
	local function restoreJumpPower()
		local humanoid = M._humanoid
		if humanoid and humanoid.Parent then
			local property = M._property
			local current = humanoid[property]
			if 0 < current and nearlyEqual(current, M._applied) and not nearlyEqual(current, M._base) then
				humanoid[property] = M._base
			end
		end
		M._humanoid = nil
	end
	local function onInputBegan(input, gameProcessed)
		local setting, keybind = getJumpPowerSettings()
		if gameProcessed then
			return
		end
		if not setting then
			return
		end
		if not setting.Enabled then
			return
		end
		if not keybind then
			return
		end
		if matches(input, keybind["Jump Power"]) then
			M.active = mod_E.option(setting, "Activation") == "Hold" or not M.active
			applyJumpPower()
		end
	end
	local function onInputEnded(input)
		local setting, keybind = getJumpPowerSettings()
		if setting and keybind and mod_E.option(setting, "Activation") == "Hold" and matches(input, keybind["Jump Power"]) then
			M.active = false
			applyJumpPower()
		end
	end
	M.start = function(maid)
		maid:GiveTask(userInputService.InputBegan:Connect(onInputBegan))
		maid:GiveTask(userInputService.InputEnded:Connect(onInputEnded))
		maid:GiveTask(localPlayer.CharacterAdded:Connect(onCharacterAdded))
		maid:GiveTask(runService.Heartbeat:Connect(mod_z.wrap("Jump Power", applyJumpPower)))
		if localPlayer.Character then
			onCharacterAdded(localPlayer.Character)
		end
		maid:GiveTask(function()
			M.active = false
			restoreJumpPower()
			M._characterMaid:DoCleaning()
		end)
	end
	return M
end
glory.ap = LPH_NO_VIRTUALIZE(function()
	local mod_z = glory.z()
	local mod_B = glory.B()
	local mod_C = glory.C()
	local mod_ao = glory.ao()
	local mod_d = glory.d()
	local runService = mod_d.get("RunService")
	local userInputService = mod_d.get("UserInputService")
	local workspace = mod_d.get("Workspace")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local matches = mod_C.matches
	local createInstance = mod_B.createInstance
	local newUDim2 = UDim2.new
	local black = Color3.new(0, 0, 0)
	local defaultConfig = {}
	local textColor = Color3.fromRGB(180, 180, 180)
	local accentColor = Color3.fromRGB(180, 140, 255)
	local enabledColor = Color3.fromRGB(255, 255, 255)
	local disabledColor = Color3.fromRGB(100, 100, 100)
	local brandColor = Color3.fromRGB(255, 255, 255)
	local M = {}
	M.toggled = true
	M._screenGui = nil
	M._side = nil
	M._stack = nil
	M._brand = nil
	M._note = nil
	M._labels = {}
	M._active = {}
	M._detail = {}
	M._lines = {}
	M._dirty = true
	M._last = {}
	local active = M._active
	local detail = M._detail
	local lines = M._lines
	local last = M._last
	local function getVisualsSettings()
		local glory = shared.glory
		local visuals = glory and glory.Visuals
		local keybinds = glory and glory.Keybinds
		return visuals and visuals.Overlay, keybinds and keybinds.Visuals
	end
	local function toHex(color)
		if not color then
			return "#FFFFFF"
		end
		local red = math.floor(color.R * 255)
		local green = math.floor(color.G * 255)
		local blue = color.B
		local blueIndex = LPH_RUNTIME[109](math.floor(blue * 255))
		return string.format("#%02X%02X%02X", red, green, LPH_RUNTIME:qB(blueIndex))
	end
	local function setText(label, text)
		if label.Text ~= text then
			label.Text = text
		end
	end
	local function createLabel(layoutOrder)
		local properties = {
			BackgroundTransparency = 1,
			AutomaticSize = Enum.AutomaticSize.XY,
			Size = UDim2.fromOffset(0, 0),
			TextStrokeTransparency = 0,
			TextStrokeColor3 = black,
			TextXAlignment = Enum.TextXAlignment.Center,
			TextYAlignment = Enum.TextYAlignment.Center,
			RichText = true,
			Text = "",
			LayoutOrder = layoutOrder,
		}
		return createInstance("TextLabel", properties, M._stack)
	end
	local function getFontByName(name)
		return Enum.Font[name]
	end
	local function resolveFont(config, bold)
		if bold then
			return Enum.Font.SourceSansBold
		end
		local font = config.Font
		if type(font) == "number" then
			return Enum.Font:GetEnumItems()[font] or Enum.Font.Code
		elseif type(font) == "string" then
			local ok, resolved = pcall(getFontByName, font)
			return if ok then resolved or Enum.Font.Code else Enum.Font.Code
		end
		return Enum.Font.Code
	end
	local function applyTextStyle(label, config, bold)
		local textSize, font = config["Text Size"] or 15, resolveFont(config, bold)
		if label.TextSize ~= textSize then
			label.TextSize = textSize
		end
		if label.Font ~= font then
			label.Font = font
		end
	end
	local function setVisible(gui, visible)
		if gui.Visible ~= visible then
			gui.Visible = visible
		end
	end
	local function setPosition(gui, position)
		if gui.Position ~= position then
			gui.Position = position
		end
	end
	local function markChanged(key, value)
		if last[key] ~= value then
			last[key] = value
			return true
		end
		return false
	end
	local function buildGui()
		local screenGui = createInstance("ScreenGui", {
			RandomizedName = true,
			ResetOnSpawn = false,
			DisplayOrder = 9999,
			IgnoreGuiInset = true,
		})
		local function parentToHui()
			local parent
			if gethui then
				parent = gethui()
			else
				parent = mod_d.get("CoreGui")
			end
			screenGui.Parent = parent
		end
		if not pcall(parentToHui) then
			screenGui.Parent = localPlayer:WaitForChild("PlayerGui")
		end
		M._screenGui = screenGui
		M._side = createInstance("TextLabel", {
			BackgroundTransparency = 1,
			RichText = true,
			TextXAlignment = Enum.TextXAlignment.Right,
			TextYAlignment = Enum.TextYAlignment.Center,
			TextStrokeTransparency = 0,
			TextStrokeColor3 = black,
			AnchorPoint = Vector2.new(1, 0.5),
			AutomaticSize = Enum.AutomaticSize.XY,
			Size = UDim2.fromOffset(0, 0),
		}, screenGui)
		M._stack = createInstance("Frame", {
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(0.5, 1),
			AutomaticSize = Enum.AutomaticSize.XY,
			Size = UDim2.fromOffset(0, 0),
		}, screenGui)
		createInstance("UIListLayout", {
			Padding = UDim.new(0, 2),
			HorizontalAlignment = Enum.HorizontalAlignment.Center,
			VerticalAlignment = Enum.VerticalAlignment.Bottom,
			SortOrder = Enum.SortOrder.LayoutOrder,
		}, M._stack)
		M._brand = createLabel(0)
		M._labels = {}
		for index in mod_ao do
			M._labels[index] = createLabel(index + 1)
		end
		M._note = createLabel(#mod_ao + 2)
		M._dirty = true
	end
	local function render()
		local overlay = getVisualsSettings()
		if (if overlay then not overlay.Enabled else not overlay) or not M.toggled then
			local screenGui = M._screenGui
			if screenGui and screenGui.Enabled then
				screenGui.Enabled = false
			end
			return
		end
		if M._screenGui then
			if not M._screenGui.Parent then
				buildGui()
			end
		else
			buildGui()
		end
		local screenGui, side, stack = M._screenGui, M._side, M._stack
		if not screenGui.Enabled then
			screenGui.Enabled = true
		end
		local display, colors = overlay.Display or defaultConfig, overlay.Colors or defaultConfig
		local position, stacked, showDistance = display.Position, overlay.Style == "Stacked", display.Distance == true
		local activeOnly, x, y, content, dirty = stacked or display["Active Only"] ~= false, math.floor(position and position.X or -20), math.floor(position and position.Y or 0), display.Content, M._dirty
		local changed = markChanged("stacked", stacked) or dirty
		changed = markChanged("activeOnly", activeOnly) or changed
		changed = markChanged("content", content) or changed
		changed = markChanged("brand", display.Brand) or changed
		changed = markChanged("font", display.Font) or changed
		changed = markChanged("size", display["Text Size"]) or changed
		changed = markChanged("text", colors.Text) or changed
		changed = markChanged("accent", colors.Accent) or changed
		changed = markChanged("enabled", colors.Enabled) or changed
		changed = markChanged("disabled", colors.Disabled) or changed
		changed = markChanged("brandColor", colors.Brand) or changed
		for index, entry in mod_ao do
			local isActive, value = false
			if overlay.Style == "Stacked" or not entry.stackOnly then
				local ok, readActive, readValue = pcall(entry.read, showDistance)
				if ok then
					isActive, value = readActive == true, readValue
				end
			end
			if active[index] ~= isActive then
				active[index] = isActive
				detail[index] = value
				changed = true
			elseif detail[index] ~= value then
				active[index] = isActive
				detail[index] = value
				changed = true
			end
		end
		setVisible(side, not stacked)
		setVisible(stack, stacked)
		if overlay.Style == "Stacked" then
			setPosition(stack, newUDim2(0.5, x, 0.88, y))
		else
			local currentCamera = workspace.CurrentCamera
			setPosition(side, newUDim2(1, x, 0, (if currentCamera then math.floor(currentCamera.ViewportSize.Y / 2) else 0) + y))
		end
		if not changed then
			return
		end
		M._dirty = false
		local textHex, accentHex, enabledHex, disabledHex = toHex(colors.Text or textColor), toHex(colors.Accent or accentColor), toHex(colors.Enabled or enabledColor), toHex(colors.Disabled or disabledColor)
		if overlay.Style == "Stacked" then
			local brand, note, hasContent = M._brand, M._note, content ~= nil and content ~= ""
			applyTextStyle(brand, display, true)
			setVisible(brand, true)
			setText(brand, string.format("<font color=\"%s\">%s</font>", toHex(colors.Brand or brandColor), display.Brand or "glory.cc"))
			setVisible(note, hasContent)
			if content ~= nil and content ~= "" then
				applyTextStyle(note, display, true)
				setText(note, string.format("<font color=\"%s\">%s</font>", accentHex, content))
			end
			for index, entry in mod_ao do
				local label = M._labels[index]
				if not label then
					continue
				end
				if not active[index] then
					setVisible(label, false)
					continue
				end
				setVisible(label, true)
				applyTextStyle(label, display, true)
				local labelText, valueText = entry.label, if entry.named then detail[index] or "true" else "true"
				setText(label, string.format("<font color=\"%s\">%s:</font> <font color=\"%s\">%s</font>", textHex, labelText, enabledHex, valueText))
			end
			return
		end
		applyTextStyle(side, display)
		table.clear(lines)
		for index, entry in mod_ao do
			local isActive = active[index]
			if entry.stackOnly or (overlay.Style == "Stacked" or display["Active Only"] ~= false) and not isActive then
				continue
			elseif entry.available then
				if not entry.available() then
					continue
				end
			end
			local valueText, lineIndex, labelText, colorHex = entry.named and detail[index] or (if isActive then "true" else "false"), #lines + 1, entry.label, if isActive then enabledHex else disabledHex
			lines[lineIndex] = string.format("<font color=\"%s\">%s:</font> <font color=\"%s\">%s</font>", textHex, labelText, colorHex, valueText)
		end
		if content and content ~= "" then
			local header, body = string.match(content, "^(%S+)%s*(.*)$")
			if header and body and body ~= "" then
				lines[#lines + 1] = string.format("<font color=\"%s\">%s</font> <font color=\"%s\">%s</font>", accentHex, header, textHex, body)
			else
				lines[#lines + 1] = string.format("<font color=\"%s\">%s</font>", accentHex, content)
			end
		end
		setText(side, table.concat(lines, "\n"))
	end
	local function onInputBegan(input, gameProcessed)
		local overlay, visuals = getVisualsSettings()
		if not gameProcessed and overlay and overlay.Enabled and visuals and matches(input, visuals.Overlay) then
			M.toggled = not M.toggled
		end
	end
	M.start = function(maid)
		maid:GiveTask(userInputService.InputBegan:Connect(onInputBegan))
		maid:GiveTask(runService.RenderStepped:Connect(mod_z.wrap("Overlay", render)))
		maid:GiveTask(function()
			local screenGui = M._screenGui
			if screenGui then
				screenGui:Destroy()
				M._screenGui = nil
			end
		end)
	end
	return M
end)
glory.ao = LPH_NO_VIRTUALIZE(function()
	local mod_S = glory.S()
	local mod_W = glory.W()
	local mod_d = glory.d()
	local mod_af = glory.af()
	local mod_ag = glory.ag()
	local mod_al = glory.al()
	local mod_am = glory.am()
	local mod_ai = glory.ai()
	local mod_an = glory.an()
	local localPlayer = mod_d.get("Players").LocalPlayer
	local function getSetting(...)
		local node = shared.glory
		for index = 1, select("#", ...) do
			node = node and node[select(index, ...)]
		end
		return node
	end
	local function describeTarget(player, withDistance)
		local name = tostring(player.DisplayName or player.Name)
		if withDistance then
			local character = player.Character
			local theirRoot = character and character:FindFirstChild("HumanoidRootPart")
			local myCharacter = localPlayer.Character
			local myRoot = myCharacter and myCharacter:FindFirstChild("HumanoidRootPart")
			if theirRoot and myRoot then
				return string.format("%s - %.0f", name, (theirRoot.Position - myRoot.Position).Magnitude)
			end
		end
		return name
	end
	local function readTarget(withDistance)
		local target = mod_af.target or mod_S.target or mod_al.engaged
		if not target then
			return false, "none"
		end
		return true, describeTarget(target, withDistance)
	end
	local function readSilentAim()
		local setting = getSetting("Combat", "Silent Aim")
		return setting ~= nil and setting.Enabled == true and mod_af.target ~= nil, nil
	end
	local function readCamlock()
		local setting = getSetting("Combat", "Camlock")
		return setting ~= nil and setting.Enabled == true and mod_S.aimedTarget ~= nil, nil
	end
	local function readTriggerBot()
		local setting = getSetting("Combat", "Trigger Bot")
		return setting ~= nil and setting.Enabled == true and mod_al.armed == true, nil
	end
	local function wallbangAvailable()
		return getSetting("Gun Modifications", "Wallbang") ~= nil
	end
	local function readWallbang()
		local setting = getSetting("Gun Modifications", "Wallbang")
		return setting ~= nil and setting.Enabled == true and mod_ai.active == true, nil
	end
	local function readSpeed()
		local setting = getSetting("Character", "Speed")
		if not setting or setting.Enabled ~= true or not (mod_ag.active == true) then
			return false, nil
		end
		local value = setting.Value
		return true, tostring(value and value.Normal)
	end
	local function readVelocityFly()
		local setting = getSetting("Character", "Velocity Fly")
		if not setting or setting.Enabled ~= true or not (mod_am.active == true) then
			return false, nil
		end
		local value = setting.Value
		return true, tostring(if type(value) == "table" then value.Normal else value)
	end
	local function readWallJump()
		local setting = getSetting("Character", "Wall Jump")
		return setting ~= nil and setting.Enabled == true and mod_an.active == true, nil
	end
	local function readEsp()
		local setting = getSetting("Visuals", "ESP")
		return setting ~= nil and setting.Enabled == true and mod_W.toggled == true, nil
	end
	return {
		{ label = "target", named = true, read = readTarget },
		{ label = "silent aim", read = readSilentAim },
		{ label = "camlock", read = readCamlock },
		{ label = "trigger bot", read = readTriggerBot },
		{ label = "wallbang", available = wallbangAvailable, read = readWallbang },
		{ label = "speed", stackOnly = true, read = readSpeed },
		{ label = "velocity fly", stackOnly = true, read = readVelocityFly },
		{ label = "wall jump", stackOnly = true, read = readWallJump },
		{ label = "esp", stackOnly = true, read = readEsp },
	}
end)
glory.af = function()
	local mod_G = glory.G()
	local mod_z = glory.z()
	local mod_T = glory.T()
	local mod_K = glory.K()
	local mod_M = glory.M()
	local mod_ab = glory.ab()
	local mod_Y = glory.Y()
	local mod_N = glory.N()
	local mod_L = glory.L()
	local mod_d = glory.d()
	local mod_R = glory.R()
	local runService = mod_d.get("RunService")
	local workspace = mod_d.get("Workspace")
	local rootOf = mod_R.rootOf
	local random = Random.new()
	local now = os.clock
	local pingSamples = {
		0.05, 0.1, 0.11, 0.114, 0.121, 0.125, 0.129, 0.1295, 0.13, 0.1315,
		0.1344, 0.1411, 0.15, 0.1555, 0.1574, 0.1663, 0.1693, 0.1733, 0.1813, 0.1848,
	}
	local silentAim = {
		target = nil,
		visual = nil,
		_rolled = nil,
		_shot = {
			at = 0,
			character = nil,
			part = nil,
			body = Vector3.new(0, 0, 0),
			base = Vector3.new(0, 0, 0),
		},
	}
	local function getSettings()
		local glory = shared.glory
		local main, combat = glory and glory.Main, glory and glory.Combat
		return combat and combat["Silent Aim"], main and main.Checks
	end
	local function resolveTarget(settings, checks, camera, cursor)
		local visible = mod_K.visible(checks)
		if settings.Targeting == "Automatic" then
			return mod_R.closest(checks, settings.FOV, camera, cursor, visible)
		end
		local targetPlayer = mod_T.target
		local _, rootPart
		if targetPlayer then
			_, rootPart = rootOf(targetPlayer)
		end
		if rootPart and mod_R.inFov(settings.FOV, camera, cursor, rootPart) and mod_R.isValid(checks, targetPlayer, camera, visible) then
			return targetPlayer
		end
		return nil
	end
	local function getPredictionOffset()
		local pingMs = mod_Y.roundTripTime() * 1000
		return pingSamples[math.clamp(math.ceil(pingMs / 10) - 1, 1, #pingSamples)]
	end
	local function computeAim(settings, character, rootPart)
		local prediction = settings.Prediction
		local predictionEnabled = prediction and prediction.Enabled
		local automaticPrediction = predictionEnabled and prediction.Mode == "Automatic"
		local camera = workspace.CurrentCamera
		local hitLocation = settings["Hit Location"]
		local predictionValue = if automaticPrediction then nil else prediction
		local aimPosition, aimPart, basePosition = mod_R.aimPoint(hitLocation, predictionValue, camera, character, rootPart, mod_L.cursor())
		local predictionScale
		if automaticPrediction then
			predictionScale = getPredictionOffset() * (tonumber(prediction.Scale) or 1)
		elseif predictionEnabled then
			if type(prediction.Value) == "table" then
				predictionScale = tonumber(prediction.Value.Y) or 0
			else
				predictionScale = 0
			end
		else
			predictionScale = 0
		end
		local aimedPosition = aimPosition and (if automaticPrediction then aimPosition + rootPart.AssemblyLinearVelocity * predictionScale else aimPosition)
		if aimedPosition and basePosition then
			local height, correctedBase = mod_G.height(character, rootPart, aimedPosition, basePosition, predictionScale)
			aimedPosition, basePosition = mod_N.correct(settings["Point Correction"], mod_N.eye(camera), character, correctedBase, height, aimPart), correctedBase
		end
		return aimedPosition, aimPart, basePosition
	end
	local function computeShot(settings, targetPlayer)
		local character, rootPart = rootOf(targetPlayer)
		if not character or not rootPart then
			return nil, nil
		end
		local aimPosition, aimPart, basePosition = computeAim(settings, character, rootPart)
		if not aimPosition or mod_G.skips("Silent Aim", aimPosition) then
			return nil, nil
		end
		if aimPosition then
			local shot = silentAim._shot
			shot.at = now()
			shot.character = character
			shot.part = aimPart
			shot.body = aimPosition
			shot.base = basePosition or aimPosition
		end
		return aimPosition, character
	end
	local function drawVisual(settings, targetPlayer)
		local character, rootPart
		if targetPlayer and mod_G.visualizing() then
			character, rootPart = rootOf(targetPlayer)
		end
		if not (character and rootPart) then
			mod_G.draw(nil, nil)
			return
		end
		local aimPosition = computeAim(settings, character, rootPart)
		local visibleAim = if aimPosition then (if mod_G.skips("Silent Aim", aimPosition) then nil else aimPosition) else nil
		mod_G.draw(aimPosition, visibleAim, rootPart)
	end
	local function renderStep()
		local settings, checks = getSettings()
		silentAim._rolled = nil
		if not (settings and settings.Enabled) then
			silentAim.target = nil
			silentAim.visual:hide()
			mod_G.draw(nil, nil)
			return
		end
		local camera = workspace.CurrentCamera
		local target = resolveTarget(settings, checks, camera, mod_L.cursor())
		local targetPlayer = target or mod_T.target
		local _, rootPart
		if targetPlayer then
			_, rootPart = rootOf(targetPlayer)
		end
		silentAim.visual:around(settings.FOV, camera, rootPart)
		silentAim.target = target
		drawVisual(settings, target)
		local character = targetPlayer and targetPlayer.Character
		if character then
			mod_ab.watch(character)
		end
	end
	local function lead()
		local shot = silentAim._shot
		local character = shot.character
		if not character or now() - shot.at > 0.05 then
			return nil, nil
		end
		local leadOffset, checks = mod_ab.lead(shot.body, character, shot.part), getSettings()
		local pointCorrection = checks and checks["Point Correction"]
		if not leadOffset or not pointCorrection or not pointCorrection.Enabled then
			return leadOffset, character
		end
		local corrected = mod_N.correct(pointCorrection, mod_N.eye(workspace.CurrentCamera), character, shot.body, shot.body + leadOffset, shot.part)
		return if corrected then corrected - shot.body else nil, character
	end
	silentAim.lead = lead
	silentAim.position = function(ignoreWhitelist)
		local settings, checks = getSettings()
		local target = silentAim.target
		silentAim._shot.character = nil
		if not settings or not settings.Enabled or not target then
			return nil
		end
		if silentAim._rolled == nil then
			silentAim._rolled = random:NextNumber() * 100 < (settings["Hit Chance"] or 100)
		end
		local weaponWhitelist = if ignoreWhitelist then nil else settings["Weapon Whitelist"]
		if not silentAim._rolled or not mod_K.passesLocal(checks, weaponWhitelist, nil) then
			return nil
		end
		return (computeShot(settings, target))
	end
	silentAim.redirectionConfig = function()
		local settings = getSettings()
		local config = settings and settings["Client Bullet Redirection"]
		if type(config) == "table" and config.Enabled then
			return config
		end
		return nil
	end
	silentAim.clientRedirection = function()
		return silentAim.redirectionConfig() ~= nil
	end
	silentAim.lastShot = function()
		local shot = silentAim._shot
		return shot.character, if shot.character then shot.base else nil
	end
	silentAim.forced = function()
		local settings, checks = getSettings()
		silentAim._shot.character = nil
		if not settings or not settings.Enabled or not mod_K.passesLocal(checks, settings["Weapon Whitelist"], nil) then
			return nil, nil
		end
		local camera = workspace.CurrentCamera
		local target
		if settings.Targeting == "Automatic" then
			target = mod_R.closest(checks, nil, camera, mod_L.cursor(), false)
		else
			local targetPlayer = mod_T.target
			target = if targetPlayer and mod_R.isValid(checks, targetPlayer, camera, false) then targetPlayer else nil
		end
		if not target then
			return nil, nil
		end
		return computeShot(settings, target)
	end
	silentAim.start = function(maid)
		silentAim.visual = maid:GiveTask(mod_M.new())
		runService:BindToRenderStep("GlorySilentAim", Enum.RenderPriority.Camera.Value + 2, mod_z.wrap("Silent Aim", renderStep))
		maid:GiveTask(function()
			runService:UnbindFromRenderStep("GlorySilentAim")
			silentAim.target = nil
		end)
	end
	return silentAim
end
glory.ag = function()
	local mod_z = glory.z()
	local mod_C = glory.C()
	local mod_d = glory.d()
	local mod_E = glory.E()
	local runService = mod_d.get("RunService")
	local tweenService = mod_d.get("TweenService")
	local userInput = mod_d.get("UserInputService")
	local matchesKeybind = mod_C.matches
	local newVector = Vector3.new
	local zeroVector = Vector3.zero
	local easingStyle = Enum.EasingStyle.Exponential
	local easingDirection = Enum.EasingDirection.Out
	local speed = {}
	speed.active = false
	speed._humanoid = nil
	speed._connection = nil
	speed._base = 16
	speed._applied = 16
	speed._overridden = false
	speed._written = {}
	speed._velocity = Vector3.zero
	local writtenSpeeds = speed._written
	local function approxEqual(a, b)
		return math.abs(a - b) <= 0.001
	end
	local function getSettings()
		local glory = shared.glory
		local character, keybinds = glory and glory.Character, glory and glory.Keybinds
		return character and character.Speed, keybinds and keybinds.Character
	end
	local function updateBase(humanoid)
		local currentWalkSpeed = _G and _G.CurrentWS
		if type(currentWalkSpeed) == "number" then
			if currentWalkSpeed > 0 then
				speed._base = currentWalkSpeed
			end
			return
		end
		local walkSpeed = humanoid.WalkSpeed
		if walkSpeed > 0 and not approxEqual(walkSpeed, speed._applied) and not writtenSpeeds[walkSpeed] then
			speed._base = walkSpeed
		end
	end
	local function apply(humanoid, character)
		updateBase(humanoid)
		local settings, base = getSettings(), speed._base
		if settings and settings.Enabled and speed.active then
			local mode = mod_E.option(settings, "Mode")
			if mode ~= "Velocity" then
				local walkSpeed = humanoid.WalkSpeed
				if not (walkSpeed <= 0) then
					local target = if mode == "Normal" then mod_E.multiplier(settings.Value, character, humanoid, base) else base * mod_E.multiplier(settings.Value, character, humanoid)
					speed._applied = target
					speed._overridden = true
					if not approxEqual(target, base) then
						writtenSpeeds[target] = true
					end
					if not approxEqual(walkSpeed, target) then
						humanoid.WalkSpeed = target
					end
				end
				return
			end
		end
		if speed._overridden then
			speed._overridden = false
			speed._applied = base
			table.clear(writtenSpeeds)
			if base > 0 and humanoid.WalkSpeed > 0 and not approxEqual(humanoid.WalkSpeed, base) then
				humanoid.WalkSpeed = base
			end
		else
			speed._applied = base
		end
	end
	local function detach()
		local connection = speed._connection
		local humanoid = speed._humanoid
		if connection then
			connection:Disconnect()
			speed._connection = nil
		end
		if speed._overridden and humanoid and humanoid.Parent and 0 < speed._base and approxEqual(humanoid.WalkSpeed, speed._applied) then
			humanoid.WalkSpeed = speed._base
		end
		speed._overridden = false
		speed._humanoid = nil
		table.clear(writtenSpeeds)
	end
	local function attach(humanoid)
		detach()
		local walkSpeed = humanoid.WalkSpeed
		if not (0 < walkSpeed) then
			walkSpeed = 16
		end
		speed._humanoid = humanoid
		speed._base = walkSpeed
		speed._applied = walkSpeed
		speed._connection = humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
			local newWalkSpeed = humanoid.WalkSpeed
			if newWalkSpeed <= 0 then
				return
			end
			if approxEqual(newWalkSpeed, speed._applied) then
				return
			end
			if writtenSpeeds[newWalkSpeed] then
				return
			end
			updateBase(humanoid)
			local parent = humanoid.Parent
			if parent then
				apply(humanoid, parent)
			end
		end)
	end
	local function applyVelocity(settings, character, humanoid, rootPart, dt)
		local velocity, moveDirection, currentVelocity = speed._velocity, humanoid.MoveDirection, rootPart.AssemblyLinearVelocity
		if moveDirection.Magnitude > 0 then
			local power, lerpSpeed = mod_E.multiplier(settings.Value, character, humanoid, speed._base), mod_E.option(settings, "Lerp Speed")
			local alpha = (if type(lerpSpeed) == "number" then lerpSpeed else 0.35) * tweenService:GetValue(math.clamp(dt, 0, 1), easingStyle, easingDirection)
			velocity = velocity:Lerp(moveDirection * power, alpha)
		else
			velocity = velocity * math.exp(-dt * 15)
		end
		speed._velocity = velocity
		rootPart.AssemblyLinearVelocity = newVector(velocity.X, currentVelocity.Y, velocity.Z)
	end
	local function update(dt)
		local character, humanoid, rootPart = mod_E.humanoid()
		if not character or not humanoid or not rootPart then
			return
		end
		if humanoid ~= speed._humanoid then
			attach(humanoid)
			speed._velocity = zeroVector
		end
		apply(humanoid, character)
		local settings = getSettings()
		if settings and settings.Enabled and speed.active and mod_E.option(settings, "Mode") == "Velocity" then
			applyVelocity(settings, character, humanoid, rootPart, dt)
		elseif speed._velocity ~= zeroVector then
			speed._velocity = zeroVector
		end
	end
	local function onInputBegan(input, gameProcessed)
		local settings, keybinds = getSettings()
		if gameProcessed then
			return
		end
		if not settings then
			return
		end
		if not settings.Enabled then
			return
		end
		if keybinds and matchesKeybind(input, keybinds.Speed) then
			speed.active = mod_E.option(settings, "Activation") == "Hold" or not speed.active
		end
	end
	local function onInputEnded(input)
		local settings, keybinds = getSettings()
		if settings and keybinds and mod_E.option(settings, "Activation") == "Hold" and matchesKeybind(input, keybinds.Speed) then
			speed.active = false
		end
	end
	speed.start = function(maid)
		maid:GiveTask(userInput.InputBegan:Connect(onInputBegan))
		maid:GiveTask(userInput.InputEnded:Connect(onInputEnded))
		maid:GiveTask(runService.Heartbeat:Connect(mod_z.wrap("Speed", update)))
		maid:GiveTask(function()
			speed.active = false
			detach()
		end)
	end
	return speed
end
glory.al = LPH_NO_VIRTUALIZE(function()
	local mod_z = glory.z()
	local mod_T = glory.T()
	local mod_K = glory.K()
	local mod_M = glory.M()
	local mod_ah = glory.ah()
	local mod_C = glory.C()
	local mod_O = glory.O()
	local mod_L = glory.L()
	local mod_d = glory.d()
	local mod_R = glory.R()
	local mod_J = glory.J()
	local mod_aj = glory.aj()
	local mod_ak = glory.ak()
	local cast = glory.Q().cast
	local players = mod_d.get("Players")
	local runService = mod_d.get("RunService")
	local userInput = mod_d.get("UserInputService")
	local workspace = mod_d.get("Workspace")
	local localPlayer = players.LocalPlayer
	local matchesKeybind = mod_C.matches
	local rootOf = mod_R.rootOf
	local isValid = mod_R.isValid
	local inFov = mod_R.inFov
	local passesLocal = mod_K.passesLocal
	local now = os.clock
	local leftControl = Enum.KeyCode.LeftControl
	local mouseButton1 = Enum.UserInputType.MouseButton1
	local random = Random.new()
	local ignoredTools = { "Knife", "Katana" }
	local triggerBot = {}
	triggerBot.armed = false
	triggerBot.engaged = nil
	triggerBot.visual = nil
	triggerBot._holding = nil
	local function releaseHeld()
		local heldTool = triggerBot._holding
		if heldTool then
			triggerBot._holding = nil
			if not userInput:IsMouseButtonPressed(mouseButton1) then
				heldTool:Deactivate()
			end
		end
	end
	local function getSettings()
		local glory = shared.glory
		local main, keybinds, combat = glory and glory.Main, glory and glory.Keybinds, glory and glory.Combat
		return combat and combat["Trigger Bot"], main and main.Checks, keybinds and keybinds.Combat
	end
	local function getSetting(settings, key)
		local overrides = settings.Settings
		if type(overrides) == "table" and overrides[key] ~= nil then
			return overrides[key]
		end
		return settings[key]
	end
	local function samePlayer(a, b)
		if a == nil or b == nil then
			return false
		end
		if a == b then
			return true
		end
		local resolvedA, resolvedB = mod_C.resolve(a), mod_C.resolve(b)
		return resolvedA ~= nil and resolvedA == resolvedB
	end
	local function isManualTarget(combatKeybinds)
		if not combatKeybinds or not samePlayer(combatKeybinds["Trigger Bot"], combatKeybinds.Target) then
			return false
		end
		local glory = shared.glory
		local combat = glory and glory.Combat
		local camlock = combat and combat.Camlock
		return type(camlock) == "table" and camlock.Targeting ~= "Automatic"
	end
	local function playerFromCursor(camera, cursor)
		local ray = camera:ViewportPointToRay(cursor.X, cursor.Y)
		local hit = cast(ray.Origin, ray.Direction * 1000)
		local model = hit and hit.Instance:FindFirstAncestorWhichIsA("Model")
		return model and players:GetPlayerFromCharacter(model)
	end
	local function findTarget(settings, checks, camera, cursor, crosshairOnly)
		local automatic = getSetting(settings, "Targeting") == "Automatic"
		if crosshairOnly then
			local player = playerFromCursor(camera, cursor)
			if player then
				if automatic then
					if isValid(checks, player, camera, false) then
						return player
					end
				elseif player == mod_T.target then
					if isValid(checks, player, camera, false) then
						return player
					end
				end
			end
		else
			local visible = mod_K.visible(checks)
			if automatic then
				return mod_R.closest(checks, settings.FOV, camera, cursor, visible)
			end
			local targetPlayer = mod_T.target
			local _, rootPart
			if targetPlayer then
				_, rootPart = rootOf(targetPlayer)
			end
			if rootPart and inFov(settings.FOV, camera, cursor, rootPart) and isValid(checks, targetPlayer, camera, visible) then
				return targetPlayer
			end
		end
		return nil
	end
	local function getTool(settings, checks)
		local character = localPlayer.Character
		local tool = character and character:FindFirstChildOfClass("Tool")
		if not tool or mod_J.listed(ignoredTools, tool.Name) or userInput:IsKeyDown(leftControl) then
			return nil
		end
		return if passesLocal(checks, settings["Weapon Whitelist"], nil) then tool else nil
	end
	local function inRange(tool, targetPlayer)
		local rangeFunction = mod_ah.range
		local rangeResult, range = if rangeFunction then (rangeFunction(tool)) else nil
		if type(rangeResult) ~= "number" then
			local rangeValue = tool:FindFirstChild("Range")
			local value = rangeValue and rangeValue.Value
			range = if type(value) ~= "number" then tool:GetAttribute("Range") else value
		else
			range = rangeResult
		end
		local handle, _character, rootPart = tool:FindFirstChild("Handle"), rootOf(targetPlayer)
		if not handle or not handle:IsA("BasePart") or not rootPart or type(range) ~= "number" then
			return true
		end
		return (rootPart.Position - handle.Position).Magnitude <= range
	end
	local function canFire(checks, tool, targetPlayer)
		local visible, root = mod_K.visible(checks)
		local character = targetPlayer.Character
		if visible and root and character and mod_O.check(character) == false then
			return false
		end
		return inRange(tool, targetPlayer)
	end
	local function renderStep()
		local settings, checks, combatKeybinds = getSettings()
		if not (settings and settings.Enabled) then
			triggerBot.armed = false
			triggerBot.engaged = nil
			releaseHeld()
			mod_ak.reset()
			triggerBot.visual:hide()
			return
		end
		local hasTarget = mod_T.target ~= nil
		if isManualTarget(combatKeybinds) then
			if triggerBot.armed ~= hasTarget then
				triggerBot.armed = hasTarget
				if not hasTarget then
					mod_ak.reset()
				end
			end
		end
		local fov = settings.FOV
		if not triggerBot.armed and not (type(fov) == "table" and fov.Enabled and fov.Visible) then
			triggerBot.engaged = nil
			releaseHeld()
			triggerBot.visual:hide()
			return
		end
		local camera = workspace.CurrentCamera
		local cursor = mod_L.cursor()
		local fireWhenCrosshair = getSetting(settings, "Fire When") == "Crosshair"
		local targetPlayer = findTarget(settings, checks, camera, cursor, fireWhenCrosshair)
		local fromWallbang = false
		if not targetPlayer then
			targetPlayer = mod_aj.get()
			fromWallbang = targetPlayer ~= nil
		end
		local displayPlayer = targetPlayer or mod_T.target
		local _, displayRoot
		if displayPlayer then
			_, displayRoot = rootOf(displayPlayer)
		end
		triggerBot.visual:around(fov, camera, displayRoot)
		local tool = targetPlayer and triggerBot.armed and getTool(settings, checks)
		local canShoot = tool and (if fromWallbang then true else if fireWhenCrosshair then inRange(tool, targetPlayer) else canFire(checks, tool, targetPlayer))
		if not (tool and canShoot) then
			triggerBot.engaged = nil
			releaseHeld()
			return
		end
		if triggerBot._holding and triggerBot._holding ~= tool then
			releaseHeld()
		end
		local currentTime = now()
		triggerBot.engaged = targetPlayer
		if triggerBot._holding == tool then
			return
		end
		if mod_ak.ready(settings, tool.Name, targetPlayer, currentTime) then
			local shootChance = tonumber(getSetting(settings, "Shoot Chance")) or 100
			if random:NextNumber() * 100 >= shootChance then
				local shootingCooldown = tool:FindFirstChild("ShootingCooldown")
				local hold = mod_ak.hold
				local cooldown = if shootingCooldown then (if shootingCooldown:IsA("NumberValue") then shootingCooldown.Value else 0.25) else 0.25
				hold(currentTime + cooldown)
				return
			end
			local fire, automatic = mod_ah.fire, mod_ah.automatic
			if fire then
				fire(tool)
			elseif automatic and automatic(tool) then
				tool:Activate()
				triggerBot._holding = tool
			else
				tool:Activate()
				tool:Deactivate()
			end
			mod_ak.fired(settings, tool.Name, targetPlayer, currentTime)
		end
	end
	local function onInputBegan(input, gameProcessed)
		local settings, _checks, combatKeybinds = getSettings()
		if gameProcessed then
			return
		end
		if not settings then
			return
		end
		if not settings.Enabled then
			return
		end
		if not combatKeybinds then
			return
		end
		if not matchesKeybind(input, combatKeybinds["Trigger Bot"]) then
			return
		end
		if isManualTarget(combatKeybinds) then
			task.defer(function()
				local hasTarget = mod_T.target ~= nil
				triggerBot.armed = hasTarget
				if not hasTarget then
					mod_ak.reset()
				end
			end)
		else
			triggerBot.armed = getSetting(settings, "Activation") == "Hold" or not triggerBot.armed
			if not triggerBot.armed then
				mod_ak.reset()
			end
		end
	end
	local function onInputEnded(input)
		local settings, _checks, combatKeybinds = getSettings()
		if not settings or not combatKeybinds then
			return
		end
		if not matchesKeybind(input, combatKeybinds["Trigger Bot"]) then
			return
		end
		if isManualTarget(combatKeybinds) then
			task.defer(function()
				if not (mod_T.target ~= nil and getSetting(settings, "Activation") ~= "Hold") then
					triggerBot.armed = false
					mod_ak.reset()
				end
			end)
		elseif getSetting(settings, "Activation") == "Hold" then
			triggerBot.armed = false
			mod_ak.reset()
		end
	end
	triggerBot.start = function(maid)
		triggerBot.visual = maid:GiveTask(mod_M.new())
		maid:GiveTask(userInput.InputBegan:Connect(onInputBegan))
		maid:GiveTask(userInput.InputEnded:Connect(onInputEnded))
		runService:BindToRenderStep("GloryTriggerBot", Enum.RenderPriority.Camera.Value + 3, mod_z.wrap("Trigger Bot", renderStep))
		maid:GiveTask(function()
			runService:UnbindFromRenderStep("GloryTriggerBot")
			triggerBot.armed = false
			triggerBot.engaged = nil
			releaseHeld()
			mod_ak.reset()
		end)
	end
	return triggerBot
end)
glory.ah = function()
	return { fire = nil, range = nil, automatic = nil }
end
glory.aj = function()
	local mod_ai = glory.ai()
	return {
		get = function()
			local glory = shared.glory
			local gunModifications = glory and glory["Gun Modifications"]
			local wallbang = gunModifications and gunModifications.Wallbang
			if wallbang and wallbang.Enabled == true and wallbang["Trigger Bot"] == true and mod_ai.active then
				return mod_ai.target
			end
			return nil
		end,
	}
end
glory.ai = function()
	return { active = false, target = nil }
end
glory.ak = function()
	local mod_J = glory.J()
	local shotTimer = {}
	shotTimer.nextShot = 0
	shotTimer.ready = function(_settings, _toolName, _target, now)
		return now >= shotTimer.nextShot
	end
	shotTimer.fired = function(settings, toolName, _target, firedAt)
		local delay = mod_J.lookup(settings.Delay, toolName)
		shotTimer.nextShot = firedAt + (if type(delay) == "number" then if delay > 0 then delay / 1000 else 0 else 0)
	end
	shotTimer.hold = function(untilTime)
		shotTimer.nextShot = math.max(shotTimer.nextShot, untilTime)
	end
	shotTimer.reset = function()
		shotTimer.nextShot = 0
	end
	return shotTimer
end
glory.am = function()
	local mod_z = glory.z()
	local mod_C = glory.C()
	local mod_d = glory.d()
	local mod_E = glory.E()
	local runService = mod_d.get("RunService")
	local tweenService = mod_d.get("TweenService")
	local userInput = mod_d.get("UserInputService")
	local workspace = mod_d.get("Workspace")
	local matchesKeybind = mod_C.matches
	local zeroVector = Vector3.zero
	local upVector = Vector3.yAxis
	local keyW = Enum.KeyCode.W
	local keyS = Enum.KeyCode.S
	local keyA = Enum.KeyCode.A
	local keyD = Enum.KeyCode.D
	local keySpace = Enum.KeyCode.Space
	local keyLeftControl = Enum.KeyCode.LeftControl
	local easingStyle = Enum.EasingStyle.Exponential
	local easingDirection = Enum.EasingDirection.Out
	local fly = {}
	fly.active = false
	fly._velocity = zeroVector
	local function getSettings()
		local glory = shared.glory
		local character, keybinds = glory and glory.Character, glory and glory.Keybinds
		return character and character["Velocity Fly"], keybinds and keybinds.Character
	end
	local function getMoveDirection(humanoid)
		local camera = workspace.CurrentCamera
		if not camera or userInput:GetFocusedTextBox() ~= nil then
			return zeroVector
		end
		local cameraCFrame = camera.CFrame
		local lookVector, rightVector = cameraCFrame.LookVector, cameraCFrame.RightVector
		local direction = if userInput:IsKeyDown(keyW) then lookVector else zeroVector
		direction = if userInput:IsKeyDown(keyS) then direction - lookVector else direction
		direction = if userInput:IsKeyDown(keyD) then direction + rightVector else direction
		direction = if userInput:IsKeyDown(keyA) then direction - rightVector else direction
		direction = if userInput:IsKeyDown(keySpace) then direction + upVector else direction
		direction = if userInput:IsKeyDown(keyLeftControl) then direction - upVector else direction
		local moveDirection = if direction == zeroVector then humanoid.MoveDirection else direction
		return if moveDirection.Magnitude > 0 then moveDirection.Unit else zeroVector
	end
	local function resolvePower(settings, character, humanoid)
		local value = settings.Value
		if type(value) == "number" then
			return value
		end
		return mod_E.multiplier(value, character, humanoid, 250)
	end
	local function update(dt)
		local settings, character, humanoid, rootPart = getSettings(), mod_E.humanoid()
		if not (settings and settings.Enabled) or not fly.active or not character or not humanoid or not rootPart or humanoid.Health <= 0 then
			if fly._velocity ~= zeroVector then
				fly._velocity = zeroVector
			end
			return
		end
		local velocity, moveDirection = fly._velocity, getMoveDirection(humanoid)
		if moveDirection.Magnitude > 0 then
			local power, lerpSpeed = resolvePower(settings, character, humanoid), mod_E.option(settings, "Lerp Speed")
			local alpha = (if type(lerpSpeed) == "number" then lerpSpeed else 0.35) * tweenService:GetValue(math.clamp(dt, 0, 1), easingStyle, easingDirection)
			velocity = velocity:Lerp(moveDirection * power, alpha)
		else
			velocity = velocity * math.exp(-dt * 15)
		end
		fly._velocity = velocity
		rootPart.AssemblyLinearVelocity = velocity
	end
	local function onInputBegan(input, gameProcessed)
		local settings, keybinds = getSettings()
		if not gameProcessed and settings and settings.Enabled and keybinds and matchesKeybind(input, keybinds["Velocity Fly"]) then
			local activation = mod_E.option(settings, "Activation")
			local active = activation == "Hold"
			if activation ~= "Hold" then
				active = not fly.active
			end
			fly.active = active
		end
	end
	local function onInputEnded(input)
		local settings, keybinds = getSettings()
		if settings and keybinds and mod_E.option(settings, "Activation") == "Hold" and matchesKeybind(input, keybinds["Velocity Fly"]) then
			fly.active = false
		end
	end
	fly.start = function(maid)
		maid:GiveTask(userInput.InputBegan:Connect(onInputBegan))
		maid:GiveTask(userInput.InputEnded:Connect(onInputEnded))
		maid:GiveTask(runService.Heartbeat:Connect(mod_z.wrap("Velocity Fly", update)))
		maid:GiveTask(function()
			fly.active = false
			fly._velocity = zeroVector
		end)
	end
	return fly
end
glory.an = function()
	local mod_C = glory.C()
	local mod_d = glory.d()
	local mod_E = glory.E()
	local userInput = mod_d.get("UserInputService")
	local workspace = mod_d.get("Workspace")
	local matchesKeybind = mod_C.matches
	local newVector = Vector3.new
	local now = os.clock
	local airMaterial = Enum.Material.Air
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.RespectCanCollide = true
	local wallJump = {}
	wallJump.active = true
	wallJump._lastJump = 0
	wallJump._power = 50
	local function getSettings()
		local glory = shared.glory
		local character, keybinds = glory and glory.Character, glory and glory.Keybinds
		return character and character["Wall Jump"], keybinds and keybinds.Character
	end
	local function getJumpPower(humanoid)
		local power
		if humanoid.UseJumpPower then
			power = humanoid.JumpPower
		else
			power = math.sqrt(2 * workspace.Gravity * humanoid.JumpHeight)
		end
		if 0 < power then
			wallJump._power = power
		end
		return wallJump._power
	end
	local function isTouchingWall(character, rootPart)
		local position = rootPart.Position
		local forwardOffset = rootPart.CFrame.LookVector * 3
		local rightOffset = rootPart.CFrame.RightVector * 3
		raycastParams.FilterDescendantsInstances = { character }
		local forwardHit = workspace:Raycast(position, forwardOffset, raycastParams)
		local touching = forwardHit ~= nil
		if forwardHit == nil then
			local backwardHit = workspace:Raycast(position, -forwardOffset, raycastParams)
			touching = backwardHit ~= nil
			if backwardHit == nil then
				local rightHit = workspace:Raycast(position, rightOffset, raycastParams)
				touching = rightHit ~= nil
				if rightHit == nil then
					return workspace:Raycast(position, -rightOffset, raycastParams) ~= nil
				end
			end
		end
		return touching
	end
	local function onJumpRequest()
		local settings = getSettings()
		if settings and settings.Enabled and wallJump.active then
			local character, humanoid, rootPart = mod_E.humanoid()
			local currentTime = now()
			if character and humanoid and rootPart and not (humanoid.Health <= 0) then
				local power = getJumpPower(humanoid)
				if humanoid.FloorMaterial == airMaterial and not (currentTime - wallJump._lastJump < 0.2) and isTouchingWall(character, rootPart) then
					wallJump._lastJump = currentTime
					local currentVelocity = rootPart.AssemblyLinearVelocity
					rootPart.AssemblyLinearVelocity = newVector(currentVelocity.X, power * mod_E.multiplier(settings.Multiplier, character, humanoid), currentVelocity.Z)
				end
			end
		end
	end
	local function onInputBegan(input, gameProcessed)
		local settings, keybinds = getSettings()
		if not gameProcessed and settings and settings.Enabled and keybinds and matchesKeybind(input, keybinds["Wall Jump"]) then
			wallJump.active = not wallJump.active
		end
	end
	wallJump.start = function(maid)
		maid:GiveTask(userInput.JumpRequest:Connect(onJumpRequest))
		maid:GiveTask(userInput.InputBegan:Connect(onInputBegan))
	end
	return wallJump
end
glory.aq = function()
	local mod_C = glory.C()
	local mod_d = glory.d()
	local mod_E = glory.E()
	local userInput = mod_d.get("UserInputService")
	local workspace = mod_d.get("Workspace")
	local matchesKeybind = mod_C.matches
	local downDirection = Vector3.new(0, -1e17, 0)
	local groundOffset = Vector3.new(0, 3, 0)
	local zeroVector = Vector3.new(0, 0, 0)
	local function getSettings()
		local glory = shared.glory
		local character, keybinds = glory and glory.Character, glory and glory.Keybinds
		return character and character["Panic Ground"], keybinds and keybinds.Character
	end
	local function onInputBegan(input, gameProcessed)
		local settings, keybinds = getSettings()
		if not gameProcessed and settings and settings.Enabled and keybinds and matchesKeybind(input, keybinds["Panic Ground"]) then
			local character, _humanoid, rootPart = mod_E.humanoid()
			if character and rootPart then
				local raycastParams = RaycastParams.new()
				raycastParams.FilterType = Enum.RaycastFilterType.Exclude
				raycastParams.FilterDescendantsInstances = { character }
				local hit = workspace:Raycast(rootPart.Position, downDirection, raycastParams)
				if hit then
					rootPart.CFrame = CFrame.new(hit.Position + groundOffset)
					if settings.Stabilize then
						rootPart.AssemblyLinearVelocity = zeroVector
						rootPart.AssemblyAngularVelocity = zeroVector
					end
				end
			end
		end
	end
	return {
		start = function(maid)
			maid:GiveTask(userInput.InputBegan:Connect(onInputBegan))
		end,
	}
end
glory.ar = function()
	local mod_z = glory.z()
	local mod_d = glory.d()
	local mod_E = glory.E()
	local runService = mod_d.get("RunService")
	local fallingDown = Enum.HumanoidStateType.FallingDown
	local ragdoll = Enum.HumanoidStateType.Ragdoll
	local gettingUp = Enum.HumanoidStateType.GettingUp
	local noTripping = {}
	noTripping._humanoid = nil
	noTripping._blocked = false
	local function isEnabled()
		local glory = shared.glory
		local character = glory and glory.Character
		local misc = character and character.Misc
		return misc ~= nil and misc["No Tripping"] == true
	end
	local function setBlocked(humanoid, blocked)
		local stateEnabled = not blocked
		humanoid:SetStateEnabled(fallingDown, stateEnabled)
		humanoid:SetStateEnabled(ragdoll, stateEnabled)
		if blocked then
			local state = humanoid:GetState()
			if state == fallingDown then
				humanoid:ChangeState(gettingUp)
			elseif state == ragdoll then
				humanoid:ChangeState(gettingUp)
			end
		end
	end
	local function update()
		local _character, humanoid = mod_E.humanoid()
		if not humanoid then
			return
		end
		local blocked = isEnabled()
		if humanoid ~= noTripping._humanoid or blocked ~= noTripping._blocked then
			noTripping._humanoid = humanoid
			noTripping._blocked = blocked
			setBlocked(humanoid, blocked)
		end
	end
	noTripping.start = function(maid)
		maid:GiveTask(runService.Heartbeat:Connect(mod_z.wrap("Tripping", update)))
		maid:GiveTask(function()
			local humanoid = noTripping._humanoid
			if humanoid and humanoid.Parent and noTripping._blocked then
				setBlocked(humanoid, false)
			end
			noTripping._humanoid = nil
			noTripping._blocked = false
		end)
	end
	return noTripping
end
glory.as = function()
	local mod_z = glory.z()
	local mod_d = glory.d()
	local mod_E = glory.E()
	local runService = mod_d.get("RunService")
	local workspaceService = mod_d.get("Workspace")
	local newVector = Vector3.new
	local UP_OFFSET = Vector3.new(0, 3, 0)
	local ZERO = Vector3.new(0, 0, 0)
	local AIR = Enum.Material.Air
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.IgnoreWater = true
	local M = {}
	M._lastGround = nil
	M._filtered = nil
	local function raycastGround(position, x, z)
		local result = workspaceService:Raycast(newVector(x, position.Y + 500, z), newVector(0, -5000, 0), params)
		return result and result.Position or nil
	end
	local function findGroundAway(position, settings)
		local map = workspaceService:FindFirstChild("MAP")
		if map then
			local ok, box = pcall(function()
				return map:GetBoundingBox()
			end)
			if ok and box then
				local center = box.Position
				local ground = raycastGround(position, center.X - (position.X - center.X), center.Z - (position.Z - center.Z))
				if ground then
					return ground
				end
			end
		end
		local samples = settings.Samples or 12
		local radius = settings.Radius or 400
		local bestDistance, bestGround = -1
		for i = 1, samples do
			local angle = i / samples * math.pi * 2
			local ground = raycastGround(position, position.X + math.cos(angle) * radius, position.Z + math.sin(angle) * radius)
			if ground then
				local distance = (ground - position).Magnitude
				if distance > bestDistance then
					bestDistance, bestGround = distance, ground
				end
			end
		end
		return bestGround
	end
	local function update()
		local ui = shared.glory
		local model = ui and ui.Character
		local settings = model and model["Void Save"]
		if not settings or not settings.Enabled then
			return
		end
		local characterModel, humanoid, rootPart = mod_E.humanoid()
		if not characterModel or not humanoid or not rootPart or humanoid.Health <= 0 then
			return
		end
		if humanoid.FloorMaterial ~= AIR then
			M._lastGround = rootPart.Position
			return
		end
		if M._filtered ~= characterModel then
			M._filtered = characterModel
			params.FilterDescendantsInstances = { characterModel }
		end
		local hit = workspaceService:Raycast(rootPart.Position, newVector(0, -(settings.Depth or 500), 0), params)
		if hit then
			M._lastGround = hit.Position
			return
		end
		local teleportAway = settings["Teleport Away"]
		local ground
		if teleportAway and teleportAway.Enabled then
			ground = findGroundAway(rootPart.Position, teleportAway)
		end
		ground = ground or M._lastGround
		if not ground then
			return
		end
		rootPart.CFrame = CFrame.new(ground + UP_OFFSET)
		rootPart.AssemblyLinearVelocity = ZERO
		rootPart.AssemblyAngularVelocity = ZERO
	end
	M.start = function(maid)
		maid:GiveTask(runService.Heartbeat:Connect(mod_z.wrap("Void Save", update)))
		maid:GiveTask(function()
			error("LuaIDA: Devirt fail")
		end)
	end
	return M
end
glory.bt = function()
	local mod_e = glory.e()
	local gunPaths = {
		"Workspace.MAP",
		"Workspace.Bush",
		"Workspace.Ignored.Siren.Radius",
		"ReplicatedStorage.MainEvent",
		"ReplicatedStorage.GunBeam",
		"ReplicatedStorage.Animations.GunCombat",
		"ReplicatedStorage.SkinAssets.GunBeam",
		"ReplicatedStorage.SkinAssets.GunSkinMuzzleParticle",
	}
	local skinPaths = {
		"ReplicatedStorage.SkinAssets",
		"ReplicatedStorage.SkinModules.GunModels",
		"ReplicatedStorage.SkinModules.Knives",
		"ReplicatedStorage.SkinModules.Bats",
	}
	local mod_a7 = glory.a7()
	local function startSkinChanger(player)
		glory.av().skinOverride = glory.a8().skinFor
		glory.bs().start(player)
	end
	local places = { 2788229376, 88976059384565 }
	local features = {}
	features["Auto Shoot"] = true
	features.Purchasing = true
	return {
		name = "Da Hood",
		places = places,
		features = features,
		excludes = { "ReplicatedStorage.SkyModules" },
		paths = {
			"ReplicatedStorage.MainEvent",
			"ReplicatedStorage.AdminPowerController",
			"ReplicatedStorage.SkinModules.GunModels",
			"ReplicatedStorage.SkinAssets.GunSkinMuzzleParticle",
		},
		start = function(player)
			local deadline = os.clock() + 15
			local missingGunPath = mod_e.await(gunPaths, deadline)
			if missingGunPath then
				print("[Glory] " .. missingGunPath .. " not found, Silent Aim, Gun Modifications and Auto Shoot are off in this game")
			else
				mod_e.attempt("Gun system", mod_a7, player)
			end
			local missingSkinPath = mod_e.await(skinPaths, deadline)
			if missingSkinPath then
				print("[Glory] " .. missingSkinPath .. " not found, Skin Changer is off in this game")
			else
				mod_e.attempt("Skin Changer", startSkinChanger, player)
			end
		end,
	}
end
glory.a7 = function()
	return function(player)
		local autoShoot = glory.a2()
		local weaponCompat = glory.aw()
		local core = glory.e()
		local ballistics = glory.a3()
		local shooter = glory.a1()
		local shared = glory.av()
		local originReporter = glory.a4()
		local tracer = glory.a5()
		local purchasing = glory.a6()
		local aim = glory.af()
		local sessionTracker = glory.aR()
		shared.aimPosition = function()
			return aim.position()
		end
		shared.spreadScale = ballistics.spread
		shared.delayScale = ballistics.delay
		shared.reportOrigin = originReporter.apply
		shared.volleyHits = function(target, origin, count)
			if not weaponCompat.isLegacy() then
				ballistics.volley(target, origin, count)
			end
		end
		shooter.start(player)
		if core.allows("Auto Shoot", false) then
			autoShoot.start(player)
		end
		if core.allows("Purchasing", false) then
			purchasing.start(player)
		end
		sessionTracker.start(player, shooter.sessions)
		tracer.start(player, shooter.sessions)
	end
end
glory.bv = function()
	local mod_e = glory.e()
	return {
		name = "Das Hood",
		paths = { "ReplicatedStorage.MainEvent", "ReplicatedStorage.SkyModules" },
		start = function(player)
			local missingPath = mod_e.await({ "ReplicatedStorage.MainEvent", "Workspace.Ignored" }, os.clock() + 15)
			if missingPath then
				print("[Glory] " .. missingPath .. " not found, Silent Aim, Gun Modifications and Auto Shoot are off in this game")
			else
				local gunSkin = glory.bu()
				local shared = glory.av()
				local skinApplier = glory.aE()
				shared.skinOverride = gunSkin.skinFor
				shared.beamColor = gunSkin.beamColor
				skinApplier.use(gunSkin.create(player))
				glory.az().bridge(player)
				mod_e.attempt("Gun system", glory.a7(), player)
			end
		end,
	}
end
glory.bx = function()
	glory.e()
	return {
		name = "Der Hood",
		paths = {
			"ReplicatedStorage.MainRemotes.MainRemoteEvent",
			"ReplicatedStorage.DerHood.client_Controllers",
		},
		excludes = { "ReplicatedStorage.NexusVRCore" },
		start = function(player)
			glory.bw().start(player)
		end,
	}
end
glory.bz = function()
	local mod_e = glory.e()
	return {
		name = "Zee Hood",
		paths = {
			"ReplicatedStorage.MainRemotes.MainRemoteEvent",
			"ReplicatedStorage.Modules.GunHandler",
		},
		excludes = { "ReplicatedStorage.TheStuff" },
		start = function(player)
			local missingPath = mod_e.await({ "ReplicatedStorage.MainRemotes.MainRemoteEvent", "Workspace.Ignored" }, os.clock() + 15)
			if missingPath then
				print("[Glory] " .. missingPath .. " not found, Silent Aim, Gun Modifications and Auto Shoot are off in this game")
			else
				glory.aE().use(glory.by())
				mod_e.attempt("Gun system", glory.a7(), player)
			end
		end,
	}
end
glory.bC = function()
	glory.e()
	return {
		name = "Void Falls",
		paths = { "ReplicatedStorage.MAINEVENT", "ReplicatedStorage.STModules" },
		start = function(player)
			glory.bB().start(player)
		end,
	}
end
glory.bL = function()
	local exports = {}
	exports.features = { ["Anti Stomp"] = false }
	exports.name = "Hood Customs"
	exports.paths = {
		"ReplicatedStorage.MainEvent",
		"ReplicatedStorage.MainBindedEvent",
		"ReplicatedStorage.Wraps",
		"ReplicatedStorage.BulletBeams",
	}
	exports.places = { 138995385694035 }
	exports.start = function(player)
		local missingPath = module_e.await({ "ReplicatedStorage.MainEvent", "ReplicatedStorage.Wraps" }, os.clock() + 15)
		if missingPath then
			print("[Glory] " .. missingPath .. " not found, Silent Aim and the Skin Changer are off in this game")
		else
			module_e.attempt("Gun system", glory.bF().start, player)
			module_e.attempt("Knife throw", glory.bG().start, player)
			module_e.attempt("Skin Changer", glory.bK().start, player)
		end
	end
	return exports
end
glory.bF = function()
	local mod_bD = glory.bD()
	local mod_bE = glory.bE()
	local mod_ah = glory.ah()
	local mod_O = glory.O()
	local mod_i = glory.i()
	local mod_d = glory.d()
	local mod_af = glory.af()
	local mod_J = glory.J()
	local debris = mod_d.get("Debris")
	local replicatedStorage = mod_d.get("ReplicatedStorage")
	local runService = mod_d.get("RunService")
	local workspace = mod_d.get("Workspace")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local mouse = localPlayer:GetMouse()
	local newCFrame = CFrame.new
	local excludeFilter = Enum.RaycastFilterType.Exclude
	local zero = Vector3.zero
	local hitPartNames = { "Head", "UpperTorso", "HumanoidRootPart", "LowerTorso" }
	local spreadAngle = math.rad(8)
	local blockedStates = { "FROZEN", "K.O", "Attacking_CLIENT", "Reloading_CLIENT" }
	local weaponStats = {
		["[DoubleBarrel]"] = { shotgun = true, cooldown = 0.4, slowdown = 0.4 },
		["[Revolver]"] = { cooldown = 0.2, slowdown = 0.2 },
		["[SMG]"] = { cooldown = 0.07, slowdown = 0.76 },
		["[Shotgun]"] = { shotgun = true, cooldown = 1.35, slowdown = 1.35 },
		["[Silencer]"] = { cooldown = 0.5, slowdown = 0.4 },
		["[TacticalShotgun]"] = { shotgun = true, cooldown = 0.7, slowdown = 0.6 },
		["[Flintlock]"] = { cooldown = 0.2, slowdown = 0.2, flintlock = true },
	}
	local pelletOffsets = {
		Vector2.new(0, 0),
		Vector2.new(1.5, 0),
		Vector2.new(-1.5, 0),
		Vector2.new(0, 3),
		Vector2.new(0, -3),
	}
	local spreadX = table.create(#pelletOffsets)
	local spreadY = table.create(#pelletOffsets)
	for i, offset in ipairs(pelletOffsets) do
		spreadX[i] = math.tan(math.rad(offset.X * math.cos(spreadAngle) - offset.Y * math.sin(spreadAngle)))
		spreadY[i] = math.tan(math.rad(offset.X * math.sin(spreadAngle) + offset.Y * math.cos(spreadAngle)))
	end
	local controller = {}
	controller._bound = setmetatable({}, { __mode = "k" })
	controller._characterMaid = mod_i.new()
	controller._aimMaid = mod_i.new()
	controller._index = 0
	controller._emptyAt = 0
	controller._hits = table.create(#pelletOffsets)
	controller._pool = table.create(#pelletOffsets)
	controller._packet = { ORIGIN = zero, AIM = zero, INDEX = 0, HITS = nil }
	controller._aimOffset = {}
	controller._shotParams = RaycastParams.new()
	controller._coverParams = RaycastParams.new()
	controller._shotFilter = table.create(3)
	controller._coverFilter = table.create(4)
	controller._filterCharacter = nil
	controller._filterIgnored = nil
	controller._filterCamera = nil
	controller._filterPlayers = nil
	local bound = controller._bound
	local hits = controller._hits
	local pool = controller._pool
	local packet = controller._packet
	local aimOffset = controller._aimOffset
	local shotParams = controller._shotParams
	local coverParams = controller._coverParams
	shotParams.FilterType = excludeFilter
	shotParams.IgnoreWater = true
	coverParams.FilterType = excludeFilter
	coverParams.IgnoreWater = true
	local function updateFilters(character)
		local ignored, camera, players = workspace:FindFirstChild("Ignored"), workspace.CurrentCamera, workspace:FindFirstChild("Players")
		if controller._filterCharacter == character and controller._filterIgnored == ignored and controller._filterCamera == camera and controller._filterPlayers == players then
			return
		end
		controller._filterCharacter = character
		controller._filterIgnored = ignored
		controller._filterCamera = camera
		controller._filterPlayers = players
		table.clear(shotFilter)
		table.clear(coverFilter)
		shotFilter[1] = character
		coverFilter[1] = players or character
		if ignored then
			shotFilter[#shotFilter + 1] = ignored
			coverFilter[#coverFilter + 1] = ignored
		end
		if camera then
			shotFilter[#shotFilter + 1] = camera
		end
		shotParams.FilterDescendantsInstances = shotFilter
		coverParams.FilterDescendantsInstances = coverFilter
	end
	local function muzzlePosition(part)
		local muzzle = part:GetAttribute("Muzzle")
		if typeof(muzzle) ~= "CFrame" then
			return part.Position
		end
		return part.CFrame * muzzle.Position
	end
	local function canBeShot(character, bodyEffects)
		for _, stateName in ipairs(blockedStates) do
			local state = bodyEffects:FindFirstChild(stateName)
			if state and state.Value == true then
				return false
			end
		end
		local grabbed = bodyEffects:FindFirstChild("Grabbed")
		if grabbed and grabbed.Value ~= nil then
			return false
		end
		if character:FindFirstChild("GRABBING_CONSTRAINT") then
			return false
		end
		local anticheatEffects = bodyEffects:FindFirstChild("AnticheatEffects")
		if anticheatEffects then
			local interactionSuspended = anticheatEffects:FindFirstChild("INTERACTION_SUSPENDED")
			if interactionSuspended and type(interactionSuspended.Value) == "number" and 0 < interactionSuspended.Value - workspace:GetServerTimeNow() then
				return false
			end
		end
		local upperTorso = character:FindFirstChild("UpperTorso")
		if upperTorso then
			upperTorso = upperTorso:FindFirstChild("RootEffect")
		end
		return not upperTorso
	end
	local function getAmmoValue(tool)
		local script = tool:FindFirstChild("Script")
		if script then
			local ammo = script:FindFirstChild("Ammo")
			if ammo then
				local client = ammo:FindFirstChild("CLIENT")
				if client then
					if client:IsA("ValueBase") then
						return client
					end
					return nil
				end
			end
		end
		return nil
	end
	local function raycastFromMouse()
		local unitRay = mouse.UnitRay
		local result = workspace:Raycast(unitRay.Origin, unitRay.Direction * 1000, shotParams)
		return if result then result.Position else unitRay.Origin + unitRay.Direction * 1000
	end
	local function getAimPoint()
		local aimPosition = mod_af.position()
		if aimPosition then
			local lead = mod_af.lead()
			return (if lead then aimPosition + lead else aimPosition), true
		end
		return raycastFromMouse(), false
	end
	local function resolveShotPosition(model, aimPosition, fallback)
		local upperTorso = model:FindFirstChild("UpperTorso")
		if upperTorso and upperTorso:IsA("BasePart") then
			local delta = aimPosition - upperTorso.Position
			if delta.Magnitude >= 0.01 then
				local coverHit = workspace:Raycast(upperTorso.Position, delta, coverParams)
				fallback = if coverHit then coverHit.Position else fallback
			end
		end
		if (fallback - aimPosition).Magnitude < 0.05 then
			local camera = workspace.CurrentCamera
			fallback = aimPosition + (if camera then camera.CFrame.LookVector else Vector3.zAxis) * 10
		end
		return fallback
	end
	local function characterFromPart(part)
		for _ = 1, 5 do
			if not part or part == workspace then
				return nil
			end
			if part:IsA("Model") and part:FindFirstChildOfClass("Humanoid") then
				return part
			end
			part = part.Parent
		end
		return nil
	end
	local function playEmpty(tool)
		local now = os.clock()
		if now - controller._emptyAt < 0.5 then
			return
		end
		controller._emptyAt = now
		mod_bE.playSound(tool:FindFirstChild("NoAmmo"), tool)
		local mainEvent = replicatedStorage:FindFirstChild("MainEvent")
		if mainEvent and mainEvent:IsA("RemoteEvent") then
			mainEvent:FireServer("GunEmpty")
		end
	end
	local function clearFlag(value)
		if value.Parent then
			value.Value = false
		end
	end
	local function acquireHit(index)
		local entry = pool[index]
		if entry then
			return entry
		end
		entry = {}
		pool[index] = entry
		return entry
	end
	local function normalize(value)
		if value ~= value then
			return 0
		end
		return value - value % 1
	end
	local function mixBits(value)
		local normalized = normalize(value)
		local masked = bit32.band(normalized, 4294967295)
		local low = bit32.band(masked, 65535)
		local high = 59131 * bit32.rshift(masked, 16)
		local folded = bit32.band(59131 * low + bit32.lshift(bit32.band(high + 41187 * low, 65535), 16), 4294967295) % 4294967296
		return normalize(folded)
	end
	local function fireShot(character, tool, handle, weapon, mainEvent)
		updateFilters(character)
		local origin = muzzlePosition(handle)
		local aimPoint, usingAim = getAimPoint()
		local targetPosition = resolveShotPosition(character, origin, aimPoint)
		local skin = tool:GetAttribute("SKIN")
		if type(skin) ~= "string" then
			skin = "None"
		elseif skin == "" then
			skin = "None"
		end
		local beamName = mod_bE.beamName(tool, skin)
		local shotCFrame = newCFrame(origin, targetPosition)
		local lookVector = shotCFrame.LookVector
		local rightVector = shotCFrame.RightVector
		local hash = 3544101905
		local upVector = shotCFrame.UpVector
		local redirectedCFrame
		if usingAim then
			if mod_af.clientRedirection() then
				redirectedCFrame = newCFrame(origin, resolveShotPosition(character, origin, raycastFromMouse()))
			else
				redirectedCFrame = nil
			end
		else
			redirectedCFrame = nil
		end
		local pelletCount
		if weapon.shotgun then
			pelletCount = #pelletOffsets
		else
			pelletCount = 1
		end
		local hitSound = replicatedStorage:FindFirstChild("HitSound")
		local bulletDeflect = replicatedStorage:FindFirstChild("BulletDeflect")
		table.clear(hits)
		local hitPart, hitPosition, lastBeam
		for pellet = 1, pelletCount do
			local direction
			if weapon.shotgun then
				direction = (lookVector + rightVector * spreadX[pellet] + upVector * spreadY[pellet]).Unit
			else
				direction = lookVector
			end
			local result = workspace:Raycast(origin, direction * 200, shotParams)
			if result then
				hitPart = result.Instance
				hitPosition = result.Position
			else
				hitPart = nil
				local rayOffset = direction * 200
				local seed = 4028394812 + hash
				local indexBits = normalize(pellet % 4294967296)
				local mixed = mixBits(indexBits)
				local mixedInverse = mixBits(bit32.bnot(indexBits))
				local combined = normalize((seed + (mixed + mixedInverse)) % 4294967296)
				hitPosition = origin + rayOffset
				hash = combined + 2965862847
			end
			if redirectedCFrame then
				local redirectDirection
				if weapon.shotgun then
					redirectDirection = (redirectedCFrame.LookVector + redirectedCFrame.RightVector * spreadX[pellet] + redirectedCFrame.UpVector * spreadY[pellet]).Unit
				else
					redirectDirection = redirectedCFrame.LookVector
				end
				local redirectResult = workspace:Raycast(origin, redirectDirection * 200, shotParams)
				local redirectEnd
				if redirectResult then
					redirectEnd = redirectResult.Position
				else
					redirectEnd = origin + redirectDirection * 200
				end
				mod_bE.drawBeam(origin, redirectEnd, beamName, skin, pellet == 1)
				lastBeam = nil
				if not hitPart then
					continue
				end
				local model = characterFromPart(hitPart)
				if not model then
					continue
				end
				local normalizedHash = normalize((hash + 1742006196) % 4294967296)
				local hitEntry = acquireHit(#hits + 1)
				hitEntry.PELLET = pellet
				hitEntry.MODEL = model
				hitEntry.PART = hitPart
				hitEntry.POSITION = hitPosition
				hits[#hits + 1] = hitEntry
				local bodyEffects = model:FindFirstChild("BodyEffects")
				local deflect = bodyEffects and bodyEffects:FindFirstChild("BULLET_DEFLECT")
				if deflect then
					if lastBeam then
						mod_bE.drawDeflect(lastBeam, origin, hitPosition, coverParams, 200)
					end
					mod_bE.playSound(bulletDeflect, hitPart)
					hash = normalizedHash + 2552961100
					continue
				end
				mod_bE.playSound(hitSound, hitPart)
				mod_bE.playBlood(hitPosition)
				hash = normalizedHash + 2552961100
				continue
			end
			lastBeam = mod_bE.drawBeam(origin, hitPosition, beamName, skin, pellet == 1)
			if not hitPart then
				continue
			end
			local model = characterFromPart(hitPart)
			if not model then
				continue
			end
			local normalizedHash = normalize((hash + 1742006196) % 4294967296)
			local hitEntry = acquireHit(#hits + 1)
			hitEntry.PELLET = pellet
			hitEntry.MODEL = model
			hitEntry.PART = hitPart
			hitEntry.POSITION = hitPosition
			hits[#hits + 1] = hitEntry
			local bodyEffects = model:FindFirstChild("BodyEffects")
			local deflect = bodyEffects and bodyEffects:FindFirstChild("BULLET_DEFLECT")
			if deflect then
				if lastBeam then
					mod_bE.drawDeflect(lastBeam, origin, hitPosition, coverParams, 200)
				end
				mod_bE.playSound(bulletDeflect, hitPart)
				hash = normalizedHash + 2552961100
				continue
			end
			mod_bE.playSound(hitSound, hitPart)
			mod_bE.playBlood(hitPosition)
			hash = normalizedHash + 2552961100
		end
		if weapon.flintlock then
			mod_bE.explode(origin)
			beamName = shotParams
			redirectedCFrame = coverParams
			skin = aimPoint
			mod_bD.apply(character, tool, origin, skin, beamName, redirectedCFrame, 200)
		end
		mod_bE.flashMuzzle(tool, handle)
		controller._index = controller._index + 1
		local shotIndex = controller._index
		local verifyHash = normalize((hash + 3057154785) % 4294967296)
		packet.ORIGIN = origin
		packet.AIM = aimPoint
		packet.INDEX = shotIndex
		packet.HITS = hits
		mainEvent:FireServer("Shoot", packet)
		if verifyHash == 368966382 then
			if lastBeam then
				mod_bE.drawDeflect(lastBeam, origin, hitPosition, coverParams, 200)
			end
			mod_bE.playSound(mainEvent.FireServer, hitPart)
		end
		packet.HITS = nil
		for _, entry in ipairs(hits) do
			entry.MODEL = nil
			entry.PART = nil
		end
		table.clear(hits)
	end
	local function shoot(tool, weapon)
		local character = localPlayer.Character
		if not character then
			return false
		end
		if tool.Parent ~= character then
			return false
		end
		local handle = tool:FindFirstChild("Handle")
		local bodyEffects = character:FindFirstChild("BodyEffects")
		local mainEvent = replicatedStorage:FindFirstChild("MainEvent")
		if not handle then
			return false
		end
		if not handle:IsA("BasePart") then
			return false
		end
		if not bodyEffects then
			return false
		end
		if not mainEvent then
			return false
		end
		if not mainEvent:IsA("RemoteEvent") then
			return false
		end
		if not character:FindFirstChild("UpperTorso") then
			return false
		end
		if weapon.flintlock then
			local players = workspace:FindFirstChild("Players")
			if players then
				local inBox = players:FindFirstChild("InBox")
				if inBox and character.Parent == inBox then
					return false
				end
			end
		end
		local reloading = bodyEffects:FindFirstChild("Reloading_CLIENT")
		if reloading and reloading.Value == true then
			return false
		end
		local ammo = getAmmoValue(tool)
		if not ammo then
			playEmpty(handle)
			return false
		end
		if ammo.Value <= 0 then
			playEmpty(handle)
			return false
		end
		if not canBeShot(character, bodyEffects) then
			return false
		end
		ammo.Value = ammo.Value - 1
		local attacking = bodyEffects:FindFirstChild("Attacking_CLIENT")
		if attacking and attacking:IsA("ValueBase") then
			attacking.Value = true
			task.delay(weapon.cooldown, clearFlag, attacking)
		end
		local mainBindedEvent = replicatedStorage:FindFirstChild("MainBindedEvent")
		if mainBindedEvent and mainBindedEvent:IsA("BindableEvent") then
			mainBindedEvent:Fire("GunFired")
		end
		mod_bE.playSound(handle:FindFirstChild("Shoot"), handle)
		local movement = character:FindFirstChild("Movement")
		if movement then
			local reduceWalk = Instance.new("NumberValue")
			reduceWalk.Name = "ReduceWalk"
			debris:AddItem(reduceWalk, weapon.slowdown)
			reduceWalk.Parent = movement
		end
		fireShot(character, tool, handle, weapon, mainEvent)
		return true
	end
	local function resolveTarget(targetCharacter)
		local character = localPlayer.Character
		local tool = character and character:FindFirstChildOfClass("Tool")
		local handle = tool and tool:FindFirstChild("Handle")
		if not character or not tool or not handle or not handle:IsA("BasePart") or not mod_J.lookup(weaponStats, tool.Name) then
			return nil
		end
		if targetCharacter.Parent then
			updateFilters(character)
			local origin = muzzlePosition(handle)
			local target = mod_af.target
			local aimPosition = target and target.Character == targetCharacter and mod_af.position()
			if aimPosition then
				local lead = mod_af.lead()
				local delta = resolveShotPosition(character, origin, if lead then aimPosition + lead else aimPosition) - origin
				if delta.Magnitude < 0.001 then
					return false
				end
				local hit = workspace:Raycast(origin, delta.Unit * 200, shotParams)
				return hit ~= nil and hit.Instance:IsDescendantOf(targetCharacter)
			end
			for _, partName in ipairs(hitPartNames) do
				local part = targetCharacter:FindFirstChild(partName)
				if part and part:IsA("BasePart") then
					local delta = part.Position - origin
					if delta.Magnitude <= 199.5 then
						local hit = workspace:Raycast(origin, delta, shotParams)
						if not hit or hit.Instance:IsDescendantOf(targetCharacter) then
							return true
						end
					end
				end
			end
		end
		return false
	end
	local function unbindTool(tool)
		local connection = bound[tool]
		if connection then
			bound[tool] = nil
			connection:Disconnect()
			if not tool.Enabled then
				tool.Enabled = true
			end
		end
	end
	local function onChildAdded(child)
		if not child:IsA("Tool") then
			return
		end
		if bound[child] then
			return
		end
		local stats = mod_J.lookup(weaponStats, child.Name)
		if not stats then
			return
		end
		if child.Enabled then
			child.Enabled = false
		end
		bound[child] = mouse.Button1Down:Connect(function()
			shoot(child, stats)
		end)
	end
	local function onChildRemoved(child)
		if child:IsA("Tool") then
			unbindTool(child)
		end
	end
	local function onCharacterAdded(character)
		local maid = controller._characterMaid
		maid:DoCleaning()
		for tool in bound do
			if tool.Parent ~= character then
				unbindTool(tool)
			end
		end
		maid:GiveTask(character.ChildAdded:Connect(onChildAdded))
		maid:GiveTask(character.ChildRemoved:Connect(onChildRemoved))
		for _, child in ipairs(character:GetChildren()) do
			onChildAdded(child)
		end
	end
	local function onHeartbeat()
		local character = localPlayer.Character
		local tool = character and character:FindFirstChildOfClass("Tool")
		local handle = tool and tool:FindFirstChild("Handle")
		local mainEvent = replicatedStorage:FindFirstChild("MainEvent")
		if not character or not handle or not handle:IsA("BasePart") or not mainEvent or not mainEvent:IsA("RemoteEvent") then
			return
		end
		updateFilters(character)
		local position = handle.Position
		local delta = getAimPoint() - position
		if delta.Magnitude < 0.001 then
			return
		end
		local unit = delta.Unit
		local result = workspace:Raycast(position, unit * 200, shotParams)
		local hitInstance = result and result.Instance
		local hitPosition = if result then result.Position else position + unit * 200
		local rootPart = hitInstance and hitInstance.AssemblyRootPart
		aimOffset.thePart = hitInstance
		aimOffset.theOffset = if hitInstance then hitInstance.CFrame:PointToObjectSpace(hitPosition) else nil
		mainEvent:FireServer("MousePosUpdate", aimOffset, hitPosition, if rootPart then rootPart.AssemblyLinearVelocity else zero)
		aimOffset.thePart = nil
	end
	local function watchAimViewer(maid)
		local requests = replicatedStorage:WaitForChild("AIMVIEWER_REQUESTS", 30)
		if not requests then
			return
		end
		local aimMaid = controller._aimMaid
		local function update()
			if requests:FindFirstChild(localPlayer.Name) ~= nil then
				if not aimMaid.heartbeat then
					aimMaid.heartbeat = runService.Heartbeat:Connect(onHeartbeat)
				end
			elseif aimMaid.heartbeat then
				aimMaid.heartbeat = nil
			end
		end
		maid:GiveTask(requests.ChildAdded:Connect(update))
		maid:GiveTask(requests.ChildRemoved:Connect(update))
		update()
	end
	controller.start = function(maid)
		mod_ah.range = function(tool)
			if mod_J.lookup(weaponStats, tool.Name) then
				return 199.5
			end
			return nil
		end
		mod_O.resolve = resolveTarget
		mod_ah.fire = function(tool)
			local stats = mod_J.lookup(weaponStats, tool.Name)
			return stats ~= nil and shoot(tool, stats)
		end
		maid:GiveTask(localPlayer.CharacterAdded:Connect(onCharacterAdded))
		if localPlayer.Character then
			onCharacterAdded(localPlayer.Character)
		end
		maid:GiveTask(task.spawn(watchAimViewer, maid))
		maid:GiveTask(function()
			mod_ah.fire = nil
			mod_ah.range = nil
			mod_O.resolve = nil
			controller._characterMaid:DoCleaning()
			controller._aimMaid:DoCleaning()
			for tool in bound do
				unbindTool(tool)
			end
			table.clear(hits)
			table.clear(pool)
		end)
	end
	return controller
end
glory.bD = function()
	local mod_d = glory.d()
	local runService = mod_d.get("RunService")
	local userInputService = mod_d.get("UserInputService")
	local workspace = mod_d.get("Workspace")
	local function setCanReload(character, canReload)
		local scriptInstance = character:FindFirstChild("Script")
		if scriptInstance then
			local reloadFlag = scriptInstance:FindFirstChild("CAN_RELOAD")
			if reloadFlag and reloadFlag:IsA("BoolValue") then
				if reloadFlag.Value == canReload then
					return
				end
				reloadFlag.Value = canReload
			end
		end
	end
	return {
		apply = function(character, reloadTarget, origin, targetPosition, raycastParams, _unused, maxDistance)
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
			if not humanoid or not humanoidRootPart then
				return
			end
			if not humanoidRootPart:IsA("BasePart") then
				return
			end
			local toTarget = targetPosition - origin
			if toTarget.Magnitude < 0.001 then
				return
			end
			local direction = toTarget.Unit * maxDistance
			local raycastResult = workspace:Raycast(origin, direction, raycastParams)
			local hitPosition
			if raycastResult then
				hitPosition = raycastResult.Position
			else
				hitPosition = origin + direction
			end
			local offset = hitPosition - humanoidRootPart.Position
			if userInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
				local currentCamera = workspace.CurrentCamera
				if currentCamera then
					local rightVector = currentCamera.CFrame.RightVector
					offset = offset - rightVector * offset:Dot(rightVector)
				end
			end
			if offset.Magnitude < 0.001 then
				return
			end
			local aimDirection = -offset.Unit
			local horizontalAim = Vector3.new(aimDirection.X, 0, aimDirection.Z)
			if horizontalAim.Magnitude < 0.001 then
				return
			end
			local launchDirection = (horizontalAim.Unit + Vector3.new(0, aimDirection.Y * 2, 0)).Unit
			if launchDirection.Y < 0 and humanoid.FloorMaterial ~= Enum.Material.Air then
				launchDirection = Vector3.new(launchDirection.X, 0, launchDirection.Z).Unit
			end
			local launchVelocity = launchDirection * 95
			if raycastResult then
				if (origin - hitPosition).Magnitude > 30 then
					launchVelocity = launchVelocity * 0.25
				elseif humanoid.FloorMaterial ~= Enum.Material.Air then
					launchVelocity = launchVelocity * 1.5
				end
			else
				launchVelocity = launchVelocity * 0.25
			end
			setCanReload(reloadTarget, false)
			humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
			local bodyVelocity = Instance.new("BodyVelocity")
			bodyVelocity:SetAttribute("AllowedBM", true)
			bodyVelocity.Name = "IgnoredVelocity"
			bodyVelocity.MaxForce = Vector3.new(7000000, 7000000, 7000000)
			bodyVelocity.Velocity = launchVelocity
			bodyVelocity.Parent = humanoidRootPart
			os.clock()
			local horizontalVelocity = Vector3.new(launchVelocity.X, 0, launchVelocity.Z)
			if horizontalVelocity.Magnitude > 0.001 then
				local horizontalBoost = horizontalVelocity.Unit * 25
			end
			local gravity = workspace.Gravity
			local heartbeatConnection = runService.Heartbeat:Connect(nil)
		end,
	}
end
glory.bE = function()
	local mod_d = glory.d()
	local debris = mod_d.get("Debris")
	local httpService = mod_d.get("HttpService")
	local replicatedStorage = mod_d.get("ReplicatedStorage")
	local tweenService = mod_d.get("TweenService")
	local workspace = mod_d.get("Workspace")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local playingState = Enum.PlaybackState.Playing
	local random = Random.new()
	local function toColorSequence(keypoints)
		return ColorSequence.new(keypoints)
	end
	local noTransparency = NumberSequence.new(0)
	local fullTransparency = NumberSequence.new(1)
	local defaultColorSequence = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 242, 90)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 209, 41)),
	})
	local config = {}
	config.None = { color = defaultColorSequence }
	config.Red = { color = toColorSequence(Color3.fromRGB(255, 0, 0)) }
	config.Blue = { color = toColorSequence(Color3.fromRGB(0, 170, 255)) }
	config.Orange = { color = toColorSequence(Color3.fromRGB(255, 85, 0)) }
	config.Green = { color = toColorSequence(Color3.fromRGB(0, 255, 0)) }
	config.Arctic = { color = toColorSequence(Color3.fromRGB(170, 255, 255)), opaque = true }
	config["Blacksteel Dragon"] = { color = toColorSequence(Color3.fromRGB(85, 170, 255)), opaque = true }
	config["Black Cat"] = {
		color = toColorSequence(Color3.fromRGB(41, 255, 36)),
		opaque = true,
		texture = "rbxassetid://12781848822",
		textureSpeed = 10,
		width1 = 1,
	}
	config.Cupid = { color = toColorSequence(Color3.fromRGB(237, 148, 255)), opaque = true, brightness = 3 }
	config.Beta = {
		color = toColorSequence(Color3.fromRGB(255, 102, 204)),
		opaque = true,
		shrink = { 0.25, 0.07, 0.01, 0.01, 0.03 },
	}
	config.Hallows = { color = toColorSequence(Color3.fromRGB(255, 120, 2)), opaque = true, brightness = 2.5 }
	config.Kirumi = { color = toColorSequence(Color3.fromRGB(160, 92, 255)), opaque = true, brightness = 5 }
	config.Kitty = {
		color = toColorSequence(Color3.fromRGB(237, 148, 255)),
		opaque = true,
		brightness = 3,
		shrink = { 0.15, 0.15, 0.05, 0.025, 0.022222222222222223 },
	}
	config.Rainbow = { color = toColorSequence(Color3.fromRGB(255, 0, 0)), opaque = true }
	config.Lightning = { hidden = true, lightning = true }
	local opaqueSkins = {}
	opaqueSkins.Arctic = true
	opaqueSkins["Blacksteel Dragon"] = true
	opaqueSkins["Black Cat"] = true
	opaqueSkins.Cupid = true
	local beamColor = Color3.fromRGB(255, 242, 90)
	local flashCells = {
		Vector2.new(0, 0),
		Vector2.new(512, 0),
		Vector2.new(0, 512),
		Vector2.new(512, 512),
	}
	local M = {}
	M._flashes = setmetatable({}, { __mode = "k" })
	M._equippedJson = nil
	M._equipped = nil
	M._inventoryJson = nil
	M._inventory = nil
	local function decodeJson(text)
		local ok, decoded = pcall(httpService.JSONDecode, httpService, text)
		if not ok then
			return nil
		end
		if type(decoded) ~= "table" then
			return nil
		end
		return decoded
	end
	local function shrinkBeam(beam, steps)
		local firstWidth = steps[1]
		beam.Width0 = steps[1]
		beam.Width1 = firstWidth
		task.wait(0.05)
		local secondWidth = steps[2]
		beam.Width0 = steps[2]
		beam.Width1 = secondWidth
		while beam.Parent do
			beam.Width0 = beam.Width0 - steps[3]
			beam.Width1 = beam.Width1 - steps[4]
			task.wait(steps[5])
		end
	end
	local function applyBeamStyle(beam, styleName)
		local style = config[styleName]
		if not style then
			return
		end
		if style.color then
			beam.Color = style.color
		end
		if style.hidden then
			beam.Transparency = fullTransparency
		end
		if style.opaque then
			beam.Transparency = noTransparency
		end
		if style.brightness then
			beam.Brightness = style.brightness
		end
		if style.texture then
			beam.Texture = style.texture
			beam.TextureSpeed = style.textureSpeed
			beam.Width1 = style.width1
		end
		if style.shrink then
			task.spawn(shrinkBeam, beam, style.shrink)
		end
	end
	local function flickerLight(light)
		light.Range = 11.5
		task.wait(0.05)
		light.Range = 14.5
		task.wait(0.1)
		light.Range = 11.5
		task.wait(0.05)
		light.Range = 14
		task.wait(0.1)
		light.Range = 0
	end
	local function emitParticles(template, category, subcategory, attachmentName)
		local mainModule = replicatedStorage:FindFirstChild("MainModule")
		if not mainModule then
			return
		end
		local skinParticles = mainModule:FindFirstChild("SkinParticles")
		if not skinParticles then
			return
		end
		local categoryFolder = skinParticles:FindFirstChild(category)
		if not categoryFolder then
			return
		end
		local source = categoryFolder:FindFirstChild(subcategory)
		if not source then
			return
		end
		local holder = template:Clone()
		debris:AddItem(holder, 3)
		for _, child in holder:GetChildren() do
			if not child:IsA("Attachment") then
				child:Destroy()
			end
		end
		holder.Parent = workspace:FindFirstChild("Ignored") or workspace
		local attachment = holder:FindFirstChild(attachmentName)
		if not attachment then
			return
		end
		for _, emitter in source:GetChildren() do
			local emitterClone = emitter:Clone()
			emitterClone.Parent = attachment
			if emitterClone:IsA("ParticleEmitter") then
				emitterClone:Emit(10)
			end
		end
	end
	local function buildBeamPoints(from, to)
		local delta = to - from
		local length = delta.Magnitude
		local segments = math.clamp(math.floor(length / 2.5), 3, 12)
		local lookFrame = CFrame.lookAt(from, to)
		local rightVector = lookFrame.RightVector
		local upVector = lookFrame.UpVector
		local jitter = 0.55 * math.min(1, length / 10)
		local points = table.create(segments + 1)
		points[1] = from
		for i = 1, segments - 1 do
			points[i + 1] = from + delta * (i / segments) + rightVector * random:NextNumber(-jitter, jitter) + upVector * random:NextNumber(-jitter, jitter)
		end
		points[segments + 1] = to
		return points
	end
	local function orientSegment(part, from, to)
		local length = (to - from).Magnitude
		if length < 0.001 then
			part.Size = Vector3.new(0.12, 0.12, 0.05)
			part.CFrame = CFrame.new(from)
		else
			part.Size = Vector3.new(0.12, 0.12, length)
			part.CFrame = CFrame.lookAt((from + to) * 0.5, to)
		end
	end
	local function fadeBeamSegments(folder, segments, from, to)
		task.wait(0.05)
		if not folder.Parent then
			return
		end
		local points = buildBeamPoints(from, to)
		for index, segment in segments do
			orientSegment(segment, points[index], points[index + 1])
		end
		for step = 1, 8 do
			task.wait(0.03)
			if not folder.Parent then
				return
			end
			for _, segment in segments do
				segment.Transparency = step / 8
			end
		end
		folder:Destroy()
	end
	local function drawLightning(from, to)
		if (to - from).Magnitude < 0.1 then
			return
		end
		local points = buildBeamPoints(from, to)
		local folder = Instance.new("Folder")
		local segments = table.create(#points - 1)
		folder.Name = "\000"
		for i = 1, #points - 1 do
			local part = Instance.new("Part")
			part.Anchored = true
			part.CanCollide = false
			part.CanQuery = false
			part.CanTouch = false
			part.CastShadow = false
			part.Material = Enum.Material.Neon
			part.Color = beamColor
			orientSegment(part, points[i], points[i + 1])
			part.Parent = folder
			segments[i] = part
		end
		folder.Parent = workspace:FindFirstChild("Ignored") or workspace
		debris:AddItem(folder, 0.45)
		task.spawn(fadeBeamSegments, folder, segments, from, to)
	end
	local function getFlash(label, image)
		local cache = M._flashes
		local flash = cache[label]
		if flash and flash.image == image then
			return flash
		end
		local newFlash = {
			image = image,
			count = 0,
			playing = false,
			cell = random:NextInteger(1, #flashCells),
			pre = tweenService:Create(image, TweenInfo.new(0.1), { ImageTransparency = 0.45, Size = UDim2.new(0.25, 0, 0.25, 0) }),
			preOut = tweenService:Create(image, TweenInfo.new(0.1), { ImageTransparency = 1, Size = UDim2.new(0, 0, 0, 0) }),
			main = tweenService:Create(image, TweenInfo.new(0.125), { ImageTransparency = 0.45, Size = UDim2.new(1, 0, 1, 0) }),
			mainOut = tweenService:Create(image, TweenInfo.new(0.125), { ImageTransparency = 1 }),
		}
		cache[label] = newFlash
		return newFlash
	end
	local function isIdle(flash)
		return flash.main.PlaybackState ~= playingState and flash.mainOut.PlaybackState ~= playingState
	end
	local function tickFlashCount(flash)
		repeat
			flash.count = flash.count - 0.015
			task.wait(0.015)
		until flash.count <= 0
		flash.playing = false
	end
	local function playFlashIn(flash)
		local image = flash.image
		flash.cell = flash.cell % #flashCells + 1
		image.ImageRectOffset = flashCells[flash.cell]
		image.Size = UDim2.new(0, 0, 0, 0)
		image.ImageTransparency = 1
		flash.pre:Play()
		task.wait(0.1)
		if isIdle(flash) then
			flash.preOut:Play()
		end
	end
	local function playFlashMain(flash)
		if flash.count > 0.6 then
			return
		end
		flash.main:Play()
		task.wait(0.275)
		if isIdle(flash) then
			flash.mainOut:Play()
		end
	end
	M.beamName = function(tool, fallbackName)
		local dataFolder = localPlayer:FindFirstChild("DataFolder")
		local bulletBeams
		if dataFolder then
			bulletBeams = dataFolder:FindFirstChild("InventoryData")
			dataFolder = dataFolder:FindFirstChild("EquippedBulletBeams")
			if bulletBeams then
				bulletBeams = bulletBeams:FindFirstChild("BulletBeams")
			end
		else
			bulletBeams = dataFolder
		end
		local result = "None"
		if dataFolder and bulletBeams and dataFolder:IsA("StringValue") and bulletBeams:IsA("StringValue") then
			if M._equippedJson ~= dataFolder.Value then
				M._equippedJson = dataFolder.Value
				M._equipped = decodeJson(dataFolder.Value)
			end
			if M._inventoryJson ~= bulletBeams.Value then
				M._inventoryJson = bulletBeams.Value
				M._inventory = decodeJson(bulletBeams.Value)
			end
			local equippedEntry = M._equipped
			local inventoryTable = M._inventory
			if equippedEntry then
				equippedEntry = equippedEntry[tool.Name]
			end
			if not inventoryTable then
				local inventoryName = "None"
				if type(inventoryTable) == "table" and type(inventoryTable.Name) == "string" then
					inventoryName = inventoryTable.Name
				end
				if inventoryName ~= "None" then
					return inventoryName
				end
				if opaqueSkins[fallbackName] then
					return fallbackName
				end
				return inventoryName
			end
			if equippedEntry ~= nil then
				inventoryTable = inventoryTable[equippedEntry]
			else
				inventoryTable = false
			end
			if type(inventoryTable) == "table" then
				result = "None"
				if type(inventoryTable.Name) == "string" then
					result = inventoryTable.Name
				end
				if result ~= "None" then
					return result
				end
			end
		end
		if opaqueSkins[fallbackName] then
			return fallbackName
		end
		return result
	end
	M.drawBeam = function(startPosition, endPosition, styleName, particleSet, withMuzzle)
		local bulletRays = replicatedStorage:FindFirstChild("BULLET_RAYS")
		if not bulletRays then
			return nil
		end
		local beam = bulletRays:Clone()
		local startAttachment = beam:FindFirstChild("START_ATTACHMENT")
		local endAttachment = beam:FindFirstChild("END_ATTACHMENT")
		local gunBeam = beam:FindFirstChild("GunBeam")
		local pointLight = beam:FindFirstChild("PointLight")
		if beam:IsA("BasePart") then
			beam.Position = startPosition
		end
		if startAttachment then
			if startAttachment:IsA("Attachment") then
				startAttachment.WorldPosition = startPosition
				if endAttachment and endAttachment:IsA("Attachment") then
					endAttachment.WorldPosition = endPosition
				end
			end
		elseif endAttachment and endAttachment:IsA("Attachment") then
			endAttachment.WorldPosition = endPosition
		end
		beam.Parent = workspace:FindFirstChild("Ignored") or workspace
		if gunBeam and gunBeam:IsA("Beam") then
			applyBeamStyle(gunBeam, styleName)
		end
		local style = config[styleName]
		if style and style.lightning then
			drawLightning(startPosition, endPosition)
		end
		debris:AddItem(beam, 0.4)
		if withMuzzle then
			emitParticles(beam, "MuzzleParticles", particleSet, "START_ATTACHMENT")
		end
		emitParticles(beam, "HitParticles", particleSet, "END_ATTACHMENT")
		if pointLight and pointLight:IsA("PointLight") then
			task.spawn(flickerLight, pointLight)
		end
		return beam
	end
	M.drawDeflect = function(template, impactPosition, originPosition, raycastParams, maxDistance)
		local deflectDirection = (impactPosition + Vector3.new(random:NextNumber(-45, 45), random:NextNumber(-5, 5), random:NextNumber(-45, 45)) - originPosition).Unit * (maxDistance - (impactPosition - originPosition).Magnitude)
		local raycastResult = workspace:Raycast(originPosition, deflectDirection, raycastParams)
		local deflect = template:Clone()
		local startAttachment = deflect:FindFirstChild("START_ATTACHMENT")
		local endAttachment = deflect:FindFirstChild("END_ATTACHMENT")
		local gunBeam = deflect:FindFirstChild("GunBeam")
		debris:AddItem(deflect, 0.4)
		if deflect:IsA("BasePart") then
			deflect.Position = originPosition
		end
		if gunBeam and gunBeam:IsA("Beam") then
			gunBeam.Width0 = 0.1
		end
		if startAttachment and startAttachment:IsA("Attachment") then
			startAttachment.WorldPosition = originPosition
		end
		if endAttachment and endAttachment:IsA("Attachment") then
			local endPosition
			if raycastResult then
				endPosition = raycastResult.Position
			else
				endPosition = originPosition + deflectDirection
			end
			endAttachment.WorldPosition = endPosition
		end
		deflect.Parent = workspace:FindFirstChild("Ignored") or workspace
	end
	M.playBlood = function(position)
		local assets = replicatedStorage:FindFirstChild("Assets")
		if not assets then
			return
		end
		local particles = assets:FindFirstChild("Particles")
		if not particles then
			return
		end
		local bloodParticle = particles:FindFirstChild("BloodParticle")
		if not bloodParticle then
			return
		end
		local bloodEffect = bloodParticle:Clone()
		debris:AddItem(bloodEffect, 1)
		if bloodEffect:IsA("BasePart") then
			bloodEffect.Position = position
		end
		bloodEffect.Parent = workspace:FindFirstChild("Ignored") or workspace
		local blood = bloodEffect:FindFirstChild("Blood")
		if not blood then
			return
		end
		for _, emitter in blood:GetChildren() do
			if emitter:IsA("ParticleEmitter") then
				emitter:Emit(10)
			end
		end
	end
	M.flashMuzzle = function(key, model)
		local shootParticle = model:FindFirstChild("SHOOT_BBGUI_PARTICLE")
		if shootParticle then
			for _, emitter in shootParticle:GetChildren() do
				if emitter:IsA("ParticleEmitter") then
					emitter:Emit(emitter:GetAttribute("EmitCount") or 1)
				end
			end
		end
		local shootGui = model:FindFirstChild("ShootBBGUI")
		if shootGui then
			local shoot = shootGui:FindFirstChild("Shoot")
			if shoot then
				if not shoot:IsA("ImageLabel") then
					return
				end
				local flash = getFlash(key, shoot)
				flash.count = math.min(flash.count + 0.6, 1)
				for _, tween in { flash.pre, flash.preOut, flash.main, flash.mainOut } do
					if tween.PlaybackState == playingState then
						tween:Cancel()
					end
				end
				shoot.Size = UDim2.new(0, 0, 0, 0)
				shoot.ImageTransparency = 1
				if flash.playing then
					return
				end
				flash.playing = true
				task.spawn(tickFlashCount, flash)
				if flash.count > 0.6 then
					return
				end
				task.delay(0.1, playFlashIn, flash)
				task.delay(0.275, playFlashMain, flash)
			end
		end
	end
	M.playSound = function(sound, parent)
		if not sound then
			return
		end
		if not sound:IsA("Sound") then
			return
		end
		local soundClone = sound:Clone()
		debris:AddItem(soundClone, 2)
		soundClone.Parent = parent
		soundClone:Play()
	end
	M.explode = function(position)
		local flintlockExplosion = replicatedStorage:FindFirstChild("FlintlockExplosion")
		if not flintlockExplosion then
			return
		end
		local explosion = flintlockExplosion:Clone()
		debris:AddItem(explosion, 3)
		if explosion:IsA("BasePart") then
			explosion.Position = position
		end
		explosion.Parent = workspace:FindFirstChild("Ignored") or workspace
		local attachment = explosion:FindFirstChild("Attachment")
		if not attachment then
			return
		end
		for _, emitter in attachment:GetChildren() do
			if emitter:IsA("ParticleEmitter") then
				emitter:Emit(10)
			end
		end
	end
	return M
end
glory.bG = function()
	local mod_i = glory.i()
	local mod_d = glory.d()
	local mod_af = glory.af()
	local debris = mod_d.get("Debris")
	local httpService = mod_d.get("HttpService")
	local players = mod_d.get("Players")
	local replicatedStorage = mod_d.get("ReplicatedStorage")
	local runService = mod_d.get("RunService")
	local workspaceService = mod_d.get("Workspace")
	local localPlayer = players.LocalPlayer
	local mouse = localPlayer:GetMouse()
	local exclude = Enum.RaycastFilterType.Exclude
	local trailOffset0 = Vector3.new(0, 0, 1.1670000553131104)
	local trailOffset1 = Vector3.new(0, 0, -1.1480000019073486)
	local blockedStates = { "FROZEN", "K.O", "Attacking_CLIENT", "Reloading_CLIENT" }
	local trailColors = {
		Beta = ColorSequence.new(Color3.fromRGB(255, 102, 204)),
		Fishbone = ColorSequence.new(Color3.fromRGB(170, 0, 0)),
		Nightblade = ColorSequence.new(Color3.fromRGB(85, 85, 255)),
	}
	local defaultTrailColor = ColorSequence.new(Color3.fromRGB(255, 255, 255))
	local trailWidth = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.075),
		NumberSequenceKeypoint.new(1, 0),
	})
	local trailTransparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.5),
		NumberSequenceKeypoint.new(1, 1),
	})
	local M = {}
	M._characterMaid = mod_i.new()
	M._toolMaid = mod_i.new()
	M._tool = nil
	M._params = RaycastParams.new()
	M._filter = table.create(3)
	M._filterCharacter = nil
	M._filterIgnored = nil
	M._filterCamera = nil
	local params = M._params
	params.FilterType = exclude
	params.IgnoreWater = true
	local function updateFilter(character)
		local ignored = workspaceService:FindFirstChild("Ignored")
		local camera = workspaceService.CurrentCamera
		if M._filterCharacter == character and M._filterIgnored == ignored and M._filterCamera == camera then
			return
		end
		M._filterCharacter = character
		M._filterIgnored = ignored
		M._filterCamera = camera
		local filter = M._filter
		table.clear(filter)
		filter[1] = character
		if ignored then
			filter[#filter + 1] = ignored
		end
		if camera then
			filter[#filter + 1] = camera
		end
		params.FilterDescendantsInstances = filter
	end
	local function throwStateOf(instance)
		local throwState = instance:FindFirstChild("THROW_STATE")
		if throwState and throwState:IsA("ValueBase") then
			return throwState
		end
		return nil
	end
	local function isThrowEnabled(instance)
		local throwState = throwStateOf(instance)
		return throwState ~= nil and throwState.Value ~= false
	end
	local function canThrow(character, bodyEffects)
		for _, stateName in blockedStates do
			local state = bodyEffects:FindFirstChild(stateName)
			if state and state.Value == true then
				return false
			end
		end
		local grabbed = bodyEffects:FindFirstChild("Grabbed")
		if grabbed and grabbed.Value ~= nil then
			return false
		end
		if character:FindFirstChild("GRABBING_CONSTRAINT") then
			return false
		end
		local anticheatEffects = bodyEffects:FindFirstChild("AnticheatEffects")
		if anticheatEffects then
			local suspended = anticheatEffects:FindFirstChild("INTERACTION_SUSPENDED")
			if suspended and type(suspended.Value) == "number" and 0 < suspended.Value - workspaceService:GetServerTimeNow() then
				return false
			end
		end
		local upperTorso = character:FindFirstChild("UpperTorso")
		if upperTorso then
			upperTorso = upperTorso:FindFirstChild("RootEffect")
		end
		return not upperTorso
	end
	local function aimPoint()
		local position = mod_af.position(true)
		if position then
			local lead = mod_af.lead()
			if lead then
				return position + lead
			end
			return position
		end
		local unitRay = mouse.UnitRay
		local result = workspaceService:Raycast(unitRay.Origin, unitRay.Direction * 1000, params)
		if result then
			return result.Position
		end
		return unitRay.Origin + unitRay.Direction * 1000
	end
	local function playSound(sound, parent, lifetime)
		if not sound or not sound:IsA("Sound") then
			return
		end
		local clone = sound:Clone()
		debris:AddItem(clone, lifetime)
		clone.Parent = parent
		clone:Play()
	end
	local function findSound(name)
		local assets = replicatedStorage:FindFirstChild("Assets")
		if assets then
			assets = assets:FindFirstChild("Sounds")
			if assets then
				return assets:FindFirstChild(name)
			end
		end
		return assets
	end
	local function isPartOf(part, model)
		if part == nil then
			return false
		end
		if part == model then
			return true
		end
		return part:IsDescendantOf(model)
	end
	local function sanitizeClone(model)
		for _, descendant in model:GetDescendants() do
			if descendant:IsA("JointInstance") or descendant:IsA("WeldConstraint") then
				if isPartOf(descendant.Part0, model) then
					if isPartOf(descendant.Part1, model) then
						if not descendant.Enabled then
							descendant.Enabled = true
						end
					else
						descendant:Destroy()
					end
				else
					descendant:Destroy()
				end
			else
				if not descendant:IsA("BasePart") then
					continue
				end
				descendant.Anchored = false
				descendant.CanCollide = false
				descendant.CanQuery = false
				descendant.CanTouch = false
				descendant.Massless = true
			end
		end
	end
	local function spawnKnifeTrail(character, tool, handle, position, direction, guid)
		local knifeSkin = tool:FindFirstChild("KnifeSkin")
		local skinName
		if knifeSkin and knifeSkin:IsA("StringValue") then
			skinName = knifeSkin.Value
		else
			skinName = "None"
		end
		local clone = handle:Clone()
		debris:AddItem(clone, 5)
		sanitizeClone(clone)
		local attachment0 = Instance.new("Attachment")
		attachment0.Position = trailOffset0
		attachment0.Parent = clone
		local attachment1 = Instance.new("Attachment")
		attachment1.Position = trailOffset1
		attachment1.Parent = clone
		local trail = Instance.new("Trail")
		trail.Attachment0 = attachment0
		trail.Attachment1 = attachment1
		trail.FaceCamera = true
		trail.Lifetime = 0.5
		trail.WidthScale = trailWidth
		trail.Transparency = trailTransparency
		trail.Brightness = 1
		trail.LightEmission = 1
		trail.Color = trailColors[skinName] or defaultTrailColor
		trail.Parent = clone
		clone.CFrame = CFrame.new(position, position + direction)
		clone.Anchored = true
		clone.CanCollide = false
		clone.Name = guid
		clone.Parent = workspaceService:FindFirstChild("Ignored") or workspaceService
		local upperTorso = character:FindFirstChild("UpperTorso")
		if upperTorso then
			playSound(findSound("ThrowKnife"), upperTorso, 1)
		end
		runService.Heartbeat:Connect(nil)
	end
	local function throwKnife(tool)
		local character = localPlayer.Character
		if not character then
			return
		end
		if tool.Parent ~= character then
			return
		end
		if not isThrowEnabled(tool) then
			return
		end
		local bodyEffects = character:FindFirstChild("BodyEffects")
		local rightHand = character:FindFirstChild("RightHand")
		local handle = tool:FindFirstChild("Handle")
		local mainEvent = replicatedStorage:FindFirstChild("MainEvent")
		if not bodyEffects then
			return
		end
		if not rightHand or not rightHand:IsA("BasePart") then
			return
		end
		if not handle or not handle:IsA("BasePart") then
			return
		end
		if not character:FindFirstChild("UpperTorso") then
			return
		end
		if not mainEvent or not mainEvent:IsA("RemoteEvent") then
			return
		end
		if not canThrow(character, bodyEffects) then
			return
		end
		local attacking = bodyEffects:FindFirstChild("Attacking_CLIENT")
		if attacking and attacking:IsA("ValueBase") then
			attacking.Value = true
			task.delay(0.2, function()
				if attacking.Parent then
					attacking.Value = false
				end
			end)
		end
		updateFilter(character)
		local position = rightHand.Position
		local aim = aimPoint()
		if (aim - position).Magnitude < 0.05 then
			local camera = workspaceService.CurrentCamera
			local look
			if camera then
				look = camera.CFrame.LookVector
			else
				look = Vector3.zAxis
			end
			aim = position + look * 10
		end
		local direction = (aim - position).Unit
		local guid = httpService:GenerateGUID()
		local mainBindedEvent = replicatedStorage:FindFirstChild("MainBindedEvent")
		if mainBindedEvent and mainBindedEvent:IsA("BindableEvent") then
			mainBindedEvent:Fire("PlayAnimation", "ThrowKnife")
		end
		mainEvent:FireServer("KnifeInteraction", "Throw", { direction, position }, guid)
		spawnKnifeTrail(character, tool, handle, position, direction, guid)
	end
	local function syncToolEnabled(tool)
		local enabled = not isThrowEnabled(tool)
		if tool.Enabled ~= enabled then
			tool.Enabled = enabled
		end
	end
	local function resetTool()
		local tool = M._tool
		M._toolMaid:DoCleaning()
		M._tool = nil
		if tool and not tool.Enabled then
			tool.Enabled = true
		end
	end
	local function onChildAdded(child)
		if not child:IsA("Tool") then
			return
		end
		if child.Name ~= "[Knife]" then
			return
		end
		if M._tool == child then
			return
		end
		resetTool()
		local maid = M._toolMaid
		M._tool = child
		local function bindThrowState(instance)
			if instance.Name ~= "THROW_STATE" or not instance:IsA("ValueBase") then
				return
			end
			maid:GiveTask(instance.Changed:Connect(function()
				syncToolEnabled(child)
			end))
		end
		local throwState = throwStateOf(child)
		if throwState then
			bindThrowState(throwState)
		else
			maid:GiveTask(child.ChildAdded:Connect(function(instance)
				bindThrowState(instance)
				syncToolEnabled(child)
			end))
		end
		maid:GiveTask(mouse.Button1Down:Connect(function()
			throwKnife(child)
		end))
		syncToolEnabled(child)
	end
	local function onChildRemoved(child)
		if child == M._tool then
			resetTool()
		end
	end
	local function onCharacterAdded(character)
		local maid = M._characterMaid
		maid:DoCleaning()
		resetTool()
		maid:GiveTask(character.ChildAdded:Connect(onChildAdded))
		maid:GiveTask(character.ChildRemoved:Connect(onChildRemoved))
		for _, child in character:GetChildren() do
			onChildAdded(child)
		end
	end
	M.start = function(maid)
		maid:GiveTask(localPlayer.CharacterAdded:Connect(onCharacterAdded))
		if localPlayer.Character then
			onCharacterAdded(localPlayer.Character)
		end
		maid:GiveTask(function()
			M._characterMaid:DoCleaning()
			resetTool()
		end)
	end
	return M
end
glory.bK = function()
	local mod_bI = glory.bI()
	local mod_bH = glory.bH()
	local mod_i = glory.i()
	local mod_bJ = glory.bJ()
	local mod_d = glory.d()
	local mod_J = glory.J()
	local debris = mod_d.get("Debris")
	local replicatedStorage = mod_d.get("ReplicatedStorage")
	local workspace = mod_d.get("Workspace")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local skinOffsets = {}
	skinOffsets["tacticalshotgun:adurite"] = CFrame.Angles(0, 3.141592653589793, 0)
	skinOffsets["tacticalshotgun:arsenic"] = CFrame.Angles(0, 3.141592653589793, 0)
	skinOffsets["tacticalshotgun:binary"] = CFrame.Angles(0, 3.141592653589793, 0)
	skinOffsets["tacticalshotgun:blackice"] = CFrame.Angles(0, 3.141592653589793, 0)
	skinOffsets["tacticalshotgun:floral"] = CFrame.Angles(0, 3.141592653589793, 0)
	skinOffsets["tacticalshotgun:helldragon"] = CFrame.Angles(0, 3.141592653589793, 0)
	skinOffsets["tacticalshotgun:hellokitty"] = CFrame.Angles(0, 3.141592653589793, 0)
	skinOffsets["tacticalshotgun:hexagram"] = CFrame.Angles(0, 3.141592653589793, 0)
	skinOffsets["tacticalshotgun:shiryusbreath"] = CFrame.Angles(0, 3.141592653589793, 0)
	skinOffsets["tacticalshotgun:snowdragon"] = CFrame.Angles(0, 3.141592653589793, 0)
	skinOffsets["tacticalshotgun:void"] = CFrame.Angles(0, 3.141592653589793, 0)
	skinOffsets["tacticalshotgun:volcanicashes"] = CFrame.Angles(0, 3.141592653589793, 0)
	local skinAnimations = {}
	skinAnimations.nightblade = {
		pullout = "rbxassetid://104071939529049",
		priority = Enum.AnimationPriority.Action,
	}
	skinAnimations.beta = {
		pullout = "rbxassetid://15861294915",
		priority = Enum.AnimationPriority.Action2,
	}
	skinAnimations.fishbone = {
		pullout = "rbxassetid://77483976701613",
		priority = Enum.AnimationPriority.Action,
	}
	skinAnimations.bitcoin = {
		pullout = "rbxassetid://139117822680996",
		priority = Enum.AnimationPriority.Action,
		sound = "rbxassetid://103156995730543",
		follow = "rbxassetid://103016302368485",
		followDelay = 0.2,
	}
	local handleNames = {}
	handleNames.DB_HANDLE = "[DoubleBarrel]"
	handleNames.REV_HANDLE = "[Revolver]"
	local M = {}
	M._applied = setmetatable({}, { __mode = "k" })
	M._containerMaid = mod_i.new()
	local appliedSkins = M._applied
	local function resolveSkin(name)
		local settings = mod_bH.settings()
		if settings then
			if settings.Enabled ~= true then
				return nil
			end
			local skin = mod_J.lookup(settings.Skins, name)
			if mod_bH.usable(skin) then
				return skin
			end
		end
		return nil
	end
	local function findChildByKey(parent, name)
		if parent then
			local child = parent:FindFirstChild(name)
			if child then
				return child
			end
			local normalized = mod_bH.key(name)
			for _, sibling in parent:GetChildren() do
				if mod_bH.key(sibling.Name) == normalized then
					return sibling
				end
			end
		end
		return nil
	end
	local function isKnifeName(name)
		if name == "[Knife]" then
			return true
		end
		return string.find(string.lower(name), "knife", 1, true) ~= nil
	end
	local function findSkinModel(category, name)
		if isKnifeName(category) then
			return findChildByKey(replicatedStorage:FindFirstChild("Knives"), name)
		end
		local container = replicatedStorage:FindFirstChild("Wraps")
		if container then
			local subfolder = container:FindFirstChild(category)
			if subfolder then
				container = subfolder
			else
				container = findChildByKey(container, category)
			end
		end
		return findChildByKey(container, name)
	end
	local function playAllAnimations(model)
		for _, descendant in model:GetDescendants() do
			if not (descendant:IsA("Animator") and descendant.Parent) then
				continue
			end
			local owner = descendant.Parent.Parent
			if not owner then
				continue
			end
			for _, animation in owner:GetDescendants() do
				if not animation:IsA("Animation") then
					continue
				end
				local ok, track = pcall(descendant.LoadAnimation, descendant, animation)
				if ok and track then
					track:Play()
				end
			end
		end
	end
	local function getAnimator()
		local character = localPlayer.Character
		if character then
			local humanoid = character:FindFirstChildOfClass("Humanoid")
			if humanoid then
				return humanoid:FindFirstChildOfClass("Animator")
			end
		end
		return nil
	end
	local function loadAnimation(animationId, priority)
		local animator = getAnimator()
		if not animator then
			return nil
		end
		if not animationId then
			return nil
		end
		local animation = Instance.new("Animation")
		animation.AnimationId = animationId
		local ok, track = pcall(animator.LoadAnimation, animator, animation)
		animation:Destroy()
		if not ok then
			return nil
		end
		if not track then
			return nil
		end
		track.Priority = priority
		track:Play()
		return track
	end
	local function playSound(soundId, parent)
		local sound = Instance.new("Sound")
		sound.SoundId = soundId
		debris:AddItem(sound, 3)
		sound.Parent = parent
		sound:Play()
	end
	local function playTimedAnimation(tool, state, animationId, priority, token)
		if not (state.equipToken ~= token or appliedSkins[tool] ~= state or tool.Parent ~= localPlayer.Character) then
			loadAnimation(animationId, priority)
		end
	end
	local function clearGrip(state)
		state.gripMaid:DoCleaning()
		local motor = state.motor
		if motor then
			state.motor = nil
			motor:Destroy()
		end
		local anchorWeld = state.anchorWeld
		if anchorWeld.Parent and not anchorWeld.Enabled then
			anchorWeld.Enabled = true
		end
	end
	local function getGripOffset(part, state)
		local rightGrip = part:FindFirstChild("RightGrip")
		if not (rightGrip and rightGrip:IsA("JointInstance") and rightGrip.Part1 == state.anchor) then
			return part.CFrame:ToObjectSpace(state.anchor.CFrame)
		end
		return rightGrip.C0 * rightGrip.C1:Inverse()
	end
	local function updateMotor(part, state)
		local motor = state.motor
		if motor and motor.Parent and part.Parent then
			local target = getGripOffset(part, state) * state.offset * state.jointOffset
			if motor.C0 ~= target then
				motor.C0 = target
			end
		end
	end
	local function trackGrip(tool, part, state)
		local gripMaid = state.gripMaid
		local function refresh()
			updateMotor(part, state)
		end
		local function onChildAdded(child)
			if child.Name ~= "RightGrip" then
				return
			end
			if not child:IsA("JointInstance") then
				return
			end
			gripMaid.c0 = child:GetPropertyChangedSignal("C0"):Connect(refresh)
			gripMaid.c1 = child:GetPropertyChangedSignal("C1"):Connect(refresh)
			gripMaid.part1 = child:GetPropertyChangedSignal("Part1"):Connect(refresh)
			refresh()
		end
		local rightGrip = part:FindFirstChild("RightGrip")
		if rightGrip then
			onChildAdded(rightGrip)
		end
		gripMaid.added = part.ChildAdded:Connect(onChildAdded)
		gripMaid.toolGrip = tool:GetPropertyChangedSignal("Grip"):Connect(function()
			refresh()
			task.defer(refresh)
		end)
	end
	local function weldHandle(tool, state, token)
		local character = tool.Parent
		if not character then
			return false
		end
		if character ~= localPlayer.Character then
			return false
		end
		local rightHand = character:FindFirstChild("RightHand")
		if not rightHand then
			rightHand = character:FindFirstChild("Right Arm")
			if not rightHand then
				return false
			end
		end
		if not rightHand:IsA("BasePart") then
			return false
		end
		for _ = 1, 30 do
			if rightHand:FindFirstChild("RightGrip") or state.equipToken ~= token then
				break
			end
			task.wait()
		end
		local joint = state.joint
		if state.equipToken ~= token then
			return false
		end
		if appliedSkins[tool] ~= state then
			return false
		end
		if tool.Parent ~= character then
			return false
		end
		if not joint.Parent then
			return false
		end
		clearGrip(state)
		local motor = Instance.new("Motor6D")
		motor.Name = "Handle.R"
		motor.Part0 = rightHand
		motor.Part1 = joint
		motor.C0 = getGripOffset(rightHand, state) * state.offset * state.jointOffset
		motor.C1 = CFrame.identity
		state.anchorWeld.Enabled = false
		joint.Name = "Handle.R"
		motor.Parent = joint
		state.motor = motor
		trackGrip(tool, rightHand, state)
		return true
	end
	local function setupToolAnimations(tool, skinModel, state)
		local maid = state.maid
		local trails = {}
		local equipSound = nil
		for _, descendant in skinModel:GetDescendants() do
			if descendant:IsA("Trail") then
				descendant.Enabled = false
				trails[#trails + 1] = descendant
			elseif descendant:IsA("Sound") and descendant.Name == "Equip" and not equipSound then
				equipSound = descendant
			end
		end
		local animationConfig = skinAnimations[mod_bH.key(state.skin)]
		local function stopHold()
			local holdTrack = state.holdTrack
			if holdTrack then
				state.holdTrack = nil
				holdTrack:Stop()
			end
		end
		maid:GiveTask(tool.Equipped:Connect(function()
			local currentState = state
			if appliedSkins[tool] ~= currentState then
				return
			end
			state.equipToken = state.equipToken + 1
			local token = state.equipToken
			if equipSound then
				equipSound:Play()
			elseif animationConfig and animationConfig.sound then
				local handle = tool:FindFirstChild("Handle")
				if handle then
					playSound(animationConfig.sound, handle)
				end
			end
			stopHold()
			local welded = weldHandle(tool, state, token)
			if not welded then
				return
			end
			if not animationConfig then
				return
			end
			local pulloutId = animationConfig.pullout
			local priority = animationConfig.priority
			loadAnimation(pulloutId, priority)
			local holdTrack = loadAnimation(animationConfig.pullout, Enum.AnimationPriority.Idle)
			state.holdTrack = holdTrack
			if not animationConfig.follow then
				return
			end
			local followDelay = animationConfig.followDelay
			if not followDelay then
				followDelay = 0
			end
			local followId = animationConfig.follow
			local followPriority = animationConfig.priority
			task.delay(followDelay, playTimedAnimation, tool, state, followId, followPriority, token)
		end))
		maid:GiveTask(tool.Unequipped:Connect(function()
			state.equipToken = state.equipToken + 1
			stopHold()
			clearGrip(state)
		end))
		maid:GiveTask(stopHold)
		maid:GiveTask(function()
			clearGrip(state)
		end)
		if tool.Parent == localPlayer.Character then
			state.equipToken = state.equipToken + 1
			task.spawn(weldHandle, tool, state, state.equipToken)
		end
		if #trails == 0 then
			return
		end
		local activationCount = 0
		local function setTrailsEnabled(enabled)
			for _, trail in trails do
				if trail.Parent and trail.Enabled ~= enabled then
					trail.Enabled = enabled
				end
			end
		end
		local function onActivated()
			if appliedSkins[tool] ~= state then
				return
			end
			activationCount = activationCount + 1
			local activation = activationCount
			setTrailsEnabled(true)
			task.delay(0.4, function()
				if not (activationCount ~= activation or appliedSkins[tool] ~= state) then
					setTrailsEnabled(false)
				end
			end)
		end
		maid:GiveTask(tool.Activated:Connect(onActivated))
		maid:GiveTask(tool:GetAttributeChangedSignal("Attacking"):Connect(function()
			if tool:GetAttribute("Attacking") then
				onActivated()
			end
		end))
	end
	local function restoreTool(tool)
		local state = appliedSkins[tool]
		if not state then
			return
		end
		appliedSkins[tool] = nil
		state.maid:DoCleaning()
		for part, transparency in state.hidden do
			if part.Parent and part.Transparency ~= transparency then
				part.Transparency = transparency
			end
		end
		if tool.Parent then
			tool:SetAttribute("SKIN", state.originalSkin)
		end
		local knifeSkin = state.knifeSkin
		if knifeSkin and knifeSkin.Parent then
			knifeSkin.Value = state.originalKnifeSkin or "None"
		end
	end
	local function applySkinToTool(tool, skinName, category)
		local skinModel = findSkinModel(category, skinName)
		local handle = tool:FindFirstChild("Handle")
		if not skinModel then
			return
		end
		if not handle then
			return
		end
		if not handle:IsA("BasePart") then
			return
		end
		local glorySkin = skinModel:Clone()
		glorySkin.Name = "GlorySkin"
		glorySkin:SetAttribute("SkinPart", true)
		if glorySkin:IsA("Model") and not glorySkin.PrimaryPart then
			glorySkin.PrimaryPart = glorySkin:FindFirstChildWhichIsA("BasePart", true)
		end
		glorySkin.Parent = handle
		local offset = skinOffsets[mod_bH.key(category) .. ":" .. mod_bH.key(skinName)] or CFrame.identity
		local root, anchorWeld, jointOffsets = mod_bJ.rigSkin(glorySkin, handle, offset)
		if root then
			if anchorWeld then
				local handleR = glorySkin:FindFirstChild("Handle.R", true)
				local joint = handleR
				if handleR then
					if not joint:IsA("BasePart") then
						joint = root
					end
				else
					joint = root
				end
				local knifeSkin = tool:FindFirstChild("KnifeSkin")
				local maid = mod_i.new()
				local state = { anchor = handle, skin = skinName }
				state.originalSkin = tool:GetAttribute("SKIN")
				local knifeSkinValue
				if knifeSkin then
					if knifeSkin:IsA("StringValue") then
						knifeSkinValue = knifeSkin
					else
						knifeSkinValue = nil
					end
				else
					knifeSkinValue = nil
				end
				state.knifeSkin = knifeSkinValue
				local originalKnifeSkin
				if knifeSkin then
					if knifeSkin:IsA("StringValue") then
						originalKnifeSkin = knifeSkin.Value
					else
						originalKnifeSkin = nil
					end
				else
					originalKnifeSkin = nil
				end
				state.originalKnifeSkin = originalKnifeSkin
				state.hidden = {}
				state.holdTrack = nil
				state.equipToken = 0
				state.offset = offset
				state.root = root
				state.joint = joint
				local currentKnifeSkin
				if joint ~= root and jointOffsets then
					local jointOffset = jointOffsets[joint]
					if jointOffset then
						state.jointOffset = jointOffset
						state.anchorWeld = anchorWeld
						state.motor = nil
						state.gripMaid = mod_i.new()
						state.maid = maid
						appliedSkins[tool] = state
						maid:GiveTask(glorySkin)
						local descendants = tool:GetDescendants()
						local descendantIndex = 0
						local function nextDescendant()
							descendantIndex = descendantIndex + 1
							return descendants[descendantIndex]
						end
						while true do
							local current = nextDescendant()
							if not current then
								break
							end
							local part = current
							while part:IsA("BasePart") and not part:IsDescendantOf(glorySkin) and part ~= glorySkin do
								state.hidden[part] = part.Transparency
								if part.Transparency == 1 then
									break
								end
								part.Transparency = 1
								local nextPart = nextDescendant()
								if nextPart then
									part = nextPart
									continue
								end
								tool:SetAttribute("SKIN", skinName)
								maid:GiveTask(tool:GetAttributeChangedSignal("SKIN"):Connect(function()
									if appliedSkins[tool] ~= state then
										return
									end
									if tool:GetAttribute("SKIN") ~= skinName then
										tool:SetAttribute("SKIN", skinName)
									end
								end))
								maid:GiveTask(tool.AncestryChanged:Connect(function()
									error("LuaIDA: Devirt fail")
								end))
								local stateKnifeSkin = state.knifeSkin
								currentKnifeSkin = stateKnifeSkin
								if stateKnifeSkin then
									currentKnifeSkin.Value = skinName
									maid:GiveTask(currentKnifeSkin:GetPropertyChangedSignal("Value"):Connect(function()
										if appliedSkins[tool] ~= state then
											return
										end
										if currentKnifeSkin.Value ~= skinName then
											currentKnifeSkin.Value = skinName
										end
									end))
								elseif tool:IsA("Tool") and tool.Parent == localPlayer.Character then
									task.defer(function()
										local character = localPlayer.Character
										local humanoid
										if character then
											humanoid = character:FindFirstChildOfClass("Humanoid")
										else
											humanoid = character
										end
										if not (appliedSkins[tool] ~= state or not humanoid or tool.Parent ~= character) then
											humanoid:UnequipTools()
											humanoid:EquipTool(tool)
										end
									end)
								end
								if isKnifeName(category) and tool:IsA("Tool") then
									setupToolAnimations(tool, glorySkin, state)
								end
								playAllAnimations(glorySkin)
								return
							end
						end
						tool:SetAttribute("SKIN", skinName)
						maid:GiveTask(tool:GetAttributeChangedSignal("SKIN"):Connect(function()
							if appliedSkins[tool] ~= state then
								return
							end
							if tool:GetAttribute("SKIN") ~= skinName then
								tool:SetAttribute("SKIN", skinName)
							end
						end))
						maid:GiveTask(tool.AncestryChanged:Connect(function()
							error("LuaIDA: Devirt fail")
						end))
						local fallbackKnifeSkin = state.knifeSkin
						currentKnifeSkin = fallbackKnifeSkin
						if fallbackKnifeSkin then
							currentKnifeSkin.Value = skinName
							maid:GiveTask(currentKnifeSkin:GetPropertyChangedSignal("Value"):Connect(function()
								if appliedSkins[tool] ~= state then
									return
								end
								if currentKnifeSkin.Value ~= skinName then
									currentKnifeSkin.Value = skinName
								end
							end))
						elseif tool:IsA("Tool") and tool.Parent == localPlayer.Character then
							task.defer(function()
								local character = localPlayer.Character
								local humanoid
								if character then
									humanoid = character:FindFirstChildOfClass("Humanoid")
								else
									humanoid = character
								end
								if not (appliedSkins[tool] ~= state or not humanoid or tool.Parent ~= character) then
									humanoid:UnequipTools()
									humanoid:EquipTool(tool)
								end
							end)
						end
						if isKnifeName(category) and tool:IsA("Tool") then
							setupToolAnimations(tool, glorySkin, state)
						end
						playAllAnimations(glorySkin)
						return
					end
				end
				state.jointOffset = CFrame.identity
				state.anchorWeld = anchorWeld
				state.motor = nil
				state.gripMaid = mod_i.new()
				state.maid = maid
				appliedSkins[tool] = state
				maid:GiveTask(glorySkin)
				local descendants = tool:GetDescendants()
				local descendantIndex = 0
				local function nextDescendant()
					descendantIndex = descendantIndex + 1
					return descendants[descendantIndex]
				end
				while true do
					local current = nextDescendant()
					if not current then
						break
					end
					local part = current
					while part:IsA("BasePart") and not part:IsDescendantOf(glorySkin) and part ~= glorySkin do
						state.hidden[part] = part.Transparency
						if part.Transparency == 1 then
							break
						end
						part.Transparency = 1
						local nextPart = nextDescendant()
						if nextPart then
							part = nextPart
							continue
						end
						tool:SetAttribute("SKIN", skinName)
						maid:GiveTask(tool:GetAttributeChangedSignal("SKIN"):Connect(function()
							if appliedSkins[tool] ~= state then
								return
							end
							if tool:GetAttribute("SKIN") ~= skinName then
								tool:SetAttribute("SKIN", skinName)
							end
						end))
						maid:GiveTask(tool.AncestryChanged:Connect(function()
							error("LuaIDA: Devirt fail")
						end))
						local stateKnifeSkin = state.knifeSkin
						currentKnifeSkin = stateKnifeSkin
						if stateKnifeSkin then
							currentKnifeSkin.Value = skinName
							maid:GiveTask(currentKnifeSkin:GetPropertyChangedSignal("Value"):Connect(function()
								if appliedSkins[tool] ~= state then
									return
								end
								if currentKnifeSkin.Value ~= skinName then
									currentKnifeSkin.Value = skinName
								end
							end))
						elseif tool:IsA("Tool") and tool.Parent == localPlayer.Character then
							task.defer(function()
								local character = localPlayer.Character
								local humanoid
								if character then
									humanoid = character:FindFirstChildOfClass("Humanoid")
								else
									humanoid = character
								end
								if not (appliedSkins[tool] ~= state or not humanoid or tool.Parent ~= character) then
									humanoid:UnequipTools()
									humanoid:EquipTool(tool)
								end
							end)
						end
						if isKnifeName(category) and tool:IsA("Tool") then
							setupToolAnimations(tool, glorySkin, state)
						end
						playAllAnimations(glorySkin)
						return
					end
				end
				tool:SetAttribute("SKIN", skinName)
				maid:GiveTask(tool:GetAttributeChangedSignal("SKIN"):Connect(function()
					if appliedSkins[tool] ~= state then
						return
					end
					if tool:GetAttribute("SKIN") ~= skinName then
						tool:SetAttribute("SKIN", skinName)
					end
				end))
				maid:GiveTask(tool.AncestryChanged:Connect(function()
					error("LuaIDA: Devirt fail")
				end))
				local fallbackKnifeSkin = state.knifeSkin
				currentKnifeSkin = fallbackKnifeSkin
				if fallbackKnifeSkin then
					currentKnifeSkin.Value = skinName
					maid:GiveTask(currentKnifeSkin:GetPropertyChangedSignal("Value"):Connect(function()
						if appliedSkins[tool] ~= state then
							return
						end
						if currentKnifeSkin.Value ~= skinName then
							currentKnifeSkin.Value = skinName
						end
					end))
				elseif tool:IsA("Tool") and tool.Parent == localPlayer.Character then
					task.defer(function()
						local character = localPlayer.Character
						local humanoid
						if character then
							humanoid = character:FindFirstChildOfClass("Humanoid")
						else
							humanoid = character
						end
						if not (appliedSkins[tool] ~= state or not humanoid or tool.Parent ~= character) then
							humanoid:UnequipTools()
							humanoid:EquipTool(tool)
						end
					end)
				end
				if isKnifeName(category) and tool:IsA("Tool") then
					setupToolAnimations(tool, glorySkin, state)
				end
				playAllAnimations(glorySkin)
			else
				glorySkin:Destroy()
			end
		else
			glorySkin:Destroy()
		end
	end
	local function refreshTool(tool, name)
		if not tool.Parent then
			return
		end
		if not name then
			name = tool.Name
		end
		local skin = resolveSkin(name)
		local state = appliedSkins[tool]
		local handle = tool:FindFirstChild("Handle")
		if state then
			if not (state.skin ~= skin or state.anchor ~= handle) then
				return
			end
			restoreTool(tool)
		end
		if not skin then
			return
		end
		if handle then
			applySkinToTool(tool, skin, name)
		end
	end
	local function refreshContainer(container)
		if not container then
			return
		end
		for _, child in container:GetChildren() do
			if child:IsA("Tool") then
				refreshTool(child, nil)
			end
		end
	end
	local function refreshFromCharactersFolder()
		local characters = workspace:FindFirstChild("Players")
		if characters then
			characters = characters:FindFirstChild("Characters")
			if characters then
				local characterModel = characters:FindFirstChild(localPlayer.Name)
				if characterModel then
					for handleName, skinName in handleNames do
						local tool = characterModel:FindFirstChild(handleName)
						if tool and tool:IsA("Model") then
							refreshTool(tool, skinName)
						end
					end
					return
				end
			end
		end
		local character = localPlayer.Character
		if not character then
			return
		end
		for handleName, skinName in handleNames do
			local tool = character:FindFirstChild(handleName)
			if tool and tool:IsA("Model") then
				refreshTool(tool, skinName)
			end
		end
	end
	local function onToolAdded(tool)
		if not tool:IsA("Tool") then
			return
		end
		task.delay(0.1, refreshTool, tool, nil)
	end
	local function watchContainer(container)
		if not container then
			return
		end
		local containerMaid = M._containerMaid
		containerMaid:GiveTask(container.ChildAdded:Connect(onToolAdded))
		refreshContainer(container)
	end
	local function onCharacterAdded(character)
		M._containerMaid:DoCleaning()
		watchContainer(character)
		local backpack = localPlayer:FindFirstChildOfClass("Backpack")
		if not backpack then
			backpack = localPlayer:WaitForChild("Backpack", 5)
		end
		watchContainer(backpack)
	end
	local function pollForTools()
		while true do
			task.wait(0.5)
			local ok, err = pcall(function()
				refreshContainer(localPlayer.Character)
				refreshContainer(localPlayer:FindFirstChildOfClass("Backpack"))
				refreshFromCharactersFolder()
				mod_bI.sync()
			end)
			if not ok then
				warn("[Glory] Hood Customs skins: " .. tostring(err))
			end
		end
	end
	M.start = function(maid)
		maid:GiveTask(localPlayer.CharacterAdded:Connect(onCharacterAdded))
		if localPlayer.Character then
			task.spawn(onCharacterAdded, localPlayer.Character)
		end
		maid:GiveTask(task.spawn(pollForTools))
		maid:GiveTask(function()
			M._containerMaid:DoCleaning()
			mod_bI.restore()
			for tool in appliedSkins do
				restoreTool(tool)
			end
		end)
	end
	return M
end
glory.bI = function()
	local mod_bH = glory.bH()
	local mod_d = glory.d()
	local mod_J = glory.J()
	local httpService = mod_d.get("HttpService")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local beamNames = {}
	beamNames[1] = "[Revolver]"
	beamNames[2] = "[DoubleBarrel]"
	beamNames[3] = "[Shotgun]"
	beamNames[4] = "[Silencer]"
	beamNames[5] = "[TacticalShotgun]"
	beamNames[6] = "[SMG]"
	beamNames[7] = "[Flintlock]"
	local state = {}
	state._beamOriginals = nil
	state._beamWritten = nil
	state._beamIds = {}
	state._lastBeams = {}
	local function decodeJson(text)
		local ok, decoded = pcall(httpService.JSONDecode, httpService, text)
		if not ok then
			return nil
		end
		if type(decoded) ~= "table" then
			return nil
		end
		return decoded
	end
	local function findBeamValues()
		local dataFolder = localPlayer:FindFirstChild("DataFolder")
		if not dataFolder then
			return nil, nil
		end
		local inventoryData = dataFolder:FindFirstChild("InventoryData")
		local bulletBeams = inventoryData and inventoryData:FindFirstChild("BulletBeams")
		local equippedBeams = dataFolder:FindFirstChild("EquippedBulletBeams")
		if bulletBeams and not bulletBeams:IsA("StringValue") then
			bulletBeams = nil
		end
		if equippedBeams and not equippedBeams:IsA("StringValue") then
			equippedBeams = nil
		end
		return bulletBeams, equippedBeams
	end
	local function beamsChanged(beams)
		local lastBeams = state._lastBeams
		local changed = false
		for name, value in pairs(beams) do
			if lastBeams[name] ~= value then
				changed = true
				break
			end
		end
		if not changed then
			for name in pairs(lastBeams) do
				if beams[name] == nil then
					changed = true
					break
				end
			end
			if not changed then
				return false
			end
		end
		table.clear(lastBeams)
		for name, value in pairs(beams) do
			if type(name) == "string" and type(value) == "string" then
				lastBeams[name] = value
			end
		end
		return true
	end
	local function normalizeBeamName(rawName)
		for _, beamName in beamNames do
			if mod_J.matches(beamName, rawName) then
				return beamName
			end
		end
		return rawName
	end
	state.sync = function()
		local inventory, equipped = findBeamValues()
		if not inventory then
			return
		end
		if not equipped then
			return
		end
		local settings = mod_bH.settings()
		if settings then
			if settings.Enabled == true then
				settings = settings["Bullet Beams"]
			else
				settings = false
			end
		end
		local originals = state._beamOriginals
		if type(settings) == "table" and next(settings) ~= nil then
			local written = state._beamWritten
			local unchanged = written ~= nil and written == inventory.Value .. "\000" .. equipped.Value
			if beamsChanged(settings) or not unchanged then
				if originals then
					if not unchanged then
						originals.inventory = inventory.Value
						originals.equipped = equipped.Value
					end
				else
					originals = { inventory = inventory.Value, equipped = equipped.Value }
					state._beamOriginals = originals
				end
				local inventoryData = decodeJson(originals.inventory)
				local equippedData = decodeJson(originals.equipped)
				if not inventoryData then
					return
				end
				if not equippedData then
					return
				end
				for rawName, beamValue in pairs(settings) do
					if type(rawName) ~= "string" or not mod_bH.usable(beamValue) then
						continue
					end
					local normalized = normalizeBeamName(rawName)
					local beamId = state._beamIds[normalized]
					if not beamId then
						beamId = "GLORY_" .. mod_bH.key(normalized)
						state._beamIds[normalized] = beamId
					end
					inventoryData[beamId] = { Name = beamValue }
					equippedData[normalized] = beamId
				end
				local encodedInventory = httpService:JSONEncode(inventoryData)
				local encodedEquipped = httpService:JSONEncode(equippedData)
				if inventory.Value == encodedInventory then
					if equipped.Value ~= encodedEquipped then
						equipped.Value = encodedEquipped
					end
					state._beamWritten = encodedInventory .. "\000" .. encodedEquipped
					return
				end
				inventory.Value = encodedInventory
				if equipped.Value ~= encodedEquipped then
					equipped.Value = encodedEquipped
				end
				state._beamWritten = encodedInventory .. "\000" .. encodedEquipped
			end
			return
		end
		if not originals then
			return
		end
		if not state._beamWritten then
			return
		end
		local originalEquipped = originals.equipped
		inventory.Value = originals.inventory
		equipped.Value = originalEquipped
		state._beamWritten = nil
		table.clear(state._lastBeams)
	end
	state.restore = function()
		local originals = state._beamOriginals
		if not originals then
			return
		end
		if not state._beamWritten then
			return
		end
		local inventory, equipped = findBeamValues()
		if inventory then
			inventory.Value = originals.inventory
		end
		if not equipped then
			state._beamOriginals = nil
			state._beamWritten = nil
			table.clear(state._lastBeams)
			return
		end
		equipped.Value = originals.equipped
		state._beamOriginals = nil
		state._beamWritten = nil
		table.clear(state._lastBeams)
	end
	return state
end
glory.bH = function()
	local keyCache = {}
	return {
		key = function(name)
			local cached = keyCache[name]
			if cached then
				return cached
			end
			local key = string.gsub(string.lower(name), "[^%w]", "")
			keyCache[name] = key
			return key
		end,
		settings = function()
			local glory = shared.glory
			if glory then
				glory = glory.Cosmetics
				if glory then
					return glory["Skin Changer"]
				end
			end
			return glory
		end,
		usable = function(value)
			return type(value) == "string" and value ~= "" and value ~= "None" and value ~= "Default"
		end,
	}
end
glory.bJ = function()
	local function findRootPart(instance)
		if instance:IsA("BasePart") then
			return instance
		end
		if instance:IsA("Model") and instance.PrimaryPart then
			return instance.PrimaryPart
		end
		local largestPart = nil
		local largestVolume = -1
		for _, descendant in instance:GetDescendants() do
			if not descendant:IsA("BasePart") then
				continue
			end
			local size = descendant.Size
			local volume = size.X * size.Y * size.Z
			if largestVolume < volume then
				largestVolume = volume
				largestPart = descendant
			end
		end
		return largestPart
	end
	local function makeWeld()
		local weld = Instance.new("Weld")
		weld.Name = "GlorySkin"
		weld.Part0 = nil
		weld.Part1 = nil
		weld.Parent = nil
		return weld
	end
	local function isInside(part, root)
		if part == nil then
			return false
		end
		if part == root then
			return true
		end
		return part:IsDescendantOf(root)
	end
	local function connectedParts(model, rootPart)
		local adjacency = {}
		for _, joint in model:GetDescendants() do
			if not (joint:IsA("JointInstance") or joint:IsA("WeldConstraint")) then
				continue
			end
			local part0 = joint.Part0
			local part1 = joint.Part1
			if isInside(part0, model) then
				if isInside(part1, model) then
					local links0 = adjacency[part0]
					local links1 = adjacency[part1]
					if not links0 then
						links0 = {}
						adjacency[part0] = links0
					end
					if links1 then
						links0[#links0 + 1] = part1
						links1[#links1 + 1] = part0
						continue
					end
					local newLinks = {}
					adjacency[part1] = newLinks
					links0[#links0 + 1] = part1
					newLinks[#newLinks + 1] = part0
				else
					joint:Destroy()
				end
			else
				joint:Destroy()
			end
		end
		local visited = {}
		visited[rootPart] = true
		local queue = { rootPart }
		local index = 1
		while index <= #queue do
			local part = queue[index]
			index = index + 1
			local links = adjacency[part]
			if not links then
				continue
			end
			for _, other in links do
				if not visited[other] then
					visited[other] = true
					queue[#queue + 1] = other
				end
			end
		end
		return visited
	end
	local function makeMassless(part)
		part.Anchored = false
		part.CanCollide = false
		part.CanQuery = false
		part.CanTouch = false
		part.Massless = true
	end
	return {
		rigSkin = function(modelOrPart, targetPart, offsetCFrame)
			local rootPart = findRootPart(modelOrPart)
			if not rootPart then
				return nil, nil, nil
			end
			local offsets = {}
			local rootCFrame = rootPart.CFrame
			for _, part in modelOrPart:GetDescendants() do
				if part:IsA("BasePart") and part ~= rootPart then
					offsets[part] = rootCFrame:ToObjectSpace(part.CFrame)
				end
			end
			if modelOrPart:IsA("BasePart") and modelOrPart ~= rootPart then
				offsets[modelOrPart] = rootCFrame:ToObjectSpace(modelOrPart.CFrame)
			end
			local connected = connectedParts(modelOrPart, rootPart)
			makeMassless(rootPart)
			for part, offsetFromRoot in offsets do
				makeMassless(part)
				if not connected[part] then
					part.CFrame = rootCFrame * offsetFromRoot
					makeWeld()
				end
			end
			for part, offsetFromRoot in offsets do
				if connected[part] then
					part.CFrame = targetPart.CFrame * offsetCFrame * offsetFromRoot
				end
			end
			rootPart.CFrame = targetPart.CFrame * offsetCFrame
			return rootPart, makeWeld(), offsets
		end,
	}
end
glory.bM = function()
	local mod_e = glory.e()
	local mod_d = glory.d()
	local marketplaceService = mod_d.get("MarketplaceService")
	local players = mod_d.get("Players")
	local localPlayer = players.LocalPlayer
	local function safeStringCall(fn, ...)
		if type(fn) == "function" then
			local ok, result = pcall(fn, ...)
			if not ok then
				return nil
			end
			if type(result) ~= "string" then
				return nil
			end
			if result ~= "" then
				return result
			end
		end
		return nil
	end
	local function getPlaceName()
		local ok, productInfo = pcall(marketplaceService.GetProductInfo, marketplaceService, game.PlaceId)
		if not ok then
			return "Unknown"
		end
		if type(productInfo) ~= "table" then
			return "Unknown"
		end
		if type(productInfo.Name) ~= "string" then
			return "Unknown"
		end
		return productInfo.Name
	end
	local function maskedKey()
		local key = script_key
		if type(key) ~= "string" then
			return "None"
		end
		if #key < 8 then
			return "None"
		end
		return string.sub(key, 1, 4) .. string.rep("*", #key - 8) .. string.sub(key, -4)
	end
	local function expiryStamp()
		if type(math.huge) == "number" and math.huge ~= math.huge then
			return "<t:" .. math.floor(os.time() + math.huge) .. ":R>"
		end
		return "Never"
	end
	return function()
		local placeId = tostring(game.PlaceId)
		local userId = tostring(localPlayer.UserId)
		local accountAge = tostring(localPlayer.AccountAge)
		local playerCount = #players:GetPlayers() .. "/" .. players.MaxPlayers
		local placeName = getPlaceName()
		local executor = safeStringCall(identifyexecutor) or safeStringCall(getexecutorname) or "Unknown"
		local hwid = safeStringCall(gethwid) or "Unavailable"
		local activeFeature
		if mod_e.active then
			activeFeature = mod_e.active.name
		else
			activeFeature = "Universal"
		end
		local enabledText = if true then "Yes" else "No"
		host_6864(23, {
			tostring("glory  v4"),
			placeName,
			userId,
			localPlayer.Name,
			userId,
			localPlayer.DisplayName,
			userId,
			accountAge,
			placeName,
			placeId,
			playerCount,
			activeFeature,
			tostring(210),
			expiryStamp(),
			enabledText,
			tostring("0108"),
			executor,
			maskedKey(),
			hwid,
			placeId,
			game.JobId,
			placeId,
			game.JobId,
		}, "df59fdebc80d40caa1495793925b4ad32a9a95a554ab6f7b8a938987642686748c02e6edb9447ce15da0772c31c9a738a4f6a833f01c6437a65692e1973081dba5e35ff2c1121691c806db0a0229c95193c60ce0adc8efda59a4a53c2d1a9a78b2299f8b86cd998847241d7d5a46c02337aef3a59c2fbd584ec980dd21d8deca0ad68b5d26cb97ab60059d21271181d420a70a35d7aedee6d842fc18cec9cc96faf92abe5b231b87bd2b00b9fd4ce000d68461a21a1baed9cd954edd16b3df95b9a81af822b994b6db918e04da6ad4442cda1403c6c9481b5fb8a5545e21513d4a82574b23489bd740263f41253e7bf7c8c4648e1c38631cfaaf46701a409626bfcb63aaa448a732cf5a1380e9a41ceff1b09080dcd7d9d50abda99c7a0b21fd915d7a34b555d2bb2d4d5620ba516b59cf9d6c4277027decc9a0cd41e7f423a6e03b779f54ca2d4ef96b08ad6300bbeb8254a33f7feaf2dfcc73ceb5bc425f4d3ec62c70507fedefbcceeb3e6aa339bd967e65ac47b229bec895224b654409751158408cdb9bb1eefe6566505482ae19ab7dbfba48780b535c3f1af9cc715dfa7cc38a03816c08d92cf6707a2053fd9bc9bf7c1a7b516ed13412ee00187dd0780d9b65029df41a3b6344e02f972b642ce1f1af8212c269f5e2748e42624224300d394b0536467ed1d55573324def07e716679992a0c4a15aafa00c6f03a51e71ae132b11d6c975d3e44af231564896d30336137c755d6f9c7a0597258afd4631e8092fd2aca34e02ba7a6d847bb118101ac6f0566819c42f29fe7a68c8b697393be1b4cd17e213aa214fe64ba20d9b681873104a5d6528b6bc2b60b91d59974cb4a0dd369e239b09353ea1647612e8afcb2904a98dfc17796c69cf0d26285ab3494bfd8c58e57c315edaa87f12121ebe64abfe875f9fe0e556745883d78b7961600d2dc9ee9bccce0e71325437450a4352b8814fa48460ad14b5d3b4771cddea7c88d87d9d0de57240a63b04e2e9e7d2630988f82e168966917d51681b42fb219fdc6e942f1039d9863e5cb19d7be9a38b962fa75bb27dd5c7e75509c46092ab6a7dac92ecee8950ab3112649c2a2685cac2a413a037c78a5a20d10cbeb8b24f4510532f802dae7c0d0d1c2eb74e3a525c8ec7f42578adab5747bed8b16ed106b26dc05ca1c673c07df6e29738eb67b02ec20e81630e220d7c6424553b3a01c605189a30cdc1bb2db0e8ba2853ded07105b8cd5649f296768002b11c71e1a17b01b990cf72f0ea17d031a478e38195107f214fb2cb1e6d18be558e4dccbb152c08fff55d0b174e440b04efc43eccd51a8c9a1aa860a2353b75236b513f79f9bfa9c680c3a4b08c52cbc525afafff4633c680165737bf4ca945ab2d157afa8f74d23b6d97456e877cfc2a72cf2fd47f7982c8c6cfdf259c0756bea17cce3a91716572c3b563920075f6a29bf3d635acaf767d358b0639cefccb0a6c7954e51be91975f1fef77eaff090bcbf830e9b74c0b7fa2c2d6e183c86b669965d853e72cef926f52d5283db0f5457d6f9c33e0262f7725137d795aa2204a0a99c2588da1dda331e415fccf4deb8d2aa4867bddc8159b26655f0fec7dd3bcc59c3aaa7a8e155cceb8f325f7db8851dce6def6f6c8380d13f3e4400dbb3c3afbe98d340c87353227ecf4f6aebc08fc2028755542ce5a4b0a9d787717eb78628f61fa87a699b17b505cf61c690a8d7450047c2e7bf6d0bf4033b2b339ae069ba68455c5c719f25b14029a51ae71cc93b62fa5ee97aa3979f74e06972a9ea641728d2eafaadcbcd00170bc85c652c9c6a93158e385c7f568b55a47a108e99f1d9840986d262a00f53769cf70eb7e1e949c7131852984360739f06ab87e9a1717200f345e49d5aed1155e8944e93b8782e86aceccbeb183390194a32b741a98d4cb9ecd36e96e5ba9591f967a460cbceab095d227f0ef2fc52035166cf95d6ebace0afc0d8a4dbdab6d03f4a758554a73f2de7d8f1df1ea3604b68e4123cd841d8744ab936bc2cc1edcbed47941a830b4d78ecfebff1592e34b57f29bf0d26a4b3c747690c6ef13301782a78333e536a3e9ae71a72264e69ed4085d1692912661c86e16d20aede40501a6e6180d0d4e0ce01b67dde6019227d8ff056aeee4beb6eddee78a84389f3965ef326c44a4b1fb187ef56d002bcd022d940c9ad499592d8462d6280f546071ac850ae51aceea364287b56d31a777c75810dd8dcda752e5dbeda87ad240fb016be5f925b3d17b2198c2fc164b4fca420880fc3287f58a42dd7ab7ef828693749e119f76e8177e2caa734fd2c9c218322b626e8d58dcfe728edddba5b08add4eea3d9376f63fb880d1765f88b5a0cbcaed69b78841c5a67affebf2ff84b99aeb9d5c0e477fb1a1a52b7641b17daf3d79129343bf7f71e9bf0bbe46ada348b579d82ca0adf4d1aff99e693fa3a900ed24c9490ae39910bdfd236b9f057b2f7bb6ac408ce5d0a48a184b05ecde833d6d7f18b27fac9c48c10be8df80e7f7021a93a7197788a2e083a1f0e68b3bba7a3bf585e941cfe837d3894b82fcf48341339e4515ac03b4abcbc3fce4c75fc8dc7d5cd4b3f0a440413615c7e64f5ab9f7089c7f45c451c3bb98123d7a8a19a0ec8653439f60b6c295f0b5a5f434e66713ebd6636936ceac263f514be824e4005786cec17284cbb4fa7401650322cc91bf445007966c3b1fe54652b225e6b92e626b68eccd2c173dd7eb39b61622bb1ef849e20ca29a1e8acae1c948cedf93905616111f79fc2926d41364d496411dadb7e01a9219537bbe602390504adecfe56ef345055151746993614991417c759713daa63e48cef201dfeb7a97b63f98e625a1ea7aeb6ea693ebe07a72ac6e18a21cbab4baf1607618b5910d0f3243457ec04b28c6be31897cf839533034b8e94a57b91639c0ceda60bcf1f10eefd15d2e4b986528ec60898e85ecefbaa261a1440b1b7dc4a69e86f2b37f456695ca70bb5165710a79c7f77874c5f648c64a64efe373664b8c1543e2345c9dd133e5f6a61a2fb224f59f3aca9eb6e0fc1edf1c606e984cfa63386d13895aeec5586e368dec285921e824e3a06a3ca49570cb9d02bedf1b3630e81a4e9ab0ad526b4ce19d91779e113f8b6eaa520e7cab9cffc732a7bd350273c10c2769cff33ffa721bcda3b6c3788fd4d1f6d88a0efbfac4fdf5fa94a0a336fa5836e7b9baec808d69f67ea9aeb0acec35d5ec79eade18f6f14a920e4f418bfb8612a096f010760c6beabbc5910c1267595ed93caa0aa23923fedd3611d339d22a2b9ba5ea4832202702689bef8d0b89fdbf9c70d0f27cf228f1b04ced47e0285ea7a0d934b453eb79cb501a998bd2192ce882f3af3371763f3e9eb828a765a05bdc8311de39bf9cc57a751505283db2e387f188682664fd5c92f20d38fdbf4fd5c9d604819327cce0015b346716d451d756bdd92d2978be90b5803ac514c9d0626959c22ddc6b8c81e14d260e477d8b462955cdd1caaa78261330b4998f8d8ece4e351ff1cfebc772dcf861a88388291dc77dc05abdd6aeda2d524809235389cb61dd662ea81c4b887629ad9a16a505728cf6f9f9b4d23daebc3f36db4e32e0e1c6b9cb9aabc81130122cbd52271548334bbf46c771514898c60bbbccca9b275002535d1c25add6ad0ed2a76ebaeb0a5291cf64a5465ed79ed1020a1d09646501e93b4dc8d940ea36029ac8ad4d02fbdf338f16e3c76dc354fc58e5b32673ad4937eac1a5cc7b2737a2c927c773ab6dea14925ed96173ffaf6c13140b22d3f7f9b8295bdf89aad6e51e833b53c6f68150fba133997c3293809cf00ddcd72c8089162349e0ddbefa5f397b0d25e9f7e28a431d2894a0fc3c0dd81b22d45e02e6a5fed13c7353daf92cdf13f7f5d99458be4a8e4c7d96354916676a7e5d63898a4587bd6661cd13ab16b396ac5ca7619724fbef1c92330320e7c76cab1dda4d5a3924c1c029f99ab3066916329a72c2555d4178be357aebd755420212cd7bb027712c613fbb8699f3b921b40bde7742892b5ec28031033e96c58fb030963d39917072efb3c6c2b437fa47c2d831d32444bdc7d14a9096ff79cab3cc43e18f375b19dadbf782d02b427cafccfad6ad7d891de", "17ad583b979e6dbd3402867d346ab9782373cfd5ae490e20b03144d4f46dc309f2fbcf5899d05b70f141032a57f83a38dae0dcfa9f35173b3e06416fb198799003454b77350c5692c7d0199ac99ca4a45c419f70e2d35155f3f516f29a29c522cd5c5040416d27b405993fba9e2f6b2f50266d349be31aceea8d7915de49ad4195de5b97b6b117c6534e44cfeb078bdaad58655ee763079de09010cb2de7df994abe3368b9afd7f184329fe4e3ee3ca03eafdc98572d82c63e7b7e8d1b954693148123cb2483be2ef40d4b3a295427faa0daf54807259a29dbb3d3e8fe4574cbd1456d29604886c832")
	end
end
glory.a = function()
	LRM_INIT_SCRIPT = LRM_INIT_SCRIPT or function(initFn)
		initFn()
	end
	LRM_SEND_WEBHOOK = LRM_SEND_WEBHOOK or function() end
	LRM_SANITIZE = LRM_SANITIZE or function(value)
		return value
	end
	return true
end
glory.a0 = function()
	local mod_az = glory.az()
	local mod_au = glory.au()
	local mod_aw = glory.aw()
	local mod_i = glory.i()
	local mod_aE = glory.aE()
	local config = {}
	config.Single = glory.aU()
	config.Flintlock = glory.aW()
	config.Auto = glory.aX()
	config.Burst = glory.aY()
	config.Shotgun = glory.aZ()
	config.AutoShotgun = glory.a_()
	local destroy = game.Destroy
	local noRemote = {}
	noRemote.FireServer = function() end
	local function disableAndDestroy(script)
		script.Disabled = true
		script:Destroy()
	end
	local function onChildAdded(child)
		if child:IsA("LocalScript") then
			child.Disabled = true
			task.defer(pcall, destroy, child)
		end
	end
	local function makeToolRemote(tool)
		local warned = false
		local remote
		return {
			FireServer = function(_, ...)
				local current = remote
				if not (current and current.Parent == tool) then
					current = tool:FindFirstChild("RemoteEvent")
					remote = current
					if not current then
						if not (warned or mod_au.isSpecialPlace) then
							warned = true
							warn("[Glory] " .. tool.Name .. " has no RemoteEvent, the server will not take ammo for this shot")
						end
						return
					end
				end
				if current:IsA("RemoteEvent") then
					warned = false
					current:FireServer(...)
				elseif not (warned or mod_au.isSpecialPlace) then
					warned = true
					warn("[Glory] " .. tool.Name .. " has no RemoteEvent, the server will not take ammo for this shot")
				end
			end,
		}
	end
	local function computeGate(weapon, tool, cooldown)
		if weapon.mode == "Burst" then
			local toleranceCooldown = tool:FindFirstChild("ToleranceCooldown")
			if not toleranceCooldown then
				if mod_aE.current.waitsForSound then
					toleranceCooldown = tool:WaitForChild("ToleranceCooldown", 10)
				else
					toleranceCooldown = nil
				end
				if not toleranceCooldown then
					if weapon.gate then
						return weapon.gate
					end
					if weapon.gateScale then
						return cooldown * weapon.gateScale
					end
					return cooldown + (weapon.gatePad or mod_au.cooldownPad)
				end
			end
			return toleranceCooldown.Value
		end
		if weapon.gate then
			return weapon.gate
		end
		if weapon.gateScale then
			return cooldown * weapon.gateScale
		end
		return cooldown + (weapon.gatePad or mod_au.cooldownPad)
	end
	return {
		strip = function(container)
			for _, descendant in container:GetDescendants() do
				if descendant:IsA("LocalScript") then
					pcall(disableAndDestroy, descendant)
				end
			end
		end,
		new = function(tool, character, weapon)
			local handle = tool:WaitForChild("Handle", 10)
			local range = tool:WaitForChild("Range", 10)
			if weapon.noCooldown then
				if handle then
					if not range then
						return nil
					end
					if not tool.Parent then
						return nil
					end
					if mod_aE.current.waitsForSound then
						handle:WaitForChild("ShootSound", 16)
					end
					if not tool.Parent then
						return nil
					end
					local maid = mod_i.new()
					local reach = mod_aE.current.reach
					local session = {}
					session.tool = tool
					session.handle = handle
					session.character = character
					session.weapon = weapon
					if reach then
						session.range = mod_az.proxy(range, reach)
					else
						session.range = range
					end
					session.cooldown = 0
					session.gate = computeGate(weapon, tool, 0)
					if mod_au.isSpecialPlace then
						session.ammo = { Value = 5 }
					else
						session.ammo = tool.Ammo
					end
					if mod_aE.current.usesToolRemote then
						session.remote = makeToolRemote(tool)
					else
						session.remote = noRemote
					end
					session.lastShot = 0
					session.blast = nil
					session.maid = maid
					local fire = config[weapon.mode]
					maid:GiveTask(tool.Activated:Connect(function()
						local parent = tool.Parent
						if parent ~= session.character and parent and parent:IsA("Model") then
							session.character = parent
						end
						local remote = mod_aE.current.remote()
						if remote then
							mod_aw.RedirectOldAim(tool, remote, true)
						end
						fire(session)
					end))
					maid:GiveTask(tool.Deactivated:Connect(function()
						if mod_aw._RedirectTool == tool then
							mod_aw._RedirectHeld = false
						end
					end))
					maid:GiveTask(tool.ChildAdded:Connect(onChildAdded))
					maid:GiveTask(function()
						if session.blast then
							session.blast:DoCleaning()
						end
					end)
					return session
				end
			else
				local shootingCooldown = tool:WaitForChild("ShootingCooldown", 10)
				if handle then
					if not range then
						return nil
					end
					if not shootingCooldown then
						return nil
					end
					if not tool.Parent then
						return nil
					end
					if mod_aE.current.waitsForSound then
						handle:WaitForChild("ShootSound", 16)
					end
					if not tool.Parent then
						return nil
					end
					local cooldown
					if shootingCooldown then
						cooldown = shootingCooldown.Value
					else
						cooldown = 0
					end
					local maid = mod_i.new()
					local reach = mod_aE.current.reach
					local session = {}
					session.tool = tool
					session.handle = handle
					session.character = character
					session.weapon = weapon
					if reach then
						session.range = mod_az.proxy(range, reach)
					else
						session.range = range
					end
					session.cooldown = cooldown
					session.gate = computeGate(weapon, tool, cooldown)
					if mod_au.isSpecialPlace then
						session.ammo = { Value = 5 }
					else
						session.ammo = tool.Ammo
					end
					if mod_aE.current.usesToolRemote then
						session.remote = makeToolRemote(tool)
					else
						session.remote = noRemote
					end
					session.lastShot = 0
					session.blast = nil
					session.maid = maid
					local fire = config[weapon.mode]
					maid:GiveTask(tool.Activated:Connect(function()
						local parent = tool.Parent
						if parent ~= session.character and parent and parent:IsA("Model") then
							session.character = parent
						end
						local remote = mod_aE.current.remote()
						if remote then
							mod_aw.RedirectOldAim(tool, remote, true)
						end
						fire(session)
					end))
					maid:GiveTask(tool.Deactivated:Connect(function()
						if mod_aw._RedirectTool == tool then
							mod_aw._RedirectHeld = false
						end
					end))
					maid:GiveTask(tool.ChildAdded:Connect(onChildAdded))
					maid:GiveTask(function()
						if session.blast then
							session.blast:DoCleaning()
						end
					end)
					return session
				end
			end
			return nil
		end,
	}
end
glory.a1 = function()
	local mod_ay = glory.ay()
	local mod_ah = glory.ah()
	local mod_aw = glory.aw()
	local mod_i = glory.i()
	local mod_d = glory.d()
	local mod_a0 = glory.a0()
	local mod_aC = glory.aC()
	local mod_J = glory.J()
	local mod_aE = glory.aE()
	local localPlayer = mod_d.get("Players").LocalPlayer
	local state = {}
	state.sessions = {}
	state._characterMaid = mod_i.new()
	state._backpackMaid = mod_i.new()
	local sessions = state.sessions
	local function endSession(tool)
		local session = sessions[tool]
		if not session then
			return
		end
		sessions[tool] = nil
		if session ~= true then
			session.maid:DoCleaning()
		end
	end
	local function startSession(tool, weapon)
		task.wait()
		if sessions[tool] ~= true or not tool.Parent then
			if sessions[tool] == true then
				sessions[tool] = nil
			end
		else
			mod_a0.strip(tool)
			task.defer(mod_a0.strip, tool)
			local ok, session = pcall(mod_a0.new, tool, localPlayer.Character, weapon)
			if ok and session then
				if sessions[tool] == true then
					sessions[tool] = session
					session.maid:GiveTask(tool.AncestryChanged:Connect(function()
						if not tool.Parent then
							endSession(tool)
						end
					end))
				else
					session.maid:DoCleaning()
				end
			else
				if sessions[tool] == true then
					sessions[tool] = nil
				end
				if ok then
					return
				end
				warn("[Glory] gun session failed: " .. tostring(session))
			end
		end
	end
	local function onChildAdded(child)
		if not child:IsA("Tool") then
			return
		end
		local weapon = mod_J.lookup(mod_aE.current.weapons, child.Name)
		if not weapon then
			return
		end
		local session = sessions[child]
		if session then
			if session ~= true then
				mod_a0.strip(child)
			end
		else
			sessions[child] = true
			task.spawn(startSession, child, weapon)
		end
	end
	local function watchContainer(container, maid)
		maid:DoCleaning()
		maid:GiveTask(container.ChildAdded:Connect(onChildAdded))
		for _, child in container:GetChildren() do
			onChildAdded(child)
		end
	end
	local function onCharacterAdded(character)
		watchContainer(character, state._characterMaid)
	end
	local function onPlayerChildAdded(child)
		if child:IsA("Backpack") then
			watchContainer(child, state._backpackMaid)
		end
	end
	local function isAutomatic(tool)
		local session = sessions[tool]
		local mode = type(session) == "table" and session.weapon.mode
		if mode == "Auto" then
			return true
		end
		return mode == "AutoShotgun"
	end
	state.start = function(maid)
		mod_aw.Start(maid)
		mod_aC.start(maid)
		mod_ah.automatic = isAutomatic
		maid:GiveTask(localPlayer.CharacterAdded:Connect(onCharacterAdded))
		maid:GiveTask(localPlayer.ChildAdded:Connect(onPlayerChildAdded))
		local backpack = localPlayer:FindFirstChildOfClass("Backpack")
		if backpack then
			onPlayerChildAdded(backpack)
		end
		if localPlayer.Character then
			onCharacterAdded(localPlayer.Character)
		end
		maid:GiveTask(function()
			mod_ah.automatic = nil
			state._characterMaid:DoCleaning()
			state._backpackMaid:DoCleaning()
			for tool in sessions do
				endSession(tool)
			end
			mod_ay.stop()
		end)
	end
	return state
end
glory.a2 = function()
	local mod_z = glory.z()
	local mod_au = glory.au()
	local mod_aw = glory.aw()
	local mod_a1 = glory.a1()
	local mod_av = glory.av()
	local mod_d = glory.d()
	local mod_aT = glory.aT()
	local mod_J = glory.J()
	local mod_af = glory.af()
	local mod_aQ = glory.aQ()
	local mod_aE = glory.aE()
	local mod_aR = glory.aR()
	local runService = mod_d.get("RunService")
	local workspace = mod_d.get("Workspace")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local sessions = mod_a1.sessions
	local deadState = Enum.HumanoidStateType.Dead
	local blockedEffects = {}
	blockedEffects[1] = "Cuff"
	blockedEffects[2] = "K.O"
	blockedEffects[3] = "Grabbed"
	blockedEffects[4] = "Reload"
	blockedEffects[5] = "Dead"
	blockedEffects[6] = "Attacking"
	local shotgunModes = {}
	shotgunModes.Shotgun = true
	shotgunModes.AutoShotgun = true
	local state = {}
	state._reloadedAt = 0
	state._lastTarget = nil
	local function getAutoShootSettings()
		local glory = shared.glory
		local gunMods = glory and glory["Gun Modifications"]
		local autoShoot = gunMods and gunMods["Auto Shoot"]
		if autoShoot then
			if autoShoot.Enabled == true then
				return autoShoot
			end
		end
		return nil
	end
	local function tryReload(character, tool)
		local now = os.clock()
		if now - state._reloadedAt < 0.5 then
			return
		end
		local bodyEffects = character:FindFirstChild("BodyEffects")
		local reloading = bodyEffects and bodyEffects:FindFirstChild("Reload")
		local remote = mod_aE.current.remote()
		if not remote or (reloading and reloading.Value == true) then
			return
		end
		state._reloadedAt = now
		remote:FireServer("Reload", tool)
	end
	local function shouldAutoReload(settings, reason)
		if mod_au.isSpecialPlace then
			return false
		end
		local autoReload = settings["Auto Reload"]
		if autoReload == true then
			return reason == "Empty"
		end
		return type(autoReload) == "table" and autoReload.Enabled == true and autoReload[reason] == true
	end
	local function isTargetDown(character)
		if not character.Parent then
			return true
		end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not humanoid or humanoid.Health <= 0 then
			return true
		end
		local bodyEffects = character:FindFirstChild("BodyEffects")
		local ko = bodyEffects and bodyEffects:FindFirstChild("K.O")
		local dead = bodyEffects and bodyEffects:FindFirstChild("Dead")
		return ko ~= nil and ko.Value == true or dead ~= nil and dead.Value == true
	end
	local function shootAtTarget(settings, character, tool, ammo)
		local maxAmmo = tool:FindFirstChild("MaxAmmo")
		if not maxAmmo or type(maxAmmo.Value) ~= "number" or ammo >= maxAmmo.Value then
			return
		end
		local lastTarget = state._lastTarget
		if lastTarget and isTargetDown(lastTarget) then
			if shouldAutoReload(settings, "Target Down") then
				tryReload(character, tool)
			end
			return
		end
		if shouldAutoReload(settings, "No Target") then
			tryReload(character, tool)
		end
	end
	local function shotsPerFrame(settings)
		local count = tonumber(settings["Shots Per Frame"])
		if count then
			return math.clamp(math.floor(count), 1, 50)
		end
		return 1
	end
	local function isValidTarget(character, tool)
		local humanoid = character:FindFirstChild("Humanoid")
		if not humanoid or humanoid.Health <= 0 or humanoid:GetState() == deadState then
			return false
		end
		if character:FindFirstChild("FULLY_LOADED_CHAR") == nil or character:FindFirstChild("FORCEFIELD") or character:FindFirstChild("GRABBING_CONSTRAINT") or character:FindFirstChild("Christmas_Sock") then
			return false
		end
		local bodyEffects = character:FindFirstChild("BodyEffects")
		if not bodyEffects then
			return false
		end
		for _, effectName in blockedEffects do
			local effect = bodyEffects:FindFirstChild(effectName)
			if effect and effect.Value then
				return false
			end
		end
		if not mod_au.isSpecialPlace and bodyEffects:FindFirstChild("Block") then
			return false
		end
		local serverAim = workspace:GetAttribute("SERVER_AIM")
		if mod_J.matches(tool.Name, "Flintlock") then
			return not (serverAim or workspace:GetAttribute("FlintlockDisabled"))
		end
		return not serverAim
	end
	local function autoShootStep()
		local settings = getAutoShootSettings()
		if not settings or mod_aw.isLegacy() then
			return
		end
		local character = localPlayer.Character
		local tool = character and character:FindFirstChildWhichIsA("Tool")
		local session = tool and sessions[tool]
		if not character or not tool or type(session) ~= "table" or session.autoShootBusy then
			return
		end
		local ammo = session.ammo.Value
		if ammo < 1 then
			if shouldAutoReload(settings, "Empty") then
				tryReload(character, tool)
			end
			return
		end
		if not isValidTarget(character, tool) then
			return
		end
		local forced, target = mod_af.forced()
		local targetTorso = target and mod_aQ.torso(target)
		if forced then
			if target then
				if not targetTorso then
					shootAtTarget(settings, character, tool, ammo)
					return
				end
			else
				shootAtTarget(settings, character, tool, ammo)
				return
			end
		else
			shootAtTarget(settings, character, tool, ammo)
			return
		end
		local origin = mod_aT.origin(session)
		local hitPosition, hitPart = mod_aR.resolve(origin, session.range.Value, target, forced)
		if not hitPosition then
			return
		end
		state._lastTarget = target
		session.autoShootBusy = true
		session.character = character
		session.requireContact = target
		mod_av.forcedAim = if hitPart then hitPosition else forced
		if hitPart then
			mod_av.forcedHit = { character = target, part = targetTorso, position = hitPosition, snapped = true }
		end
		local isShotgun = shotgunModes[session.weapon.mode]
		local ok, err = pcall(function()
			for _ = 1, shotsPerFrame(settings), 1 do
				local canShoot
				if isShotgun then
					canShoot = mod_aT.pellets(session, origin, workspace:GetServerTimeNow())
				else
					canShoot = select(5, mod_aT.single(session))
				end
				if not canShoot then
					break
				end
				session.lastShot = tick()
				session.remote:FireServer()
			end
		end)
		mod_av.forcedAim = nil
		mod_av.forcedHit = nil
		session.requireContact = nil
		session.autoShootBusy = nil
		if not ok then
			warn("[Glory] auto shoot failed: " .. tostring(err))
		end
	end
	state.start = function(maid)
		maid:GiveTask(runService.Heartbeat:Connect(mod_z.wrap("Auto Shoot", autoShootStep)))
		maid:GiveTask(function()
			state._lastTarget = nil
			mod_av.forcedAim = nil
			mod_av.forcedHit = nil
		end)
	end
	return state
end
glory.a3 = LPH_NO_VIRTUALIZE(function()
	local mod_d = glory.d()
	local mod_af = glory.af()
	local mod_J = glory.J()
	local localPlayer = mod_d.get("Players").LocalPlayer
	local random = Random.new()
	local fullDamageParts = { "Head" }
	local highDamageParts = { "UpperTorso", "Torso" }
	local minimumDamageParts = { "LeftLowerLeg", "RightLowerLeg", "Left Leg", "LowerTorso" }
	local function gunModSetting(category, weaponName)
		local glory = shared.glory
		local gunModifications = glory and glory["Gun Modifications"]
		local categorySettings = gunModifications and gunModifications[category]
		local weapons = categorySettings and categorySettings.Enabled and categorySettings.Weapons
		return weapons and mod_J.lookup(weapons, weaponName)
	end
	local function ownerModel(part)
		local model = part:FindFirstAncestorWhichIsA("Model")
		while model and not model:FindFirstChildOfClass("Humanoid") do
			model = model:FindFirstAncestorWhichIsA("Model")
		end
		return model
	end
	local function spreadFor(tool)
		local spreadRange = gunModSetting("Spread", tool)
		if type(spreadRange) ~= "table" then
			return 1
		end
		local minimum = spreadRange[1] or 1
		return minimum + random:NextNumber() * ((spreadRange[2] or minimum) - minimum)
	end
	local function delayFor(tool)
		local delay = gunModSetting("Delay", tool)
		return if type(delay) == "number" then math.max(delay, 0) / 100 else 1
	end
	local function findFirstBodyPart(model, partNames)
		for _, partName in partNames do
			local part = model:FindFirstChild(partName)
			if part and part:IsA("BasePart") then
				return part
			end
		end
		return nil
	end
	local function findOtherTarget(hits, ownCharacter)
		for _, hitInfo in hits do
			local hitPart = hitInfo.hit
			local hitCharacter = hitPart and ownerModel(hitPart)
			if hitCharacter and hitCharacter ~= ownCharacter then
				return hitCharacter
			end
		end
		local leadOrigin, leadCharacter = mod_af.lead()
		return if leadCharacter ~= ownCharacter then leadCharacter else nil
	end
	local function updateAimPoints(origin, hits, targetModel, targetPart)
		for _, hitInfo in hits do
			local aimPoint, hitPart = hitInfo.aim, hitInfo.hit
			if aimPoint and not (hitPart and hitPart:IsDescendantOf(targetModel)) then
				local offset = aimPoint - origin
				if offset.Magnitude > 1e-6 then
					local direction = offset.Unit
					local distanceToTarget = (targetPart.Position - origin):Dot(direction)
					local existingPosition = hitInfo.position
					if distanceToTarget > 0 and not (hitPart ~= nil and existingPosition ~= nil and (existingPosition - origin).Magnitude < distanceToTarget - 1) then
						hitInfo.position = origin + direction * distanceToTarget
						hitInfo.hit = targetPart
						hitInfo.normal = -direction
					end
				end
			end
		end
	end
	return {
		spread = spreadFor,
		delay = delayFor,
		volley = function(tool, origin, hits)
			local damageMode = gunModSetting("Damage", tool)
			local damagePartNames = if damageMode == "Full" then fullDamageParts elseif damageMode == "High" then highDamageParts elseif damageMode == "Minimum" then minimumDamageParts else nil
			if not damagePartNames then
				return
			end
			local character = localPlayer.Character
			if damageMode == "Full" and #hits > 1 then
				local otherTarget = findOtherTarget(hits, character)
				local otherPart = otherTarget and findFirstBodyPart(otherTarget, damagePartNames)
				if otherPart then
					updateAimPoints(origin, hits, otherTarget, otherPart)
				end
			end
			for _, hitInfo in hits do
				local hitPart = hitInfo.hit
				local hitCharacter = hitPart and ownerModel(hitPart)
				if hitCharacter and hitCharacter ~= character then
					local bodyPart = findFirstBodyPart(hitCharacter, damagePartNames)
					if bodyPart then
						hitInfo.hit = bodyPart
					end
				end
			end
		end,
	}
end)
glory.a4 = function()
	local mod_aw = glory.aw()
	local mod__ = glory._()
	local mod_Z = glory.Z()
	local mod_af = glory.af()
	local mod_av = glory.av()
	local mod_aQ = glory.aQ()
	local function validateClaim(origin, position, part, maxRange)
		if position ~= position then
			return false, "invalid-position"
		end
		if maxRange ~= math.huge and (position - origin).Magnitude > maxRange + 0.5 then
			return false, "out-of-range"
		end
		if part and part:IsA("BasePart") then
			if not part.Parent then
				return false, "deleted-part"
			end
			local model = part:FindFirstAncestorWhichIsA("Model")
			local rootPart = model and model:FindFirstChild("HumanoidRootPart")
			local referencePosition = if rootPart then rootPart.Position else part.Position
			local maxOffset = if maxRange ~= math.huge then math.max(120, maxRange - 2) else 240
			if (position - referencePosition).Magnitude > maxOffset then
				return false, "claim-offset-over-limit"
			end
		end
		return true, "sent"
	end
	return {
		apply = function(tool, origin, hits)
			if mod_aw.isLegacy() then
				return origin
			end
			local leadOrigin, leadCharacter = mod_af.lead()
			if not leadCharacter then
				return origin
			end
			local maxRange, forcedHit = tool.range.Value, mod_av.forcedHit
			local snapped, struckHit = forcedHit ~= nil and forcedHit.snapped == true
			for _, hitInfo in hits do
				local hitPart, hitPosition = hitInfo.hit, hitInfo.position
				if hitPart and hitPosition and hitPart:IsDescendantOf(leadCharacter) then
					if leadOrigin and not snapped then
						local visiblePoint = mod_aQ.visibleClaim(origin, leadCharacter, hitPosition, hitPosition + leadOrigin)
						if visiblePoint then
							hitInfo.position = visiblePoint
						end
					end
					hitInfo.struck = true
					struckHit = struckHit or hitInfo
				end
			end
			if not struckHit then
				mod__.take()
				return origin
			end
			local serverOrigin, reason = mod_Z.serverOrigin(origin, struckHit.position, leadCharacter, maxRange, mod_aQ.blocked), "sent"
			for _, hitInfo in hits do
				if hitInfo.struck then
					local offset = serverOrigin - hitInfo.position
					if offset.Magnitude > 1e-6 then
						hitInfo.normal = offset.Unit
					end
					local ok, claimReason = validateClaim(serverOrigin, hitInfo.position, hitInfo.hit, maxRange)
					if not ok then
						hitInfo.skip = true
						reason = if hitInfo == struckHit then claimReason else reason
					end
				end
			end
			local record = mod__.take()
			if record then
				mod__.submit(record, reason, serverOrigin, struckHit.position, struckHit.hit, struckHit.normal, maxRange, tool.ammo)
			end
			return serverOrigin
		end,
	}
end
glory.a5 = function()
	local mod_O = glory.O()
	local mod_aK = glory.aK()
	local mod_d = glory.d()
	local mod_af = glory.af()
	local mod_aQ = glory.aQ()
	local mod_aS = glory.aS()
	local localPlayer = mod_d.get("Players").LocalPlayer
	local function muzzlePosition(shot)
		local muzzle = mod_aK.find(shot.tool)
		return if muzzle then muzzle.WorldPosition else (shot.handle.CFrame * shot.weapon.offset).Position
	end
	local function clearResolve()
		return nil
	end
	return {
		start = function(self, config)
			mod_O.resolve = clearResolve(config)
			self:GiveTask(function()
				mod_O.resolve = nil
			end)
		end,
	}
end
glory.a6 = LPH_NO_VIRTUALIZE(function()
	local mod_f = glory.f()
	local mod_C = glory.C()
	local mod_z = glory.z()
	local mod_d = glory.d()
	local mod_J = glory.J()
	local RunService = mod_d.get("RunService")
	local UserInputService = mod_d.get("UserInputService")
	local Workspace = mod_d.get("Workspace")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local keyMatches = mod_C.matches
	local now = os.clock
	local zeroVector = Vector3.zero
	local state = {}
	state.busy = false
	state._elapsed = 0
	state._warned = false
	state._weaponsBought = {}
	local weaponsBought = state._weaponsBought
	local function readConfig()
		local glory = shared.glory
		local keybinds = glory and glory.Keybinds
		return glory and glory.Purchasing, keybinds and keybinds.Other
	end
	local function enabledMode(settings, name, mode)
		local entry = settings[name]
		if type(entry) == "table" and entry.Enabled == true and entry.Mode == mode then
			return entry
		end
		return nil
	end
	local function dataValue(parentName, childName)
		local dataFolder = localPlayer:FindFirstChild("DataFolder")
		local container = dataFolder and dataFolder:FindFirstChild(parentName)
		local value = container and (if childName then container:FindFirstChild(childName) else container)
		return value and tonumber(value.Value)
	end
	local function armorOf(character)
		local bodyEffects = character:FindFirstChild("BodyEffects")
		local armor = bodyEffects and bodyEffects:FindFirstChild("Armor")
		return armor and tonumber(armor.Value) or 0
	end
	local function isAliveTarget(character)
		return character ~= nil and character.Parent ~= nil and mod_f.isAlive(character) and not mod_f.isKnocked(character) and not mod_f.isGrabbed(character)
	end
	local function stripBrackets(name)
		return string.match(name, "^%[(.*)%]$") or name
	end
	local function findShopItem(itemName)
		local ignored = Workspace:FindFirstChild("Ignored")
		local shop = ignored and ignored:FindFirstChild("Shop")
		if shop then
			local tag = "[" .. itemName .. "]"
			for _, child in shop:GetChildren() do
				local name = child.Name
				if string.find(name, tag, 1, true) then
					local clickDetector = child:FindFirstChildWhichIsA("ClickDetector", true)
					local head = child:FindFirstChild("Head")
					local part = if head and head:IsA("BasePart") then head else child:FindFirstChildWhichIsA("BasePart", true)
					if clickDetector and part then
						local priceText = string.match(name, "%$([%d,]+)")
						return clickDetector, part, priceText and tonumber((string.gsub(priceText, ",", "")))
					end
				end
			end
		end
		return nil, nil, nil
	end
	local function buyItem(itemName)
		local fireClick = fireclickdetector
		if type(fireClick) ~= "function" then
			if not state._warned then
				state._warned = true
				warn("[Glory] your executor has no fireclickdetector, Purchasing is off")
			end
			return false
		end
		local character = localPlayer.Character
		local rootPart = character and character:FindFirstChild("HumanoidRootPart")
		if not rootPart or not isAliveTarget(character) then
			return false
		end
		local clickDetector, part, price = findShopItem(itemName)
		local currency = dataValue("Currency")
		if not clickDetector or not part or not price or not currency or currency < price then
			return false
		end
		local startCFrame = rootPart.CFrame
		local targetCFrame = CFrame.new(part.Position) * startCFrame.Rotation
		pcall(fireClick, clickDetector)
		RunService.Heartbeat:Wait()
		local bought = false
		while rootPart.Parent and isAliveTarget(character) do
			rootPart.CFrame = targetCFrame
			rootPart.AssemblyLinearVelocity = zeroVector
			pcall(fireClick, clickDetector)
			RunService.Heartbeat:Wait()
			if currency - (dataValue("Currency") or currency) == price then
				bought = true
				break
			end
		end
		if rootPart.Parent then
			rootPart.CFrame = startCFrame
			rootPart.AssemblyLinearVelocity = zeroVector
		end
		return bought
	end
	local function armorLabel(armorSetting)
		return armorSetting.Type or "High-Medium Armor"
	end
	local function hasWeapon(container, weaponName)
		for _, searchIn in { container, (localPlayer:FindFirstChildOfClass("Backpack")) } do
			if searchIn then
				for _, child in searchIn:GetChildren() do
					if child:IsA("Tool") and mod_J.matches(child.Name, weaponName) then
						return true
					end
				end
			end
		end
		return false
	end
	local function missingWeapons(weaponSetting, character)
		local weapons, missing = weaponSetting.Weapons, {}
		if type(weapons) == "table" then
			local timestamp = now()
			for _, weaponName in weapons do
				if type(weaponName) == "string" then
					local boughtAt = weaponsBought[stripBrackets(weaponName)]
					if (if boughtAt then timestamp - boughtAt > 2 else not boughtAt) and not hasWeapon(character, weaponName) then
						missing[#missing + 1] = stripBrackets(weaponName)
					end
				end
			end
		end
		return missing
	end
	local function lowAmmoTool(ammoSetting, character)
		local ammoAmounts = ammoSetting.Weapons
		if type(ammoAmounts) == "table" then
			for _, searchIn in { character, (localPlayer:FindFirstChildOfClass("Backpack")) } do
				if searchIn then
					for _, tool in searchIn:GetChildren() do
						if tool:IsA("Tool") then
							local needed, owned = tonumber(mod_J.lookup(ammoAmounts, tool.Name)), dataValue("Inventory", tool.Name)
							if needed and owned and owned < needed then
								return tool.Name
							end
						end
					end
				end
			end
		end
		return nil
	end
	local function buyWeapons(weaponNames)
		for _, weaponName in weaponNames do
			if buyItem(weaponName) then
				weaponsBought[weaponName] = now()
			end
		end
	end
	local function runPurchase(fn, ...)
		state.busy = true
		task.spawn(function(...)
			local ok, err = pcall(fn, ...)
			if not ok then
				warn("[Glory] purchase failed: " .. tostring(err))
			end
			state.busy = false
		end, ...)
	end
	local function update(dt)
		local elapsed = state._elapsed + dt
		if elapsed < 0.2 then
			state._elapsed = elapsed
			return
		end
		state._elapsed = 0
		local purchasing, character = readConfig(), localPlayer.Character
		if not purchasing or state.busy or not isAliveTarget(character) then
			return
		end
		local armorSetting, weaponSetting, ammoSetting = enabledMode(purchasing, "Armor", "Below"), enabledMode(purchasing, "Weapons", "Missing"), enabledMode(purchasing, "Ammo", "Below")
		if armorSetting and armorOf(character) < (tonumber(armorSetting.Below) or 50) then
			runPurchase(buyItem, armorLabel(armorSetting))
			return
		end
		if weaponSetting then
			local weapons = missingWeapons(weaponSetting, character)
			if #weapons > 0 then
				runPurchase(buyWeapons, weapons)
				return
			end
		end
		if ammoSetting then
			local toolName = lowAmmoTool(ammoSetting, character)
			if toolName then
				runPurchase(buyItem, stripBrackets(toolName) .. " Ammo")
			end
		end
	end
	local function onInputBegan(input, gameProcessed)
		local purchasing, otherKeybinds = readConfig()
		local character = localPlayer.Character
		if gameProcessed then
			return
		end
		if not purchasing then
			return
		end
		if not otherKeybinds then
			return
		end
		if state.busy then
			return
		end
		if not isAliveTarget(character) then
			return
		end
		local armorBinding = enabledMode(purchasing, "Armor", "Keybind")
		local weaponBinding = enabledMode(purchasing, "Weapons", "Keybind")
		local ammoBinding = enabledMode(purchasing, "Ammo", "Keybind")
		if armorBinding and keyMatches(input, otherKeybinds["Buy Armor"]) then
			runPurchase(buyItem, armorLabel(armorBinding))
		elseif weaponBinding and keyMatches(input, otherKeybinds["Buy Weapons"]) then
			local weapons = missingWeapons(weaponBinding, character)
			if 0 < #weapons then
				runPurchase(buyWeapons, weapons)
			end
		elseif ammoBinding and keyMatches(input, otherKeybinds["Buy Ammo"]) then
			local tool = character:FindFirstChildOfClass("Tool")
			if tool then
				runPurchase(buyItem, stripBrackets(tool.Name) .. " Ammo")
			end
		end
	end
	state.start = function(maid)
		maid:GiveTask(RunService.Heartbeat:Connect(mod_z.wrap("Purchasing", update)))
		maid:GiveTask(UserInputService.InputBegan:Connect(onInputBegan))
		maid:GiveTask(function()
			state.busy = false
			table.clear(weaponsBought)
		end)
	end
	return state
end)
glory.a8 = function()
	local M = {}
	M.alive = false
	M.enabled = false
	M.skinModules = {}
	M.entryLookup = {}
	M.pendingSkins = {}
	M.configuredSkins = {}
	M.registryScheduled = false
	M.selected = {}
	M.toolStates = {}
	M.containerConnections = {}
	M.globalConnections = {}
	M.guiConnections = {}
	M.reloadCache = {}
	M.profileCache = {}
	M.rolesCache = {}
	M.analysisCache = {}
	M.rigCache = {}
	M.harvestScans = {}
	M.animationInstances = {}
	M.harvested = { joints = {}, sounds = {}, grips = {} }
	M.skinsValue = nil
	M.equipValue = nil
	M.serverSkinsJson = nil
	M.serverEquipJson = nil
	M.writtenSkinsJson = nil
	M.writtenEquipJson = nil
	M.entriesContainer = nil
	M.config = function()
		local glory = shared.glory
		if glory then
			glory = glory.Cosmetics
			if glory then
				return glory["Skin Changer"]
			end
		end
		return glory
	end
	M.unlocksAll = function()
		local config = M.config()
		return config ~= nil and config["Unlock All"] == true
	end
	M.skinFor = function(tool)
		if M.alive and M.enabled then
			return M.selected[tool]
		end
		return nil
	end
	return M
end
glory.a9 = function()
	local cf = CFrame.new
	local defaultJointC0 = cf(0, -0.15, 0)
	local action2 = Enum.AnimationPriority.Action2
	local action3 = Enum.AnimationPriority.Action3
	local action4 = Enum.AnimationPriority.Action4
	local proxySizeVector = Vector3.new(0.05, 0.05, 0.05)
	local saberColors = {
		Galactic = Color3.fromRGB(122, 170, 218),
		["Galactic-Red"] = Color3.fromRGB(218, 134, 122),
	}
	local saberSizeVector = Vector3.new(0.22626357, 3.33464503, 0.22626412)
	local nonToolCategories = {
		["[House]"] = true,
		["[Wallet]"] = true,
		["[Vehicle]"] = true,
		["[Stomps]"] = true,
		["[Mask]"] = true,
	}
	local unlockExcludedCategories = { ["[House]"] = true, ["[Vehicle]"] = true }
	local categoryKeys = {
		["[Knife]"] = "knife",
		["[Double-Barrel SG]"] = "db",
		["[Revolver]"] = "rev",
		["[RPG]"] = "rpg",
		["[TacticalShotgun]"] = "tac",
		["[Flamethrower]"] = "ft",
		["[DrumGun]"] = "drum",
		["[AK47]"] = "ak",
		["[Rifle]"] = "rifle",
		["[Shotgun]"] = "shotgun",
		["[Silencer]"] = "silencer",
	}
	local knifeTokens = { "knife", "sword", "scythe", "karambit", "dagger" }
	local gunTokens = {
		{ "flamethrower", "ft" },
		{ "silencer", "silencer" },
		{ "shotgun", "shotgun" },
		{ "rifle", "rifle" },
		{ "drum", "drum" },
		{ "rpg", "rpg" },
		{ "revolver", "rev" },
		{ "rev", "rev" },
		{ "tac", "tac" },
		{ "db", "db" },
	}
	local rolePatterns = {
		{ "chargeattack", "charge" },
		{ "charge", "charge" },
		{ "slash", "slash" },
		{ "swing", "slash" },
		{ "pullout", "equip" },
		{ "equip", "equip" },
		{ "draw", "equip" },
		{ "start", "equip" },
		{ "load", "equip" },
		{ "idle", "idle" },
		{ "loop", "idle" },
	}
	local knifeStorageMap = {
		rgbdualbayonets = { "DualBayonets" },
		penguinicecream = { "Penguin" },
		rubyfan = { "Ruby" },
		rgbbutterfly = { "Emerald Butterfly" },
		girl = { "Match", "girl" },
		boy = { "Match", "boy" },
		purpledagger = { "Daggers", "purple" },
		bluedagger = { "Daggers", "blue" },
		greendagger = { "Daggers", "green" },
		reddagger = { "Daggers", "red" },
	}
	local knifeEquipIds = {
		goldenagetanto = "rbxassetid://13473404819",
		whitetanto = "rbxassetid://13473404819",
		gpoknife = "rbxassetid://14014278925",
		gpoknifeprestige = "rbxassetid://14014278925",
	}
	local pulloutOffsets = {
		gpoknife = {
			cf(2.38418579e-7, -0.149951458, 5.96046448e-8, 1, 0, 0, 0, 1, 0, 0, 0, 1),
			CFrame.identity,
		},
		gpoknifeprestige = {
			cf(2.38418579e-7, -0.149951458, 5.96046448e-8, 1, 0, 0, 0, 1, 0, 0, 0, 1),
			CFrame.identity,
		},
	}
	local knifeNoEquip = { emerald = true }
	local knifeSlashStorage = { gpoknifeprestige = "PrestigeCandyCane" }
	local goldenAgeTantoHandOffsets = {
		cf(-5.55111512e-17, -0.2, -1.2, 0.109734311, 1.34385773e-17, -0.993960955, 0.993960956, 3.35081782e-11, 0.109734311, 3.41671701e-10, -1, -1.51777613e-11),
	}
	local gpoknifePulloutCFrame = cf(0, -0.32, -1.07, -7.88645575e-18, 0.128795597, -0.991671162, 5.09994216e-19, 0.991671162, 0.128795597, 1, 5.09994216e-19, -7.88645575e-18)
	local gpoknifeHandOffsets = {
		gpoknifePulloutCFrame,
		defaultJointC0,
	}
	local prestigePulloutCFrame = cf(0, -0.32, -1.07, -7.88645575e-18, 0.128795597, -0.991671162, 5.09994216e-19, 0.991671162, 0.128795597, 1, 5.09994216e-19, -7.88645575e-18)
	local prestigeHandOffsets = {
		prestigePulloutCFrame,
		defaultJointC0,
	}
	return {
		skinDataUrl = "https://raw.githubusercontent.com/percxs/storage/refs/heads/main/SkinModules",
		skinDataRetry = 10,
		harvestInterval = 2,
		reassertInterval = 0.5,
		maxHarvestScans = 5,
		defaultJointC0 = defaultJointC0,
		priorityIdle = action2,
		priorityEquip = action3,
		priorityAction = action4,
		proxySize = proxySizeVector,
		attackDebounce = 0.3,
		saberColors = saberColors,
		saberMeshId = "rbxassetid://13631448150",
		saberSize = saberSizeVector,
		saberOffset = 2.31074929,
		saberIgniteTime = 0.25,
		nonToolCategories = nonToolCategories,
		unlockExcludedCategories = unlockExcludedCategories,
		categoryKeys = categoryKeys,
		knifeTokens = knifeTokens,
		gunTokens = gunTokens,
		rolePatterns = rolePatterns,
		knifeStorage = knifeStorageMap,
		knifeEquipIds = knifeEquipIds,
		pulloutJoints = pulloutOffsets,
		knifeNoEquip = knifeNoEquip,
		knifeSlashStorage = knifeSlashStorage,
		knifeHandOffsets = {
			goldenagetanto = goldenAgeTantoHandOffsets,
			gpoknife = gpoknifeHandOffsets,
			gpoknifeprestige = prestigeHandOffsets,
			heaven = {
				cf(-0.02, -0.819999995, 0.199999999, 0.99781302, 1.54515911e-25, 0.0660997502, 0.0596208707, 0.431770923, -0.900010678, -0.0285399502, 0.901983298, 0.430826649),
			},
			lovekukri = {
				cf(-0.14, 0.14, -1.62, -0.996240196, -0.0866341245, 1.2246468e-16, -4.27954223e-11, -4.07653104e-10, -1, 0.0866341245, -0.996240196, -3.35081385e-11),
			},
			purpledagger = {
				cf(-0.13, -0.240000001, -1.8, 0.115457263, 1.41394369e-17, 0.993312448, -0.993175912, -0.0165798681, 0.115441393, 0.0164689899, -0.999862544, -0.00191426626),
			},
			bluedagger = {
				cf(-0.13, -0.240000001, -1.8, 0.115457263, 1.41394369e-17, 0.993312448, -0.993175912, -0.0165798681, 0.115441393, 0.0164689899, -0.999862544, -0.00191426626),
			},
			greendagger = {
				cf(-0.13, -0.239999999, -1.07, 0.115457263, 1.41394369e-17, 0.993312448, -0.993175912, -0.0165798681, 0.115441393, 0.0164689899, -0.999862544, -0.00191426626),
			},
			reddagger = {
				cf(-0.13, -0.239999999, -1.07, 0.115457263, 1.41394369e-17, 0.993312448, -0.993175912, -0.0165798681, 0.115441393, 0.0164689899, -0.999862544, -0.00191426626),
			},
		},
		characterRootPoses = { HumanoidRootPart = true, LowerTorso = true, UpperTorso = true, Torso = true },
		handSides = {
			RightHand = "right",
			LeftHand = "left",
			["Right Arm"] = "right",
			["Left Arm"] = "left",
		},
		genericWords = { knife = true, dagger = true, karambit = true, sword = true, prestige = true },
		equipSoundNames = { "EquipSFX", "Equip", "TantoEquip", "On" },
	}
end
glory.aA = function()
	local slowSwitchWeapons = glory.au().slowSwitchWeapons
	return function(previousWeapon, nextWeapon)
		if previousWeapon then
			if not slowSwitchWeapons[previousWeapon] then
				return 0.1
			end
			if slowSwitchWeapons[nextWeapon] then
				return 0.5
			end
		end
		return 0.1
	end
end
glory.aB = function()
	local mod_ay = glory.ay()
	local mod_au = glory.au()
	local mod_av = glory.av()
	local mod_d = glory.d()
	local mod_J = glory.J()
	local mod_aA = glory.aA()
	local Workspace = mod_d.get("Workspace")
	local isSpecialPlace = mod_au.isSpecialPlace
	local deadState = Enum.HumanoidStateType.Dead
	local now = os.clock
	local function validateShot(character, bodyEffects, tool)
		local isFlintlock = mod_J.matches(tool.Name, "Flintlock")
		local serverAim = Workspace:GetAttribute("SERVER_AIM")
		if (not isFlintlock and serverAim) or (isFlintlock and (serverAim or Workspace:GetAttribute("FlintlockDisabled"))) then
			return false, "server aim / flintlock disabled"
		end
		local ammo = tool.Ammo
		if character:FindFirstChild("FULLY_LOADED_CHAR") == nil then
			return false, "no FULLY_LOADED_CHAR"
		elseif character:FindFirstChild("FORCEFIELD") then
			return false, "FORCEFIELD"
		elseif character:GetAttribute("BasketballTeam") then
			return false, "basketball"
		elseif character:GetAttribute("BasketballZone") then
			return false, "basketball"
		elseif character:FindFirstChild("GRABBING_CONSTRAINT") then
			return false, "grabbing"
		elseif character:FindFirstChild("Christmas_Sock") then
			return false, "christmas sock"
		elseif character:FindFirstChild("[CarHitBox]") then
			return false, "in car"
		elseif bodyEffects.Cuff.Value == true then
			return false, "cuffed"
		elseif bodyEffects.Attacking.Value == true then
			return false, "attacking"
		elseif bodyEffects["K.O"].Value == true then
			return false, "knocked"
		elseif bodyEffects.Grabbed.Value then
			return false, "grabbed"
		elseif bodyEffects.Reload.Value == true and (bodyEffects.Reload:GetAttribute("ShellReload") ~= tool.Name or ammo.Value <= 0) then
			return false, "reloading"
		elseif bodyEffects.Dead.Value == true then
			return false, "dead"
		elseif tool:GetAttribute("Cooldown") then
			return false, "tool Cooldown attribute"
		end
		local shootingCooldown = tool:FindFirstChild("ShootingCooldown")
		if not shootingCooldown then
			return true, nil
		end
		local timestamp, lastShotAt = now(), tool:GetAttribute("LocalLastShotAt")
		if lastShotAt and timestamp - lastShotAt < shootingCooldown.Value * mod_av.delay(tool.Name) then
			return false, "local shooting cooldown"
		end
		local lastFiredGun, lastGunShotAt = character:GetAttribute("LocalLastFiredGun"), character:GetAttribute("LocalLastGunShotAt")
		if lastFiredGun ~= tool.Name and lastGunShotAt and timestamp - lastGunShotAt < mod_aA(lastFiredGun, tool.Name) then
			return false, "local switch cooldown"
		end
		local serverFiredGun, serverGunShotAt = character:GetAttribute("LastFiredGun"), character:GetAttribute("LastGunShotAt")
		if serverFiredGun == tool.Name or not serverGunShotAt or Workspace:GetServerTimeNow() - serverGunShotAt >= mod_aA(serverFiredGun, tool.Name) then
			return true, nil
		end
		return false, "server switch cooldown"
	end
	return function(character)
		if not character then
			return false, "no character"
		end
		local humanoid = character:FindFirstChild("Humanoid")
		if not humanoid or humanoid.Health <= 0 or humanoid:GetState() == deadState then
			return false, "dead or no humanoid"
		end
		local bodyEffects = character:FindFirstChild("BodyEffects")
		local tool = bodyEffects and character:FindFirstChildWhichIsA("Tool")
		local handle = tool and tool:FindFirstChild("Handle")
		if not bodyEffects or not tool or not handle or not tool:FindFirstChild("Ammo") then
			return false, "missing BodyEffects/tool/Handle/Ammo"
		end
		if not isSpecialPlace then
			local noAmmoSound = handle:FindFirstChild("NoAmmo")
			if bodyEffects:FindFirstChild("Block") then
				mod_ay.playerShot(handle)
				if noAmmoSound and noAmmoSound:IsA("Sound") then
					noAmmoSound:Play()
				end
				return false, "blocking"
			end
			if tool.Ammo.Value == 0 then
				if noAmmoSound and noAmmoSound:IsA("Sound") then
					noAmmoSound:Play()
				end
				return false, "no ammo"
			end
		end
		return validateShot(character, bodyEffects, tool)
	end
end
glory.aC = LPH_NO_VIRTUALIZE(function()
	local mod_aw = glory.aw()
	local mod_d = glory.d()
	local players = mod_d.get("Players")
	local replicatedStorage = mod_d.get("ReplicatedStorage")
	local localPlayer = players.LocalPlayer
	local newVector3 = Vector3.new
	local M = {}
	M.ahead = 3
	M.index = 0
	M._rolled = table.create(5)
	M.scale = {
		["[Shotgun]"] = 1,
		["[Double-Barrel SG]"] = 1,
		["[TacticalShotgun]"] = 1,
		["[Drum-Shotgun]"] = 0.756,
	}
	local function hash(seed)
		local mixed = bit32.bxor(seed, bit32.rshift(seed, 16))
		local scrambled = (mixed * 13613 + mixed * 32747 % 65536 * 65536) % 4294967296
		local mixedAgain = bit32.bxor(scrambled, bit32.rshift(scrambled, 15))
		local scrambledAgain = (mixedAgain * 42635 + mixedAgain * 33900 % 65536 * 65536) % 4294967296
		return bit32.bxor(scrambledAgain, LPH_RUNTIME:qB((LPH_RUNTIME[109](bit32.rshift(scrambledAgain, 16)))))
	end
	local function rollOffset(seed, salt, scale)
		local x = (hash(bit32.bxor(seed, salt)) / 2147483648 - 1) * 0.05 * scale
		local y = (hash(bit32.bxor(seed, salt + 1)) / 2147483648 - 1) * 0.1 * scale
		local z = (hash(bit32.bxor(seed, salt + 2)) / 2147483648 - 1) * 0.05 * scale
		return newVector3(x, y, z)
	end
	M.roll = function(seed, salt, legacy, weaponName)
		local base = hash(bit32.bxor(seed, salt))
		local scale = M.scale[weaponName] or 1
		local rolled = M._rolled
		if legacy then
			local offset = rollOffset(base, 0, scale)
			rolled[1], rolled[2], rolled[3], rolled[4], rolled[5] = offset, -offset, offset / 2, -offset / 2, offset * 0.7
		else
			for i = 1, 5 do
				rolled[i] = rollOffset(base, (i - 1) * 3, scale)
			end
		end
		return rolled
	end
	M.shotgun = function(weaponName)
		M.index = M.index + 1
		local spreadKey = localPlayer:GetAttribute("ShotgunSpreadKey")
		local seed = if type(spreadKey) ~= "number" then math.random(0, 2147483647) else spreadKey
		return M.roll(seed, M.index, mod_aw.isLegacy(), weaponName), M.index
	end
	M.start = function(maid)
		local mainEvent = replicatedStorage:FindFirstChild("MainEvent")
		if not mainEvent then
			return
		end
		if not mainEvent:IsA("RemoteEvent") then
			return
		end
		maid:GiveTask(mainEvent.OnClientEvent:Connect(nil))
	end
	return M
end)
glory.aD = function()
	local cf = CFrame.new
	return {
		["[Glock]"] = { mode = "Single", offset = cf(0.6, 0.25, 0) },
		["[Silencer]"] = { mode = "Single", offset = cf(0, 0.4, 1.3) },
		["[Revolver]"] = { mode = "Single", offset = cf(-1, 0.4, 0) },
		["[Deagle]"] = { mode = "Single", offset = cf(0, 0.382, -1.568) },
		["[Flintlock]"] = { mode = "Flintlock", offset = cf(0, 0.382, -1.568) },
		["[Rifle]"] = {
			mode = "Single",
			offset = cf(0, 0.25, 2.5),
			gate = 1.3095,
			aimDistance = 50,
			noCooldown = true,
		},
		["[AK47]"] = { mode = "Auto", offset = cf(-0.1, 0.5, -2.5), gate = 0.15 },
		["[AR]"] = { mode = "Auto", offset = cf(2, 0.35, 0), gate = 0.15 },
		["[SMG]"] = { mode = "Auto", offset = cf(0, 1, 0.5), gate = 0.6 },
		["[P90]"] = { mode = "Auto", offset = cf(0, 0.2, -1.7), gate = 0.6 },
		["[DrumGun]"] = { mode = "Auto", offset = cf(0, 0.4, 2.4), gate = 0.6 },
		["[LMG]"] = {
			mode = "Auto",
			offset = cf(0, 0.7, -3.8),
			gate = 0.62,
			waitFirst = true,
			stamp = true,
		},
		["[SilencerAR]"] = {
			mode = "Auto",
			offset = cf(2.5, 0.35, 0),
			gatePad = 0.02,
			waitFirst = true,
			loopPad = 0,
		},
		["[AUG]"] = { mode = "Burst", offset = cf(-0.1, 0.4, 1.8) },
		["[Shotgun]"] = { mode = "Shotgun", offset = cf(0, 0.25, 2.5), gate = 1.2, noCooldown = true },
		["[TacticalShotgun]"] = { mode = "Shotgun", offset = cf(0, 0.25, -2.5) },
		["[Double-Barrel SG]"] = { mode = "Shotgun", offset = cf(0, 0.35, -2.2), gatePad = 0.0595 },
		["[Drum-Shotgun]"] = { mode = "AutoShotgun", offset = cf(-0.1, 0.5, -2.5), gateScale = 1.5 },
	}
end
glory.aE = function()
	local mod_aB = glory.aB()
	local mod_d = glory.d()
	local mod_aC = glory.aC()
	local mod_aD = glory.aD()
	local replicatedStorage = mod_d.get("ReplicatedStorage")
	local function defaultGateScale()
		return 1
	end
	local M = {}
	M.current = {
		weapons = mod_aD,
		canShoot = mod_aB,
		waitsForSound = true,
		gateScale = defaultGateScale,
		usesToolRemote = true,
		remote = function()
			local mainEvent = replicatedStorage:FindFirstChild("MainEvent")
			return if mainEvent and mainEvent:IsA("RemoteEvent") then mainEvent else nil
		end,
		spread = function(shot)
			return mod_aC.shotgun(shot.tool.Name)
		end,
		shootGun = function(remote, tool, ammo, hitInfo, seed, extra, tail)
			if extra then
				remote:FireServer("ShootGun", tool, ammo, hitInfo.position, hitInfo.hit, hitInfo.normal, seed, extra, tail)
			else
				remote:FireServer("ShootGun", tool, ammo, hitInfo.position, hitInfo.hit, hitInfo.normal)
			end
		end,
	}
	local defaults = M.current
	M.use = function(overrides)
		M.current = setmetatable(overrides, { __index = defaults })
	end
	return M
end
glory.aF = function()
	local mod_P = glory.P()
	local mod_d = glory.d()
	local Workspace = mod_d.get("Workspace")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local otherPlayers = mod_P.others
	local now = os.clock
	local exclude = Enum.RaycastFilterType.Exclude
	local M = {}
	M._protected = table.create(4)
	M._scratch = table.create(4)
	M._protectedAt = -1
	M._version = 0
	M._bush = nil
	M._ignored = nil
	M._foldersAt = -1
	local function newFilterState()
		local raycastParams = RaycastParams.new()
		raycastParams.FilterType = exclude
		raycastParams.IgnoreWater = true
		return {
			params = raycastParams,
			filter = table.create(8),
			first = nil,
			second = nil,
			bush = nil,
			ignored = nil,
			version = -1,
		}
	end
	local aimFilter = newFilterState()
	local bulletFilter = newFilterState()
	local shotFilters = {}
	local lastCleanup = now()
	local function getBushAndIgnored()
		local bush, ignored = M._bush, M._ignored
		local bothValid = (if bush then bush.Parent == Workspace else not bush) and (if ignored then ignored.Parent == Workspace else not ignored)
		if not (bothValid and bush and ignored) then
			local timestamp = now()
			local shouldRefresh = if bothValid then timestamp - M._foldersAt >= 1 else true
			if shouldRefresh then
				M._foldersAt = timestamp
				bush, ignored = Workspace:FindFirstChild("Bush"), Workspace:FindFirstChild("Ignored")
				M._bush = bush
				M._ignored = ignored
			end
		end
		return bush, ignored
	end
	local function isHiddenCharacter(character)
		if character:GetAttribute("AdminInvisible") == true then
			return true
		end
		if character:GetAttribute("BatmanFlight") ~= true then
			return false
		end
		local flight = character:FindFirstChild("BatmanFlight")
		return flight ~= nil and flight:GetAttribute("HumanoidFlight") ~= true
	end
	local function refreshProtected()
		local timestamp = now()
		if timestamp - M._protectedAt < 0.1 then
			return
		end
		M._protectedAt = timestamp
		local scratch, protected = M._scratch, M._protected
		local playerCount = #otherPlayers
		local count = 0
		for i = 1, playerCount do
			local character = otherPlayers[i].Character
			if character and isHiddenCharacter(character) then
				count = count + 1
				scratch[count] = character
			end
		end
		local changed = count ~= #protected
		if count == #protected then
			for i = 1, count do
				if scratch[i] ~= protected[i] then
					changed = true
					break
				end
			end
		end
		if changed then
			M._protected = scratch
			M._scratch = protected
			M._version = M._version + 1
		end
		table.clear(M._scratch)
	end
	local function buildParams(state, first, second, bush, ignored, includeProtected)
		local version = if includeProtected then M._version else 0
		if not (state.first == first and state.second == second and state.bush == bush and state.ignored == ignored and state.version == version) then
			state.first = first
			state.second = second
			state.bush = bush
			state.ignored = ignored
			state.version = version
			local filter = state.filter
			table.clear(filter)
			if first then
				filter[#filter + 1] = first
			end
			if second then
				filter[#filter + 1] = second
			end
			if bush then
				filter[#filter + 1] = bush
			end
			if ignored then
				filter[#filter + 1] = ignored
			end
			if includeProtected then
				for _, character in M._protected do
					filter[#filter + 1] = character
				end
			end
			state.params.FilterDescendantsInstances = filter
		end
		return state.params
	end
	local function aimParams()
		refreshProtected()
		local _, ignored = getBushAndIgnored()
		return buildParams(aimFilter, localPlayer.Character, nil, nil, ignored, true)
	end
	M.aim = aimParams
	local function bulletParams(part)
		refreshProtected()
		local bush, ignored = getBushAndIgnored()
		return buildParams(bulletFilter, part, nil, bush, ignored, true)
	end
	M.bullet = bulletParams
	local function shotParams(part)
		local bush, ignored = getBushAndIgnored()
		local timestamp = now()
		if timestamp - lastCleanup >= 5 then
			lastCleanup = timestamp
			for cachedPart in shotFilters do
				if not cachedPart.Parent then
					shotFilters[cachedPart] = nil
				end
			end
		end
		local state = shotFilters[part]
		if not state then
			state = newFilterState()
			shotFilters[part] = state
		end
		return buildParams(state, part, localPlayer.Character, bush, ignored, false)
	end
	M.shot = shotParams
	return M
end
glory.aG = function()
	local mod_au = glory.au()
	local mod_aw = glory.aw()
	local mod_av = glory.av()
	local mod_aF = glory.aF()
	local mod_d = glory.d()
	local players = mod_d.get("Players")
	local workspace = mod_d.get("Workspace")
	local localPlayer = players.LocalPlayer
	local mouse = localPlayer:GetMouse()
	local now = os.clock
	local targetCache = {
		_at = -1,
		_range = 0,
		_cframe = CFrame.identity,
		_x = 0,
		_y = 0,
		_result = Vector3.zero,
	}
	local function castRay(camera, range)
		local raycastParams = mod_aF.aim()
		if mod_aw.isMobileShiftLock() or mod_aw.isMobileAiming() then
			local origin, direction = camera.CFrame.Position, camera.CFrame.LookVector * range
			local hit = workspace:Raycast(origin, direction, raycastParams)
			return if hit then hit.Position else origin + direction
		end
		local ray = camera:ScreenPointToRay(mouse.X, mouse.Y)
		local hit = workspace:Raycast(ray.Origin, ray.Direction * range, raycastParams)
		if hit then
			return hit.Position
		end
		local cframe = camera.CFrame
		local lookVector = cframe.LookVector
		local farPoint = cframe.Position + lookVector * range
		return ray.Origin + ray.Direction * ((farPoint - ray.Origin):Dot(lookVector) / ray.Direction:Dot(lookVector))
	end
	local function target(range)
		local camera = workspace.CurrentCamera
		local clampedRange = math.min(range or mod_au.defaultRange, mod_au.castLimit)
		local timestamp = now()
		local cameraCFrame = camera.CFrame
		local mouseX, mouseY = mouse.X, mouse.Y
		if timestamp - targetCache._at <= 0.002 and targetCache._range == clampedRange and targetCache._cframe == cameraCFrame and targetCache._x == mouseX and targetCache._y == mouseY then
			return targetCache._result
		end
		local result = castRay(camera, clampedRange)
		targetCache._at = timestamp
		targetCache._range = clampedRange
		targetCache._cframe = cameraCFrame
		targetCache._x = mouseX
		targetCache._y = mouseY
		targetCache._result = result
		return result
	end
	targetCache.target = target
	local function get(origin, range)
		local aimPosition, character = mod_av.aimPosition, localPlayer.Character
		local tool = aimPosition and character and character:FindFirstChildWhichIsA("Tool")
		local forced = mod_av.forcedAim or (if aimPosition then if tool then aimPosition(tool.Name) else nil else nil)
		local delta = (forced or targetCache.target(range)) - origin
		return delta.Unit, delta.Magnitude, forced
	end
	targetCache.get = get
	return targetCache
end
glory.aH = function()
	local mod_ax = glory.ax()
	local mod_av = glory.av()
	local replicatedStorage = glory.d().get("ReplicatedStorage")
	local function defaultBeam()
		local existing = replicatedStorage:FindFirstChild("GunBeam")
		local beam
		if existing then
			beam = existing:Clone()
		else
			beam = Instance.new("Beam")
			beam.Color = ColorSequence.new(Color3.new(1, 0.545098, 0.14902))
			beam.FaceCamera = true
			beam.Width0 = 0.1
			beam.Width1 = 0.1
		end
		local beamColor = mod_av.beamColor
		if beamColor and beam:IsA("Beam") then
			beam.Color = ColorSequence.new(beamColor)
		end
		return beam
	end
	local function findBeamChild(parent, name)
		return parent:FindFirstChild(name) or parent:FindFirstChild("GunBeam") or parent:FindFirstChildOfClass("Beam") or parent:FindFirstChildWhichIsA("BasePart")
	end
	local function selectBeam(skinName, muzzleName, isLeft, skipPart)
		local skinAssets = mod_ax.path(replicatedStorage, "SkinAssets", "GunBeam")
		local skinFolder, beam = skinAssets and skinAssets:FindFirstChild(muzzleName)
		if skinFolder then
			local beamName = if isLeft then "LeftGunBeam" else "GunBeam"
			beam = findBeamChild(skinFolder, beamName)
			local different = beam and beam:IsA("BasePart") and beam:FindFirstChild("Different_GunBeam")
			if different then
				local variant = different:FindFirstChild(skinName)
				beam = variant and findBeamChild(variant, beamName)
			end
		end
		if beam and not beam:IsA("BasePart") then
			return beam:Clone(), nil
		end
		if beam and not skipPart then
			return { Parent = nil, Attachment0 = nil, Attachment1 = nil }, beam:Clone()
		end
		return defaultBeam(), nil
	end
	return { default = defaultBeam, select = selectBeam }
end
glory.aI = function()
	local tweenService = glory.d().get("TweenService")
	local createInstance = Instance.new
	local udim2 = UDim2.new
	local tweenInfo = TweenInfo.new
	local bounce = Enum.EasingStyle.Bounce
	local easingDirection = Enum.EasingDirection.In
	local function play(part, tool, skipLight, skipGui)
		local light = createInstance("PointLight")
		light.Brightness = 0.5
		light.Range = 15
		light.Shadows = true
		light.Color = Color3.new(1, 1, 1)
		light.Enabled = not skipLight
		light.Parent = part
		local shootGui = tool:FindFirstChild("ShootBBGUI")
		local shootImage = shootGui and not skipGui and shootGui:FindFirstChild("Shoot")
		if not shootImage then
			return
		end
		shootImage.Size = udim2(0, 0, 0, 0)
		shootImage.ImageTransparency = 1
		shootImage.Visible = true
		tweenService:Create(shootImage, tweenInfo(0.4, bounce, easingDirection, 0, false, 0), { ImageTransparency = 0.4, Size = udim2(1, 0, 1, 0) }):Play()
		tweenService:Create(light, tweenInfo(0.4, bounce, easingDirection, 0, false, 0), { Range = 0 }):Play()
		task.wait(0.4)
		part:Destroy()
		tweenService:Create(shootImage, tweenInfo(0.2, bounce, easingDirection, 0, false, 0), { ImageTransparency = 1, Size = udim2(1, 0, 1, 0) }):Play()
		task.wait(0.2)
		shootImage.Visible = false
	end
	return { play = play }
end
glory.aJ = function()
	if not (14267 <= func_f213(2664)) then
		while true do
		end
	end
	local mod_ax = glory.ax()
	local mod_d = glory.d()
	local replicatedStorage = mod_d.get("ReplicatedStorage")
	local workspace = mod_d.get("Workspace")
	local cframeNew = CFrame.new
	local cframeAngles = CFrame.Angles
	local function emit(skinName, position, hitPart, normal, skip)
		local map = workspace:FindFirstChild("MAP")
		if not hitPart or not normal or skip or not skinName or not map or not hitPart:IsDescendantOf(map) then
			return
		end
		local skinAssets = mod_ax.path(replicatedStorage, "SkinAssets", "GunBeam")
		local skin = skinAssets and skinAssets:FindFirstChild(skinName)
		local impact = skin and skin:FindFirstChild("Impact")
		if not impact then
			return
		end
		local clone = impact:Clone()
		clone.Parent = workspace:FindFirstChild("Ignored") or workspace
		clone:PivotTo(cframeNew(position, position + normal * 5) * cframeAngles(-1.5707963267948966, 0, 0))
		for _, descendant in clone:GetDescendants() do
			if descendant:IsA("ParticleEmitter") then
				descendant:Emit(descendant:GetAttribute("EmitCount") or 1)
			end
		end
		task.delay(1.5, function()
			clone:Destroy()
		end)
	end
	return { emit = emit }
end
glory.aK = function()
	local mod_ax = glory.ax()
	local replicatedStorage = glory.d().get("ReplicatedStorage")
	local function defaultMesh(skinFolder)
		local default = skinFolder:FindFirstChild("Default")
		return default and default:FindFirstChild("Mesh")
	end
	local function findAttachment(parent, name)
		local child = parent and (parent:FindFirstChild(name) or parent:FindFirstChild(name, true))
		return if child then if child:IsA("Attachment") then child else nil else nil
	end
	local function find(skinFolder)
		return findAttachment(defaultMesh(skinFolder), "Muzzle")
	end
	local function findLeft(skinFolder)
		return findAttachment(defaultMesh(skinFolder), "LeftMuzzle")
	end
	local function emit(handle, index, skinName, isLeft, parent)
		local particles = mod_ax.path(replicatedStorage, "SkinAssets", "GunSkinMuzzleParticle")
		local skinParticles = particles and particles:FindFirstChild(skinName)
		if not skinParticles then
			return false
		end
		local muzzleName = if isLeft then "LeftMuzzle" else "Muzzle"
		if not skinParticles:FindFirstChild(muzzleName) and not isLeft then
			local children = skinParticles:GetChildren()
			local particle = children[math.random(#children)]:Clone()
			particle.Parent = parent
			particle:Emit(particle.Rate)
		else
			local mesh = defaultMesh(handle.Parent)
			local attachment, overridden = findAttachment(mesh, muzzleName) or handle:FindFirstChild(muzzleName), false
			if isLeft then
				local leftHand = mesh and mesh:FindFirstChild("DualWieldLeftHandMesh", true)
				local leftAttachment = if leftHand then leftHand:FindFirstChild(muzzleName) or attachment else attachment
				overridden = leftAttachment ~= attachment
				attachment = if overridden then leftAttachment else attachment
			end
			if attachment then
				for _, emitter in (if overridden then attachment else if skinParticles.Muzzle:FindFirstChild("Different_GunMuzzle") then skinParticles[muzzleName].Different_GunMuzzle[index] else skinParticles[muzzleName]):GetChildren() do
					local emitCount = emitter:GetAttribute("EmitCount") or 1
					local particle = if isLeft then emitter else emitter:Clone()
					particle.Parent = attachment
					particle:Emit(emitCount)
					if not overridden then
						task.delay(particle.Lifetime.Max, function()
							particle:Destroy()
						end)
					end
				end
			end
		end
		return true
	end
	return { find = find, findLeft = findLeft, emit = emit }
end
glory.aL = LPH_NO_VIRTUALIZE(function()
	local mod_au = glory.au()
	local mod_ax = glory.ax()
	local mod_aw = glory.aw()
	local mod_d = glory.d()
	local tweenService = mod_d.get("TweenService")
	mod_d.get("Workspace")
	local cframeNew = CFrame.new
	local colorSequenceNew = ColorSequence.new
	local color3New = Color3.new
	local tweenInfoNew = TweenInfo.new
	local linear = Enum.EasingStyle.Linear
	local completed = Enum.PlaybackState.Completed
	local function sampleColor(sequence, t)
		local keypoints = sequence.Keypoints
		if t == 0 then
			return keypoints[1].Value
		end
		if t == 1 then
			return keypoints[#keypoints].Value
		end
		for i = 1, #keypoints - 1, 1 do
			local current, nextKeypoint = keypoints[i], keypoints[i + 1]
			if current.Time <= t and t < nextKeypoint.Time then
				local alpha = (t - current.Time) / (nextKeypoint.Time - current.Time)
				return color3New(
					(nextKeypoint.Value.R - current.Value.R) * alpha + current.Value.R,
					(nextKeypoint.Value.G - current.Value.G) * alpha + current.Value.G,
					(nextKeypoint.Value.B - current.Value.B) * alpha + current.Value.B
				)
			end
		end
		return nil
	end
	local function fly(projectile, from, to, hitPart, normal)
		local distance = (to - from).Magnitude
		local travelTime = distance / mod_au.projectileSpeed
		projectile.Anchored = true
		projectile.CanCollide = false
		projectile.CanQuery = false
		projectile.CFrame = cframeNew(from, to)
		local finalCFrame = projectile.CFrame * cframeNew(0, 0, -distance)
		projectile.Parent = mod_ax.effects()
		task.delay(travelTime + 5, function()
			projectile:Destroy()
		end)
		if projectile:GetAttribute("SpecialEffects") then
			for _, descendant in projectile:GetDescendants() do
				if descendant:IsA("Trail") and descendant:GetAttribute("ColorRandom") then
					descendant.Color = colorSequenceNew(sampleColor(descendant:GetAttribute("ColorRandom"), math.random()))
				end
			end
		end
		local introTween = tweenService:Create(projectile, tweenInfoNew(0.05, linear), { CFrame = projectile.CFrame * cframeNew(0, 0, -0.1) })
		introTween:Play()
		task.wait(0.05)
		if introTween.PlaybackState ~= completed then
			introTween:Pause()
		end
		local travelTween = nil
		if mod_aw.reducesLag() and not projectile:GetAttribute("NoSlow") then
			projectile.CFrame = finalCFrame
		elseif projectile:GetAttribute("LOWGFX") then
			projectile.CFrame = finalCFrame
		else
			local tween = tweenService:Create(projectile, tweenInfoNew(travelTime, linear), { CFrame = finalCFrame })
			tween:Play()
			task.wait(travelTime)
			travelTween = tween
		end
		local impact = projectile:FindFirstChild("Impact")
		if impact and hitPart and normal and hitPart.Parent and not hitPart.Parent:FindFirstChild("Humanoid") then
			if travelTween and travelTween.PlaybackState ~= completed then
				task.wait(0.05)
			end
			if not projectile:FindFirstChild("NoNormal") then
				projectile.CFrame = cframeNew(to, to - normal)
			end
			for _, child in impact:GetChildren() do
				if child:IsA("ParticleEmitter") then
					child:Emit(child:GetAttribute("EmitCount") or 1)
				end
			end
		else
			for _, child in projectile:GetChildren() do
				if child:IsA("BasePart") then
					child.Transparency = 1
				end
			end
		end
		for _, descendant in projectile:GetDescendants() do
			if descendant:IsA("ParticleEmitter") then
				descendant.Enabled = false
			end
		end
	end
	return { fly = fly }
end)
glory.aM = function()
	local collectionService = glory.d().get("CollectionService")
	local destroy = game.Destroy
	local function cloneNamed(source, name, parent)
		local clone = source:Clone()
		clone.Name = name
		clone.Parent = parent
		return clone
	end
	local function destroyAfterPlayback(sound)
		task.delay(math.max(sound.TimeLength, 3), destroy, sound)
	end
	local function findShootSound(tool)
		local sound = tool:FindFirstChild("ShootSound")
		if not sound then
			sound = tool:FindFirstChild("Fire")
			if not sound then
				sound = tool:FindFirstChild("Shoot")
				if sound and sound:IsA("Sound") then
					return sound
				end
				for _, child in tool:GetChildren() do
					if child:IsA("Sound") and child.Name ~= "NoAmmo" then
						return child
					end
				end
				return nil
			end
		end
		if sound:IsA("Sound") then
			return sound
		end
		for _, child in tool:GetChildren() do
			if child:IsA("Sound") and child.Name ~= "NoAmmo" then
				return child
			end
		end
		return nil
	end
	return {
		play = function(tool, machineGun, useDefault)
			local sound = findShootSound(tool)
			if sound then
				if useDefault then
					local clone = sound:Clone()
					clone:SetAttribute("SequenceSFX", nil)
					local defaultSoundId = sound:GetAttribute("DefaultSoundId")
					if not defaultSoundId then
						defaultSoundId = clone.SoundId
					end
					clone.SoundId = defaultSoundId
					local defaultSpeed = sound:GetAttribute("DefaultPlaybackSpeed")
					if not defaultSpeed then
						defaultSpeed = clone.PlaybackSpeed
					end
					clone.PlaybackSpeed = defaultSpeed
					clone.Name = "DefaultShoot"
					clone.Parent = tool
					collectionService:AddTag(clone, "GunSounds")
					clone:Play()
					destroyAfterPlayback(clone)
				else
					local sequence = sound:GetAttribute("SequenceSFX")
					if sequence then
						local current = sound:GetAttribute("CurrentSequence")
						local setAttribute = sound.SetAttribute
						local nextSequence
						if current ~= nil then
							nextSequence = current + 1
						else
							nextSequence = 1
						end
						setAttribute(sound, "CurrentSequence", nextSequence)
						local ids = {}
						for id in string.gmatch(sequence, "%d+") do
							ids[#ids + 1] = id
						end
						sound.SoundId = "rbxassetid://" .. ids[sound:GetAttribute("CurrentSequence") % #ids + 1]
					end
					if machineGun then
						local clone = cloneNamed(sound, "MG", tool)
						clone:Play()
						destroyAfterPlayback(clone)
						return
					end
					sound:Play()
				end
			end
		end,
	}
end
glory.aN = function()
	local mod_ax = glory.ax()
	local mod_d = glory.d()
	local debris = mod_d.get("Debris")
	mod_d.get("Workspace")
	local createInstance = Instance.new
	local cframeNew = CFrame.new
	local vector3New = Vector3.new
	local zeroVector = Vector3.new(0, 0, 0)
	local function create(character, from, to)
		local part = createInstance("Part")
		part:SetAttribute("OwnerCharacter", character and character.Name)
		part.Name = "BULLET_RAYS"
		part.Anchored = true
		part.CanCollide = false
		part.Size = zeroVector
		part.Transparency = 1
		debris:AddItem(part, 1)
		part.CFrame = cframeNew(from, to)
		part.Material = Enum.Material.SmoothPlastic
		part.Parent = mod_ax.effects()
		local startAttachment = createInstance("Attachment")
		startAttachment.Position = zeroVector
		startAttachment.Parent = part
		local endAttachment = createInstance("Attachment")
		endAttachment.Position = vector3New(0, 0, -(to - from).Magnitude)
		endAttachment.Parent = part
		return part, startAttachment, endAttachment
	end
	return { create = create }
end
glory.aO = function()
	local mod_d = glory.d()
	local players = mod_d.get("Players")
	local workspace = mod_d.get("Workspace")
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Include
	raycastParams.RespectCanCollide = true
	local state = {}
	state._map = nil
	local function raycast(character, targetPosition, originOverride)
		if not players:GetAttribute("RankedWallShotsBanned") then
			return nil
		end
		local map = workspace:FindFirstChild("MAP")
		if not map then
			return nil
		end
		local head = character:FindFirstChild("Head")
		local origin = originOverride or (if head then if head:IsA("BasePart") then head.Position else nil else nil)
		if not origin then
			return nil
		end
		if state._map ~= map then
			state._map = map
			raycastParams.FilterDescendantsInstances = { map }
		end
		return workspace:Raycast(origin, targetPosition - origin, raycastParams)
	end
	return raycast
end
glory.aP = LPH_NO_VIRTUALIZE(function()
	local mod_aG = glory.aG()
	local mod_ay = glory.ay()
	local mod_aH = glory.aH()
	local mod_au = glory.au()
	local mod_ax = glory.ax()
	local mod_aI = glory.aI()
	local mod_aw = glory.aw()
	local mod_av = glory.av()
	local mod_aJ = glory.aJ()
	local mod_aK = glory.aK()
	local mod_aL = glory.aL()
	local mod_aF = glory.aF()
	local mod_d = glory.d()
	local mod_aM = glory.aM()
	local mod_aN = glory.aN()
	local mod_aE = glory.aE()
	local mod_aO = glory.aO()
	local players = mod_d.get("Players")
	local replicatedStorage = mod_d.get("ReplicatedStorage")
	local workspace = mod_d.get("Workspace")
	local localPlayer = players.LocalPlayer
	local directSoundSkins = mod_au.directSoundSkins
	local castLimit = mod_au.castLimit
	local now = os.clock
	local api = {}
	api._client = { at = -1, origin = Vector3.zero, rotation = nil, distance = 0 }
	api._loadedAt = workspace:GetServerTimeNow()
	api._sounding = {}
	local sounding = api._sounding
	local function isGunFxEnabled(character)
		if mod_aw.isRanked() then
			return localPlayer:GetAttribute("GunFX") == true
		end
		local player = players:GetPlayerFromCharacter(character)
		return player ~= nil and player:GetAttribute("GunFX") == true
	end
	local function recordLocalShot(shooter, handle)
		local tool = handle.Parent
		if tool.Parent == shooter then
			local timestamp = now()
			tool:SetAttribute("LocalLastShotAt", timestamp)
			shooter:SetAttribute("LocalLastFiredGun", tool.Name)
			shooter:SetAttribute("LocalLastGunShotAt", timestamp)
		end
	end
	local function resolveShotPosition(shooter, handle, origin, aimPosition, range)
		local direction, maxDistance = mod_aG.get(origin, range)
		local unit = (aimPosition - origin).Unit
		local hit = workspace:Raycast(origin, unit * math.min(range, castLimit), mod_aF.bullet(shooter))
		if hit then
			return hit.Position, hit.Instance, hit.Normal
		end
		if mod_aE.current.missAtAim then
			return aimPosition, nil, nil
		end
		return origin + unit * math.min(maxDistance, range), nil, nil
	end
	local function clientRedirect(shooter, origin, aimPosition, range)
		local redirect = mod_av.clientRedirect
		if not redirect or not redirect() then
			return nil, nil, nil
		end
		local client, timestamp = api._client, now()
		if timestamp - client.at > 0.05 or client.origin ~= origin then
			local direction, delta = mod_aG.get(origin, range), mod_aG.target(range) - origin
			local magnitude = delta.Magnitude
			client.at = timestamp
			client.origin = origin
			client.distance = magnitude
			client.rotation = if magnitude >= 0.001 then if direction:Dot(delta.Unit) < 0.99999 then CFrame.fromRotationBetweenVectors(direction, delta.Unit) else nil else nil
		end
		local rotation = client.rotation
		if not rotation then
			return nil, nil, nil
		end
		local distance, worldDirection = client.distance, rotation:VectorToWorldSpace((aimPosition - origin).Unit)
		local hit = workspace:Raycast(origin, worldDirection * math.min(range, castLimit), mod_aF.bullet(shooter))
		if hit then
			return hit.Position, hit.Instance, hit.Normal
		end
		return origin + worldDirection * math.min(distance, range), nil, nil
	end
	local function playShotSound(handle, skinName, canSeeFx)
		if not sounding[handle] then
			local tool = handle.Parent
			if not tool then
				return false
			end
			local allowed = directSoundSkins[skinName or "None"]
			local useDefault = allowed ~= "All" and not (allowed and allowed[tool.Name])
			task.spawn(mod_aM.play, handle, useDefault, canSeeFx)
			sounding[handle] = true
			task.delay(mod_au.soundDebounce, function()
				sounding[handle] = nil
			end)
		end
		return true
	end
	local function fireShot(shooter, handle, origin, aimPosition, hitInstance, hitNormal, range, isLeft, forcedSkin, canSeeFx)
		local rayPart, startAttachment, endAttachment = mod_aN.create(shooter, origin, aimPosition)
		local tool = handle.Parent
		local toolName = tool and tool.Name
		local emitted = false
		local skinAssets = mod_ax.path(replicatedStorage, "SkinAssets", "GunSkinMuzzleParticle")
		local hasSkin = toolName and (forcedSkin and forcedSkin ~= "" or skinAssets and skinAssets:FindFirstChild(toolName))
		local resolvedSkin, didEmit, beam, effectPart
		if hasSkin then
			local particleSkin = if forcedSkin == "" then toolName else forcedSkin or toolName
			if not canSeeFx then
				emitted = mod_aK.emit(handle, toolName, particleSkin, isLeft, startAttachment)
			end
			local beamObject, effect = mod_aH.select(toolName, particleSkin, isLeft, canSeeFx)
			resolvedSkin, didEmit, beam, effectPart = particleSkin, emitted, beamObject, effect
		else
			beam = mod_aH.default()
			resolvedSkin, didEmit = forcedSkin, emitted
		end
		task.spawn(function()
			if effectPart then
				mod_aL.fly(effectPart, origin, aimPosition, hitInstance, hitNormal)
			else
				mod_aJ.emit(resolvedSkin, aimPosition, hitInstance, hitNormal, canSeeFx)
			end
			mod_aI.play(rayPart, handle, canSeeFx, didEmit)
		end)
		beam.Attachment0 = startAttachment
		beam.Attachment1 = endAttachment
		beam.Name = "NewGunBeam"
		beam.Parent = rayPart
		if workspace:GetServerTimeNow() - api._loadedAt > mod_au.animationDelay then
			mod_ay.playerShot(handle)
		end
		if not playShotSound(handle, resolvedSkin, canSeeFx) then
			return
		end
		task.spawn(function()
			if handle:GetAttribute("DualWield") and not isLeft then
				local leftMuzzle = mod_aK.findLeft(handle.Parent)
				if leftMuzzle then
					api.shoot({
						IsLeftHand = true,
						Shooter = shooter,
						Handle = handle,
						ForcedOrigin = leftMuzzle.WorldPosition,
						AimPosition = aimPosition,
						Range = range,
					})
				end
			end
		end)
	end
	local function shoot(params)
		local shooter, handle = params.Shooter, params.Handle
		local range, isLeft = params.Range or mod_au.defaultRange, params.IsLeftHand
		local skin, canSeeFx = mod_av.skin(handle), isGunFxEnabled(shooter)
		if not isLeft then
			recordLocalShot(shooter, handle)
		end
		local origin = params.ForcedOrigin or handle.Muzzle.WorldPosition
		local aimPosition, rayHit, rayNormal = resolveShotPosition(shooter, handle, origin, params.AimPosition, range)
		local wallHit = mod_aO(shooter, origin)
		local resolvedPosition
		if wallHit then
			rayHit, resolvedPosition = wallHit.Instance, wallHit.Position
			rayNormal = wallHit.Normal
		else
			resolvedPosition = aimPosition
		end
		if not mod_aw.isLegacy() then
			local forcedHit = mod_av.forcedHit
			local forcedPart = forcedHit and forcedHit.part
			local redirectPos, hitPart, hitNormal
			if isLeft then
				hitPart, hitNormal = nil, nil
			elseif wallHit then
				hitPart, hitNormal = nil, nil
			else
				redirectPos, hitPart, hitNormal = clientRedirect(shooter, origin, params.AimPosition, isLeft)
			end
			local finalHit
			if redirectPos then
				finalHit = redirectPos
			elseif forcedPart then
				if forcedPart.Parent then
					if rayHit then
						if rayHit:IsDescendantOf(forcedHit.character) then
							finalHit, hitPart, hitNormal = resolvedPosition, rayHit, rayNormal
						else
							local position, normal = forcedPart.Position
							finalHit, hitPart, hitNormal = position, forcedPart, normal
						end
					else
						local position, normal = forcedPart.Position
						finalHit, hitPart, hitNormal = position, forcedPart, normal
					end
				else
					finalHit, hitPart, hitNormal = resolvedPosition, rayHit, rayNormal
				end
			else
				finalHit, hitPart, hitNormal = resolvedPosition, rayHit, rayNormal
			end
			local ok, err = pcall(fireShot, shooter, handle, origin, finalHit, hitPart, hitNormal, isLeft, skin, canSeeFx)
			if not ok then
				warn("[Glory] shot effects failed: " .. tostring(err))
			end
		end
		if wallHit then
			return aimPosition
		end
		return resolvedPosition, rayHit, rayNormal
	end
	api.shoot = shoot
	return api
end)
glory.aQ = function()
	local mod_aF = glory.aF()
	local workspace = glory.d().get("Workspace")
	local yAxis = Vector3.yAxis
	local xAxis = Vector3.xAxis
	local singlePartFilter = table.create(1)
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Include
	raycastParams.IgnoreWater = true
	local overlapParams = OverlapParams.new()
	overlapParams.FilterType = Enum.RaycastFilterType.Exclude
	local tinySize = Vector3.new(0.01, 0.01, 0.01)
	local api = {}
	local shotParams = mod_aF.shot
	local function torso(character)
		local part = character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso") or character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("Head")
		return if part then if part:IsA("BasePart") then part else nil else nil
	end
	api.torso = torso
	local function blocked(origin, character, target, params)
		local delta = target - origin
		local distance = delta.Magnitude
		if distance < 0.001 then
			return false
		end
		local hit = workspace:Raycast(origin, delta, params or shotParams(character))
		return hit ~= nil and (hit.Position - origin).Magnitude < distance - 0.35
	end
	api.blocked = blocked
	local function thinBrick(origin, maxDistance, character, target)
		if not character.Parent or target ~= target then
			return nil
		end
		local delta = target - origin
		local distance = delta.Magnitude
		if distance < 0.001 or distance > maxDistance - 0.5 then
			return nil
		end
		local params = shotParams(character)
		local forwardHit = workspace:Raycast(origin, delta, params)
		local brick = forwardHit and forwardHit.Instance
		if not forwardHit or forwardHit.Material ~= Enum.Material.Brick or not brick or not brick:IsA("Part") or brick.Shape ~= Enum.PartType.Block or not brick.CanCollide then
			return nil
		end
		local direction = delta / distance
		singlePartFilter[1] = brick
		raycastParams.FilterDescendantsInstances = singlePartFilter
		raycastParams.CollisionGroup = params.CollisionGroup
		local backHit = workspace:Raycast(target, -delta, raycastParams)
		table.clear(singlePartFilter)
		raycastParams.FilterDescendantsInstances = singlePartFilter
		if not backHit then
			return nil
		end
		local thickness = (backHit.Position - forwardHit.Position):Dot(direction)
		if thickness <= 0.001 or thickness > 1.5 then
			return nil
		end
		overlapParams.FilterDescendantsInstances = params.FilterDescendantsInstances
		overlapParams.CollisionGroup = params.CollisionGroup
		overlapParams.RespectCanCollide = params.RespectCanCollide
		local partsInBox = workspace:GetPartBoundsInBox(CFrame.new(origin), tinySize, overlapParams)
		overlapParams.FilterDescendantsInstances = singlePartFilter
		if #partsInBox > 0 then
			return nil
		end
		local entryPoint = backHit.Position + direction * 0.02
		local toTarget = target - entryPoint
		if toTarget:Dot(direction) <= 0 then
			return nil
		end
		local finalHit = workspace:Raycast(entryPoint, toTarget, params)
		if finalHit and finalHit.Distance < toTarget.Magnitude - 0.001 then
			return nil
		end
		return target
	end
	api.thinBrick = thinBrick
	local function offsetPoint(slot, right, radius, height)
		if slot == 1 then
			return right * radius
		elseif slot == 2 then
			return -right * radius
		elseif slot == 3 then
			return yAxis * radius
		elseif slot == 4 then
			return right * height
		elseif slot == 5 then
			return -right * height
		elseif slot == 6 then
			return yAxis * height
		elseif slot == 7 then
			return (right + yAxis).Unit * height
		end
		return (yAxis - right).Unit * height
	end
	local function snap(origin, maxDistance, character, offset)
		local torsoPart = api.torso(character)
		if torsoPart then
			local reach = maxDistance - 0.5
			local target = torsoPart.Position + (offset or Vector3.zero)
			local delta = target - origin
			local distance = delta.Magnitude
			if distance < 0.001 or distance > maxDistance + 9 then
				return nil
			end
			local direction, params = delta / distance, shotParams(character)
			local hit = workspace:Raycast(origin, direction * math.min(distance, reach), params)
			local candidate = if hit then if (hit.Position - target).Magnitude <= 8 then hit.Position - direction * 0.5 else nil else if distance <= reach then target else if distance - (maxDistance - 0.75) <= 8 then origin + direction * (maxDistance - 0.75) else nil
			if candidate and (candidate - origin).Magnitude <= reach and (candidate - target).Magnitude <= 9 then
				return candidate
			end
			local cross = direction:Cross(yAxis)
			local sideways = if cross.Magnitude > 0.001 then cross.Unit else xAxis
			for slot = 1, 8, 1 do
				local point = target + offsetPoint(slot, sideways, 5.3999999999999995, 8.549999999999999)
				if (point - origin).Magnitude <= reach and not api.blocked(origin, character, point, params) then
					return point
				end
			end
		end
		return nil
	end
	api.snap = snap
	local function visibleClaim(origin, character, aimPoint, target)
		if not character.Parent then
			return nil
		end
		local params = shotParams(character)
		if not api.blocked(origin, character, target, params) then
			return target
		end
		if aimPoint ~= aimPoint or api.blocked(origin, character, aimPoint, params) then
			return nil
		end
		local low, high = 0, 1
		for i = 1, 5, 1 do
			local mid = (low + high) * 0.5
			if api.blocked(origin, character, aimPoint:Lerp(target, mid), params) then
				high = mid
			else
				low = mid
			end
		end
		return aimPoint:Lerp(target, low)
	end
	api.visibleClaim = visibleClaim
	local function anchor(part, point)
		local cframe, halfSize = part.CFrame, part.Size * 0.5
		local localPoint = cframe:PointToObjectSpace(point)
		return cframe * Vector3.new(
			math.clamp(localPoint.X, -halfSize.X, halfSize.X),
			math.clamp(localPoint.Y, -halfSize.Y, halfSize.Y),
			math.clamp(localPoint.Z, -halfSize.Z, halfSize.Z)
		)
	end
	api.anchor = anchor
	return api
end
glory.aR = function()
	local mod_z = glory.z()
	local mod_e = glory.e()
	local mod_av = glory.av()
	local mod_aK = glory.aK()
	local mod_d = glory.d()
	local mod_af = glory.af()
	local mod_aQ = glory.aQ()
	local mod_aE = glory.aE()
	local mod_ai = glory.ai()
	local players = mod_d.get("Players")
	local runService = mod_d.get("RunService")
	local localPlayer = players.LocalPlayer
	local zeroVector = Vector3.zero
	local api = {}
	api._elapsed = 0
	function api.enabled()
		local glory = shared.glory
		local gunMods = glory and glory["Gun Modifications"]
		local wallbang = gunMods and gunMods.Wallbang
		return wallbang ~= nil and wallbang.Enabled == true
	end
	local function autoShootEnabled()
		local glory = shared.glory
		local gunMods = glory and glory["Gun Modifications"]
		local autoShoot = gunMods and gunMods["Auto Shoot"]
		return autoShoot ~= nil and autoShoot.Enabled == true and mod_e.allows("Auto Shoot", false)
	end
	local function target()
		if autoShootEnabled() then
			return mod_af.forced()
		end
		local position, targetPlayer = mod_af.position(), mod_af.target
		local character = targetPlayer and targetPlayer.Character
		if not position or not character then
			return nil, nil
		end
		return position, character
	end
	api.target = target
	local function resolve(origin, maxDistance, character, aimPoint)
		local lead = mod_af.lead() or zeroVector
		local targetPoint = aimPoint + lead
		if (targetPoint - origin).Magnitude <= maxDistance then
			local claim = mod_aQ.visibleClaim(origin, character, aimPoint, targetPoint)
			if claim then
				return claim, false, lead
			end
		end
		if not api.enabled() then
			return nil, false, lead
		end
		local freeOrigin = mod_aE.current.freeOrigin
		if freeOrigin and freeOrigin() and (targetPoint - origin).Magnitude <= maxDistance then
			return targetPoint, true, lead
		end
		local snapped = mod_aQ.snap(origin, maxDistance, character, lead)
		if snapped then
			return snapped, true, lead
		end
		local thin = mod_aQ.thinBrick(origin, maxDistance, character, targetPoint)
		return thin, thin ~= nil, lead
	end
	api.resolve = resolve
	local function begin(weapon, aimPoint)
		if mod_av.forcedHit or mod_av.forcedAim or not api.enabled() then
			return false
		end
		local position, targetCharacter = api.target()
		local torso = targetCharacter and mod_aQ.torso(targetCharacter)
		if not position or not targetCharacter or not torso then
			return false
		end
		local resolved, didSnap = api.resolve(aimPoint, weapon.range.Value, targetCharacter, position)
		if not resolved or not didSnap then
			return false
		end
		mod_av.forcedAim = resolved
		mod_av.forcedHit = { character = targetCharacter, part = torso, position = resolved, snapped = true }
		return true
	end
	api.begin = begin
	local function finish()
		mod_av.forcedAim = nil
		mod_av.forcedHit = nil
	end
	api.finish = finish
	function api.start(maid)
		maid:GiveTask(runService.Heartbeat:Connect(mod_z.wrap("Wallbang", nil)))
		maid:GiveTask(function()
			mod_ai.active = false
			mod_ai.target = nil
			api.finish()
		end)
	end
	return api
end
glory.aS = function()
	return glory.aR()
end
glory.aT = function()
	local mod_aG = glory.aG()
	local mod_aP = glory.aP()
	local mod_au = glory.au()
	local mod_aw = glory.aw()
	local mod_av = glory.av()
	local mod_aK = glory.aK()
	local mod_aE = glory.aE()
	local mod__ = glory._()
	local mod_aS = glory.aS()
	local shooter = {
		_shot = { Shooter = nil, Handle = nil, ForcedOrigin = nil, AimPosition = nil, Range = 0 },
	}
	local shotState = shooter._shot
	local function fireShot(shot, handle, forcedOrigin, aimPosition, range)
		shotState.Shooter = shot.character
		shotState.Handle = handle
		shotState.ForcedOrigin = forcedOrigin
		shotState.AimPosition = aimPosition
		shotState.Range = range
		local ok, position, hit, normal = pcall(mod_aP.shoot, shotState)
		shotState.Shooter = nil
		shotState.Handle = nil
		if not ok then
			error(position, 0)
		end
		return position, hit, normal
	end
	local function acquireResults(shot, count)
		local results = shot.results
		if not results then
			results = table.create(count)
			shot.results = results
		end
		for i = 1, count do
			local result = results[i]
			if result then
				result.position = nil
				result.hit = nil
				result.normal = nil
				result.aim = nil
				result.skip = nil
				result.struck = nil
			else
				results[i] = {}
			end
		end
		for i = #results, count + 1, -1 do
			results[i] = nil
		end
		return results
	end
	local function ready(shot)
		local combat = mod_aE.current
		return tick() - shot.lastShot >= shot.gate * mod_av.delay(shot.tool.Name) * combat.gateScale() and combat.canShoot(shot.character)
	end
	shooter.ready = ready
	local function holding(shot)
		return shot.tool.Parent == shot.character and mod_aE.current.canShoot(shot.character)
	end
	shooter.holding = holding
	local function dispatchShot(shot, handle, origin, results, range, spreadValues, redirect)
		local anyValid = false
		for _, result in pairs(results) do
			if not result.skip then
				anyValid = true
				break
			end
		end
		if not anyValid then
			return false
		end
		local requireContact = shot.requireContact
		if requireContact then
			local contacted = false
			for _, result in pairs(results) do
				local hitPart, skipped = result.hit, result.skip
				if (if skipped then not skipped else hitPart) and hitPart:IsDescendantOf(requireContact) then
					contacted = true
					break
				end
			end
			if not contacted then
				return false
			end
		end
		local combat = mod_aE.current
		local remote = combat.remote()
		if not remote then
			return false
		end
		local beforeShot = combat.beforeShot
		if beforeShot then
			beforeShot(shot)
		end
		mod_aw.RedirectOldAim(shot.tool, remote, nil, redirect)
		if combat.usesToolRemote then
			shot.remote:FireServer("Shoot")
		end
		local sendVolley = combat.sendVolley
		if sendVolley then
			sendVolley(remote, shot, handle, origin, results, range, spreadValues)
		else
			for index, result in pairs(results) do
				if not result.skip then
					combat.shootGun(remote, handle, origin, result, range, spreadValues, index)
				end
			end
		end
		return true
	end
	local function sendShot(...)
		local sent = dispatchShot(...)
		mod__.sent(sent)
		return sent
	end
	local function interval(shot, cooldown)
		local cooldownTime = (shot.cooldown + (cooldown or mod_au.cooldownPad)) * mod_av.delay(shot.tool.Name)
		local gateScale = mod_aE.current.gateScale()
		return cooldownTime * gateScale
	end
	shooter.interval = interval
	local function shootSingle(shot, handle, origin, aimPosition)
		local offsetX, _, offsetZ = mod_aG.get(aimPosition)
		local aim = aimPosition + offsetX * (shot.weapon.aimDistance or 200)
		local position, hit, normal = fireShot(shot, handle, aimPosition, aim, shot.range.Value)
		local claimedPosition, claimedHit, claimedNormal = mod_av.claim(aimPosition, position, hit, normal)
		local results = acquireResults(shot, 1)
		local result = results[1]
		result.position = claimedPosition
		result.hit = claimedHit
		result.normal = claimedNormal
		result.aim = aim
		mod_av.volley(shot.tool.Name, aimPosition, results)
		return claimedPosition, claimedHit, claimedNormal, sendShot(shot, handle, mod_av.report(shot, aimPosition, results), results, nil, nil, offsetZ)
	end
	local function checkOk(began, ok, ...)
		if began then
			mod_aS.finish()
		end
		if not ok then
			error(..., 0)
		end
		return ...
	end
	local function single(shot)
		local handle = shot.handle
		local origin = (handle.CFrame * shot.weapon.offset).Position
		local aimAttachment = mod_aK.find(shot.tool)
		local aimPosition = if aimAttachment then aimAttachment.WorldPosition else origin
		return origin, checkOk(mod_aS.begin(shot, aimPosition), LPH_RUNTIME:qB((LPH_RUNTIME[109](pcall(shootSingle, shot, handle, origin, aimPosition)))))
	end
	shooter.single = single
	local function origin(shot)
		local aimAttachment = mod_aK.find(shot.tool)
		return if aimAttachment then aimAttachment.WorldPosition else (shot.handle.CFrame * shot.weapon.offset).Position
	end
	shooter.origin = origin
	local function shootPellets(shot, originPosition, targetPosition)
		local handle, range = shot.handle, shot.range
		local toolName = shot.tool.Name
		local spreadValues = mod_aE.current.spread(shot)
		local maxRange = range.Value
		local castRange = math.min(maxRange, mod_au.castLimit)
		local results = acquireResults(shot, #spreadValues)
		local offsetX, _, offsetZ = mod_aG.get(originPosition)
		for index, spreadValue in pairs(spreadValues) do
			local aim = originPosition + (offsetX + spreadValue * mod_av.spread(toolName)) * castRange
			local position, hit, normal = fireShot(shot, handle, originPosition, aim, maxRange)
			local claimedPosition, claimedHit, claimedNormal = mod_av.claim(originPosition, position, hit, normal)
			local result = results[index]
			result.position = claimedPosition
			result.hit = claimedHit
			result.normal = claimedNormal
			result.aim = aim
		end
		mod_av.volley(toolName, originPosition, results)
		return sendShot(shot, handle, mod_av.report(shot, originPosition, results), results, targetPosition, spreadValues, offsetZ)
	end
	local function pellets(shot, originPosition, targetPosition)
		return checkOk(mod_aS.begin(shot, originPosition), LPH_RUNTIME:qB((LPH_RUNTIME[109](pcall(shootPellets, shot, originPosition, targetPosition)))))
	end
	shooter.pellets = pellets
	return shooter
end
glory.aU = function()
	local mod_aT = glory.aT()
	return function(shot)
		if mod_aT.ready(shot) then
			shot.lastShot = tick()
			mod_aT.single(shot)
			shot.remote:FireServer()
		end
	end
end
glory.aV = function()
	local mod_aw = glory.aw()
	local mod_i = glory.i()
	local mod_d = glory.d()
	local players = mod_d.get("Players")
	local runService = mod_d.get("RunService")
	local workspace = mod_d.get("Workspace")
	local localPlayer = players.LocalPlayer
	local vector3 = Vector3.new
	local zeroVector = Vector3.new(0, 0, 0)
	local airMaterial = Enum.Material.Air
	local gravity = workspace.Gravity
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Include
	local function refreshMapFilter()
		local map = workspace:FindFirstChild("MAP")
		local filter
		if map then
			filter = { map }
		else
			filter = {}
		end
		raycastParams.FilterDescendantsInstances = filter
	end
	local function crossesBoundary(velocity, position, offset, bound)
		if velocity > 0 and position + offset >= bound then
			return true
		end
		return velocity < 0 and position + offset <= -bound
	end
	local function resolveBounds(bounds, root, velocity, limit)
		local boundsCFrame = bounds:GetAttribute("BoundsCFrame")
		local halfSize = bounds:GetAttribute("BoundsSize") / 2 - vector3(3, 3, 3)
		local localPosition = boundsCFrame:PointToObjectSpace(root.Position)
		local localVelocity = boundsCFrame:VectorToObjectSpace(velocity)
		local scaledVelocity = localVelocity * math.max(limit, 10 / math.max(velocity.Magnitude, 1))
		local hitX = crossesBoundary(localVelocity.X, localPosition.X, scaledVelocity.X, halfSize.X)
		local hitY = crossesBoundary(localVelocity.Y, localPosition.Y, scaledVelocity.Y, halfSize.Y)
		local hitZ = crossesBoundary(localVelocity.Z, localPosition.Z, scaledVelocity.Z, halfSize.Z)
		if not hitX and not hitY and not hitZ then
			return false
		end
		local assemblyVelocity = boundsCFrame:VectorToObjectSpace(root.AssemblyLinearVelocity)
		local newX = if hitX then if assemblyVelocity.X * localVelocity.X > 0 then 0 else assemblyVelocity.X else assemblyVelocity.X
		local newY = if hitY then if assemblyVelocity.Y * localVelocity.Y > 0 then 0 else assemblyVelocity.Y else assemblyVelocity.Y
		local newZ = if hitZ then if assemblyVelocity.Z * localVelocity.Z > 0 then 0 else assemblyVelocity.Z else assemblyVelocity.Z
		root.AssemblyLinearVelocity = boundsCFrame:VectorToWorldSpace(vector3(newX, newY, newZ))
		root.AssemblyAngularVelocity = zeroVector
		return true
	end
	local function flatUnit(vector, ranked)
		return if ranked then if vector.Magnitude < 0.001 then zeroVector else vector.Unit else vector.Unit
	end
	return {
		apply = function(shot, shotOrigin, targetPosition, hitPart)
			if shot.blast then
				shot.blast:DoCleaning()
			end
			local maid = mod_i.new()
			shot.blast = maid
			local character = shot.character
			local tool = shot.tool
			local humanoid = character.Humanoid
			local root = character.HumanoidRootPart
			local ranked = mod_aw.isRanked()
			local rankedArena
			if ranked then
				rankedArena = workspace:FindFirstChild("RankedArena")
			else
				rankedArena = nil
			end
			local arena = rankedArena
			if ranked and not arena then
				ranked = false
			end
			refreshMapFilter()
			local roundId = character:GetAttribute("RankedRoundId")
			local toTarget = root.Position - targetPosition
			if ranked and toTarget.Magnitude < 0.001 then
				return
			end
			local direction = toTarget.Unit
			local farAway = hitPart == nil
			if hitPart ~= nil then
				farAway = (shotOrigin - targetPosition).Magnitude > 30
			end
			local jumpDirection = (flatUnit(vector3(direction.X, 0, direction.Z), ranked) + vector3(0, direction.Y * 2, 0)).Unit
			local floorMaterial = humanoid.FloorMaterial
			if jumpDirection.Y < 0 and floorMaterial ~= airMaterial then
				local horizontal = vector3(jumpDirection.X, 0, jumpDirection.Z)
				if ranked and horizontal.Magnitude < 0.001 then
					return
				end
				jumpDirection = horizontal.Unit
			end
			local jumpVelocity = jumpDirection * 95
			if farAway then
				jumpVelocity = jumpVelocity * 0.25
			elseif floorMaterial ~= airMaterial then
				jumpVelocity = jumpVelocity * 1.5
			end
			if ranked and resolveBounds(arena, root, jumpVelocity, 0) then
				return
			end
			humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
			local bodyVelocity = Instance.new("BodyVelocity")
			bodyVelocity:SetAttribute("AllowedBM", true)
			bodyVelocity.Name = "IgnoredVelocity"
			bodyVelocity.MaxForce = vector3(7000000000, 7000000000, 7000000000)
			bodyVelocity.Velocity = jumpVelocity
			bodyVelocity.Parent = root
			maid:GiveTask(bodyVelocity)
			if ranked then
				maid:GiveTask(character:GetAttributeChangedSignal("RankedRecovering"):Connect(function()
					if character:GetAttribute("RankedRecovering") then
						maid:DoCleaning()
					end
				end))
				maid:GiveTask(character:GetAttributeChangedSignal("RankedRoundId"):Connect(function()
					if not (10336 <= func_f213(1219)) then
						while true do
						end
					end
					if character:GetAttribute("RankedRoundId") ~= roundId then
						maid:DoCleaning()
					end
				end))
				maid:GiveTask(tool:GetPropertyChangedSignal("Enabled"):Connect(function()
					if not tool.Enabled then
						maid:DoCleaning()
					end
				end))
			end
			local horizontalVelocity = vector3(jumpVelocity.X, 0, jumpVelocity.Z)
			local startedAt = tick()
			local stepSignal
			if ranked then
				stepSignal = runService.PreSimulation
			else
				stepSignal = runService.Heartbeat
			end
			maid:GiveTask(stepSignal:Connect(nil))
		end,
	}
end
glory.aW = function()
	local mod_aV = glory.aV()
	local mod_aT = glory.aT()
	return function(shot)
		if not mod_aT.ready(shot) then
			return
		end
		shot.lastShot = tick()
		local shotOrigin, targetPosition, hitPart = mod_aT.single(shot)
		mod_aV.apply(shot, shotOrigin, targetPosition, hitPart)
		shot.remote:FireServer()
	end
end
glory.aX = function()
	local mod_aT = glory.aT()
	return function(shot)
		if not mod_aT.ready(shot) then
			return
		end
		shot.lastShot = tick()
		local weapon = shot.weapon
		task.spawn(function()
			local state = shot
			if state.waitFirst then
				while true do
					local wait = task.wait
					local interval = mod_aT.interval
					local loopPad = state.loopPad
					state = shot
					if not (wait(interval(state, loopPad)) and loopPad) then
						break
					end
					state = shot
					if not mod_aT.holding(state) then
						break
					end
					state = shot
					mod_aT.single(state)
					if state.stamp then
						state.lastShot = tick()
					end
				end
			end
			if not state.releaseEach then
				shot.remote:FireServer()
			end
		end)
		shot.tool.Deactivated:Wait()
	end
end
glory.aY = function()
	local mod_au = glory.au()
	local mod_aT = glory.aT()
	return function(shot)
		if mod_aT.ready(shot) then
			shot.lastShot = tick()
			task.spawn(function()
				local burst = shot.ammo.Value
				if mod_au.burstSize < burst then
					burst = mod_au.burstSize
				end
				for _ = 1, burst do
					mod_aT.single(shot)
					task.wait(mod_aT.interval(shot))
				end
				shot.remote:FireServer()
			end)
		end
	end
end
glory.aZ = function()
	local mod_d = glory.d()
	local mod_aT = glory.aT()
	local workspace = mod_d.get("Workspace")
	return function(shot)
		if not mod_aT.ready(shot) then
			return
		end
		shot.lastShot = tick()
		local origin = mod_aT.origin(shot)
		mod_aT.pellets(shot, origin, workspace:GetServerTimeNow())
		shot.remote:FireServer()
	end
end
glory.a_ = function()
	local mod_d = glory.d()
	local mod_aT = glory.aT()
	local workspace = mod_d.get("Workspace")
	return function(shot)
		if not mod_aT.ready(shot) then
			return
		end
		local keepFiring = true
		task.spawn(function()
			local running = keepFiring
			while running and mod_aT.holding(shot) do
				local serverTime = workspace:GetServerTimeNow()
				shot.lastShot = tick()
				mod_aT.pellets(shot, mod_aT.origin(shot), serverTime)
				task.wait(mod_aT.interval(shot))
				running = keepFiring
			end
			shot.remote:FireServer()
		end)
		shot.tool.Deactivated:Wait()
		keepFiring = false
	end
end
glory.au = function()
	local config = {
		specialPlaceId = 88976059384565,
		cooldownPad = 0.0095,
		defaultRange = 200,
		castLimit = 15000,
		burstSize = 3,
		animationDelay = 0.95,
		soundDebounce = 0.021,
		projectileSpeed = 725,
		aimShotWeapons = {
			"[Shotgun]",
			"[Drum-Shotgun]",
			"[Rifle]",
			"[TacticalShotgun]",
			"[AR]",
			"[AUG]",
			"[AK47]",
			"[LMG]",
			"[SilencerAR]",
		},
		slowSwitchWeapons = {
			["[Deagle]"] = true,
			["[Rifle]"] = true,
			["[Glock]"] = true,
			["[Silencer]"] = true,
		},
		directSoundSkins = { Brainrot = "All" },
	}
	config.isSpecialPlace = game.PlaceId == config.specialPlaceId
	return config
end
glory.av = function()
	local config = {}
	config.forcedAim = nil
	config.forcedHit = nil
	config.aimPosition = nil
	config.spreadScale = nil
	config.delayScale = nil
	config.volleyHits = nil
	config.reportOrigin = nil
	config.skinOverride = nil
	config.beamColor = nil
	config.clientRedirect = nil
	config.skin = function(part)
		local skinOverride = config.skinOverride
		local parent = skinOverride and part.Parent
		return parent and skinOverride(parent.Name) or part:GetAttribute("SkinName")
	end
	config.report = function(shot, origin, results)
		local reportOrigin = config.reportOrigin
		return if reportOrigin then reportOrigin(shot, origin, results) else origin
	end
	config.delay = function(toolName)
		local delayScale = config.delayScale
		return if delayScale then delayScale(toolName) else 1
	end
	config.spread = function(toolName)
		local spreadScale = config.spreadScale
		return if spreadScale then spreadScale(toolName) else 1
	end
	config.claim = function(aimPosition, position, hit, normal)
		local forcedHit = config.forcedHit
		if not forcedHit or hit and hit:IsDescendantOf(forcedHit.character) then
			return position, hit, normal
		end
		local delta = aimPosition - forcedHit.position
		return forcedHit.position, forcedHit.part, if delta.Magnitude > 1e-6 then delta.Unit else normal
	end
	config.volley = function(toolName, origin, results)
		local volleyHits = config.volleyHits
		if volleyHits then
			volleyHits(toolName, origin, results)
		end
	end
	return config
end
glory.aw = LPH_NO_VIRTUALIZE(function()
	local mod_av = glory.av()
	local mod_d = glory.d()
	local players = mod_d.get("Players")
	local replicatedStorage = mod_d.get("ReplicatedStorage")
	local runService = mod_d.get("RunService")
	local localPlayer = players.LocalPlayer
	local getEnv = getrenv
	local api = {}
	api._aim = nil
	api._RedirectTool = nil
	api._RedirectHeld = false
	api._RedirectUntil = 0
	local function getGlobal(name)
		if not getEnv then
			return nil
		end
		local env = getEnv()._G
		return env and env[name]
	end
	local function getAimGui()
		local aim = api._aim
		if aim and aim.Parent then
			return aim
		end
		local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
		local mainGui = playerGui and playerGui:FindFirstChild("MainScreenGui")
		local lockedCrosshair = playerGui and playerGui:FindFirstChild("LockedCrosshair", true)
		local aimGui = mainGui and mainGui:FindFirstChild("Aim") or lockedCrosshair and lockedCrosshair:FindFirstChild("Aim")
		api._aim = aimGui
		return aimGui
	end
	api.isAimed = function()
		if getEnv then
			return getGlobal("Aimed") == true
		end
		local aimGui = getAimGui()
		local top = aimGui and aimGui:FindFirstChild("Top")
		return top ~= nil and aimGui.Visible and top.Position.Y.Offset > -14
	end
	api.isMobileAiming = function()
		return getGlobal("MobleAimingIn") == true
	end
	api.isMobileShiftLock = function()
		return getGlobal("MobileShiftLock") == true
	end
	api.reducesLag = function()
		return getGlobal("Reduce_Lag") == true
	end
	api.isRanked = function()
		return players:GetAttribute("ServerMode") == "Ranked"
	end
	api.isLegacy = function()
		return localPlayer:GetAttribute("LegacyShooting") == true
	end
	api.RedirectOldAim = function(tool, remote, held, fallbackPosition)
		local aimPositionFn = mod_av.aimPosition
		if tool.Parent ~= localPlayer.Character or not aimPositionFn then
			return
		end
		if api._RedirectTool ~= tool then
			api._RedirectHeld = false
		end
		api._RedirectTool = tool
		api._RedirectHeld = held == true or api._RedirectHeld
		local now = os.clock()
		local updateRate = if localPlayer:GetAttribute("AimUpdateRate") == 60 then 0.016666666666666666 else 0.05
		api._RedirectUntil = now + 2 * updateRate
		local position = if held then aimPositionFn(tool.Name) else fallbackPosition
		if position then
			remote:FireServer("UpdateMousePosI2", position)
		end
	end
	api.Start = function(maid)
		local mainEvent = replicatedStorage:FindFirstChild("MainEvent")
		local accumulator = 0
		if mainEvent and mainEvent:IsA("RemoteEvent") then
			runService:BindToRenderStep("\000", Enum.RenderPriority.Last.Value, function(delta)
				accumulator = accumulator + delta
				if accumulator < -math.huge then
					return
				end
				accumulator = 0
				(nil)()
			end)
			maid:GiveTask(runService.Heartbeat:Connect(nil))
		end
		maid:GiveTask(function()
			runService:UnbindFromRenderStep("\000")
			api._RedirectTool = nil
			api._RedirectHeld = false
			api._RedirectUntil = 0
		end)
	end
	return api
end)
glory.ax = function()
	local workspace = glory.d().get("Workspace")
	local api = {}
	api.path = function(root, ...)
		local current = root
		for i = 1, select("#", ...) do
			current = current and current:FindFirstChild(select(i, ...))
		end
		return current
	end
	api.effects = function()
		local ignored = workspace:FindFirstChild("Ignored")
		return api.path(ignored, "Siren", "Radius") or ignored or workspace
	end
	return api
end
glory.ay = function()
	local mod_au = glory.au()
	local mod_ax = glory.ax()
	local mod_aw = glory.aw()
	local mod_i = glory.i()
	local mod_d = glory.d()
	local mod_J = glory.J()
	local players = mod_d.get("Players")
	local replicatedStorage = mod_d.get("ReplicatedStorage")
	local localPlayer = players.LocalPlayer
	local aimShotWeapons = mod_au.aimShotWeapons
	local M = {}
	M._maid = mod_i.new()
	M._character = nil
	M._shoot = nil
	M._shootLeft = nil
	M._shootRight = nil
	M._aimShoot = nil
	local function loadAnimation(animator, animations, name)
		if animations then
			local animation = animations:FindFirstChild(name)
			if animation then
				if not animation:IsA("Animation") then
					return nil
				end
				return M._maid:GiveTask(animator:LoadAnimation(animation))
			end
		end
		return nil
	end
	local function setupCharacter(character)
		M._maid:DoCleaning()
		local animator = character:FindFirstChildOfClass("Humanoid")
		if animator then
			animator = animator:FindFirstChildOfClass("Animator")
		end
		local animations = mod_ax.path(replicatedStorage, "Animations", "GunCombat")
		M._character = character
		if animator then
			M._shoot = loadAnimation(animator, animations, "Shoot")
			M._shootLeft = loadAnimation(animator, animations, "ShootLeft")
			M._shootRight = loadAnimation(animator, animations, "ShootRight")
			M._aimShoot = loadAnimation(animator, animations, "AimShoot")
		else
			M._shoot = nil
			M._shootLeft = nil
			M._shootRight = nil
			M._aimShoot = nil
		end
	end
	M.isAimShot = function(toolName)
		return mod_aw.isAimed() or mod_aw.isMobileAiming() or mod_J.listed(aimShotWeapons, toolName)
	end
	M.playerShot = function(tool)
		local character = localPlayer.Character
		if not character then
			return
		end
		if M._character ~= character then
			setupCharacter(character)
		end
		local parent = tool.Parent
		if parent and M.isAimShot(parent.Name) then
			local aimShoot = M._aimShoot
			if aimShoot then
				aimShoot:Play()
			end
		elseif tool:GetAttribute("DualWield") then
			local shootLeft, shootRight = M._shootLeft, M._shootRight
			if shootLeft then
				shootLeft:Play()
			end
			if shootRight then
				shootRight:Play()
			end
		else
			local shoot = M._shoot
			if shoot then
				shoot:Play(0.1, 1, if mod_aw.isLegacy() then 1.25 else 1)
			end
		end
	end
	M.stop = function()
		M._maid:DoCleaning()
		M._character = nil
	end
	return M
end
glory.az = function()
	local mod_P = glory.P()
	local mod_d = glory.d()
	local workspace = mod_d.get("Workspace")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local others = mod_P.others
	local now = os.clock
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.IgnoreWater = true
	local M = {}
	M.range = math.huge
	M._wallFilter = {}
	M._wallFilterAt = -math.huge
	M._wallFilterCount = -1
	M.enabled = function()
		local glory = shared.glory
		local gunMods = glory and glory["Gun Modifications"]
		local manipulation = gunMods and gunMods.Manipulation
		return type(manipulation) == "table" and manipulation.Enabled == true
	end
	local function reach(value)
		return if M.enabled() then if value < math.huge then math.huge else value else value
	end
	M.reach = reach
	M.base = function(tool)
		local range = tool and tool:FindFirstChild("Range")
		return range and tonumber(range.Value)
	end
	M.bridge = function(maid, enabled)
		local mod_ah = glory.ah()
		mod_ah.range = nil
		maid:GiveTask(function()
			mod_ah.range = nil
		end)
	end
	M.proxy = function(valueObject, transform)
		return setmetatable({}, {
			__index = function(_, key)
				if key == "Value" then
					return transform(valueObject.Value)
				end
				return valueObject[key]
			end,
		})
	end
	local function refreshWallFilter()
		local time, playerCount = now(), #others
		if time - M._wallFilterAt < 0.5 and playerCount == M._wallFilterCount then
			return
		end
		M._wallFilterAt = time
		M._wallFilterCount = playerCount
		local filter = M._wallFilter
		local character = localPlayer.Character
		local ignored = workspace:FindFirstChild("Ignored")
		table.clear(filter)
		if character then
			filter[1] = character
		end
		if ignored then
			filter[#filter + 1] = ignored
		end
		for i = 1, playerCount do
			local otherCharacter = others[i].Character
			if otherCharacter then
				filter[#filter + 1] = otherCharacter
			end
		end
		raycastParams.FilterDescendantsInstances = filter
	end
	local function raycastWall(target, origin)
		local delta = target - origin
		if delta.Magnitude < 0.6 then
			return nil
		end
		refreshWallFilter()
		local hit = workspace:Raycast(origin, delta, raycastParams)
		if not hit then
			return nil
		end
		return hit.Position + -delta.Unit * math.min(0.35, (origin - hit.Position).Magnitude * 0.5)
	end
	local function pushOut(offset, target, maxPush)
		local ax, ay, az = math.abs(offset.X), math.abs(offset.Y), math.abs(offset.Z)
		local push = math.min(maxPush, 8)
		local axis = if ax <= ay and ax <= az then Vector3.xAxis else if ay <= az then Vector3.yAxis else Vector3.zAxis
		return offset + axis * (push * (if (target - offset):Dot(axis) < 0 then -1 else 1))
	end
	M.origin = function(maxDistance, originPosition, targetPosition)
		if not targetPosition or not M.enabled() then
			return originPosition
		end
		local result
		if maxDistance then
			local delta = originPosition - targetPosition
			local distance = delta.Magnitude
			local allowed = maxDistance - 2
			if distance > allowed then
				if allowed > 0 then
					local candidate = targetPosition + delta * (allowed / distance)
					result = if (candidate - targetPosition).Magnitude > allowed then pushOut(targetPosition, originPosition, allowed) else candidate
				else
					result = originPosition
				end
			else
				result = originPosition
			end
		else
			result = originPosition
		end
		return raycastWall(result, targetPosition) or result
	end
	return M
end
glory.bA = function()
	local mod_P = glory.P()
	local mod_d = glory.d()
	local runService = mod_d.get("RunService")
	local workspace = mod_d.get("Workspace")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local others = mod_P.others
	local now = os.clock
	local vector3 = Vector3.new
	local gripRotation = CFrame.new(0, -1, 0, 1, 0, 0, 0, 0, 1, 0, -1, 0)
	local muzzleNames = { "muzzle", "barrel", "tip", "shoot", "fire", "gb" }
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.IgnoreWater = true
	raycastParams.RespectCanCollide = true
	local M = {}
	M.firing = false
	M._filter = {}
	M._filterAt = -math.huge
	M._filterCount = -1
	M._muzzles = setmetatable({}, { __mode = "k" })
	local filter = M._filter
	local muzzles = M._muzzles
	M.enabled = function()
		local glory = shared.glory
		local gunMods = glory and glory["Gun Modifications"]
		local wallbang = gunMods and gunMods.Wallbang
		return type(wallbang) == "table" and wallbang.Enabled == true
	end
	local function refreshFilter()
		local time, playerCount = now(), #others
		if time - M._filterAt < 0.5 and playerCount == M._filterCount then
			return
		end
		M._filterAt = time
		M._filterCount = playerCount
		table.clear(filter)
		local character = localPlayer.Character
		if character then
			filter[1] = character
		end
		for i = 1, playerCount do
			local otherCharacter = others[i].Character
			if otherCharacter then
				filter[#filter + 1] = otherCharacter
			end
		end
		raycastParams.FilterDescendantsInstances = filter
	end
	local function raycastWall(target, origin)
		local delta = target - origin
		if delta.Magnitude < 0.6 then
			return nil
		end
		refreshFilter()
		local hit = workspace:Raycast(origin, delta, raycastParams)
		if not hit then
			return nil
		end
		local direction = -delta.Unit
		local distance = (origin - hit.Position).Magnitude
		if distance < 0.6 then
			return hit.Position + direction * (distance * 0.5)
		end
		return hit.Position + direction * math.min(0.35, distance * 0.5)
	end
	local function findMuzzleAttachment(part)
		local descendants = part:GetDescendants()
		for _, muzzleName in muzzleNames do
			for _, descendant in descendants do
				if descendant:IsA("Attachment") and string.find(string.lower(descendant.Name), muzzleName, 1, true) then
					return descendant
				end
			end
		end
		return nil
	end
	local function closestAttachment(handle, grip)
		local gripPosition = grip.Position
		local bestDistance = -1
		local best
		for _, child in handle:GetChildren() do
			if child:IsA("Attachment") then
				local distance = (child.Position - gripPosition).Magnitude
				if distance > bestDistance then
					bestDistance, best = distance, child
				end
			end
		end
		return best
	end
	local function muzzleCFrame(tool, handle)
		local cached = muzzles[tool]
		if cached == nil or cached and not cached.Parent then
			cached = findMuzzleAttachment(handle) or closestAttachment(handle, tool.Grip) or false
			muzzles[tool] = cached
		end
		if cached then
			return cached.CFrame
		end
		local size = handle.Size
		local largest = math.max(size.X, size.Y, size.Z)
		local axis = if largest == size.X then vector3(-1, 0, 0) else if largest == size.Y then vector3(0, 1, 0) else vector3(0, 0, -1)
		return CFrame.new(axis * largest * 0.5)
	end
	local function applyGrip(tool, grip, character, backpack)
		tool.Parent = backpack
		tool.Grip = grip
		tool.Parent = character
	end
	local function performWallbang(tool, handle, origin, hitPosition, callback)
		local character = localPlayer.Character
		local rightHand = character and character:FindFirstChild("RightHand")
		local backpack = localPlayer:FindFirstChildOfClass("Backpack")
		if not character or not rightHand or not rightHand:IsA("BasePart") or not backpack or tool.Parent ~= character then
			callback(origin)
			return
		end
		M.firing = true
		local aimCFrame = CFrame.lookAt(hitPosition, origin) * muzzleCFrame(tool, handle):Inverse()
		local savedGrip = tool.Grip
		applyGrip(tool, (rightHand.CFrame * gripRotation):ToObjectSpace(aimCFrame):Inverse(), character, backpack)
		callback(origin)
		runService.PreRender:Wait()
		if tool.Parent == character then
			applyGrip(tool, savedGrip, character, backpack)
		end
		M.firing = false
	end
	M.try = function(tool, origin, callback)
		if not M.enabled() then
			return false
		end
		local handle = tool:FindFirstChild("Handle")
		if not handle or not handle:IsA("BasePart") then
			return false
		end
		local hitPosition = raycastWall((handle.CFrame * muzzleCFrame(tool, handle)).Position, origin)
		if not hitPosition then
			return false
		end
		task.spawn(performWallbang, tool, handle, origin, hitPosition, callback)
		return true
	end
	return M
end
glory.bB = function()
	local mod_i = glory.i()
	local mod_d = glory.d()
	local mod_af = glory.af()
	local mod_bA = glory.bA()
	local ReplicatedStorage = mod_d.get("ReplicatedStorage")
	local RunService = mod_d.get("RunService")
	local Workspace = mod_d.get("Workspace")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local mouse = localPlayer:GetMouse()
	local retryDelays = { 0, 0.5, 2 }
	local now = os.clock
	local M = {}
	M._characterMaid = mod_i.new()
	M._hooked = setmetatable({}, { __mode = "k" })
	M._redirectedAt = 0
	M._sentAim = nil
	M._sentCharacter = nil
	M._sentBase = nil
	M._beamCounts = {}
	M._beamSeen = 0
	M._beamBudget = 0
	M._volley = 0
	local function resolveAimPosition()
		local position = mod_af.position()
		if not position then
			return nil
		end
		local lead = mod_af.lead()
		return if lead then position + lead else position
	end
	local function onInvoke(_, inputType)
		if inputType ~= "mouse" then
			return nil
		end
		return resolveAimPosition() or mouse.Hit.Position
	end
	local function installInvokeHook()
		local assets = ReplicatedStorage:FindFirstChild("Assets")
		if assets then
			local invoke = assets:FindFirstChild("Invoke")
			if invoke and invoke:IsA("RemoteFunction") then
				invoke.OnClientInvoke = onInvoke
			end
		end
	end
	local function scheduleHookInstall()
		for _, delaySeconds in retryDelays do
			task.delay(delaySeconds, installInvokeHook)
		end
	end
	local function fireMouse(position)
		local mainEvent = ReplicatedStorage:FindFirstChild("MAINEVENT")
		if mainEvent and mainEvent:IsA("RemoteEvent") then
			mainEvent:FireServer("MOUSE", position)
			return true
		end
		return false
	end
	local function sendAim()
		local aim = resolveAimPosition()
		if aim and fireMouse(aim) then
			return aim
		end
		return nil
	end
	local function beginRedirection(aim)
		local character = localPlayer.Character
		if not character then
			return
		end
		local tool = character:FindFirstChildWhichIsA("Tool")
		if not tool then
			return
		end
		if not mod_af.clientRedirection() then
			return
		end
		local toolName = tool.Name
		local beamCounts = M._beamCounts
		local beamLimit = beamCounts[toolName] or 32
		M._redirectedAt = now()
		M._sentAim = aim
		local sentCharacter, sentBase = mod_af.lastShot()
		M._sentCharacter = sentCharacter
		M._sentBase = sentBase
		M._beamSeen = 0
		M._beamBudget = math.min(M._beamBudget, beamLimit) + beamLimit
		M._volley = M._volley + 1
		local volley = M._volley
		task.delay(0.25, function()
			local seen = M._beamSeen
			if M._volley ~= volley or seen < 1 then
				return
			end
			local recorded = beamCounts[toolName]
			if recorded then
				if seen <= recorded then
					return
				end
			elseif seen <= 0 then
				return
			end
			beamCounts[toolName] = seen
		end)
	end
	local function onToolActivated(tool)
		if mod_bA.firing then
			return
		end
		local aim = resolveAimPosition()
		if aim and mod_bA.try(tool, aim, fireMouse) then
			return
		end
		local sentAim = sendAim()
		if sentAim then
			beginRedirection(sentAim)
		end
		RunService.Heartbeat:Once(sendAim)
	end
	local function predictAimPoint()
		local config = mod_af.redirectionConfig()
		if not config or config.Type ~= "Prediction" then
			return mouse.Hit.Position
		end
		local sentCharacter = M._sentCharacter
		local rootPart = sentCharacter and sentCharacter:FindFirstChild("HumanoidRootPart")
		local sentBase = M._sentBase
		local prediction = config.Prediction
		if not rootPart or not rootPart:IsA("BasePart") or not sentBase then
			return nil
		end
		local velocity = rootPart.AssemblyLinearVelocity
		if type(prediction) ~= "table" then
			return sentBase
		end
		return sentBase + Vector3.new(
			velocity.X * (tonumber(prediction.X) or 0),
			velocity.Y * (tonumber(prediction.Y) or 0),
			velocity.Z * (tonumber(prediction.Z) or 0)
		)
	end
	local function correctBeam(beam)
		if not beam:FindFirstChildWhichIsA("Beam") then
			return nil
		end
		local firstAttachment, lastAttachment
		for _, child in beam:GetChildren() do
			if child:IsA("Attachment") then
				if firstAttachment then
					lastAttachment = child
				else
					firstAttachment = child
				end
			end
		end
		if not firstAttachment or not lastAttachment then
			return nil
		end
		local character = localPlayer.Character
		local tool = character and character:FindFirstChildWhichIsA("Tool")
		local handle = tool and tool:FindFirstChild("Handle")
		if not handle or not handle:IsA("BasePart") then
			return false
		end
		local beamCFrame = beam.CFrame
		local firstWorld = beamCFrame * firstAttachment.Position
		local lastWorld = beamCFrame * lastAttachment.Position
		if (lastWorld - firstWorld).Magnitude < 0.1 then
			return nil
		end
		local chosenAttachment = nil
		if (lastWorld - handle.Position).Magnitude < (firstWorld - handle.Position).Magnitude then
			firstWorld, lastWorld, chosenAttachment = lastWorld, firstWorld, firstAttachment
		else
			chosenAttachment = lastAttachment
		end
		local sentAim = M._sentAim
		local predicted = predictAimPoint()
		local aimDelta
		if predicted then
			aimDelta = predicted - firstWorld
		else
			aimDelta = Vector3.zero
		end
		local sentDelta = sentAim and sentAim - firstWorld
		if (firstWorld - handle.Position).Magnitude > 8 or aimDelta.Magnitude < 0.1 or not sentDelta or sentDelta.Magnitude < 0.1 then
			return false
		end
		local sentCFrame = CFrame.lookAt(firstWorld, firstWorld + sentDelta)
		local predictedCFrame = CFrame.lookAt(firstWorld, firstWorld + aimDelta)
		chosenAttachment.Position = beamCFrame:PointToObjectSpace(
			firstWorld + predictedCFrame:VectorToWorldSpace(
				sentCFrame:VectorToObjectSpace((lastWorld - firstWorld).Unit)
			) * aimDelta.Magnitude
		)
		return true
	end
	local function onWorkspaceChildAdded(child)
		if M._beamBudget <= 0 or now() - M._redirectedAt > 0.2 or not child:IsA("BasePart") or not mod_af.clientRedirection() then
			return
		end
		task.spawn(function()
			for _ = 1, 10 do
				local corrected = correctBeam(child)
				if corrected ~= nil then
					if corrected then
						M._beamSeen = M._beamSeen + 1
						M._beamBudget = M._beamBudget - 1
					end
					return
				end
				task.wait()
			end
		end)
	end
	local function hookTool(tool, maid)
		local hooked = M._hooked
		if not tool:IsA("Tool") then
			return
		end
		if hooked[tool] then
			return
		end
		hooked[tool] = true
		maid:GiveTask(tool.Activated:Connect(function()
			onToolActivated(tool)
		end))
	end
	local function onCharacterAdded(character)
		local maid = M._characterMaid
		maid:DoCleaning()
		table.clear(M._hooked)
		for _, child in character:GetChildren() do
			hookTool(child, maid)
		end
		maid:GiveTask(character.ChildAdded:Connect(function(child)
			hookTool(child, maid)
		end))
		scheduleHookInstall()
	end
	M.start = function(maid)
		maid:GiveTask(localPlayer.CharacterAdded:Connect(onCharacterAdded))
		maid:GiveTask(Workspace.ChildAdded:Connect(onWorkspaceChildAdded))
		if localPlayer.Character then
			onCharacterAdded(localPlayer.Character)
		else
			scheduleHookInstall()
		end
		maid:GiveTask(M._characterMaid)
	end
	return M
end
glory.ba = function()
	local ReplicatedStorage = glory.d().get("ReplicatedStorage")
	local skinModules = ReplicatedStorage:WaitForChild("SkinModules")
	local skinAssets = ReplicatedStorage:WaitForChild("SkinAssets")
	local gunModels = skinModules:WaitForChild("GunModels")
	local skinData = {
		skinModulesFolder = skinModules,
		gunModels = gunModels,
		knives = skinModules:WaitForChild("Knives"),
		bats = skinModules:WaitForChild("Bats"),
		meshesFolder = skinModules:FindFirstChild("Meshes"),
		skinAssets = skinAssets,
		reloadFolder = skinAssets:FindFirstChild("SkinReloadModule"),
		stompFolder = skinAssets:FindFirstChild("StompSkins"),
		scriptsStorage = skinAssets:FindFirstChild("SkinScriptsStorage"),
		skinScripts = skinAssets:FindFirstChild("SkinScripts"),
		gunShootSounds = skinAssets:FindFirstChild("GunShootSounds"),
		knifeSkinAnimations = skinAssets:FindFirstChild("KnifeSkinAnimation"),
		gunHandleParticles = skinAssets:FindFirstChild("GunHandleParticle"),
		trackableCategories = { ["[Knife]"] = true, ["[Bat]"] = true },
	}
	for _, model in gunModels:GetChildren() do
		skinData.trackableCategories[model.Name] = true
	end
	return skinData
end
glory.bb = function()
	local mod_ba = glory.ba()
	local mod_a9 = glory.a9()
	local mod_d = glory.d()
	local mod_a8 = glory.a8()
	local httpService = mod_d.get("HttpService")
	local genericWords = mod_a9.genericWords
	local harvested = mod_a8.harvested
	local animationInstances = mod_a8.animationInstances
	local M = {}
	M.disconnectAll = function(connections)
		for index = #connections, 1, -1 do
			connections[index]:Disconnect()
			connections[index] = nil
		end
	end
	M.setParent = function(instance, parent)
		instance.Parent = parent
	end
	M.detach = function(instance)
		if instance.Parent then
			instance.Parent = nil
		end
	end
	M.decode = function(jsonString)
		if type(jsonString) == "string" then
			local ok, decoded = pcall(httpService.JSONDecode, httpService, jsonString)
			if ok and type(decoded) == "table" then
				return decoded
			end
		end
		return nil
	end
	M.packCFrame = function(cframe)
		return { cframe:GetComponents() }
	end
	M.unpackCFrame = function(components)
		if type(components) ~= "table" or #components ~= 12 then
			return nil
		end
		return CFrame.new(table.unpack(components))
	end
	M.harvestKey = function(toolName, skinName)
		return toolName .. "|" .. skinName
	end
	M.hasJointSide = function(toolName, skinName, side)
		local joints = harvested.joints[M.harvestKey(toolName, skinName)]
		if joints then
			for jointName, joint in joints do
				if joint.side == side and jointName ~= "LeftHandle" then
					return true
				end
			end
		end
		return false
	end
	M.normalizeName = function(name)
		return (string.gsub(string.lower(name), "[^%w]", ""))
	end
	M.findNamed = function(parent, name)
		if not parent then
			return nil
		end
		local direct = parent:FindFirstChild(name)
		if direct then
			return direct
		end
		local normalized = M.normalizeName(name)
		local bestLength = 0
		local bestMatch = nil
		for _, child in parent:GetChildren() do
			local childName = M.normalizeName(child.Name)
			if childName == normalized then
				return child
			end
			if 3 <= #childName and bestLength < #childName and string.sub(normalized, 1, #childName) == childName then
				bestLength = #childName
				bestMatch = child
			end
		end
		return bestMatch
	end
	M.findExact = function(parent, name)
		if parent then
			local direct = parent:FindFirstChild(name)
			if direct then
				return direct
			end
			local normalized = M.normalizeName(name)
			for _, child in parent:GetChildren() do
				if M.normalizeName(child.Name) == normalized then
					return child
				end
			end
		end
		return nil
	end
	M.skinWords = function(text, includeGeneric)
		local words = {}
		for word in string.gmatch(string.lower(text), "%a+") do
			if not (3 <= #word) then
				continue
			end
			if includeGeneric then
				words[#words + 1] = word
			elseif not genericWords[word] then
				words[#words + 1] = word
			end
		end
		return words
	end
	M.hasSkinScript = function(name)
		return M.findExact(mod_ba.skinScripts, name) ~= nil
	end
	M.animationForId = function(animationId)
		local cached = animationInstances[animationId]
		if cached then
			return cached
		end
		local animation = Instance.new("Animation")
		animation.AnimationId = animationId
		animationInstances[animationId] = animation
		return animation
	end
	M.findRoot = function(instance)
		if instance:IsA("BasePart") then
			return instance
		end
		if not instance:IsA("Model") then
			return nil
		end
		local primaryPart = instance.PrimaryPart
		if primaryPart then
			return primaryPart
		end
		return (instance:FindFirstChildWhichIsA("BasePart", true))
	end
	M.preparePart = function(part)
		if part.Anchored then
			part.Anchored = false
		end
		if part.CanCollide then
			part.CanCollide = false
		end
		if part.CanTouch then
			part.CanTouch = false
		end
		if part.CanQuery then
			part.CanQuery = false
		end
		if not part.Massless then
			part.Massless = true
		end
	end
	M.prepareParts = function(instance)
		for _, descendant in instance:GetDescendants() do
			if descendant:IsA("BasePart") then
				M.preparePart(descendant)
			end
		end
		if instance:IsA("BasePart") then
			M.preparePart(instance)
		end
	end
	M.makeProxy = function(name, cframe)
		local part = Instance.new("Part")
		part.Name = name
		part.Size = mod_a9.proxySize
		part.Transparency = 1
		part.CanCollide = false
		part.CanQuery = false
		part.CanTouch = false
		part.Massless = true
		part.CFrame = cframe
		return part
	end
	M.assetNumber = function(asset)
		if type(asset) == "string" then
			local number = string.match(asset, "(%d+)%D*$")
			if number then
				return number
			end
		end
		return nil
	end
	return M
end
glory.bc = function()
	local mod_ba = glory.ba()
	local mod_a9 = glory.a9()
	local mod_d = glory.d()
	local mod_a8 = glory.a8()
	local mod_bb = glory.bb()
	local localPlayer = mod_d.get("Players").LocalPlayer
	local harvested = mod_a8.harvested
	local harvestKey = mod_bb.harvestKey
	local unpackCFrame = mod_bb.unpackCFrame
	local makeProxy = mod_bb.makeProxy
	local normalizeName = mod_bb.normalizeName
	local M = {}
	M._templates = nil
	local function templateC0(jointName)
		local templates = M._templates
		if not templates then
			templates = {}
			M._templates = templates
			if mod_ba.scriptsStorage then
				for _, descendant in mod_ba.scriptsStorage:GetDescendants() do
					if descendant:IsA("Motor6D") and templates[descendant.Name] == nil then
						templates[descendant.Name] = descendant.C0
					end
				end
			end
		end
		local template = templates[jointName]
		if template then
			return template
		end
		return mod_a9.defaultJointC0
	end
	local function resolveJoint(rig, side, pose)
		local joints = harvested.joints[harvestKey(rig.tool.Name, rig.skin)]
		if not joints then
			if pose then
				return pose, nil, nil, nil
			end
			return nil, nil, nil, nil
		end
		local joint
		if pose then
			joint = joints[pose]
		end
		if not (joint and joint.side == side) then
			for jointName, candidate in pairs(joints) do
				if candidate.side == side then
					if not pose then
						pose = jointName
					end
					local c0 = unpackCFrame(candidate.c0)
					local c1 = unpackCFrame(candidate.c1)
					local link = table.pack(unpackCFrame(candidate.link))
					local linkCount = link.n
					link.n = 4 + linkCount - 1
					table.move(link, 1, linkCount, 4, link)
					link[1] = pose
					link[2] = c0
					link[3] = c1
					return unpack(link, 1, link.n)
				end
			end
			if pose then
				return pose, nil, nil, nil
			end
			return nil, nil, nil, nil
		end
		local c0 = unpackCFrame(joint.c0)
		local c1 = unpackCFrame(joint.c1)
		local link = table.pack(unpackCFrame(joint.link))
		local linkCount = link.n
		link.n = 4 + linkCount - 1
		table.move(link, 1, linkCount, 4, link)
		link[1] = pose
		link[2] = c0
		link[3] = c1
		return unpack(link, 1, link.n)
	end
	M.release = function(rig)
		local rootWeld = rig.rootWeld
		if rootWeld then
			if rig.target and rootWeld.Part0 ~= rig.target then
				rootWeld.Part0 = rig.target
				rootWeld.C0 = CFrame.identity
			end
			if not rootWeld.Enabled then
				rootWeld.Enabled = true
			end
		end
		local leftWeld = rig.leftWeld
		if leftWeld and leftWeld.Part0 ~= rig.meshRoot then
			leftWeld.Part0 = rig.meshRoot
			leftWeld.C0 = rig.leftRest
		end
		rig.rightMotor = nil
		local joints = rig.joints
		if not joints then
			return
		end
		for index = #joints, 1, -1 do
			joints[index]:Destroy()
			joints[index] = nil
		end
	end
	M.build = function(rig, animToken)
		local tool = rig.tool
		local character = tool.Parent
		if not character then
			return false
		end
		if character ~= localPlayer.Character then
			return false
		end
		local rightHand = character:FindFirstChild("RightHand") or character:FindFirstChild("Right Arm")
		if not rightHand then
			return false
		end
		local rightGrip
		for _ = 1, 30 do
			rightGrip = rightHand:FindFirstChild("RightGrip")
			if rightGrip or rig.animToken ~= animToken then
				break
			end
			task.wait()
		end
		if rig.animToken ~= animToken then
			return false
		end
		if tool.Parent ~= character then
			return false
		end
		local handle = rig.handle
		local target = rig.target
		local gripCFrame
		if rightGrip and rightGrip:IsA("JointInstance") and handle and rightGrip.Part1 == handle then
			gripCFrame = rightGrip.C0 * rightGrip.C1:Inverse() * handle.CFrame:ToObjectSpace(target.CFrame)
		else
			gripCFrame = rightHand.CFrame:ToObjectSpace(target.CFrame)
		end
		local joints = rig.joints
		local meshRoot = rig.meshRoot
		local grip = tool.Grip
		local isKnife = tool.Name == "[Knife]"
		local skinPart = rig.skinPart
		local rightName, rightC0, rightC1, rightLink = resolveJoint(rig, "right", rig.rightPose)
		local nativeOffsets = rig.nativeOffsets
		if not rightName and nativeOffsets and nativeOffsets["Handle.R"] then
			rightName = "Handle.R"
		end
		local rightPart
		if rightName then
			rightPart = nativeOffsets and nativeOffsets[rightName]
			if rightPart then
				rightPart = meshRoot:FindFirstChild(rightName, true)
			end
		end
		if rightPart and not rightPart:IsA("BasePart") then
			rightPart = nil
		end
		local usedKnifeOffsets = false
		if isKnife and not rightC0 and not rightPart and skinPart then
			local offsets = mod_a9.knifeHandOffsets[normalizeName(rig.skin)]
			if offsets then
				rightName = rightName or "Handle.R"
				rightC0 = offsets[2] or CFrame.identity
				rightC1 = CFrame.identity
				rightLink = offsets[1] * meshRoot.CFrame:ToObjectSpace(skinPart.CFrame):Inverse()
				usedKnifeOffsets = true
			end
		end
		if not usedKnifeOffsets and isKnife and rightName and not rightC0 and not rightPart then
			rightC0 = CFrame.identity
			rightC1 = CFrame.identity
			rightLink = gripCFrame
		end
		if rightName then
			if rightPart then
				if not rightC0 then
					rightC0 = if isKnife then CFrame.identity else templateC0(rightName)
				end
				if not rightC1 then
					rightC1 = CFrame.identity
				end
				local motor = Instance.new("Motor6D")
				motor.Name = rightName
				motor.Part0 = rightHand
				motor.Part1 = rightPart
				motor.C0 = rightC0
				motor.C1 = rightC1
				rig.rootWeld.Enabled = false
				motor.Parent = rightPart
				joints[#joints + 1] = motor
				rig.rightMotor = motor
			else
				if not rightC0 then
					rightC0 = templateC0(rightName)
				end
				if not rightC1 then
					rightC1 = grip
				end
				local proxy = makeProxy(rightName, rightHand.CFrame * rightC0 * rightC1:Inverse())
				local motor = Instance.new("Motor6D")
				motor.Name = rightName
				motor.Part0 = rightHand
				motor.Part1 = proxy
				motor.C0 = rightC0
				motor.C1 = rightC1
				motor.Parent = proxy
				proxy.Parent = meshRoot
				joints[#joints + 1] = proxy
				rig.rightMotor = motor
				local rootWeld = rig.rootWeld
				rootWeld.Part0 = proxy
				if rightLink then
					rootWeld.C0 = rightLink
				else
					rootWeld.C0 = (rightC0 * rightC1:Inverse()):Inverse() * gripCFrame
				end
			end
		end
		local leftHand = character:FindFirstChild("LeftHand") or character:FindFirstChild("Left Arm")
		if not rig.leftPart then
			return true
		end
		if not leftHand then
			return true
		end
		local leftGripAttachment = leftHand:FindFirstChild("LeftGripAttachment")
		if rightGrip and rightGrip:IsA("JointInstance") and handle and rightGrip.Part1 == handle and leftGripAttachment and leftGripAttachment:IsA("Attachment") then
			gripCFrame = leftGripAttachment.CFrame * rightGrip.C1:Inverse() * handle.CFrame:ToObjectSpace(target.CFrame)
		end
		local leftWeldC0 = gripCFrame * rig.leftRest
		local leftName, leftC0, leftC1, leftLink = resolveJoint(rig, "left", rig.leftPose)
		local finalLeftC1 = leftC1
		local finalLeftLink = leftLink
		local finalLeftC0 = leftC0
		if isKnife and not finalLeftC0 then
			local inverseGrip = gripCFrame:Inverse()
			local gripPosition
			if leftGripAttachment and leftGripAttachment:IsA("Attachment") then
				gripPosition = leftGripAttachment.Position
				if not gripPosition then
					gripPosition = Vector3.zero
				end
			else
				gripPosition = Vector3.zero
			end
			local transformedPosition = inverseGrip * gripPosition
			finalLeftLink = gripCFrame * CFrame.new(transformedPosition) * CFrame.Angles(0, math.pi, 0) * CFrame.new(-transformedPosition)
			finalLeftC0 = CFrame.identity
			finalLeftC1 = CFrame.identity
			leftWeldC0 = finalLeftLink * rig.leftRest
		end
		local leftWeldPart = leftHand
		if leftName then
			if not finalLeftC0 then
				finalLeftC0 = templateC0(leftName)
			end
			if not finalLeftC1 then
				finalLeftC1 = grip
			end
			local proxy = makeProxy(leftName, leftHand.CFrame * finalLeftC0 * finalLeftC1:Inverse())
			local motor = Instance.new("Motor6D")
			motor.Name = leftName
			motor.Part0 = leftHand
			motor.Part1 = proxy
			motor.C0 = finalLeftC0
			motor.C1 = finalLeftC1
			motor.Parent = proxy
			proxy.Parent = meshRoot
			joints[#joints + 1] = proxy
			leftWeldPart = proxy
			if finalLeftLink then
				rightLink = finalLeftLink
			elseif not rightLink then
				rightLink = (finalLeftC0 * finalLeftC1:Inverse()):Inverse() * gripCFrame
			end
			leftWeldC0 = rightLink * rig.leftRest
		end
		local leftWeld = rig.leftWeld
		leftWeld.Part0 = leftWeldPart
		leftWeld.C0 = leftWeldC0
		return true
	end
	return M
end
glory.bd = function()
	local mod_ba = glory.ba()
	local mod_a9 = glory.a9()
	local mod_d = glory.d()
	local mod_a8 = glory.a8()
	local mod_bb = glory.bb()
	local keyframeSequenceProvider = mod_d.get("KeyframeSequenceProvider")
	local scriptsStorage = mod_ba.scriptsStorage
	local profileCache = mod_a8.profileCache
	local rolesCache = mod_a8.rolesCache
	local analysisCache = mod_a8.analysisCache
	local normalizeName = mod_bb.normalizeName
	local findExact = mod_bb.findExact
	local findNamed = mod_bb.findNamed
	local M = {}
	M.weaponKey = function(name)
		for _, token in mod_a9.knifeTokens do
			if string.find(name, token, 1, true) then
				return "knife"
			end
		end
		if name == "ak" then
			return "ak"
		end
		if string.sub(name, 1, 2) == "ft" then
			return "ft"
		end
		for _, gunToken in mod_a9.gunTokens do
			if string.find(name, gunToken[1], 1, true) then
				return gunToken[2]
			end
		end
		return nil
	end
	local weaponKey = M.weaponKey
	local function classifyRole(name)
		if string.match(name, "^%d+$") then
			return "numbered"
		end
		for _, rolePattern in mod_a9.rolePatterns do
			if string.find(name, rolePattern[1], 1, true) then
				return rolePattern[2]
			end
		end
		return "plain"
	end
	local function animationTargetType(name)
		if string.find(name, "mesh", 1, true) then
			return "mesh"
		end
		if string.find(name, "rig", 1, true) then
			return "mesh"
		end
		if string.find(name, "char", 1, true) and not string.find(name, "charge", 1, true) then
			return "character"
		end
		return "both"
	end
	local function compareByName(a, b)
		return a[1].Name < b[1].Name
	end
	local function hasPrefix(name, prefixes)
		for _, prefix in prefixes do
			if string.sub(name, 1, #prefix) == prefix then
				return true
			end
		end
		return false
	end
	local function addEntry(tree, animation, loweredName, fallbackWeapon)
		local weapon = weaponKey(loweredName) or fallbackWeapon or "any"
		local role = classifyRole(loweredName)
		local byRole = tree[weapon]
		if not byRole then
			byRole = {}
			tree[weapon] = byRole
		end
		local entries = byRole[role]
		if not entries then
			entries = {}
			byRole[role] = entries
		end
		entries[#entries + 1] = { animation, animationTargetType(loweredName) }
	end
	local function collectAnimations(tree, container, fallbackWeapon, includeWords, exactName)
		for _, child in container:GetChildren() do
			local loweredName = string.lower(child.Name)
			local isAnimation = child:IsA("Animation")
			if isAnimation and includeWords then
				if hasPrefix(loweredName, includeWords) then
					if exactName then
						if loweredName ~= exactName then
							if child:IsA("Folder") then
								collectAnimations(tree, child, weaponKey(loweredName) or fallbackWeapon, includeWords, exactName)
							end
							continue
						end
						addEntry(tree, child, loweredName, fallbackWeapon)
						continue
					end
					addEntry(tree, child, loweredName, fallbackWeapon)
					continue
				else
					if child:IsA("Folder") then
						collectAnimations(tree, child, weaponKey(loweredName) or fallbackWeapon, includeWords, exactName)
					end
					continue
				end
			elseif isAnimation then
				if exactName then
					if loweredName == exactName then
						addEntry(tree, child, loweredName, fallbackWeapon)
					elseif child:IsA("Folder") then
						collectAnimations(tree, child, weaponKey(loweredName) or fallbackWeapon, includeWords, exactName)
					end
				else
					addEntry(tree, child, loweredName, fallbackWeapon)
				end
			elseif child:IsA("Folder") then
				collectAnimations(tree, child, weaponKey(loweredName) or fallbackWeapon, includeWords, exactName)
			end
		end
	end
	local function scoreFolder(folder, includeWords, exactWords)
		local score = 0
		for _, descendant in folder:GetDescendants() do
			if not descendant:IsA("Animation") then
				continue
			end
			local loweredName = string.lower(descendant.Name)
			if hasPrefix(loweredName, includeWords) then
				score = score + 2
			elseif hasPrefix(loweredName, exactWords) then
				score = score + 1
			end
		end
		if 1 < score and hasPrefix(string.lower(folder.Name), exactWords) then
			return score + 1
		end
		return score
	end
	M.storageFolderFor = function(skinName, category)
		if category == "[Knife]" then
			local knifeInfo = mod_a9.knifeStorage[normalizeName(skinName)]
			if not knifeInfo then
				return findExact(scriptsStorage, skinName), nil, nil
			end
			return scriptsStorage and scriptsStorage:FindFirstChild(knifeInfo[1]), nil, knifeInfo[2]
		end
		if not scriptsStorage then
			return nil, nil, nil
		end
		if not mod_bb.hasSkinScript(skinName) then
			return nil, nil, nil
		end
		local exact = findNamed(scriptsStorage, skinName)
		if exact then
			return exact, nil, nil
		end
		local includeWords = mod_bb.skinWords(skinName, false)
		if #includeWords == 0 then
			return nil, nil, nil
		end
		local exactWords = mod_bb.skinWords(skinName, true)
		local bestScore = 1
		local bestFolder = nil
		for _, child in scriptsStorage:GetChildren() do
			local score = scoreFolder(child, includeWords, exactWords)
			if bestScore < score then
				bestScore = score
				bestFolder = child
			end
		end
		if bestFolder and includeWords then
			return bestFolder, includeWords, nil
		end
		return bestFolder, nil, nil
	end
	local function getProfile(skinName, category)
		local cacheKey
		if category ~= "[Knife]" then
			cacheKey = skinName
		else
			cacheKey = category .. skinName
		end
		local cached = profileCache[cacheKey]
		if cached ~= nil then
			if cached then
				return cached
			end
		else
			local folder, includeWords, exactWords = M.storageFolderFor(skinName, category)
			local profile = false
			if folder then
				profile = {}
				collectAnimations(profile, folder, nil, includeWords, exactWords)
				for _, byRole in profile do
					for _, entries in byRole do
						table.sort(entries, compareByName)
					end
				end
				if next(profile) == nil then
					profile = false
				end
			end
			profileCache[cacheKey] = profile
			if profile then
				return profile
			end
		end
		return nil
	end
	local function mergeAnimations(target, source)
		if not source then
			return
		end
		for role, entries in source do
			local targetList = target[role]
			if not targetList then
				continue
			end
			for _, entry in entries do
				targetList[#targetList + 1] = entry
			end
		end
	end
	M.resolve = function(skinName, category)
		local cacheKey = category .. skinName
		local cached = rolesCache[cacheKey]
		if cached ~= nil then
			if cached then
				return cached
			end
		else
			local result = { equip = {}, idle = {}, slash = {}, plain = {} }
			local profile = getProfile(skinName, category)
			if profile then
				local categoryKey = mod_a9.categoryKeys[category]
				if categoryKey then
					mergeAnimations(result, profile[categoryKey])
				end
				mergeAnimations(result, profile.any)
			end
			if category == "[Knife]" then
				local normalized = normalizeName(skinName)
				if normalized then
					if mod_a9.knifeNoEquip[normalized] then
						result.equip = {}
						result.plain = {}
					end
					if mod_a9.knifeEquipIds[normalized] and #result.equip == 0 and #result.plain == 0 then
						result.equip[1] = { mod_bb.animationForId(mod_a9.knifeEquipIds[normalized]), "character" }
					end
					if #result.slash == 0 and mod_a9.knifeSlashStorage[normalized] then
						local slashFolder = scriptsStorage and scriptsStorage:FindFirstChild(mod_a9.knifeSlashStorage[normalized])
						if slashFolder then
							for _, child in slashFolder:GetChildren() do
								if child:IsA("Animation") and string.match(child.Name, "^%d+$") then
									result.slash[#result.slash + 1] = { child, "both" }
								end
							end
							table.sort(result.slash, compareByName)
							if category ~= "[Knife]" then
								if #result.equip == 0 and #result.idle == 0 and #result.slash == 0 and #result.plain == 0 then
									result = false
								end
								rolesCache[cacheKey] = result
								if result then
									return result
								end
								return nil
							end
						end
						if #result.slash == 0 then
							local skinAnimation = findExact(mod_ba.knifeSkinAnimations, skinName)
							if not (skinAnimation and skinAnimation:IsA("Animation")) then
								if #result.equip == 0 and #result.idle == 0 and #result.slash == 0 and #result.plain == 0 then
									result = false
								end
								rolesCache[cacheKey] = result
								if result then
									return result
								end
								return nil
							end
							result.slash[1] = { skinAnimation, "character" }
						end
						if #result.equip == 0 and #result.idle == 0 and #result.slash == 0 and #result.plain == 0 then
							result = false
						end
						rolesCache[cacheKey] = result
						if result then
							return result
						end
						return nil
					end
				end
			end
			if category ~= "[Knife]" then
				if #result.equip == 0 and #result.idle == 0 and #result.slash == 0 and #result.plain == 0 then
					result = false
				end
				rolesCache[cacheKey] = result
				if result then
					return result
				end
				return nil
			end
			if #result.slash ~= 0 then
				if #result.equip == 0 and #result.idle == 0 and #result.slash == 0 and #result.plain == 0 then
					result = false
				end
				rolesCache[cacheKey] = result
				if result then
					return result
				end
				return nil
			end
			local skinAnimation = findExact(mod_ba.knifeSkinAnimations, skinName)
			if not (skinAnimation and skinAnimation:IsA("Animation")) then
				if #result.equip == 0 and #result.idle == 0 and #result.slash == 0 and #result.plain == 0 then
					result = false
				end
				rolesCache[cacheKey] = result
				if result then
					return result
				end
				return nil
			end
			result.slash[1] = { skinAnimation, "character" }
			if #result.equip == 0 and #result.idle == 0 and #result.slash == 0 and #result.plain == 0 then
				result = false
			end
			rolesCache[cacheKey] = result
			if result then
				return result
			end
		end
		return nil
	end
	M.analyze = function(animation)
		local cached = analysisCache[animation]
		if cached ~= nil then
			if cached then
				return cached
			end
		else
			local ok, keyframeSequence = pcall(keyframeSequenceProvider.GetKeyframeSequenceAsync, keyframeSequenceProvider, animation.AnimationId)
			local analysis = false
			if ok then
				local resultType = typeof(keyframeSequence)
				analysis = false
				if resultType == "Instance" then
					local hasCharacterPose = false
					local handSidesByPose = {}
					local hasCustomEvent = false
					for _, keyframe in keyframeSequence:GetChildren() do
						if not keyframe:IsA("Keyframe") then
							continue
						end
						local keyframeName = keyframe.Name
						if keyframeName ~= "Keyframe" and keyframeName ~= "End" then
							hasCustomEvent = true
						end
						for _, descendant in keyframe:GetDescendants() do
							if descendant:IsA("KeyframeMarker") then
								if descendant.Name ~= "End" then
									hasCustomEvent = true
								end
							elseif descendant:IsA("Pose") then
								local poseParent = descendant.Parent
								if poseParent ~= keyframe then
									local handSide = mod_a9.handSides[poseParent.Name]
									if handSide and handSidesByPose[descendant.Name] == nil then
										handSidesByPose[descendant.Name] = handSide
									end
								elseif mod_a9.characterRootPoses[descendant.Name] then
									hasCharacterPose = true
								end
							end
						end
					end
					analysis = {}
					if hasCharacterPose then
						analysis.target = "character"
					else
						analysis.target = "mesh"
					end
					analysis.looped = keyframeSequence.Loop
					analysis.hasEvent = hasCustomEvent
					analysis.hands = handSidesByPose
					keyframeSequence:Destroy()
					analysisCache[animation] = analysis
					return analysis
				end
			end
			analysisCache[animation] = analysis
			if analysis then
				return analysis
			end
		end
		return nil
	end
	local function variantKey(name)
		local withoutRgb = string.gsub(string.lower(name), "rgb", "")
		return (string.gsub(withoutRgb, "[%d%s_]+$", ""))
	end
	M.filterVariants = function(entries, targetName)
		local targetHasRgb = string.find(string.lower(targetName), "rgb", 1, true) ~= nil
		local rgbVariants = {}
		if targetHasRgb then
			for _, entry in entries do
				if string.find(string.lower(entry[1].Name), "rgb", 1, true) then
					rgbVariants[variantKey(entry[1].Name)] = true
				end
			end
		end
		local filtered = {}
		for _, entry in entries do
			local name = entry[1].Name
			if string.find(string.lower(name), "rgb", 1, true) ~= nil then
				if not targetHasRgb then
					continue
				end
			elseif rgbVariants[variantKey(name)] then
				continue
			end
			filtered[#filtered + 1] = entry
		end
		return filtered
	end
	M.groupVariants = function(entries, targetName)
		local groups = {}
		local groupsByKey = {}
		for _, entry in M.filterVariants(entries, targetName) do
			local key = variantKey(entry[1].Name)
			local group = groupsByKey[key]
			if not group then
				group = {}
				groupsByKey[key] = group
				groups[#groups + 1] = group
			end
			group[#group + 1] = entry
		end
		return groups
	end
	return M
end
glory.be = function()
	local mod_a9 = glory.a9()
	local mod_d = glory.d()
	local mod_bb = glory.bb()
	local assetService = mod_d.get("AssetService")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local saberSize = mod_a9.saberSize
	local saberOffset = mod_a9.saberOffset
	local M = {}
	M._template = nil
	local function getTemplate()
		if M._template == nil then
			local ok, template = pcall(assetService.CreateMeshPartAsync, assetService, mod_a9.saberMeshId)
			local result = template
			if not (ok and typeof(result) == "Instance" and result) then
				result = false
			end
			M._template = result
		end
		local template = M._template
		if template then
			return template
		end
		return nil
	end
	M.ignite = function(self)
		local blade = self.saberBlade
		local weld = self.saberWeld
		if not blade or not weld then
			return
		end
		self.saberToken = (self.saberToken or 0) + 1
		local token = self.saberToken
		local fullLength = saberSize.Y
		local baseCenter = saberOffset - fullLength * 0.5
		local startedAt = os.clock()
		task.spawn(function()
			local bladeParent = blade.Parent
			while bladeParent and weld.Parent and self.saberToken == token do
				local progress = (os.clock() - startedAt) / mod_a9.saberIgniteTime
				if 1 <= progress then
					break
				end
				local length = math.max(fullLength * progress, 0.05)
				blade.Size = Vector3.new(saberSize.X, length, saberSize.Z)
				weld.C0 = CFrame.new(0, baseCenter + length * 0.5, 0)
				task.wait()
				bladeParent = blade.Parent
			end
			if not (self.saberToken ~= token or not blade.Parent or not weld.Parent) then
				blade.Size = saberSize
				weld.C0 = CFrame.new(0, saberOffset, 0)
			end
		end)
	end
	M.attach = function(self, color)
		local mesh = self.mesh
		local skinPart = self.skinPart
		local template = getTemplate()
		if not template then
			return
		end
		if self.mesh ~= mesh then
			return
		end
		if not skinPart then
			return
		end
		if not skinPart.Parent then
			return
		end
		local blade = template:Clone()
		blade.Name = "SaberBlade"
		blade.Size = saberSize
		blade.Material = Enum.Material.Neon
		blade.Color = color
		blade.Transparency = 0
		blade.Reflectance = 0
		pcall(function()
			error("LuaIDA: Devirt fail")
		end)
		mod_bb.preparePart(blade)
		blade.CFrame = skinPart.CFrame * CFrame.new(0, saberOffset, 0)
		local weld = Instance.new("Weld")
		weld.Name = "SaberBladeWeld"
		weld.Part0 = skinPart
		weld.Part1 = blade
		weld.C0 = CFrame.new(0, saberOffset, 0)
		weld.Parent = blade
		blade.Parent = skinPart
		self.saberBlade = blade
		self.saberWeld = weld
		if self.tool.Parent == localPlayer.Character then
			M.ignite(self)
		end
	end
	return M
end
glory.bf = function()
	local mod_ba = glory.ba()
	local mod_a9 = glory.a9()
	local mod_a8 = glory.a8()
	local mod_bb = glory.bb()
	local skinModules = mod_a8.skinModules
	local harvested = mod_a8.harvested
	local M = {}
	local function findEquipSound(scriptInstance)
		for _, soundName in mod_a9.equipSoundNames do
			local sound = scriptInstance:FindFirstChild(soundName)
			if sound and sound:IsA("Sound") then
				return sound
			end
		end
		return nil
	end
	M.skinScriptSounds = function(category, skinName)
		local state = 0
		local scriptInstance, equipSound, attackSound
		while true do
			if state == 0 then
				scriptInstance = mod_bb.findExact(mod_ba.skinScripts, skinName)
				if not scriptInstance then
					return nil, nil
				end
				equipSound = nil
				if category == "[Revolver]" then
					equipSound = scriptInstance:FindFirstChild("RevEquip")
				end
				local knifeModules = skinModules["[Knife]"]
				if category ~= "[Knife]" then
					if type(knifeModules) == "table" then
						if equipSound then
							state = 1
						elseif knifeModules[skinName] ~= nil then
							state = 1
						else
							equipSound = findEquipSound(scriptInstance)
							if category == "[Knife]" then
								state = 3
							else
								state = 2
							end
						end
					elseif equipSound then
						state = 1
					else
						equipSound = findEquipSound(scriptInstance)
						if category == "[Knife]" then
							state = 3
						else
							state = 2
						end
					end
				elseif equipSound then
					state = 1
				else
					equipSound = findEquipSound(scriptInstance)
					if category == "[Knife]" then
						state = 3
					else
						state = 2
					end
				end
			elseif state == 1 then
				if category == "[Knife]" then
					state = 3
				else
					state = 2
				end
			elseif state == 2 then
				attackSound = nil
				if equipSound then
					state = 4
				else
					equipSound = nil
					return nil, nil
				end
			elseif state == 3 then
				attackSound = scriptInstance:FindFirstChild("AttackSFX")
				if not attackSound then
					state = 2
				elseif equipSound then
					state = 4
				else
					equipSound = nil
					if attackSound:IsA("Sound") then
						return nil, attackSound
					end
					return nil, nil
				end
			else
				if equipSound:IsA("Sound") then
					if attackSound and attackSound:IsA("Sound") then
						return equipSound, attackSound
					end
				else
					equipSound = nil
					if not attackSound then
						return nil, nil
					end
					if attackSound:IsA("Sound") then
						return nil, attackSound
					end
				end
				return equipSound, nil
			end
		end
	end
	M.playTemplate = function(template, parent)
		if not template then
			return
		end
		if not parent then
			return
		end
		local sound = template:Clone()
		sound.Parent = parent
		sound:Play()
		task.delay(math.max(sound.TimeLength, 3) + 0.5, sound.Destroy, sound)
	end
	M.revert = function(state)
		local sound = state.sound
		local original = state.soundOriginal
		if not sound then
			return
		end
		if not original then
			return
		end
		state.sound = nil
		state.soundOriginal = nil
		state.soundData = nil
		if sound.SoundId ~= original.id then
			sound.SoundId = original.id
		end
		if sound.PlaybackSpeed ~= original.speed then
			sound.PlaybackSpeed = original.speed
		end
		if sound.Volume ~= original.volume then
			sound.Volume = original.volume
		end
		sound:SetAttribute("DefaultSoundId", original.defaultId)
		sound:SetAttribute("DefaultPlaybackSpeed", original.defaultSpeed)
		sound:SetAttribute("SequenceSFX", original.sequence)
		sound:SetAttribute("CurrentSequence", nil)
	end
	M.apply = function(state)
		local handle = state.handle
		local skin = state.skin
		if not handle then
			return
		end
		if not skin then
			return
		end
		local soundFolder = mod_ba.gunShootSounds and mod_ba.gunShootSounds:FindFirstChild(state.tool.Name)
		local soundValue = mod_bb.findNamed(soundFolder, skin)
		local soundData
		if soundValue and soundValue:IsA("StringValue") and soundValue.Value ~= "" then
			local sequence = soundValue:GetAttribute("SequenceSFX")
			soundData = { id = soundValue.Value }
			if type(sequence) ~= "string" or not sequence then
				sequence = nil
			end
			soundData.sequence = sequence
		else
			soundData = harvested.sounds[mod_bb.harvestKey(state.tool.Name, skin)]
		end
		if type(soundData) ~= "table" then
			return
		end
		if type(soundData.id) ~= "string" then
			return
		end
		local shootSound = handle:FindFirstChild("ShootSound")
		if shootSound and shootSound:IsA("Sound") then
			if state.sound ~= shootSound then
				M.revert(state)
				state.sound = shootSound
				state.soundOriginal = {
					id = shootSound.SoundId,
					speed = shootSound.PlaybackSpeed,
					volume = shootSound.Volume,
					defaultId = shootSound:GetAttribute("DefaultSoundId"),
					defaultSpeed = shootSound:GetAttribute("DefaultPlaybackSpeed"),
					sequence = shootSound:GetAttribute("SequenceSFX"),
				}
			end
			local original = state.soundOriginal
			state.soundData = soundData
			shootSound:SetAttribute("DefaultSoundId", original.defaultId or original.id)
			shootSound:SetAttribute("DefaultPlaybackSpeed", original.defaultSpeed or original.speed)
			shootSound:SetAttribute("SequenceSFX", soundData.sequence)
			if shootSound.SoundId ~= soundData.id then
				shootSound.SoundId = soundData.id
			end
			local speed = tonumber(soundData.speed)
			if speed and shootSound.PlaybackSpeed ~= speed then
				shootSound.PlaybackSpeed = speed
			end
			local volume = tonumber(soundData.volume)
			if volume and shootSound.Volume ~= volume then
				shootSound.Volume = volume
			end
		end
	end
	return M
end
glory.bg = function()
	local mod_ba = glory.ba()
	local mod_d = glory.d()
	local mod_a8 = glory.a8()
	local localPlayer = mod_d.get("Players").LocalPlayer
	local reloadCache = mod_a8.reloadCache
	local M = {}
	M.reloadAnimations = function(name)
		local cached = reloadCache[name]
		if cached ~= nil then
			if cached then
				return cached
			end
		else
			local result = false
			if mod_ba.reloadFolder then
				local folder = mod_ba.reloadFolder:FindFirstChild(name)
				if folder then
					local animations = {}
					for _, child in folder:GetChildren() do
						if child:IsA("Animation") then
							animations[#animations + 1] = { child, "both" }
						end
					end
					if 0 < #animations then
						result = animations
					end
				end
			end
			reloadCache[name] = result
			if result then
				return result
			end
		end
		return nil
	end
	M.characterAnimator = function()
		local target = localPlayer.Character
		if target then
			target = target:FindFirstChildOfClass("Humanoid")
			if target then
				return target:FindFirstChildOfClass("Animator")
			end
		end
		return target
	end
	M.meshAnimator = function(mesh)
		local animationController = mesh:FindFirstChildWhichIsA("AnimationController", true)
		if not animationController then
			return nil
		end
		local animator = animationController:FindFirstChildOfClass("Animator")
		if animator then
			return animator
		end
		local newAnimator = Instance.new("Animator")
		newAnimator.Parent = animationController
		return newAnimator
	end
	local function getTrack(owner, animator, animation, priority)
		local cacheByAnimator = owner.trackCache
		local animatorCache = cacheByAnimator[animator]
		if not animatorCache then
			animatorCache = {}
			cacheByAnimator[animator] = animatorCache
		end
		local track = animatorCache[animation]
		if track == nil then
			local ok, result = pcall(animator.LoadAnimation, animator, animation)
			track = result
			if ok then
				if track then
					track.Priority = priority
				else
					track = false
				end
			else
				track = false
			end
			animatorCache[animation] = track
		end
		if track then
			return track
		end
		return nil
	end
	M.play = function(owner, entry, priority)
		local animation = entry[1]
		local target = entry[2]
		local activeTracks = owner.activeTracks
		local characterTrack
		if target ~= "mesh" then
			local animator = M.characterAnimator()
			if animator then
				characterTrack = getTrack(owner, animator, animation, priority)
			else
				characterTrack = animator
			end
			if characterTrack then
				characterTrack:Play(0.1)
				activeTracks[#activeTracks + 1] = characterTrack
			else
				characterTrack = nil
			end
		end
		if target ~= "character" then
			local meshAnimator = owner.meshAnimator
			if meshAnimator and meshAnimator.Parent then
				local meshTrack = getTrack(owner, meshAnimator, animation, priority)
				if meshTrack then
					meshTrack:Play(0.1)
					activeTracks[#activeTracks + 1] = meshTrack
					if not characterTrack then
						return meshTrack
					end
				end
			end
		end
		return characterTrack
	end
	M.pauseEmitters = function(owner, duration)
		local mesh = owner.mesh
		if not mesh then
			return
		end
		local paused = {}
		for _, emitter in mesh:GetDescendants() do
			if emitter:IsA("ParticleEmitter") and emitter.Enabled then
				emitter.Enabled = false
				paused[#paused + 1] = emitter
			end
		end
		task.delay(duration, function()
			for _, emitter in paused do
				if emitter.Parent then
					emitter.Enabled = true
				end
			end
		end)
	end
	M.stopActive = function(owner)
		local activeTracks = owner.activeTracks
		if not activeTracks then
			return
		end
		for index = #activeTracks, 1, -1 do
			local track = activeTracks[index]
			if track.IsPlaying then
				track:Stop(0.15)
			end
			activeTracks[index] = nil
		end
	end
	M.destroy = function(owner, keepAnimator)
		local trackCache = owner.trackCache
		if not trackCache then
			return
		end
		for animator, tracks in trackCache do
			if animator == keepAnimator then
				continue
			end
			for _, track in tracks do
				if track then
					track:Destroy()
				end
			end
			trackCache[animator] = nil
		end
	end
	return M
end
glory.bh = function()
	local mod_a9 = glory.a9()
	local mod_bc = glory.bc()
	local mod_bd = glory.bd()
	local mod_be = glory.be()
	local mod_d = glory.d()
	local mod_bf = glory.bf()
	local mod_bg = glory.bg()
	local mod_bb = glory.bb()
	local localPlayer = mod_d.get("Players").LocalPlayer
	local priorityIdle = mod_a9.priorityIdle
	local priorityEquip = mod_a9.priorityEquip
	local priorityAction = mod_a9.priorityAction
	local attackDebounce = mod_a9.attackDebounce
	local pulloutJoints = mod_a9.pulloutJoints
	local normalizeName = mod_bb.normalizeName
	local play = mod_bg.play
	local analyze = mod_bd.analyze
	local function disconnectIdle(entry)
		local connection = entry.idleConnection
		if connection then
			entry.idleConnection = nil
			connection:Disconnect()
		end
	end
	local function setDelayedBeams(entry, enabled)
		local beams = entry.delayedBeams
		if not beams then
			return
		end
		for _, beam in beams do
			if beam.Enabled ~= enabled then
				beam.Enabled = enabled
			end
		end
	end
	local function playIdle(entry)
		for _, idle in entry.idleList do
			play(entry, idle[1], priorityIdle)
		end
	end
	local function restoreJoint(entry)
		local motor = entry.rightMotor
		local skin = entry.skin
		if motor and skin and entry.tool.Name == "[Knife]" then
			local target = pulloutJoints[normalizeName(skin)]
			if target then
				if not motor.Parent then
					return nil, nil, nil
				end
				local oldC0 = motor.C0
				local oldC1 = motor.C1
				if oldC0 ~= target[1] then
					motor.C0 = target[1]
				end
				if oldC1 ~= target[2] then
					motor.C1 = target[2]
				end
				return motor, oldC0, oldC1
			end
		end
		return nil, nil, nil
	end
	local function restoreMotor(motor, c0, c1)
		if not motor then
			return
		end
		if not motor.Parent then
			return
		end
		if not c0 then
			return
		end
		if not c1 then
			return
		end
		if motor.C0 ~= c0 then
			motor.C0 = c0
		end
		if motor.C1 ~= c1 then
			motor.C1 = c1
		end
	end
	local function animateEquip(entry, token)
		mod_bc.build(entry, token)
		if entry.animToken ~= token then
			return
		end
		if not entry.animReady then
			return
		end
		if entry.tool.Parent ~= localPlayer.Character then
			return
		end
		local firstTrack = nil
		for _, equip in entry.equipList do
			local track = play(entry, equip[math.random(#equip)], priorityEquip)
			if not firstTrack then
				firstTrack = track
			end
		end
		if firstTrack then
			local savedMotor, savedC0, savedC1 = restoreJoint(entry)
			entry.idleConnection = firstTrack.Stopped:Once(function()
				entry.idleConnection = nil
				restoreMotor(savedMotor, savedC0, savedC1)
				if not (entry.animToken ~= token or entry.tool.Parent ~= localPlayer.Character) then
					setDelayedBeams(entry, true)
					playIdle(entry)
				end
			end)
		else
			setDelayedBeams(entry, true)
			playIdle(entry)
		end
	end
	local function startEquip(entry)
		entry.animToken = entry.animToken + 1
		local token = entry.animToken
		disconnectIdle(entry)
		mod_bg.stopActive(entry)
		mod_bc.release(entry)
		setDelayedBeams(entry, false)
		task.spawn(animateEquip, entry, token)
	end
	local function stopEquip(entry)
		setDelayedBeams(entry, false)
		entry.animToken = entry.animToken + 1
		disconnectIdle(entry)
		local animator = mod_bg.characterAnimator()
		local cache
		if animator then
			cache = entry.trackCache and entry.trackCache[animator]
		else
			cache = animator
		end
		local activeTracks = entry.activeTracks
		if activeTracks then
			for index = #activeTracks, 1, -1 do
				local track = activeTracks[index]
				local keep = false
				if cache and track.Priority == priorityEquip and not track.Looped then
					for _, cachedTrack in cache do
						if cachedTrack == track then
							keep = true
							break
						end
					end
				end
				if track.IsPlaying and not keep then
					track:Stop(0.15)
				end
				activeTracks[index] = nil
			end
		end
		mod_bc.release(entry)
		mod_bg.destroy(entry, animator)
	end
	local function prepareAnimation(entry, config, generation)
		local equipVariants = {}
		local idleVariants = {}
		local slashVariants = {}
		local rightPose = nil
		local leftPose = nil
		local function addVariant(list, item, info)
			if info then
				local target = info.target
				if target then
					list[#list + 1] = { item[1], target }
					if target == "character" then
						for handPart, side in info.hands do
							if side == "right" then
								if not rightPose then
									rightPose = handPart
								end
							else
								if not leftPose then
									leftPose = handPart
								end
							end
						end
					end
					return
				end
			end
			local fallback = item[2]
			list[#list + 1] = { item[1], fallback }
			if not (info and fallback == "character") then
				return
			end
			for handPart, side in info.hands do
				if side == "right" then
					if not rightPose then
						rightPose = handPart
					end
				else
					if not leftPose then
						leftPose = handPart
					end
				end
			end
		end
		for _, item in config.equip do
			addVariant(equipVariants, item, analyze(item[1]))
		end
		for _, item in config.idle do
			addVariant(idleVariants, item, analyze(item[1]))
		end
		for _, item in config.slash do
			addVariant(slashVariants, item, analyze(item[1]))
		end
		for _, item in config.plain do
			local info = analyze(item[1])
			if info then
				if info.looped then
					addVariant(idleVariants, item, info)
				else
					addVariant(equipVariants, item, info)
				end
			else
				addVariant(idleVariants, item, info)
			end
		end
		if entry.animGeneration ~= generation then
			return
		end
		if not entry.animConnections then
			return
		end
		local skin = entry.skin
		entry.equipList = mod_bd.groupVariants(equipVariants, skin)
		entry.idleList = mod_bd.groupVariants(idleVariants, skin)
		local filteredSlash = mod_bd.filterVariants(slashVariants, skin)
		entry.slashList = filteredSlash
		entry.rightPose = rightPose
		local tool
		if entry.leftPart then
			if leftPose then
				entry.leftPose = leftPose
				tool = entry.tool
				if 0 < #filteredSlash then
					entry.ignoreAnimation = tool:GetAttribute("IgnoreAnimation")
					entry.ignoreAnimationSet = true
					if entry.ignoreAnimation ~= true then
						tool:SetAttribute("IgnoreAnimation", true)
					end
					local connections = entry.animConnections
					connections[#connections + 1] = tool:GetAttributeChangedSignal("Attacking"):Connect(function()
						local now = os.clock()
						if not (tool:GetAttribute("Attacking") and tool.Parent == localPlayer.Character and attackDebounce <= now - (entry.slashAt or 0)) then
							return
						end
						entry.slashAt = now
						local slashIndex = entry.slashIndex % #filteredSlash + 1
						entry.slashIndex = slashIndex
						play(entry, filteredSlash[slashIndex], priorityAction)
					end)
				end
				entry.animReady = true
				entry.animThread = nil
				if tool.Parent == localPlayer.Character then
					startEquip(entry)
				end
				return
			end
		end
		entry.leftPose = nil
		tool = entry.tool
		if 0 < #filteredSlash then
			entry.ignoreAnimation = tool:GetAttribute("IgnoreAnimation")
			entry.ignoreAnimationSet = true
			if entry.ignoreAnimation ~= true then
				tool:SetAttribute("IgnoreAnimation", true)
			end
			local connections = entry.animConnections
			connections[#connections + 1] = tool:GetAttributeChangedSignal("Attacking"):Connect(function()
				local now = os.clock()
				if not (tool:GetAttribute("Attacking") and tool.Parent == localPlayer.Character and attackDebounce <= now - (entry.slashAt or 0)) then
					return
				end
				entry.slashAt = now
				local slashIndex = entry.slashIndex % #filteredSlash + 1
				entry.slashIndex = slashIndex
				play(entry, filteredSlash[slashIndex], priorityAction)
			end)
		end
		entry.animReady = true
		entry.animThread = nil
		if tool.Parent == localPlayer.Character then
			startEquip(entry)
		end
	end
	return {
		bindReload = function(entry, reloadSource)
			local tool = entry.tool
			if tool.Name ~= "[Double-Barrel SG]" then
				return
			end
			local reloadAnims = mod_bg.reloadAnimations(reloadSource)
			if not reloadAnims then
				return
			end
			local ammo = tool:FindFirstChild("Ammo")
			if not ammo then
				return
			end
			if not ammo:IsA("ValueBase") then
				return
			end
			local ammoValue = ammo.Value
			entry.ammoConnection = ammo.Changed:Connect(function(newValue)
				local oldValue = ammoValue
				ammoValue = newValue
				if type(newValue) ~= "number" or type(oldValue) ~= "number" or not (oldValue < newValue) or tool.Parent ~= localPlayer.Character or not entry.trackCache then
					return
				end
				mod_bg.pauseEmitters(entry, 1)
				for _, anim in reloadAnims do
					play(entry, anim, priorityAction)
				end
			end)
		end,
		releaseReload = function(...)
			table.move(table.pack(...), 1, select("#", ...), 1, {})
			error("LuaIDA: Devirt fail")
		end,
		release = function(entry)
			if not entry.animConnections then
				return
			end
			entry.animToken = entry.animToken + 1
			entry.animGeneration = entry.animGeneration + 1
			local animThread = entry.animThread
			if animThread and animThread ~= coroutine.running() then
				pcall(task.cancel, animThread)
			end
			entry.animThread = nil
			disconnectIdle(entry)
			mod_bb.disconnectAll(entry.animConnections)
			mod_bg.stopActive(entry)
			mod_bc.release(entry)
			mod_bg.destroy(entry)
			local tool = entry.tool
			if entry.ignoreAnimationSet and tool:GetAttribute("IgnoreAnimation") ~= entry.ignoreAnimation then
				tool:SetAttribute("IgnoreAnimation", entry.ignoreAnimation)
			end
			entry.animConnections = nil
			entry.animReady = nil
			entry.activeTracks = nil
			entry.trackCache = nil
			entry.joints = nil
			entry.meshAnimator = nil
			entry.equipList = nil
			entry.idleList = nil
			entry.slashList = nil
			entry.rightPose = nil
			entry.leftPose = nil
			entry.ignoreAnimation = nil
			entry.ignoreAnimationSet = nil
		end,
		bind = function(entry, config)
			local tool = entry.tool
			local resolved = mod_bd.resolve(config, tool.Name)
			local equipSound, attackSound = mod_bf.skinScriptSounds(tool.Name, config)
			entry.animToken = entry.animToken or 0
			entry.animGeneration = (entry.animGeneration or 0) + 1
			entry.animConnections = {}
			entry.activeTracks = {}
			entry.trackCache = {}
			entry.joints = {}
			entry.equipList = {}
			entry.idleList = {}
			entry.slashList = {}
			entry.slashIndex = 0
			entry.meshAnimator = mod_bg.meshAnimator(entry.mesh)
			local connections = entry.animConnections
			connections[1] = tool.Equipped:Connect(function()
				mod_bf.playTemplate(equipSound, entry.handle or entry.meshRoot)
				if entry.saberBlade then
					mod_be.ignite(entry)
				end
				startEquip(entry)
			end)
			connections[2] = tool.Unequipped:Connect(function()
				stopEquip(entry)
			end)
			if attackSound then
				connections[3] = tool:GetAttributeChangedSignal("Attacking"):Connect(function()
					if tool:GetAttribute("Attacking") and tool.Parent == localPlayer.Character then
						local now = os.clock()
						if attackDebounce <= now - (entry.attackSoundAt or 0) then
							entry.attackSoundAt = now
							mod_bf.playTemplate(attackSound, entry.handle or entry.meshRoot)
						end
					end
				end)
			end
			if resolved then
				entry.animThread = task.spawn(prepareAnimation, entry, resolved, entry.animGeneration)
				return
			end
			entry.animReady = true
			if tool.Parent == localPlayer.Character then
				startEquip(entry)
			end
		end,
	}
end
glory.bi = function()
	local mod_ba = glory.ba()
	local mod_a9 = glory.a9()
	local mod_a8 = glory.a8()
	local mod_bb = glory.bb()
	local skinModules = mod_a8.skinModules
	local gunModels = mod_ba.gunModels
	local knives = mod_ba.knives
	local bats = mod_ba.bats
	local meshesFolder = mod_ba.meshesFolder
	local preparePart = mod_bb.preparePart
	local api = {}
	api.previewBase = function(instance)
		if instance:IsA("BasePart") then
			return instance
		end
		if not instance:IsA("Model") then
			return nil
		end
		local primaryPart = instance.PrimaryPart
		if primaryPart then
			return primaryPart
		end
		return (instance:FindFirstChildWhichIsA("BasePart"))
	end
	local previewBase = api.previewBase
	api.textureSource = function(source)
		local cached = source.source
		if cached ~= nil then
			if cached then
				return cached
			end
		else
			local textureID = source.TextureID
			local textureType = typeof(textureID)
			local found = false
			if textureType == "Instance" then
				found = false
				if meshesFolder then
					local meshId = textureID:IsA("MeshPart") and textureID.MeshId
					for _, descendant in meshesFolder:GetDescendants() do
						found = false
						if descendant.Name ~= textureID.Name or descendant.ClassName ~= textureID.ClassName then
							continue
						end
						if not meshId then
							found = descendant
							break
						end
						if descendant.MeshId == meshId then
							found = descendant
							break
						end
					end
				end
			end
			source.source = found
			if found then
				return found
			end
		end
		return nil
	end
	api.build = function(toolName, skinName, entry)
		local cframe = entry.CFrame
		if toolName ~= "[Knife]" then
			if toolName ~= "[Bat]" then
				local model = gunModels:FindFirstChild(toolName)
				if not model then
					return nil
				end
				local clone = model:Clone()
				local basePart = previewBase(clone)
				if not basePart then
					clone:Destroy()
					return nil
				end
				local textureID = entry.TextureID
				if type(textureID) == "string" then
					basePart.TextureID = textureID
				else
					if typeof(textureID) ~= "Instance" then
						clone:Destroy()
						return nil
					end
					if not textureID:IsA("BasePart") then
						clone:Destroy()
						return nil
					end
					local texturePart = textureID:Clone()
					basePart.Transparency = 1
					basePart.CFrame = texturePart.CFrame * cframe:Inverse()
					texturePart.Parent = basePart
				end
				return clone
			end
			local batPart = bats:FindFirstChild(skinName)
			if batPart then
				if not batPart:IsA("BasePart") then
					return nil
				end
				if not batPart:IsA("BasePart") then
					return nil
				end
				local batClone = batPart:Clone()
				local batClone2 = batPart:Clone()
				batClone.CFrame = batClone2.CFrame * cframe:Inverse()
				batClone.Transparency = 1
				batClone2.Parent = batClone
				return batClone
			end
		else
			local knifePart = knives:FindFirstChild(skinName)
			local default = knives:FindFirstChild("Default")
			if default then
				if knifePart then
					if not knifePart:IsA("BasePart") then
						return nil
					end
					if not default:IsA("BasePart") then
						return nil
					end
					local defaultClone = default:Clone()
					local knifeClone = knifePart:Clone()
					defaultClone.CFrame = knifeClone.CFrame * cframe:Inverse()
					defaultClone.Transparency = 1
					knifeClone.Parent = defaultClone
					return defaultClone
				end
			elseif knifePart then
				if not knifePart:IsA("BasePart") then
					return nil
				end
				if not knifePart:IsA("BasePart") then
					return nil
				end
				local knifeClone = knifePart:Clone()
				local knifeClone2 = knifePart:Clone()
				knifeClone.CFrame = knifeClone2.CFrame * cframe:Inverse()
				knifeClone.Transparency = 1
				knifeClone2.Parent = knifeClone
				return knifeClone
			end
		end
		return nil
	end
	api.createGunSkinMesh = function(toolName, skinName)
		if skinModules[toolName] then
			local skinEntry = skinModules[toolName][skinName]
			if skinEntry then
				local template = skinEntry.template
				if not template then
					local preview = skinEntry.Preview
					if preview then
						if preview.Parent then
							template = preview:Clone()
						else
							template = api.build(toolName, skinName, skinEntry)
						end
					else
						template = api.build(toolName, skinName, skinEntry)
					end
					if template then
						skinEntry.template = template
						local clone = template:Clone()
						local basePart = previewBase(clone)
						if not basePart then
							clone:Destroy()
							return nil
						end
						for _, child in basePart:GetChildren() do
							if not child:IsA("BasePart") then
								continue
							end
							local weldConstraint = Instance.new("WeldConstraint")
							weldConstraint.Part0 = basePart
							weldConstraint.Part1 = child
							weldConstraint.Parent = child
						end
						return clone
					end
					return nil
				end
				local clone = template:Clone()
				local basePart = previewBase(clone)
				if not basePart then
					clone:Destroy()
					return nil
				end
				for _, child in basePart:GetChildren() do
					if not child:IsA("BasePart") then
						continue
					end
					local weldConstraint = Instance.new("WeldConstraint")
					weldConstraint.Part0 = basePart
					weldConstraint.Part1 = child
					weldConstraint.Parent = child
				end
				return clone
			end
		end
		return nil
	end
	api.buildMesh = function()
		error("LuaIDA: Devirt fail")
	end
	api.isValid = function()
		error("LuaIDA: Devirt fail")
	end
	return api
end
glory.bj = function()
	local mod_ba = glory.ba()
	local mod_a9 = glory.a9()
	local mod_bd = glory.bd()
	local mod_a8 = glory.a8()
	local mod_bi = glory.bi()
	local mod_bb = glory.bb()
	local skinModules = mod_a8.skinModules
	local rigCache = mod_a8.rigCache
	local weaponKey = mod_bd.weaponKey
	local assetNumber = mod_bb.assetNumber
	local prepareParts = mod_bb.prepareParts
	return {
		findTemplate = function()
			error("LuaIDA: Devirt fail")
		end,
		attach = function()
			error("LuaIDA: Devirt fail")
		end,
		findSkinPart = function()
			error("LuaIDA: Devirt fail")
		end,
		createLeftPiece = function()
			error("LuaIDA: Devirt fail")
		end,
		attachLeftPiece = function()
			error("LuaIDA: Devirt fail")
		end,
	}
end
glory.bk = function()
	error("LuaIDA: Devirt fail")
end
glory.bl = function()
	local mod_bk = glory.bk()
	local mod_ba = glory.ba()
	local mod_a9 = glory.a9()
	local mod_bc = glory.bc()
	local mod_bj = glory.bj()
	local mod_d = glory.d()
	local mod_bf = glory.bf()
	local mod_a8 = glory.a8()
	local mod_bb = glory.bb()
	local players = mod_d.get("Players")
	local localPlayer = players.LocalPlayer
	local toolStates = mod_a8.toolStates
	local harvested = mod_a8.harvested
	local harvestScans = mod_a8.harvestScans
	local harvestKey = mod_bb.harvestKey
	local packCFrame = mod_bb.packCFrame
	local handSides = mod_a9.handSides
	local function refreshSkin(key, attachLeft, applySkin)
		for tool, state in toolStates do
			if not (state.skin and harvestKey(tool.Name, state.skin) == key) then
				continue
			end
			if applySkin then
				mod_bf.apply(state)
			end
			if not attachLeft then
				continue
			end
			if not (state.leftPart or not state.meshRoot or not mod_bb.hasJointSide(tool.Name, state.skin, "left")) then
				local leftPiece, leftLink = mod_bj.createLeftPiece(state, tool.Name, state.skin, true)
				mod_bj.attachLeftPiece(state, leftPiece, leftLink)
			end
			if state.animConnections and tool.Parent == localPlayer.Character then
				mod_bc.release(state)
				task.spawn(mod_bc.build, state, state.animToken)
			end
		end
	end
	local function resolveLink(target)
		if target then
			error("LuaIDA: Devirt fail")
		end
		return nil
	end
	local function collectJoint(joints, motor, character, tool, meshRoot)
		local part0 = motor.Part0
		local part1 = motor.Part1
		if not part0 then
			return joints, false
		end
		if not part1 then
			return joints, false
		end
		if part0.Parent ~= character then
			return joints, false
		end
		if not part1:IsDescendantOf(tool) then
			return joints, false
		end
		local side = handSides[part0.Name]
		if not side then
			return joints, false
		end
		if not joints then
			joints = {}
		end
		if joints[part1.Name] then
			return joints, false
		end
		local link = resolveLink(meshRoot)
		local name = part1.Name
		local entry = { side = side, c0 = packCFrame(motor.C0), c1 = packCFrame(motor.C1) }
		if link then
			local packedLink = packCFrame(link)
			if packedLink then
				entry.link = packedLink
				joints[name] = entry
				return joints, true
			end
		end
		entry.link = nil
		joints[name] = entry
		return joints, true
	end
	local function scanTool(tool, character)
		local handle = tool:FindFirstChild("Handle")
		if not handle then
			return
		end
		local skinName = handle:GetAttribute("SkinName")
		if type(skinName) ~= "string" then
			return
		end
		if skinName == "" then
			return
		end
		local key = harvestKey(tool.Name, skinName)
		if harvested.joints[key] and harvested.sounds[key] then
			return
		end
		local scans = harvestScans[key] or 0
		if mod_a9.maxHarvestScans <= scans then
			return
		end
		harvestScans[key] = scans + 1
		local meshRoot = tool:FindFirstChild("Default")
		if meshRoot then
			meshRoot = meshRoot:FindFirstChild("Mesh")
			if meshRoot and not meshRoot:IsA("BasePart") then
				meshRoot = mod_bb.findRoot(meshRoot)
			end
		end
		local joints = harvested.joints[key]
		local found = false
		for _, descendant in tool:GetDescendants() do
			if not descendant:IsA("Motor6D") then
				continue
			end
			local newJoints, collected = collectJoint(joints, descendant, character, tool, meshRoot)
			joints = newJoints
			if not found then
				found = collected
			end
		end
		for sideName in handSides do
			local sidePart = character:FindFirstChild(sideName)
			if not sidePart then
				continue
			end
			for _, child in sidePart:GetChildren() do
				if not child:IsA("Motor6D") then
					continue
				end
				local newJoints, collected = collectJoint(joints, child, character, tool, meshRoot)
				joints = newJoints
				if not found then
					found = collected
				end
			end
		end
		if found then
			harvested.joints[key] = joints
		end
		local shootSound = handle:FindFirstChild("ShootSound")
		local hasSound = false
		if not harvested.sounds[key] then
			if shootSound and shootSound:IsA("Sound") then
				local defaultSoundId = shootSound:GetAttribute("DefaultSoundId")
				local sequenceSfx = shootSound:GetAttribute("SequenceSFX")
				if defaultSoundId ~= nil and shootSound.SoundId ~= "" then
					if shootSound.SoundId == defaultSoundId and sequenceSfx == nil then
						if not (tool.Name ~= "[Knife]" or harvested.grips[key]) then
							harvested.grips[key] = packCFrame(tool.Grip)
							for otherTool, otherState in toolStates do
								if otherState.skin and harvestKey(otherTool.Name, otherState.skin) == key then
									mod_bk.grip(otherState)
								end
							end
						end
						if found then
							refreshSkin(key, found, false)
						end
						return
					end
					harvested.sounds[key] = {
						id = shootSound.SoundId,
						speed = shootSound.PlaybackSpeed,
						volume = shootSound.Volume,
						sequence = sequenceSfx,
					}
					hasSound = true
				end
			end
		end
		if not (tool.Name ~= "[Knife]" or harvested.grips[key]) then
			harvested.grips[key] = packCFrame(tool.Grip)
			for otherTool, otherState in toolStates do
				if otherState.skin and harvestKey(otherTool.Name, otherState.skin) == key then
					mod_bk.grip(otherState)
				end
			end
		end
		if found then
			refreshSkin(key, found, hasSound)
			return
		end
		if hasSound then
			refreshSkin(key, found, hasSound)
		end
	end
	return {
		scan = function()
			for _, player in players:GetPlayers() do
				if player == localPlayer then
					continue
				end
				local character = player.Character
				if not character then
					continue
				end
				for _, child in character:GetChildren() do
					if child:IsA("Tool") and mod_ba.trackableCategories[child.Name] then
						scanTool(child, character)
					end
				end
			end
		end,
	}
end
glory.bm = function()
	local mod_a9 = glory.a9()
	local mod_d = glory.d()
	local mod_a8 = glory.a8()
	local mod_bb = glory.bb()
	local httpService = mod_d.get("HttpService")
	local skinModules = mod_a8.skinModules
	local selected = mod_a8.selected
	local entryLookup = mod_a8.entryLookup
	local decode = mod_bb.decode
	return {
		writeSkins = function()
			local skinsValue = mod_a8.skinsValue
			local serverSkinsJson = mod_a8.serverSkinsJson
			if not skinsValue then
				return
			end
			if not serverSkinsJson then
				return
			end
			if mod_a8.unlocksAll() then
				local decoded = decode(serverSkinsJson)
				if decoded then
					for category, entries in skinModules do
						if not (type(category) == "string" and type(entries) == "table" and not mod_a9.unlockExcludedCategories[category]) then
							continue
						end
						local categoryData = decoded[category]
						if type(categoryData) ~= "table" then
							categoryData = {}
							decoded[category] = categoryData
						end
						for entryId in entries do
							if not (type(entryId) ~= "string" or not ((tonumber(categoryData[entryId]) or 0) < 1)) then
								categoryData[entryId] = 1
							end
						end
					end
					serverSkinsJson = httpService:JSONEncode(decoded)
				end
			end
			mod_a8.writtenSkinsJson = serverSkinsJson
			if skinsValue.Value ~= serverSkinsJson then
				skinsValue.Value = serverSkinsJson
			end
		end,
		writeEquip = function()
			local equipValue = mod_a8.equipValue
			local serverEquipJson = mod_a8.serverEquipJson
			if not equipValue then
				return
			end
			if not serverEquipJson then
				return
			end
			if next(selected) then
				local decodedEquip = decode(serverEquipJson) or {}
				for slot, value in selected do
					decodedEquip[slot] = value
				end
				serverEquipJson = httpService:JSONEncode(decodedEquip)
			end
			mod_a8.writtenEquipJson = serverEquipJson
			if equipValue.Value ~= serverEquipJson then
				equipValue.Value = serverEquipJson
			end
		end,
		refreshGui = function(entryId)
			local entriesContainer = mod_a8.entriesContainer
			if not entriesContainer then
				return
			end
			local selectedValue = selected[entryId]
			if not selectedValue then
				local serverEquip = decode(mod_a8.serverEquipJson)
				if serverEquip then
					selectedValue = serverEquip[entryId]
					if selectedValue then
						for _, child in entriesContainer:GetChildren() do
							local entry = entryLookup[child.Name]
							if not (entry and entry[1] == entryId) then
								continue
							end
							local preview = child:FindFirstChild("Preview")
							if not preview then
								continue
							end
							local equipped = preview:FindFirstChild("Equipped")
							if equipped then
								local isEquipped = entry[2] == selectedValue
								if equipped.Visible ~= isEquipped then
									equipped.Visible = isEquipped
								end
							end
						end
						return
					end
				end
				selectedValue = nil
			end
			for _, child in entriesContainer:GetChildren() do
				local entry = entryLookup[child.Name]
				if not (entry and entry[1] == entryId) then
					continue
				end
				local preview = child:FindFirstChild("Preview")
				if not preview then
					continue
				end
				local equipped = preview:FindFirstChild("Equipped")
				if equipped then
					local isEquipped = entry[2] == selectedValue
					if equipped.Visible ~= isEquipped then
						equipped.Visible = isEquipped
					end
				end
			end
		end,
	}
end
glory.bn = function()
	error("LuaIDA: Devirt fail")
end
glory.bo = function()
	local mod_bk = glory.bk()
	local mod_ba = glory.ba()
	local mod_bm = glory.bm()
	local mod_a8 = glory.a8()
	local mod_bi = glory.bi()
	local mod_J = glory.J()
	local selected = mod_a8.selected
	local toolStates = mod_a8.toolStates
	local pendingSkins = mod_a8.pendingSkins
	local api = {}
	api.setSkin = function(toolName, skinName)
		if not mod_bi.isValid(toolName, skinName) then
			return false
		end
		selected[toolName] = skinName
		if mod_a8.enabled then
			for tool, state in toolStates do
				if tool.Name == toolName then
					state.failed = nil
					mod_bk.apply(state, skinName)
				end
			end
		end
		mod_bm.writeEquip()
		mod_bm.refreshGui(toolName)
		return true
	end
	api.clearSkin = function(toolName)
		if selected[toolName] == nil then
			return
		end
		selected[toolName] = nil
		for tool, state in toolStates do
			if tool.Name == toolName then
				state.failed = nil
				mod_bk.revert(state)
			end
		end
		mod_bm.writeEquip()
		mod_bm.refreshGui(toolName)
	end
	api.setEnabled = function(enabled)
		local isEnabled = enabled == true
		if mod_a8.enabled == (enabled == true) then
			return
		end
		mod_a8.enabled = isEnabled
		for tool, state in toolStates do
			local skinName = selected[tool.Name]
			if enabled == true and skinName then
				state.failed = nil
				mod_bk.apply(state, skinName)
			elseif not (enabled == true or not state.mesh) then
				mod_bk.revert(state)
			end
		end
	end
	local function resolveRegisteredName(moduleId, requestedName)
		local registry = mod_a8.skinModules[moduleId]
		if type(requestedName) == "string" then
			if type(registry) ~= "table" then
				return requestedName
			end
			if registry[requestedName] ~= nil then
				return requestedName
			end
			local lowerName = string.lower(requestedName)
			for registeredName in registry do
				if not (type(registeredName) ~= "string" or string.lower(registeredName) ~= lowerName) then
					return registeredName
				end
			end
		end
		return requestedName
	end
	api.flushRegistry = function()
		mod_a8.registryScheduled = false
		if not mod_a8.alive then
			return
		end
		for moduleId, requestedName in pendingSkins do
			local resolvedName = resolveRegisteredName(moduleId, requestedName)
			if mod_bi.isValid(moduleId, resolvedName) then
				pendingSkins[moduleId] = nil
				api.setSkin(moduleId, resolvedName)
			end
		end
		mod_bm.writeSkins()
	end
	local function resolveCategory(name)
		local categories = mod_ba.trackableCategories
		if not categories[name] then
			if mod_a8.skinModules[name] then
				return name
			end
			for category in categories do
				if mod_J.matches(category, name) then
					return category
				end
			end
			for category in mod_a8.skinModules do
				if mod_J.matches(category, name) then
					return category
				end
			end
		end
		return name
	end
	api.syncConfig = function()
		local config = mod_a8.config()
		api.setEnabled(config ~= nil and config.Enabled == true)
		if config then
			config = config.Skins
		end
		if type(config) ~= "table" then
			return
		end
		local configuredSkins = mod_a8.configuredSkins
		local changed = false
		for rawCategory, skinName in config do
			local category = resolveCategory(rawCategory)
			if configuredSkins[category] ~= skinName then
				configuredSkins[category] = skinName
				pendingSkins[category] = skinName
				changed = true
			end
		end
		if changed and not mod_a8.registryScheduled then
			mod_a8.registryScheduled = true
			task.defer(api.flushRegistry)
		end
	end
	return api
end
glory.bp = function()
	local mod_ba = glory.ba()
	local mod_bo = glory.bo()
	local mod_a8 = glory.a8()
	local mod_bi = glory.bi()
	local mod_bb = glory.bb()
	local skinModules = mod_a8.skinModules
	local entryLookup = mod_a8.entryLookup
	local selected = mod_a8.selected
	local guiConnections = mod_a8.guiConnections
	local previewBase = mod_bi.previewBase
	local api = {}
	local function buildEntryInfo(entry)
		local category, name = string.match(entry.Name, "^(%[[^%]]+%])(.+)$")
		if not category then
			return nil, nil, nil
		end
		local preview = entry:FindFirstChild("Preview")
		if not preview then
			return nil, nil, nil
		end
		local frame = preview:FindFirstChild("Frame")
		if not frame then
			return nil, nil, nil
		end
		local viewportFrame = frame:FindFirstChildWhichIsA("ViewportFrame")
		if not viewportFrame then
			return nil, nil, nil
		end
		local model = viewportFrame:FindFirstChildWhichIsA("Model")
		if not model then
			return nil, nil, nil
		end
		local previewPart = model:GetChildren()[1]
		if not previewPart then
			return nil, nil, nil
		end
		local previewModel = previewBase(previewPart)
		if not previewModel then
			return nil, nil, nil
		end
		local counterpart
		if category ~= "[Knife]" then
			counterpart = mod_ba.gunModels:FindFirstChild(category)
			if counterpart then
				if category ~= "[Bat]" then
					counterpart = previewBase(counterpart)
				else
					counterpart = false
				end
			end
		else
			counterpart = mod_ba.knives:FindFirstChild("Default")
			if counterpart then
				if category ~= "[Bat]" then
					counterpart = previewBase(counterpart)
				else
					counterpart = false
				end
			else
				counterpart = mod_ba.gunModels:FindFirstChild(category)
				if counterpart then
					if category ~= "[Bat]" then
						counterpart = previewBase(counterpart)
					else
						counterpart = false
					end
				end
			end
		end
		local chosenPart
		for _, child in previewModel:GetChildren() do
			if child:IsA("BasePart") then
				if counterpart then
					local matchingChild = counterpart:FindFirstChild(child.Name)
					if matchingChild then
						if not matchingChild:IsA("BasePart") then
							chosenPart = child
							break
						end
						continue
					end
				end
				chosenPart = child
				break
			end
		end
		local info = { Preview = previewPart }
		if chosenPart then
			info.CFrame = previewModel.CFrame:ToObjectSpace(chosenPart.CFrame)
			if not info.CFrame then
				info.CFrame = CFrame.identity
			end
		else
			info.CFrame = CFrame.identity
		end
		if not chosenPart then
			if previewModel:IsA("MeshPart") then
				local textureID = previewModel.TextureID
				if textureID then
					info.TextureID = textureID
					return category, name, info
				end
			end
			chosenPart = nil
		end
		info.TextureID = chosenPart
		return category, name, info
	end
	api.registerEntry = function(entry)
		local category, name, info = buildEntryInfo(entry)
		if not category then
			return
		end
		if not name then
			return
		end
		local categoryEntries = skinModules[category]
		if not categoryEntries then
			categoryEntries = {}
			skinModules[category] = categoryEntries
		end
		local existing = categoryEntries[name]
		if existing then
			existing.Preview = info.Preview
		else
			categoryEntries[name] = info
		end
		entryLookup[entry.Name] = { category, name }
		if not mod_a8.registryScheduled then
			mod_a8.registryScheduled = true
			task.defer(mod_bo.flushRegistry)
		end
	end
	local function updateLockVisibility(lockImage)
		if lockImage.Visible and mod_a8.unlocksAll() then
			lockImage.Visible = false
		end
	end
	local function bindLockImage(lockImage)
		if lockImage.Name ~= "LockImageLabel" then
			return false
		end
		if not lockImage:IsA("GuiObject") then
			return false
		end
		updateLockVisibility(lockImage)
		guiConnections[#guiConnections + 1] = lockImage:GetPropertyChangedSignal("Visible"):Connect(function()
			updateLockVisibility(lockImage)
		end)
		return true
	end
	local function watchForLockImage(container)
		local lockImage = container:FindFirstChild("LockImageLabel")
		if lockImage and bindLockImage(lockImage) then
			return
		end
		local connection
		connection = container.ChildAdded:Connect(function(child)
			if bindLockImage(child) then
				connection:Disconnect()
			end
		end)
		guiConnections[#guiConnections + 1] = connection
	end
	api.bindEntry = function(entry)
		api.registerEntry(entry)
		local lookup = entryLookup[entry.Name]
		if not lookup then
			return
		end
		local preview = entry:FindFirstChild("Preview")
		if mod_a8.unlocksAll() and preview then
			watchForLockImage(preview)
		end
		local button = entry:FindFirstChild("Button")
		if not button then
			return
		end
		local category = lookup[1]
		local name = lookup[2]
		guiConnections[#guiConnections + 1] = button.Activated:Connect(function()
			if selected[category] == name then
				mod_bo.clearSkin(category)
			else
				mod_bo.setSkin(category, name)
			end
		end)
	end
	api.registerData = function(data)
		for category, entries in data do
			if not (type(category) == "string" and type(entries) == "table") then
				continue
			end
			local categoryEntries = skinModules[category]
			if not categoryEntries then
				categoryEntries = {}
				skinModules[category] = categoryEntries
			end
			for name, entryData in entries do
				if type(name) ~= "string" or type(entryData) ~= "table" or categoryEntries[name] then
					continue
				end
				local textureID = entryData.TextureID
				local resolvedTexture
				if type(textureID) ~= "table" then
					resolvedTexture = textureID
				else
					resolvedTexture = rawget(textureID, "instance")
					if resolvedTexture == nil then
						continue
					end
				end
				local info = {}
				if typeof(entryData.CFrame) == "CFrame" then
					local cframe = entryData.CFrame
					if cframe then
						info.CFrame = cframe
						info.TextureID = resolvedTexture
						categoryEntries[name] = info
						continue
					end
				end
				info.CFrame = CFrame.identity
				info.TextureID = resolvedTexture
				categoryEntries[name] = info
			end
		end
		mod_bo.flushRegistry()
	end
	api.disconnectGui = function()
		mod_bb.disconnectAll(guiConnections)
	end
	return api
end
glory.bq = function()
	local mod_ba = glory.ba()
	local mod_a9 = glory.a9()
	local proxy = {}
	local function wrap(instance)
		return setmetatable({ instance = instance }, proxy)
	end
	proxy.__index = function(self, key)
		local instance = rawget(self, "instance")
		if instance then
			instance = instance:FindFirstChild(key)
		end
		return wrap(instance)
	end
	return {
		fetch = function()
			local ok, body = pcall(game.HttpGet, game, mod_a9.skinDataUrl)
			if ok and type(body) == "string" and body ~= "" then
				local chunk = loadstring(body)
				if not chunk then
					return nil
				end
				setfenv(chunk, setmetatable({ script = wrap(mod_ba.skinModulesFolder) }, { __index = getfenv(chunk) }))
				local success, result = pcall(chunk)
				if success and type(result) == "table" and result then
					return result
				end
			end
			return nil
		end,
	}
end
glory.br = function()
	local mod_bk = glory.bk()
	local mod_ba = glory.ba()
	local mod_a9 = glory.a9()
	local mod_a8 = glory.a8()
	local mod_bb = glory.bb()
	local toolStates = mod_a8.toolStates
	local containerConnections = mod_a8.containerConnections
	local selected = mod_a8.selected
	local api = {}
	api.untrack = function(tool)
		local state = toolStates[tool]
		if not state then
			return
		end
		toolStates[tool] = nil
		state.ancestryConnection:Disconnect()
		mod_bk.discard(state)
	end
	api.track = function(tool)
		if toolStates[tool] then
			return
		end
		if not tool:IsA("Tool") then
			return
		end
		local name = tool.Name
		if mod_a9.nonToolCategories[name] then
			return
		end
		if not mod_ba.trackableCategories[name] then
			return
		end
		local state = { tool = tool }
		toolStates[tool] = state
		state.ancestryConnection = tool.AncestryChanged:Connect(function()
			if not tool:IsDescendantOf(game) then
				api.untrack(tool)
			end
		end)
		local skinName = selected[name]
		if mod_a8.enabled and skinName then
			mod_bk.apply(state, skinName)
		end
	end
	api.watchContainer = function(container)
		if containerConnections[container] then
			return
		end
		local connections = {}
		containerConnections[container] = connections
		for _, child in container:GetChildren() do
			api.track(child)
		end
		connections[1] = container.ChildAdded:Connect(api.track)
		connections[2] = container.AncestryChanged:Connect(function()
			if not container:IsDescendantOf(game) then
				mod_bb.disconnectAll(connections)
				containerConnections[container] = nil
			end
		end)
	end
	api.onPlayerChild = function(child)
		if child:IsA("Backpack") then
			api.watchContainer(child)
		end
	end
	return api
end
glory.bs = function()
	local mod_bk = glory.bk()
	local mod_a9 = glory.a9()
	local mod_bl = glory.bl()
	local mod_bm = glory.bm()
	local mod_bn = glory.bn()
	local mod_bp = glory.bp()
	local mod_bo = glory.bo()
	local mod_d = glory.d()
	local mod_bq = glory.bq()
	local mod_a8 = glory.a8()
	local mod_br = glory.br()
	local mod_bb = glory.bb()
	local localPlayer = mod_d.get("Players").LocalPlayer
	local globalConnections = mod_a8.globalConnections
	local disconnectAll = mod_bb.disconnectAll
	local api = {}
	api._threads = {}
	local function bindServerData()
		local dataFolder = localPlayer:WaitForChild("DataFolder")
		local information = dataFolder:WaitForChild("Information")
		local skins = dataFolder:WaitForChild("Skins")
		local equipSkins = information:WaitForChild("EquipSkins")
		mod_a8.skinsValue = skins
		mod_a8.equipValue = equipSkins
		mod_a8.serverSkinsJson = skins.Value
		mod_a8.serverEquipJson = equipSkins.Value
		globalConnections[#globalConnections + 1] = skins.Changed:Connect(function(newValue)
			if newValue ~= mod_a8.writtenSkinsJson then
				mod_a8.serverSkinsJson = newValue
				mod_bm.writeSkins()
			end
		end)
		globalConnections[#globalConnections + 1] = equipSkins.Changed:Connect(function(newValue)
			if newValue ~= mod_a8.writtenEquipJson then
				mod_a8.serverEquipJson = newValue
				mod_bm.writeEquip()
			end
		end)
		mod_bm.writeSkins()
		mod_bm.writeEquip()
	end
	local function watchGuiEntries()
		local playerGui = localPlayer:WaitForChild("PlayerGui")
		while mod_a8.alive and playerGui:IsDescendantOf(game) do
			local entries = playerGui:WaitForChild("MainScreenGui"):WaitForChild("WeaponSkinsGUI"):WaitForChild("Body"):WaitForChild("Wrapper"):WaitForChild("SkinView"):WaitForChild("Frame"):WaitForChild("Skins"):WaitForChild("Contents"):WaitForChild("Entries")
			if entries:IsDescendantOf(game) then
				mod_a8.entriesContainer = entries
				for _, entry in entries:GetChildren() do
					mod_bp.bindEntry(entry)
				end
				mod_a8.guiConnections[#mod_a8.guiConnections + 1] = entries.ChildAdded:Connect(mod_bp.bindEntry)
				for toolName in mod_a8.selected do
					mod_bm.refreshGui(toolName)
				end
				while entries:IsDescendantOf(game) do
					entries.AncestryChanged:Wait()
				end
				disconnectAll(mod_a8.guiConnections)
				mod_a8.entriesContainer = nil
			else
				task.wait()
			end
		end
	end
	local function fetchSkinData()
		local running = mod_a8.alive
		while running do
			local data = mod_bq.fetch()
			if data then
				mod_bp.registerData(data)
				return
			end
			task.wait(mod_a9.skinDataRetry)
			running = mod_a8.alive
		end
	end
	local function reassertLoop()
		local running = mod_a8.alive
		while running do
			task.wait(mod_a9.reassertInterval)
			mod_bo.syncConfig()
			mod_bn.run()
			running = mod_a8.alive
		end
	end
	local function harvestLoop()
		local running = mod_a8.alive
		while running do
			task.wait(mod_a9.harvestInterval)
			mod_bl.scan()
			running = mod_a8.alive
		end
	end
	api.destroy = function()
		if not mod_a8.alive then
			return
		end
		mod_a8.alive = false
		local currentThread = coroutine.running()
		for _, thread in api._threads do
			if thread ~= currentThread then
				pcall(task.cancel, thread)
			end
		end
		table.clear(api._threads)
		disconnectAll(globalConnections)
		disconnectAll(mod_a8.guiConnections)
		for container, connections in mod_a8.containerConnections do
			disconnectAll(connections)
			mod_a8.containerConnections[container] = nil
		end
		for tool, state in mod_a8.toolStates do
			mod_bk.revert(state)
			state.ancestryConnection:Disconnect()
			mod_a8.toolStates[tool] = nil
		end
		local skinsValue = mod_a8.skinsValue
		local serverSkinsJson = mod_a8.serverSkinsJson
		local equipValue = mod_a8.equipValue
		local serverEquipJson = mod_a8.serverEquipJson
		if skinsValue and serverSkinsJson and skinsValue.Value ~= serverSkinsJson then
			skinsValue.Value = serverSkinsJson
		end
		if equipValue and serverEquipJson and equipValue.Value ~= serverEquipJson then
			equipValue.Value = serverEquipJson
		end
		mod_a8.entriesContainer = nil
		mod_a8.enabled = false
		table.clear(mod_a8.selected)
		table.clear(mod_a8.reloadCache)
		table.clear(mod_a8.profileCache)
		table.clear(mod_a8.rolesCache)
		table.clear(mod_a8.analysisCache)
		table.clear(mod_a8.rigCache)
		table.clear(mod_a8.harvestScans)
		table.clear(mod_a8.configuredSkins)
		for key, instance in mod_a8.animationInstances do
			instance:Destroy()
			mod_a8.animationInstances[key] = nil
		end
		for _, categoryEntries in mod_a8.skinModules do
			for _, entry in categoryEntries do
				if entry.template then
					entry.template:Destroy()
					entry.template = nil
				end
			end
		end
		table.clear(mod_a8.skinModules)
		table.clear(mod_a8.pendingSkins)
	end
	api.start = function(maid)
		mod_a8.alive = true
		mod_bo.syncConfig()
		globalConnections[#globalConnections + 1] = localPlayer.CharacterAdded:Connect(mod_br.watchContainer)
		globalConnections[#globalConnections + 1] = localPlayer.ChildAdded:Connect(mod_br.onPlayerChild)
		if localPlayer.Character then
			mod_br.watchContainer(localPlayer.Character)
		end
		local backpack = localPlayer:FindFirstChildOfClass("Backpack")
		if backpack then
			mod_br.watchContainer(backpack)
		end
		local threads = api._threads
		for _, threadFunction in { bindServerData, watchGuiEntries, fetchSkinData, reassertLoop, harvestLoop } do
			threads[#threads + 1] = task.spawn(threadFunction)
		end
		maid:GiveTask(api.destroy)
	end
	return api
end
glory.bu = function()
	local mod_az = glory.az()
	local mod_d = glory.d()
	local httpService = mod_d.get("HttpService")
	local lighting = mod_d.get("Lighting")
	local players = mod_d.get("Players")
	local replicatedStorage = mod_d.get("ReplicatedStorage")
	local workspaceService = mod_d.get("Workspace")
	local localPlayer = players.LocalPlayer
	local getEnvironment = getrenv
	local newCFrame = CFrame.new
	local newVector = Vector3.new
	local dhGreen = Color3.new(0, 1, 0)
	local deadState = Enum.HumanoidStateType.Dead
	local defaultOffset = newCFrame(-1, 0.4, 0)
	local weapons = {}
	weapons.Revolver = { mode = "Single", offset = defaultOffset, gatePad = 0 }
	weapons.Deagle = { mode = "Single", offset = defaultOffset, gatePad = 0 }
	weapons.Glock = { mode = "Single", offset = newCFrame(0.6, 0.25, 0), gatePad = 0 }
	weapons.Silencer = { mode = "Single", offset = newCFrame(0, 0.4, 1.3), gatePad = 0 }
	weapons.Rifle = { mode = "Single", offset = newCFrame(0, 0.25, 2.5), gatePad = 0, aimDistance = 50 }
	weapons.Flintlock = { mode = "Flintlock", offset = newCFrame(0, 0.382, -1.568), gatePad = 0 }
	weapons.AK47 = { mode = "Auto", offset = newCFrame(-0.1, 0.5, -2.5), gatePad = 0, releaseEach = true }
	weapons.AR = { mode = "Auto", offset = newCFrame(2, 0.35, 0), gatePad = 0, releaseEach = true }
	weapons.SMG = { mode = "Auto", offset = newCFrame(0, 1, 0.5), gatePad = 0, releaseEach = true }
	weapons.P90 = { mode = "Auto", offset = newCFrame(0, 0.2, -1.7), gatePad = 0, releaseEach = true }
	weapons.DrumGun = { mode = "Auto", offset = newCFrame(0, 0.4, 2.4), gatePad = 0, releaseEach = true }
	weapons.LMG = { mode = "Auto", offset = newCFrame(0, 0.7, -3.8), gatePad = 0, releaseEach = true }
	weapons.SilencerAR = { mode = "Auto", offset = newCFrame(2.5, 0.35, 0), gatePad = 0, releaseEach = true }
	weapons.AUG = { mode = "Burst", offset = newCFrame(-0.1, 0.4, 1.8), gatePad = 0 }
	weapons.Shotgun = { mode = "Shotgun", offset = newCFrame(0, 0.25, 2.5), gatePad = 0, spread = "standard" }
	weapons.TacticalShotgun = { mode = "Shotgun", offset = newCFrame(0, 0.25, -2.5), gatePad = 0, spread = "tactical" }
	weapons["Double-Barrel SG"] = { mode = "Shotgun", offset = newCFrame(0, 0.35, -2.2), gatePad = 0, spread = "standard" }
	weapons["Drum-Shotgun"] = {
		mode = "AutoShotgun",
		offset = newCFrame(-0.1, 0.5, -2.5),
		gatePad = 0,
		spread = "drum",
	}
	local api = {}
	api.modifier = { X = 1, Y = 1, Z = 1 }
	api.beamColor = Color3.new(1, 0.545098, 0.14902)
	api._offsets = table.create(5)
	api._dhButton = nil
	api._equipJson = nil
	api._equip = nil
	local modifier = api.modifier
	api.skinFor = function(weaponName)
		local dataFolder = localPlayer:FindFirstChild("DataFolder")
		if dataFolder then
			local information = dataFolder:FindFirstChild("Information")
			if information then
				local equipSkins = information:FindFirstChild("EquipSkins")
				if equipSkins then
					if equipSkins:IsA("StringValue") then
						if api._equipJson ~= equipSkins.Value then
							local ok, decoded = pcall(httpService.JSONDecode, httpService, equipSkins.Value)
							local equip = decoded
							api._equipJson = equipSkins.Value
							if ok then
								if type(equip) ~= "table" then
									equip = nil
								end
							else
								equip = nil
							end
							api._equip = equip
						end
						local skinName = api._equip
						if skinName then
							skinName = skinName[weaponName]
						end
						if type(skinName) ~= "string" then
							return nil
						end
						if skinName == "" then
							return nil
						end
						if skinName ~= "Default" then
							return skinName
						end
					end
					return nil
				end
			end
		end
		return nil
	end
	local function readEnvironment(scope, key)
		if getEnvironment then
			local ok, value = pcall(function()
				local container = getEnvironment()[scope]
				if not container then
					return container
				end
				return container[key]
			end)
			if ok then
				return value
			end
		end
		return nil
	end
	local function isDaHoodSpread()
		local spreadMode = readEnvironment("shared", "SpreadMode")
		if type(spreadMode) == "string" then
			return spreadMode == "DH"
		end
		local dhButton = api._dhButton
		if not (dhButton and dhButton.Parent) then
			local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
			if playerGui then
				local spread = playerGui:FindFirstChild("SPREAD", true)
				if spread then
					local frame = spread:FindFirstChild("Frame")
					if frame then
						local dh = frame:FindFirstChild("DH")
						if dh then
							if not dh:IsA("GuiObject") then
								dh = nil
							end
							api._dhButton = dh
							if dh == nil then
								return true
							end
							return dh.BackgroundColor3 == dhGreen
						end
					end
				end
			end
			dhButton = nil
			api._dhButton = dhButton
		end
		if dhButton == nil then
			return true
		end
		return dhButton.BackgroundColor3 == dhGreen
	end
	local function computeSpread(spreadType, isDH, aimCFrame)
		local x, y, z
		if spreadType ~= "tactical" then
			if spreadType ~= "drum" then
				if isDH then
					x = (math.random() - 0.5) * 0.05
					y = (math.random() - 0.5) * 0.1
					z = (math.random() - 0.5) * 0.05
				else
					x = (math.random() - 0.5) * 0.04
					y = (math.random() - 0.5) * 0.15
					z = (math.random() - 0.5) * 0.08
				end
			else
				x = (math.random() - 0.5) * 0.1
				y = (math.random() - 0.5) * 0.2
				z = (math.random() - 0.5) * 0.1
			end
		else
			x = math.random() * 0.04
			local roll = math.random()
			if isDH then
				if roll <= 0.5 then
					x = -x
				end
			elseif 0.5 <= roll then
				x = -x
			end
			y = (math.random() - 0.5) * 0.15
			local roll2 = math.random()
			z = (roll2 - 0.5) * 0.06
		end
		local scaledX = x * modifier.X
		local scaledY = y * modifier.Y
		local scaledZ = z * modifier.Z
		if spreadType ~= "drum" then
			return aimCFrame.RightVector * scaledX + aimCFrame.UpVector * scaledY + aimCFrame.LookVector * scaledZ
		end
		return newVector(scaledX, scaledY, scaledZ)
	end
	local function canShoot(character)
		if not character then
			return false, "no character"
		end
		local humanoid = character:FindFirstChildOfClass("Humanoid")
		if not humanoid then
			return false, "dead or no humanoid"
		end
		if humanoid.Health <= 0 then
			return false, "dead or no humanoid"
		end
		if humanoid:GetState() == deadState then
			return false, "dead or no humanoid"
		end
		local bodyEffects = character:FindFirstChild("BodyEffects")
		local tool = character:FindFirstChildWhichIsA("Tool")
		local handle, ammo
		if tool then
			handle = tool:FindFirstChild("Handle")
			ammo = tool:FindFirstChild("Ammo")
		else
			handle = tool
			ammo = tool
		end
		if bodyEffects then
			if not handle then
				return false, "missing BodyEffects/tool/Handle/Ammo"
			end
			if not ammo then
				return false, "missing BodyEffects/tool/Handle/Ammo"
			end
			local noAmmo = handle:FindFirstChild("NoAmmo")
			if not bodyEffects:FindFirstChild("Block") and not (ammo.Value <= 0) then
				if not character:FindFirstChild("FULLY_LOADED_CHAR") then
					return false, "character state"
				end
				if character:FindFirstChild("FORCEFIELD") then
					return false, "character state"
				end
				if character:FindFirstChild("GRABBING_CONSTRAINT") then
					return false, "character state"
				end
				if character:FindFirstChild("Christmas_Sock") then
					return false, "character state"
				end
				if tool:GetAttribute("Cooldown") then
					return false, "character state"
				end
				error("LuaIDA: Devirt fail")
			end
			if noAmmo then
				if not noAmmo:IsA("Sound") then
					return false, "blocking or no ammo"
				end
				noAmmo:Play()
			end
			return false, "blocking or no ammo"
		end
		return false, "missing BodyEffects/tool/Handle/Ammo"
	end
	api.create = function(maid)
		local mainEvent = replicatedStorage:FindFirstChild("MainEvent")
		if mainEvent and mainEvent:IsA("RemoteEvent") then
			maid:GiveTask(mainEvent.OnClientEvent:Connect(nil))
		end
		return {
			weapons = weapons,
			canShoot = canShoot,
			waitsForSound = false,
			missAtAim = true,
			gateScale = function()
				if lighting:GetAttribute("NoCooldown") then
					return 0
				end
				return 1
			end,
			spread = function(shot)
				local spreadType = shot.weapon.spread or "standard"
				local isDH = isDaHoodSpread()
				local aimCFrame = shot.handle.CFrame
				local offsets = api._offsets
				for i = 1, 5 do
					offsets[i] = computeSpread(spreadType, isDH, aimCFrame)
				end
				return offsets, nil
			end,
			reach = mod_az.reach,
			freeOrigin = mod_az.enabled,
			shootGun = nil,
			beforeShot = function(shot)
				local character = shot.character
				if not character then
					return
				end
				local recoilStrength = shot.tool:GetAttribute("RecoilStrength")
				if recoilStrength ~= nil then
					character:SetAttribute("RecoilStrength", recoilStrength)
				end
				local bodyEffects = character:FindFirstChild("BodyEffects")
				local cooldown
				if bodyEffects then
					local movement = bodyEffects:FindFirstChild("Movement")
					if movement then
						local shootingCooldown = shot.tool:FindFirstChild("ShootingCooldown")
						local reduceWalk = Instance.new("NumberValue")
						reduceWalk.Name = "ReduceWalk"
						reduceWalk.Value = 5
						reduceWalk.Parent = movement
						local delay = task.delay
						if shootingCooldown then
							cooldown = shootingCooldown.Value
						else
							cooldown = 0.3
						end
						delay(cooldown, reduceWalk.Destroy, reduceWalk)
						return
					end
				end
				local movement = character:FindFirstChild("Movement")
				if not movement then
					return
				end
				local shootingCooldown = shot.tool:FindFirstChild("ShootingCooldown")
				local reduceWalk = Instance.new("NumberValue")
				reduceWalk.Name = "ReduceWalk"
				reduceWalk.Value = 5
				reduceWalk.Parent = movement
				local delay = task.delay
				if shootingCooldown then
					cooldown = shootingCooldown.Value
				else
					cooldown = 0.3
				end
				delay(cooldown, reduceWalk.Destroy, reduceWalk)
			end,
		}
	end
	return api
end
glory.bw = function()
	local mod_z = glory.z()
	local mod_ah = glory.ah()
	local mod_O = glory.O()
	local mod_d = glory.d()
	local mod_af = glory.af()
	local replicatedStorage = mod_d.get("ReplicatedStorage")
	local runService = mod_d.get("RunService")
	local userInputService = mod_d.get("UserInputService")
	local workspaceService = mod_d.get("Workspace")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local newCFrame = CFrame.new
	local bodyPartNames = { "Head", "UpperTorso", "HumanoidRootPart", "Torso", "LowerTorso" }
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	raycastParams.IgnoreWater = true
	local state = {
		_lock = nil,
		_ignored = nil,
		_filterCharacter = nil,
		_filterIgnored = nil,
	}
	local function getLock()
		local lock = state._lock
		if not lock then
			lock = Instance.new("CFrameValue")
			lock.Name = "Lock"
			state._lock = lock
		end
		return lock
	end
	local function clearLocks(root, keep)
		local lock = root:FindFirstChild("Lock")
		while lock and lock ~= keep do
			lock:Destroy()
			lock = root:FindFirstChild("Lock")
		end
	end
	local function getMuzzlePosition(tool, handle)
		local default = tool:FindFirstChild("Default")
		local mesh = default and default:FindFirstChild("Mesh")
		local muzzle = mesh and mesh:FindFirstChild("Muzzle")
		if muzzle and muzzle:IsA("Attachment") then
			return muzzle.WorldPosition
		end
		if handle then
			local handleMuzzle = handle:FindFirstChild("Muzzle")
			if handleMuzzle and handleMuzzle:IsA("Attachment") then
				return handleMuzzle.WorldPosition
			end
			return handle.Position
		end
		local character = localPlayer.Character
		return if character then character:GetPivot().Position else Vector3.zero
	end
	local function getRange(tool)
		local range = tool:GetAttribute("Range")
		if type(range) ~= "number" then
			local rangeChild = tool:FindFirstChild("Range")
			range = rangeChild and rangeChild.Value
		end
		local resolved = if type(range) ~= "number" then 200 else range
		return math.clamp(resolved, 10, 200)
	end
	local function updateFilter(character)
		local ignored = state._ignored
		if not ignored or ignored.Parent ~= workspaceService then
			ignored = workspaceService:FindFirstChild("Ignored")
			state._ignored = ignored
		end
		if character == state._filterCharacter and ignored == state._filterIgnored then
			return
		end
		state._filterCharacter = character
		state._filterIgnored = ignored
		local filter = { character }
		if ignored then
			table.insert(filter, ignored)
		end
		raycastParams.FilterDescendantsInstances = filter
	end
	local function isWallbangEnabled()
		local glory = shared.glory
		local gunModifications = glory and glory["Gun Modifications"]
		local wallbang = gunModifications and gunModifications.Wallbang
		return wallbang and wallbang.Enabled == true
	end
	local function updateLock()
		local character = localPlayer.Character
		local bodyEffects, tool, lock = character and character:FindFirstChild("BodyEffects"), character and character:FindFirstChildOfClass("Tool"), getLock()
		if bodyEffects then
			if not tool then
				if lock.Parent then
					lock.Parent = nil
				end
				return
			end
		else
			if lock.Parent then
				lock.Parent = nil
			end
			return
		end
		local target = mod_af.target
		local targetCharacter = target and target.Character
		local aimPosition = targetCharacter and mod_af.position()
		if aimPosition then
			if not targetCharacter then
				if lock.Parent then
					lock.Parent = nil
				end
				return
			end
		else
			if lock.Parent then
				lock.Parent = nil
			end
			return
		end
		local muzzle, range = getMuzzlePosition(tool, (tool:FindFirstChild("Handle"))), getRange(tool)
		updateFilter(character)
		local delta = aimPosition - muzzle
		local direction = if delta.Magnitude > 0.0001 then delta.Unit else Vector3.new(0, 0, -1)
		local hit = workspaceService:Raycast(muzzle, direction * range, raycastParams)
		local aimDirection, aimPoint
		if (hit and not hit.Instance:IsDescendantOf(targetCharacter)) or not hit then
			local shotPart = mod_af._shot and mod_af._shot.part
			local candidate = (if shotPart then if shotPart:IsDescendantOf(targetCharacter) then shotPart else nil else nil) or targetCharacter:FindFirstChild("HumanoidRootPart") or targetCharacter:FindFirstChild("Head")
			if candidate then
				if candidate:IsA("BasePart") then
					local candidateDirection = (candidate.Position - muzzle).Unit
					local candidateHit = workspaceService:Raycast(muzzle, candidateDirection * range, raycastParams)
					if candidateHit and candidateHit.Instance:IsDescendantOf(targetCharacter) then
						aimDirection, aimPoint = candidateDirection, candidate.Position
					elseif isWallbangEnabled() then
						aimDirection, aimPoint = candidateDirection, candidate.Position
					else
						aimDirection, aimPoint = direction, aimPosition
					end
				else
					aimDirection, aimPoint = direction, aimPosition
				end
			else
				aimDirection, aimPoint = direction, aimPosition
			end
		else
			aimDirection, aimPoint = direction, aimPosition
		end
		clearLocks(bodyEffects, lock)
		local lockPosition = aimPoint + aimDirection * 2
		if (lock.Value.Position - lockPosition).Magnitude > 0.01 then
			lock.Value = newCFrame(lockPosition)
		end
		if lock.Parent ~= bodyEffects then
			lock.Parent = bodyEffects
		end
	end
	local function isReachable(targetCharacter)
		local character = localPlayer.Character
		local tool = character and character:FindFirstChildOfClass("Tool")
		if not tool or not targetCharacter.Parent then
			return nil
		end
		local muzzle, range = getMuzzlePosition(tool, (tool:FindFirstChild("Handle"))), getRange(tool) - 0.5
		if isWallbangEnabled() then
			local humanoidRootPart = targetCharacter:FindFirstChild("HumanoidRootPart")
			if humanoidRootPart and humanoidRootPart:IsA("BasePart") then
				return (humanoidRootPart.Position - muzzle).Magnitude <= range
			end
			return true
		end
		updateFilter(character)
		local aimPosition, target = mod_af.position(), mod_af.target
		if aimPosition and target and target.Character == targetCharacter then
			local delta = aimPosition - muzzle
			if delta.Magnitude <= range then
				local hit = workspaceService:Raycast(muzzle, delta.Unit * delta.Magnitude, raycastParams)
				if hit and hit.Instance:IsDescendantOf(targetCharacter) then
					return true
				end
			end
		end
		for _, partName in bodyPartNames do
			local part = targetCharacter:FindFirstChild(partName)
			if part and part:IsA("BasePart") then
				local delta = part.Position - muzzle
				if delta.Magnitude <= range then
					local hit = workspaceService:Raycast(muzzle, delta.Unit * delta.Magnitude, raycastParams)
					if hit and hit.Instance:IsDescendantOf(targetCharacter) then
						return true
					end
				end
			end
		end
		return false
	end
	state.start = function()
		error("LuaIDA: Devirt failed var")
	end
	return state
end
glory.by = function()
	local mod_az = glory.az()
	glory.av()
	local mod_d = glory.d()
	glory.af()
	local replicatedStorage = mod_d.get("ReplicatedStorage")
	local localPlayer = mod_d.get("Players").LocalPlayer
	local upVector = Vector3.new(0, 1, 0)
	local newCFrame = CFrame.new
	local newVector3 = Vector3.new
	local deadState = Enum.HumanoidStateType.Dead
	local spreadCache = table.create(5)
	local function randomSpread()
		local offset = math.random() * 0.05
		if not (math.random() <= 0.5) then
			return offset
		end
		return -math.random() * 0.05
	end
	local function flagEnabled(container, name)
		local flag = container:FindFirstChild(name)
		return flag ~= nil and flag.Value == true
	end
	local function getDamage(weapon)
		local damage = weapon.tool:FindFirstChild("Damage")
		if damage then
			return damage.Value
		end
		return nil
	end
	local function getRange(weapon)
		return mod_az.base(weapon.tool) or 200
	end
	return {
		weapons = {
			Revolver = { gatePad = 0, mode = "Single", offset = newCFrame(-1, 0.4, 0) },
			TacticalShotgun = { gatePad = 0, mode = "Shotgun", offset = newCFrame(0, 0.25, -2.5) },
			["Double-Barrel SG"] = { mode = "Shotgun", offset = newCFrame(0, 0.35, -2.2), gatePad = 0 },
		},
		canShoot = function(character)
			if not character then
				return false, "no character"
			end
			local humanoid = character:FindFirstChild("Humanoid")
			if not humanoid then
				return false, "dead or no humanoid"
			end
			if humanoid.Health <= 0 then
				return false, "dead or no humanoid"
			end
			if humanoid:GetState() == deadState then
				return false, "dead or no humanoid"
			end
			local bodyEffects = character:FindFirstChild("BodyEffects")
			local tool = character:FindFirstChildWhichIsA("Tool")
			local handle = tool and tool:FindFirstChild("Handle")
			if tool then
				local ammo = tool:FindFirstChild("Ammo")
				if not bodyEffects then
					return false, "missing BodyEffects/tool/Handle/Ammo"
				end
				if not handle then
					return false, "missing BodyEffects/tool/Handle/Ammo"
				end
				if not ammo then
					return false, "missing BodyEffects/tool/Handle/Ammo"
				end
				local noAmmo = handle:FindFirstChild("NoAmmo")
				if not bodyEffects:FindFirstChild("Block") and ammo.Value ~= 0 then
					local grabbed = bodyEffects:FindFirstChild("Grabbed")
					if character:FindFirstChild("FULLY_LOADED_CHAR") and not character:FindFirstChild("ForceField") and not character:FindFirstChild("GRABBING_CONSTRAINT") and not character:FindFirstChild("Christmas_Sock") and not flagEnabled(bodyEffects, "Cuff") and not flagEnabled(bodyEffects, "Attacking") and not (flagEnabled(bodyEffects, "K.O") or (grabbed ~= nil and grabbed.Value)) and not flagEnabled(bodyEffects, "Reload") then
						if tool:GetAttribute("Reloading") == true then
							return false, "character state"
						end
						if flagEnabled(bodyEffects, "Dead") then
							return false, "character state"
						end
						if tool:GetAttribute("Cooldown") then
							return false, "character state"
						end
						local lastGunShot = character:GetAttribute("LastGunShot")
						character:SetAttribute("LastGunShot", tool.Name)
						if lastGunShot ~= tool.Name and character:GetAttribute("ShotgunDebounce") then
							return false, "shotgun debounce"
						end
						return true, nil
					end
					return false, "character state"
				end
				if noAmmo then
					if not noAmmo:IsA("Sound") then
						return false, "blocking or no ammo"
					end
					noAmmo:Play()
				end
			else
				return false, "missing BodyEffects/tool/Handle/Ammo"
			end
			return false, "blocking or no ammo"
		end,
		waitsForSound = false,
		usesToolRemote = false,
		remote = function()
			local mainRemotes = replicatedStorage:FindFirstChild("MainRemotes")
			if mainRemotes then
				local mainRemoteEvent = mainRemotes:FindFirstChild("MainRemoteEvent")
				if mainRemoteEvent then
					if mainRemoteEvent:IsA("RemoteEvent") then
						return mainRemoteEvent
					end
					return nil
				end
			end
			return nil
		end,
		spread = function()
			for index = 1, 5 do
				spreadCache[index] = newVector3(randomSpread(), randomSpread(), randomSpread())
			end
			return spreadCache, nil
		end,
		sendVolley = function(remote, weapon, argA, argB, shots)
			local range, damage = getRange(weapon), getDamage(weapon)
			local aimResult = if mod_az.enabled() then (nil)(shots, argB, range) else nil
			local aimPosition = aimResult and aimResult.Position
			if weapon.weapon.mode == "Single" then
				local shot = shots[1]
				if aimResult then
					remote:FireServer("ShootGun", argA, argB, nil, aimPosition, aimResult, upVector, range, damage, shot and shot.aim or aimPosition, aimResult)
				elseif shot then
					if not shot.skip then
						remote:FireServer("ShootGun", argA, argB, nil, shot.position, shot.hit, shot.normal, range, damage, shot.aim or shot.position, nil)
					end
				end
				return
			end
			local entries = table.create(#shots)
			for _, shot in shots do
				if aimResult then
					local entry = { AimPosition = aimPosition }
					entry.RawAimPosition = shot.aim or aimPosition
					entry.Result1 = aimPosition
					entry.Result2 = aimResult
					entry.Result3 = upVector
					entry.AimLockPart = aimResult
					entries[#entries + 1] = entry
				elseif not shot.skip then
					entries[#entries + 1] = {
						AimPosition = shot.aim or shot.position,
						RawAimPosition = shot.aim or shot.position,
						Result1 = shot.position,
						Result2 = shot.hit,
						Result3 = shot.normal,
						AimLockPart = nil,
					}
				end
			end
			remote:FireServer("ShootGun", argA, argB, entries, nil, nil, nil, range, damage)
		end,
	}
end
