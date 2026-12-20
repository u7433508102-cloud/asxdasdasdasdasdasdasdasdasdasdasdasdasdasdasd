local http_service = game:GetService("HttpService")
local user_override_cfg = nil
local default_adderall_config = shared["adderall"]
local final_adderall_config = default_adderall_config

local function find_table_key(tbl, key)
    if tbl[key] ~= nil then return key end
    local lower_key = tostring(key):lower()
    for k in pairs(tbl) do
        if tostring(k):lower() == lower_key then
            return k
        end
    end
    return key
end

local function config_merge(into_target, from_source)
    if type(from_source) ~= "table" or type(into_target) ~= "table" then
        return into_target
    end
    local stack = { { into_target, from_source } }
    while #stack > 0 do
        local entry = table.remove(stack)
        local into, from = entry[1], entry[2]
        if type(into) == "table" and type(from) == "table" then
            if #into > 0 or #from > 0 then
                for index in pairs(into) do
                    if type(index) == "number" and from[index] == nil then
                        into[index] = nil
                    end
                end
            end
            for name, value in pairs(from) do
                local target_key = find_table_key(into, name)
                if type(value) == "table" and type(into[target_key]) == "table" then
                    stack[#stack + 1] = { into[target_key], value }
                else
                    into[target_key] = value
                end
            end
        end
    end
    return into_target
end

local function config_publish()
    if type(shared) == "table" then
        shared["adderall"] = final_adderall_config
        shared["Adderall"] = final_adderall_config
        shared.adderall = final_adderall_config
        shared.Adderall = final_adderall_config
    end
    local g = (type(getgenv) == "function" and getgenv()) or _G
    if g then
        g.Adderall = final_adderall_config
        g.adderall = final_adderall_config
        if type(g.private) ~= "table" then g.private = {} end
        g.private.club = final_adderall_config
    end
end

local function config_parse(code)
    if type(code) ~= "string" or code == "" then
        return nil, "empty config"
    end
    if #code > 1048576 then
        return nil, "config too large"
    end
    if type(loadstring) ~= "function" then
        return nil, "loadstring unavailable"
    end
    local text = code:gsub("^\239\187\191", "")
    if text:match("^%s*{") then
        text = "return " .. text
    end
    local chunk, problem = loadstring("local shared, Color3, Vector3, Vector2, math, Enum = ...\n" .. text, "adderall_config")
    if not chunk then
        chunk, problem = loadstring(text, "adderall_config")
        if not chunk then
            return nil, tostring(problem)
        end
    end
    local sandbox = {}
    if type(setfenv) == "function" then
        pcall(function()
            local env = setmetatable({
                shared = sandbox,
                Color3 = Color3,
                Vector3 = Vector3,
                Vector2 = Vector2,
                math = math,
                Enum = Enum,
                table = table,
                string = string,
                tostring = tostring,
                tonumber = tonumber,
                pairs = pairs,
                ipairs = ipairs,
            }, {
                __index = (type(getfenv) == "function" and getfenv()) or _G or {}
            })
            setfenv(chunk, env)
        end)
    end
    local ok, result = pcall(chunk, sandbox, Color3, Vector3, Vector2, math, Enum)
    if not ok then
        return nil, tostring(result)
    end
    if result == nil then
        result = sandbox.adderall or sandbox.Adderall or sandbox.Prosper or shared["adderall"] or shared["Adderall"]
    end
    if type(result) ~= "table" then
        return nil, "invalid config table"
    end
    return result
end


local exact_adderall_script_config = nil

local function web_get_roblox_pid()
    for _, fn in ipairs({ getpid, get_pid, getprocessid, (getgenv and getgenv().getpid), (getgenv and getgenv().get_pid) }) do
        if type(fn) == "function" then
            local ok, val = pcall(fn)
            if ok and tonumber(val) and tonumber(val) > 0 then
                return tonumber(val)
            end
        end
    end
    local ok, res = pcall(function()
        local req = request or http_request or (syn and syn.request)
        if type(req) == "function" then
            local resp = req({
                Url = "http://localhost:9475",
                Method = "POST",
                Body = "getpid",
                Headers = { ["Content-Type"] = "text/plain" }
            })
            if resp and resp.Body and tonumber(resp.Body) and tonumber(resp.Body) > 0 then
                return tonumber(resp.Body)
            end
        end
        return nil
    end)
    if ok and res then return res end
    return nil
end

local function web_new_session()
    local chars = "abcdefghijklmnopqrstuvwxyz0123456789"
    local out = ""
    for i = 1, 10 do
        local n = math.random(1, #chars)
        out = out .. chars:sub(n, n)
    end
    return out .. "_" .. tostring(os.time())
end

local function web_resolve_session()
    local current_pid = web_get_roblox_pid()
    local session_file = "adderall_session.json"
    local json_service = HttpService or game:GetService("HttpService")

    if current_pid and isfile and readfile and isfile(session_file) then
        local ok, content = pcall(readfile, session_file)
        if ok and type(content) == "string" and #content > 0 then
            local ok_json, data = pcall(function() return json_service:JSONDecode(content) end)
            if ok_json and type(data) == "table" and data.pid == current_pid and type(data.session) == "string" and #data.session > 0 then
                return data.session, true, current_pid, data
            end
        end
    end

    if getgenv and type(getgenv()._adderall_teleport_session) == "string" and #getgenv()._adderall_teleport_session > 0 then
        local saved = getgenv()._adderall_teleport_session
        local saved_data = { pid = current_pid, session = saved, autoload_applied = (getgenv()._adderall_autoload_done == saved), time = os.time() }
        if current_pid and writefile then
            pcall(function()
                writefile(session_file, json_service:JSONEncode(saved_data))
            end)
        end
        return saved, true, current_pid, saved_data
    end

    local new_sess = web_new_session()
    local new_data = { pid = current_pid, session = new_sess, autoload_applied = false, time = os.time() }
    if current_pid and writefile then
        pcall(function()
            writefile(session_file, json_service:JSONEncode(new_data))
        end)
    end
    return new_sess, false, current_pid, new_data
end

local function web_register_teleport(session)
    if getgenv then
        getgenv()._adderall_teleport_session = session
        getgenv()._adderall_autoload_done = session
        getgenv()._adderall_teleport_applied_config = exact_adderall_script_config
    end
    local qot = queue_on_teleport or (syn and syn.queue_on_teleport) or (fluxus and fluxus.queue_on_teleport)
    if type(qot) == "function" then
        pcall(qot, string.format("if getgenv then getgenv()._adderall_teleport_session = %q; getgenv()._adderall_autoload_done = %q end", session, session))
    end
end

local function config_apply_text(code, from_network)
    local data, problem = config_parse(code)
    if not data then
        return false, problem
    end
    config_merge(final_adderall_config, data)
    config_publish()
    if type(code) == "string" and #code > 10 then
        exact_adderall_script_config = code
        if web_config and web_slim then
            web_config.last_slim = web_slim(code)
        end
        if getgenv then
            getgenv()._adderall_teleport_applied_config = code
            if web_config and web_config.session then
                getgenv()._adderall_autoload_done = web_config.session
            end
        end
        pcall(function()
            local cur_pid = web_get_roblox_pid()
            local cur_session = (web_config and web_config.session) or (getgenv and getgenv()._adderall_teleport_session)
            if cur_pid and writefile and cur_session then
                local js = HttpService or game:GetService("HttpService")
                writefile("adderall_session.json", js:JSONEncode({
                    pid = cur_pid,
                    session = cur_session,
                    autoload_applied = true,
                    applied_config = code,
                    time = os.time()
                }))
            end
        end)
        if not from_network and web_config and type(web_config.config_url) == "function" then
            pcall(function()
                local url = web_config.config_url()
                if url then
                    http_post_text(url, code)
                end
            end)
        end
    end
    return true
end

script_key = (type(scriptkey) == "string" and scriptkey ~= "") and scriptkey or (type(script_key) == "string" and script_key ~= "" and script_key or "")
local current_session_id, current_session_reused, current_session_pid, current_session_data = web_resolve_session()
local session_autoload_done = current_session_reused
    or (getgenv and getgenv()._adderall_autoload_done == current_session_id)
    or (type(current_session_data) == "table" and current_session_data.autoload_applied == true)

if user_override_cfg == nil then
    if getgenv and getgenv()._INJECTED_DISCORD_CFG ~= nil then
        user_override_cfg = getgenv()._INJECTED_DISCORD_CFG
        getgenv()._INJECTED_DISCORD_CFG = nil
    elseif _G and _G._INJECTED_DISCORD_CFG ~= nil then
        user_override_cfg = _G._INJECTED_DISCORD_CFG
        _G._INJECTED_DISCORD_CFG = nil
    elseif not session_autoload_done then
        -- Autoload config ONLY gets applied ONCE per session
        local is_int = false
        local env_gen = (type(getgenv) == "function" and getgenv()) or _G
        if env_gen and (env_gen.adderall_internal or env_gen.is_internal) then
            is_int = true
        elseif type(identifyexecutor) == "function" then
            local exec_name = tostring(identifyexecutor()):lower()
            if exec_name:find("prosper") or exec_name:find("adderall") then
                is_int = true
            end
        end
        if is_int and type(readfile) == "function" then
            local ok_cfg, cached_cfg = pcall(readfile, ".cache/autoload.cfg")
            if not ok_cfg or not cached_cfg or cached_cfg == "" then
                ok_cfg, cached_cfg = pcall(readfile, "cache/autoload.cfg")
            end
            if ok_cfg and type(cached_cfg) == "string" and #cached_cfg > 10 then
                local data = config_parse(cached_cfg)
                if data then
                    user_override_cfg = data
                    exact_adderall_script_config = cached_cfg
                end
            end
        end
        if getgenv then
            getgenv()._adderall_autoload_done = current_session_id
        end
        if current_session_pid and writefile then
            pcall(function()
                local js = HttpService or game:GetService("HttpService")
                writefile("adderall_session.json", js:JSONEncode({
                    pid = current_session_pid,
                    session = current_session_id,
                    autoload_applied = true,
                    applied_config = exact_adderall_script_config,
                    time = os.time()
                }))
            end)
        end
    else
        -- Autoload already applied for this session; preserve the session's applied config across teleports
        local prev_cfg = (type(current_session_data) == "table" and current_session_data.applied_config)
            or (getgenv and getgenv()._adderall_teleport_applied_config)
        if type(prev_cfg) == "string" and #prev_cfg > 10 then
            local data = config_parse(prev_cfg)
            if data then
                user_override_cfg = data
                exact_adderall_script_config = prev_cfg
            end
        end
    end
end
if type(user_override_cfg) == "table" then
    config_merge(final_adderall_config, user_override_cfg)
else
    local effective_discord_key = script_key ~= "" and script_key or (type(scriptkey) == "string" and scriptkey or "")
    if effective_discord_key == "" and default_adderall_config.General and default_adderall_config.General.Key then
        effective_discord_key = tostring(default_adderall_config.General.Key)
    end
    if effective_discord_key ~= "" then
        pcall(function()
            local clean_k = tostring(effective_discord_key):gsub("%s+", ""):lower()
            local cache_buster = tostring(os.time()) .. tostring(math.random(1000, 9999))
            local url = "https://dc-bot-adderall.onrender.com/config/" .. clean_k .. "?_t=" .. cache_buster
            local res = nil
            if game and game.HttpGet then
                res = game:HttpGet(url)
            elseif request then
                local r = request({ Url = url, Method = "GET", Headers = { ["Cache-Control"] = "no-cache", ["Pragma"] = "no-cache" } })
                if r and r.StatusCode == 200 then res = r.Body end
            elseif http_request then
                local r = http_request({ Url = url, Method = "GET", Headers = { ["Cache-Control"] = "no-cache", ["Pragma"] = "no-cache" } })
                if r and r.StatusCode == 200 then res = r.Body end
            end
            if res and res ~= "" and res ~= "missing key" then
                config_apply_text(res, true)
            end
        end)
    end
end
config_publish()

local function get_http_requester()
    if type(http_request) == "function" then
        return http_request
    end
    if type(request) == "function" then
        return request
    end
    if syn and type(syn.request) == "function" then
        return syn.request
    end
    if http and type(http.request) == "function" then
        return http.request
    end
    return nil
end

local function http_get_sync(url)
    local requester = get_http_requester()
    if requester then
        local ok, response = pcall(requester, {
            Url = url,
            Method = "GET",
            Headers = {
                ["Cache-Control"] = "no-cache",
                ["Pragma"] = "no-cache"
            }
        })
        if ok and type(response) == "table" and (response.StatusCode == 200 or response.Status == 200) then
            local body = response.Body or response.body
            if type(body) == "string" and body ~= "" then
                return body
            end
        end
    end
    if game and type(game.HttpGet) == "function" then
        local ok, body = pcall(game.HttpGet, game, url, true)
        if ok and type(body) == "string" and body ~= "" then
            return body
        end
    end
    return nil
end

local adderall_web = {
    url = "https://adderallwebsitethingy.vercel.app/",
    copy_to_clipboard = true,
    auto_open = true,
    poll_interval = 2,
}

pcall(function()
    local env = (type(getgenv) == "function" and getgenv()) or _G
    if type(env) ~= "table" then return end
    if type(env.adderall_web_url) == "string" and env.adderall_web_url ~= "" then
        adderall_web.url = env.adderall_web_url
    end
end)

local function web_base()
    local base = adderall_web.url
    if type(base) ~= "string" or base == "" then return "" end
    if base:sub(-1) ~= "/" then base = base .. "/" end
    return base
end

local function web_nonce()
    return tostring(os.clock()):gsub("[^%d]", "") .. "_" .. tostring(math.random(1000, 9999))
end

local function log_print(...)
    local gen = (type(config) == "table" and config["General"])
        or (type(shared) == "table" and type(shared["adderall"]) == "table" and (shared["adderall"]["General"] or shared["adderall"]["general"]))
    if gen and (gen["Logs"] == true or gen["logs"] == true) then
        print(...)
    end
end

local function internal_setclipboard(text)
    if type(text) ~= "string" then text = tostring(text or "") end
    if text == "" then return false end
    local g = (type(getgenv) == "function" and getgenv()) or nil
    local req = request or http_request or (syn and syn.request) or (g and (g.request or g.http_request))
    if type(req) == "function" then
        local b64_fn = (crypt and crypt.base64encode) or (syn and syn.crypt and syn.crypt.base64_encode) or base64encode
        local b64_str = (type(b64_fn) == "function" and b64_fn(text)) or text
        local res = req({
            Url = "http://localhost:9475",
            Method = "POST",
            Body = "setclipboard\n" .. b64_str,
            Headers = { ["Content-Type"] = "text/plain" }
        })
        if res and (res.Body == "ok" or res.StatusCode == 200) then return true end
        local res_fb = req({
            Url = "http://localhost:9475",
            Method = "POST",
            Body = "setclipboard " .. text,
            Headers = { ["Content-Type"] = "text/plain" }
        })
        if res_fb and (res_fb.Body == "ok" or res_fb.StatusCode == 200) then return true end
    end
    return false
end

local function internal_getclipboard()
    local g = (type(getgenv) == "function" and getgenv()) or nil
    local req = request or http_request or (syn and syn.request) or (g and (g.request or g.http_request))
    if type(req) == "function" then
        local res = req({
            Url = "http://localhost:9475",
            Method = "POST",
            Body = "getclipboard",
            Headers = { ["Content-Type"] = "text/plain" }
        })
        if res and res.Body then return res.Body end
    end
    return ""
end

do
    local g = (type(getgenv) == "function" and getgenv()) or nil
    if g then
        if type(g.setclipboard) ~= "function" then g.setclipboard = internal_setclipboard end
        if type(g.toclipboard) ~= "function" then g.toclipboard = internal_setclipboard end
        if type(g.set_clipboard) ~= "function" then g.set_clipboard = internal_setclipboard end
        if type(g.getclipboard) ~= "function" then g.getclipboard = internal_getclipboard end
    end
    if type(setclipboard) ~= "function" then setclipboard = internal_setclipboard end
    if type(toclipboard) ~= "function" then toclipboard = internal_setclipboard end
    if type(set_clipboard) ~= "function" then set_clipboard = internal_setclipboard end
    if type(getclipboard) ~= "function" then getclipboard = internal_getclipboard end
end

local function web_clipboard(text)
    if type(text) ~= "string" or text == "" then return false end
    local g = (type(getgenv) == "function" and getgenv()) or nil
    local funcs = {
        setclipboard,
        toclipboard,
        writeclipboard,
        set_clipboard,
        g and g.setclipboard,
        g and g.toclipboard,
        g and g.writeclipboard,
        g and g.set_clipboard,
    }
    for _, fn in ipairs(funcs) do
        if type(fn) == "function" then
            local ok = pcall(fn, text)
            if ok then return true end
        end
    end
    if type(syn) == "table" and type(syn.write_clipboard) == "function" then
        if pcall(syn.write_clipboard, text) then return true end
    end
    if type(Clipboard) == "table" and type(Clipboard.set) == "function" then
        if pcall(Clipboard.set, text) then return true end
    end
    pcall(function()
        local req = request or http_request or (syn and syn.request) or (g and (g.request or g.http_request))
        if type(req) == "function" then
            req({
                Url = "http://localhost:9475",
                Method = "POST",
                Body = "setclipboard\n" .. tostring(text),
                Headers = { ["Content-Type"] = "text/plain" }
            })
        end
    end)
    return true
end

local function web_open(url)
    if not adderall_web.auto_open or type(url) ~= "string" then return false end
    if type(openurl) == "function" then if pcall(openurl, url) then return true end end
    if type(OpenURL) == "function" then if pcall(OpenURL, url) then return true end end
    if type(open_url) == "function" then if pcall(open_url, url) then return true end end
    if type(open) == "function" then if pcall(open, url) then return true end end
    if type(browse) == "function" then if pcall(browse, url) then return true end end
    local env = (type(getgenv) == "function" and getgenv()) or nil
    if type(env) == "table" then
        for _, name in ipairs({ "openurl", "OpenURL", "open_url", "OpenUrl", "open", "browse" }) do
            if type(env[name]) == "function" then if pcall(env[name], url) then return true end end
        end
    end
    return false
end

local default_script_config_template = [=[shared["adderall"] = {
['General'] = {
        ['Key'] = '',
        ['Logs'] = false,
        ['Keybinds'] = {
            ['Combat'] = {
                ['Target'] = "C",
                ['Camera Aimbot'] = "C",
                ['Trigger Bot'] = "C",
            },
            ['Visuals'] = {
                ['ESP'] = "H",
                ['Panel'] = 'Y',
            },
            ['Movement'] = {
                ['Speed'] = "V",
                ['Jump'] = "Z",
                ['Panic Ground'] = "X",
                ['Velocity Fly'] = "T",
            },
            ['Utilities'] = {
                ['Inventory Sorter'] = "F2"
            },
        },
        ['Targeting'] = 'Target', --// target, automatic
    },
    ['Targeting Checks'] = {
        ['Visible'] = false, ['On Screen'] = true, ['Gun Check'] = false,
        ['Knocked'] = false, ['Grabbed'] = false, ['Vehicle'] = false,
    },
    ['Visibility Check Mode'] = {
        ['Mode'] = 'Viewport', --// viewport, muzzle
    },
    ['Aim Assist'] = {
        ['Enabled'] = true,
        ['Range-Check'] = {
            ['Enabled'] = false,
            ['Data'] = {
                ['[Double-Barrel SG]'] = 0,
                ['[Revolver]'] = 0,
                ['[TacticalShotgun]'] = 0,
            },
        },
        ['Smoothness'] = {
            ['Enabled'] = true,
            ['Value'] = 0.047,
        },
        ["Easing"] = {
            ['Enabled'] = false,
                ['Style'] = 'Circular', --// linear, sine, back, quad, quart, quint, bounce, elastic, exponential, circular, cubic
                ['Direction'] = 'InOut', --// in, out, in_out
        },
        ['Hit Location'] = 'Head', --// head, upper_torso, torso, lower_torso, closest_part, closest_point, nearest_part
        ['Checks'] = {
            ['Visible'] = false, ['On Screen'] = true, ['Gun Check'] = true, ['Knocked'] = false,
            ['Grabbed'] = false, ['Vehicle'] = false,
        },
        ['Nearest Point'] = {
            ['Mode'] = 'Adderall', --// adderall, scaled
            ['Scale'] = 2.95,
        },
        ['Prediction'] = {
            ['Enabled'] = false,
            ['Y Axis'] = "Full", --// full, half, legit, very_legit
            ['Auto Prediction'] = {
                ['Enabled'] = true,
            },
            ['Values'] = {
                ['X'] = 0.1,
                ['Y'] = 0.1,
                ['Z'] = 0.1
            },
        },
    },
    ['Silent Aim'] = {
        ['Enabled'] = true,
        ['Hit Location'] = 'Head', --// head, upper_torso, torso, lower_torso, closest_part, closest_point, nearest_part
        ['Nearest Point'] = {
            ['Mode'] = 'Adderall', --// adderall, scaled
            ['Scale'] = 15.5,
        },
        ['Prediction'] = {
            ['Enabled'] = false,
            ['Y Axis'] = "Full", --// full, half, legit, very_legit
            ['Auto Prediction'] = {
                ['Enabled'] = true,
            },
            ['Values'] = {
                ['X'] = 0.1,
                ['Y'] = 0.1,
                ['Z'] = 0.1
            },
        },
        ['FOV'] = {
            ['Enabled'] = false,
            ['Visible'] = false,
            ['Mode'] = '2D', --// 2d, 3d
            ['2D'] = {
                ['X'] = 8350,
                ['Y'] = 8350,
            },
            ['3D'] = {
                ['X'] = 7,
                ['Y'] = 7,
                ['Z'] = 7,
            },
        },
        ['Checks'] = {
            ['Visible'] = false, ['On Screen'] = false, ['Gun Check'] = true, ['Knocked'] = false,
            ['Grabbed'] = false, ['Vehicle'] = false,
        },
    },
    ['Trigger Bot'] = {
        ['Enabled'] = true,
        ['Range-Check'] = {
            ['Enabled'] = false,
            ['Data'] = {
                ['[Double-Barrel SG]'] = 0,
                ['[Revolver]'] = 0,
                ['[TacticalShotgun]'] = 0,
            },
        },
        ['Cooldown'] = 0,
        ['Trigger'] = {
            ['Mode'] = "Always", --// always, hold, toggle
            ['Type'] = "FOV", --// fov, raycast 
        },
        ['Checks'] = {
            ['Visible'] = true, ['On Screen'] = false, ['Knocked'] = false,
            ['Grabbed'] = false, ['Vehicle'] = false, ['Knife'] = true,
        },
        ['Prediction'] = {
            ['Enabled'] = false,
            ['Auto Prediction'] = {
                ['Enabled'] = true,
            },
            ['Values'] = {
                ['X'] = 0.1,
                ['Y'] = 0.1,
                ['Z'] = 0.1
            },
        },
        ['Activation'] = {
            ['Mode'] = 'Keybind', --// keybind, mouse
            ['Type'] = 'Toggle', --// toggle, hold, always
        },
        ['FOV'] = {
            ['Enabled'] = false,
            ['Visible'] = true,
            ['Scan'] = math.huge,
            ['2D'] = {
                ['Prediction'] = false,
                ['Stick'] = true,
                ['X'] = 2350,
                ['Y'] = 2350,
            },
        },
    },
    ['Player Modifications'] = {
        ['Anti Stop'] = true,
        ['Anti Trip'] = true,
        ['Anti Stomp'] = {
            ['Enabled'] = true,
        },
        ['Panic Ground'] = {
            ['Enabled'] = true,
        },
        ['Wall Jump'] = {
            ['Enabled'] = true,
            ['Multiplier'] = 1.5,
            ['Mode'] = 'Double Jump', --// double_jump, wall_climb
        },
        ['Speed'] = {
            ['Enabled'] = true,
            ['Mode'] = 'Walkspeed', --// walkspeed, velocity
            ['Multipliers'] = {
                ['Normal'] = {
                    ['Multiplier'] = 37.5
                },
                ['Knife'] = {
                    ['Multiplier'] = 37.5
                },
                ['Shooting'] = {
                    ['Multiplier'] = 37.5
                },
                ['Reload'] = {
                    ['Multiplier'] = 37.5
                },
                ['Low Health'] = {
                    ['Multiplier'] = 37.5
                },
            },
        },
        ['Jump'] = {
            ['Enabled'] = false,
            ['Multipliers'] = {
                ['Normal'] = {
                    ['Multiplier'] = 6.5
                },
                ['Knife'] = {
                    ['Multiplier'] = 6.5
                },
                ['Shooting'] = {
                    ['Multiplier'] = 6.5
                },
                ['Reload'] = {
                    ['Multiplier'] = 6.5
                },
                ['Low Health'] = {
                    ['Multiplier'] = 6.5
                },
            },
        },
        ['Velocity Fly'] = {
            ['Enabled'] = true,
            ['Multipliers'] = {
                ['Normal'] = {
                    ['Multiplier'] = 954,
                },
                ['Knife'] = {
                    ['Multiplier'] = 1456,
                },
                ['Shooting'] = {
                    ['Multiplier'] = 974,
                },
                ['Reload'] = {
                    ['Multiplier'] = 956,
                },
                ['Low Health'] = {
                    ['Multiplier'] = 953,
                },
            },
        },
    },
    ['Weapon Modifications'] = {
        ['Spread Changer'] = {
            ['Enabled'] = false,
            ['Spread'] = {
                ['[Double-Barrel SG]'] = {
                    ['Value'] = 0,
                },
                ['[TacticalShotgun]'] = {
                    ['Value'] = 0,
                },
                ['[Shotgun]'] = {
                    ['Value'] = 0,
                },
            },
        },
        ['Delay Changer'] = {
            ['Enabled'] = true,
            ['Delays'] = {
                ['[Double-Barrel SG]'] = {
                    ['Value'] = 0.1,
                },
                ['[TacticalShotgun]'] = {
                    ['Value'] = 0.1,
                },
                ['[Revolver]'] = {
                    ['Value'] = 0.1,
                },
            },
        },
        ['Bullet Modification'] = {
            ['Enabled'] = true,
            ['Size'] = Vector2.new(2, 2),
        },
        ['Rage Mode'] = {
            ['Enabled'] = false,
            ['Mode'] = 'Aggressive', --// aggressive, neutral
        },
        ['Damage Modifier'] = {
            ['Enabled'] = true,
            ['Weapons'] = {
                ['Data'] = {
                    ['[Double-Barrel SG]'] = {
                        ['Enabled'] = true,
                        ['Mode'] = 'Half', --// full, half
                    },
                    ['[TacticalShotgun]'] = {
                        ['Enabled'] = true,
                        ['Mode'] = 'Half', --// full, half
                    },
                    ['[Revolver]'] = {
                        ['Enabled'] = true,
                        ['Mode'] = 'Full', --// full, slim --// full, half
                    },
                    ['[Deagle]'] = {
                        ['Enabled'] = true,
                        ['Mode'] = 'Full', --// full, slim --// full, half
                    },
                },
            },
        },
        ['Range Extender'] = {
            ['Enabled'] = true,
        },
        ['Future'] = {
            ['Enabled'] = true,
            ['Guns'] = {
                ['[Double-Barrel SG]'] = { ['Enabled'] = true, ['Scale'] = 1 },
                ['[Revolver]'] = { ['Enabled'] = true, ['Scale'] = 1 },
                ['[TacticalShotgun]'] = { ['Enabled'] = true, ['Scale'] = 1 },
            },
        },
        ['Wallbang'] = {
            ['Enabled'] = false,
            ['Fire On Wallbang'] = false, --// false, true
        },
        ['Emulated Backtrack'] = {
            ['Enabled'] = false,
        },
        ['Client Bullet Redirection'] = {
            ['Enabled'] = false,
        },
    },
    ['Game Utilities'] = {
        ['Inventory Sorter'] = {
            ['Enabled'] = true,
            ['Order'] = {
                '[Double-Barrel SG]',
		 '[Revolver]',
                '[TacticalShotgun]',
                '[Knife]',
            },
        },
    },
    ['Backtrack'] = {
        ['Enabled'] = false,
        ['Length'] = 0.2, 
        ['Record Rate'] = 30,
        ['Aim At Backtrack'] = false,
        ['Visualize'] = {
            ['Enabled'] = true,
            ['Color'] = Color3.fromRGB(181, 255, 246),
            ['Transparency'] = 0.7,
        },
    },
    ['Visuals'] = {
        ['ESP'] = {
            ['Enabled'] = true,
            ['Numbers'] = true,
            ['Color'] = Color3.fromRGB(255, 255, 255),
            ['Targeting'] = {
                ['Target'] = Color3.fromRGB(255, 182, 193),
                ['Automatic'] = Color3.fromRGB(255, 182, 193),
            },
            ['Health'] = {
                ['Enabled'] = true,
                ['Mode'] = 'All', --// all, target
                ['Position'] = 'Bottom', --// right, bottom, upper
            },
            ['Armor'] = {
                ['Enabled'] = true,
                ['Mode'] = 'All', --// all, target
                ['Position'] = 'Bottom', --// right, bottom, upper
            },
            ['Size'] = {
                ['Health'] = {
                    ['Mode'] = 'Manual',
                    ['Target Mode'] = 'Manual',
                    ['Non Target Mode'] = 'Manual',
                    ['Non Target Size'] = 30,
                    ['Target Size'] = 75,
                },
                ['Armor'] = {
                    ['Mode'] = 'Manual',
                    ['Target Mode'] = 'Manual',
                    ['Non Target Mode'] = 'Manual',
                    ['Non Target Size'] = 30,
                    ['Target Size'] = 75,
                },
            },
            ['Names'] = {
                ['Enabled'] = true,
                ['Position'] = 'Bottom', --// right, bottom, upper
            },
        },
        ['Fonts'] = {
            ['ESP Names'] = { 'Roblox', 'SourceSansBold', 9 },
            ['ESP Numbers'] = { 'Custom', 'Smallest Pixel-7', 9 },
            ['Panel'] = { 'Custom', 'Smallest Pixel-7', 12 },
        },
        ['Panel'] = {
            ['Enabled'] = true,
            ['Placement'] = {3, 0},
            ['Font'] = "Smallest Pixel-7",
            ['Size'] = 12,
            ['Watermark'] = "adderall.club",
            ['Colors'] = {
                ['Normal'] = Color3.fromRGB(255, 255, 255),
                ['Toggled'] = Color3.fromRGB(134, 255, 150),
                ['Untoggled'] = Color3.fromRGB(255, 134, 134),
                ['Target'] = Color3.fromRGB(255, 182, 193),
                ['Accent'] = Color3.fromRGB(255, 182, 193)
            },
        },
    },
    ['Extras'] = {
        ['Mod Detector'] = {
            ['Enabled'] = true,
            ['Action'] = 'Notify',
        },
        ['Report Detector'] = {
            ['Enabled'] = true,
            ['Action'] = 'Notify',
            ['Report Back'] = false,
        },
    },
    ['Skin Changer'] = {
        ['Enabled'] = true,
        ['Weapons'] = {
            ['[Double-Barrel SG]'] = "Golden Age",
            ['[Revolver]'] = "Golden Age",
            ['[TacticalShotgun]'] = "Patriot",
            ['[Knife]'] = "Golden Age Tanto",
        },
        ['Hood Custom Skins'] = {
            ['[Double-Barrel SG]'] = '',
            ['[Revolver]'] = '',
            ['[TacticalShotgun]'] = '',
            ['[Knife]'] = '',
        },
        ['Beams'] = {
            ['[Double-Barrel SG]'] = '',
            ['[Revolver]'] = '',
            ['[TacticalShotgun]'] = '',
        },
    },
    ['Character'] = {
        ['Avatar Changer'] = {
            ['Enabled'] = false,
            ['Target'] = '',
            ['Mode'] = 'Full', --// full, slim
            ['Body Type'] = 'Normal',
        },
        ['Headless'] = true,
        ['Korblox'] = false,
    },
    ['Game Specific'] = {
        ['Das Hood'] = {
            ['Infinite Range'] = {
                ['Enabled'] = true,
            },
            ['Wallbang'] = {
                ['Enabled'] = true,
            },
            ['Infinite Ammo'] = {
                ['Enabled'] = true,
            },
        },
        ['Void Falls'] = {
            ['Bullet TP'] = {
                ['Enabled'] = true,
            },
        },
    },
}
]=]

if not exact_adderall_script_config or #exact_adderall_script_config <= 10 then
    exact_adderall_script_config = default_script_config_template
end

local function web_quote(text)
    local out = tostring(text)
    out = out:gsub("\\", "\\\\"):gsub("\"", "\\\""):gsub("\n", "\\n"):gsub("\r", "\\r"):gsub("\t", "\\t")
    out = out:gsub("[%c]", function(c) return string.format("\\%d", string.byte(c)) end)
    return "\"" .. out .. "\""
end

local function web_serialize(value, indent)
    indent = indent or ""
    local inner = indent .. "    "
    local kind = type(value)
    if kind == "string" then return web_quote(value) end
    if kind == "boolean" then return tostring(value) end
    if kind == "nil" then return "nil" end
    if kind == "number" then
        if value ~= value then return "0/0" end
        if value == math.huge then return "math.huge" end
        if value == -math.huge then return "-math.huge" end
        if value == math.floor(value) then return string.format("%d", value) end
        return string.format("%.14g", value)
    end
    if kind == "table" then
        local keys = {}
        for k in pairs(value) do keys[#keys + 1] = k end
        table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
        local parts = {}
        for _, k in ipairs(keys) do
            local key_text
            if type(k) == "string" then
                key_text = "[" .. web_quote(k) .. "]"
            elseif type(k) == "number" then
                key_text = "[" .. tostring(k) .. "]"
            else
                key_text = "[" .. web_quote(tostring(k)) .. "]"
            end
            parts[#parts + 1] = inner .. key_text .. " = " .. web_serialize(value[k], inner) .. ","
        end
        if #parts == 0 then return "{}" end
        return "{\n" .. table.concat(parts, "\n") .. "\n" .. indent .. "}"
    end
    if type(typeof) == "function" then
        local ok, name = pcall(typeof, value)
        if ok and name == "Color3" then
            return string.format("Color3.new(%.6f, %.6f, %.6f)", value.R, value.G, value.B)
        elseif ok and name == "Vector3" then
            return string.format("Vector3.new(%.6f, %.6f, %.6f)", value.X, value.Y, value.Z)
        elseif ok and name == "Vector2" then
            return string.format("Vector2.new(%.6f, %.6f)", value.X, value.Y)
        end
    end
    return web_quote(tostring(value))
end

local function web_executed_text()
    if exact_adderall_script_config and #exact_adderall_script_config > 10 then
        return exact_adderall_script_config
    end
    return nil
end

local function web_slim(text)
    if type(text) ~= "string" then return "" end
    return (text:gsub("%s+", ""))
end

local web_config = {
    url = nil,
    live = false,
    running = true,
    last_slim = nil,
    thread = nil,
    session = nil,
}

local function http_get_ok(url)
    local requester = get_http_requester()
    if requester then
        local ok, response = pcall(requester, {
            Url = url,
            Method = "GET",
            Headers = {
                ["Cache-Control"] = "no-cache",
                ["Pragma"] = "no-cache"
            }
        })
        if ok and type(response) == "table" and (response.StatusCode == 200 or response.Status == 200) then
            local body = response.Body or response.body
            return true, type(body) == "string" and body or ""
        end
    end
    if game and type(game.HttpGet) == "function" then
        local ok, body = pcall(game.HttpGet, game, url, true)
        if ok and type(body) == "string" then return true, body end
    end
    return false, nil
end

local function http_post_text(url, body)
    local requester = get_http_requester()
    if not requester then return false end
    local ok, response = pcall(requester, {
        Url = url,
        Method = "POST",
        Headers = {
            ["Content-Type"] = "text/plain; charset=utf-8",
            ["Cache-Control"] = "no-cache"
        },
        Body = body
    })
    if ok and type(response) == "table" then
        local code = response.StatusCode or response.Status
        if code == 200 or code == 201 or code == 204 then return true end
    end
    return false
end

function web_config.config_url()
    if type(web_config.session) ~= "string" then return nil end
    return web_base() .. "config/" .. web_config.session .. "?_t=" .. web_nonce()
end

function web_config.game_url()
    if type(web_config.session) ~= "string" then return nil end
    return web_base() .. "game/" .. web_config.session
end

function web_config.page_url()
    if type(web_config.session) ~= "string" then return nil end
    return web_base() .. "?session=" .. web_config.session
end

function web_config.publish_executed(force)
    local executed = web_executed_text()
    if not executed then return false end
    local url = web_config.config_url()
    if not url then return false end
    local ok, body = http_get_ok(url)
    if not ok then return false end
    local current = web_slim(body)
    local executed_slim = web_slim(executed)
    if #current > 10 then
        web_config.last_slim = current
        if current ~= executed_slim then
            config_apply_text(body, true)
        end
        return true
    end
    if http_post_text(url, executed) then
        web_config.last_slim = executed_slim
        return true
    end
    return false
end

function web_config.poll()
    local url = web_config.config_url()
    if not url then return end
    local ok, body = http_get_ok(url)
    if not ok then
        if web_config.live then
            web_config.live = false
            warn("[adderall] live sync lost, retrying")
        end
        return
    end
    if not web_config.live then
        web_config.live = true
        log_print("[adderall] live sync connected")
    end
    body = type(body) == "string" and body or ""
    local slim = web_slim(body)
    if #slim <= 10 or slim == web_config.last_slim then return end
    local applied, problem = config_apply_text(body, true)
    web_config.last_slim = slim
    if applied then
        log_print("[adderall] live config applied (" .. tostring(#body) .. " bytes)")
    else
        warn("[adderall] live config rejected: " .. tostring(problem))
    end
end

function web_config.start()
    adderall_web.url = web_base()
    local session, is_reused, pid = web_resolve_session()
    web_config.session = session
    web_register_teleport(session)

    if adderall_web.url:find("your-project", 1, true) or adderall_web.url:find("OWNER", 1, true) then
        warn("[adderall] website url is still the placeholder - set adderall_web.url (or getgenv().adderall_web_url)")
    end

    task.spawn(function()
        pcall(function()
            local game_name = nil
            pcall(function()
                game_name = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
            end)
            if type(game_name) ~= "string" or game_name == "" then
                pcall(function() game_name = game.Name end)
            end
            if type(game_name) ~= "string" or game_name == "" then game_name = "unknown" end
            http_post_text(web_config.game_url(), game_name)
        end)
        pcall(function() web_config.publish_executed(false) end)
    end)

    local target = web_config.page_url()
    web_config.url = target
    web_clipboard(target)
    print(target)
    if task and type(task.spawn) == "function" then
        task.spawn(function()
            task.wait(0.2)
            web_clipboard(target)
            task.wait(0.5)
            web_clipboard(target)
        end)
    end
    local opened = false
    if not is_reused then
        opened = web_open(target)
    end
    if is_reused then
        log_print("[adderall] reused active session across games (PID " .. tostring(pid or "same") .. "): " .. target)
    else
        log_print("[adderall] new session started (PID " .. tostring(pid or "new") .. "): " .. target)
    end
    log_print("[adderall] session: " .. web_config.session)
    log_print("[adderall] web console: " .. target)
    log_print("[adderall] config file: " .. web_base() .. "config/" .. web_config.session)
    if not opened and not is_reused then
        log_print("[adderall] open this url in your browser: " .. target)
    end

    local ok_spawn, thread_or_err = pcall(function()
        if type(task) ~= "table" or type(task.spawn) ~= "function" then return nil end
        return task.spawn(function()
            local ok_body, err = pcall(function()
                while web_config.running do
                    pcall(web_config.poll)
                    if type(task) == "table" and type(task.wait) == "function" then
                        task.wait(adderall_web.poll_interval)
                    else
                        break
                    end
                end
            end)
            if not ok_body then warn("[adderall] web console thread error: " .. tostring(err)) end
        end)
    end)
    if ok_spawn and type(thread_or_err) == "thread" then
        web_config.thread = thread_or_err
    end
end

function web_config.stop()
    if not web_config.running then return end
    web_config.running = false
    web_config.live = false
    if web_config.thread then
        pcall(task.cancel, web_config.thread)
        web_config.thread = nil
    end
end

web_config.start()


pcall(function()
    local env = (type(getgenv) == "function" and getgenv()) or _G
    if type(env) == "table" and env.adderall_web == nil then
        env.adderall_web = web_config
    end
end)

if getgenv then
    if getgenv().adderall_unload then
        pcall(getgenv().adderall_unload)
    end
    if getgenv().Adderall_Unload then
        pcall(getgenv().Adderall_Unload)
    end
end
local getgenv = getgenv or function() return _G end
local shared = shared or {}
local function get_active_config()
    local g = (type(getgenv) == "function" and getgenv()) or _G or {}
    if type(shared) == "table" then
        if type(shared["adderall"]) == "table" and shared["adderall"] ~= final_adderall_config then
            config_merge(final_adderall_config, shared["adderall"])
            shared["Adderall"] = final_adderall_config
            shared.adderall = final_adderall_config
            shared.Adderall = final_adderall_config
            return final_adderall_config
        end
        if type(shared["Adderall"]) == "table" and shared["Adderall"] ~= final_adderall_config then
            config_merge(final_adderall_config, shared["Adderall"])
            shared["adderall"] = final_adderall_config
            shared.adderall = final_adderall_config
            shared.Adderall = final_adderall_config
            return final_adderall_config
        end
    end
    if type(g) == "table" then
        if type(g.Adderall) == "table" and g.Adderall ~= final_adderall_config then
            config_merge(final_adderall_config, g.Adderall)
            return final_adderall_config
        end
        if type(g.adderall) == "table" and g.adderall ~= final_adderall_config then
            config_merge(final_adderall_config, g.adderall)
            return final_adderall_config
        end
    end
    local cfg = (type(shared) == "table" and type(shared["Adderall"]) == "table" and shared["Adderall"])
        or (type(shared) == "table" and type(shared.Adderall) == "table" and shared.Adderall)
        or (type(shared) == "table" and type(shared["adderall"]) == "table" and shared["adderall"])
        or (type(shared) == "table" and type(shared.adderall) == "table" and shared.adderall)
        or (type(g.Adderall) == "table" and g.Adderall)
        or (type(g.adderall) == "table" and g.adderall)
        or (type(g.private) == "table" and type(g.private.club) == "table" and g.private.club)
        or (type(_G) == "table" and type(_G.Adderall) == "table" and _G.Adderall)
        or final_adderall_config
        or default_adderall_config
    return cfg
end
local function get_bind_value(...)
    local cur = get_active_config()
    if not cur or type(cur) ~= "table" then return nil end
    local keys = {...}
    local node = cur
    for _, key in ipairs(keys) do
        if type(node) ~= "table" then return nil end
        local found = node[key]
        if found == nil then
            local lk = tostring(key):lower()
            for k, v in pairs(node) do
                if tostring(k):lower() == lk then
                    found = v
                    break
                end
            end
        end
        node = found
    end
    return node
end
local function normalize_input_token(val)
    if val == nil then return "" end
    if typeof and typeof(val) == "EnumItem" then
        return string.lower(val.Name)
    end
    local s = tostring(val):lower()
    s = s:gsub("^enum%.keycode%.", "")
    s = s:gsub("^enum%.userinputtype%.", "")
    s = s:gsub("^keycode%.", "")
    s = s:gsub("^userinputtype%.", "")
    s = s:gsub("%s+", "")
    if s == "mb1" or s == "leftclick" or s == "lmb" or s == "mouse1" then
        return "mousebutton1"
    elseif s == "mb2" or s == "rightclick" or s == "rmb" or s == "mouse2" then
        return "mousebutton2"
    elseif s == "mb3" or s == "middleclick" or s == "mmb" or s == "mouse3" then
        return "mousebutton3"
    end
    return s
end
local function input_matches_bind(input_obj, bind_val)
    if not input_obj or bind_val == nil then return false end
    local target = normalize_input_token(bind_val)
    if target == "" then return false end
    local key_name = input_obj.KeyCode and input_obj.KeyCode.Name
    if key_name and key_name ~= "Unknown" then
        if normalize_input_token(key_name) == target then return true end
    end
    local input_type = input_obj.UserInputType and input_obj.UserInputType.Name
    if input_type then
        if normalize_input_token(input_type) == target then return true end
    end
    return false
end
local raw_config = shared["Adderall"]
local config = setmetatable({}, {
    __index = function(_, k)
        local cur = get_active_config()
        if cur then
            if cur[k] ~= nil then return cur[k] end
            local lk = tostring(k):lower()
            for ck, cv in pairs(cur) do
                if tostring(ck):lower() == lk then return cv end
            end
        end
        return nil
    end,
    __newindex = function(_, k, v)
        local cur = get_active_config()
        if cur then
            cur[k] = v
        end
        if type(shared) == "table" and type(shared["Adderall"]) == "table" then
            shared["Adderall"][k] = v
        end
        local g = (type(getgenv) == "function" and getgenv()) or _G
        if g and type(g.Adderall) == "table" then
            g.Adderall[k] = v
        end
    end
})
local private = { club = config }
getgenv().private = private
local players = game:GetService("Players")
local workspace = game:GetService("Workspace")
local run_service = game:GetService("RunService")
local user_input_service = game:GetService("UserInputService")
local replicated_storage = game:GetService("ReplicatedStorage")
local tween_service = game:GetService("TweenService")
local stats = game:GetService("Stats")
local http_service = http_service or game:GetService("HttpService")
local core_gui = game:GetService("CoreGui")
local debris = game:GetService("Debris")
local camera = workspace.CurrentCamera
local local_player = players.LocalPlayer
local mouse = local_player:GetMouse()
local game_support = {
    current = nil,
    place_ids = {
        [2788229376] = "da hood",
        [7213786345] = "da hood vc",
        [16033173781] = "da hood",
        [9825515356] = "hood customs",
        [95627948638865] = "das hood",
        [133018602124236] = "der hood",
    },
    aliases = {
        ["ders hood"] = "der hood",
        ["derhood"] = "der hood",
        ["dashood"] = "das hood",
        ["deshood"] = "des hood",
        ["hc"] = "hood customs",
        ["hoodcustoms"] = "hood customs",
        ["voidfalls"] = "void falls",
    },
    lookalikes = {
        ["0"] = "o", ["1"] = "i", ["3"] = "e", ["4"] = "a",
        ["5"] = "s", ["7"] = "t", ["@"] = "a", ["$"] = "s",
    },
    profiles = {
        ["da hood"] = { name = "da hood", method = "dahood", rewrite_gun = true, remote = "mainevent" },
        ["da hood vc"] = { name = "da hood", method = "dahood", rewrite_gun = true, remote = "mainevent" },
        ["das hood"] = { name = "das hood", method = "dashood", rewrite_gun = true, server_time_for_all = true, remote = "mainevent" },
        ["des hood"] = { name = "des hood", method = "deshood", rewrite_gun = true, remote = "deshood" },
        ["der hood"] = { name = "der hood", method = "derhood", rewrite_gun = false },
        ["hood customs"] = { name = "hood customs", method = "hoodcustoms", rewrite_gun = false, remote = "mainevent" },
        ["hood customs ffa"] = { name = "hood customs ffa", method = "hoodcustoms", rewrite_gun = false, remote = "mainevent" },
        ["da uphill"] = { name = "da uphill", category = "voidfalls", method = "voidfalls", updater = "mouse", rewrite_gun = false, remote = "voidfalls", lead = { base = 0.05, ping_share = 1 } },
        ["da downhill"] = { name = "da downhill", category = "voidfalls", method = "voidfalls", updater = "mouse", rewrite_gun = false, remote = "voidfalls", lead = { base = 0.05, ping_share = 1 } },
        ["da strike"] = { name = "da strike", category = "voidfalls", method = "voidfalls", updater = "mouse", rewrite_gun = false, remote = "voidfalls", lead = { base = 0.05, ping_share = 1 } },
        ["da bank"] = { name = "da bank", category = "voidfalls", method = "voidfalls", updater = "mouse", rewrite_gun = false, remote = "voidfalls", lead = { base = 0.05, ping_share = 1 } },
        ["void falls"] = { name = "void falls", category = "voidfalls", method = "voidfalls", updater = "mouse", rewrite_gun = false, remote = "voidfalls", lead = { base = 0.05, ping_share = 1 } },
    },
    rules = {},
}
function game_support.flatten(name)
    return (tostring(name or ""):lower():gsub(".", game_support.lookalikes):gsub("[^%a]", ""))
end
do
    local rule_names = {}
    for profile_name, _ in pairs(game_support.profiles) do
        table.insert(rule_names, profile_name)
    end
    for alias, target in pairs(game_support.aliases) do
        if game_support.profiles[target] then
            table.insert(rule_names, alias)
            game_support.profiles[alias] = game_support.profiles[target]
        end
    end
    table.sort(rule_names, function(a, b) return #a > #b end)
    for _, rn in ipairs(rule_names) do
        table.insert(game_support.rules, { flat = game_support.flatten(rn), key = rn })
    end
end
function game_support.detect()
    local place_key = game_support.place_ids[game.PlaceId]
    if place_key and game_support.profiles[place_key] then
        game_support.current = game_support.profiles[place_key]
        return game_support.current
    end
    if replicated_storage:FindFirstChild("MAINEVENT") then
        game_support.current = game_support.profiles["void falls"]
        return game_support.current
    end
    if replicated_storage:FindFirstChild("GameRemotes") and replicated_storage.GameRemotes:FindFirstChild("MainGameEvent") then
        game_support.current = game_support.profiles["des hood"]
        return game_support.current
    end
    if replicated_storage:FindFirstChild("MainBindedEvent") or workspace:FindFirstChild("Players") or (workspace:FindFirstChild("Ignored") and workspace.Ignored:FindFirstChild("Shop")) then
        game_support.current = game_support.profiles["hood customs"]
        return game_support.current
    end
    if replicated_storage:FindFirstChild("MainEvent") then
        game_support.current = game_support.profiles["da hood"]
        return game_support.current
    end
    local ok, info = pcall(function()
        return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId)
    end)
    if ok and type(info) == "table" and type(info.Name) == "string" then
        local flat = game_support.flatten(info.Name)
        if flat ~= "" then
            for _, rule in ipairs(game_support.rules) do
                if flat:find(rule.flat, 1, true) then
                    game_support.current = game_support.profiles[rule.key]
                    return game_support.current
                end
            end
        end
    end
    return nil
end
function game_support.get_current()
    if not game_support.current then
        game_support.detect()
    end
    return game_support.current or game_support.profiles["da hood"]
end
function game_support.is(name)
    local cur = game_support.get_current()
    local n = tostring(name or ""):lower()
    return cur ~= nil and (cur.name == n or cur.name:find(n, 1, true) ~= nil)
end
function game_support.uses(method)
    local cur = game_support.get_current()
    local m = tostring(method or ""):lower()
    if not cur then return false end
    if cur.method and cur.method:lower() == m then return true end
    if cur.category and cur.category:lower() == m then return true end
    return false
end
function game_support.supports_weapon_mods()
    local cur = game_support.get_current()
    if not cur then
        if replicated_storage:FindFirstChild("MainBindedEvent")
            or replicated_storage:FindFirstChild("MAINEVENT")
            or workspace:FindFirstChild("Players")
            or (workspace:FindFirstChild("Ignored") and workspace.Ignored:FindFirstChild("Shop"))
        then
            return false
        end
        return true
    end
    if cur.rewrite_gun == false then return false end
    if game_support.uses("hoodcustoms") or game_support.uses("voidfalls") then return false end
    if game_support.is("hood customs") or game_support.is("void falls") then return false end
    return true
end
function game_support.get_remote(name)
    local n = tostring(name or "")
    local nl = n:lower()
    if game_support.uses("voidfalls") and (nl == "voidfalls" or nl == "mainevent") then
        local vf = replicated_storage:FindFirstChild("MAINEVENT")
        if vf then return vf end
    end
    if game_support.uses("hoodcustoms") and (nl == "mainevent" or nl == "mainbindedevent") then
        local hc = replicated_storage:FindFirstChild("MainEvent") or replicated_storage:FindFirstChild("MainBindedEvent")
        if hc then return hc end
    end
    if nl == "deshood" or nl == "maingameevent" then
        local gr = replicated_storage:FindFirstChild("GameRemotes")
        if gr then
            local mg = gr:FindFirstChild("MainGameEvent")
            if mg then return mg end
        end
    end
    local r = replicated_storage:FindFirstChild(n)
    if r then return r end
    for _, child in ipairs(replicated_storage:GetChildren()) do
        if child.Name:lower() == nl then return child end
    end
    return nil
end
function game_support.slow_walk(tool, amount)
    local char = local_player.Character
    local effects = char and char:FindFirstChild("BodyEffects")
    local movement = effects and effects:FindFirstChild("Movement")
    if not movement then return end
    local cd = tool and tool:FindFirstChild("ShootingCooldown")
    local duration = tonumber(cd and cd.Value) or 0.3
    local value = Instance.new("NumberValue")
    value.Name = "ReduceWalk"
    value.Value = amount
    value.Parent = movement
    game:GetService("Debris"):AddItem(value, duration)
end
game_support.pending_pellets = {}
local shotguns = {
    ["[Double-Barrel SG]"] = true,
    ["[TacticalShotgun]"] = true,
    ["[Shotgun]"] = true,
    ["[Drum-Shotgun]"] = true,
    ["[DoubleBarrel]"] = true
}
local autos = {
    ["[SMG]"] = true,
    ["[AK47]"] = true,
    ["[AR]"] = true,
    ["[Drum-Shotgun]"] = true,
    ["[DrumGun]"] = true,
    ["[LMG]"] = true,
    ["[P90]"] = true,
    ["[SilencerAR]"] = true
}
local bursts = {
    ["[AUG]"] = true
}
local weapon_data = {
    ["[SilencerAR]"] = { category = "Auto", gate_offset = 0.02 },
    ["[DrumGun]"] = { category = "Auto", gate = 0.6 },
    ["[SMG]"] = { category = "Auto", gate = 0.6 },
    ["[P90]"] = { category = "Auto", gate = 0.6 },
    ["[AR]"] = { category = "Auto", gate = 0.15 },
    ["[AK47]"] = { category = "Auto", gate = 0.15 },
    ["[LMG]"] = { category = "Auto", gate = 0.62 },
    ["[Drum-Shotgun]"] = { category = "AutoShotgun", shotgun = true, server_time = true },
    ["[AUG]"] = { category = "Burst" },
    ["[Revolver]"] = { category = "Single" },
    ["[TacticalShotgun]"] = { category = "Single", shotgun = true, server_time = true },
    ["[Double-Barrel SG]"] = { category = "Single", shotgun = true, server_time = true, gate_extra = 0.05 },
    ["[Shotgun]"] = { category = "Single", shotgun = true, server_time = true, gate = 1.2 },
    ["[Rifle]"] = { category = "Single", gate = 1.3095 },
    ["[Silencer]"] = { category = "Single" },
    ["[Glock]"] = { category = "Single" },
    ["[Flintlock]"] = { category = "Single" },
    ["[Deagle]"] = { category = "Single" },
    ["[DoubleBarrel]"] = { category = "Single", shotgun = true, server_time = true }
}
local shotgun_spread = {
    counter = 0,
    ahead = 3,
    scale = {
        ["[Shotgun]"] = 1,
        ["[Double-Barrel SG]"] = 1,
        ["[TacticalShotgun]"] = 1,
        ["[Drum-Shotgun]"] = 0.756
    }
}
local function spread_hash(value)
    value = bit32.bxor(value, bit32.rshift(value, 16))
    value = (value * 13613 + value * 32747 % 65536 * 65536) % 4294967296
    value = bit32.bxor(value, bit32.rshift(value, 15))
    value = (value * 42635 + value * 33900 % 65536 * 65536) % 4294967296
    return bit32.bxor(value, bit32.rshift(value, 16))
end
local function get_spread_key()
    return tonumber(local_player:GetAttribute("ShotgunSpreadKey")) or 0
end
local function is_legacy_shooting()
    if not game_support.is("da hood") then return false end
    return local_player:GetAttribute("LegacyShooting") == true
end
local function roll_spread(key, counter, legacy, scale)
    local seed = spread_hash(bit32.bxor(key, counter))
    local function axis(index, amplitude)
        return (spread_hash(bit32.bxor(seed, index)) / 2147483648 - 1) * amplitude * scale
    end
    local function pellet(slot)
        return Vector3.new(axis(slot * 3, 0.05), axis(slot * 3 + 1, 0.1), axis(slot * 3 + 2, 0.05))
    end
    if legacy then
        local base = pellet(0)
        return { base, -base, base / 2, -base / 2, base * 0.7 }
    end
    return { pellet(0), pellet(1), pellet(2), pellet(3), pellet(4) }
end
local function next_shotgun_spread(tool_name, legacy)
    if not game_support.is("da hood") then return nil, nil end
    shotgun_spread.counter = shotgun_spread.counter + 1
    local s_scale = shotgun_spread.scale[tool_name] or 1
    return roll_spread(get_spread_key(), shotgun_spread.counter, legacy, s_scale), shotgun_spread.counter
end
task.spawn(function()
    local spread_event = replicated_storage:WaitForChild("MainEvent", 60)
    if spread_event and spread_event:IsA("RemoteEvent") then
        spread_event.OnClientEvent:Connect(function(kind, value)
            if kind ~= "ShotgunSpreadSync" or type(value) ~= "number" then return end
            if shotgun_spread.counter < value or shotgun_spread.counter >= value + shotgun_spread.ahead then
                shotgun_spread.counter = value
            end
        end)
    end
end)
local knife_tools = {
    ["[Knife]"] = true,
    ["Knife"] = true
}
local function is_knife_tool(tool_or_name)
    local name = type(tool_or_name) == "string" and tool_or_name or (tool_or_name and tool_or_name.Name)
    if not name then return false end
    if knife_tools[name] then return true end
    local lower = name:lower()
    return lower:find("knife", 1, true) ~= nil or lower:find("blade", 1, true) ~= nil or lower:find("karambit", 1, true) ~= nil or lower:find("tanto", 1, true) ~= nil
end
local non_gun_names = {
    "knife", "blade", "dagger", "sword", "katana", "karambit", "butterfly", "machete", "scythe",
    "fist", "combat", "punch", "melee", "bat", "baseball", "sledge", "hammer", "stop", "sign",
    "pitchfork", "shovel", "crowbar", "axe", "wrench", "pipe",
    "pepper", "spray", "taser", "stun", "grenade", "flashbang", "smoke", "c4", "bomb", "mine", "molotov",
    "wallet", "phone", "armor", "vest", "mask", "food", "drink", "weight", "dumbbell",
    "medkit", "bandage", "burger", "taco", "chicken", "donut", "pizza", "soda", "cash", "money",
    "lockpick", "flashlight", "camera", "recorder", "boombox", "radio", "basketball", "football"
}
local valid_gun_names = {
    ["[revolver]"] = true,
    ["[double-barrel sg]"] = true,
    ["[tacticalshotgun]"] = true,
    ["[shotgun]"] = true,
    ["[drum-shotgun]"] = true,
    ["[glock]"] = true,
    ["[smg]"] = true,
    ["[silencer]"] = true,
    ["[silencerar]"] = true,
    ["[ar]"] = true,
    ["[ak47]"] = true,
    ["[rifle]"] = true,
    ["[aug]"] = true,
    ["[lmg]"] = true,
    ["[p90]"] = true,
    ["[drumgun]"] = true,
    ["[flintlock]"] = true,
    ["[deagle]"] = true,
    ["[doublebarrel]"] = true,
    ["[rev]"] = true,
    ["[usp]"] = true,
    ["[db]"] = true,
    ["[tac]"] = true,
    ["[tact]"] = true,
    ["[tactical]"] = true,
    ["[tactical sg]"] = true,
    ["revolver"] = true,
    ["double-barrel sg"] = true,
    ["tacticalshotgun"] = true,
    ["shotgun"] = true,
    ["drum-shotgun"] = true,
    ["glock"] = true,
    ["smg"] = true,
    ["silencer"] = true,
    ["silencerar"] = true,
    ["ar"] = true,
    ["ak47"] = true,
    ["rifle"] = true,
    ["aug"] = true,
    ["lmg"] = true,
    ["p90"] = true,
    ["drumgun"] = true,
    ["flintlock"] = true,
    ["deagle"] = true,
    ["doublebarrel"] = true
}
local function is_gun(tool)
    if not tool or not tool:IsA("Tool") then return false end
    if not tool:FindFirstChild("Handle") then return false end
    if is_knife_tool(tool) then return false end
    local name = tool.Name:lower()
    for _, kw in ipairs(non_gun_names) do
        if name:find(kw, 1, true) then return false end
    end
    if valid_gun_names[name] or valid_gun_names[tool.Name] then return true end
    if shotguns[tool.Name] or autos[tool.Name] or bursts[tool.Name] or (hoodcustoms_gun_data and hoodcustoms_gun_data[tool.Name]) then return true end
    if tool:FindFirstChild("Ammo") or tool:FindFirstChild("ammo") or tool:FindFirstChild("AMMO") then return true end
    if tool:FindFirstChild("Script") and (tool.Script:FindFirstChild("Ammo") or tool.Script:FindFirstChild("AMMO")) then return true end
    if tool:FindFirstChild("ShootingCooldown") then return true end
    return false
end
local shooters = {}
function shooters.dahood(handle, muzzle_pos, hit_position, hit_instance, hit_normal, server_time, pellet_index, spread_counter)
    local remote = game_support.get_remote("MainEvent")
    if not remote then return end
    local tool = handle and handle.Parent
    local range_inst = tool and tool:FindFirstChild("Range")
    local range = tonumber(range_inst and range_inst.Value) or 300
    local delta = hit_position - muzzle_pos
    local distance = delta.Magnitude
    if distance > range + math.max(1e-4, range * 1e-6) then
        if not is_rage_mode_active() then
            hit_position = muzzle_pos + delta / distance * range
            hit_instance = nil
            hit_normal = nil
        end
    end
    if server_time and pellet_index then
        remote:FireServer("ShootGun", handle, muzzle_pos, hit_position, hit_instance, hit_normal, server_time, spread_counter or 1, pellet_index)
    elseif server_time then
        remote:FireServer("ShootGun", handle, muzzle_pos, hit_position, hit_instance, hit_normal, server_time)
    else
        remote:FireServer("ShootGun", handle, muzzle_pos, hit_position, hit_instance, hit_normal)
    end
    game_support.slow_walk(tool, 2)
end
function shooters.dashood(handle, muzzle_pos, hit_position, hit_instance, hit_normal, server_time)
    local remote = game_support.get_remote("MainEvent")
    if not remote then return end
    if not server_time then server_time = workspace:GetServerTimeNow() end
    remote:FireServer("ShootGun", handle, muzzle_pos, hit_instance, muzzle_pos, hit_position, server_time)
    game_support.slow_walk(handle and handle.Parent, 5)
end
function shooters.deshood(handle, muzzle_pos, hit_position, hit_instance, hit_normal)
    local remote = game_support.get_remote("DesHood")
    if not remote then return end
    local tool = handle and handle.Parent
    local range_inst = tool and tool:FindFirstChild("Range")
    local range = tonumber(range_inst and range_inst.Value) or 300
    local damage_inst = tool and tool:FindFirstChild("Damage")
    local damage = tonumber(damage_inst and damage_inst.Value) or 0
    local is_sg = false
    if tool then
        for _, name in ipairs({ "Double-Barrel SG", "TacticalShotgun", "Shotgun" }) do
            if tool.Name == "[" .. name .. "]" then is_sg = true break end
        end
    end
    if not is_sg then
        remote:FireServer("backdoor", handle, muzzle_pos, nil, hit_position, hit_instance, hit_normal, range, damage)
        return
    end
    local pellets = game_support.pending_pellets[tool]
    if not pellets then
        pellets = {}
        game_support.pending_pellets[tool] = pellets
    end
    pellets[#pellets + 1] = {
        AimPosition = muzzle_pos + (hit_position - muzzle_pos).Unit * range,
        Result1 = hit_position,
        Result2 = hit_instance,
        Result3 = hit_normal,
    }
    if #pellets >= 5 then
        game_support.pending_pellets[tool] = nil
        remote:FireServer("backdoor", handle, muzzle_pos, pellets, nil, nil, nil, range, damage)
    end
end
function shooters.derhood(handle, muzzle_pos, hit_position, hit_instance, hit_normal)
    local tool = handle and handle.Parent
    local remote = tool and (tool:FindFirstChild("RemoteEvent") or tool:FindFirstChild("Server"))
    if remote and remote:IsA("RemoteEvent") then
        remote:FireServer("Shoot", hit_position)
    end
end
local hoodcustoms_shot_index = 0
local hoodcustoms_empty_debounce = false
local hoodcustoms_gun_data = {
    ["[Revolver]"] = { cooldown = 0.2, slowdown_time = 0.2, damage = 35, headshot_damage = 70 },
    ["[DoubleBarrel]"] = { cooldown = 0.4, slowdown_time = 0.4, damage = 20, headshot_damage = 40, is_shotgun = true },
    ["[TacticalShotgun]"] = { cooldown = 0.7, slowdown_time = 0.6, damage = 17, headshot_damage = 34, is_shotgun = true },
    ["[Shotgun]"] = { cooldown = 1.35, slowdown_time = 1.35, damage = 20, headshot_damage = 40, is_shotgun = true },
    ["[SMG]"] = { cooldown = 0.07, slowdown_time = 0.76, damage = 10, headshot_damage = 18, auto = true },
    ["[Silencer]"] = { cooldown = 0.5, slowdown_time = 0.4, damage = 32, headshot_damage = 64 },
    ["[Flintlock]"] = { cooldown = 0.2, slowdown_time = 0.2, damage = 60, headshot_damage = 100 },
}
local hoodcustoms_pellet_offsets = {}
do
    local tilt = math.rad(8)
    local cos_tilt, sin_tilt = math.cos(tilt), math.sin(tilt)
    for _, point in ipairs({
        Vector2.new(0, 0),
        Vector2.new(1.5, 0),
        Vector2.new(-1.5, 0),
        Vector2.new(0, 3),
        Vector2.new(0, -3),
    }) do
        table.insert(
            hoodcustoms_pellet_offsets,
            Vector2.new(math.tan(math.rad(point.X * cos_tilt - point.Y * sin_tilt)), math.tan(math.rad(point.X * sin_tilt + point.Y * cos_tilt)))
        )
    end
end
local hoodcustoms_beam_colors = {
    ["None"] = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 242, 90)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 209, 41)),
    }),
    ["Red"] = ColorSequence.new(Color3.fromRGB(255, 0, 0)),
    ["Blue"] = ColorSequence.new(Color3.fromRGB(0, 170, 255)),
    ["Orange"] = ColorSequence.new(Color3.fromRGB(255, 85, 0)),
    ["Green"] = ColorSequence.new(Color3.fromRGB(0, 255, 0)),
    ["Arctic"] = ColorSequence.new(Color3.fromRGB(170, 255, 255)),
    ["Blacksteel Dragon"] = ColorSequence.new(Color3.fromRGB(85, 170, 255)),
    ["Black Cat"] = ColorSequence.new(Color3.fromRGB(41, 255, 36)),
    ["Cupid"] = ColorSequence.new(Color3.fromRGB(237, 148, 255)),
    ["Beta"] = ColorSequence.new(Color3.fromRGB(255, 102, 204)),
    ["Hallows"] = ColorSequence.new(Color3.fromRGB(255, 120, 2)),
    ["Kirumi"] = ColorSequence.new(Color3.fromRGB(160, 92, 255)),
    ["Kitty"] = ColorSequence.new(Color3.fromRGB(237, 148, 255)),
    ["Black"] = ColorSequence.new(Color3.fromRGB(0, 0, 0)),
    ["White"] = ColorSequence.new(Color3.fromRGB(255, 255, 255)),
}
local function hoodcustoms_can_interact(body_effects)
    if not body_effects then return false end
    local parent = body_effects.Parent
    if not parent then return false end
    local attacking = body_effects:FindFirstChild("Attacking_CLIENT")
    local reloading = body_effects:FindFirstChild("Reloading_CLIENT")
    local frozen = body_effects:FindFirstChild("FROZEN")
    local knocked = body_effects:FindFirstChild("K.O")
    local grabbed = body_effects:FindFirstChild("Grabbed")
    if not (attacking and reloading and frozen and knocked and grabbed) then return false end
    if frozen.Value == true or knocked.Value == true then return false end
    if attacking.Value == true or reloading.Value == true then return false end
    if grabbed.Value ~= nil then return false end
    if parent:FindFirstChild("GRABBING_CONSTRAINT") then return false end
    local anticheat = body_effects:FindFirstChild("AnticheatEffects")
    local suspended = anticheat and anticheat:FindFirstChild("INTERACTION_SUSPENDED")
    if suspended and suspended.Value - workspace:GetServerTimeNow() > 0 then return false end
    local torso = parent:FindFirstChild("UpperTorso") or parent:FindFirstChild("Torso")
    if torso and torso:FindFirstChild("RootEffect") then return false end
    return true
end
local function hoodcustoms_empty_click(tool)
    if hoodcustoms_empty_debounce then return end
    hoodcustoms_empty_debounce = true
    local handle = tool and tool:FindFirstChild("Handle")
    local no_ammo = handle and handle:FindFirstChild("NoAmmo")
    if no_ammo then no_ammo:Play() end
    local main_event = replicated_storage:FindFirstChild("MainEvent")
    if main_event then main_event:FireServer("GunEmpty") end
    task.delay(0.5, function()
        hoodcustoms_empty_debounce = false
    end)
end
local function hoodcustoms_get_pellets(origin, aim, is_shotgun)
    if is_shotgun ~= true then
        return { (aim - origin).Unit }
    end
    local aim_cf = CFrame.new(origin, aim)
    local look, right, up = aim_cf.LookVector, aim_cf.RightVector, aim_cf.UpVector
    local pellets = {}
    for index, offset in ipairs(hoodcustoms_pellet_offsets) do
        pellets[index] = (look + right * offset.X + up * offset.Y).Unit
    end
    return pellets
end
local function hoodcustoms_draw_tracer(origin, end_pos, skin)
    local template = replicated_storage:FindFirstChild("BULLET_RAYS")
    if not template then return nil end
    local ray = template:Clone()
    ray.Position = origin
    local a0 = ray:FindFirstChild("START_ATTACHMENT")
    local a1 = ray:FindFirstChild("END_ATTACHMENT")
    if a0 then a0.WorldPosition = origin end
    if a1 then a1.WorldPosition = end_pos end
    local ignored = workspace:FindFirstChild("Ignored") or workspace
    ray.Parent = ignored
    local beam = ray:FindFirstChild("GunBeam")
    if beam and skin and hoodcustoms_beam_colors[skin] then
        beam.Color = hoodcustoms_beam_colors[skin]
    end
    debris:AddItem(ray, 0.4)
    return ray
end
local function hoodcustoms_flash_muzzle(tool)
    local handle = tool and tool:FindFirstChild("Handle")
    if not handle then return end
    local particles = handle:FindFirstChild("SHOOT_BBGUI_PARTICLE")
    if particles then
        for _, emitter in ipairs(particles:GetChildren()) do
            if emitter:IsA("ParticleEmitter") then
                emitter:Emit(emitter:GetAttribute("EmitCount") or 1)
            end
        end
    end
end
function shooters.hoodcustoms(handle, muzzle_pos, hit_position, hit_instance, hit_normal)
    local remote = game_support.get_remote("MainEvent")
    if not remote then return end
    hoodcustoms_shot_index = hoodcustoms_shot_index + 1
    local hits = {}
    if hit_instance then
        local model = hit_instance:IsA("Model") and hit_instance or (hit_instance.Parent and hit_instance.Parent:IsA("Model") and hit_instance.Parent or hit_instance:FindFirstAncestorOfClass("Model"))
        table.insert(hits, { PELLET = 1, MODEL = model, PART = hit_instance, POSITION = hit_position })
    end
    remote:FireServer("Shoot", { ORIGIN = muzzle_pos, AIM = hit_position, INDEX = hoodcustoms_shot_index, HITS = hits })
end
function shooters.voidfalls(handle, muzzle_pos, hit_position)
    local remote = game_support.get_remote("voidfalls")
    if not remote then return end
    remote:FireServer("MOUSE", hit_position or muzzle_pos)
end
function game_support.shoot(handle, muzzle_pos, hit_position, hit_instance, hit_normal, server_time, pellet_index, spread_counter)
    local profile = game_support.current
    if not profile then
        shooters.dahood(handle, muzzle_pos, hit_position, hit_instance, hit_normal, server_time, pellet_index, spread_counter)
        return true
    end
    local shooter = shooters[profile.method]
    if not shooter then return false end
    if profile.server_time_for_all and not server_time then
        server_time = workspace:GetServerTimeNow()
    end
    shooter(handle, muzzle_pos, hit_position, hit_instance, hit_normal, server_time, pellet_index, spread_counter)
    return true
end
pcall(function() game_support.detect() end)
local function is_rage_mode_active()
    local rage_cfg = config["Rage Mode"] or {}
    local enabled = rage_cfg["Enabled"]
    if enabled ~= nil then return enabled == true end
    return rage_cfg["enabled"] == true
end
local function is_real_da_hood()
    local cur = game_support.get_current()
    if cur and (cur.name == "da hood" or cur.name == "da hood vc") then
        return true
    end
    if game.PlaceId == 2788229376 or game.PlaceId == 7213786345 or game.PlaceId == 16033173781 then
        return true
    end
    if game_support.is("da hood") and not game_support.is("das hood") then
        return true
    end
    return false
end
local function get_ping()
    local perf = stats:FindFirstChild("PerformanceStats")
    local ping_stat = perf and perf:FindFirstChild("Ping")
    if ping_stat then return ping_stat:GetValue() end
    local net = stats:FindFirstChild("Network")
    local s_item = net and net:FindFirstChild("ServerStatsItem")
    local data_ping = s_item and s_item:FindFirstChild("Data Ping")
    if data_ping then return data_ping:GetValue() end
    return 60
end
local wallbang = {
    reach = 24,
    cache_time = 0.1,
    miss_cache_time = 0.25,
    parts = { "Head", "UpperTorso", "Torso", "LowerTorso" },
    surface_offset = 0.1,
    rings = { 2, 4, 6, 8, 10, 13, 16, 20, 24 },
    spokes = 12,
    refine = 5,
    struck = setmetatable({}, { __mode = "k" }),
    cache = setmetatable({}, { __mode = "k" }),
    clear_params = RaycastParams.new(),
}
wallbang.clear_params.FilterType = Enum.RaycastFilterType.Exclude
wallbang.clear_params.IgnoreWater = true
function wallbang.supported()
    local cur = game_support.get_current()
    return cur ~= nil and not cur.updater and cur.rewrite_gun ~= false
end
function wallbang.enabled()
    if not wallbang.supported() then return false end
    local mods = config["Weapon Modifications"] or {}
    local wb = mods["Wallbang"] or {}
    return wb["Enabled"] == true or wb["enabled"] == true
end
function wallbang.fire_on_wallbang()
    if not wallbang.supported() then return false end
    local mods = config["Weapon Modifications"] or {}
    local wb = mods["Wallbang"] or {}
    return wb["Fire On Wallbang"] == true or wb["fire_on_wallbang"] == true
end
function wallbang.active()
    return wallbang.enabled() or wallbang.fire_on_wallbang()
end
function wallbang.limit(target_char)
    local root = target_char and target_char:FindFirstChild("HumanoidRootPart")
    local speed = root and root.AssemblyLinearVelocity.Magnitude or 0
    if speed ~= speed then speed = 0 end
    local ping = (get_ping() or 0) / 1000
    return math.max(wallbang.reach - math.min(speed, 60) * ping, wallbang.reach * 0.5)
end
function wallbang.probe(muzzle_pos, point, target_char)
    local hit = workspace:Raycast(muzzle_pos, point - muzzle_pos, wallbang.clear_params)
    if not hit then
        return point, true
    end
    local struck = hit.Instance
    local known = wallbang.struck
    local kind = known[struck]
    if kind == nil then
        if struck:IsDescendantOf(target_char) then
            kind = struck:IsA("BasePart") and struck.Parent == target_char and struck or true
        else
            local owner = struck:FindFirstAncestorOfClass("Model")
            kind = (owner and players:GetPlayerFromCharacter(owner)) and false or 0
        end
        known[struck] = kind
    end
    if kind == false then
        return nil, false
    end
    if kind == 0 then
        return hit.Position + hit.Normal * wallbang.surface_offset, false
    end
    return hit.Position, true, kind ~= true and kind or nil
end
function wallbang.search(muzzle_pos, target_char, impact, range, led)
    if not target_char or not impact then return nil, nil end
    local limit = led and wallbang.reach or wallbang.limit(target_char)
    wallbang.clear_params.FilterDescendantsInstances = { local_player.Character, workspace.CurrentCamera }
    table.clear(wallbang.struck)
    local back = muzzle_pos - impact
    if back.Magnitude <= 1e-4 then return nil, nil end
    back = back.Unit
    local side = back:Cross(Vector3.new(0, 1, 0))
    side = side.Magnitude > 1e-4 and side.Unit or Vector3.new(1, 0, 0)
    local up = side:Cross(back).Unit
    local best, best_gap, best_part, best_angle, best_ring
    local function consider(point, part, angle, ring)
        if not point or (range and (point - muzzle_pos).Magnitude > range) then return end
        local gap = (point - impact).Magnitude
        if gap <= limit and (not best_gap or gap < best_gap) then
            best, best_gap, best_part, best_angle, best_ring = point, gap, part, angle, ring
        end
    end
    local function spoke(angle)
        return up * math.cos(angle) + side * math.sin(angle)
    end
    local point, _, part = wallbang.probe(muzzle_pos, impact, target_char)
    consider(point, part)
    local step = 2 * math.pi / wallbang.spokes
    for ring, radius in ipairs(wallbang.rings) do
        if best_gap and best_gap <= radius then
            break
        end
        for index = 0, wallbang.spokes - 1 do
            local angle = index * step
            local spot, open, landed = wallbang.probe(muzzle_pos, impact + spoke(angle) * radius, target_char)
            consider(spot, landed, open and angle or nil, ring)
        end
    end
    if best_angle and best_ring then
        local angle, direction = best_angle, spoke(best_angle)
        local low, high = wallbang.rings[best_ring - 1] or 0, wallbang.rings[best_ring]
        for _ = 1, wallbang.refine do
            local mid = (low + high) * 0.5
            local spot, open, landed = wallbang.probe(muzzle_pos, impact + direction * mid, target_char)
            if open then
                high = mid
                consider(spot, landed, angle, best_ring)
            else
                low = mid
            end
        end
    end
    return best, best_part
end
function wallbang.blocked(muzzle_pos, target_char)
    if not muzzle_pos or not target_char then return false end
    wallbang.clear_params.FilterDescendantsInstances = { local_player.Character, workspace.CurrentCamera }
    local found = false
    for _, name in ipairs(wallbang.parts) do
        local part = target_char:FindFirstChild(name)
        if part and part:IsA("BasePart") then
            found = true
            local result = workspace:Raycast(muzzle_pos, part.Position - muzzle_pos, wallbang.clear_params)
            if not result or result.Instance:IsDescendantOf(target_char) then
                return false
            end
        end
    end
    return found
end
function wallbang.hittable(muzzle_pos, target_char, range)
    if not wallbang.active() then return nil end
    if not target_char or not target_char.Parent or not muzzle_pos then return nil end
    local now = os.clock()
    local cached = wallbang.cache[target_char]
    if cached
        and (cached.range == range or math.abs(cached.range - range) < 1)
        and now >= cached.time
        and now - cached.time < (cached.part and wallbang.cache_time or wallbang.miss_cache_time)
    then
        return cached.part
    end
    wallbang.clear_params.FilterDescendantsInstances = { local_player.Character, workspace.CurrentCamera }
    local result = nil
    for _, part in ipairs(target_char:GetChildren()) do
        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" and (part.Position - muzzle_pos).Magnitude <= range then
            local blocker = workspace:Raycast(muzzle_pos, part.Position - muzzle_pos, wallbang.clear_params)
            if not blocker or blocker.Instance:IsDescendantOf(target_char) then
                result = part
                break
            end
        end
    end
    if not result then
        for _, name in ipairs(wallbang.parts) do
            local part = target_char:FindFirstChild(name)
            if part and part:IsA("BasePart") and wallbang.search(muzzle_pos, target_char, part.Position, range) then
                result = part
                break
            end
        end
    end
    if not cached then
        cached = {}
        wallbang.cache[target_char] = cached
    end
    cached.range, cached.time, cached.part = range, now, result
    return result
end
local future = {
    motion = setmetatable({}, { __mode = "k" }),
    pings = {},
    ping_value = nil,
    ping_time = 0,
    frame_time = nil,
    ring_size = 48,
    tune = {
        send_delay = 0.04,
        ping_factor = 1.5,
        frame_factor = 1.0,
        max_lead_time = 0.5,
        short_window = 0.08,
        long_window = 0.16,
        max_speed = 1200,
        trust_speed = 300,
        max_accel = 300,
        max_turn = 9,
        turn_min = 0.6,
        min_speed = 3,
        arc_min_speed = 6,
        arc_limit = 0.4,
        max_correction = 6,
        conf_floor = 0.15,
        blend = 0.3,
    },
}

function future.ping()
    local now = os.clock()
    if not future.ping_time or now < future.ping_time or now - future.ping_time >= 0.1 then
        future.ping_time = now
        local ok, value = pcall(function()
            return stats.Network.ServerStatsItem["Data Ping"]:GetValue()
        end)
        if ok and tonumber(value) then
            table.insert(future.pings, tonumber(value) / 1000)
            while #future.pings > 9 do table.remove(future.pings, 1) end
            local sorted = {}
            for _, p in ipairs(future.pings) do table.insert(sorted, p) end
            table.sort(sorted)
            local n = #sorted
            local mid = math.floor(n / 2) + 1
            if n % 2 == 1 then
                future.ping_value = sorted[mid]
            else
                future.ping_value = (sorted[mid - 1] + sorted[mid]) * 0.5
            end
        end
    end
    return future.ping_value or 0
end

function future.lead(scale)
    local frame = future.frame_time or 1 / 60
    local base = future.tune.send_delay + future.tune.ping_factor * future.ping() + future.tune.frame_factor * frame
    return math.clamp(base * (tonumber(scale) or 1), 0, future.tune.max_lead_time)
end

function future.push(state, now, pos)
    local slot = future.ring_size > 0 and state.head % future.ring_size + 1 or 1
    state.head = slot
    local entry = state.ring[slot]
    if entry then
        entry.t = now
        entry.pos = pos
    else
        state.ring[slot] = { t = now, pos = pos }
    end
    if state.count < future.ring_size then
        state.count = state.count + 1
    end
end

function future.fit(state, now, window)
    local n = 0
    local sum_t, sum_tt = 0, 0
    local sum_p, sum_tp = Vector3.new(), Vector3.new()
    for i = 0, state.count - 1 do
        local idx = (state.head - 1 - i) % future.ring_size + 1
        local entry = state.ring[idx]
        if not entry then break end
        local age = now - entry.t
        if age < 0 or age > window then break end
        local dt = -age
        n = n + 1
        sum_t = sum_t + dt
        sum_tt = sum_tt + dt * dt
        sum_p = sum_p + entry.pos
        sum_tp = sum_tp + entry.pos * dt
    end
    if n < 2 then return nil, n, 0 end
    local den = n * sum_tt - sum_t * sum_t
    if den < 1e-7 then return nil, n, 0 end
    local vel = (sum_tp * n - sum_p * sum_t) / den
    if vel ~= vel then return nil, n, 0 end
    local anchor = (sum_p - vel * sum_t) / n
    local residual = 0
    for i = 0, state.count - 1 do
        local idx = (state.head - 1 - i) % future.ring_size + 1
        local entry = state.ring[idx]
        if not entry then break end
        local age = now - entry.t
        if age < 0 or age > window then break end
        local err = (entry.pos - (anchor - vel * age)).Magnitude
        if err > residual then residual = err end
    end
    return vel, n, residual
end

function future.reset(state, now, pos, vel)
    state.ring = {}
    state.head = 1
    state.count = 1
    state.ring[1] = { t = now, pos = pos }
    state.t = now
    state.pos = pos
    state.v = vel
    state.a = Vector3.new()
    state.w = 0
    state.conf = 1
    state.coh = 1
    state.vel_ema = Vector3.new(vel.X, 0, vel.Z)
    state.sp_ema = math.sqrt(vel.X * vel.X + vel.Z * vel.Z)
    state.turn_v = vel
    state.turn_t = now
    state.airborne = math.abs(vel.Y) > 8
end

function future.sample(root)
    if not root or not root.Parent then return end
    local now = os.clock()
    local pos = root.Position
    local raw = root.AssemblyLinearVelocity
    if pos ~= pos or raw ~= raw then return end
    local state = future.motion[root]
    if not state then
        state = {}
        future.motion[root] = state
        future.reset(state, now, pos, raw)
        return
    end
    local step = now - state.t
    if step < 0.008 then return end
    if step > 0.5 or (pos - state.pos).Magnitude > math.max(30, future.tune.trust_speed * step) then
        future.reset(state, now, pos, raw)
        return
    end
    future.push(state, now, pos)
    local short_v, short_n = future.fit(state, now, future.tune.short_window)
    local long_v, long_n = future.fit(state, now, future.tune.long_window)
    local vel
    if short_v and short_n >= 3 then
        vel = short_v
    elseif long_v and long_n >= 3 then
        vel = long_v
    elseif raw.Magnitude > 0.1 and raw.Magnitude < future.tune.max_speed then
        vel = raw
    else
        vel = (pos - state.pos) / step
    end
    local raw_speed = raw.Magnitude
    if raw_speed > 2 and raw_speed < future.tune.max_speed then
        local fit_speed = vel.Magnitude
        if fit_speed < raw_speed * 0.55 then
            vel = vel:Lerp(raw, 0.5)
        elseif fit_speed < raw_speed then
            vel = vel:Lerp(raw, 0.2)
        elseif fit_speed > raw_speed * 1.6 then
            vel = vel:Lerp(raw, 0.35)
        end
    end
    if vel.Magnitude > future.tune.max_speed then
        future.reset(state, now, pos, raw)
        return
    end
    local accel = Vector3.new()
    if short_v and long_v and short_n >= 3 and long_n >= 3 then
        local span = math.max(future.tune.long_window - future.tune.short_window, 0.02)
        accel = (short_v - long_v) / span
        local magnitude = accel.Magnitude
        if magnitude > future.tune.max_accel then
            accel = accel * (future.tune.max_accel / magnitude)
        end
    end
    local accel_err = (accel - state.a).Magnitude / future.tune.max_accel
    local flat = Vector3.new(vel.X, 0, vel.Z)
    local turn, turn_err = nil, 0
    local prev = state.turn_v
    if prev then
        local prev_flat = Vector3.new(prev.X, 0, prev.Z)
        local prev_speed, speed = prev_flat.Magnitude, flat.Magnitude
        if prev_speed > 2 and speed > 2 then
            local dot = prev_flat.X * flat.X + prev_flat.Z * flat.Z
            local cross = prev_flat.X * flat.Z - prev_flat.Z * flat.X
            local angle = math.atan2(cross, dot)
            local delta = math.max(now - state.turn_t, 0.001)
            turn = math.clamp(angle / delta, -future.tune.max_turn, future.tune.max_turn)
        end
    end
    if turn then
        turn_err = math.abs(turn - state.w) / future.tune.max_turn
        state.w = state.w + (turn - state.w) * future.tune.blend
    else
        state.w = state.w * (1 - future.tune.blend)
    end
    state.turn_v = vel
    state.turn_t = now
    state.a = state.a:Lerp(accel, future.tune.blend)
    local conf_target = math.clamp(1 - accel_err - turn_err, future.tune.conf_floor, 1)
    state.conf = state.conf + (conf_target - state.conf) * 0.25
    local blend = 1 - math.exp(-step / 0.1)
    state.vel_ema = state.vel_ema:Lerp(flat, blend)
    state.sp_ema = state.sp_ema + (flat.Magnitude - state.sp_ema) * blend
    if state.sp_ema > 0.1 then
        state.coh = math.clamp(state.vel_ema.Magnitude / state.sp_ema, 0, 1)
    else
        state.coh = 1
    end
    state.v = vel
    state.t = now
    state.pos = pos
    state.airborne = math.abs(raw.Y) > 8 or math.abs(vel.Y) > 8
end

function future.horizontal(state, lead)
    local vel = state.v
    local flat = Vector3.new(vel.X, 0, vel.Z)
    local speed = flat.Magnitude
    if speed < future.tune.min_speed then return Vector3.new() end
    local turn = state.w
    if speed >= future.tune.arc_min_speed and math.abs(turn) >= future.tune.turn_min and state.coh >= 0.5 then
        local span = math.clamp(lead, 0, future.tune.arc_limit)
        local tangent = flat / speed
        local normal = Vector3.new(-tangent.Z, 0, tangent.X)
        local sweep = turn * span
        return tangent * (speed * math.sin(sweep) / turn) + normal * (speed * (1 - math.cos(sweep)) / turn)
    end
    local accel = Vector3.new(state.a.X, 0, state.a.Z)
    return flat * lead + accel * 0.5 * lead * lead
end

function future.vertical(state, lead)
    local vel = state.v
    if state.airborne then
        local gravity = workspace.Gravity or 196.2
        return vel.Y * lead - 0.5 * gravity * lead * lead
    end
    return vel.Y * lead + math.clamp(state.a.Y * 0.5 * lead * lead, -8, 3)
end

function future.offset(character, root, scale)
    if not root or not character then return Vector3.new() end
    local now = os.clock()
    local state = future.motion[root]
    if not state or now - state.t > 0.12 then
        future.sample(root)
        state = future.motion[root]
    end
    if not state then return Vector3.new() end
    local lead = future.lead(scale)
    if lead <= 0.001 then return Vector3.new() end
    local vel = state.v
    local flat = Vector3.new(vel.X, 0, vel.Z)
    local speed = flat.Magnitude
    if speed < future.tune.min_speed and math.abs(vel.Y) < 2 then return Vector3.new() end
    if speed > future.tune.max_speed then return Vector3.new() end
    local predicted = future.horizontal(state, lead) + Vector3.new(0, future.vertical(state, lead), 0)
    local linear = Vector3.new(flat.X, vel.Y, flat.Z) * lead
    local correction = predicted - linear
    local confidence = math.clamp(state.conf * math.clamp(state.coh, 0.25, 1), 0, 1)
    correction = correction * confidence
    local cap = future.tune.max_correction * math.max(tonumber(scale) or 1, 0.25)
    if correction.Magnitude > cap then
        correction = correction.Unit * cap
    end
    local result = linear + correction
    if result ~= result then return Vector3.new() end
    if result.Magnitude < 0.05 then return Vector3.new() end
    return result
end

function future.gun_active(tool_name)
    local mods = config["Weapon Modifications"] or {}
    local fcfg = mods["Future"]
    if type(fcfg) ~= "table" then return nil end
    if not (fcfg["Enabled"] == true or fcfg["enabled"] == true) then return nil end
    local guns = fcfg["Guns"] or fcfg["guns"] or {}
    local gun = guns[tool_name]
    if type(gun) == "table" and (gun["Enabled"] == true or gun["enabled"] == true) then return gun end
    return nil
end

function future.scale(gun)
    return math.max(tonumber(gun and (gun["Scale"] or gun["scale"])) or 1, 0)
end

function future.intercept(target_player, root, hit_position, hit_part, tool)
    if not target_player or not target_player.Character or not root or not hit_position then return hit_position end
    local gun = future.gun_active(tool and tool.Name or "")
    if not gun then return hit_position end
    local offset = future.offset(target_player.Character, root, future.scale(gun))
    local final = hit_position + offset
    if hit_part then
        final = final:Lerp(hit_part.Position + offset, 0.3)
    end
    if final ~= final then return hit_position end
    return final
end

do
    local last_beat = os.clock()
    game:GetService("RunService").Heartbeat:Connect(function()
        local beat_now = os.clock()
        future.frame_time = math.clamp(beat_now - last_beat, 0, 0.25)
        last_beat = beat_now
        local mods = config["Weapon Modifications"] or {}
        local fcfg = mods["Future"]
        if type(fcfg) ~= "table" or not (fcfg["Enabled"] == true or fcfg["enabled"] == true) then return end
        for _, p in ipairs(players:GetPlayers()) do
            if p ~= local_player and p.Character then
                local root = p.Character:FindFirstChild("HumanoidRootPart")
                if root then future.sample(root) end
            end
        end
    end)
end
local function build_esp_engine_view(visuals)
    local esp = visuals and visuals["ESP"] or nil
    local fonts = visuals and visuals["Fonts"] or {}
    if type(esp) ~= "table" then return {} end
    local targeting = esp["Targeting"] or esp["targeting"] or {}
    local names = esp["Names"] or esp["names"] or esp["Name"] or esp["name"] or {}
    local health = esp["Health"] or esp["health"] or {}
    local armor = esp["Armor"] or esp["armor"] or {}
    local fn = fonts["ESP Names"] or fonts["esp_names"] or { "Custom", "Proggy Clean", 13 }
    local fnum = fonts["ESP Numbers"] or fonts["esp_numbers"] or { "Custom", "Smallest Pixel-7", 9 }
    local general = config["General"] or {}
    local mode = general["Targeting"] or "Target"
    local target_color = (mode == "Automatic") and (targeting["Automatic"] or targeting["automatic"] or Color3.fromRGB(255, 170, 200)) or (targeting["Target"] or targeting["target"] or Color3.fromRGB(255, 170, 200))
    local position_map = { left = "Left", right = "Right", top = "Top", bottom = "Bottom" }
    local h_mode = tostring(health["Mode"] or health["mode"] or "All"):lower()
    local a_mode = tostring(armor["Mode"] or armor["mode"] or "All"):lower()
    local name_position = position_map[tostring(names["Position"] or names["position"] or names["Side"] or names["side"] or "Top"):lower()] or "Top"
    local name_table = {
        Enabled = names["Enabled"] == true or names["enabled"] == true,
        Size = tonumber(fn[3]) or 13,
        Position = name_position,
        Side = name_position,
        Type = "DisplayName",
        Transparency = 0,
        Colors = {
            ["Normal Color"] = esp["Color"] or esp["color"] or Color3.fromRGB(255, 255, 255),
            ["Target Color"] = target_color,
        },
    }
    return {
        Enabled = esp["Enabled"] == true or esp["enabled"] == true,
        Numbers = esp["Numbers"] == true or esp["numbers"] == true,
        Target = { Value = "All" },
        Name = name_table,
        Names = name_table,
        Health = {
            Enabled = health["Enabled"] == true or health["enabled"] == true,
            Target = (h_mode == "current target") and "Current Target" or "All",
            All = { Distance = math.huge },
            Position = position_map[tostring(health["Position"] or health["position"] or "Left"):lower()] or "Left",
            Color = Color3.fromRGB(135, 252, 124),
            Type = "Dynamic",
            Dynamic = {
                ["Color 1"] = Color3.fromRGB(135, 252, 124),
                ["Color 2"] = Color3.fromRGB(255, 0, 0),
                ["Color 3"] = Color3.fromRGB(255, 255, 255),
                Color1 = Color3.fromRGB(135, 252, 124),
                Color2 = Color3.fromRGB(255, 0, 0),
                Color3 = Color3.fromRGB(255, 255, 255),
            },
            Color1 = Color3.fromRGB(135, 252, 124),
            Color2 = Color3.fromRGB(255, 0, 0),
            Color3 = Color3.fromRGB(255, 255, 255),
            ["Show Text"] = esp["Numbers"] == true or esp["numbers"] == true,
            ShowText = esp["Numbers"] == true or esp["numbers"] == true,
            TextSize = tonumber(fnum[3]) or 9,
            Font = fnum[2] or "Smallest Pixel-7",
            ["Non Target Size"] = health["Non Target Size"] or health["non target size"] or health["Non-Target Size"] or health["Non-Target Bar Length"] or health["NonTargetBarLength"] or 30,
            ["Target Size"] = tonumber(health["Target Size"] or health["target size"] or health["Target Bar Length"] or health["TargetBarLength"]) or 75,
            ["Target Bar Length"] = tonumber(health["Target Size"] or health["target size"] or health["Target Bar Length"] or health["TargetBarLength"]) or 75,
            ["Non-Target Bar Length"] = health["Non Target Size"] or health["non target size"] or health["Non-Target Size"] or health["Non-Target Bar Length"] or health["NonTargetBarLength"] or 30,
            Size = (health and (health.Size or health.size)) or (esp and esp.Size and (esp.Size.Health or esp.Size.health)) or {
                Mode = "Manual",
                ["Non Target Size"] = 30,
                ["Target Size"] = 75,
            },
        },
        Armor = {
            Enabled = armor["Enabled"] == true or armor["enabled"] == true,
            Target = (a_mode == "current target") and "Current Target" or "All",
            All = { Distance = math.huge },
            Position = position_map[tostring(armor["Position"] or armor["position"] or "Right"):lower()] or "Right",
            Color = Color3.fromRGB(0, 162, 255),
            Width = 2,
            Gap = 2,
            Size = (armor and (armor.Size or armor.size)) or (esp and esp.Size and (esp.Size.Armor or esp.Size.armor)) or {
                Mode = "Manual",
                ["Non Target Size"] = 30,
                ["Target Size"] = 75,
            },
        },
        Size = esp and (esp.Size or esp.size) or {
            Health = { Mode = "Manual", ["Non Target Size"] = 30, ["Target Size"] = 75 },
            Armor = { Mode = "Manual", ["Non Target Size"] = 30, ["Target Size"] = 75 },
        },
        Font = {
            Value = fn[2] or "Proggy Clean",
            Size = tonumber(fn[3]) or 13,
            Health = fnum[2] or "Smallest Pixel-7",
            ["Health Size"] = tonumber(fnum[3]) or 9,
        },
    }
end
local extras = { mod_checks = {} }
function extras.notify(title, text)
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", { Title = title, Text = text, Duration = 5 })
    end)
end
function extras.mod_config()
    local ex = config["Extras"] or {}
    return ex["Mod Detector"] or ex["mod_detector"] or {}
end
function extras.report_config()
    local ex = config["Extras"] or {}
    return ex["Report Detector"] or ex["report_detector"] or {}
end
function extras.check_moderator(p)
    if not p or p == local_player or not p.Parent then return end
    if extras.mod_checks[p] ~= nil then return end
    local ok, is_mod = pcall(function()
        return p:IsInGroup(17215700)
    end)
    if not ok or not p.Parent then return end
    if is_mod ~= true then
        extras.mod_checks[p] = false
        return
    end
    extras.mod_checks[p] = true
    local cfg = extras.mod_config()
    local action = tostring(cfg["Action"] or cfg["action"] or ""):lower()
    if action == "kick" then
        local_player:Kick("moderator detected: " .. tostring(p.Name))
    elseif action == "notify" then
        extras.notify("mod detector", "moderator detected: " .. tostring(p.Name))
    end
end
function extras.setup()
    players.PlayerRemoving:Connect(function(p)
        extras.mod_checks[p] = nil
    end)
    task.spawn(function()
        while true do
            local cfg = extras.mod_config()
            if cfg["Enabled"] == true or cfg["enabled"] == true then
                for _, p in ipairs(players:GetPlayers()) do
                    pcall(function() extras.check_moderator(p) end)
                end
            end
            task.wait(3)
        end
    end)
    task.spawn(function()
        local data_folder = local_player:WaitForChild("DataFolder", 10)
        if not data_folder then return end
        local reporters = data_folder:WaitForChild("Reporters", 10)
        if not reporters then return end
        local main_event = replicated_storage:WaitForChild("MainEvent", 10)
        if not main_event then return end
        reporters.ChildAdded:Connect(function(child)
            if not child:IsA("StringValue") then return end
            local cfg = extras.report_config()
            if not (cfg["Enabled"] == true or cfg["enabled"] == true) then return end
            local user_id = tonumber(child.Name)
            local username = child.Value
            if (cfg["Report Back"] == true or cfg["report_back"] == true) and user_id then
                pcall(function()
                    main_event:FireServer("REPORT_PLAYER", user_id, "AimManipulation")
                end)
                extras.notify("report detector", "report sent")
            end
            local action = tostring(cfg["Action"] or cfg["action"] or ""):lower()
            if action == "kick" then
                local_player:Kick("you've been reported by: " .. tostring(username))
            elseif action == "notify" then
                extras.notify("report detector", tostring(username) .. " reported you")
            end
        end)
    end)
end
extras.setup()
local script_connections = {}
local function track_connection(conn)
    if conn then
        table.insert(script_connections, conn)
    end
    return conn
end
if not LPH_OBFUSCATED then
    LPH_JIT = LPH_JIT or function(...) return ... end
    LPH_JIT_MAX = LPH_JIT_MAX or function(...) return ... end
    LPH_NO_VIRTUALIZE = LPH_NO_VIRTUALIZE or function(...) return ... end
    LPH_ENCRYPT_STRINGS = LPH_ENCRYPT_STRINGS or function(...) return ... end
    LPH_CRASH = LPH_CRASH or function() end
end
if not WYNFUSCATED then
    WYNF_JIT = WYNF_JIT or function(...) return ... end
    WYNF_JIT_MAX = WYNF_JIT_MAX or function(...) return ... end
    WYNF_NO_VIRTUALIZE = WYNF_NO_VIRTUALIZE or function(...) return ... end
    WYNF_ENCRYPT_STRINGS = WYNF_ENCRYPT_STRINGS or function(...) return ... end
end
local games = {
    service_cache = {},
    registry = {},
    by_game_id = {},
    current_def = nil,
}
function games.get_service_cached(service_name)
    local cached = games.service_cache[service_name]
    if cached ~= nil then return cached end
    local ok, svc = pcall(game.GetService, game, service_name)
    if ok and svc then
        games.service_cache[service_name] = svc
        return svc
    end
    return nil
end
function games.resolve_root_token(token)
    if type(token) ~= "string" then return nil end
    local lower = string.lower(token)
    if lower == "game" or lower == "workspace" then return workspace end
    if lower == "players" then return players end
    return games.get_service_cached(token)
end
function games.resolve_path(root, segments, options)
    if not root or type(segments) ~= "table" then return nil, "bad_args" end
    local cur = root
    local step_timeout_default = (options and (options.Timeout or options.StepTimeout)) or 8
    for index, name in ipairs(segments) do
        if type(name) ~= "string" or name == "" then continue end
        local step_timeout = step_timeout_default
        if options and options.Timeouts and options.Timeouts[index] then
            step_timeout = options.Timeouts[index]
        end
        if options and options.Wait then
            cur = cur:WaitForChild(name, step_timeout)
        else
            cur = cur:FindFirstChild(name)
        end
        if not cur then return nil, name end
    end
    return cur, nil
end
function games.try_paths_from_spec(root_token, path_segments, options)
    local root = games.resolve_root_token(root_token or "ReplicatedStorage")
    if not root then return nil end
    return select(1, games.resolve_path(root, path_segments, options))
end
function games.get_remote(definition, logical_key, options)
    if not definition or type(definition.Remotes) ~= "table" then return nil end
    local spec = definition.Remotes[logical_key]
    if type(spec) ~= "table" or type(spec.Path) ~= "table" then return nil end
    local inst = games.try_paths_from_spec(spec.Root, spec.Path, {
        Wait = options and options.Wait,
        Timeout = (options and options.Timeout) or spec.Timeout or 10,
        Timeouts = options and options.Timeouts or spec.Timeouts
    })
    if not inst then return nil end
    if spec.ClassName and inst.ClassName ~= spec.ClassName then return nil end
    return inst
end
function games.register(definition)
    if type(definition) ~= "table" or type(definition.Name) ~= "string" then return false end
    table.insert(games.registry, definition)
    if type(definition.GameIds) == "table" then
        for _, id in ipairs(definition.GameIds) do
            if type(id) == "number" then
                games.by_game_id[id] = definition
            end
        end
    end
    return true
end
function games.resolve_game_definition()
    if games.current_def then return games.current_def end
    local cur_place_id = game.PlaceId
    local cur_game_id = game.GameId
    if cur_game_id and games.by_game_id[cur_game_id] then
        games.current_def = games.by_game_id[cur_game_id]
        return games.current_def
    end
    for _, def in ipairs(games.registry) do
        if type(def.PlaceIds) == "table" then
            for _, pid in ipairs(def.PlaceIds) do
                if pid == cur_place_id then
                    games.current_def = def
                    return def
                end
            end
        end
    end
    if game_support.current then
        for _, def in ipairs(games.registry) do
            if def.Name and def.Name:lower() == game_support.current.name:lower() then
                games.current_def = def
                return def
            end
        end
    end
    for _, def in ipairs(games.registry) do
        if def.Name == "Da Hood" then
            games.current_def = def
            return def
        end
    end
    return nil
end
function games.get_remote_for_current(logical_key, options)
    local def = games.resolve_game_definition()
    if not def then return nil end
    return games.get_remote(def, logical_key, options)
end
function games.get_shoot_gun_spec(definition)
    definition = definition or games.resolve_game_definition()
    if not definition or type(definition.ShootGun) ~= "table" then return nil end
    return definition.ShootGun
end
function games.should_emulate_gun(definition)
    local spec = games.get_shoot_gun_spec(definition)
    return spec ~= nil and spec.Emulate == true
end
function games.should_clean_tool_scripts(definition)
    local spec = games.get_shoot_gun_spec(definition)
    if not spec then return false end
    if spec.CleanLocalScripts ~= nil then return spec.CleanLocalScripts == true end
    return spec.Emulate == true
end
games.register({
    Name = "Da Hood",
    PlaceIds = { 2788229376, 7213786345, 16033173781 },
    Remotes = {
        ["MainEvent"] = { Root = "ReplicatedStorage", Path = { "MainEvent" }, ClassName = "RemoteEvent" }
    },
    ShootGun = {
        Emulate = true,
        CleanLocalScripts = true
    }
})
games.register({
    Name = "Das Hood",
    PlaceIds = { 114645479156508 },
    Remotes = {
        ["MainEvent"] = { Root = "ReplicatedStorage", Path = { "MainEvent" }, ClassName = "RemoteEvent" }
    },
    ShootGun = {
        Emulate = true,
        CleanLocalScripts = true
    }
})
games.register({
    Name = "Des Hood",
    Remotes = {
        ["DesHood"] = { Root = "ReplicatedStorage", Path = { "DesHood" }, ClassName = "RemoteEvent" },
        ["MainEvent"] = { Root = "ReplicatedStorage", Path = { "DesHood" }, ClassName = "RemoteEvent" }
    },
    ShootGun = {
        Emulate = true,
        CleanLocalScripts = true
    }
})
games.register({
    Name = "Der Hood",
    PlaceIds = { 133018602124236 },
    Remotes = {
        ["MainEvent"] = { Root = "ReplicatedStorage", Path = { "MainEvent" }, ClassName = "RemoteEvent" }
    },
    ShootGun = {
        Emulate = false,
        CleanLocalScripts = false
    }
})
games.register({
    Name = "Hood Customs",
    PlaceIds = { 9825515356 },
    Remotes = {
        ["MainEvent"] = { Root = "ReplicatedStorage", Path = { "MainEvent" }, ClassName = "RemoteEvent" }
    },
    ShootGun = {
        Emulate = false,
        CleanLocalScripts = false
    }
})
games.register({
    Name = "Hood Customs FFA",
    PlaceIds = { 9825515356 },
    Remotes = {
        ["MainEvent"] = { Root = "ReplicatedStorage", Path = { "MainEvent" }, ClassName = "RemoteEvent" }
    },
    ShootGun = {
        Emulate = false,
        CleanLocalScripts = false
    }
})
for _, vfname in ipairs({ "Da Uphill", "Da Downhill", "Da Strike", "Da Bank", "Void Falls" }) do
    games.register({
        Name = vfname,
        Remotes = {
            ["VoidFalls"] = { Root = "ReplicatedStorage", Path = { "MAINEVENT" }, ClassName = "RemoteEvent" },
            ["MainEvent"] = { Root = "ReplicatedStorage", Path = { "MAINEVENT" }, ClassName = "RemoteEvent" }
        },
        ShootGun = {
            Emulate = false,
            CleanLocalScripts = false
        }
    })
end
local gun_modifier_lib = {}
function gun_modifier_lib.get_value(mod_config, tool_name)
    if type(mod_config) ~= "table" or mod_config["Enabled"] ~= true then return nil end
    if mod_config["Spread"] and type(mod_config["Spread"]) == "table" then
        mod_config = mod_config["Spread"]
    elseif mod_config["Delays"] and type(mod_config["Delays"]) == "table" then
        mod_config = mod_config["Delays"]
    elseif mod_config["Weapons"] and type(mod_config["Weapons"]) == "table" and mod_config["Weapons"]["Data"] and type(mod_config["Weapons"]["Data"]) == "table" then
        mod_config = mod_config["Weapons"]["Data"]
    end
    local whitelist = mod_config["Whitelist Tools"]
    if type(whitelist) == "table" and whitelist["Enabled"] == true then
        local tools = whitelist["Tools"]
        return type(tools) == "table" and tonumber(tools[tool_name]) or nil
    end
    if mod_config[tool_name] and type(mod_config[tool_name]) == "table" and mod_config[tool_name]["Value"] ~= nil then
        return tonumber(mod_config[tool_name]["Value"])
    end
    return tonumber(mod_config["Value"])
end
function gun_modifier_lib.get_spread_multiplier(tool_name)
    if not game_support.supports_weapon_mods() then return 1 end
    local spread_cfg = config["Weapon Modifications"] and config["Weapon Modifications"]["Spread Changer"] or config["Combat"] and config["Combat"]["Spread Modifier"]
    if type(spread_cfg) == "table" and (spread_cfg["Enabled"] == false or spread_cfg["enabled"] == false) then
        return 1
    end
    local value = gun_modifier_lib.get_value(spread_cfg, tool_name)
    if value == nil then return 1 end
    local num = tonumber(value) or 0
    if num > 1 then return math.max(num / 100, 0) end
    return math.max(num, 0)
end
function gun_modifier_lib.get_cooldown(tool)
    local cooldown_val = tool:FindFirstChild("ShootingCooldown")
    local original = cooldown_val and tonumber(cooldown_val.Value) or 0.3
    if not game_support.supports_weapon_mods() then
        return original, original
    end
    local delay_cfg = config["Weapon Modifications"] and config["Weapon Modifications"]["Delay Changer"] or config["Combat"] and config["Combat"]["Delay Changer"]
    local configured = gun_modifier_lib.get_value(delay_cfg, tool.Name)
    if configured ~= nil then
        return math.max(configured > 1 and configured / 100 or configured, 0.006), original
    end
    return original, original
end
function gun_modifier_lib.get_shot_count(tool_name)
    if not game_support.supports_weapon_mods() then return 1 end
    local dt_cfg = config["Combat"] and config["Combat"]["Double Tap"]
    if type(dt_cfg) ~= "table" or dt_cfg["Enabled"] ~= true then return 1 end
    local weapons = dt_cfg["Weapons"]
    if type(weapons) ~= "table" then return 1 end
    if weapons[tool_name] == true then return 2 end
    for _, w_name in next, weapons do
        if w_name == tool_name then return 2 end
    end
    return 1
end
local backtrack_history = {}
local backtrack_ghosts = {}
local backtrack_last_record = 0
local state = {
    current_target = nil,
    aim_assist_active = false,
    triggerbot_active = false,
    esp_active = false,
    speed_active = false,
    jump_active = false,
    velocity_fly_active = false,
    is_shooting = false,
    last_trigger_fire = 0,
    shotgun_debounce = false,
    chat_open_until = 0,
    last_tool_click = 0
}
pcall(function()
    local tcs = game:GetService("TextChatService")
    if tcs then
        if tcs.ChatWindowConfiguration and tcs.ChatWindowConfiguration ~= nil then
            track_connection(tcs.MessageReceived:Connect(function()
                state.chat_open_until = tick() + 0.4
            end))
        end
        track_connection(tcs.SendingMessage:Connect(function(msg)
            state.chat_open_until = tick() + 0.4
        end))
    end
end)
pcall(function()
    if user_input_service then
        track_connection(user_input_service.InputBegan:Connect(function(iobj, gpe)
            if gpe then return end
            if iobj and iobj.UserInputType == Enum.UserInputType.MouseButton1 then
                local mouse = local_player and local_player:GetMouse()
                if mouse and mouse.Target and mouse.Target:IsDescendantOf(local_player and local_player:FindFirstChildOfClass("Backpack") or Instance.new("Folder")) then
                    state.last_tool_click = tick()
                end
            end
        end))
    end
end)
local hooked_tools = {}
local function clear_backtrack_player(player)
    local ghost = backtrack_ghosts[player]
    if ghost then ghost:Destroy() end
    backtrack_ghosts[player] = nil
    backtrack_history[player] = nil
end
local function record_backtrack()
    local cfg = config["Backtrack"]
    if type(cfg) ~= "table" or cfg["Enabled"] ~= true then return end
    local now = tick()
    local interval = 1 / math.max(tonumber(cfg["Record Rate"]) or 30, 1)
    if now - backtrack_last_record < interval then return end
    backtrack_last_record = now
    local max_frames = math.max(math.floor((tonumber(cfg["Length"]) or 0.2) * (tonumber(cfg["Record Rate"]) or 30)), 1)
    for _, player in ipairs(players:GetPlayers()) do
        if player ~= local_player and player.Character then
            local frame = {}
            for _, part in ipairs(player.Character:GetChildren()) do
                if part:IsA("BasePart") then frame[part.Name] = part.CFrame end
            end
            local history = backtrack_history[player] or {}
            history[#history + 1] = frame
            while #history > max_frames do table.remove(history, 1) end
            backtrack_history[player] = history
        end
    end
end
local function get_backtrack_position(player, part_name)
    local cfg = config["Backtrack"]
    if type(cfg) ~= "table" or cfg["Enabled"] ~= true or cfg["Aim At Backtrack"] ~= true then return nil end
    local history = backtrack_history[player]
    local frame = history and history[1]
    local part = frame and (frame[part_name] or frame["HumanoidRootPart"])
    return part and part.Position or nil
end
track_connection(run_service.RenderStepped:Connect(record_backtrack))
local emulated_backtrack = {
    last_hit = {},
    ghosts = {},
    ghost_folder = nil,
    max_age = 0.5,
}
local function emulated_backtrack_feature_enabled()
    local bt_cfg = config["Backtrack"]
    if type(bt_cfg) ~= "table" or bt_cfg["Enabled"] ~= true then return false end
    local eb_cfg = bt_cfg["Emulated Backtrack"]
    return eb_cfg and eb_cfg["Enabled"] == true or false
end
local function emulated_backtrack_ensure_folder()
    if not emulated_backtrack.ghost_folder then
        local f = workspace:FindFirstChild("Adderall_EmuBacktrackGhosts")
        if not f then
            f = Instance.new("Folder")
            f.Name = "Adderall_EmuBacktrackGhosts"
            f.Parent = workspace
        end
        emulated_backtrack.ghost_folder = f
    end
    return emulated_backtrack.ghost_folder
end
local function emulated_backtrack_update_ghosts()
    local bt_cfg = config["Backtrack"]
    local eb_cfg = bt_cfg and bt_cfg["Emulated Backtrack"] or {}
    local viz_cfg = bt_cfg and bt_cfg["Visualize"] or {}
    local show_ghosts = emulated_backtrack_feature_enabled()
        and viz_cfg["Enabled"] == true
    if not show_ghosts then
        for _, part in pairs(emulated_backtrack.ghosts) do
            if part then part:Destroy() end
        end
        table.clear(emulated_backtrack.ghosts)
        if not emulated_backtrack_feature_enabled() then
            table.clear(emulated_backtrack.last_hit)
        end
        return
    end
    local ghost_color = viz_cfg["Color"] or Color3.fromRGB(255, 0, 0)
    local ghost_transparency = tonumber(viz_cfg["Transparency"]) or 0.7
    local folder = emulated_backtrack_ensure_folder()
    local now = tick()
    for player, data in pairs(emulated_backtrack.last_hit) do
        if now - data.time > emulated_backtrack.max_age then
            emulated_backtrack.last_hit[player] = nil
            local part = emulated_backtrack.ghosts[player]
            if part then part:Destroy() end
            emulated_backtrack.ghosts[player] = nil
        else
            local part = emulated_backtrack.ghosts[player]
            if not part then
                part = Instance.new("Part")
                part.Anchored = true
                part.CanCollide = false
                part.CanQuery = false
                part.CanTouch = false
                part.Material = Enum.Material.Neon
                part.Size = Vector3.new(1, 1, 1)
                part.Parent = folder
                emulated_backtrack.ghosts[player] = part
            end
            if part.Color ~= ghost_color then part.Color = ghost_color end
            if part.Transparency ~= ghost_transparency then part.Transparency = ghost_transparency end
            part.CFrame = CFrame.new(data.pos)
        end
    end
    for player, part in pairs(emulated_backtrack.ghosts) do
        if not emulated_backtrack.last_hit[player] then
            if part then part:Destroy() end
            emulated_backtrack.ghosts[player] = nil
        end
    end
end
track_connection(run_service.RenderStepped:Connect(emulated_backtrack_update_ghosts))
local muzzles = {
    ["[SilencerAR]"] = CFrame.new(2.5, 0.35, 0),
    ["[DrumGun]"] = CFrame.new(0, 0.4, 2.4),
    ["[SMG]"] = CFrame.new(0, 1, 0.5),
    ["[P90]"] = CFrame.new(0, 0.2, -1.7),
    ["[AR]"] = CFrame.new(2, 0.35, 0),
    ["[AK47]"] = CFrame.new(-0.1, 0.5, -2.5),
    ["[LMG]"] = CFrame.new(0, 0.7, -3.8),
    ["[Drum-Shotgun]"] = CFrame.new(-0.1, 0.5, -2.5),
    ["[AUG]"] = CFrame.new(-0.1, 0.4, 1.8),
    ["[Revolver]"] = CFrame.new(-1, 0.4, 0),
    ["[TacticalShotgun]"] = CFrame.new(0, 0.25, -2.5),
    ["[Double-Barrel SG]"] = CFrame.new(0, 0.35, -2.2),
    ["[Shotgun]"] = CFrame.new(0, 0.25, 2.5),
    ["[Rifle]"] = CFrame.new(0, 0.25, 2.5),
    ["[Silencer]"] = CFrame.new(0, 0.4, 1.3),
    ["[Glock]"] = CFrame.new(0.6, 0.25, 0),
    ["[Flintlock]"] = CFrame.new(0, 0.382, -1.568),
    ["[Deagle]"] = CFrame.new(0, 0.382, -1.568),
    ["[DoubleBarrel]"] = CFrame.new(0, 0.35, -2.2)
}
local function thick_raycast(origin, direction, distance, width, height, ray_params)
    local best_result
    local best_distance = math.huge
    local samples = 3
    local up = Vector3.new(0, 1, 0)
    if math.abs(direction:Dot(up)) > 0.99 then up = Vector3.new(1, 0, 0) end
    local right = direction:Cross(up).Unit
    local local_up = direction:Cross(right).Unit
    for x = 0, samples - 1 do
        for y = 0, samples - 1 do
            local offset = right * (-width * 0.5 + x * width / (samples - 1)) + local_up * (-height * 0.5 + y * height / (samples - 1))
            local result = workspace:Raycast(origin + offset, direction * distance, ray_params)
            if result then
                local current_distance = (result.Position - origin).Magnitude
                if current_distance < best_distance then
                    best_distance = current_distance
                    best_result = result
                end
            end
        end
    end
    return best_result
end
function game_support.reload(tool)
    if not tool or not is_gun(tool) then return end
    local char = local_player.Character
    if not char or tool.Parent ~= char then return end
    local cur = game_support.get_current()
    local main_event = replicated_storage:FindFirstChild("MainEvent")
    if not main_event and cur and cur.remote then
        main_event = replicated_storage:FindFirstChild(cur.remote)
    end
    if main_event and main_event:IsA("RemoteEvent") then
        pcall(function() main_event:FireServer("Reload", tool) end)
        pcall(function() main_event:FireServer("Reload") end)
        pcall(function() main_event:FireServer("Reload", tool.Name) end)
    end
    local deshood = replicated_storage:FindFirstChild("GameRemotes") and replicated_storage.GameRemotes:FindFirstChild("MainGameEvent")
    if deshood and deshood:IsA("RemoteEvent") then
        pcall(function() deshood:FireServer("Reload", tool) end)
        pcall(function() deshood:FireServer("Reload") end)
    end
    local tool_remote = tool:FindFirstChild("RemoteEvent") or tool:FindFirstChild("Reload")
    if tool_remote and tool_remote:IsA("RemoteEvent") then
        pcall(function() tool_remote:FireServer("Reload") end)
        pcall(function() tool_remote:FireServer("Reload", tool) end)
    end
    local mbe = replicated_storage:FindFirstChild("MainBindedEvent")
    if mbe and mbe:IsA("BindableEvent") then
        pcall(function() mbe:Fire("Reload", tool) end)
        pcall(function() mbe:Fire("Reload") end)
    end
    local script_folder = tool:FindFirstChild("Script")
    if script_folder and script_folder:FindFirstChild("CAN_RELOAD") then
        pcall(function() script_folder.CAN_RELOAD.Value = true end)
    end
    local be = char:FindFirstChild("BodyEffects")
    if be then
        local r_flag = be:FindFirstChild("Reload") or be:FindFirstChild("Reloading")
        if r_flag and r_flag:IsA("BoolValue") and not r_flag.Value then
            pcall(function()
                r_flag.Value = true
                task.delay(1.5, function()
                    if r_flag and r_flag.Parent then
                        r_flag.Value = false
                    end
                end)
            end)
        end
    end
    if game_support.uses("hoodcustoms") then
        pcall(function()
            tool.Enabled = true
            task.delay(0.1, function()
                if tool and tool.Parent == char then
                    tool.Enabled = false
                end
            end)
        end)
    end
end
track_connection(user_input_service.InputBegan:Connect(function(input, gpe)
    if gpe or user_input_service:GetFocusedTextBox() then return end
    if input.KeyCode == Enum.KeyCode.R then
        local char = local_player.Character
        local tool = char and char:FindFirstChildOfClass("Tool")
        if tool and is_gun(tool) then
            game_support.reload(tool)
        end
    end
end))
local function clean_scripts(tool)
    if not tool or not is_gun(tool) then return end
    local cur = game_support.get_current()
    if cur and (cur.updater or cur.rewrite_gun == false) then return end
    local name = tool.Name:lower()
    if name:find("knife", 1, true) or name:find("katana", 1, true) then return end
    local client_scripts = {
        GunClient = true,
        GunClientShotgun = true,
        GunClientAutomaticShotgun = true,
        GunClientBurst = true,
        GunClientAutomatic = true,
    }
    for _, child in ipairs(tool:GetChildren()) do
        if client_scripts[child.Name] then
            pcall(function() child.Disabled = true end)
            pcall(function() child:Destroy() end)
        end
    end
    track_connection(tool.ChildAdded:Connect(function(child)
        if client_scripts[child.Name] then
            task.defer(function()
                pcall(function() child.Disabled = true end)
                pcall(function() child:Destroy() end)
            end)
        end
    end))
end
local cached_animation_character
local cached_shoot_animation
local cached_aim_shoot_animation
local delayed_guns = {
    ["[Shotgun]"] = true,
    ["[Drum-Shotgun]"] = true,
    ["[Rifle]"] = true,
    ["[TacticalShotgun]"] = true,
    ["[AR]"] = true,
    ["[AUG]"] = true,
    ["[AK47]"] = true,
    ["[LMG]"] = true,
    ["[SilencerAR]"] = true,
}
local function play_tool_animation(tool)
    if not tool then return end
    local character = local_player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")
    if not animator then return end
    local animations = replicated_storage:FindFirstChild("Animations") or replicated_storage:FindFirstChild("ClientAnimations")
    local gun_combat = animations and animations:FindFirstChild("GunCombat")
    if not gun_combat then return end
    if cached_animation_character ~= character then
        cached_animation_character = character
        cached_shoot_animation = nil
        cached_aim_shoot_animation = nil
        local shoot = gun_combat:FindFirstChild("Shoot")
        local aim_shoot = gun_combat:FindFirstChild("AimShoot")
        if shoot and shoot:IsA("Animation") then
            cached_shoot_animation = animator:LoadAnimation(shoot)
        end
        if aim_shoot and aim_shoot:IsA("Animation") then
            cached_aim_shoot_animation = animator:LoadAnimation(aim_shoot)
        end
    end
    if cached_shoot_animation then cached_shoot_animation:Stop(0) end
    if cached_aim_shoot_animation then cached_aim_shoot_animation:Stop(0) end
    local track = delayed_guns[tool.Name] and cached_aim_shoot_animation or cached_shoot_animation
    if track then track:Play() end
end
local function is_character_alive(char)
    if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead then
        return false
    end
    local body_effects = char:FindFirstChild("BodyEffects")
    if body_effects then
        local ko = body_effects:FindFirstChild("K.O") or body_effects:FindFirstChild("KO")
        if ko and (ko.Value == true or ko.Value == 1) then return false end
        local grabbed = body_effects:FindFirstChild("Grabbed")
        if grabbed and grabbed.Value == true then return false end
        local dead = body_effects:FindFirstChild("Dead")
        if dead and dead.Value == true then return false end
    end
    if char:FindFirstChild("GRABBING_CONSTRAINT") then return false end
    return true
end
local function is_self_knocked()
    local char = local_player.Character
    if not char then return true end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead or hum.PlatformStand then
        return true
    end
    local be = char:FindFirstChild("BodyEffects")
    if be then
        local ko = be:FindFirstChild("K.O") or be:FindFirstChild("KO")
        if ko and (ko.Value == true or ko.Value == 1) then return true end
        local grabbed = be:FindFirstChild("Grabbed")
        if grabbed and (grabbed.Value == true or grabbed.Value == 1) then return true end
        local dead = be:FindFirstChild("Dead")
        if dead and (dead.Value == true or dead.Value == 1) then return true end
    end
    if char:FindFirstChild("GRABBING_CONSTRAINT") then return true end
    return false
end
local function resolve_body_effect(player, effect_name)
    if not player or not effect_name then return nil end
    local char = player.Character
    local body_effects = char and char:FindFirstChild("BodyEffects")
    local effect = body_effects and body_effects:FindFirstChild(effect_name)
    return effect and effect.Value or nil
end
local ammo_peak = setmetatable({}, { __mode = "k" })
local function infinite_ammo_enabled()
    if game_support.is("da hood") then return false end
    local game_ex = config["Game Specific"] or {}
    local das_cfg = game_ex["Das Hood"] or {}
    local cfg = das_cfg["Infinite Ammo"] or das_cfg["infinite_ammo"] or {}
    if cfg["Enabled"] == true or cfg["enabled"] == true then return true end
    local weapon_mods = config["Weapon Modifications"] or {}
    local fallback = weapon_mods["Infinite Ammo"] or {}
    return fallback["Enabled"] == true or fallback["enabled"] == true
end
local function find_ammo_value(tool)
    if not tool then return nil end
    local ammo = tool:FindFirstChild("Ammo") or tool:FindFirstChild("AMMO")
    if not ammo then
        local script_folder = tool:FindFirstChild("Script")
        local ammo_folder = script_folder and (script_folder:FindFirstChild("Ammo") or script_folder:FindFirstChild("AMMO"))
        ammo = ammo_folder and ammo_folder:FindFirstChild("CLIENT") or nil
    end
    if ammo and ammo:IsA("ValueBase") then return ammo end
    return nil
end
local function apply_infinite_ammo(tool)
    if not tool or not infinite_ammo_enabled() then return end
    local ammo = find_ammo_value(tool)
    if not ammo then return end
    local current = tonumber(ammo.Value)
    if not current then return end
    local peak = ammo_peak[tool]
    if not peak or current > peak then
        peak = current
        ammo_peak[tool] = peak
    end
    if peak < 1 then peak = 1 end
    if current < peak then
        pcall(function()
            ammo.Value = peak
        end)
    end
end
local function can_shoot_check(char, ignore_cooldown)
    if not char or is_self_knocked() then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 or hum:GetState() == Enum.HumanoidStateType.Dead or hum.PlatformStand then return false end
    local tool = char:FindFirstChildOfClass("Tool")
    if not tool or not tool:FindFirstChild("Handle") then return false end
    if not game_support.is("da hood") then
        local ammo = tool:FindFirstChild("Ammo") or tool:FindFirstChild("ammo")
        if ammo and ammo.Value <= 0 and not infinite_ammo_enabled() then return false end
        if not ignore_cooldown and tool:GetAttribute("Cooldown") then return false end
        local be = char:FindFirstChild("BodyEffects")
        if be and be:FindFirstChild("Reloading_CLIENT") and be.Reloading_CLIENT.Value == true then return false end
        return true
    end
    if char:FindFirstChild("FORCEFIELD") or char:FindFirstChild("ForceField") then return false end
    if char:FindFirstChild("GRABBING_CONSTRAINT") then return false end
    local body_effects = char:FindFirstChild("BodyEffects")
    if body_effects then
        if body_effects:FindFirstChild("Cuff") and body_effects.Cuff.Value then return false end
        local ko = body_effects:FindFirstChild("K.O") or body_effects:FindFirstChild("KO")
        if ko and ko.Value then return false end
        if body_effects:FindFirstChild("Grabbed") and body_effects.Grabbed.Value then return false end
        local reload = body_effects:FindFirstChild("Reload")
        if reload and reload.Value == true then return false end
        local reloading = body_effects:FindFirstChild("Reloading") or body_effects:FindFirstChild("Reloading_CLIENT")
        if reloading and reloading.Value == true then return false end
        local dead = body_effects:FindFirstChild("Dead")
        if dead and dead.Value then return false end
    end
    if not ignore_cooldown then
        if tool:GetAttribute("Cooldown") then return false end
        local last_shot = char:GetAttribute("LastGunShot")
        local is_sg = shotguns[tool.Name] or false
        if last_shot ~= tool.Name and char:GetAttribute("ShotgunDebounce") then
            return false
        end
    end
    return true
end
local function can_shoot(char)
    if not can_shoot_check(char) then return false end
    local tool = char:FindFirstChildOfClass("Tool")
    local is_sg = tool and shotguns[tool.Name] or false
    if is_sg and not char:GetAttribute("ShotgunDebounce") then
        char:SetAttribute("ShotgunDebounce", true)
        task.delay(0.65, function()
            char:SetAttribute("ShotgunDebounce", nil)
        end)
    end
    if tool then char:SetAttribute("LastGunShot", tool.Name) end
    return true
end
local function get_muzzle_position(tool)
    local handle = tool:FindFirstChild("Handle")
    if not handle then return nil end
    local default = tool:FindFirstChild("Default")
    if default then
        local mesh = default:FindFirstChild("Mesh")
        if mesh and mesh:FindFirstChild("Muzzle") then
            return mesh.Muzzle.WorldPosition
        end
    end
    if handle:FindFirstChild("Muzzle") then
        return handle.Muzzle.WorldPosition
    end
    local is_sg = shotguns[tool.Name] or false
    local default_offset = is_sg and CFrame.new(0, 0.25, -2.5) or CFrame.new(0, 0.4, 1.8)
    local offset = muzzles[tool.Name] or default_offset
    return (handle.CFrame * offset).Position
end
local function closest_point_on_part(part, origin, direction, scale)
    local along = math.max((part.Position - origin):Dot(direction), 0)
    local local_pos = part.CFrame:PointToObjectSpace(origin + direction * along)
    local half = part.Size * 0.5 * (scale or 1)
    local clamped = Vector3.new(
        math.clamp(local_pos.X, -half.X, half.X),
        math.clamp(local_pos.Y, -half.Y, half.Y),
        math.clamp(local_pos.Z, -half.Z, half.Z)
    )
    return part.CFrame:PointToWorldSpace(clamped)
end
local function get_closest_point(target_char, scale)
    local mouse_pos = user_input_service:GetMouseLocation()
    local ray = camera:ViewportPointToRay(mouse_pos.X, mouse_pos.Y)
    local origin, direction = ray.Origin, ray.Direction.Unit
    local best_point = nil
    local best_dist = math.huge
    for _, part in ipairs(target_char:GetChildren()) do
        if part:IsA("BasePart") then
            local point = closest_point_on_part(part, origin, direction, scale)
            local offset = point - origin
            local dist = (offset - direction * offset:Dot(direction)).Magnitude
            if dist < best_dist then
                best_dist = dist
                best_point = point
            end
        end
    end
    return best_point
end
local function resolve_hit_position(target_char, hit_location_cfg, nearest_point_cfg)
    if not target_char then return nil end
    local loc = hit_location_cfg or "Nearest Part"
    local hrp = target_char:FindFirstChild("HumanoidRootPart")
    if loc == "Closest Point" or loc == "Nearest Point" then
        local scale = nearest_point_cfg and nearest_point_cfg["Scale"] or 1
        local pt = get_closest_point(target_char, scale)
        if pt then return pt end
    elseif loc == "Nearest Part" or loc == "Closest Part" then
        local mouse_pos = user_input_service:GetMouseLocation()
        local best_part = nil
        local best_dist = math.huge
        for _, part in ipairs(target_char:GetChildren()) do
            if part:IsA("BasePart") then
                local screen_pos, on_screen = camera:WorldToViewportPoint(part.Position)
                if on_screen then
                    local dist = (Vector2.new(screen_pos.X, screen_pos.Y) - mouse_pos).Magnitude
                    if dist < best_dist then
                        best_dist = dist
                        best_part = part
                    end
                end
            end
        end
        if best_part then return best_part.Position end
    elseif type(loc) == "string" and target_char:FindFirstChild(loc) then
        return target_char[loc].Position
    end
    local head = target_char:FindFirstChild("Head")
    return head and head.Position or (hrp and hrp.Position)
end
local function get_future_offset(tool_name)
    return Vector3.new(0, 0, 0)
end
local DamageModifierLib = nil
do
    local DamageModifier = {}
    DamageModifier.DefaultConfig = {
        Enabled = true,
        Weapons = {
            Shotguns = { Enabled = true, Mode = "half" },
            Pistols = { Enabled = true, Mode = "full" },
            Others = { Enabled = true, Mode = "full" }
        }
    }
    DamageModifier.ShotgunWeapons = {
        ["[Double-Barrel SG]"] = true,
        ["[TacticalShotgun]"] = true,
        ["[Tactical Shotgun]"] = true,
        ["[Tactical-Shotgun]"] = true,
        ["[Shotgun]"] = true,
        ["[Drum-Shotgun]"] = true
    }
    DamageModifier.PistolWeapons = {
        ["[Revolver]"] = true,
        ["[Silencer]"] = true,
        ["[Glock]"] = true,
        ["[Deagle]"] = true
    }
    function DamageModifier.GetWeaponClass(toolName)
        if not toolName then return "Others" end
        if DamageModifier.ShotgunWeapons[toolName] or DamageModifier.ShotgunWeapons["[" .. toolName:gsub("%[", ""):gsub("%]", "") .. "]"] then
            return "Shotguns"
        end
        if DamageModifier.PistolWeapons[toolName] or DamageModifier.PistolWeapons["[" .. toolName:gsub("%[", ""):gsub("%]", "") .. "]"] then
            return "Pistols"
        end
        return "Others"
    end
    function DamageModifier.GetOverridePart(character, mode)
        if not character then return nil end
        local m = tostring(mode or "full"):lower()
        if m == "full" or m == "max" or m == "head" then
            return character:FindFirstChild("Head")
        end
        if m == "half" or m == "hrp" or m == "torso" then
            return character:FindFirstChild("HumanoidRootPart") or character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")
        end
        if m == "min" or m == "leg" or m == "foot" then
            return character:FindFirstChild("RightFoot") or character:FindFirstChild("Right Leg") or character:FindFirstChild("RightLeg") or character:FindFirstChild("RightLowerLeg")
        end
        return nil
    end
    function DamageModifier.GetConfig(cfg)
        return cfg or DamageModifier.DefaultConfig
    end
    function DamageModifier.Apply(toolName, hitPosition, hitInstance, hitNormal, cfg, getWeaponClass)
        local resolved_cfg = nil
        if type(cfg) == "table" then
            if cfg["Damage Modifier"] and type(cfg["Damage Modifier"]) == "table" then
                resolved_cfg = cfg["Damage Modifier"]
            elseif cfg["Silent Aim"] and type(cfg["Silent Aim"]) == "table" and cfg["Silent Aim"]["Damage Modifier"] and type(cfg["Silent Aim"]["Damage Modifier"]) == "table" then
                resolved_cfg = cfg["Silent Aim"]["Damage Modifier"]
            elseif cfg["Weapon Modifications"] and type(cfg["Weapon Modifications"]) == "table" and cfg["Weapon Modifications"]["Damage Modifier"] and type(cfg["Weapon Modifications"]["Damage Modifier"]) == "table" then
                resolved_cfg = cfg["Weapon Modifications"]["Damage Modifier"]
            elseif cfg["Modifications"] and type(cfg["Modifications"]) == "table" and cfg["Modifications"]["Das Hood"] and cfg["Modifications"]["Das Hood"]["Damage Modifier"] then
                resolved_cfg = cfg["Modifications"]["Das Hood"]["Damage Modifier"]
            else
                resolved_cfg = cfg
            end
        end
        if not resolved_cfg or resolved_cfg["Enabled"] ~= true or not hitInstance or not hitInstance.Parent then
            return hitPosition, hitInstance, hitNormal
        end
        local weapons = resolved_cfg["Weapons"]
        if weapons and type(weapons["Data"]) == "table" then
            weapons = weapons["Data"]
        end
        local resolveWeaponClass = getWeaponClass or DamageModifier.GetWeaponClass
        local weaponClass = resolveWeaponClass(toolName)
        local weaponConfig = (weapons and (weapons[toolName] or weapons[weaponClass] or weapons[toolName:gsub("%[", ""):gsub("%]", "")])) or { Enabled = true, Mode = (weaponClass == "Shotguns" and "half" or "full") }
        if weaponConfig["Enabled"] == false then
            return hitPosition, hitInstance, hitNormal
        end
        local character = hitInstance:FindFirstAncestorOfClass("Model")
        if not character or not character:FindFirstChildOfClass("Humanoid") then
            return hitPosition, hitInstance, hitNormal
        end
        local override = DamageModifier.GetOverridePart(character, weaponConfig["Mode"] or weaponConfig["mode"])
        if not override or override == hitInstance then
            return hitPosition, hitInstance, hitNormal
        end
        if game_support.is("da hood") then
            local origin = local_player.Character and local_player.Character:FindFirstChild("Head") and local_player.Character.Head.Position or hitPosition
            local p = RaycastParams.new()
            p.FilterType = Enum.RaycastFilterType.Include
            p.FilterDescendantsInstances = {override}
            local dir = (override.Position - origin)
            local res = workspace:Raycast(origin, dir.Unit * (dir.Magnitude + override.Size.Magnitude), p)
            if res and res.Instance == override then
                return res.Position, override, res.Normal
            end
            return hitPosition, hitInstance, hitNormal
        end
        return override.Position, override, hitNormal
    end
    DamageModifierLib = DamageModifier
end
local function apply_damage_modifier(tool_name, hit_position, hit_instance, hit_normal, allowed_target)
    local raw_cfg = (config and (config["Silent Aim"] and config["Silent Aim"]["Damage Modifier"] or config["Damage Modifier"] or config["Weapon Modifications"] and config["Weapon Modifications"]["Damage Modifier"] or config["Modifications"] and config["Modifications"]["Das Hood"] and config["Modifications"]["Das Hood"]["Damage Modifier"])) or {}
    if DamageModifierLib and type(DamageModifierLib.Apply) == "function" then
        return DamageModifierLib.Apply(tool_name, hit_position, hit_instance, hit_normal, raw_cfg, DamageModifierLib.GetWeaponClass)
    end
    return hit_position, hit_instance, hit_normal
end
local function get_prediction_value(pred_cfg)
    if not pred_cfg or pred_cfg["Enabled"] == false then return Vector3.new(0, 0, 0) end
    local px, py, pz = 0.1, 0.1, 0.1
    if pred_cfg["Auto Prediction"] and pred_cfg["Auto Prediction"]["Enabled"] then
        local ping = get_ping()
        local factor = (ping / 1000) + 0.037
        px, py, pz = factor, factor, factor
    elseif pred_cfg["Values"] then
        px = pred_cfg["Values"]["X"] or 0.1
        py = pred_cfg["Values"]["Y"] or 0.1
        pz = pred_cfg["Values"]["Z"] or 0.1
    end
    local y_mode = pred_cfg["Y Axis"] or "Full"
    if y_mode == "Half" then
        py = py * 0.5
    elseif y_mode == "Legit" then
        py = py * 0.25
    elseif y_mode == "Very Legit" then
        py = py * 0.1
    end
    return Vector3.new(px, py, pz)
end
local function ease_circular_in_out(t)
    if t < 0.5 then
        return (1 - math.sqrt(1 - 4 * t * t)) * 0.5
    else
        return (math.sqrt(1 - (-2 * t + 2) * (-2 * t + 2)) + 1) * 0.5
    end
end
local function resolve_range_check(feature_cfg, tool)
    local rc = feature_cfg and (feature_cfg["Range-Check"] or feature_cfg["range_check"])
    if not rc then return math.huge end
    if not (rc["Enabled"] == true or rc["enabled"] == true) then return math.huge end
    local data = rc["Data"] or rc["data"] or {}
    local weapon_name = tool and tool.Name or ""
    local val = tonumber(data[weapon_name])
    if val and val > 0 then return val end
    if tool then
        local range_inst = tool:FindFirstChild("Range")
        if range_inst then
            local gun_range = tonumber(range_inst.Value)
            if gun_range and gun_range > 0 then return gun_range end
        end
    end
    return math.huge
end
local function is_range_check_enabled(feature_cfg)
    if not feature_cfg then return false end
    local rc = feature_cfg["Range-Check"] or feature_cfg["range_check"]
    if not rc then return false end
    return rc["Enabled"] == true or rc["enabled"] == true
end
local function get_best_player(max_dist, check_fov, fov_size, fov_3d)
    local best_player = nil
    local best_dist = math.huge
    local mouse_pos = user_input_service:GetMouseLocation()
    local local_char = local_player.Character
    local local_hrp = local_char and local_char:FindFirstChild("HumanoidRootPart")
    for _, player in ipairs(players:GetPlayers()) do
        if player ~= local_player and player.Character and is_character_alive(player.Character) then
            local char = player.Character
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hrp then
                local world_dist = local_hrp and (hrp.Position - local_hrp.Position).Magnitude or (hrp.Position - camera.CFrame.Position).Magnitude
                if world_dist <= (max_dist or math.huge) then
                    local rank = nil
                    if check_fov and fov_3d then
                        local off = camera.CFrame:PointToObjectSpace(hrp.Position)
                        if math.abs(off.X) <= (fov_3d.X or math.huge)
                            and math.abs(off.Y) <= (fov_3d.Y or math.huge)
                            and off.Z > 0 and off.Z <= (fov_3d.Z or math.huge) then
                            rank = world_dist
                        end
                    else
                        local screen_pos, on_screen = camera:WorldToViewportPoint(hrp.Position)
                        if on_screen and screen_pos.Z > 1 then
                            local screen_dist = (Vector2.new(screen_pos.X, screen_pos.Y) - mouse_pos).Magnitude
                            if (not check_fov) or screen_dist <= (fov_size or math.huge) then
                                rank = screen_dist
                            end
                        end
                    end
                    if rank and rank < best_dist then
                        best_dist = rank
                        best_player = player
                    end
                end
            end
        end
    end
    return best_player
end
local function get_silent_fov_args()
    local fov_cfg = config["Silent Aim"] and config["Silent Aim"]["FOV"]
    if type(fov_cfg) ~= "table" or fov_cfg["Enabled"] ~= true then
        return nil, nil, nil
    end
    if tostring(fov_cfg["Mode"] or "2D"):lower() == "3d" then
        local f3 = fov_cfg["3D"]
        if type(f3) == "table" then
            return true, nil, {
                X = tonumber(f3["X"]),
                Y = tonumber(f3["Y"]),
                Z = tonumber(f3["Z"]),
            }
        end
    end
    local f2 = fov_cfg["2D"]
    local radius = (tonumber(f2 and f2["X"]) or 8350) * 0.05
    return true, radius, nil
end
local function get_feature_checks(feature_config)
    return feature_config and (feature_config["Checks"] or feature_config["checks"]) or nil
end
local function get_targeting_mode()
    local val = get_bind_value("General", "Targeting")
    if val == nil and config["General"] then
        val = config["General"]["Targeting"]
    end
    return tostring(val or "Target"):lower()
end
local passes_target_conditions
local function get_feature_target(max_dist, ignore_walls, ignore_self_status)
    local targeting_mode = get_targeting_mode()
    if targeting_mode == "target" then
        local current = state.current_target
        if not current or not current.Parent or not current.Character or not is_character_alive(current.Character) then
            state.current_target = nil
            return nil
        end
        local current_root = current.Character:FindFirstChild("HumanoidRootPart")
        local self_root = local_player.Character and local_player.Character:FindFirstChild("HumanoidRootPart")
        if max_dist and max_dist < math.huge and current_root and self_root then
            if (current_root.Position - self_root.Position).Magnitude > max_dist then
                return nil
            end
        end
        return current
    end
    local best = get_best_player(max_dist, get_silent_fov_args())
    if not best and state.current_target and state.current_target.Parent and state.current_target.Character and is_character_alive(state.current_target.Character) then
        return state.current_target
    end
    return best
end
passes_target_conditions = function(player, checks, ignore_walls, ignore_self_status)
    local self_character = local_player.Character
    local self_effects = self_character and self_character:FindFirstChild("BodyEffects")
    local self_knocked = self_effects and (self_effects:FindFirstChild("K.O") or self_effects:FindFirstChild("KO"))
    local self_grabbed = self_effects and self_effects:FindFirstChild("Grabbed")
    if not ignore_self_status then
        if self_knocked and self_knocked.Value then return false end
        if self_grabbed and self_grabbed.Value then return false end
    end
    if not player or not player.Character or not is_character_alive(player.Character) then return false end
    checks = checks or {}
    local targeting_checks = config["Targeting Checks"] or {}
    local function check_enabled(name)
        if checks and checks[name] ~= nil then return checks[name] == true end
        if targeting_checks[name] ~= nil then return targeting_checks[name] == true end
        return false
    end
    local character = player.Character
    local body_effects = character:FindFirstChild("BodyEffects")
    local knocked = body_effects and (body_effects:FindFirstChild("K.O") or body_effects:FindFirstChild("KO"))
    local grabbed = body_effects and body_effects:FindFirstChild("Grabbed")
    if check_enabled("Gun Check") then
        local equipped = self_character and self_character:FindFirstChildOfClass("Tool")
        if not is_gun(equipped) then return false end
    end
    if check_enabled("Knocked") and knocked and knocked.Value then return false end
    if check_enabled("Grabbed") and grabbed and grabbed.Value then return false end
    if not ignore_walls and check_enabled("On Screen") then
        local root = character:FindFirstChild("HumanoidRootPart")
        local head = character:FindFirstChild("Head")
        if not root and not head then return false end
        local on_screen = false
        if root then
            local screen_position, root_on = camera:WorldToViewportPoint(root.Position)
            if root_on and screen_position.Z > 0 then on_screen = true end
        end
        if not on_screen and head then
            local screen_position, head_on = camera:WorldToViewportPoint(head.Position)
            if head_on and screen_position.Z > 0 then on_screen = true end
        end
        if not on_screen then return false end
    end
    if check_enabled("Vehicle") and character:FindFirstChildOfClass("VehicleSeat") then return false end
    if check_enabled("Knife") then
        local held_tool = character:FindFirstChildOfClass("Tool")
        if held_tool and knife_tools[held_tool.Name] then return false end
    end
    if not ignore_walls and check_enabled("Visible") then
        local root = character:FindFirstChild("HumanoidRootPart")
        local head = character:FindFirstChild("Head")
        local upper = character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")
        if not root and not head and not upper then return false end
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        local filter = {local_player.Character, camera}
        local ignored_folder = workspace:FindFirstChild("Ignored")
        if ignored_folder then table.insert(filter, ignored_folder) end
        local bush_folder = workspace:FindFirstChild("Bush") or (ignored_folder and ignored_folder:FindFirstChild("Bush"))
        if bush_folder then table.insert(filter, bush_folder) end
        params.FilterDescendantsInstances = filter
        params.IgnoreWater = true
        local visibility_mode = "viewport"
        local visibility_cfg = config["Visibility Check Mode"] or {}
        if type(visibility_cfg) == "table" then
            visibility_mode = tostring(visibility_cfg["Mode"] or visibility_cfg["mode"] or "Viewport"):lower()
        end
        local origin = camera.CFrame.Position
        if visibility_mode == "muzzle" then
            local self_char = local_player.Character
            local equipped = self_char and self_char:FindFirstChildOfClass("Tool")
            local handle = equipped and equipped:FindFirstChild("Handle")
            if handle and handle:IsA("BasePart") then origin = handle.Position end
        end
        local points = {}
        if root then points[#points + 1] = root end
        if head then points[#points + 1] = head end
        if upper then points[#points + 1] = upper end
        local blocked = true
        for _, part in ipairs(points) do
            local result = workspace:Raycast(origin, part.Position - origin, params)
            if not result or result.Instance:IsDescendantOf(character) then
                blocked = false
                break
            end
        end
        if blocked then
            local wallbang_open = wallbang.hittable(origin, character, 400) ~= nil
            if wallbang_open and (wallbang.fire_on_wallbang() or not (checks and checks["Visible"] == true)) then
                return true
            end
            return false
        end
    end
    return true
end
local function get_trigger_delay(tool, trigger_config)
    local weapon_delay = gun_modifier_lib.get_cooldown(tool)
    local configured_delay = tonumber(trigger_config and trigger_config["Cooldown"]) or 0
    return math.max(weapon_delay, configured_delay)
end
local applied_skins = {}
local knife_data = {}
local skin_assets = nil
local skin_modules = nil
local skin_data = nil
local get_skin_info = nil
local load_skin_data = nil
local function find_gun_beam_folder(container, name)
    if not container or not name or name == "" then return nil end
    local clean = name:lower():gsub(" ", ""):gsub("-", ""):gsub("%[", ""):gsub("%]", "")
    for _, child in ipairs(container:GetChildren()) do
        local child_clean = child.Name:lower():gsub(" ", ""):gsub("-", ""):gsub("%[", ""):gsub("%]", "")
        if child.Name == name or child_clean == clean then
            return child
        end
    end
    return nil
end
local function evalColorSequence(seq, t)
    if not seq or not seq.Keypoints or #seq.Keypoints == 0 then return Color3.new(1, 1, 1) end
    if t <= 0 then return seq.Keypoints[1].Value end
    if t >= 1 then return seq.Keypoints[#seq.Keypoints].Value end
    for i = 1, #seq.Keypoints - 1 do
        local k1 = seq.Keypoints[i]
        local k2 = seq.Keypoints[i + 1]
        if k1.Time <= t and t <= k2.Time then
            local alpha = (k2.Time == k1.Time) and 0 or ((t - k1.Time) / (k2.Time - k1.Time))
            return Color3.new(
                (k2.Value.R - k1.Value.R) * alpha + k1.Value.R,
                (k2.Value.G - k1.Value.G) * alpha + k1.Value.G,
                (k2.Value.B - k1.Value.B) * alpha + k1.Value.B
            )
        end
    end
    return seq.Keypoints[#seq.Keypoints].Value
end
local undead_beam_colors = {
    Color3.fromRGB(248, 147, 255),
    Color3.fromRGB(255, 160, 64),
    Color3.fromRGB(76, 255, 82),
    Color3.fromRGB(110, 149, 255),
}
local equip_skins_cache_raw = nil
local equip_skins_cache_decoded = nil
local function resolve_equip_skins_name(tool_name)
    if type(tool_name) ~= "string" or tool_name == "" then return nil end
    local ok, result = pcall(function()
        local data_folder = local_player:FindFirstChild("DataFolder")
        local info = data_folder and data_folder:FindFirstChild("Information")
        local equip_skins = info and info:FindFirstChild("EquipSkins")
        local raw = equip_skins and equip_skins.Value or nil
        if raw ~= equip_skins_cache_raw then
            equip_skins_cache_raw = raw
            equip_skins_cache_decoded = raw and http_service:JSONDecode(raw) or nil
        end
        return equip_skins_cache_decoded and equip_skins_cache_decoded[tool_name] or nil
    end)
    if not ok then return nil end
    return result
end
local function resolve_current_skin_name(handle, tool, tool_name)
    local skin_name = nil
    pcall(function()
        skin_name = handle and handle:GetAttribute("SkinName") or nil
    end)
    if type(skin_name) ~= "string" or skin_name == "" then
        pcall(function()
            skin_name = tool and tool:GetAttribute("SkinName") or nil
        end)
    end
    if type(skin_name) ~= "string" or skin_name == "" then
        pcall(function()
            local skins = config["skins"]
            skin_name = skins and skins[tool_name] or nil
        end)
    end
    if type(skin_name) ~= "string" or skin_name == "" then
        pcall(function()
            local skin_changer_config = config["Skin Changer"]
            if skin_changer_config and skin_changer_config["Enabled"] then
                skin_name = skin_changer_config["Weapons"] and skin_changer_config["Weapons"][tool_name] or nil
            end
        end)
    end
    if type(skin_name) ~= "string" or skin_name == "" then
        skin_name = resolve_equip_skins_name(tool_name)
    end
    if type(skin_name) ~= "string" or skin_name == "" then
        return nil
    end
    return skin_name
end
local equipped_beam_cache = { equipped_raw = nil, equipped = nil, inv_raw = nil, inv = nil }
local function resolve_equipped_beam_name(tool_name)
    if type(tool_name) ~= "string" or tool_name == "" then return nil end
    local result = nil
    pcall(function()
        local data_folder = local_player:FindFirstChild("DataFolder")
        if not data_folder then return end
        local equipped_value = data_folder:FindFirstChild("EquippedBulletBeams")
        local inventory_folder = data_folder:FindFirstChild("InventoryData")
        local inventory_value = inventory_folder and inventory_folder:FindFirstChild("BulletBeams")
        local equipped_raw = equipped_value and equipped_value.Value or nil
        local inv_raw = inventory_value and inventory_value.Value or nil
        if equipped_raw ~= equipped_beam_cache.equipped_raw then
            equipped_beam_cache.equipped_raw = equipped_raw
            equipped_beam_cache.equipped = equipped_raw and http_service:JSONDecode(equipped_raw) or nil
        end
        if inv_raw ~= equipped_beam_cache.inv_raw then
            equipped_beam_cache.inv_raw = inv_raw
            equipped_beam_cache.inv = inv_raw and http_service:JSONDecode(inv_raw) or nil
        end
        local equipped = equipped_beam_cache.equipped
        local inventory = equipped_beam_cache.inv
        local beam_id = equipped and (equipped[tool_name] or equipped["[" .. tool_name .. "]"]) or nil
        if type(beam_id) == "table" then beam_id = beam_id.id or beam_id.ID or beam_id.beam or nil end
        local entry = beam_id and inventory and (inventory[beam_id] or inventory[tostring(beam_id)]) or nil
        local beam_name = nil
        if entry and type(entry) == "table" then
            beam_name = entry.Name or entry.name or entry.DisplayName or entry.displayName
        end
        if not beam_name and type(beam_id) == "string" then
            beam_name = beam_id
        end
        if type(beam_name) == "string" and beam_name ~= "" and beam_name ~= "None" and beam_name ~= "none" then
            result = beam_name
        end
    end)
    return result
end
local function resolve_equipped_beam_template(tool_name)
    local beam_name = resolve_equipped_beam_name(tool_name)
    if not beam_name then return nil end
    local template = nil
    pcall(function()
        local candidates = { "BulletBeams", "BulletBeam", "GunBeam", "Bullet_Beams", "Beams" }
        for _, folder_name in ipairs(candidates) do
            local beam_folder = replicated_storage:FindFirstChild(folder_name)
            if beam_folder then
                local candidate = beam_folder:FindFirstChild(beam_name)
                if candidate then template = candidate; return end
            end
        end
        local direct = replicated_storage:FindFirstChild(beam_name)
        if direct then template = direct; return end
        local ignored_folder = workspace:FindFirstChild("Ignored")
        if ignored_folder then
            for _, folder_name in ipairs(candidates) do
                local beam_folder2 = ignored_folder:FindFirstChild(folder_name)
                if beam_folder2 then
                    local candidate = beam_folder2:FindFirstChild(beam_name)
                    if candidate then template = candidate; return end
                end
            end
            local direct2 = ignored_folder:FindFirstChild(beam_name)
            if direct2 then template = direct2; return end
        end
    end)
    if not template then return nil end
    if template:IsA("LuaSourceContainer") then return nil end
    if template:IsA("Beam") or template:IsA("BasePart") then return template end
    local inner_beam = template:FindFirstChildWhichIsA("Beam", true)
    if inner_beam then return inner_beam end
    local inner_part = template:FindFirstChildWhichIsA("BasePart", true)
    if inner_part then return inner_part end
    return nil
end
local function emit_muzzle_effect(tool, is_left_hand)
    if not tool then return end
    local handle = tool:FindFirstChild("Handle")
    local tool_name = tool.Name
    local skin_name = resolve_current_skin_name(handle, tool, tool_name) or ""
    local default = tool:FindFirstChild("Default")
    local mesh = default and default:FindFirstChild("Mesh")
    local muzzle_att = nil
    if is_left_hand and mesh and mesh:FindFirstChild("DualWieldLeftHandMesh") and mesh.DualWieldLeftHandMesh:FindFirstChild("LeftMuzzle") then
        muzzle_att = mesh.DualWieldLeftHandMesh.LeftMuzzle
    elseif is_left_hand and handle and handle:FindFirstChild("LeftMuzzle") then
        muzzle_att = handle.LeftMuzzle
    elseif mesh and mesh:FindFirstChild("Muzzle") then
        muzzle_att = mesh.Muzzle
    elseif default and default:FindFirstChild("Muzzle") then
        muzzle_att = default.Muzzle
    elseif handle and handle:FindFirstChild("Muzzle") then
        muzzle_att = handle.Muzzle
    else
        muzzle_att = handle
    end
    skin_assets = skin_assets or replicated_storage:FindFirstChild("SkinAssets")
    local skin_muzzles = skin_assets and skin_assets:FindFirstChild("GunSkinMuzzleParticle")
    if skin_muzzles then
        local muzzle_folder = nil
        if skin_name and skin_name ~= "" and skin_name ~= "Default" and skin_name ~= "None" then
            muzzle_folder = skin_muzzles:FindFirstChild(skin_name)
                or skin_muzzles:FindFirstChild(skin_name:gsub("-", " "))
                or skin_muzzles:FindFirstChild(skin_name:gsub(" ", ""))
        end
        if not muzzle_folder then
            muzzle_folder = skin_muzzles:FindFirstChild(tool_name)
                or skin_muzzles:FindFirstChild(tool_name:gsub("%[", ""):gsub("%]", ""))
        end
        if muzzle_folder and muzzle_att then
            local muzzle_key = is_left_hand and "LeftMuzzle" or "Muzzle"
            local sub_muzzle = muzzle_folder:FindFirstChild(muzzle_key) or muzzle_folder
            local target_source = sub_muzzle
            local diff_gun = sub_muzzle:FindFirstChild("Different_GunMuzzle") or muzzle_folder:FindFirstChild("Different_GunMuzzle")
            if diff_gun then
                local tool_clean = tool_name:gsub("%[", ""):gsub("%]", "")
                local diff_match = diff_gun:FindFirstChild(tool_name) or diff_gun:FindFirstChild("[" .. tool_clean .. "]") or diff_gun:FindFirstChild(tool_clean)
                if diff_match then
                    target_source = diff_match:FindFirstChild(muzzle_key) or diff_match
                end
            end
            local emitters = {}
            for _, child in ipairs(target_source:GetChildren()) do
                if child:IsA("ParticleEmitter") then
                    table.insert(emitters, child)
                end
            end
            if #emitters == 0 then
                for _, desc in ipairs(target_source:GetDescendants()) do
                    if desc:IsA("ParticleEmitter") then
                        table.insert(emitters, desc)
                    end
                end
            end
            if #emitters == 0 and muzzle_folder ~= target_source then
                for _, desc in ipairs(muzzle_folder:GetDescendants()) do
                    if desc:IsA("ParticleEmitter") then
                        table.insert(emitters, desc)
                    end
                end
            end
            for _, em in ipairs(emitters) do
                local clone = em:Clone()
                clone.Parent = muzzle_att
                clone.Enabled = true
                local emit_count = em:GetAttribute("EmitCount") or em:GetAttribute("Count") or 1
                clone:Emit(emit_count)
                clone.Enabled = false
                debris:AddItem(clone, math.max(clone.Lifetime.Max, 1.5))
            end
        end
    end
    local shoot_bb = (handle and handle:FindFirstChild("ShootBBGUI"))
        or (mesh and mesh:FindFirstChild("ShootBBGUI"))
        or (tool:FindFirstChild("Handle") and tool.Handle:FindFirstChild("ShootBBGUI"))
    if shoot_bb then
        local shoot_img = shoot_bb:FindFirstChild("Shoot") or shoot_bb:FindFirstChildOfClass("ImageLabel")
        if shoot_img then
            shoot_bb.Enabled = true
            shoot_img.Visible = true
            shoot_img.Size = UDim2.new(0, 0, 0, 0)
            shoot_img.ImageTransparency = 1
            local tw1 = tween_service:Create(shoot_img, TweenInfo.new(0.15, Enum.EasingStyle.Bounce, Enum.EasingDirection.In), {
                ImageTransparency = 0.4,
                Size = UDim2.new(1, 0, 1, 0)
            })
            tw1:Play()
            task.delay(0.15, function()
                local tw2 = tween_service:Create(shoot_img, TweenInfo.new(0.2, Enum.EasingStyle.Bounce, Enum.EasingDirection.In), {
                    ImageTransparency = 1,
                    Size = UDim2.new(1, 0, 1, 0)
                })
                tw2:Play()
                task.delay(0.2, function()
                    shoot_img.Visible = false
                end)
            end)
        end
    end
    if muzzle_att or handle then
        local flash_parent = muzzle_att or handle
        local light = Instance.new("PointLight")
        light.Brightness = 0.5
        light.Range = 15
        light.Shadows = false
        light.Color = Color3.fromRGB(255, 255, 255)
        light.Parent = flash_parent
        local light_tween = tween_service:Create(light, TweenInfo.new(0.3, Enum.EasingStyle.Bounce, Enum.EasingDirection.In), {
            Range = 0
        })
        light_tween:Play()
        task.delay(0.3, function()
            if light and light.Parent then light:Destroy() end
        end)
    end
end
local function play_weapon_sound(tool)
    if not tool then return end
    local handle = tool:FindFirstChild("Handle")
    local tool_name = tool.Name
    local skin_name = (handle and handle:GetAttribute("SkinName")) or (applied_skins[tool] and applied_skins[tool].skin_name) or ""
    skin_assets = skin_assets or replicated_storage:FindFirstChild("SkinAssets")
    if skin_assets and skin_name ~= "" and skin_name ~= "Default" and skin_name ~= "None" then
        local shoot_sounds = skin_assets:FindFirstChild("GunShootSounds")
        if shoot_sounds then
            local tool_folder = shoot_sounds:FindFirstChild(tool_name) or shoot_sounds:FindFirstChild(tool_name:gsub("%[", ""):gsub("%]", ""))
            if tool_folder then
                local sound_val = tool_folder:FindFirstChild(skin_name)
                if sound_val and sound_val:IsA("StringValue") and sound_val.Value ~= "" then
                    local custom_snd = Instance.new("Sound")
                    custom_snd.Name = "AdderallSkinShoot"
                    custom_snd.SoundId = sound_val.Value
                    custom_snd.Volume = 1
                    custom_snd.Parent = handle or tool
                    custom_snd:Play()
                    debris:AddItem(custom_snd, 3)
                    return
                end
            end
        end
    end
    local sound = tool:FindFirstChild("ShootSound", true) or (handle and handle:FindFirstChild("ShootSound")) or (handle and handle:FindFirstChild("Shoot"))
    if not sound then
        for _, descendant in ipairs(tool:GetDescendants()) do
            if descendant:IsA("Sound") and (descendant.Name == "Shoot" or descendant.Name == "ShootSound") then
                sound = descendant
                break
            end
        end
    end
    if sound and sound:IsA("Sound") then
        local clone = sound:Clone()
        clone.Name = "AdderallShotSound"
        clone.Parent = sound.Parent
        clone:Play()
        debris:AddItem(clone, 3)
    end
end
local function show_bullet_beam(start_pos, end_pos, tool, hit_instance, hit_normal)
    local cur = game_support.get_current()
    if cur and cur.rewrite_gun == false then return end
    local dist = (end_pos - start_pos).Magnitude
    if dist <= 0.05 then return end
    local ignored_folder = workspace:FindFirstChild("Ignored")
    local beam_parent = ignored_folder or workspace
    local siren = ignored_folder and ignored_folder:FindFirstChild("Siren")
    if siren and siren:FindFirstChild("Radius") then
        beam_parent = siren:FindFirstChild("Radius")
    end
    local cur_tool = tool or (local_player.Character and local_player.Character:FindFirstChildOfClass("Tool"))
    local handle = cur_tool and cur_tool:FindFirstChild("Handle")
    local tool_name = cur_tool and cur_tool.Name or ""
    local skin_name = resolve_current_skin_name(handle, cur_tool, tool_name) or "Default"
    local skin_info = (cur_tool and get_skin_info and get_skin_info(tool_name, skin_name)) or nil
    local beam_color = nil
    if skin_info and skin_info.BorderColor then
        if typeof(skin_info.BorderColor) == "table" then
            beam_color = skin_info.BorderColor[2] or skin_info.BorderColor[1]
        elseif typeof(skin_info.BorderColor) == "ColorSequence" or typeof(skin_info.BorderColor) == "Color3" then
            beam_color = skin_info.BorderColor
        end
    end
    local shooter_character = cur_tool and cur_tool.Parent or nil
    local shooter_player = shooter_character and players:GetPlayerFromCharacter(shooter_character) or nil
    local gun_fx = shooter_player and shooter_player:GetAttribute("GunFX") == true or false
    skin_assets = skin_assets or replicated_storage:FindFirstChild("SkinAssets")
    local gun_beam_template = replicated_storage:FindFirstChild("GunBeam")
    local left_beam_template = nil
    local impact_template = nil
    local skin_beams = skin_assets and skin_assets:FindFirstChild("GunBeam") or nil
    local skin_beam_folder = skin_beams and find_gun_beam_folder(skin_beams, skin_name) or nil
    if not gun_fx and skin_beam_folder then
        local skin_beam = skin_beam_folder:FindFirstChildOfClass("Beam")
        local part_beam = skin_beam_folder:FindFirstChildWhichIsA("BasePart")
        if skin_beam then
            local right_beam = skin_beam_folder:FindFirstChild("GunBeam")
            local left_beam = skin_beam_folder:FindFirstChild("LeftGunBeam")
            if right_beam and left_beam then
                gun_beam_template = right_beam
                left_beam_template = left_beam
            else
                gun_beam_template = skin_beam
            end
            impact_template = skin_beam_folder:FindFirstChild("Impact")
        elseif part_beam then
            local diff_folder = part_beam:FindFirstChild("Different_GunBeam")
            if diff_folder then
                local weapon_beam = diff_folder:FindFirstChild(tool_name)
                if weapon_beam then
                    local weapon_part = weapon_beam:FindFirstChildWhichIsA("BasePart")
                    local weapon_tracer = weapon_beam:FindFirstChildOfClass("Beam")
                    if weapon_part then
                        gun_beam_template = weapon_part
                        impact_template = weapon_part:FindFirstChild("Impact")
                    elseif weapon_tracer then
                        gun_beam_template = weapon_tracer
                        impact_template = weapon_beam:FindFirstChild("Impact")
                    end
                else
                    gun_beam_template = part_beam
                end
            else
                gun_beam_template = part_beam
                impact_template = part_beam:FindFirstChild("Impact")
            end
        end
    else
        local default_beams = skin_beams and skin_beams:FindFirstChild("Default") or nil
        if not gun_beam_template and default_beams then
            gun_beam_template = default_beams:FindFirstChildOfClass("Beam")
        end
    end
    if not gun_fx then
        local equipped_beam_template = resolve_equipped_beam_template(tool_name)
        if equipped_beam_template then
            gun_beam_template = equipped_beam_template
            left_beam_template = nil
            impact_template = equipped_beam_template:FindFirstChild("Impact")
        end
    else
        local equipped_beam_template = resolve_equipped_beam_template(tool_name)
        if equipped_beam_template then
            gun_beam_template = equipped_beam_template
            left_beam_template = nil
            impact_template = equipped_beam_template:FindFirstChild("Impact")
        end
    end
    if cur_tool then
        emit_muzzle_effect(cur_tool, false)
    end
    local cloned_beam = gun_beam_template and gun_beam_template:Clone() or nil
    local travel_time = dist / 725
    local bullet_part = Instance.new("Part")
    bullet_part.Name = "BULLET_RAYS"
    bullet_part.Anchored = true
    bullet_part.CanCollide = false
    bullet_part.CanTouch = false
    bullet_part.CanQuery = false
    bullet_part.Size = Vector3.new(0, 0, 0)
    bullet_part.Transparency = 1
    bullet_part.CFrame = CFrame.new(start_pos, end_pos)
    bullet_part.Parent = beam_parent
    pcall(function()
        bullet_part:SetAttribute("AdderallBeam", true)
    end)
    if cloned_beam and not cloned_beam:IsA("Beam") then
        debris:AddItem(bullet_part, travel_time + 5)
    else
        debris:AddItem(bullet_part, 0.5)
    end
    if cloned_beam then
        local start_attachment = Instance.new("Attachment")
        start_attachment.Name = "StartAttachment"
        start_attachment.Position = Vector3.new(0, 0, 0)
        start_attachment.Parent = bullet_part
        local end_attachment = Instance.new("Attachment")
        end_attachment.Name = "EndAttachment"
        end_attachment.Position = Vector3.new(0, 0, -dist)
        end_attachment.Parent = bullet_part
        if cloned_beam:IsA("Beam") then
            cloned_beam.Attachment0 = start_attachment
            cloned_beam.Attachment1 = end_attachment
            if beam_color then
                if typeof(beam_color) == "ColorSequence" then
                    cloned_beam.Color = beam_color
                elseif typeof(beam_color) == "Color3" then
                    cloned_beam.Color = ColorSequence.new(beam_color)
                end
            end
            cloned_beam.Parent = bullet_part
        elseif cloned_beam:IsA("BasePart") then
            cloned_beam.Anchored = true
            cloned_beam.CanCollide = false
            cloned_beam.CanQuery = false
            cloned_beam.CFrame = CFrame.new(start_pos, end_pos)
            local beam_end_cframe = cloned_beam.CFrame * CFrame.new(0, 0, -dist)
            cloned_beam.Parent = beam_parent
            debris:AddItem(cloned_beam, travel_time + 5)
            pcall(function()
                cloned_beam:SetAttribute("AdderallBeam", true)
                for _, tagged in ipairs(cloned_beam:GetDescendants()) do
                    if tagged:IsA("BasePart") then
                        tagged:SetAttribute("AdderallBeam", true)
                    end
                end
            end)
            if cloned_beam:GetAttribute("SpecialEffects") then
                for _, beam_descendant in ipairs(cloned_beam:GetDescendants()) do
                    if beam_descendant:IsA("Trail") then
                        local seq = beam_descendant:GetAttribute("ColorRandom")
                        if typeof(seq) == "ColorSequence" then
                            beam_descendant.Color = ColorSequence.new(evalColorSequence(seq, math.random()))
                        end
                    end
                end
            end
            if skin_name == "Undead" and tool_name == "[Revolver]" then
                cloned_beam.Color = undead_beam_colors[math.random(1, #undead_beam_colors)]
            end
            task.spawn(function()
                local initial_tween = tween_service:Create(cloned_beam, TweenInfo.new(0.05, Enum.EasingStyle.Linear), {
                    CFrame = cloned_beam.CFrame * CFrame.new(0, 0, -0.1)
                })
                initial_tween:Play()
                task.wait(0.05)
                if initial_tween.PlaybackState ~= Enum.PlaybackState.Completed then
                    initial_tween:Pause()
                end
                local travel_tween = tween_service:Create(cloned_beam, TweenInfo.new(travel_time, Enum.EasingStyle.Linear), {
                    CFrame = beam_end_cframe
                })
                travel_tween:Play()
                task.wait(travel_time)
                if cloned_beam:FindFirstChild("Impact") and hit_instance and hit_instance.Parent and hit_normal then
                    if travel_tween.PlaybackState ~= Enum.PlaybackState.Completed then
                        task.wait(0.05)
                    end
                    if not cloned_beam:FindFirstChild("NoNormal") then
                        cloned_beam.CFrame = CFrame.new(end_pos, end_pos - hit_normal)
                    end
                    for _, impact_child in ipairs(cloned_beam.Impact:GetChildren()) do
                        if impact_child:IsA("ParticleEmitter") then
                            impact_child:Emit(impact_child:GetAttribute("EmitCount") or 1)
                        end
                    end
                else
                    for _, beam_child in ipairs(cloned_beam:GetChildren()) do
                        if beam_child:IsA("BasePart") then
                            beam_child.Transparency = 1
                        end
                    end
                end
                for _, desc in ipairs(cloned_beam:GetDescendants()) do
                    if desc:IsA("ParticleEmitter") then
                        desc.Enabled = false
                    end
                end
            end)
        end
        if left_beam_template then
            local default = cur_tool and cur_tool:FindFirstChild("Default")
            local mesh = default and default:FindFirstChild("Mesh")
            local secondary_mesh = nil
            if mesh then
                for _, child in ipairs(mesh:GetChildren()) do
                    if child:IsA("BasePart") and child:GetAttribute("SecondaryMesh") then
                        secondary_mesh = child
                    end
                end
            end
            local left_muzzle = secondary_mesh
                and (secondary_mesh:FindFirstChild("LeftMuzzle") or secondary_mesh:FindFirstChildOfClass("Attachment"))
                or nil
            if left_muzzle then
                local left_muzzle_pos = left_muzzle.WorldPosition
                local left_beam_dist = (end_pos - left_muzzle_pos).Magnitude
                local left_travel_time = left_beam_dist / 725
                local left_part = Instance.new("Part")
                left_part.Name = "BULLET_RAYS"
                left_part.Anchored = true
                left_part.CanCollide = false
                left_part.CanTouch = false
                left_part.CanQuery = false
                left_part.Size = Vector3.new(0, 0, 0)
                left_part.Transparency = 1
                left_part.CFrame = CFrame.new(left_muzzle_pos, end_pos)
                left_part.Parent = beam_parent
                local left_clone = left_beam_template:Clone()
                if left_clone:IsA("Beam") then
                    local left_start = Instance.new("Attachment")
                    left_start.Parent = left_part
                    local left_end = Instance.new("Attachment")
                    left_end.Position = Vector3.new(0, 0, -left_beam_dist)
                    left_end.Parent = left_part
                    left_clone.Attachment0 = left_start
                    left_clone.Attachment1 = left_end
                    left_clone.Parent = left_part
                    debris:AddItem(left_part, 0.5)
                elseif left_clone:IsA("BasePart") then
                    left_clone.Anchored = true
                    left_clone.CanCollide = false
                    left_clone.CanQuery = false
                    left_clone.CFrame = CFrame.new(left_muzzle_pos, end_pos)
                    local left_end_cframe = left_clone.CFrame * CFrame.new(0, 0, -left_beam_dist)
                    left_clone.Parent = beam_parent
                    debris:AddItem(left_part, left_travel_time + 5)
                    debris:AddItem(left_clone, left_travel_time + 5)
                    task.spawn(function()
                        tween_service:Create(left_clone, TweenInfo.new(left_travel_time, Enum.EasingStyle.Linear), {
                            CFrame = left_end_cframe
                        }):Play()
                        task.wait(left_travel_time)
                        for _, desc in ipairs(left_clone:GetDescendants()) do
                            if desc:IsA("ParticleEmitter") then
                                desc.Enabled = false
                            end
                        end
                    end)
                end
                for _, child in ipairs(left_muzzle:GetChildren()) do
                    if child:IsA("ParticleEmitter") then
                        child:Emit(child:GetAttribute("EmitCount") or 1)
                    end
                end
            end
        end
        if impact_template and cloned_beam:IsA("Beam") and hit_instance and hit_instance.Parent then
            pcall(function()
                local bullet_hole = Instance.new("Part")
                bullet_hole.Transparency = 1
                bullet_hole.Name = "BULLETHOLE"
                bullet_hole.Size = Vector3.new(0.83, 0.731, 0.001)
                bullet_hole.Anchored = true
                bullet_hole.CanCollide = false
                bullet_hole.CanTouch = false
                bullet_hole.CanQuery = false
                local impact_clone = impact_template:Clone()
                impact_clone.Parent = bullet_hole
                local normal_offset = hit_normal and hit_normal * 0.1 or Vector3.new(0, 0, 0)
                bullet_hole.CFrame = CFrame.new(end_pos + normal_offset, end_pos + (hit_normal or Vector3.new(0, 1, 0)))
                if impact_clone:IsA("Part") then
                    impact_clone.CFrame = bullet_hole.CFrame
                end
                bullet_hole.Parent = beam_parent
                for _, desc in ipairs(bullet_hole:GetDescendants()) do
                    if desc:IsA("ParticleEmitter") then
                        desc:Emit(desc:GetAttribute("EmitCount") or 1)
                    end
                end
                debris:AddItem(bullet_hole, 5)
            end)
        end
    else
        local beam = Instance.new("Beam")
        local start_attachment = Instance.new("Attachment")
        start_attachment.Name = "StartAttachment"
        start_attachment.Position = Vector3.new(0, 0, 0)
        start_attachment.Parent = bullet_part
        local end_attachment = Instance.new("Attachment")
        end_attachment.Name = "EndAttachment"
        end_attachment.Position = Vector3.new(0, 0, -dist)
        end_attachment.Parent = bullet_part
        beam.Attachment0 = start_attachment
        beam.Attachment1 = end_attachment
        beam.FaceCamera = true
        beam.Segments = 1
        beam.Width0 = 0.08
        beam.Width1 = 0.08
        if beam_color then
            if typeof(beam_color) == "ColorSequence" then
                beam.Color = beam_color
            elseif typeof(beam_color) == "Color3" then
                beam.Color = ColorSequence.new(beam_color)
            else
                beam.Color = ColorSequence.new(Color3.fromRGB(255, 140, 38))
            end
        else
            beam.Color = ColorSequence.new(Color3.fromRGB(255, 140, 38))
        end
        beam.LightEmission = 1
        beam.LightInfluence = 0
        beam.Brightness = 1
        beam.Transparency = NumberSequence.new(0)
        beam.Parent = bullet_part
    end
end
local last_local_shot = 0
local function client_redirect_position(tool_name)
    local mods = config["Weapon Modifications"] or {}
    local cfg = mods["Client Bullet Redirection"]
    if type(cfg) ~= "table" or cfg["Enabled"] ~= true then
        return nil
    end
    local weapons = cfg["Weapons"]
    if type(weapons) == "table" then
        local listed = false
        local clean = type(tool_name) == "string" and tool_name:lower():gsub("[^%w]", "") or ""
        for _, entry in ipairs(weapons) do
            if type(entry) == "string" and entry:lower():gsub("[^%w]", "") == clean then
                listed = true
                break
            end
        end
        if not listed then
            return nil
        end
    end
    local hit = mouse and mouse.Hit
    if hit and typeof(hit.Position) == "Vector3" then
        return hit.Position
    end
    return nil
end
local function create_bullet(handle, forced_origin, aim_position, real_position)
    if not forced_origin or not aim_position then return end
    local tool = handle and handle.Parent
    local dist = (aim_position - forced_origin).Magnitude
    if dist <= 0.05 then return end
    local drawn = aim_position
    if real_position then
        local redirect = real_position - forced_origin
        if redirect.Magnitude > 1e-4 then
            drawn = forced_origin + redirect.Unit * dist
        end
    end
    show_bullet_beam(forced_origin, drawn, tool, nil, nil)
end
local bullet_remote_hooked = false
local function hook_bullet_replication()
    if bullet_remote_hooked then return end
    if not game_support.is("da hood") then return end
    local remote = game_support.get_remote("MainEvent") or replicated_storage:FindFirstChild("MainEvent")
    if not (remote and remote:IsA("RemoteEvent")) then
        if not bullet_remote_hooked then
            bullet_remote_hooked = true
            task.delay(1, function()
                bullet_remote_hooked = false
                hook_bullet_replication()
            end)
        end
        return
    end
    bullet_remote_hooked = true
    track_connection(remote.OnClientEvent:Connect(function(kind, ...)
        if kind ~= "Bullets" and kind ~= "Shooting" and kind ~= "ShootEffect" then return end
        local args = { ... }
        local origin, aim
        for _, arg in ipairs(args) do
            if typeof(arg) == "Vector3" then
                if not origin then
                    origin = arg
                elseif not aim then
                    aim = arg
                end
            end
        end
        if not origin or not aim then return end
        local char = local_player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if root and (origin - root.Position).Magnitude < 12 then
            return
        end
        if tick() - last_local_shot < 0.2 then
            return
        end
        pcall(create_bullet, nil, origin, aim, nil)
    end))
    local ignored_folder = workspace:FindFirstChild("Ignored")
    if ignored_folder then
        track_connection(ignored_folder.ChildAdded:Connect(function(child)
            if not child or not child:IsA("BasePart") then return end
            if child.Name ~= "BULLET_RAYS" then return end
            if child:GetAttribute("AdderallBeam") then return end
            if tick() - last_local_shot > 0.4 then return end
            local char = local_player.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if not root then return end
            if (child.Position - root.Position).Magnitude > 14 then return end
            local mods = config["Weapon Modifications"] or {}
            local cfg = mods["Client Bullet Redirection"]
            if type(cfg) ~= "table" or cfg["Enabled"] ~= true then return end
            task.defer(function()
                if child and child.Parent and not child:GetAttribute("AdderallBeam") then
                    child:Destroy()
                end
            end)
        end))
    end
end
local bullet_tp = {
    standoff = 2.5,
    tolerance = 0.5,
    idle = 0.15,
    tool = nil,
    grip = nil,
    muzzle_local = nil,
    time = nil,
    hand_names = { "RightHand", "Right Arm" },
}
function bullet_tp.server_origin(muzzle_pos, hit_pos, weapon_range)
    local delta = hit_pos - muzzle_pos
    local dist = delta.Magnitude
    if dist <= weapon_range then
        return muzzle_pos
    end
    local dir = delta / dist
    local margin = math.clamp(weapon_range * 0.02, 0.25, 2)
    return hit_pos - dir * (weapon_range - margin)
end
function bullet_tp.find_grip_weld(char, handle)
    for _, name in ipairs(bullet_tp.hand_names) do
        local hand = char:FindFirstChild(name)
        local weld = hand and hand:FindFirstChild("RightGrip")
        if weld and weld:IsA("JointInstance") and weld.Part1 == handle and weld.Part0 then
            return weld
        end
    end
    return nil
end
function bullet_tp.restore()
    local t, g = bullet_tp.tool, bullet_tp.grip
    bullet_tp.tool, bullet_tp.grip, bullet_tp.muzzle_local, bullet_tp.time = nil, nil, nil, nil
    if not t or not g or not t.Parent then return end
    local char = local_player.Character
    local bp = local_player:FindFirstChild("Backpack")
    pcall(function()
        if char and t.Parent == char and bp then
            t.Parent = bp
            t.Grip = g
            t.Parent = char
        else
            t.Grip = g
        end
    end)
end
function bullet_tp.teleport(tool, char, aim_pos)
    if not game_support.uses("voidfalls") then return end
    if not tool or not char or not aim_pos then return end
    if bullet_tp.tool and bullet_tp.tool ~= tool then
        bullet_tp.restore()
    end
    local handle = tool:FindFirstChild("Handle")
    local bp = local_player:FindFirstChild("Backpack")
    if not handle or not bp or tool.Parent ~= char then return end
    local weld = bullet_tp.find_grip_weld(char, handle)
    if not weld then return end
    local hand = weld.Part0
    if not bullet_tp.tool then
        local muzzle = get_muzzle_position(tool)
        if not muzzle then return end
        bullet_tp.tool, bullet_tp.grip = tool, tool.Grip
        bullet_tp.muzzle_local = handle.CFrame:PointToObjectSpace(muzzle)
    end
    bullet_tp.time = os.clock()
    local to_aim = aim_pos - hand.Position
    local dist = to_aim.Magnitude
    if dist < 1e-3 then return end
    local standoff = aim_pos - to_aim / dist * math.min(bullet_tp.standoff, dist * 0.5)
    if (handle.CFrame:PointToWorldSpace(bullet_tp.muzzle_local) - standoff).Magnitude <= bullet_tp.tolerance then
        return
    end
    local hand_frame = hand.CFrame * weld.C0
    local natural = hand_frame * bullet_tp.grip:Inverse()
    local rot = natural - natural.Position
    local placed = CFrame.new(standoff - rot:VectorToWorldSpace(bullet_tp.muzzle_local)) * rot
    local new_grip = hand_frame:ToObjectSpace(placed):Inverse()
    pcall(function()
        tool.Parent = bp
        tool.Grip = new_grip
        tool.Parent = char
    end)
end
function bullet_tp.step()
    if not bullet_tp.tool then return end
    local game_ex = config["Game Specific"] or {}
    local vf_cfg = game_ex["Void Falls"] or {}
    local btp_cfg = vf_cfg["Bullet TP"] or {}
    if not (btp_cfg["Enabled"] == true or btp_cfg["enabled"] == true) or not bullet_tp.time or os.clock() - bullet_tp.time > bullet_tp.idle or bullet_tp.tool.Parent ~= local_player.Character then
        bullet_tp.restore()
    end
end
local range_extender = {
    limit = 14,
    margin = 3,
    send_delay = 0.035,
}
function range_extender.allowance(char, direction)
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local velocity = root and root.AssemblyLinearVelocity
    if not velocity then return range_extender.limit end
    local toward = direction and math.max(velocity:Dot(direction), 0) or velocity.Magnitude
    return math.max(range_extender.limit - toward * range_extender.send_delay, 0)
end
function range_extender.shift(char, muzzle, point, weapon_range, params)
    local offset = point - muzzle
    local distance = offset.Magnitude
    local excess = distance - (weapon_range - range_extender.margin)
    if excess <= 0 or distance <= 1e-3 then return muzzle end
    local direction = offset / distance
    local shift = math.min(excess, range_extender.allowance(char, direction))
    if shift <= 0 then return muzzle end
    if params then
        local hit = workspace:Raycast(muzzle, direction * shift, params)
        if hit then
            shift = math.max((hit.Position - muzzle).Magnitude - 0.5, 0)
        end
    end
    if shift <= 0 then return muzzle end
    return muzzle + direction * shift
end
local das_map_wallbang = { original = nil, moved = false }
local function update_das_wallbang()
    if is_real_da_hood() or game_support.is("da hood") or not game_support.is("das hood") then
        if das_map_wallbang.moved and das_map_wallbang.original then
            local ignored_folder = workspace:FindFirstChild("Ignored")
            local map = ignored_folder and ignored_folder:FindFirstChild("MAP")
            if map then map.Parent = das_map_wallbang.original end
            das_map_wallbang.moved = false
        end
        return
    end
    local game_ex = config["Game Specific"] or {}
    local das_cfg = game_ex["Das Hood"] or {}
    local wb_cfg = das_cfg["Wallbang"] or das_cfg["wallbang"] or {}
    local enabled = wb_cfg["Enabled"] == true or wb_cfg["enabled"] == true
    local ignored_folder = workspace:FindFirstChild("Ignored")
    if not ignored_folder then return end
    local map = workspace:FindFirstChild("MAP") or (das_map_wallbang.moved and ignored_folder:FindFirstChild("MAP"))
    if not map then return end
    if enabled then
        if das_map_wallbang.moved then return end
        das_map_wallbang.original = map.Parent
        map.Parent = ignored_folder
        das_map_wallbang.moved = true
    else
        if not das_map_wallbang.moved then return end
        map.Parent = das_map_wallbang.original or workspace
        das_map_wallbang.moved = false
    end
end
track_connection(run_service.Heartbeat:Connect(function()
    bullet_tp.step()
    update_das_wallbang()
end))
function game_support.update_der_hood()
    if not game_support.uses("derhood") then return end
    local char = local_player.Character
    local body_effects = char and char:FindFirstChild("BodyEffects")
    if not body_effects then return end
    local lock = body_effects:FindFirstChild("Lock")
    local silent_cfg = config["Silent Aim"] or {}
    if not (silent_cfg["Enabled"] == true) then
        if lock then lock:Destroy() end
        return
    end
    local tool = char:FindFirstChildOfClass("Tool")
    local target_player = get_feature_target(resolve_range_check(silent_cfg, tool), false, false)
    if not (target_player and target_player.Character and passes_target_conditions(target_player, get_feature_checks(silent_cfg), false, false)) then
        if lock then lock:Destroy() end
        return
    end
    local hit_loc = silent_cfg["Hit Location"] or "Head"
    local hit_pos = resolve_hit_position(target_player.Character, hit_loc, silent_cfg["Nearest Point"])
    if not hit_pos then
        local target_part = target_player.Character:FindFirstChild(hit_loc) or target_player.Character:FindFirstChild("Head") or target_player.Character:FindFirstChild("HumanoidRootPart")
        if target_part then hit_pos = target_part.Position end
    end
    if not hit_pos then
        if lock then lock:Destroy() end
        return
    end
    if not lock or not lock:IsA("CFrameValue") then
        if lock then lock:Destroy() end
        lock = Instance.new("CFrameValue")
        lock.Name = "Lock"
        lock.Parent = body_effects
    end
    lock.Value = CFrame.new(hit_pos)
end
track_connection(run_service.Heartbeat:Connect(game_support.update_der_hood))
local function emulatefire(tool)
    if not tool or not is_gun(tool) then return end
    local char = local_player.Character
    local weapon_mods = config["Weapon Modifications"] or {}
    local rage_active = is_rage_mode_active()
    local force_register = rage_active
    local always_hit = rage_active
    if not char or is_self_knocked() or not is_character_alive(char) or (not force_register and not can_shoot(char)) then return end
    local handle = tool:FindFirstChild("Handle")
    if not handle then return end
    local ammo = tool:FindFirstChild("Ammo")
    if not ammo and tool:FindFirstChild("Script") and tool.Script:FindFirstChild("Ammo") then
        ammo = tool.Script.Ammo:FindFirstChild("CLIENT")
    end
    if not ammo then
        ammo = tool:FindFirstChild("AMMO") or (tool:FindFirstChild("Script") and (tool.Script:FindFirstChild("AMMO") or tool.Script:FindFirstChild("Ammo")))
    end
    if ammo and ammo:IsA("ValueBase") and tonumber(ammo.Value) and tonumber(ammo.Value) <= 0 and not infinite_ammo_enabled() then
        game_support.reload(tool)
        return
    end
    local cur = game_support.get_current()
    if cur and cur.rewrite_gun == false then
        if game_support.uses("hoodcustoms") then return end
        local silent_cfg = config["Silent Aim"] or {}
        local target_player = get_feature_target(resolve_range_check(silent_cfg, tool), false, false)
        if not target_player and state.current_target and state.current_target.Parent and state.current_target.Character and is_character_alive(state.current_target.Character) then
            target_player = state.current_target
        end
        local has_target = target_player and target_player.Character and (target_player == state.current_target or passes_target_conditions(target_player, get_feature_checks(silent_cfg), false, false))
        if has_target then
            local hit_loc = silent_cfg["Hit Location"] or "Head"
            local hit_pos = resolve_hit_position(target_player.Character, hit_loc, silent_cfg["Nearest Point"])
            if not hit_pos then
                local target_part = target_player.Character:FindFirstChild(hit_loc) or target_player.Character:FindFirstChild("Head") or target_player.Character:FindFirstChild("HumanoidRootPart")
                if target_part then hit_pos = target_part.Position end
            end
            if hit_pos then
                local muzzle_pos = get_muzzle_position(tool) or (char:FindFirstChild("Head") and char.Head.Position) or camera.CFrame.Position
                local target_part = target_player.Character:FindFirstChild(hit_loc) or target_player.Character:FindFirstChild("Head")
                if game_support.uses("voidfalls") then
                    local game_ex = config["Game Specific"] or {}
                    local vf_cfg = game_ex["Void Falls"] or {}
                    local btp_cfg = vf_cfg["Bullet TP"] or {}
                    if btp_cfg["Enabled"] == true or btp_cfg["enabled"] == true then
                        bullet_tp.teleport(tool, char, hit_pos)
                    end
                end
                game_support.shoot(handle, muzzle_pos, hit_pos, target_part)
            end
        end
        pcall(function()
            if type(mouse1click) == "function" then
                mouse1click()
            elseif type(mouse1press) == "function" then
                mouse1press()
                task.delay(0.02, function()
                    if type(mouse1release) == "function" then
                        mouse1release()
                    end
                end)
            end
            tool:Activate()
        end)
        return
    end
    local muzzle_pos = get_muzzle_position(tool)
    if not muzzle_pos then return end
    play_weapon_sound(tool)
    play_tool_animation(tool)
    local cd = tool:FindFirstChild("ShootingCooldown")
    local original_cooldown = cd and cd.Value or 0.3
    local range_inst = tool:FindFirstChild("Range")
    local range_val = range_inst and tonumber(range_inst.Value) or 300
    local weapon_range = range_val
    local game_ex = config["Game Specific"] or {}
    local das_hood_cfg = game_ex["Das Hood"] or {}
    local infinite_range_cfg = das_hood_cfg["Infinite Range"] or {}
    local use_infinite_range = not is_real_da_hood() and not game_support.is("da hood") and game_support.is("das hood") and (infinite_range_cfg["Enabled"] == true)
    if use_infinite_range then
        range_val = 9e9
    end
    local das_wb_cfg = das_hood_cfg["Wallbang"] or {}
    local das_wallbang = not is_real_da_hood() and not game_support.is("da hood") and game_support.is("das hood") and (das_wb_cfg["Enabled"] == true)
    local is_sg = shotguns[tool.Name] or false
    local tool_remote = tool:FindFirstChild("RemoteEvent")
    local main_event = games.get_remote_for_current("MainEvent") or replicated_storage:FindFirstChild("MainEvent")
    local silent_cfg = config["Silent Aim"] or {}
    local target_dist = (force_register or always_hit or use_infinite_range) and math.huge or resolve_range_check(silent_cfg, tool)
    local silent_ignore_walls = force_register or always_hit or das_wallbang or not (silent_cfg["Checks"] and silent_cfg["Checks"]["Visible"] == true)
    local target_player = get_feature_target(target_dist, silent_ignore_walls, force_register or always_hit or das_wallbang)
    if not target_player and state.current_target and state.current_target.Parent and state.current_target.Character and is_character_alive(state.current_target.Character) then
        target_player = state.current_target
    end
    if (force_register or always_hit) and not target_player and get_targeting_mode() ~= "target" then
        local my_pos = (char and char:FindFirstChild("HumanoidRootPart") and char.HumanoidRootPart.Position) or (camera and camera.CFrame.Position) or Vector3.new(0, 0, 0)
        local best_cand = nil
        local best_cand_dist = math.huge
        for _, p in ipairs(players:GetPlayers()) do
            if p ~= local_player and p.Character and is_character_alive(p.Character) then
                local hrp = p.Character:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local d = (hrp.Position - my_pos).Magnitude
                    if d < best_cand_dist then
                        best_cand_dist = d
                        best_cand = p
                    end
                end
            end
        end
        target_player = best_cand
    end
    local has_target = target_player and target_player.Character and (force_register or always_hit or target_player == state.current_target or passes_target_conditions(target_player, get_feature_checks(silent_cfg), silent_ignore_walls, force_register or das_wallbang))
    if not has_target then
        target_player = nil
    end
    local shoot_ray_params = RaycastParams.new()
    shoot_ray_params.FilterType = Enum.RaycastFilterType.Exclude
    local filter_instances = {char, camera}
    local ignored_folder = workspace:FindFirstChild("Ignored")
    if ignored_folder then
        table.insert(filter_instances, ignored_folder)
    end
    local bush_folder = workspace:FindFirstChild("Bush") or (ignored_folder and ignored_folder:FindFirstChild("Bush"))
    if bush_folder then
        table.insert(filter_instances, bush_folder)
    end
    if das_wallbang then
        local map_folder = workspace:FindFirstChild("MAP")
        if map_folder then
            table.insert(filter_instances, map_folder)
        end
    end
    shoot_ray_params.FilterDescendantsInstances = filter_instances
    shoot_ray_params.IgnoreWater = true
    local aim_pos
    local wb_spot, wb_part
    if (silent_cfg["Enabled"] == true or force_register or always_hit or (target_player and target_player == state.current_target)) and has_target then
        local hit_loc = silent_cfg["Hit Location"] or "Head"
        local hit_pos = resolve_hit_position(target_player.Character, hit_loc, silent_cfg["Nearest Point"])
        if not hit_pos then
            local target_part = target_player.Character:FindFirstChild(hit_loc) or target_player.Character:FindFirstChild("Head") or target_player.Character:FindFirstChild("HumanoidRootPart")
            if target_part then hit_pos = target_part.Position end
        end
        if hit_pos then
            local backtrack_pos = get_backtrack_position(target_player, hit_loc)
            if backtrack_pos then hit_pos = backtrack_pos end
            local bt_cfg = config["Backtrack"] or {}
            local eb_cfg = bt_cfg["Emulated Backtrack"] or {}
            if bt_cfg["Enabled"] == true and eb_cfg["Enabled"] == true then
                local last = emulated_backtrack.last_hit[target_player]
                local now = tick()
                if last and now - last.time <= emulated_backtrack.max_age then
                    hit_pos = last.pos
                end
            end
            local root = target_player.Character:FindFirstChild("HumanoidRootPart")
            local vel = root and root.Velocity or Vector3.new(0, 0, 0)
            local pred = get_prediction_value(silent_cfg["Prediction"])
            local future_off = get_future_offset(tool.Name)
            local future_gun = future.gun_active(tool.Name)
            if future_gun and root then
                future_off = future.offset(target_player.Character, root, future.scale(future_gun))
            end
            local impact_pos = hit_pos + future_off + Vector3.new(vel.X * pred.X, vel.Y * pred.Y, vel.Z * pred.Z)
            if muzzle_pos and (wallbang.enabled() or (wallbang.fire_on_wallbang() and wallbang.blocked(muzzle_pos, target_player.Character))) then
                local found_pos, found_part = wallbang.search(muzzle_pos, target_player.Character, impact_pos, range_val)
                if found_pos then
                    wb_spot = found_pos
                    wb_part = found_part
                    impact_pos = found_pos
                end
            end
            aim_pos = impact_pos
        end
    end
    if (force_register or always_hit) and target_player and target_player.Character and not aim_pos then
        local target_part = target_player.Character:FindFirstChild(silent_cfg["Hit Location"] or "Head") or target_player.Character:FindFirstChild("Head") or target_player.Character:FindFirstChild("HumanoidRootPart")
        if target_part then
            aim_pos = target_part.Position
        end
    end
    if not aim_pos then
        local mouse_pos = user_input_service:GetMouseLocation()
        local mouse_ray = camera:ViewportPointToRay(mouse_pos.X, mouse_pos.Y)
        local fallback_ray = workspace:Raycast(mouse_ray.Origin, mouse_ray.Direction * range_val, shoot_ray_params)
        aim_pos = fallback_ray and fallback_ray.Position or (mouse_ray.Origin + mouse_ray.Direction * range_val)
    end
    local vf_cfg = game_ex["Void Falls"] or {}
    local bullet_tp_cfg = vf_cfg["Bullet TP"] or {}
    if game_support.uses("voidfalls") and (bullet_tp_cfg["Enabled"] == true) and aim_pos then
        bullet_tp.teleport(tool, char, aim_pos)
    end
    local range_cfg = weapon_mods["Range Extender"]
    local should_shift_origin = has_target and not use_infinite_range and range_cfg and (range_cfg["Enabled"] == true or range_cfg["enabled"] == true)
    if should_shift_origin then
        muzzle_pos = range_extender.shift(char, muzzle_pos, aim_pos, range_val, shoot_ray_params)
    end
    local spread_mult = force_register and 0 or gun_modifier_lib.get_spread_multiplier(tool.Name)
    local double_tap_count = gun_modifier_lib.get_shot_count(tool.Name)
    for tap = 1, double_tap_count do
        if ammo and ammo:IsA("ValueBase") and tonumber(ammo.Value) and tonumber(ammo.Value) <= 0 and not infinite_ammo_enabled() then break end
        local wants_server_time = (weapon_data[tool.Name] and weapon_data[tool.Name].server_time) or is_sg
        local server_time = wants_server_time and workspace:GetServerTimeNow() or nil
        if is_sg then
            local base_aim_dir = (aim_pos - muzzle_pos).Unit
            local legacy = is_legacy_shooting()
            local pattern, current_spread_counter = next_shotgun_spread(tool.Name, legacy)
            for pellet = 1, 5 do
                local spread_vec = (pattern and pattern[pellet]) or Vector3.new(0, 0, 0)
                if not pattern and not force_register and not has_target then
                    local spread_x = (math.random() > 0.5 and math.random() * 0.05 or -math.random() * 0.05) * (spread_mult == 0 and 1 or spread_mult)
                    local spread_y = (math.random() > 0.5 and math.random() * 0.1 or -math.random() * 0.1) * (spread_mult == 0 and 1 or spread_mult)
                    local spread_z = (math.random() > 0.5 and math.random() * 0.05 or -math.random() * 0.05) * (spread_mult == 0 and 1 or spread_mult)
                    spread_vec = Vector3.new(spread_x, spread_y, spread_z)
                end
                local pellet_dir = (base_aim_dir + spread_vec).Unit
                local ray_vec = pellet_dir * range_val
                local pellet_ray = workspace:Raycast(muzzle_pos, ray_vec, shoot_ray_params)
                local hit_position, hit_instance, hit_normal
                if wb_spot then
                    hit_position = wb_spot
                    hit_instance = wb_part or (target_player and target_player.Character and target_player.Character:FindFirstChild("Head"))
                    local away = muzzle_pos - wb_spot
                    hit_normal = away.Magnitude > 1e-4 and away.Unit or -pellet_dir
                elseif (force_register or always_hit or das_wallbang) and target_player and target_player.Character then
                    local target_char = target_player.Character
                    local hit_part_name = silent_cfg["Hit Location"] or "Head"
                    local target_part = target_char:FindFirstChild(hit_part_name) or target_char:FindFirstChild("Head") or target_char:FindFirstChild("HumanoidRootPart")
                    if target_part then
                        hit_position = target_part.Position
                        hit_instance = target_part
                        hit_normal = (muzzle_pos - hit_position).Unit
                    else
                        hit_position = pellet_ray and pellet_ray.Position or (muzzle_pos + ray_vec)
                        hit_instance = pellet_ray and pellet_ray.Instance or nil
                        hit_normal = pellet_ray and pellet_ray.Normal or -pellet_dir
                    end
                elseif has_target and target_player and target_player.Character then
                    local target_char = target_player.Character
                    local hit_part_name = silent_cfg["Hit Location"] or "Head"
                    local target_part = target_char:FindFirstChild(hit_part_name) or target_char:FindFirstChild("Head") or target_char:FindFirstChild("HumanoidRootPart")
                    if pellet_ray and pellet_ray.Instance and pellet_ray.Instance:IsDescendantOf(target_char) then
                        hit_position = pellet_ray.Position
                        hit_instance = pellet_ray.Instance
                        hit_normal = pellet_ray.Normal
                    elseif target_part then
                        hit_position = target_part.Position
                        hit_instance = target_part
                        hit_normal = pellet_ray and pellet_ray.Normal or -pellet_dir
                    else
                        hit_position = pellet_ray and pellet_ray.Position or (muzzle_pos + ray_vec)
                        hit_instance = pellet_ray and pellet_ray.Instance or nil
                        hit_normal = pellet_ray and pellet_ray.Normal or -pellet_dir
                    end
                else
                    hit_position = pellet_ray and pellet_ray.Position or (muzzle_pos + ray_vec)
                    hit_instance = pellet_ray and pellet_ray.Instance or nil
                    hit_normal = pellet_ray and pellet_ray.Normal or -pellet_dir
                end
                if hit_instance and target_player and hit_instance:IsDescendantOf(target_player.Character) and emulated_backtrack_feature_enabled() then
                    emulated_backtrack.last_hit[target_player] = {pos = hit_position, time = tick()}
                end
                hit_position, hit_instance, hit_normal = apply_damage_modifier(tool.Name, hit_position, hit_instance, hit_normal, target_player)
                if not game_support.is("da hood") then
                    hit_normal = (muzzle_pos - hit_position).Unit
                end
                if pellet == 1 then
                    local visual_origin = get_muzzle_position(tool) or muzzle_pos
                    create_bullet(handle, visual_origin, hit_position, client_redirect_position(tool.Name))
                    last_local_shot = tick()
                end
                local shoot_origin = use_infinite_range and bullet_tp.server_origin(muzzle_pos, hit_position, weapon_range) or muzzle_pos
                game_support.shoot(handle, shoot_origin, hit_position, hit_instance, hit_normal, server_time, pellet, current_spread_counter)
            end
        else
            local spread_vec = Vector3.new(0, 0, 0)
            if not force_register and spread_mult ~= 1 and not has_target then
                local spread_amount = 0.02 * spread_mult
                local sx = (math.random() > 0.5 and math.random() * spread_amount or -math.random() * spread_amount)
                local sy = (math.random() > 0.5 and math.random() * spread_amount or -math.random() * spread_amount)
                local sz = (math.random() > 0.5 and math.random() * spread_amount or -math.random() * spread_amount)
                spread_vec = Vector3.new(sx, sy, sz)
            end
            local aim_dir = (aim_pos - muzzle_pos).Unit
            if spread_vec ~= Vector3.zero then
                aim_dir = (aim_dir + spread_vec).Unit
            end
            local ray_vec = aim_dir * range_val
            local bullet_cfg = weapon_mods["Bullet Modification"]
            local bullet_size = bullet_cfg and (bullet_cfg["Size"] or bullet_cfg["size"]) or Vector2.new(0, 0)
            local use_thick = has_target and bullet_cfg and (bullet_cfg["Enabled"] == true or bullet_cfg["enabled"] == true)
            local ray_result = use_thick and thick_raycast(muzzle_pos, aim_dir, range_val, bullet_size.X, bullet_size.Y, shoot_ray_params) or workspace:Raycast(muzzle_pos, ray_vec, shoot_ray_params)
            local hit_position, hit_instance, hit_normal
            if wb_spot then
                hit_position = wb_spot
                hit_instance = wb_part or (target_player and target_player.Character and target_player.Character:FindFirstChild("Head"))
                local away = muzzle_pos - wb_spot
                hit_normal = away.Magnitude > 1e-4 and away.Unit or -aim_dir
            elseif (force_register or always_hit or das_wallbang) and target_player and target_player.Character then
                local target_char = target_player.Character
                local hit_part_name = silent_cfg["Hit Location"] or "Head"
                local target_part = target_char:FindFirstChild(hit_part_name) or target_char:FindFirstChild("Head") or target_char:FindFirstChild("HumanoidRootPart")
                if target_part then
                    hit_position = target_part.Position
                    hit_instance = target_part
                    hit_normal = (muzzle_pos - hit_position).Unit
                else
                    hit_position = ray_result and ray_result.Position or (muzzle_pos + ray_vec)
                    hit_instance = ray_result and ray_result.Instance or nil
                    hit_normal = ray_result and ray_result.Normal or -aim_dir
                end
            elseif has_target and target_player and target_player.Character then
                local target_char = target_player.Character
                local hit_part_name = silent_cfg["Hit Location"] or "Head"
                local target_part = target_char:FindFirstChild(hit_part_name) or target_char:FindFirstChild("Head") or target_char:FindFirstChild("HumanoidRootPart")
                if ray_result and ray_result.Instance and ray_result.Instance:IsDescendantOf(target_char) then
                    hit_position = ray_result.Position
                    hit_instance = ray_result.Instance
                    hit_normal = ray_result.Normal
                elseif target_part then
                    hit_position = target_part.Position
                    hit_instance = target_part
                    hit_normal = ray_result and ray_result.Normal or -aim_dir
                else
                    hit_position = ray_result and ray_result.Position or (muzzle_pos + ray_vec)
                    hit_instance = ray_result and ray_result.Instance or nil
                    hit_normal = ray_result and ray_result.Normal or -aim_dir
                end
            else
                hit_position = ray_result and ray_result.Position or (muzzle_pos + ray_vec)
                hit_instance = ray_result and ray_result.Instance or nil
                hit_normal = ray_result and ray_result.Normal or -aim_dir
            end
            if hit_instance and target_player and hit_instance:IsDescendantOf(target_player.Character) and emulated_backtrack_feature_enabled() then
                emulated_backtrack.last_hit[target_player] = {pos = hit_position, time = tick()}
            end
            hit_position, hit_instance, hit_normal = apply_damage_modifier(tool.Name, hit_position, hit_instance, hit_normal, target_player)
            if not game_support.is("da hood") then
                hit_normal = (muzzle_pos - hit_position).Unit
            elseif not hit_normal or hit_normal == Vector3.zero then
                hit_normal = -aim_dir
            end
            local visual_origin = get_muzzle_position(tool) or muzzle_pos
            create_bullet(handle, visual_origin, hit_position, client_redirect_position(tool.Name))
            last_local_shot = tick()
            local shoot_origin = use_infinite_range and bullet_tp.server_origin(muzzle_pos, hit_position, weapon_range) or muzzle_pos
            game_support.shoot(handle, shoot_origin, hit_position, hit_instance, hit_normal)
        end
        if tap < double_tap_count then
            task.wait(0.03)
        end
    end
end
local function hook_weapon(tool)
    if not tool:IsA("Tool") or hooked_tools[tool] or tool:GetAttribute("AdderallHooked") then return end
    if not is_gun(tool) then return end
    hooked_tools[tool] = true
    tool:SetAttribute("AdderallHooked", true)
    local cur = game_support.get_current()
    if cur and cur.rewrite_gun == false then
        if game_support.uses("hoodcustoms") then
            local gdata = hoodcustoms_gun_data[tool.Name]
            local cooldown = gdata and gdata.cooldown or 0.25
            local is_auto = gdata and gdata.auto or false
            local last_hc_fire = 0
            local hc_held = false
            tool.Enabled = false
            track_connection(tool:GetPropertyChangedSignal("Enabled"):Connect(function()
                if tool.Enabled and tool.Parent == local_player.Character then
                    tool.Enabled = false
                end
            end))
            local function fire_hc()
                local char = local_player.Character
                if not char or tool.Parent ~= char then return end
                if tick() - last_hc_fire < cooldown then return end
                if not gdata or tool.Name == "[Firework Launcher]" then return end
                if tool.Name == "[Flintlock]" and char.Parent == (workspace:FindFirstChild("Players") and workspace.Players:FindFirstChild("InBox")) then return end
                local body_effects = char:FindFirstChild("BodyEffects")
                local handle = tool:FindFirstChild("Handle")
                local upper_torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
                if not body_effects or not handle or not upper_torso then return end
                local reloading = body_effects:FindFirstChild("Reloading_CLIENT")
                if reloading and reloading.Value == true then return end
                local ammo = (tool:FindFirstChild("Script") and tool.Script:FindFirstChild("Ammo") and tool.Script.Ammo:FindFirstChild("CLIENT")) or tool:FindFirstChild("Ammo") or tool:FindFirstChild("AMMO")
                if not ammo or not ammo:IsA("ValueBase") or tonumber(ammo.Value) <= 0 then
                    hoodcustoms_empty_click(tool)
                    return
                end
                local rage_active = is_rage_mode_active()
                if not rage_active and not hoodcustoms_can_interact(body_effects) then return end
                local attacking = body_effects:FindFirstChild("Attacking_CLIENT")
                local shoot_sound = handle:FindFirstChild("Shoot")
                local movement_folder = char:FindFirstChild("Movement")
                if not attacking or not shoot_sound or not movement_folder then return end
                last_hc_fire = tick()
                local muzzle = get_muzzle_position(tool) or (handle and handle.Position) or (char:FindFirstChild("Head") and char.Head.Position) or camera.CFrame.Position
                local silent_cfg = config["Silent Aim"] or {}
                local target_player = get_feature_target(resolve_range_check(silent_cfg, tool), false, false)
                if not target_player and state.current_target and state.current_target.Parent and state.current_target.Character and is_character_alive(state.current_target.Character) then
                    target_player = state.current_target
                end
                local has_target = target_player and target_player.Character and (target_player == state.current_target or passes_target_conditions(target_player, get_feature_checks(silent_cfg), false, false))
                local aim
                if has_target then
                    local hit_loc = silent_cfg["Hit Location"] or "Head"
                    aim = resolve_hit_position(target_player.Character, hit_loc, silent_cfg["Nearest Point"])
                    if not aim then
                        local part = target_player.Character:FindFirstChild(hit_loc) or target_player.Character:FindFirstChild("Head") or target_player.Character:FindFirstChild("HumanoidRootPart")
                        if part then aim = part.Position end
                    end
                end
                if not aim then
                    local mouse_ray = mouse.UnitRay
                    local mres = workspace:Raycast(mouse_ray.Origin, mouse_ray.Direction * 1000)
                    aim = mres and mres.Position or (mouse_ray.Origin + mouse_ray.Direction * 1000)
                end
                local block_params = RaycastParams.new()
                block_params.FilterType = Enum.RaycastFilterType.Exclude
                block_params.FilterDescendantsInstances = { workspace:FindFirstChild("Players") or workspace, workspace:FindFirstChild("Ignored") or workspace }
                block_params.IgnoreWater = true
                local blocked = workspace:Raycast(upper_torso.Position, muzzle - upper_torso.Position, block_params)
                if blocked then
                    aim = blocked.Position
                end
                if (aim - muzzle).Magnitude < 0.05 then
                    aim = muzzle + camera.CFrame.LookVector * 10
                end
                local pellets = hoodcustoms_get_pellets(muzzle, aim, gdata.is_shotgun)
                local skin = tool:GetAttribute("SKIN") or "None"
                ammo.Value = ammo.Value - 1
                attacking.Value = true
                task.delay(cooldown, function()
                    if attacking then attacking.Value = false end
                end)
                pcall(function()
                    local mbe = replicated_storage:FindFirstChild("MainBindedEvent")
                    if mbe then mbe:Fire("GunFired") end
                end)
                local snd = shoot_sound:Clone()
                debris:AddItem(snd, 2)
                snd.Parent = handle
                snd:Play()
                local reduce_walk = Instance.new("NumberValue")
                debris:AddItem(reduce_walk, gdata.slowdown_time)
                reduce_walk.Name = "ReduceWalk"
                reduce_walk.Parent = movement_folder
                hoodcustoms_shot_index = hoodcustoms_shot_index + 1
                local index = hoodcustoms_shot_index
                local ray_filter = { workspace:FindFirstChild("Ignored") or workspace, char, camera }
                local ray_params = RaycastParams.new()
                ray_params.FilterType = Enum.RaycastFilterType.Exclude
                ray_params.FilterDescendantsInstances = ray_filter
                ray_params.IgnoreWater = true
                local hits = {}
                for pellet_index, direction in ipairs(pellets) do
                    local result = workspace:Raycast(muzzle, direction * 200, ray_params)
                    local end_pos = result and result.Position or (muzzle + direction * 200)
                    pcall(hoodcustoms_draw_tracer, muzzle, end_pos, skin)
                    if result and result.Instance then
                        local part = result.Instance
                        local model = part:FindFirstAncestorOfClass("Model")
                        if model and model:FindFirstChildOfClass("Humanoid") then
                            table.insert(hits, {
                                PELLET = pellet_index,
                                MODEL = model,
                                PART = part,
                                POSITION = end_pos
                            })
                            pcall(function()
                                local te = model:FindFirstChild("BodyEffects")
                                local deflected = te and te:FindFirstChild("BULLET_DEFLECT")
                                local sound_name = deflected and "BulletDeflect" or "HitSound"
                                local st = replicated_storage:FindFirstChild(sound_name)
                                if st then
                                    local s = st:Clone()
                                    debris:AddItem(s, 3)
                                    s.Parent = part
                                    s:Play()
                                end
                            end)
                        end
                    end
                end
                if rage_active and target_player and target_player.Character and #hits == 0 then
                    local target_part = target_player.Character:FindFirstChild("Head") or target_player.Character:FindFirstChild("HumanoidRootPart") or target_player.Character:FindFirstChildWhichIsA("BasePart")
                    if target_part then
                        table.insert(hits, {
                            PELLET = 1,
                            MODEL = target_player.Character,
                            PART = target_part,
                            POSITION = target_part.Position
                        })
                    end
                end
                local main_event = replicated_storage:FindFirstChild("MainEvent")
                if main_event then
                    main_event:FireServer("Shoot", { ORIGIN = muzzle, AIM = aim, INDEX = index, HITS = hits })
                end
                pcall(hoodcustoms_flash_muzzle, tool)
            end
            track_connection(user_input_service.InputBegan:Connect(function(input, gpe)
                if gpe or user_input_service:GetFocusedTextBox() then return end
                if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
                if tool.Parent ~= local_player.Character then return end
                hc_held = true
                fire_hc()
                if is_auto then
                    task.spawn(function()
                        while hc_held and tool.Parent == local_player.Character do
                            task.wait(cooldown)
                            if not hc_held or tool.Parent ~= local_player.Character then break end
                            fire_hc()
                        end
                    end)
                end
            end))
            track_connection(user_input_service.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    hc_held = false
                end
            end))
            track_connection(tool.Unequipped:Connect(function()
                hc_held = false
                tool.Enabled = true
                hooked_tools[tool] = nil
                tool:SetAttribute("AdderallHooked", nil)
            end))
            return
        end
        if game_support.uses("voidfalls") then
            track_connection(tool.Activated:Connect(function()
                local char = local_player.Character
                if not char or tool.Parent ~= char then return end
                if not is_character_alive(char) then return end
                local be = char:FindFirstChild("BodyEffects")
                if be then
                    local ko = be:FindFirstChild("K.O")
                    if ko and ko.Value == true then return end
                    local reloading = be:FindFirstChild("Reloading") or be:FindFirstChild("Reloading_CLIENT")
                    if reloading and reloading.Value == true then return end
                end
                local ammo = (tool:FindFirstChild("Script") and (tool.Script:FindFirstChild("AMMO") or tool.Script:FindFirstChild("Ammo"))) or tool:FindFirstChild("AMMO") or tool:FindFirstChild("Ammo")
                if ammo and ammo:IsA("ValueBase") and tonumber(ammo.Value) and tonumber(ammo.Value) <= 0 then
                    return
                end
                local silent_cfg = config["Silent Aim"] or {}
                local target_player = get_feature_target(resolve_range_check(silent_cfg, tool), false, false)
                if not target_player and state.current_target and state.current_target.Parent and state.current_target.Character and is_character_alive(state.current_target.Character) then
                    target_player = state.current_target
                end
                local has_target = target_player and target_player.Character and (target_player == state.current_target or passes_target_conditions(target_player, get_feature_checks(silent_cfg), false, false))
                if not has_target then return end
                local hit_loc = silent_cfg["Hit Location"] or "Head"
                local hit_pos = resolve_hit_position(target_player.Character, hit_loc, silent_cfg["Nearest Point"])
                if not hit_pos then
                    local target_part = target_player.Character:FindFirstChild(hit_loc) or target_player.Character:FindFirstChild("Head") or target_player.Character:FindFirstChild("HumanoidRootPart")
                    if target_part then hit_pos = target_part.Position end
                end
                if not hit_pos then return end
                local game_ex = config["Game Specific"] or {}
                local vf_cfg = game_ex["Void Falls"] or {}
                local btp_cfg = vf_cfg["Bullet TP"] or {}
                if btp_cfg["Enabled"] == true or btp_cfg["enabled"] == true then
                    bullet_tp.teleport(tool, char, hit_pos)
                end
                local remote = game_support.get_remote("voidfalls")
                if remote then
                    remote:FireServer("MOUSE", hit_pos)
                end
            end))
            return
        end
        track_connection(tool.Activated:Connect(function()
            local char = local_player.Character
            if not char or tool.Parent ~= char then return end
            local silent_cfg = config["Silent Aim"] or {}
            local target_player = get_feature_target(resolve_range_check(silent_cfg, tool), false, false)
            if not target_player and state.current_target and state.current_target.Parent and state.current_target.Character and is_character_alive(state.current_target.Character) then
                target_player = state.current_target
            end
            local has_target = target_player and target_player.Character and (target_player == state.current_target or passes_target_conditions(target_player, get_feature_checks(silent_cfg), false, false))
            if not has_target then return end
            local hit_loc = silent_cfg["Hit Location"] or "Head"
            local hit_pos = resolve_hit_position(target_player.Character, hit_loc, silent_cfg["Nearest Point"])
            if not hit_pos then
                local target_part = target_player.Character:FindFirstChild(hit_loc) or target_player.Character:FindFirstChild("Head") or target_player.Character:FindFirstChild("HumanoidRootPart")
                if target_part then hit_pos = target_part.Position end
            end
            if not hit_pos then return end
            local muzzle_pos = get_muzzle_position(tool) or (char:FindFirstChild("Head") and char.Head.Position) or camera.CFrame.Position
            local target_part = target_player.Character:FindFirstChild(hit_loc) or target_player.Character:FindFirstChild("Head")
            game_support.shoot(tool:FindFirstChild("Handle"), muzzle_pos, hit_pos, target_part)
        end))
        return
    end
    clean_scripts(tool)
    local last_fire = 0
    local firing = false
    local fire_token = 0
    local function stop_firing()
        firing = false
        state.is_shooting = false
    end
    local function get_tool_remote()
        return tool:FindFirstChild("RemoteEvent") or tool:FindFirstChild("Server") or tool:FindFirstChild("Shoot")
    end
    track_connection(tool.Activated:Connect(function()
        local char = local_player.Character
        if not char or tool.Parent ~= char then return end
        local weapon_mods = config["Weapon Modifications"] or {}
        local rage_active = is_rage_mode_active()
        local force_register = rage_active
        if not force_register and not can_shoot(char) then return end
        local category = (weapon_data[tool.Name] and weapon_data[tool.Name].category) or (autos[tool.Name] and "Auto") or (bursts[tool.Name] and "Burst") or "Single"
        local is_auto = category == "Auto" or category == "AutoShotgun"
        local is_burst = category == "Burst"
        local default_cooldown = gun_modifier_lib.get_cooldown(tool)
        local delay_cfg = weapon_mods["Delay Changer"] or (config["Combat"] and config["Combat"]["Delay Changer"])
        local delay_enabled = delay_cfg and (delay_cfg["Enabled"] == true or delay_cfg["enabled"] == true)
        local configured_delay = delay_enabled and gun_modifier_lib.get_value(delay_cfg, tool.Name) or nil
        if not game_support.supports_weapon_mods() then delay_enabled = false end
        local delay_scale = 1
        if delay_enabled and configured_delay then
            local percent = tonumber(configured_delay)
            if percent then delay_scale = math.clamp(percent / 100, 0, 1) end
        end
        local wdata = weapon_data[tool.Name]
        local fixed_gate = wdata and wdata.gate and (wdata.gate * delay_scale)
        local cooldown = tonumber(default_cooldown) or 0.2
        if cooldown ~= cooldown or math.abs(cooldown) == math.huge then cooldown = 0.2 end
        local gate = fixed_gate or (cooldown + 0.0095 + (wdata and wdata.gate_extra or 0))
        if is_auto then
            gate = fixed_gate or (cooldown + (wdata and wdata.gate_offset or 0.0095))
        elseif category == "AutoShotgun" then
            gate = fixed_gate or (cooldown * 1.5)
        elseif is_burst then
            local tol = tool:FindFirstChild("ToleranceCooldown")
            gate = tonumber(tol and tol.Value) or 0.3
        end
        local cd = tool:FindFirstChild("ShootingCooldown")
        local tool_remote = get_tool_remote()
        if is_auto then
            if firing then return end
            firing = true
            state.is_shooting = true
            fire_token = fire_token + 1
            local token = fire_token
            if tool_remote and tool_remote:IsA("RemoteEvent") then
                tool_remote:FireServer("Shoot")
            end
            task.spawn(function()
                while firing and token == fire_token and tool.Parent == char do
                    if not force_register and not can_shoot(char) then break end
                    local ammo = tool:FindFirstChild("Ammo") or tool:FindFirstChild("AMMO")
                    if ammo and ammo:IsA("ValueBase") and tonumber(ammo.Value) and tonumber(ammo.Value) <= 0 and not infinite_ammo_enabled() then break end
                    last_fire = tick()
                    emulatefire(tool)
                    task.wait(gate)
                end
                if token == fire_token then
                    stop_firing()
                end
                if tool_remote and tool_remote:IsA("RemoteEvent") then
                    tool_remote:FireServer()
                end
            end)
        elseif is_burst then
            local tolerance = gate
            if tick() - last_fire < tolerance then
                stop_firing()
                return
            end
            last_fire = tick()
            local burst_at = last_fire
            local burst_count = 3
            local ammo = tool:FindFirstChild("Ammo") or tool:FindFirstChild("AMMO")
            if ammo and ammo:IsA("ValueBase") and tonumber(ammo.Value) then
                burst_count = math.min(burst_count, tonumber(ammo.Value) or 3)
            end
            firing = true
            state.is_shooting = true
            if tool_remote and tool_remote:IsA("RemoteEvent") then
                tool_remote:FireServer("Shoot")
            end
            task.spawn(function()
                for _ = 1, burst_count do
                    if tool.Parent ~= char then break end
                    if not force_register and not can_shoot(char) then break end
                    emulatefire(tool)
                    task.wait(gate)
                end
                if not firing and last_fire == burst_at and tool.Parent == char then
                    state.is_shooting = false
                end
                if tool_remote and tool_remote:IsA("RemoteEvent") then
                    tool_remote:FireServer()
                end
            end)
            firing = false
        else
            if tick() - last_fire < gate then
                stop_firing()
                return
            end
            last_fire = tick()
            state.is_shooting = true
            if tool_remote and tool_remote:IsA("RemoteEvent") then
                tool_remote:FireServer("Shoot")
            end
            emulatefire(tool)
            if tool_remote and tool_remote:IsA("RemoteEvent") then
                tool_remote:FireServer()
            end
            firing = false
            local shot_at = last_fire
            task.delay(gate, function()
                if not firing and last_fire == shot_at and tool.Parent == char then
                    state.is_shooting = false
                end
            end)
        end
    end))
    track_connection(tool.Deactivated:Connect(function()
        firing = false
        state.is_shooting = false
    end))
end
local function sort_inventory()
    local char = local_player.Character
    local backpack = local_player:FindFirstChildOfClass("Backpack")
    if not backpack then return end
    local order = config["Game Utilities"]["Inventory Sorter"]["Order"]
    local temp_folder = Instance.new("Folder")
    temp_folder.Name = "SorterTemp"
    temp_folder.Parent = workspace
    for _, item in ipairs(backpack:GetChildren()) do
        if item:IsA("Tool") then
            item.Parent = temp_folder
        end
    end
    for _, name in ipairs(order) do
        local tool = temp_folder:FindFirstChild(name)
        if tool then
            tool.Parent = backpack
            task.wait(0.04)
        end
    end
    for _, item in ipairs(temp_folder:GetChildren()) do
        item.Parent = backpack
    end
    temp_folder:Destroy()
end
local fov_circle = Drawing and Drawing.new("Circle")
if fov_circle then
    fov_circle.Thickness = 1
    fov_circle.NumSides = 64
    fov_circle.Filled = false
    fov_circle.Visible = false
end
local trigger_fov_circle = Drawing and Drawing.new("Circle")
if trigger_fov_circle then
    trigger_fov_circle.Thickness = 1
    trigger_fov_circle.NumSides = 64
    trigger_fov_circle.Filled = false
    trigger_fov_circle.Visible = false
end
local panic_ground_cooldown = 0
local function run_panic_ground()
    local character = local_player.Character
    if not character then return end
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root or not humanoid then return end
    if tick() - panic_ground_cooldown < 0.1 then return end
    panic_ground_cooldown = tick()
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {character}
    params.IgnoreWater = true
    local origin = root.Position
    local result = workspace:Raycast(origin, Vector3.new(0, -500, 0), params)
    if not result then return end
    local velocity = root.AssemblyLinearVelocity
    root.AssemblyLinearVelocity = Vector3.new(velocity.X, 0, velocity.Z)
    root.CFrame = (root.CFrame - root.Position) + result.Position + Vector3.new(0, humanoid.HipHeight + root.Size.Y * 0.5, 0)
end

local Movement = {}
Movement.Saved = {}
Movement.RampTime = 0.15
Movement.Bypass = { Velocity = Vector3.zero, Restores = 0, Limit = 3 }
Movement.WallJumpsUsed = 0
Movement.WallJumpParams = RaycastParams.new()
Movement.WallJumpParams.FilterType = Enum.RaycastFilterType.Exclude
Movement.WallJumpFilter = {}
Movement.WallDetectRange = 3
Movement.WallMaxNormalY = 0.5
Movement.WallDirs = {}
Movement.WallDiagonal = 0.7071067811865476
Movement.CachedHumanoid = nil
Movement.CachedCharacter = nil
Movement.HumanoidStamp = 0
Movement.JumpPowerBound = setmetatable({}, { __mode = "k" })
Movement.JumpPowerPending = setmetatable({}, { __mode = "k" })
Movement.JumpPowerConns = setmetatable({}, { __mode = "k" })

function Movement:GetLocalHumanoid()
    local Character = local_player.Character
    if Movement.CachedCharacter == Character and Movement.CachedHumanoid and Movement.CachedHumanoid.Parent == Character then
        return Character, Movement.CachedHumanoid
    end
    local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")
    Movement.CachedCharacter = Character
    Movement.CachedHumanoid = Humanoid
    return Character, Humanoid
end

function Movement:Reset()
    table.clear(Movement.Saved)
    Movement.Ramp = nil
    Movement.Bypass.Velocity, Movement.Bypass.Restores = Vector3.zero, 0
end

function Movement:Toggled(Section, StateKey)
    local player_mods = config["Player Modifications"] or get_bind_value("Player Modifications")
    local Cfg = (player_mods and (player_mods[Section] or player_mods[tostring(Section):lower()])) or config[Section] or get_bind_value(Section)
    if type(Cfg) ~= "table" then return nil end
    local is_enabled = Cfg["Enabled"] == true or Cfg["enabled"] == true
    if not is_enabled then return nil end
    if StateKey and state[StateKey] ~= true then
        return nil
    end
    return Cfg
end

function Movement:Situation(Humanoid)
    if Humanoid.Health > 0 and Humanoid.Health <= 25 then
        return "Low Health"
    end
    local Tool = local_player.Character and local_player.Character:FindFirstChildOfClass("Tool")
    if Tool then
        local Ammo = Tool:FindFirstChild("Ammo") or Tool:FindFirstChild("AMMO")
        local Reloading = Tool:FindFirstChild("Reloading")
        if (Ammo and tonumber(Ammo.Value) == 0) or (Reloading and Reloading.Value == true) then
            return "Reload"
        end
    end
    local char = local_player.Character
    local body_effects = char and char:FindFirstChild("BodyEffects")
    if body_effects then
        for _, name in ipairs({ "Reload", "Reloading", "ReloadEvent" }) do
            local flag = body_effects:FindFirstChild(name)
            if flag and flag:IsA("ValueBase") and flag.Value == true then
                return "Reload"
            end
        end
    end
    if state.is_shooting then
        return "Shooting"
    end
    if Tool and knife_tools[Tool.Name] then
        return "Knife"
    end
    return "Normal"
end

function Movement:Multiplier(Cfg, Situation)
    local Mults = Cfg["Multipliers"] or Cfg["multipliers"]
    if type(Mults) == "table" then
        local entry = Mults[Situation]
        if type(entry) == "table" then
            return tonumber(entry["Multiplier"] or entry["multiplier"]) or 1
        elseif type(entry) == "number" then
            return entry
        end
        local normal_entry = Mults["Normal"] or Mults["normal"]
        if type(normal_entry) == "table" then
            return tonumber(normal_entry["Multiplier"] or normal_entry["multiplier"]) or 1
        elseif type(normal_entry) == "number" then
            return normal_entry
        end
    end
    return tonumber(Cfg["Multiplier"] or Cfg["multiplier"]) or 1
end

function Movement:Hold(Humanoid, Property, Value)
    if Movement.Saved[Property] == nil then
        Movement.Saved[Property] = Humanoid[Property]
    end
    if Humanoid[Property] ~= Value then
        Humanoid[Property] = Value
    end
end

function Movement:Restore(Humanoid, Property)
    local Previous = Movement.Saved[Property]
    if Previous == nil then return end
    Movement.Saved[Property] = nil
    if Humanoid and Humanoid.Parent and Humanoid[Property] ~= Previous then
        Humanoid[Property] = Previous
    end
end

function Movement:StepSpeed(Character, Humanoid, Cfg, Situation)
    if not Cfg then
        Movement.Ramp = nil
        Movement:Restore(Humanoid, "WalkSpeed")
        return
    end
    local mult = Movement:Multiplier(Cfg, Situation)
    local Speed = 16 * mult
    local mode = tostring(Cfg["Mode"] or Cfg["mode"] or "Walkspeed"):lower()
    local Ramp = Cfg["Ramp"]
    local Root = Character and Character:FindFirstChild("HumanoidRootPart")
    
    if mode == "velocity" and Root then
        Movement.Ramp = nil
        local current_velocity = Root.AssemblyLinearVelocity
        local move_direction = Humanoid.MoveDirection
        Root.AssemblyLinearVelocity = Vector3.new(move_direction.X * Speed, current_velocity.Y, move_direction.Z * Speed)
        return
    end
    
    if type(Ramp) == "table" and Ramp["Enabled"] == true and Root then
        local Now = os.clock()
        local Velocity = Root.AssemblyLinearVelocity
        local State = Movement.Ramp
        if not State then
            State = { Time = Now, X = Velocity.X, Z = Velocity.Z }
            Movement.Ramp = State
        end
        local Alpha = 1 - math.exp(-math.clamp(Now - State.Time, 0, 0.1) / Movement.RampTime)
        State.Time = Now
        local Move = Humanoid.MoveDirection
        State.X = State.X + (Move.X * Speed - State.X) * Alpha
        State.Z = State.Z + (Move.Z * Speed - State.Z) * Alpha
        Movement:Hold(Humanoid, "WalkSpeed", math.sqrt(State.X * State.X + State.Z * State.Z))
        Root.AssemblyLinearVelocity = Vector3.new(State.X, Velocity.Y, State.Z)
        return
    end
    
    Movement.Ramp = nil
    Movement:Hold(Humanoid, "WalkSpeed", Speed)
end

function Movement:StepJump(Humanoid, Cfg, Situation)
    if not Cfg then
        Movement:Restore(Humanoid, "JumpPower")
        return
    end
    Humanoid.UseJumpPower = true
    Movement:Hold(Humanoid, "JumpPower", 50 * Movement:Multiplier(Cfg, Situation))
end

function Movement:StepModifiers(Character, Humanoid)
    local Speed = Movement:Toggled("Speed", "speed_active")
    local Jump = Movement:Toggled("Jump", "jump_active")
    local Situation = (Speed or Jump) and Movement:Situation(Humanoid) or nil
    Movement:StepSpeed(Character, Humanoid, Speed, Situation)
    Movement:StepJump(Humanoid, Jump, Situation)
end

function Movement:Restrained(Character)
    local BodyEffects = Character:FindFirstChild("BodyEffects")
    if not BodyEffects then return false end
    local Knocked, Cuffed = BodyEffects:FindFirstChild("K.O"), BodyEffects:FindFirstChild("Cuff")
    return (Knocked and Knocked.Value == true) or (Cuffed and Cuffed.Value == true) or false
end

function Movement:StepBypass()
    local Bypass = Movement.Bypass
    local Cfg = Movement:Toggled("Speed", "speed_active")
    local BypassCfg = Cfg and Cfg["Bypass"]
    if type(BypassCfg) ~= "table" or BypassCfg["Enabled"] ~= true then
        Bypass.Velocity, Bypass.Restores = Vector3.zero, 0
        return
    end
    local Character, Humanoid = Movement:GetLocalHumanoid()
    local Root = Character and Character:FindFirstChild("HumanoidRootPart")
    if not Root or not Humanoid or Humanoid.Health <= 0 or Humanoid.Sit or Humanoid.PlatformStand or Movement:Restrained(Character) then
        Bypass.Velocity, Bypass.Restores = Vector3.zero, 0
        return
    end
    if type(_G.CurrentWS) == "number" and _G.CurrentWS < 16 then
        _G.CurrentWS = 22
    end
    local Velocity, Last = Root.AssemblyLinearVelocity, Bypass.Velocity
    if Velocity.Magnitude < 5 and Last.Magnitude > 16 and Humanoid.MoveDirection.Magnitude > 0 then
        if Bypass.Restores < Bypass.Limit then
            Bypass.Restores = Bypass.Restores + 1
            Root.AssemblyLinearVelocity = Last
            return
        end
        Bypass.Velocity, Bypass.Restores = Vector3.zero, 0
        return
    end
    Bypass.Velocity, Bypass.Restores = Velocity, 0
end

function Movement:RemoveJumpPower(Character)
    if not Character then return end
    local Humanoid = Character:FindFirstChildOfClass("Humanoid") or Character:WaitForChild("Humanoid", 10)
    if not Humanoid or Movement.JumpPowerBound[Character] then return end
    Movement.JumpPowerBound[Character] = true
    local LastJumpPower = Humanoid.JumpPower
    Movement.JumpPowerConns[Character] = track_connection(Humanoid:GetPropertyChangedSignal("JumpPower"):Connect(function()
        local player_mods = config["Player Modifications"] or get_bind_value("Player Modifications")
        if not (player_mods and player_mods["No Jump Cooldown"]) then return end
        if Humanoid.JumpPower ~= 0 then
            LastJumpPower = Humanoid.JumpPower
        else
            Humanoid.JumpPower = LastJumpPower
        end
    end))
end

function Movement:GetWall(Character, HRP)
    local Filter = Movement.WallJumpFilter
    local Count = 1
    Filter[1] = Character
    local ignored = workspace:FindFirstChild("Ignored")
    if ignored then
        Count = Count + 1
        Filter[Count] = ignored
    end
    local bush = workspace:FindFirstChild("Bush")
    if bush then
        Count = Count + 1
        Filter[Count] = bush
    end
    for i = Count + 1, #Filter do Filter[i] = nil end
    local Params = Movement.WallJumpParams
    Params.FilterDescendantsInstances = Filter
    local CF = HRP.CFrame
    local Look, Right = CF.LookVector, CF.RightVector
    local Dirs = Movement.WallDirs
    Dirs[1], Dirs[2], Dirs[3], Dirs[4] = Look, -Look, Right, -Right
    Dirs[5] = (Look + Right) * Movement.WallDiagonal
    Dirs[6] = (Look - Right) * Movement.WallDiagonal
    Dirs[7] = (Right - Look) * Movement.WallDiagonal
    Dirs[8] = (-Look - Right) * Movement.WallDiagonal
    local Origin = HRP.Position
    local Range = Movement.WallDetectRange
    local MaxNormalY = Movement.WallMaxNormalY
    for Index = 1, 8 do
        local Hit = workspace:Raycast(Origin, Dirs[Index] * Range, Params)
        if Hit and Hit.Instance and Hit.Instance.CanCollide and Hit.Instance.Transparency < 1 and math.abs(Hit.Normal.Y) <= MaxNormalY then
            return Hit
        end
    end
    return nil
end

function Movement:GetWallJumpPower(Character, Cfg)
    local Mults = Cfg["Multipliers"] or Cfg["multipliers"] or {}
    local Equipped = Character:FindFirstChildOfClass("Tool")
    if Equipped and knife_tools[Equipped.Name] then
        return 50 * (tonumber(Mults["Knife"] or (type(Mults["Knife"]) == "table" and Mults["Knife"].Multiplier)) or 1.4)
    end
    return 50 * (tonumber(Mults["Regular"] or (type(Mults["Regular"]) == "table" and Mults["Regular"].Multiplier)) or tonumber(Cfg["Multiplier"] or Cfg["multiplier"]) or 1.2)
end

function Movement:StepWallJumpReset()
    if Movement.WallJumpsUsed == 0 then return end
    local _, Humanoid = Movement:GetLocalHumanoid()
    if Humanoid and Humanoid.FloorMaterial ~= Enum.Material.Air then
        Movement.WallJumpsUsed = 0
    end
end

function Movement:WallJump()
    local player_mods = config["Player Modifications"] or get_bind_value("Player Modifications")
    local Cfg = player_mods and (player_mods["Wall Jump"] or player_mods["wall_jump"])
    if not Cfg or (Cfg["Enabled"] ~= true and Cfg["enabled"] ~= true) then return end
    local Character, Humanoid = Movement:GetLocalHumanoid()
    if not Humanoid or Humanoid:GetState() ~= Enum.HumanoidStateType.Freefall then return end
    local mode = Cfg["Mode"] or Cfg["mode"] or "Double"
    if mode == "Double" and Movement.WallJumpsUsed >= 1 then return end
    local HRP = Character:FindFirstChild("HumanoidRootPart")
    if not HRP or not Movement:GetWall(Character, HRP) then return end
    local Power = Movement:GetWallJumpPower(Character, Cfg)
    Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    HRP.AssemblyLinearVelocity = Vector3.new(HRP.AssemblyLinearVelocity.X, Power, HRP.AssemblyLinearVelocity.Z)
    Movement.WallJumpsUsed = Movement.WallJumpsUsed + 1
end

function Movement:StepSpiderman()
    local player_mods = config["Player Modifications"] or get_bind_value("Player Modifications")
    local Cfg = player_mods and (player_mods["Wall Jump"] or player_mods["wall_jump"])
    if not Cfg or (Cfg["Enabled"] ~= true and Cfg["enabled"] ~= true) then return end
    local mode = Cfg["Mode"] or Cfg["mode"]
    if mode ~= "Infinite" or Cfg["Spiderman"] ~= true then return end
    local Character, Humanoid = Movement:GetLocalHumanoid()
    if not Humanoid or Humanoid.Health <= 0 or Humanoid.FloorMaterial ~= Enum.Material.Air then return end
    local HRP = Character:FindFirstChild("HumanoidRootPart")
    if not HRP or not Movement:GetWall(Character, HRP) then return end
    local Power = Movement:GetWallJumpPower(Character, Cfg)
    HRP.AssemblyLinearVelocity = Vector3.new(HRP.AssemblyLinearVelocity.X, Power, HRP.AssemblyLinearVelocity.Z)
end

function Movement:Update()
    local Character, Humanoid = Movement:GetLocalHumanoid()
    if not Humanoid then
        Movement:Reset()
        return
    end
    Movement:StepModifiers(Character, Humanoid)
    local player_mods = config["Player Modifications"] or get_bind_value("Player Modifications")
    if player_mods and player_mods["Anti Trip"] and Humanoid:GetState() == Enum.HumanoidStateType.FallingDown then
        Humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
    end
    if player_mods and player_mods["Anti Stop"] and Humanoid.WalkSpeed < 16 and not state.speed_active then
        Humanoid.WalkSpeed = 16
    end
    if player_mods and player_mods["No Jump Cooldown"] and not Movement.JumpPowerBound[Character] and not Movement.JumpPowerPending[Character] then
        for old in pairs(Movement.JumpPowerBound) do
            if not old.Parent then Movement.JumpPowerBound[old] = nil end
        end
        Movement.JumpPowerPending[Character] = true
        task.spawn(function()
            Movement:RemoveJumpPower(Character)
            Movement.JumpPowerPending[Character] = nil
        end)
    end
end

track_connection(user_input_service.JumpRequest:Connect(function()
    Movement:WallJump()
end))

track_connection(run_service.Heartbeat:Connect(function()
    Movement:StepSpiderman()
    Movement:StepWallJumpReset()
    if game_support.uses("dahood") then
        Movement:StepBypass()
    end
end))
local fly_saved_walkspeed = nil
local function apply_velocity_fly(hum)
    local player_mods = config["Player Modifications"]
    if not player_mods then return end
    local fly_cfg = player_mods["Velocity Fly"] or player_mods["velocity_fly"]
    local enabled = fly_cfg and (fly_cfg["Enabled"] == true or fly_cfg["enabled"] == true)
    local char = hum and hum.Parent
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not (enabled and state.velocity_fly_active and root) then
        if fly_saved_walkspeed ~= nil and hum then
            hum.WalkSpeed = fly_saved_walkspeed
            fly_saved_walkspeed = nil
        end
        return
    end
    if fly_saved_walkspeed == nil then
        fly_saved_walkspeed = hum.WalkSpeed
    end
    hum.WalkSpeed = 0
    local fly_key = "Normal"
    local equipped = char:FindFirstChildOfClass("Tool")
    if hum.Health <= 25 then
        fly_key = "Low Health"
    elseif equipped and knife_tools[equipped.Name] then
        fly_key = "Knife"
    elseif state.is_shooting then
        fly_key = "Shooting"
    elseif equipped and equipped:FindFirstChild("Reloading") and equipped.Reloading.Value then
        fly_key = "Reload"
    end
    local mults = fly_cfg["Multipliers"] or fly_cfg["multipliers"] or {}
    local fly_entry = mults[fly_key]
    local fly_speed = tonumber(fly_entry and (fly_entry["Multiplier"] or fly_entry["multiplier"])) or 800
    local cam = workspace.CurrentCamera
    if not cam then return end
    local look = cam.CFrame.LookVector
    local right = cam.CFrame.RightVector
    local forward_input = 0
    local strafe_input = 0
    if user_input_service:IsKeyDown(Enum.KeyCode.W) then forward_input = 1 end
    if user_input_service:IsKeyDown(Enum.KeyCode.S) then forward_input = -1 end
    if user_input_service:IsKeyDown(Enum.KeyCode.A) then strafe_input = -1 end
    if user_input_service:IsKeyDown(Enum.KeyCode.D) then strafe_input = 1 end
    local horizontal = look * forward_input + right * strafe_input
    if horizontal.Magnitude > 0 then
        horizontal = horizontal.Unit * fly_speed
    end
    local vertical = 0
    if user_input_service:IsKeyDown(Enum.KeyCode.Space) then
        vertical = fly_speed
    elseif user_input_service:IsKeyDown(Enum.KeyCode.LeftControl) or user_input_service:IsKeyDown(Enum.KeyCode.RightControl) then
        vertical = -fly_speed
    end
    root.AssemblyLinearVelocity = horizontal + Vector3.new(0, vertical, 0)
end
track_connection(user_input_service.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    local target_bind = get_bind_value("General", "Keybinds", "Combat", "Target") or "C"
    local cam_bind = get_bind_value("General", "Keybinds", "Combat", "Camera Aimbot") or "C"
    local trig_bind = get_bind_value("General", "Keybinds", "Combat", "Trigger Bot") or "C"
    if input_matches_bind(input, target_bind) then
        local targeting_mode = get_targeting_mode()
        if targeting_mode == "target" then
            if state.current_target then
                state.current_target = nil
                if normalize_input_token(cam_bind) == normalize_input_token(target_bind) then
                    state.aim_assist_active = false
                end
                if normalize_input_token(trig_bind) == normalize_input_token(target_bind) then
                    state.triggerbot_active = false
                end
            else
                local cand = get_best_player(1000, get_silent_fov_args())
                if cand then
                    state.current_target = cand
                    if normalize_input_token(cam_bind) == normalize_input_token(target_bind) then
                        state.aim_assist_active = true
                    end
                    if normalize_input_token(trig_bind) == normalize_input_token(target_bind) then
                        state.triggerbot_active = true
                    end
                else
                    state.current_target = nil
                    if normalize_input_token(cam_bind) == normalize_input_token(target_bind) then
                        state.aim_assist_active = false
                    end
                    if normalize_input_token(trig_bind) == normalize_input_token(target_bind) then
                        state.triggerbot_active = false
                    end
                end
            end
        end
    end
    if normalize_input_token(cam_bind) ~= normalize_input_token(target_bind) and input_matches_bind(input, cam_bind) then
        state.aim_assist_active = not state.aim_assist_active
        if state.aim_assist_active and not state.current_target then
            local cand = get_best_player(1000, get_silent_fov_args())
            if cand then
                state.current_target = cand
            else
                state.current_target = nil
            end
        end
    end
    if normalize_input_token(trig_bind) ~= normalize_input_token(target_bind) and input_matches_bind(input, trig_bind) then
        state.triggerbot_active = not state.triggerbot_active
    end
    local esp_bind = get_bind_value("General", "Keybinds", "Visuals", "ESP") or "H"
    if input_matches_bind(input, esp_bind) then
        local visuals = config["Visuals"] or get_bind_value("Visuals")
        local esp_root = visuals and visuals["ESP"] or config["ESP"] or get_bind_value("ESP")
        if esp_root then
            local esp_key = esp_root["Enabled"] ~= nil and "Enabled" or "enabled"
            esp_root[esp_key] = not esp_root[esp_key]
            state.esp_active = esp_root[esp_key]
        end
    end
    local panel_bind = get_bind_value("General", "Keybinds", "Visuals", "Panel") or "Y"
    if input_matches_bind(input, panel_bind) then
        local panel_node = get_bind_value("Visuals", "Panel") or (config["Visuals"] and config["Visuals"]["Panel"])
        if panel_node and type(panel_node) == "table" then
            if panel_node["Enabled"] ~= nil then
                panel_node["Enabled"] = not panel_node["Enabled"]
            elseif panel_node["enabled"] ~= nil then
                panel_node["enabled"] = not panel_node["enabled"]
            end
        end
    end
    local speed_bind = get_bind_value("General", "Keybinds", "Movement", "Speed") or "V"
    if input_matches_bind(input, speed_bind) then
        state.speed_active = not state.speed_active
    end
    local jump_bind = get_bind_value("General", "Keybinds", "Movement", "Jump") or "Z"
    if input_matches_bind(input, jump_bind) then
        state.jump_active = not state.jump_active
    end
    local fly_bind = get_bind_value("General", "Keybinds", "Movement", "Velocity Fly") or "T"
    if input_matches_bind(input, fly_bind) then
        state.velocity_fly_active = not state.velocity_fly_active
    end
    local panic_bind = get_bind_value("General", "Keybinds", "Movement", "Panic Ground") or "X"
    local panic_cfg = get_bind_value("Player Modifications", "Panic Ground") or (config["Player Modifications"] and config["Player Modifications"]["Panic Ground"])
    if panic_cfg and (panic_cfg["Enabled"] == true or panic_cfg["enabled"] == true) and input_matches_bind(input, panic_bind) then
        run_panic_ground()
    end
    local sorter_bind = get_bind_value("General", "Keybinds", "Utilities", "Inventory Sorter") or "F2"
    local sorter_cfg = get_bind_value("Game Utilities", "Inventory Sorter") or (config["Game Utilities"] and config["Game Utilities"]["Inventory Sorter"])
    if input_matches_bind(input, sorter_bind) then
        if sorter_cfg and (sorter_cfg["Enabled"] == true or sorter_cfg["enabled"] == true) then
            task.spawn(sort_inventory)
        end
    end
end))
local function update_camlock_step()
    local assist_cfg = config["Aim Assist"]
    if not assist_cfg or assist_cfg["Enabled"] ~= true or not state.aim_assist_active then return end
    local self_char = local_player.Character
    if not self_char or not is_character_alive(self_char) then return end
    local checks = get_feature_checks(assist_cfg)
    if checks and checks["Gun Check"] == true then
        local equipped = self_char:FindFirstChildOfClass("Tool")
        if not is_gun(equipped) then return end
    end
    local assist_target = state.current_target
    if not assist_target or not assist_target.Parent or not assist_target.Character or not is_character_alive(assist_target.Character) then
        if get_targeting_mode() ~= "target" then
            local assist_eq = local_player.Character and local_player.Character:FindFirstChildOfClass("Tool")
            local a_dist = resolve_range_check(assist_cfg, assist_eq)
            assist_target = get_best_player(a_dist, get_silent_fov_args())
        else
            return
        end
    end
    if not assist_target or not assist_target.Character or not is_character_alive(assist_target.Character) then return end
    local self_root = self_char:FindFirstChild("HumanoidRootPart")
    local target_root = assist_target.Character:FindFirstChild("HumanoidRootPart")
    if not self_root or not target_root then return end
    local weapon_mods = config["Weapon Modifications"] or {}
    local rage_active = is_rage_mode_active()
    local force_register = rage_active
    local always_hit = rage_active
    local ignore_walls = force_register or always_hit or not (checks and checks["Visible"] == true)
    if passes_target_conditions and not passes_target_conditions(assist_target, checks, ignore_walls, true) then
        return
    end
    local target_pos = resolve_hit_position(assist_target.Character, assist_cfg["Hit Location"], assist_cfg["Nearest Point"])
    if not target_pos then return end
    local root = assist_target.Character:FindFirstChild("HumanoidRootPart")
    local vel = root and root.Velocity or Vector3.new(0, 0, 0)
    local pred = get_prediction_value(assist_cfg["Prediction"])
    local predicted_pos = target_pos + Vector3.new(vel.X * pred.X, vel.Y * pred.Y, vel.Z * pred.Z)
    local cur_cam = workspace.CurrentCamera or camera
    if cur_cam then
        local cam_pos = cur_cam.CFrame.Position
        local target_cframe = CFrame.new(cam_pos, predicted_pos)
        local smooth_cfg = assist_cfg["Smoothness"]
        local smooth_val = 0
        if smooth_cfg and smooth_cfg["Enabled"] == true then
            smooth_val = tonumber(smooth_cfg["Value"]) or 0.047
        end
        local easing_cfg = assist_cfg["Easing"]
        local alpha = math.clamp(smooth_val, 0, 1)
        if easing_cfg and easing_cfg["Enabled"] then
            alpha = ease_circular_in_out(alpha)
        end
        cur_cam.CFrame = cur_cam.CFrame:Lerp(target_cframe, alpha)
    end
end
pcall(function()
    run_service:BindToRenderStep("adderall_camlock", Enum.RenderPriority.Camera.Value + 1, update_camlock_step)
end)
track_connection(run_service.RenderStepped:Connect(function()
    camera = workspace.CurrentCamera or camera
    local mouse_now = user_input_service:GetMouseLocation()
    if is_self_knocked() then
        if state.current_target then
            state.current_target = nil
            state.aim_assist_active = false
            state.triggerbot_active = false
        end
    elseif state.current_target then
        local cur = state.current_target
        if not cur.Parent or cur.Parent ~= players or not cur.Character or not is_character_alive(cur.Character) then
            state.current_target = nil
            state.aim_assist_active = false
            state.triggerbot_active = false
        end
    end
    if fov_circle then
        local sa_fov = config["Silent Aim"] and config["Silent Aim"]["FOV"]
        local show_circle = false
        local radius = 100
        if type(sa_fov) == "table" and sa_fov["Enabled"] == true and sa_fov["Visible"] == true
            and tostring(sa_fov["Mode"] or "2D"):lower() ~= "3d" then
            show_circle = true
            radius = (tonumber(sa_fov["2D"] and sa_fov["2D"]["X"]) or 8350) * 0.05
        end
        if show_circle then
            fov_circle.Radius = radius
            fov_circle.Position = Vector2.new(mouse_now.X, mouse_now.Y)
            fov_circle.Color = Color3.fromRGB(255, 255, 255)
            fov_circle.Visible = true
        else
            fov_circle.Visible = false
        end
    end
    if trigger_fov_circle then
        local tb_fov = config["Trigger Bot"] and config["Trigger Bot"]["FOV"]
        local show_tb = false
        local tb_radius = 100
        if type(tb_fov) == "table" and tb_fov["Enabled"] == true and tb_fov["Visible"] == true then
            show_tb = true
            tb_radius = (tonumber(tb_fov["2D"] and tb_fov["2D"]["X"]) or 2350) * 0.05
        end
        if show_tb then
            trigger_fov_circle.Radius = tb_radius
            trigger_fov_circle.Position = Vector2.new(mouse_now.X, mouse_now.Y)
            trigger_fov_circle.Color = (type(tb_fov) == "table" and tb_fov["Color"]) or Color3.fromRGB(255, 255, 255)
            trigger_fov_circle.Visible = true
        else
            trigger_fov_circle.Visible = false
        end
    end
    if config["Trigger Bot"]["Enabled"] and state.triggerbot_active and not is_self_knocked() and is_character_alive(local_player.Character) then
        if tick() < state.chat_open_until then
        else
        local _tool_click_grace = 0.15
        if tick() - state.last_tool_click < _tool_click_grace then
        else
        local tool = local_player.Character and local_player.Character:FindFirstChildOfClass("Tool")
        if tool and tool:FindFirstChild("Handle") and not knife_tools[tool.Name] and not is_self_knocked() then
            local trigger_cfg = config["Trigger Bot"]
            local trigger_mode = trigger_cfg["Trigger"] and trigger_cfg["Trigger"]["Type"] or "FOV"
            local can_trigger = false
            local targeting_mode = tostring(config["General"] and config["General"]["Targeting"] or "Target"):lower()
            local target_player = nil
            if targeting_mode == "target" then
                if state.current_target and state.current_target.Parent and state.current_target.Character and is_character_alive(state.current_target.Character) then
                    target_player = state.current_target
                end
            else
                target_player = state.current_target
                if not target_player or not target_player.Parent or not target_player.Character or not is_character_alive(target_player.Character) then
                    target_player = get_best_player(resolve_range_check(trigger_cfg, tool))
                end
            end
            local trigger_max_dist = resolve_range_check(trigger_cfg, tool)
            local target_in_range = true
            if trigger_max_dist < math.huge and target_player and target_player.Character then
                local target_root = target_player.Character:FindFirstChild("HumanoidRootPart")
                local local_root = local_player.Character and local_player.Character:FindFirstChild("HumanoidRootPart")
                if target_root and local_root then
                    target_in_range = (target_root.Position - local_root.Position).Magnitude <= trigger_max_dist
                end
            end
            if target_player and target_in_range and target_player.Character and is_character_alive(target_player.Character) then
                local trigger_checks = get_feature_checks(trigger_cfg)
                local wallbang_fire = false
                if wallbang.fire_on_wallbang() then
                    local handle = tool:FindFirstChild("Handle")
                    local wb_origin = handle and handle.Position or (camera and camera.CFrame.Position)
                    if wb_origin then
                        wallbang_fire = wallbang.blocked(wb_origin, target_player.Character) and wallbang.hittable(wb_origin, target_player.Character, trigger_max_dist) ~= nil
                    end
                end
                if passes_target_conditions(target_player, trigger_checks, wallbang_fire, false) then
                    if wallbang_fire then
                        can_trigger = true
                    elseif trigger_mode == "FOV" then
                        local t_fov = trigger_cfg["FOV"]
                        if type(t_fov) == "table" and t_fov["Enabled"] == true then
                            local fov_x = tonumber(t_fov["2D"] and t_fov["2D"]["X"]) or 2350
                            local trigger_parts = { target_player.Character:FindFirstChild("HumanoidRootPart"), target_player.Character:FindFirstChild("Head") }
                            local cur_cam = workspace.CurrentCamera or camera
                            for _, part in ipairs(trigger_parts) do
                                if part and part:IsA("BasePart") then
                                    local screen_pos, on_screen = cur_cam:WorldToViewportPoint(part.Position)
                                    if on_screen then
                                        local dist = (Vector2.new(screen_pos.X, screen_pos.Y) - mouse_now).Magnitude
                                        if dist <= fov_x * 0.05 then
                                            can_trigger = true
                                            break
                                        end
                                    end
                                end
                            end
                        else
                            can_trigger = true
                        end
                    elseif trigger_mode == "Raycast" then
                        local cur_cam = workspace.CurrentCamera or camera
                        local mouse_ray = cur_cam:ViewportPointToRay(mouse_now.X, mouse_now.Y)
                        local ray_params = RaycastParams.new()
                        ray_params.FilterType = Enum.RaycastFilterType.Exclude
                        ray_params.FilterDescendantsInstances = {local_player.Character, cur_cam}
                        ray_params.IgnoreWater = true
                        local max_dist = resolve_range_check(trigger_cfg, tool)
                        if max_dist == math.huge then max_dist = 10000 end
                        local result = workspace:Raycast(mouse_ray.Origin, mouse_ray.Direction * max_dist, ray_params)
                        if result and result.Instance and (result.Instance:IsDescendantOf(target_player.Character) or result.Instance.Parent == target_player.Character) then
                            can_trigger = true
                        end
                    else
                        can_trigger = true
                    end
                end
            end
            if is_gun(tool) and can_trigger and not is_self_knocked() then
                state.last_trigger_fire = tick()
                pcall(function()
                    if is_self_knocked() or not is_character_alive(local_player.Character) then return end
                    local is_internal = false
                    if type(identifyexecutor) == "function" then
                        local exec_name = tostring(identifyexecutor()):lower()
                        if exec_name:find("prosper") or exec_name:find("adderall") then
                            is_internal = true
                        end
                    end
                    local vim_fired = false
                    if not is_internal then
                        pcall(function()
                            local vim = game:GetService("VirtualInputManager")
                            if vim and type(vim.SendMouseButtonEvent) == "function" then
                                local mouse_pos = user_input_service:GetMouseLocation()
                                vim:SendMouseButtonEvent(mouse_pos.X, mouse_pos.Y, 0, true, game, 0)
                                task.delay(0.02, function()
                                    pcall(function()
                                        vim:SendMouseButtonEvent(mouse_pos.X, mouse_pos.Y, 0, false, game, 0)
                                    end)
                                end)
                                vim_fired = true
                            end
                        end)
                    end
                    if not vim_fired then
                        pcall(function()
                            if type(mouse1click) == "function" then
                                mouse1click()
                            elseif type(mouse1press) == "function" then
                                mouse1press()
                                task.delay(0.02, function()
                                    if type(mouse1release) == "function" then
                                        mouse1release()
                                    end
                                end)
                            end
                        end)
                    end
                    pcall(function()
                        tool:Activate()
                    end)
                end)
            end
        end
        end
        end
    end
    local player_mods = config["Player Modifications"]
    if player_mods and local_player.Character and is_character_alive(local_player.Character) then
        local hum = local_player.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            apply_velocity_fly(hum)
            Movement:Update()
            local panic_cfg = player_mods["Panic Ground"]
            if panic_cfg and panic_cfg["Enabled"] and hum.Health <= 0 then
                run_panic_ground()
            end
        end
    end
end))
local function setup_character(char)
    if not char then return end
    local humanoid = char:FindFirstChildOfClass("Humanoid") or char:WaitForChild("Humanoid", 10)
    if humanoid then
        track_connection(humanoid.StateChanged:Connect(function(_, new_state)
            local player_mods = config["Player Modifications"]
            if not player_mods or not player_mods["Anti Trip"] then return end
            if new_state == Enum.HumanoidStateType.FallingDown or new_state == Enum.HumanoidStateType.Ragdoll then
                humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
            end
        end))
    end
    track_connection(char.ChildAdded:Connect(function(child)
        if child:IsA("Tool") then
            hook_weapon(child)
        end
    end))
    track_connection(char.ChildRemoved:Connect(function(child)
        if child:IsA("Tool") then
            if game_support.uses("hoodcustoms") then
                child.Enabled = true
                hooked_tools[child] = nil
                child:SetAttribute("AdderallHooked", nil)
            end
        end
    end))
    for _, child in ipairs(char:GetChildren()) do
        if child:IsA("Tool") then
            hook_weapon(child)
        end
    end
end
local backpack = local_player:FindFirstChildOfClass("Backpack")
if backpack then
    track_connection(backpack.ChildAdded:Connect(function(child)
        if child:IsA("Tool") then
            clean_scripts(child)
        end
    end))
    for _, child in ipairs(backpack:GetChildren()) do
        if child:IsA("Tool") then
            clean_scripts(child)
        end
    end
end
if local_player.Character then
    Movement.WallJumpsUsed = 0
    Movement:Reset()
    setup_character(local_player.Character)
end
track_connection(local_player.CharacterAdded:Connect(function(char)
    Movement.WallJumpsUsed = 0
    Movement:Reset()
    setup_character(char)
end))
hook_bullet_replication()
if not WYNFUSCATED then
    WYNF_JIT = WYNF_JIT or function(...) return ... end
    WYNF_JIT_MAX = WYNF_JIT_MAX or function(...) return ... end
    WYNF_NO_VIRTUALIZE = WYNF_NO_VIRTUALIZE or function(...) return ... end
    WYNF_ENCRYPT_STRINGS = WYNF_ENCRYPT_STRINGS or function(...) return ... end
end
local ESP = (function()
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")
local HttpService = game:GetService("HttpService")
local TextService = game:GetService("TextService")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera
local WtS = Camera.WorldToViewportPoint
local UIContainer = gethui and gethui() or CoreGui
local BootstrapPlayers = Players
local LPHNoVirtualize = LPH_NO_VIRTUALIZE
local ESP = {}
local ChamsContainer
local MeshChamsFolder
local ScreenGui
local PlayerRemovingConnection
local InputBeganConnection
local CurrentRunId = HttpService:GenerateGUID(false)
local oldChams = UIContainer:FindFirstChild("Adderall_Chams")
if oldChams then
    pcall(function() oldChams:Destroy() end)
end
local oldMeshFolder = Workspace:FindFirstChild("Adderall_MeshChams")
if oldMeshFolder then
    pcall(function() oldMeshFolder:Destroy() end)
end
for _, parent in ipairs({ CoreGui, LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui"), UIContainer }) do
    if parent then
        for _, child in ipairs(parent:GetChildren()) do
            if child:IsA("ScreenGui") and child.Name == "Adderall" then
                pcall(function() child:Destroy() end)
            end
        end
    end
end
local function IsMeshChamArtifact(obj)
    if not obj then
        return false
    end
    if obj:GetAttribute("Adderall_MeshCham") == true then
        return true
    end
    if obj:IsA("Model") and obj.Name == "ChamShells" then
        return true
    end
    if obj:IsA("BasePart") and obj.Name:match("^ChamShell_") then
        return true
    end
    if obj:IsA("Highlight") and obj.Name == "ChamShellHighlight" then
        return true
    end
    return false
end
local function CleanupMeshChams(root)
    if not root then
        return
    end
    for _, obj in ipairs(root:GetDescendants()) do
        if IsMeshChamArtifact(obj) then
            pcall(function() obj:Destroy() end)
        end
    end
end
local function CleanupCharacterMeshChams(character)
    if not character then
        return
    end
    for _, child in ipairs(character:GetChildren()) do
        if IsMeshChamArtifact(child) then
            pcall(function() child:Destroy() end)
        end
    end
end
CleanupMeshChams(Workspace)
for _, player in ipairs(BootstrapPlayers:GetPlayers()) do
    CleanupCharacterMeshChams(player.Character)
end
local function EnsureRootInstances()
    if not ChamsContainer or not ChamsContainer.Parent then
        ChamsContainer = Instance.new("Folder")
        ChamsContainer.Name = "Adderall_Chams"
        ChamsContainer.Parent = UIContainer
    end
    if not MeshChamsFolder or not MeshChamsFolder.Parent then
        MeshChamsFolder = Instance.new("Folder")
        MeshChamsFolder.Name = "Adderall_MeshChams"
        MeshChamsFolder.Parent = Workspace
    end
    if not ScreenGui or not ScreenGui.Parent then
        -- tear down any previous ScreenGui from an earlier execution
        pcall(function()
            local old = getgenv().Adderall_UI
            if old and old.Destroy then old:Destroy() end
        end)

        ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Name = "Adderall"
        ScreenGui.ResetOnSpawn = false
        ScreenGui.IgnoreGuiInset = true
        ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
        getgenv().Adderall_UI = ScreenGui
        local success = pcall(function()
            local target_parent = (type(gethui) == "function" and gethui()) or CoreGui
            ScreenGui.Parent = target_parent
        end)
        if not success or not ScreenGui.Parent then
            pcall(function()
                ScreenGui.Parent = LocalPlayer:FindFirstChildOfClass("PlayerGui") or LocalPlayer:WaitForChild("PlayerGui", 2)
            end)
        end

        -- reset the label + line cache so we don't hold refs to a dead GUI
        PanelLabel = nil
        PanelLines = {}
    end
end
local labelStrokeMap = setmetatable({}, { __mode = "k" })
local PanelLabel
local PanelLines = {}
local wm_frame_count = 0
local wm_last_time = nil
local wm_fps = 0
local wm_busy_accum = 0
local wm_cpu = 0
local panel_draw_interval = 0.1
local last_panel_draw = 0
local ApplyFont = function(label, font_name, font_size)
    if fonts and fonts.apply then
        fonts.apply(label, font_name, font_size)
    end
end
local function PanelColorToHex(color)
    local r = math.clamp(math.floor(color.R * 255 + 0.5), 0, 255)
    local g = math.clamp(math.floor(color.G * 255 + 0.5), 0, 255)
    local b = math.clamp(math.floor(color.B * 255 + 0.5), 0, 255)
    return string.format("#%02X%02X%02X", r, g, b)
end
local function UpdatePanel()
    if not ScreenGui then return end
    local panel = config and config.Visuals and config.Visuals.Panel
    if type(panel) ~= "table" or panel.Enabled == false then
        if PanelLabel then PanelLabel.Visible = false end
        return
    end
    local panel_draw_now = os.clock()
    if panel_draw_now - last_panel_draw < panel_draw_interval then return end
    last_panel_draw = panel_draw_now
    if not PanelLabel or not PanelLabel.Parent then
        PanelLabel = Instance.new("TextLabel")
        PanelLabel.Name = "AdderallPanel"
        PanelLabel.BackgroundTransparency = 1
        PanelLabel.RichText = false
        PanelLabel.TextXAlignment = Enum.TextXAlignment.Left
        PanelLabel.TextYAlignment = Enum.TextYAlignment.Top
        PanelLabel.AnchorPoint = Vector2.new(0, 0.5)
        PanelLabel.Size = UDim2.new(0, 360, 0, 84)
        PanelLabel.Text = ""
        PanelLabel.ClipsDescendants = true
        PanelLabel.Parent = ScreenGui
        PanelLines = {}
        for i = 1, 8 do
            local line = Instance.new("TextLabel")
            line.BackgroundTransparency = 1
            line.Text = ""
            line.Size = UDim2.new(1, 0, 0, 14)
            line.Position = UDim2.new(0, 0, 0, (i - 1) * 14)
            line.TextXAlignment = Enum.TextXAlignment.Left
            line.TextYAlignment = Enum.TextYAlignment.Top
            line.TextStrokeTransparency = 0
            line.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            line.RichText = true
            pcall(ApplyFont, line, "Smallest Pixel-7", 13)
            line.Parent = PanelLabel
            PanelLines[i] = line
        end
    end
    local placement = panel.Placement or panel.placement
    local place_x, place_y = 0, 0
    if type(placement) == "table" then
        place_x = tonumber(placement[1]) or 0
        place_y = tonumber(placement[2]) or 0
    end
    PanelLabel.Position = UDim2.new(0, place_x, 0.5, place_y)
    local textSize = tonumber(panel.Size) or 13
    local panel_font = panel.Font or panel.font or "Smallest Pixel-7"
    local colors = panel.Colors or {}
    local normalHex = PanelColorToHex(colors.Normal or Color3.fromRGB(255, 255, 255))
    local toggledHex = PanelColorToHex(colors.Toggled or Color3.fromRGB(134, 255, 150))
    local untoggledHex = PanelColorToHex(colors.Untoggled or Color3.fromRGB(255, 134, 134))
    local targetHex = PanelColorToHex(colors.Target or colors.Accent or Color3.fromRGB(168, 89, 255))
    local accentHex = PanelColorToHex(colors.Accent or Color3.fromRGB(168, 89, 255))
    local target = state and state.current_target
    if not target and get_targeting_mode() ~= "target" then
        local panel_eq = local_player.Character and local_player.Character:FindFirstChildOfClass("Tool")
        local panel_dist = resolve_range_check(config["Silent Aim"], panel_eq)
        target = get_best_player(panel_dist, get_silent_fov_args())
    end
    local targetName = target and (target.DisplayName or target.Name) or "none"
    targetName = tostring(targetName):lower()
    local bt_cfg = config["Backtrack"] or {}
    local eb_cfg = bt_cfg["Emulated Backtrack"] or {}
    local bt_enabled = (bt_cfg["Enabled"] == true or bt_cfg["enabled"] == true)
    local bt_active = false
    if bt_enabled and target then
        local history = backtrack_history[target]
        if history and #history > 0 then
            bt_active = true
        end
    end
    local bt_str = bt_active and "true" or "false"
    local bt_color = bt_active and toggledHex or untoggledHex
    local target_dist = 0
    if target and target.Character then
        local troot = target.Character:FindFirstChild("HumanoidRootPart")
        local sroot = local_player.Character and local_player.Character:FindFirstChild("HumanoidRootPart")
        if troot and sroot then
            target_dist = math.floor((troot.Position - sroot.Position).Magnitude + 0.5)
        end
    end
    local dist_str = tostring(target_dist)
    local cam = state and state.aim_assist_active
    local cam_str = cam and "on" or "off"
    local cam_color = cam and toggledHex or untoggledHex
    local trig = state and state.triggerbot_active
    local trig_str = trig and "on" or "off"
    local trig_color = trig and toggledHex or untoggledHex
    local wm_ping = 0
    pcall(function()
        local stats_service = game:GetService("Stats")
        wm_ping = math.floor(stats_service.Network.ServerStatsItem["Data Ping"]:GetValue() + 0.5)
    end)
    local wmText = tostring(panel.Watermark or panel.Text or "adderall.club")
    if (panel.OnTop or panel.ShowOnTop) and not wmText:find("on top") then
        wmText = wmText .. " on top"
    end
    local wmHtml
    local mainPart, extPart, restPart = wmText:match("^(.-)%.([^%s]+)(.*)$")
    if mainPart and extPart then
        wmHtml = string.format('<font color="%s">%s.</font><font color="%s">%s</font><font color="%s">%s</font>', normalHex, mainPart, accentHex, extPart, normalHex, restPart or "")
    else
        wmHtml = string.format('<font color="%s">%s</font>', accentHex, wmText)
    end
    local function setLine(index, text)
        local line = PanelLines[index]
        if not line or not line.Parent then
            line = Instance.new("TextLabel")
            line.BackgroundTransparency = 1
            line.Text = ""
            line.Size = UDim2.new(1, 0, 0, 14)
            line.Position = UDim2.new(0, 0, 0, (index - 1) * 14)
            line.TextXAlignment = Enum.TextXAlignment.Left
            line.TextYAlignment = Enum.TextYAlignment.Top
            line.TextStrokeTransparency = 0
            line.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            line.RichText = true
            line.Parent = PanelLabel
            PanelLines[index] = line
        end
        pcall(ApplyFont, line, panel_font, textSize)
        if line.TextSize ~= textSize then
            line.TextSize = textSize
        end
        if line.Text ~= text then
            line.Text = text
        end
        if not line.Visible then
            line.Visible = true
        end
    end
    local bt_label = (panel.BacktrackColon == true) and "backtrack:" or "backtrack"
    setLine(1, wmHtml)
    setLine(2, string.format('<font color="%s">CPU - </font><font color="%s">%s%%</font><font color="%s"> / Ping: </font><font color="%s">%sms</font>', normalHex, toggledHex, tostring(wm_cpu or 0), normalHex, toggledHex, tostring(wm_ping)))
    setLine(3, string.format('<font color="%s">target: </font><font color="%s">%s</font><font color="%s"> (%s </font><font color="%s">%s</font><font color="%s">, target distance: </font><font color="%s">%s</font><font color="%s">)</font>', normalHex, targetHex, targetName, normalHex, bt_label, bt_color, bt_str, normalHex, targetHex, dist_str, normalHex))
    setLine(4, string.format('<font color="%s">camera aimbot: </font><font color="%s">%s</font>', normalHex, cam_color, cam_str))
    setLine(5, string.format('<font color="%s">triggerbot: </font><font color="%s">%s</font>', normalHex, trig_color, trig_str))
    setLine(6, string.format('<font color="%s">emulated backtrack: </font><font color="%s">%s</font>', normalHex, toggledHex, tostring(eb_cfg and eb_cfg["Enabled"] or false)))
    for i = 7, #PanelLines do
        if PanelLines[i] then PanelLines[i].Visible = false end
    end
    PanelLabel.Visible = true
end
local DrawLine = LPHNoVirtualize(function(line, p1, p2, thickness, color)
    local diff = p2 - p1
    local dist = diff.Magnitude
    local angle = math.deg(math.atan2(diff.Y, diff.X))
    line.Size = UDim2.new(0, math.floor(dist + 0.5), 0, thickness)
    line.Position = UDim2.new(0, math.floor(p1.X + diff.X / 2 - dist / 2 + 0.5), 0,
        math.floor(p1.Y + diff.Y / 2 - thickness / 2 + 0.5))
    line.Rotation = angle
    line.BackgroundColor3 = color
    line.Visible = true
end)
local _actualESPConfig = {
    Enabled = false,
    LimitFPS = 75,
    Target = {
        Value = "All",
    },
    DynamicBoxes = false,
    DynamicBoxesCheap = false,
    DynamicBoxesIncludeAll = false,
    VisibilityCheckRate = 0.3,
    TextOutline = true,
    TextOutlineStyle = "Full",
    TextGap = 3,
    Font = {
        Value = "SourceSansBold",
        Size = 12,
        Health = "Smallest Pixel-7",
        HealthSize = 9,
    },
    Outlines = {
        Style = "Full",
        Color = Color3.fromRGB(0, 0, 0),
        Thickness = 1,
    },
    Name = {
        Enabled = true,
        Colors = {
            ['Normal Color'] = Color3.fromRGB(255, 255, 255),
            ['Target Color'] = Color3.fromRGB(105, 49, 235)
        },
        Transparency = 0,
        Position = 'Top'
    },
    Names = {
        Enabled = true,
        Colors = {
            ['Normal Color'] = Color3.fromRGB(255, 255, 255),
            ['Target Color'] = Color3.fromRGB(105, 49, 235)
        },
        Transparency = 0,
        Position = 'Top'
    },
    Health = {
        Enabled = true,
        Target = 'All',
        All = {
            Distance = math.huge,
        },
        Position = 'Left',
        Color = Color3.fromRGB(135, 252, 124),
        Type = 'Dynamic',
        Dynamic = {
            Color1 = Color3.fromRGB(135, 252, 124),
            Color2 = Color3.fromRGB(255, 0, 0),
            Color3 = Color3.fromRGB(255, 255, 255),
            ["Color 1"] = Color3.fromRGB(135, 252, 124),
            ["Color 2"] = Color3.fromRGB(255, 0, 0),
            ["Color 3"] = Color3.fromRGB(255, 255, 255),
        },
        Color1 = Color3.fromRGB(135, 252, 124),
        Color2 = Color3.fromRGB(255, 0, 0),
        Color3 = Color3.fromRGB(255, 255, 255),
        Color3Transparency = 0,
        ShowText = true,
        TextFollowBar = true,
        HideWhenFullHP = false,
        FollowGradientColorText = true,
        Font = "Smallest Pixel-7",
        TextSize = 9,
        ['Non Target Size'] = 30,
        ['Target Size'] = 75,
        ['Target Bar Length'] = 75,
        ['Non-Target Bar Length'] = 30,
    },
    Armor = {
        Enabled = true,
        Target = 'All',
        All = {
            Distance = math.huge,
        },
        Position = 'Left',
        Color = Color3.fromRGB(0, 162, 255),
        Width = 2,
        Gap = 4
    },
    Flags = {
        Enabled = true,
        Position = "Right",
        Gap = 2,
        SideGap = 4,
        TextGap = 2,
        OutlineStyle = "Full",
        Font = "Smallest Pixel-7",
        TextSize = 9,
        Options = {
            Idle = true,
            Moving = true,
            Jumping = true,
            Swimming = true,
        },
        Colors = {
            Idle = Color3.fromRGB(255, 255, 255),
            Moving = Color3.fromRGB(255, 255, 255),
            Jumping = Color3.fromRGB(255, 255, 255),
            Swimming = Color3.fromRGB(65, 65, 255),
        }
    },
    Skeleton = {
        Enabled = true,
        Color = Color3.fromRGB(255, 255, 255),
        Outline = true,
        OutlineColor = Color3.fromRGB(0, 0, 0),
        Gradient = {
            Enabled = true,
            Color1 = Color3.fromRGB(255, 255, 255),
            Color2 = Color3.fromRGB(100, 200, 255),
        },
    },
    OffScreenArrows = {
        Enabled = true,
        Size = 14,
        Color = Color3.fromRGB(255, 255, 255),
        OrbitRadius = 100,
        ArrowMode = "Camera",
        Outline = true,
        OutlineColor = Color3.fromRGB(0, 0, 0),
        Names = {
            Enabled = true,
            Font = "Smallest Pixel-7",
            TextSize = 9,
            Color = Color3.fromRGB(255, 255, 255),
            Outline = true,
            OutlineColor = Color3.fromRGB(0, 0, 0),
            Side = "Bottom",
            Gap = 4,
        },
        Distance = {
            Enabled = true,
            Font = "Smallest Pixel-7",
            TextSize = 9,
            Color = Color3.fromRGB(255, 255, 255),
            Outline = true,
            OutlineColor = Color3.fromRGB(0, 0, 0),
            Side = "Bottom",
            Gap = 2,
        },
    },
    Chams = {
        Enabled = true,
        Type = "MeshChams",
        Highlight = {
            FillColor = Color3.fromRGB(255, 255, 255),
            FillTransparency = 1,
            OutlineColor = Color3.fromRGB(255, 255, 255),
            OutlineTransparency = 0,
            VisibleCheck = true,
        },
        Adornment = {
            Color = Color3.fromRGB(59, 144, 204),
            VisibleColor = Color3.fromRGB(59, 204, 90),
            Transparency = 0.7,
            AlwaysOnTop = true,
            VisibleCheck = true,
        },
        MeshChams = {
            FillColor = Color3.fromRGB(59, 144, 204),
            FillTransparency = 0.6,
            OutlineColor = Color3.fromRGB(255, 255, 255),
            OutlineTransparency = 0,
            VisibleCheck = true,
        },
    },
    Directories = {}
}
local _keyTranslation = {
    ["BoxType"] = "Box Type",
    ["BoxColor"] = "Box Color",
    ["BoxThickness"] = "Box Thickness",
    ["HealthBar"] = "Health Bar",
    ["TextSize"] = "Text Size",
    ["TextColor"] = "Text Color",
    ["TextOutline"] = "Text Outline",
    ["TextOutlineStyle"] = "Text Outline Style",
    ["TextGap"] = "Text Gap",
    ["TargetColor"] = "Target Color",
    ["NeutralColor"] = "Neutral Color",
    ["TeamIndicator"] = "Team Indicator",
    ["FriendlyIndicator"] = "Friendly Indicator",
    ["SideGap"] = "Side Gap",
    ["ShowText"] = "Show Text",
    ["TextFollowBar"] = "Text Follow Bar",
    ["HideWhenFullHP"] = "Hide When Full HP",
    ["FollowGradientColorText"] = "Follow Gradient Color Text",
    ["Armor Bar"] = "Armor Bar",
    ["UseTeamColor"] = "Use Team Color",
    ["CheckTeam"] = "Check Team",
    ["CheckFriends"] = "Check Friends",
}
local function createProxy(globalNodeFunc, defaultNode)
    return setmetatable({}, {
        __index = function(t, key)
            local globalNode = globalNodeFunc and globalNodeFunc() or nil
            local translatedKey = _keyTranslation[key] or key
            local gVal = nil
            if type(globalNode) == "table" then
                gVal = globalNode[translatedKey]
            end
            local dVal = nil
            if type(defaultNode) == "table" then
                dVal = defaultNode[key]
            end
            if type(gVal) == "table" or type(dVal) == "table" then
                return createProxy(function()
                    local g = globalNodeFunc and globalNodeFunc() or nil
                    return type(g) == "table" and g[translatedKey] or nil
                end, dVal)
            end
            if gVal ~= nil then return gVal end
            return dVal
        end,
        __newindex = function(t, key, val)
            local globalNode = globalNodeFunc and globalNodeFunc() or nil
            local translatedKey = _keyTranslation[key] or key
            if type(globalNode) == "table" then
                globalNode[translatedKey] = val
            elseif type(defaultNode) == "table" then
                defaultNode[key] = val
            end
        end
    })
end
local function GetRootESPConfigNode()
    local global_private = getgenv().private or _G.private or private
    local club = config or (global_private and global_private.club) or (type(private) == "table" and private.club)
    if not club then return nil end
    local visuals = club['Visuals']
    local rageVisuals = club['Rage Mode'] and club['Rage Mode']['Visuals']
    local rageEsp = rageVisuals and (rageVisuals['Rage ESP'] or rageVisuals['ESP'])
    local baseEsp = (visuals and (visuals['Rage ESP'] or visuals['ESP'])) or build_esp_engine_view(visuals) or rageEsp or club['Rage ESP'] or club['ESP'] or {}
    return setmetatable({}, {
        __index = function(_, key)
            if key == "Font" and club and club['Font'] ~= nil then
                return club['Font']
            end
            if visuals and (key == "Health" or key == "Armor" or key == "Name") and visuals[key] ~= nil then
                return visuals[key]
            end
            if type(baseEsp) == "table" and baseEsp[key] ~= nil then
                return baseEsp[key]
            end
            if visuals and visuals[key] ~= nil then
                return visuals[key]
            end
            return nil
        end,
        __newindex = function(_, key, val)
            if key == "Font" and club then
                club['Font'] = val
            elseif visuals and (key == "Health" or key == "Armor" or key == "Name") and visuals[key] ~= nil then
                visuals[key] = val
            elseif type(baseEsp) == "table" then
                baseEsp[key] = val
            elseif visuals then
                visuals[key] = val
            end
        end
    })
end
local ESPConfig = createProxy(GetRootESPConfigNode, _actualESPConfig)
local function DeepCopy(tbl)
    if type(tbl) ~= "table" then
        return tbl
    end
    local copy = {}
    for key, value in pairs(tbl) do
        copy[key] = DeepCopy(value)
    end
    return copy
end
local function DeepMerge(base, override)
    if type(override) ~= "table" then
        return base
    end
    for key, value in pairs(override) do
        if type(value) == "table" and type(base[key]) == "table" then
            DeepMerge(base[key], value)
        else
            base[key] = value
        end
    end
    return base
end
local function to_title_case(s)
    if type(s) ~= "string" then return s end
    s = s:gsub("_", " "):gsub("(%a)(%a*)", function(first, rest)
        return first:upper() .. rest:lower()
    end)
    return s
end
local function normalize_keys_title_case(tbl, seen)
    if type(tbl) ~= "table" then return tbl end
    seen = seen or {}
    if seen[tbl] then return tbl end
    seen[tbl] = true
    for key, value in pairs(tbl) do
        local lower = type(key) == "string" and key:lower() or key
        if type(key) == "string" and lower ~= key then
            local titled = to_title_case(key)
            local existing = tbl[lower] or tbl[titled]
            if existing == nil then
                tbl[lower] = tbl[key]
                tbl[key] = nil
            elseif type(value) == "table" and type(existing) == "table" then
                DeepMerge(existing, value)
                tbl[key] = nil
            end
        end
        if type(value) == "table" then
            normalize_keys_title_case(value, seen)
        end
    end
    return tbl
end
local DefaultESPConfig = DeepCopy(_actualESPConfig)
config["Visuals"] = config["Visuals"] or {}
local user_esp = config["Visuals"]["ESP"] or config["ESP"] or {}
local engine_view = build_esp_engine_view(config["Visuals"])
normalize_keys_title_case(user_esp)
local merged_esp = DeepMerge(DeepMerge(DeepCopy(DefaultESPConfig), user_esp), engine_view or {})
_actualESPConfig = merged_esp
for k, v in pairs(merged_esp) do
    if user_esp[k] == nil then
        user_esp[k] = v
    end
end
if type(config["Visuals"]["ESP"]) == "table" then
    local esp_tbl = config["Visuals"]["ESP"]
    if esp_tbl["Enabled"] == nil then esp_tbl["Enabled"] = true end
    local function ensure_sub_default(key)
        if type(esp_tbl[key]) ~= "table" then return end
        if esp_tbl[key].Enabled == nil then esp_tbl[key].Enabled = true end
    end
    ensure_sub_default("Names")
    ensure_sub_default("Name")
    ensure_sub_default("Health")
    ensure_sub_default("Armor")
end
local function CompactTeamName(teamName)
    if type(teamName) ~= "string" or teamName == "" then
        return ""
    end
    local parts = {}
    for part in teamName:gmatch("[^%s%-_]+") do
        if part ~= "" then
            table.insert(parts, part)
        end
    end
    if #parts == 0 then
        return teamName
    end
    if #parts == 1 then
        local single = parts[1]
        if #single <= 4 then
            return single:upper()
        end
        return single:sub(1, 1):upper()
    end
    local compact = {}
    for _, part in ipairs(parts) do
        table.insert(compact, part:sub(1, 1):upper())
    end
    return table.concat(compact)
end
local function ColorToHex(color)
    local r = math.clamp(math.floor(color.R * 255 + 0.5), 0, 255)
    local g = math.clamp(math.floor(color.G * 255 + 0.5), 0, 255)
    local b = math.clamp(math.floor(color.B * 255 + 0.5), 0, 255)
    return string.format("#%02X%02X%02X", r, g, b)
end
local fonts = {
    default = Enum.Font.GothamBold,
    folder = "Adderall/Fonts",
    host = "https://weprosper.lol/fonts/",
    downloads = {
        ["Minecraftia"] = "minecraftia.ttf",
        ["Smallest Pixel-7"] = "smallest-pixel-7.ttf",
        ["Proggy Clean"] = "proggy-clean.ttf",
        ["Proggy Tiny"] = "proggy-tiny.ttf",
        ["Tahoma"] = "tahoma-regular.ttf",
        ["TahomaBold"] = "tahoma-bold.ttf",
        ["Tahoma Bold"] = "tahoma-bold.ttf",
        ["Tahoma Modern Bold"] = "tahoma-bold.ttf",
        ["Verdana"] = "verdana.ttf",
        ["VerdanaBold"] = "verdana.ttf",
        ["Verdana Bold"] = "verdana.ttf",
        ["Visitor"] = "visitor.ttf",
        ["Stratum2"] = "stratum2.ttf",
        ["Windows XP"] = "windows-xp.ttf",
    },
    sources = {
        ["Smallest Pixel-7"] = {
            "https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/smallest_pixel-7.ttf",
        },
        ["Proggy Clean"] = {
            "https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/ProggyClean.ttf",
        },
        ["Minecraftia"] = {
            "https://github.com/LuckyHub1/LuckyHub/raw/refs/heads/main/Minecraftia.ttf",
        },
        ["Tahoma Modern Bold"] = {
            "https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/Tahoma-Modern-Bold.ttf",
        },
        ["TahomaBold"] = {
            "https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/Tahoma-Modern-Bold.ttf",
        },
        ["Tahoma Bold"] = {
            "https://github.com/i77lhm/storage/raw/refs/heads/main/fonts/Tahoma-Modern-Bold.ttf",
        },
        ["Tahoma"] = {
            "https://github.com/LuckyHub1/LuckyHub/raw/main/zekton_rg.ttf",
        },
    },
    drawing_enums = {
        ["UI"] = Enum.Font.Gotham,
        ["System"] = Enum.Font.Legacy,
        ["Plain"] = Enum.Font.SourceSans,
        ["Monospace"] = Enum.Font.Code,
    },
    map = {
        ["TahomaBold"] = Enum.Font.SourceSansBold,
        ["Tahoma Bold"] = Enum.Font.SourceSansBold,
        ["Tahoma Modern Bold"] = Enum.Font.SourceSansBold,
        ["VerdanaBold"] = Enum.Font.SourceSansBold,
        ["Verdana Bold"] = Enum.Font.SourceSansBold,
        ["Smallest Pixel-7"] = Enum.Font.SourceSans,
        ["Minecraftia"] = Enum.Font.SourceSans,
        ["Proggy Clean"] = Enum.Font.SourceSans,
        ["ESP Names"] = Enum.Font.SourceSans,
        ["ESP Numbers"] = Enum.Font.SourceSans,
    },
    faces = {},
    failed = {},
    pending = {},
    enum_cache = {},
    cache = {},
    custom_capable = type(getcustomasset) == "function" and type(writefile) == "function",
    applied = setmetatable({}, { __mode = "k" }),
    keys = setmetatable({}, { __mode = "k" }),
    enforce_at = 0,
    magic = { ["\0\1\0\0"] = true, ["OTTO"] = true, ["true"] = true, ["ttcf"] = true },
}
function fonts.entry(key)
    local visuals = config and (config.Visuals or config.visuals)
    local cfg = (visuals and (visuals.Fonts or visuals.fonts)) or (config and (config.Fonts or config.fonts))
    local entry = type(cfg) == "table" and (cfg[key] or cfg[tostring(key):lower()])
    if type(entry) ~= "table" then
        local def_name = key
        if key == "ESP Names" or key == "esp_names" then def_name = "Proggy Clean"
        elseif key == "ESP Numbers" or key == "esp_numbers" then def_name = "Smallest Pixel-7" end
        return "Roblox", def_name, 12
    end
    local mode, name = entry[1], entry[2]
    if not name or name == "" then
        if key == "ESP Names" or key == "esp_names" then name = "Proggy Clean"
        elseif key == "ESP Numbers" or key == "esp_numbers" then name = "Smallest Pixel-7" end
    end
    if (mode ~= "Custom" and mode ~= "Roblox" and mode ~= "Drawing") or type(name) ~= "string" or name == "" then
        mode = "Roblox"
    end
    if mode == "Custom" and not fonts.downloads[name] then
        mode = "Roblox"
    elseif mode == "Roblox" and fonts.downloads[name] and fonts.custom_capable then
        mode = "Custom"
    end
    local size = tonumber(entry[3]) or 12
    return mode, name, size
end
function fonts.is_font(body)
    return type(body) == "string" and #body >= 256 and fonts.magic[body:sub(1, 4)] == true
end
function fonts.ensure_folder()
    if type(isfolder) ~= "function" or type(makefolder) ~= "function" then return end
    local path
    for segment in fonts.folder:gmatch("[^/]+") do
        path = path and path .. "/" .. segment or segment
        local ok, exists = pcall(isfolder, path)
        if not (ok and exists) then
            pcall(makefolder, path)
        end
    end
end
function fonts.register(name)
    local file = fonts.downloads[name]
    if not file then return nil end
    if not fonts.custom_capable then return nil end
    fonts.ensure_folder()
    local path = fonts.folder .. "/" .. file
    local ok, exists = pcall(isfile, path)
    local usable = ok and exists == true
    if usable and type(readfile) == "function" then
        local ok_read, saved = pcall(readfile, path)
        if ok_read and not fonts.is_font(saved) then
            usable = false
        end
    end
    if not usable then
        local body
        local urls = fonts.sources[name] or { fonts.host .. file }
        for _, url in ipairs(urls) do
            local ok_http, res = pcall(function() return game:HttpGet(url) end)
            if ok_http and fonts.is_font(res) then
                body = res
                break
            end
        end
        if not fonts.is_font(body) then
            return nil
        end
        local ok_write = pcall(writefile, path, body)
        if not ok_write then return nil end
    end
    local built, face = pcall(function()
        local desc = fonts.folder .. "/" .. name:gsub("%s+", "") .. ".font.json"
        writefile(
            desc,
            http_service:JSONEncode({
                name = name,
                faces = { { name = "Regular", weight = 400, style = "normal", assetId = getcustomasset(path) } },
            })
        )
        local f = Font.new(getcustomasset(desc), Enum.FontWeight.Regular)
        if typeof(f) == "Font" then return f end
        return Font.new(getcustomasset(desc), Enum.FontWeight.Regular, Enum.FontStyle.Normal)
    end)
    if not built or typeof(face) ~= "Font" then
        return nil
    end
    return face
end
function fonts.load(name)
    if fonts.faces[name] or fonts.pending[name] then return end
    if fonts.failed[name] and os.clock() - (fonts.failed[name] or 0) < 5 then return end
    fonts.pending[name] = true
    task.spawn(function()
        local ok, face = pcall(fonts.register, name)
        if ok and face then
            fonts.faces[name] = face
            fonts.failed[name] = nil
            if ESPFonts and ESPFonts.Loaded then
                ESPFonts.Loaded[name] = face
            end
            if name == "Smallest Pixel-7" then
                fonts.faces["ESP Numbers"] = face
                if ESPFonts and ESPFonts.Loaded then ESPFonts.Loaded["ESP Numbers"] = face end
            elseif name == "Proggy Clean" then
                fonts.faces["ESP Names"] = face
                if ESPFonts and ESPFonts.Loaded then ESPFonts.Loaded["ESP Names"] = face end
            elseif name == "Verdana" then
                fonts.faces["VerdanaBold"] = face
                fonts.faces["Verdana Bold"] = face
            elseif name == "TahomaBold" then
                fonts.faces["Tahoma Bold"] = face
                fonts.faces["Tahoma Modern Bold"] = face
            end
        else
            fonts.failed[name] = os.clock()
        end
        fonts.pending[name] = nil
        table.clear(fonts.cache)
    end)
end
function fonts.get_enum(name)
    if not name then return fonts.default end
    if name == "ESP Names" or name == "esp_names" then name = "Proggy Clean" end
    if name == "ESP Numbers" or name == "esp_numbers" then name = "Smallest Pixel-7" end
    local cached = fonts.enum_cache[name]
    if cached ~= nil then return cached end
    if fonts.map[name] then
        cached = fonts.map[name]
        fonts.enum_cache[name] = cached
        return cached
    end
    if fonts.downloads[name] then
        cached = Enum.Font.SourceSans
        fonts.enum_cache[name] = cached
        return cached
    end
    local ok, val = pcall(function() return Enum.Font[name] end)
    if not (ok and val) then
        local stripped = tostring(name):gsub("%s+", "")
        ok, val = pcall(function() return Enum.Font[stripped] end)
    end
    val = (ok and val) or fonts.default
    fonts.enum_cache[name] = val
    return val
end
function fonts.resolve(key, size)
    if not key then return size or 12, fonts.default, false end
    local mode, name, entry_size = fonts.entry(key)
    local effective_size = size or entry_size or 12
    local target_name = name or key
    if target_name == "ESP Names" or target_name == "esp_names" then
        target_name = "Proggy Clean"
    elseif target_name == "ESP Numbers" or target_name == "esp_numbers" then
        target_name = "Smallest Pixel-7"
    end
    if mode == "Drawing" and fonts.drawing_enums[target_name] then
        return effective_size, fonts.drawing_enums[target_name], false
    end
    local face = fonts.faces[target_name] or (ESPFonts and ESPFonts.Loaded and ESPFonts.Loaded[target_name])
    if face then
        return effective_size, face, true
    end
    if fonts.downloads[target_name] then
        fonts.load(target_name)
        local loaded = fonts.faces[target_name] or (ESPFonts and ESPFonts.Loaded and ESPFonts.Loaded[target_name])
        if loaded then return effective_size, loaded, true end
    end
    if target_name == "VerdanaBold" or target_name == "Verdana Bold" or tostring(target_name):lower():find("verdana", 1, true) then
        local ok_v, face_v = pcall(Font.fromName, "Verdana", Enum.FontWeight.Bold)
        if ok_v and face_v then
            fonts.faces[target_name] = face_v
            return effective_size, face_v, true
        end
    end
    local enum_val = fonts.get_enum(target_name)
    return effective_size, enum_val, false
end
function fonts.apply(label, font_name, font_size)
    if not label or not font_name then return end
    fonts.keys[label] = { name = font_name, size = font_size }
    local size, val, is_custom = fonts.resolve(font_name, font_size)
    local applied = fonts.applied[label]
    if applied and applied[1] == size and applied[2] == val then
        return
    end
    if not applied then
        applied = {}
        fonts.applied[label] = applied
    end
    applied[1], applied[2] = size, val
    if typeof(label) == "Instance" and label:IsA("TextLabel") then
        if size and label.TextSize ~= size then
            label.TextSize = size
        end
        if typeof(val) == "Font" then
            label.FontFace = val
        else
            local ff = fonts.enum_cache["_ff_" .. tostring(val)]
            if ff == nil then
                local s, res = pcall(Font.fromEnum, val)
                ff = (s and typeof(res) == "Font" and res) or false
                fonts.enum_cache["_ff_" .. tostring(val)] = ff
            end
            if ff and label.FontFace ~= ff then
                label.FontFace = ff
            elseif label.Font ~= val then
                label.Font = val
            end
        end
    elseif type(label) == "table" or typeof(label) == "Drawing" or typeof(label) == "userdata" then
        pcall(function()
            if size then label.Size = size end
            if typeof(val) == "Font" or typeof(val) == "EnumItem" then
                label.Font = 0
            else
                label.Font = tonumber(val) or 0
            end
        end)
    end
end
function fonts.enforce(now)
    if now < fonts.enforce_at then return end
    fonts.enforce_at = now + 0.2
    for label, info in pairs(fonts.keys) do
        local is_alive = false
        if typeof(label) == "Instance" then
            is_alive = label.Parent ~= nil
        else
            is_alive = true
        end
        if is_alive then
            local size, val, is_custom = fonts.resolve(info.name, info.size)
            if typeof(label) == "Instance" and label:IsA("TextLabel") then
                if is_custom and typeof(val) == "Font" then
                    if label.FontFace ~= val then
                        label.FontFace = val
                    end
                end
                if size and label.TextSize ~= size then
                    label.TextSize = size
                end
            end
        else
            fonts.keys[label] = nil
            fonts.applied[label] = nil
        end
    end
end
track_connection(run_service.Heartbeat:Connect(function()
    fonts.enforce(os.clock())
end))
local esp_fonts = { Loaded = fonts.faces, loaded = fonts.faces }
ESPFonts = esp_fonts
shared.AdderallFonts = fonts
ApplyFont = function(label, font_name, font_size)
    fonts.apply(label, font_name, font_size)
end
task.spawn(function()
    for name in pairs(fonts.downloads) do
        fonts.load(name)
    end
end)
local SKELETON_BONE_DEFS = {
    { "UpperTorso", "LowerTorso" },
    { "Head", "UpperTorso" },
    { "UpperTorso", "LeftUpperArm" },
    { "LeftUpperArm", "LeftLowerArm" },
    { "LeftLowerArm", "LeftHand" },
    { "UpperTorso", "RightUpperArm" },
    { "RightUpperArm", "RightLowerArm" },
    { "RightLowerArm", "RightHand" },
    { "LowerTorso", "LeftUpperLeg" },
    { "LeftUpperLeg", "LeftLowerLeg" },
    { "LeftLowerLeg", "LeftFoot" },
    { "LowerTorso", "RightUpperLeg" },
    { "RightUpperLeg", "RightLowerLeg" },
    { "RightLowerLeg", "RightFoot" },
}
local function GetBonePosition(character, boneName)
    local part = character:FindFirstChild(boneName)
    if part then return part.Position end
    if boneName == "Head" then
        part = character:FindFirstChild("Head")
    elseif boneName == "UpperTorso" then
        part = character:FindFirstChild("Torso")
    elseif boneName == "LowerTorso" then
        part = character:FindFirstChild("Torso")
        if part then return (part.CFrame * CFrame.new(0, -1.2, 0)).Position end
    elseif boneName == "LeftUpperArm" then
        part = character:FindFirstChild("Left Arm") or character:FindFirstChild("LeftArm")
    elseif boneName == "LeftLowerArm" then
        part = character:FindFirstChild("Left Arm") or character:FindFirstChild("LeftArm")
        if part then return (part.CFrame * CFrame.new(0, -0.8, 0)).Position end
    elseif boneName == "LeftHand" then
        part = character:FindFirstChild("Left Arm") or character:FindFirstChild("LeftArm")
        if part then return (part.CFrame * CFrame.new(0, -1.5, 0)).Position end
    elseif boneName == "RightUpperArm" then
        part = character:FindFirstChild("Right Arm") or character:FindFirstChild("RightArm")
    elseif boneName == "RightLowerArm" then
        part = character:FindFirstChild("Right Arm") or character:FindFirstChild("RightArm")
        if part then return (part.CFrame * CFrame.new(0, -0.8, 0)).Position end
    elseif boneName == "RightHand" then
        part = character:FindFirstChild("Right Arm") or character:FindFirstChild("RightArm")
        if part then return (part.CFrame * CFrame.new(0, -1.5, 0)).Position end
    elseif boneName == "LeftUpperLeg" then
        part = character:FindFirstChild("Left Leg") or character:FindFirstChild("LeftLeg")
    elseif boneName == "LeftLowerLeg" then
        part = character:FindFirstChild("Left Leg") or character:FindFirstChild("LeftLeg")
        if part then return (part.CFrame * CFrame.new(0, -0.8, 0)).Position end
    elseif boneName == "LeftFoot" then
        part = character:FindFirstChild("Left Leg") or character:FindFirstChild("LeftLeg")
        if part then return (part.CFrame * CFrame.new(0, -1.5, 0)).Position end
    elseif boneName == "RightUpperLeg" then
        part = character:FindFirstChild("Right Leg") or character:FindFirstChild("RightLeg")
    elseif boneName == "RightLowerLeg" then
        part = character:FindFirstChild("Right Leg") or character:FindFirstChild("RightLeg")
        if part then return (part.CFrame * CFrame.new(0, -0.8, 0)).Position end
    elseif boneName == "RightFoot" then
        part = character:FindFirstChild("Right Leg") or character:FindFirstChild("RightLeg")
        if part then return (part.CFrame * CFrame.new(0, -1.5, 0)).Position end
    end
    return part and part.Position
end
local TrackedInstances = {}
local function GetInstanceFromPath(path)
    local parts = string.split(path, ".")
    local current = game
    for _, partName in ipairs(parts) do
        if current == game and (partName == "Workspace" or partName == "workspace") then
            current = Workspace
        elseif current == game and partName == "Players" then
            current = Players
        else
            local found = current:FindFirstChild(partName)
            if found then
                current = found
            else
                return nil
            end
        end
    end
    return current ~= game and current or nil
end
local armor_effect_cache = setmetatable({}, { __mode = "k" })
local function resolve_armor_effect(player)
    local entry = armor_effect_cache[player]
    local now_t = os.clock()
    if entry and now_t - entry.t < 0.25 then return entry.v end
    local value = resolve_body_effect(player, "Armor") or 0
    armor_effect_cache[player] = { t = now_t, v = value }
    return value
end
local function CreateLine(parent)
    local line = Instance.new("Frame")
    line.BorderSizePixel = 0
    line.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    line.Parent = parent
    local outline = Instance.new("Frame")
    outline.BorderSizePixel = 0
    outline.BackgroundColor3 = ESPConfig.Outlines.Color
    outline.ZIndex = 0
    outline.Parent = line
    return line, outline
end
local CreateESPObj = LPHNoVirtualize(function(name)
    local espObj = {
        Visible = false,
        Lines = {},
        Outlines = {},
        CornerLines = {},
        CornerOutlines = {},
        FlagLabels = {},
        LastVisCheck = 0,
        CachedModelVisible = true
    }
    local container = Instance.new("Frame")
    container.BackgroundTransparency = 1
    container.Name = "ESPObj"
    container.Parent = ScreenGui
    espObj.Container = container
    local boxFill = Instance.new("Frame")
    boxFill.BorderSizePixel = 0
    boxFill.ZIndex = 0
    boxFill.Visible = false
    boxFill.Parent = container
    espObj.BoxFill = boxFill
    local fillGradient = Instance.new("UIGradient")
    fillGradient.Parent = boxFill
    espObj.BoxFillGradient = fillGradient
    for i = 1, 4 do
        local line, outline = CreateLine(container)
        espObj.Lines[i] = line
        espObj.Outlines[i] = outline
    end
    for i = 1, 8 do
        local line, outline = CreateLine(container)
        line.Visible = false
        outline.Visible = false
        espObj.CornerLines[i] = line
        espObj.CornerOutlines[i] = outline
    end
    local function SetupLabel(label)
        label.BackgroundTransparency = 1
        label.AnchorPoint = Vector2.new(0.5, 0.5)
        label.Size = UDim2.new(0, 400, 0, 14)
        local initFont = (type(ESPConfig.Font) == "table" and ESPConfig.Font.Value) or (type(ESPConfig.Font) == "string" and ESPConfig.Font) or "SourceSansBold"
        ApplyFont(label, initFont)
        label.TextSize = 12
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.TextStrokeTransparency = 0
        label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        label.ZIndex = 3
        label.Parent = container
    end
    local nameText = Instance.new("TextLabel")
    SetupLabel(nameText)
    nameText.TextYAlignment = Enum.TextYAlignment.Bottom
    nameText.RichText = false
    nameText.Text = name
    nameText.Visible = false
    espObj.Text = nameText
    local nameGradient = Instance.new("UIGradient")
    nameGradient.Enabled = false
    nameGradient.Parent = nameText
    espObj.NameGradient = nameGradient
    espObj.TeamText = nil
    espObj.TeamTextStroke = nil
    espObj.FriendlyText = nil
    espObj.FriendlyTextStroke = nil
    local distText = Instance.new("TextLabel")
    SetupLabel(distText)
    distText.TextYAlignment = Enum.TextYAlignment.Top
    distText.Visible = false
    espObj.DistanceText = distText
    local weaponText = Instance.new("TextLabel")
    SetupLabel(weaponText)
    weaponText.TextYAlignment = Enum.TextYAlignment.Top
    weaponText.Visible = false
    espObj.WeaponText = weaponText
    local healthBarOutline = Instance.new("Frame")
    healthBarOutline.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    healthBarOutline.BorderSizePixel = 0
    healthBarOutline.Visible = false
    healthBarOutline.ZIndex = 1
    healthBarOutline.Parent = container
    espObj.HealthBarOutline = healthBarOutline
    local healthBar = Instance.new("Frame")
    healthBar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    healthBar.BorderSizePixel = 0
    healthBar.ZIndex = 2
    healthBar.Parent = healthBarOutline
    espObj.HealthBar = healthBar
    local healthGradient = Instance.new("UIGradient")
    healthGradient.Enabled = false
    healthGradient.Parent = healthBar
    espObj.HealthGradient = healthGradient
    local armorBarOutline = Instance.new("Frame")
    armorBarOutline.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    armorBarOutline.BorderSizePixel = 0
    armorBarOutline.Visible = false
    armorBarOutline.ZIndex = 1
    armorBarOutline.Parent = container
    espObj.ArmorBarOutline = armorBarOutline
    local armorBar = Instance.new("Frame")
    armorBar.BackgroundColor3 = Color3.fromRGB(0, 162, 255)
    armorBar.BorderSizePixel = 0
    armorBar.ZIndex = 2
    armorBar.Parent = armorBarOutline
    espObj.ArmorBar = armorBar
    local armorText = Instance.new("TextLabel")
    SetupLabel(armorText)
    armorText.AnchorPoint = Vector2.new(0.5, 0.5)
    armorText.TextYAlignment = Enum.TextYAlignment.Center
    armorText.TextXAlignment = Enum.TextXAlignment.Center
    armorText.Visible = false
    armorText.Parent = container
    espObj.ArmorText = armorText
    local healthText = Instance.new("TextLabel")
    SetupLabel(healthText)
    healthText.AnchorPoint = Vector2.new(0.5, 0.5)
    healthText.TextYAlignment = Enum.TextYAlignment.Center
    healthText.ZIndex = 3
    healthText.Visible = false
    espObj.HealthText = healthText
    for i = 1, 5 do
        local flag = Instance.new("TextLabel")
        SetupLabel(flag)
        flag.TextSize = 9
        ApplyFont(flag, "Smallest Pixel-7")
        flag.Visible = false
        espObj.FlagLabels[i] = flag
    end
    espObj.Bones = {}
    espObj.BoneOutlines = {}
    for i = 1, #SKELETON_BONE_DEFS do
        local outline = Instance.new("Frame")
        outline.BorderSizePixel = 0
        outline.Visible = false
        outline.ZIndex = 1
        outline.Parent = container
        espObj.BoneOutlines[i] = outline
        local bone = Instance.new("Frame")
        bone.BorderSizePixel = 0
        bone.Visible = false
        bone.ZIndex = 2
        bone.Parent = container
        espObj.Bones[i] = bone
    end
    local arrowInner = Instance.new("TextLabel")
    arrowInner.BackgroundTransparency = 1
arrowInner.Text = "▲"
    arrowInner.TextColor3 = Color3.fromRGB(255, 255, 255)
    arrowInner.TextSize = 13
    arrowInner.Font = Enum.Font.SourceSans
    arrowInner.Size = UDim2.new(0, 26, 0, 26)
    arrowInner.ZIndex = 100
    arrowInner.Visible = false
    arrowInner.Parent = ScreenGui
    espObj.ArrowInner = arrowInner
    local arrowOutline = Instance.new("TextLabel")
    arrowOutline.BackgroundTransparency = 1
arrowOutline.Text = "▲"
    arrowOutline.TextColor3 = Color3.fromRGB(0, 0, 0)
    arrowOutline.TextSize = 15
    arrowOutline.Font = Enum.Font.SourceSans
    arrowOutline.Size = UDim2.new(0, 30, 0, 30)
    arrowOutline.ZIndex = 99
    arrowOutline.Visible = false
    arrowOutline.Parent = ScreenGui
    espObj.ArrowOutline = arrowOutline
    local function makeArrowLabel()
        local l = Instance.new("TextLabel")
        l.BackgroundTransparency = 1
        l.Size = UDim2.new(0, 150, 0, 12)
        l.TextStrokeTransparency = 1
        l.ZIndex = 110
        l.TextColor3 = Color3.fromRGB(255, 255, 255)
        l.Visible = false
        l.Parent = ScreenGui
        local stroke = Instance.new("UIStroke")
        stroke.Parent = l
        labelStrokeMap[l] = stroke
        return l
    end
    espObj.ArrowName = makeArrowLabel()
    espObj.ArrowDist = makeArrowLabel()
    espObj.Adornments = {}
    espObj.Highlight = nil
    espObj.Destroy = function()
        container:Destroy()
        if espObj.Highlight then espObj.Highlight:Destroy() end
        if espObj.MeshShell then espObj.MeshShell:Destroy() end
        for _, a in pairs(espObj.Adornments) do a:Destroy() end
        if espObj.ArrowInner then espObj.ArrowInner:Destroy() end
        if espObj.ArrowOutline then espObj.ArrowOutline:Destroy() end
        if espObj.ArrowName then espObj.ArrowName:Destroy() end
        if espObj.ArrowDist then espObj.ArrowDist:Destroy() end
        if espObj.TargetLine then espObj.TargetLine:Destroy() end
    end
    return espObj
end)
local function GetSafeRootPart(inst)
    if not inst then return nil end
    if inst:IsA("BasePart") then return inst end
    if inst:IsA("Model") then
        return inst.PrimaryPart or inst:FindFirstChild("HumanoidRootPart") or inst:FindFirstChild("Torso") or inst:FindFirstChild("UpperTorso") or inst:FindFirstChildOfClass("BasePart")
    end
    return nil
end
local function ApplyTextOutline(label, style, color)
    if not label then return end
    if style == "None" then
        if label.TextStrokeTransparency ~= 1 then label.TextStrokeTransparency = 1 end
    else
        if label.TextStrokeTransparency ~= 0 then label.TextStrokeTransparency = 0 end
        local col = color or Color3.fromRGB(0, 0, 0)
        if label.TextStrokeColor3 ~= col then label.TextStrokeColor3 = col end
    end
    local stroke = labelStrokeMap[label]
    if stroke then
        stroke.Enabled = false
    end
end
local esp_plain_name_cache = setmetatable({}, { __mode = "k" })
local esp_name_measure_cache = setmetatable({}, { __mode = "k" })
local UpdateESPObj = LPH_NO_VIRTUALIZE(WYNF_NO_VIRTUALIZE(function(espObj, position, size, name, distanceStuds, instance, humanoid, rootPart, resolved)
    if not position or not size then
        if espObj.Container.Visible then espObj.Container.Visible = false end
        return
    end
    if not espObj.Container.Visible then espObj.Container.Visible = true end
    local x, y = position.X, position.Y
    local sx, sy = size.X, size.Y
    local px, py = math.floor(x), math.floor(y)
    if resolved.BoxesEnabled then
        local box_left = math.floor(x - sx * 0.5)
        local box_top = math.floor(y - sy * 0.5)
        local box_w = math.max(math.floor(sx), 1)
        local box_h = math.max(math.floor(sy), 1)
        local box_right = box_left + box_w
        local box_bottom = box_top + box_h
        local boxColor = resolved.BoxesColor
        espObj.Lines[1].Position = UDim2.new(0, box_left - 1, 0, box_top)
        espObj.Lines[1].Size = UDim2.new(0, box_w + 2, 0, 1)
        if espObj.Lines[1].BackgroundColor3 ~= boxColor then espObj.Lines[1].BackgroundColor3 = boxColor end
        if not espObj.Lines[1].Visible then espObj.Lines[1].Visible = true end
        espObj.Lines[2].Position = UDim2.new(0, box_left - 1, 0, box_bottom)
        espObj.Lines[2].Size = UDim2.new(0, box_w + 2, 0, 1)
        if espObj.Lines[2].BackgroundColor3 ~= boxColor then espObj.Lines[2].BackgroundColor3 = boxColor end
        if not espObj.Lines[2].Visible then espObj.Lines[2].Visible = true end
        espObj.Lines[3].Position = UDim2.new(0, box_left, 0, box_top - 1)
        espObj.Lines[3].Size = UDim2.new(0, 1, 0, box_h + 2)
        if espObj.Lines[3].BackgroundColor3 ~= boxColor then espObj.Lines[3].BackgroundColor3 = boxColor end
        if not espObj.Lines[3].Visible then espObj.Lines[3].Visible = true end
        espObj.Lines[4].Position = UDim2.new(0, box_right, 0, box_top - 1)
        espObj.Lines[4].Size = UDim2.new(0, 1, 0, box_h + 2)
        if espObj.Lines[4].BackgroundColor3 ~= boxColor then espObj.Lines[4].BackgroundColor3 = boxColor end
        if not espObj.Lines[4].Visible then espObj.Lines[4].Visible = true end
        for i = 1, 4 do
            local line = espObj.Lines[i]
            local outline = espObj.Outlines[i]
            if i <= 2 then
                outline.Position = UDim2.new(0, -1, 0, -1)
                outline.Size = UDim2.new(0, line.Size.X.Offset + 2, 0, 3)
            else
                outline.Position = UDim2.new(0, -1, 0, -1)
                outline.Size = UDim2.new(0, 3, 0, line.Size.Y.Offset + 2)
            end
            if not outline.Visible then outline.Visible = true end
        end
        if resolved.BoxFillEnabled then
            espObj.BoxFill.Position = UDim2.new(0, box_left + 1, 0, box_top + 1)
            espObj.BoxFill.Size = UDim2.new(0, math.max(box_w - 1, 1), 0, math.max(box_h - 1, 1))
            espObj.BoxFill.BackgroundColor3 = resolved.BoxFillColor
            espObj.BoxFill.BackgroundTransparency = resolved.BoxFillTransparency
            espObj.BoxFill.Visible = true
        else
            if espObj.BoxFill.Visible then espObj.BoxFill.Visible = false end
        end
    else
        for i = 1, 4 do
            local line = espObj.Lines[i]
            local outline = espObj.Outlines[i]
            if line and line.Visible then line.Visible = false end
            if outline and outline.Visible then outline.Visible = false end
        end
        if espObj.BoxFill.Visible then espObj.BoxFill.Visible = false end
    end
    local player = Players:GetPlayerFromCharacter(instance)
    local isTarget = player and player == state.current_target
    local armorVal = 0
    if humanoid and player then
        armorVal = resolve_armor_effect(player)
    end
    local maxArmor = math.max(200, armorVal)
    local armorPercent = math.clamp(armorVal / maxArmor, 0, 1)
    local hasArmor = resolved.ArmorEnabled and armorVal > 0 and humanoid
    if hasArmor then
        if resolved.ArmorTargetMode == "Target" then
            if not isTarget then hasArmor = false end
        else
            if resolved.ArmorMaxDist and resolved.ArmorMaxDist > 0 and distanceStuds > resolved.ArmorMaxDist then
                hasArmor = false
            end
        end
    end
    local healthEnabled = resolved.HealthEnabled and humanoid
    if healthEnabled then
        if resolved.HealthTargetMode == "Target" then
            if not isTarget then healthEnabled = false end
        else
            if resolved.HealthMaxDist and resolved.HealthMaxDist > 0 and distanceStuds > resolved.HealthMaxDist then
                healthEnabled = false
            end
        end
    end
    local health = humanoid and humanoid.Health or 0
    local maxHealth = humanoid and humanoid.MaxHealth or 100
    local healthPercent = math.clamp(health / maxHealth, 0, 1)
    local displayName = (player and player.DisplayName) or name
    local nameSize = resolved.NameSize
    local plain_key = tostring(displayName or "")
    local plainName = esp_plain_name_cache[plain_key]
    if plainName == nil then
        plainName = string.gsub(plain_key, "<[^>]+>", "")
        esp_plain_name_cache[plain_key] = plainName
    end
    local hpWidth = resolved.HealthWidth
    local hpSideGap = resolved.HealthGap
    local hpPos = resolved.HealthPos
    local armWidth = resolved.ArmorWidth
    local armGap = resolved.ArmorGap
    local armPos = resolved.ArmorPos
    local isHorizontal = (hpPos == "Top" or hpPos == "Bottom")
    local target_bar_len = tonumber(resolved.HealthTargetSize) or tonumber(resolved.TargetBarLength) or 75
    local health_tgt_auto = (resolved.HealthTargetMode_flag == "Automatic")
    local health_nontgt_auto = (resolved.HealthNonTargetMode_flag == "Automatic")
    local name_meas = (espObj.Text and espObj.Text.TextBounds and espObj.Text.TextBounds.X > 5 and math.ceil(espObj.Text.TextBounds.X))
    if not name_meas or name_meas <= 5 then
        local meas_entry = esp_name_measure_cache[plainName]
        if meas_entry and meas_entry.size == nameSize then
            name_meas = meas_entry.width
        else
            local ok_sz, res_sz = pcall(function()
                local f = (espObj.Text and espObj.Text.Font ~= Enum.Font.Legacy and espObj.Text.Font) or Enum.Font.SourceSansBold
                return TextService:GetTextSize(plainName, nameSize or 13, f, Vector2.new(1000, 100))
            end)
            name_meas = (ok_sz and res_sz and res_sz.X > 5 and math.ceil(res_sz.X)) or math.max(math.floor(#plainName * (nameSize or 13) * 0.62), 22)
            esp_name_measure_cache[plainName] = { size = nameSize, width = name_meas }
        end
    end
    local barLen
    if isTarget then
        if health_tgt_auto then
            barLen = math.max(name_meas or 0, 30)
        else
            barLen = tonumber(target_bar_len) or 75
        end
    else
        if health_nontgt_auto then
            barLen = math.max(name_meas or 0, 30)
        else
            barLen = tonumber(resolved.HealthNonTargetSize) or 30
        end
    end
    local barLeftX = math.floor(px - barLen * 0.5)
    espObj.HealthBarOutline.Visible = false
    espObj.ArmorBarOutline.Visible = false
    local sideOffsets = { Left = 0, Right = 0 }
    local healthColor = resolved.HealthColor
    if resolved.HealthType == "Dynamic" then
        if healthPercent > 0.5 then
            healthColor = resolved.HealthDyn1:Lerp(resolved.HealthDyn2, (1 - healthPercent) * 2)
        else
            healthColor = resolved.HealthDyn2:Lerp(resolved.HealthDyn3, (0.5 - healthPercent) * 2)
        end
    elseif resolved.HealthType == "Static" then
        healthColor = resolved.HealthColor
    end
    if espObj.HealthBar.BackgroundColor3 ~= healthColor then
        espObj.HealthBar.BackgroundColor3 = healthColor
    end
    if espObj.ArmorBar.BackgroundColor3 ~= resolved.ArmorColor then
        espObj.ArmorBar.BackgroundColor3 = resolved.ArmorColor
    end
    local topY = y - sy * 0.5 - 2
    local bottomY = y + sy * 0.5 + 2
    if healthEnabled and hpPos == "Top" then
        local barOutlineWidth = math.floor(barLen) + 2
        local barOutlineHeight = hpWidth + 2
        local barWidth = math.clamp(math.floor(barLen * healthPercent), 0, barLen)
        topY = topY - barOutlineHeight
        espObj.HealthBarOutline.Position = UDim2.new(0, barLeftX - 1, 0, topY)
        espObj.HealthBarOutline.Size = UDim2.new(0, barOutlineWidth, 0, barOutlineHeight)
        espObj.HealthBarOutline.Visible = true
        espObj.HealthBar.Size = UDim2.new(0, barWidth, 0, hpWidth)
        espObj.HealthBar.Position = UDim2.new(0, 1, 0, 1)
        espObj._HealthBarLeftX = barLeftX
        espObj._HealthBarLen = barLen
        espObj._HealthBarLocked = isTarget and true or false
        topY = topY - 1
    elseif hpPos ~= "Top" and not isHorizontal and healthEnabled then
        local barHeight = math.floor((sy + 1) * healthPercent)
        espObj.HealthBarOutline.Size = UDim2.new(0, hpWidth + 2, 0, sy + 3)
        espObj.HealthBarOutline.Visible = true
        local hpX = (hpPos == "Left") and (x - sx * 0.5 - hpSideGap - hpWidth - 1) or (x + sx * 0.5 + hpSideGap)
        espObj.HealthBarOutline.Position = UDim2.new(0, hpX, 0, y - sy * 0.5 - 1)
        espObj.HealthBar.Size = UDim2.new(0, hpWidth, 0, barHeight)
        espObj.HealthBar.Position = UDim2.new(0, 1, 1, -barHeight - 1)
        sideOffsets[hpPos] = sideOffsets[hpPos] + hpWidth + hpSideGap + 2
    elseif not (healthEnabled and hpPos == "Bottom") then
        if espObj.HealthBarOutline.Visible then espObj.HealthBarOutline.Visible = false end
    end
    if hasArmor and armPos == "Top" then
        local armor_tgt_auto = (resolved.ArmorTargetMode_flag == "Automatic")
        local armor_nontgt_auto = (resolved.ArmorNonTargetMode_flag == "Automatic")
        local armLen
        if isTarget then
            if armor_tgt_auto then
                armLen = math.max(name_meas or 0, 30)
            else
                armLen = tonumber(resolved.ArmorTargetSize) or 75
            end
        else
            if armor_nontgt_auto then
                armLen = math.max(name_meas or 0, 30)
            else
                armLen = tonumber(resolved.ArmorNonTargetSize) or 30
            end
        end
        local barOutlineWidth = math.floor(armLen) + 2
        local barOutlineHeight = armWidth + 2
        local barWidth = math.clamp(math.floor(armLen * armorPercent), 0, armLen)
        topY = topY - barOutlineHeight
        espObj.ArmorBarOutline.Position = UDim2.new(0, math.floor(px - armLen * 0.5 - 1), 0, topY)
        espObj.ArmorBarOutline.Size = UDim2.new(0, barOutlineWidth, 0, barOutlineHeight)
        espObj.ArmorBarOutline.Visible = true
        espObj.ArmorBar.Size = UDim2.new(0, barWidth, 0, armWidth)
        espObj.ArmorBar.Position = UDim2.new(0, 1, 0, 1)
        topY = topY - 1
    elseif armPos ~= "Top" and (armPos == "Left" or armPos == "Right") and hasArmor then
        local barHeight = math.floor((sy + 1) * armorPercent)
        espObj.ArmorBarOutline.Size = UDim2.new(0, armWidth + 2, 0, sy + 3)
        espObj.ArmorBarOutline.Visible = true
        local armX = (armPos == "Left") and (x - sx * 0.5 - armGap - armWidth - 1 - (sideOffsets["Left"] or 0)) or (x + sx * 0.5 + armGap + (sideOffsets["Right"] or 0))
        espObj.ArmorBarOutline.Position = UDim2.new(0, armX, 0, y - sy * 0.5 - 1)
        espObj.ArmorBar.Size = UDim2.new(0, armWidth, 0, barHeight)
        espObj.ArmorBar.Position = UDim2.new(0, 1, 1, -barHeight - 1)
        sideOffsets[armPos] = (sideOffsets[armPos] or 0) + armWidth + armGap + 2
    elseif not (hasArmor and armPos == "Bottom") then
        if espObj.ArmorBarOutline.Visible then espObj.ArmorBarOutline.Visible = false end
    end
    if resolved.NameEnabled then
        local textColor = resolved.NameStaticNeutral
        local isGradient = false
        local gradColorSeq = nil
        if resolved.NameMode == "Static" then
            textColor = isTarget and resolved.NameStaticTarget or resolved.NameStaticNeutral
        elseif resolved.NameMode == "Gradient" then
            isGradient = true
            gradColorSeq = isTarget and resolved.NameGradTarget or resolved.NameGradNeutral
            textColor = Color3.fromRGB(255, 255, 255)
        end
        local nameGrad = espObj.NameGradient
        if nameGrad then
            if isGradient then
                nameGrad.Color = gradColorSeq
                if nameGrad.Enabled ~= true then nameGrad.Enabled = true end
            else
                if nameGrad.Enabled ~= false then nameGrad.Enabled = false end
            end
        end
        local label = espObj.Text
        if label.Visible ~= true then label.Visible = true end
        if label.Text ~= displayName then label.Text = displayName end
        ApplyFont(label, resolved.NameFont, nameSize)
        if label.TextSize ~= nameSize then label.TextSize = nameSize end
        if label.TextColor3 ~= textColor then label.TextColor3 = textColor end
        if label.TextTransparency ~= resolved.NameTransparency then label.TextTransparency = resolved.NameTransparency end
        local labelSize = UDim2.new(0, 400, 0, nameSize)
        if label.Size ~= labelSize then label.Size = labelSize end
        if label.TextXAlignment ~= Enum.TextXAlignment.Center then label.TextXAlignment = Enum.TextXAlignment.Center end
        if resolved.NamePosition ~= "Bottom" then
            topY = topY - nameSize - 2
            local namePos = UDim2.new(0, px, 0, math.floor(topY))
            if label.Position ~= namePos then label.Position = namePos end
            if label.TextYAlignment ~= Enum.TextYAlignment.Bottom then label.TextYAlignment = Enum.TextYAlignment.Bottom end
        end
    else
        if espObj.Text.Visible then espObj.Text.Visible = false end
    end
    if resolved.NameEnabled and resolved.NamePosition == "Bottom" and espObj.Text.Visible then
        local namePos = UDim2.new(0, px, 0, math.floor(bottomY + nameSize * 0.5))
        if espObj.Text.Position ~= namePos then espObj.Text.Position = namePos end
        if espObj.Text.TextYAlignment ~= Enum.TextYAlignment.Top then espObj.Text.TextYAlignment = Enum.TextYAlignment.Top end
        bottomY = bottomY + nameSize + 1
    end
    if healthEnabled and hpPos == "Bottom" then
        local eff_bar_len = barLen
        local bar_left_x = math.floor(px - eff_bar_len * 0.5)
        local barOutlineWidth = math.floor(eff_bar_len) + 2
        local barOutlineHeight = hpWidth + 2
        local barWidth = math.clamp(math.floor(eff_bar_len * healthPercent), 0, eff_bar_len)
        espObj.HealthBarOutline.Position = UDim2.new(0, bar_left_x - 1, 0, math.floor(bottomY))
        espObj.HealthBarOutline.Size = UDim2.new(0, barOutlineWidth, 0, barOutlineHeight)
        espObj.HealthBarOutline.Visible = true
        espObj.HealthBar.Size = UDim2.new(0, barWidth, 0, hpWidth)
        espObj.HealthBar.Position = UDim2.new(0, 1, 0, 1)
        espObj._HealthBarLeftX = bar_left_x
        espObj._HealthBarLen = eff_bar_len
        espObj._HealthBarLocked = isTarget and true or false
        bottomY = bottomY + barOutlineHeight
    end
    if hasArmor and armPos == "Bottom" then
        local armor_tgt_auto_b = (resolved.ArmorTargetMode_flag == "Automatic")
        local armor_nontgt_auto_b = (resolved.ArmorNonTargetMode_flag == "Automatic")
        local armLen
        local armor_bar_left
        if isTarget then
            if armor_tgt_auto_b then
                armLen = math.max(name_meas or 0, 30)
            else
                armLen = tonumber(resolved.ArmorTargetSize) or 75
            end
            armor_bar_left = math.floor(px - armLen * 0.5)
        else
            if armor_nontgt_auto_b then
                armLen = math.max(name_meas or 0, 30)
            else
                armLen = tonumber(resolved.ArmorNonTargetSize) or 30
            end
            armor_bar_left = math.floor(px - armLen * 0.5)
        end
        if healthEnabled and hpPos == "Bottom" then
            armLen = espObj._HealthBarLen or barLen or armLen
            armor_bar_left = espObj._HealthBarLeftX or math.floor(px - armLen * 0.5)
        end
        local barOutlineWidth = math.floor(armLen) + 2
        local barOutlineHeight = armWidth + 2
        local barWidth = math.clamp(math.floor(armLen * armorPercent), 0, armLen)
        local armorTopY = bottomY + 1
        espObj.ArmorBarOutline.Position = UDim2.new(0, armor_bar_left - 1, 0, math.floor(armorTopY))
        espObj.ArmorBarOutline.Size = UDim2.new(0, barOutlineWidth, 0, barOutlineHeight)
        espObj.ArmorBarOutline.Visible = true
        espObj.ArmorBar.Size = UDim2.new(0, barWidth, 0, armWidth)
        espObj.ArmorBar.Position = UDim2.new(0, 1, 0, 1)
        bottomY = armorTopY + barOutlineHeight
        local armorFilled = math.clamp(math.floor(armLen * armorPercent), 0, armLen)
        local show_armor_text = (resolved.ArmorShowText == true) and armLen > 0
        if show_armor_text then
            if espObj.ArmorText.Visible ~= true then espObj.ArmorText.Visible = true end
            local atxt = tostring(math.floor(armorVal))
            if espObj.ArmorText.Text ~= atxt then espObj.ArmorText.Text = atxt end
            if espObj.ArmorText.TextSize ~= resolved.HealthTextSize then espObj.ArmorText.TextSize = resolved.HealthTextSize end
            ApplyFont(espObj.ArmorText, resolved.HealthFont, resolved.HealthTextSize)
            local armorColor = resolved.HealthFollowColorText and (resolved.ArmorColor or Color3.fromRGB(0, 162, 255)) or Color3.fromRGB(255, 255, 255)
            if espObj.ArmorText.TextColor3 ~= armorColor then espObj.ArmorText.TextColor3 = armorColor end
            if espObj.ArmorText.TextStrokeTransparency ~= 0 then espObj.ArmorText.TextStrokeTransparency = 0 end
            if espObj.ArmorText.TextStrokeColor3 ~= Color3.fromRGB(0, 0, 0) then espObj.ArmorText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0) end
            local armor_text_size = UDim2.new(0, 400, 0, resolved.HealthTextSize)
            if espObj.ArmorText.Size ~= armor_text_size then espObj.ArmorText.Size = armor_text_size end
            if espObj.ArmorText.AnchorPoint ~= Vector2.new(1, 0.5) then espObj.ArmorText.AnchorPoint = Vector2.new(1, 0.5) end
            if espObj.ArmorText.TextXAlignment ~= Enum.TextXAlignment.Right then espObj.ArmorText.TextXAlignment = Enum.TextXAlignment.Right end
            if espObj.ArmorText.TextYAlignment ~= Enum.TextYAlignment.Center then espObj.ArmorText.TextYAlignment = Enum.TextYAlignment.Center end
            local outline_x = espObj.HealthBarOutline.Position.X.Offset
            if espObj.ArmorBarOutline.Visible then
                outline_x = math.min(outline_x, espObj.ArmorBarOutline.Position.X.Offset)
            end
            espObj.ArmorText.Position = UDim2.new(0, outline_x, 0, math.floor(armorTopY + 1 + armWidth * 0.5 + 0.5))
        else
            if espObj.ArmorText.Visible then espObj.ArmorText.Visible = false end
        end
    else
        if espObj.ArmorText.Visible then espObj.ArmorText.Visible = false end
    end
    local shown_health_floor = math.floor(health)
    local eff_len = espObj._HealthBarLen or barLen
    local bar_left = espObj._HealthBarLeftX or math.floor(x - barLen * 0.5)
    local locked_bar = espObj._HealthBarLocked
    local health_filled = 0
    if isHorizontal then
        health_filled = math.clamp(math.floor(eff_len * healthPercent), 0, eff_len)
    else
        health_filled = math.clamp(math.floor((sy + 1) * healthPercent), 0, sy + 1)
    end
    local show_hp_text = healthEnabled and (resolved.HealthShowText == true) and healthPercent > 0
    if show_hp_text then
        if espObj.HealthText.Visible ~= true then espObj.HealthText.Visible = true end
        local txt = tostring(shown_health_floor)
        if espObj.HealthText.Text ~= txt then espObj.HealthText.Text = txt end
        if espObj.HealthText.TextSize ~= resolved.HealthTextSize then espObj.HealthText.TextSize = resolved.HealthTextSize end
        ApplyFont(espObj.HealthText, resolved.HealthFont, resolved.HealthTextSize)
        local hp_text_color = resolved.HealthFollowColorText and healthColor or Color3.fromRGB(255, 255, 255)
        if espObj.HealthText.TextColor3 ~= hp_text_color then espObj.HealthText.TextColor3 = hp_text_color end
        if espObj.HealthText.TextStrokeTransparency ~= 0 then espObj.HealthText.TextStrokeTransparency = 0 end
        if espObj.HealthText.TextStrokeColor3 ~= Color3.fromRGB(0, 0, 0) then espObj.HealthText.TextStrokeColor3 = Color3.fromRGB(0, 0, 0) end
        if espObj.HealthText.BackgroundTransparency ~= 1 then espObj.HealthText.BackgroundTransparency = 1 end
        local hp_text_size = UDim2.new(0, 400, 0, resolved.HealthTextSize)
        if espObj.HealthText.Size ~= hp_text_size then espObj.HealthText.Size = hp_text_size end
        if espObj.HealthText.TextYAlignment ~= Enum.TextYAlignment.Center then espObj.HealthText.TextYAlignment = Enum.TextYAlignment.Center end
        if isHorizontal then
            local bar_y = espObj.HealthBarOutline.Position.Y.Offset
            if espObj.HealthText.AnchorPoint ~= Vector2.new(1, 0.5) then espObj.HealthText.AnchorPoint = Vector2.new(1, 0.5) end
            if espObj.HealthText.TextXAlignment ~= Enum.TextXAlignment.Right then espObj.HealthText.TextXAlignment = Enum.TextXAlignment.Right end
            local outline_x = espObj.HealthBarOutline.Position.X.Offset
            if espObj.ArmorBarOutline.Visible then
                outline_x = math.min(outline_x, espObj.ArmorBarOutline.Position.X.Offset)
            end
            espObj.HealthText.Position = UDim2.new(0, outline_x, 0, math.floor(bar_y + 1 + hpWidth * 0.5 + 0.5))
        else
            if espObj.HealthText.AnchorPoint ~= Vector2.new(1, 0.5) then espObj.HealthText.AnchorPoint = Vector2.new(1, 0.5) end
            if espObj.HealthText.TextXAlignment ~= Enum.TextXAlignment.Right then espObj.HealthText.TextXAlignment = Enum.TextXAlignment.Right end
            local bar_outline_x = espObj.HealthBarOutline.Position.X.Offset
            espObj.HealthText.Position = UDim2.new(0, bar_outline_x, 0, math.floor(y - sy * 0.5 + hpWidth * 0.5 + 0.5))
        end
    else
        if espObj.HealthText.Visible then espObj.HealthText.Visible = false end
    end
    if resolved.DistanceEnabled then
        if espObj.DistanceText.Visible ~= true then espObj.DistanceText.Visible = true end
        local distVal = tostring(math.floor(distanceStuds)) .. "m"
        if espObj.DistanceText.Text ~= distVal then espObj.DistanceText.Text = distVal end
        if espObj.DistanceText.TextColor3 ~= resolved.DistanceColor then espObj.DistanceText.TextColor3 = resolved.DistanceColor end
        if espObj.DistanceText.TextSize ~= resolved.DistanceSize then espObj.DistanceText.TextSize = resolved.DistanceSize end
        ApplyFont(espObj.DistanceText, resolved.DistanceFont, resolved.DistanceSize)
        if espObj.DistanceText.TextTransparency ~= resolved.DistanceTransparency then espObj.DistanceText.TextTransparency = resolved.DistanceTransparency end
        local dist_text_size = UDim2.new(0, 400, 0, resolved.DistanceSize)
        if espObj.DistanceText.Size ~= dist_text_size then espObj.DistanceText.Size = dist_text_size end
        if espObj.DistanceText.TextXAlignment ~= Enum.TextXAlignment.Center then espObj.DistanceText.TextXAlignment = Enum.TextXAlignment.Center end
        local dist_pos = UDim2.new(0, px, 0, math.floor(bottomY + resolved.DistanceSize * 0.5))
        if espObj.DistanceText.Position ~= dist_pos then espObj.DistanceText.Position = dist_pos end
        if espObj.DistanceText.TextYAlignment ~= Enum.TextYAlignment.Top then espObj.DistanceText.TextYAlignment = Enum.TextYAlignment.Top end
        bottomY = bottomY + resolved.DistanceSize + 2
    else
        if espObj.DistanceText.Visible then espObj.DistanceText.Visible = false end
    end
    if resolved.WeaponEnabled then
        local weaponName = "None"
        local equipped = instance:FindFirstChildOfClass("Tool")
        if equipped then
            weaponName = equipped.Name
        end
        if espObj.WeaponText.Visible ~= true then espObj.WeaponText.Visible = true end
        if espObj.WeaponText.Text ~= weaponName then espObj.WeaponText.Text = weaponName end
        if espObj.WeaponText.TextColor3 ~= resolved.WeaponColor then espObj.WeaponText.TextColor3 = resolved.WeaponColor end
        if espObj.WeaponText.TextSize ~= resolved.WeaponSize then espObj.WeaponText.TextSize = resolved.WeaponSize end
        ApplyFont(espObj.WeaponText, resolved.WeaponFont, resolved.WeaponSize)
        if espObj.WeaponText.TextTransparency ~= resolved.WeaponTransparency then espObj.WeaponText.TextTransparency = resolved.WeaponTransparency end
        local weapon_text_size = UDim2.new(0, 400, 0, resolved.WeaponSize)
        if espObj.WeaponText.Size ~= weapon_text_size then espObj.WeaponText.Size = weapon_text_size end
        if espObj.WeaponText.TextXAlignment ~= Enum.TextXAlignment.Center then espObj.WeaponText.TextXAlignment = Enum.TextXAlignment.Center end
        local weapon_pos = UDim2.new(0, px, 0, math.floor(bottomY + resolved.WeaponSize * 0.5))
        if espObj.WeaponText.Position ~= weapon_pos then espObj.WeaponText.Position = weapon_pos end
        if espObj.WeaponText.TextYAlignment ~= Enum.TextYAlignment.Top then espObj.WeaponText.TextYAlignment = Enum.TextYAlignment.Top end
        bottomY = bottomY + resolved.WeaponSize + 2
    else
        if espObj.WeaponText.Visible then espObj.WeaponText.Visible = false end
    end
end))
local BOX_CORNER_OFFSETS = {
    { 1, 1, 1 }, { -1, 1, 1 }, { 1, -1, 1 }, { -1, -1, 1 },
    { 1, 1, -1 }, { -1, 1, -1 }, { 1, -1, -1 }, { -1, -1, -1 },
}
local box_project_cache = {}
local box_near_plane = 0.25
local Get2DBoundingBox = LPH_NO_VIRTUALIZE(WYNF_NO_VIRTUALIZE(function(instance, rootPart, humanoid, body_parts)
    rootPart = rootPart or GetSafeRootPart(instance)
    if not rootPart then return false, nil, nil end
    local cam = Workspace.CurrentCamera or Camera
    if not cam then return false, nil, nil end
    local position, onScreen = cam:WorldToViewportPoint(rootPart.Position)
    if not onScreen or position.Z <= 0 then return false, nil, nil end
    local viewport = cam.ViewportSize
    local clamp_x = math.max(viewport.X, 1) * 1.5
    local clamp_y = math.max(viewport.Y, 1) * 1.5
    humanoid = humanoid or (instance:IsA("Model") and (instance:FindFirstChildOfClass("Humanoid") or instance:FindFirstChild("Humanoid")))
    if humanoid and instance:IsA("Model") then
        if not body_parts then
            body_parts = {}
            local head = instance:FindFirstChild("Head")
            if head and head:IsA("BasePart") then body_parts[#body_parts + 1] = head end
            local torso = instance:FindFirstChild("UpperTorso") or instance:FindFirstChild("Torso")
            if torso and torso:IsA("BasePart") then body_parts[#body_parts + 1] = torso end
            local lower = instance:FindFirstChild("LowerTorso") or instance:FindFirstChild("HumanoidRootPart")
            if lower and lower:IsA("BasePart") then body_parts[#body_parts + 1] = lower end
            local foot_left = instance:FindFirstChild("LeftFoot") or instance:FindFirstChild("Left Leg")
            if foot_left and foot_left:IsA("BasePart") then body_parts[#body_parts + 1] = foot_left end
            local foot_right = instance:FindFirstChild("RightFoot") or instance:FindFirstChild("Right Leg")
            if foot_right and foot_right:IsA("BasePart") then body_parts[#body_parts + 1] = foot_right end
        end
        if #body_parts > 0 then
            local min_x, min_y, max_x, max_y = math.huge, math.huge, -math.huge, -math.huge
            local found = false
            for _, part in ipairs(body_parts) do
                local part_cf = part.CFrame
                local part_hs = part.Size * 0.5
                local part_ok = true
                for ci, corner_offset in ipairs(BOX_CORNER_OFFSETS) do
                    local corner_pos = cam:WorldToViewportPoint(part_cf * Vector3.new(part_hs.X * corner_offset[1], part_hs.Y * corner_offset[2], part_hs.Z * corner_offset[3]))
                    if corner_pos.Z <= box_near_plane then
                        part_ok = false
                        break
                    end
                    box_project_cache[ci] = corner_pos
                end
                if part_ok then
                    found = true
                    for ci = 1, 8 do
                        local corner_pos = box_project_cache[ci]
                        local screen_x = math.clamp(corner_pos.X, -clamp_x, clamp_x)
                        local screen_y = math.clamp(corner_pos.Y, -clamp_y, clamp_y)
                        if screen_x < min_x then min_x = screen_x end
                        if screen_x > max_x then max_x = screen_x end
                        if screen_y < min_y then min_y = screen_y end
                        if screen_y > max_y then max_y = screen_y end
                    end
                end
            end
            if found and max_x > min_x and max_y > min_y then
                local height = max_y - min_y
                local width = max_x - min_x
                local center_x = (min_x + max_x) * 0.5
                if width > height * 1.25 then
                    width = height * 0.6
                    center_x = position.X
                end
                if width < height * 0.35 then width = height * 0.35 end
                if height >= 2 and height < 4000 then
                    return true, Vector2.new(center_x, (min_y + max_y) * 0.5), Vector2.new(width, height)
                end
            end
        end
    end
    local cf, size
    if instance:IsA("Model") then
        cf, size = instance:GetBoundingBox()
    else
        cf, size = instance.CFrame, instance.Size
    end
    local min_x, min_y, max_x, max_y = math.huge, math.huge, -math.huge, -math.huge
    local hs = size / 2
    local corners = {
        cf * Vector3.new(hs.X, hs.Y, hs.Z),
        cf * Vector3.new(-hs.X, hs.Y, hs.Z),
        cf * Vector3.new(hs.X, -hs.Y, hs.Z),
        cf * Vector3.new(-hs.X, -hs.Y, hs.Z),
        cf * Vector3.new(hs.X, hs.Y, -hs.Z),
        cf * Vector3.new(-hs.X, hs.Y, -hs.Z),
        cf * Vector3.new(hs.X, -hs.Y, -hs.Z),
        cf * Vector3.new(-hs.X, -hs.Y, -hs.Z),
    }
    local any_valid = false
    for _, corner in ipairs(corners) do
        local screen_pos = cam:WorldToViewportPoint(corner)
        if screen_pos.Z > box_near_plane then
            any_valid = true
            local screen_x = math.clamp(screen_pos.X, -clamp_x, clamp_x)
            local screen_y = math.clamp(screen_pos.Y, -clamp_y, clamp_y)
            if screen_x < min_x then min_x = screen_x end
            if screen_x > max_x then max_x = screen_x end
            if screen_y < min_y then min_y = screen_y end
            if screen_y > max_y then max_y = screen_y end
        end
    end
    if not any_valid or max_x <= min_x or max_y <= min_y then return false, nil, nil end
    local height = max_y - min_y
    local width = max_x - min_x
    local center_x = (min_x + max_x) * 0.5
    if width > height * 1.25 then
        width = height * 0.6
        center_x = position.X
    end
    if width < height * 0.35 then width = height * 0.35 end
    if height < 2 or height >= 4000 then return false, nil, nil end
    return true, Vector2.new(center_x, (min_y + max_y) * 0.5), Vector2.new(width, height)
end))
local ScanDirectories = LPH_NO_VIRTUALIZE(WYNF_NO_VIRTUALIZE(function(isAnyEspEnabled)
    if isAnyEspEnabled == false then
        if next(TrackedInstances) then
            for inst, data in pairs(TrackedInstances) do
                if data.espObj then data.espObj:Destroy() end
                TrackedInstances[inst] = nil
            end
        end
        return
    end
    local newTracked = {}
    local targetMode = ESPConfig.Target and ESPConfig.Target.Value or "All"
    if targetMode ~= "Self only" then
        for _, player in ipairs(Players:GetPlayers()) do
            if player == LocalPlayer then continue end
            if player.Character then
                local humanoid = player.Character:FindFirstChildOfClass("Humanoid") or player.Character:FindFirstChild("Humanoid")
                local rootPart = GetSafeRootPart(player.Character)
                if humanoid and humanoid.Health > 0 and rootPart then
                    newTracked[player.Character] = { name = player.DisplayName or player.Name }
                end
            end
        end
    end
    if targetMode == "Self only" then
        if LocalPlayer.Character then
            local humanoid = LocalPlayer.Character:FindFirstChildOfClass("Humanoid") or LocalPlayer.Character:FindFirstChild("Humanoid")
            local rootPart = GetSafeRootPart(LocalPlayer.Character)
            if humanoid and humanoid.Health > 0 and rootPart then
                newTracked[LocalPlayer.Character] = { name = LocalPlayer.DisplayName or LocalPlayer.Name }
            end
        end
    end
    for inst, data in pairs(newTracked) do
        if not TrackedInstances[inst] then
            TrackedInstances[inst] = {
                espObj = CreateESPObj(data.name),
                name = data.name,
            }
        else
            TrackedInstances[inst].name = data.name
        end
    end
    for inst, data in pairs(TrackedInstances) do
        if not newTracked[inst] or not inst.Parent then
            data.espObj:Destroy()
            TrackedInstances[inst] = nil
        end
    end
end))
local lastScan = 0
local lastRender = 0
local lastFontRetry = 0
local espWasVisible = false
local resolvedStruct = {}
local ConfigCache = {}
local ConfigCacheTime = 0
local ConfigCacheInterval = 0.1
local resolve_runtime_esp_config = nil
local function UpdateConfigCache(now)
    if now - ConfigCacheTime < ConfigCacheInterval then return false end
    ConfigCacheTime = now
    local global_private = getgenv().private or _G.private or private
    local club = config or (global_private and global_private.club) or (type(private) == "table" and private.club)
    local visuals = club and club["Visuals"]
    local rage_visuals = club and club["Rage Mode"] and club["Rage Mode"]["Visuals"]
    local rage_esp_cfg = rage_visuals and (rage_visuals["Rage ESP"] or rage_visuals["ESP"])
    local esp_cfg = (visuals and (visuals["Rage ESP"] or visuals["ESP"])) or build_esp_engine_view(visuals)
    local esp_enabled = (esp_cfg and esp_cfg["Enabled"] == true) or (rage_esp_cfg and rage_esp_cfg["Enabled"] == true) or (State and State.ESPHeld == true)
    local name_cfg = (esp_cfg and esp_cfg["Names"]) or (rage_esp_cfg and rage_esp_cfg["Names"]) or (visuals and visuals["Names"]) or ESPConfig.Names or ESPConfig.Name
    local health_cfg = (esp_cfg and esp_cfg["Health"]) or (visuals and visuals["Health"]) or (rage_esp_cfg and rage_esp_cfg["Health"]) or ESPConfig.Health
    local armor_cfg = (esp_cfg and esp_cfg["Armor"]) or (visuals and visuals["Armor"]) or (rage_esp_cfg and rage_esp_cfg["Armor"]) or ESPConfig.Armor
    local any_sub_flag = (name_cfg and name_cfg["Enabled"] == true) or (health_cfg and health_cfg["Enabled"] == true) or (armor_cfg and armor_cfg["Enabled"] == true)
    local state_active = (state and state.esp_active == true) or (State and (State.ESPActive == true or State.ESPHeld == true))
    local master_enabled = esp_enabled or state_active or any_sub_flag
    if esp_cfg and esp_cfg["Enabled"] == false and not state_active then
        master_enabled = false
    end
    local boxes_cfg = (esp_cfg and esp_cfg["Boxes"]) or (rage_esp_cfg and rage_esp_cfg["Boxes"]) or ESPConfig.Boxes
    local distance_cfg = (esp_cfg and esp_cfg["Distance"]) or (rage_esp_cfg and rage_esp_cfg["Distance"]) or ESPConfig.Distance
    local weapon_cfg = (esp_cfg and esp_cfg["Weapon"]) or (rage_esp_cfg and rage_esp_cfg["Weapon"]) or ESPConfig.Weapon
    local font_cfg = (visuals and visuals["Fonts"]) or (club and club["Fonts"]) or (esp_cfg and esp_cfg["Font"]) or ESPConfig.Font
    ConfigCache.nameEnabled = master_enabled and name_cfg and name_cfg["Enabled"] == true
    ConfigCache.healthEnabled = master_enabled and health_cfg and health_cfg["Enabled"] == true
    ConfigCache.armorEnabled = master_enabled and armor_cfg and armor_cfg["Enabled"] == true
    ConfigCache.boxesEnabled = false
    ConfigCache.distanceEnabled = false
    ConfigCache.weaponEnabled = false
    ConfigCache.masterEspEnabled = master_enabled
    local numbers_flag = true
    if esp_cfg and esp_cfg["Numbers"] == false then
        numbers_flag = false
    elseif visuals and visuals["Numbers"] == false then
        numbers_flag = false
    elseif visuals and type(visuals["ESP"]) == "table" and visuals["ESP"]["Numbers"] == false then
        numbers_flag = false
    elseif health_cfg and health_cfg["Numbers"] == false then
        numbers_flag = false
    elseif esp_cfg and esp_cfg["Numbers"] == true then
        numbers_flag = true
    elseif visuals and visuals["Numbers"] == true then
        numbers_flag = true
    end
    ConfigCache.numbersEnabled = numbers_flag
    ConfigCache.esp_cfg = esp_cfg
    ConfigCache.visuals = visuals
    ConfigCache.rageEspEnabled = esp_enabled
    ConfigCache.nameCfg = name_cfg
    ConfigCache.healthCfg = health_cfg
    ConfigCache.armorCfg = armor_cfg
    ConfigCache.boxesCfg = boxes_cfg
    ConfigCache.distanceCfg = distance_cfg
    ConfigCache.weaponCfg = weapon_cfg
    ConfigCache.fontCfg = font_cfg
    ConfigCache.club = club
    ConfigCache.visuals = visuals
    ConfigCache.rageEspCfg = rage_esp_cfg
    ConfigCache.esp_cfg = esp_cfg
    return true
end
local function resolve_name_position()
    local name_cfg = ConfigCache.nameCfg
    local position = name_cfg and (name_cfg.Position or name_cfg.Side) or "Top"
    if tostring(position):lower() ~= "bottom" then position = "Top" else position = "Bottom" end
    resolvedStruct.NamePosition = position
    resolvedStruct.NameEnabled = ConfigCache.nameEnabled
end
local function resolve_name_size()
    local nameCfg = ConfigCache.nameCfg
    local fontCfg = ConfigCache.fontCfg or ESPConfig.Font
    local a = tonumber(fontCfg and (fontCfg.Size or fontCfg['Size']))
    local b = tonumber(fontCfg and fontCfg["ESP Names"] and type(fontCfg["ESP Names"]) == "table" and fontCfg["ESP Names"][3])
    local c = tonumber(nameCfg and (nameCfg.Size or nameCfg['Size']))
    resolvedStruct.NameSize = a or b or c or 13
end
local function resolve_name_style()
    local nameCfg = ConfigCache.nameCfg
    local fontCfg = ConfigCache.fontCfg or ESPConfig.Font
    local defaultFont = (type(fontCfg) == "string" and fontCfg) or (type(fontCfg) == "table" and (fontCfg.Value or (fontCfg["ESP Names"] and type(fontCfg["ESP Names"]) == "table" and fontCfg["ESP Names"][2]) or "Proggy Clean")) or "Proggy Clean"
    local nameFont = (nameCfg and (nameCfg.Font or nameCfg['Font'] or nameCfg.FontFace or nameCfg['FontFace'])) or (fontCfg and fontCfg["ESP Names"] and type(fontCfg["ESP Names"]) == "table" and fontCfg["ESP Names"][2]) or (fontCfg and (fontCfg.Value or fontCfg['Value'])) or "Proggy Clean"
    local gradT1 = (nameCfg and nameCfg.Gradient and nameCfg.Gradient.Target and (nameCfg.Gradient.Target['Color 1'] or nameCfg.Gradient.Target['Color1'])) or Color3.fromRGB(143, 174, 211)
    local gradT2 = (nameCfg and nameCfg.Gradient and nameCfg.Gradient.Target and (nameCfg.Gradient.Target['Color 2'] or nameCfg.Gradient.Target['Color2'])) or Color3.fromRGB(244, 217, 255)
    local gradN1 = (nameCfg and nameCfg.Gradient and nameCfg.Gradient.Neutral and (nameCfg.Gradient.Neutral['Color 1'] or nameCfg.Gradient.Neutral['Color1'])) or Color3.fromRGB(200, 200, 200)
    local gradN2 = (nameCfg and nameCfg.Gradient and nameCfg.Gradient.Neutral and (nameCfg.Gradient.Neutral['Color 2'] or nameCfg.Gradient.Neutral['Color2'])) or Color3.fromRGB(200, 200, 200)
    local name_colors = nameCfg and (nameCfg.Colors or nameCfg['Colors'])
    resolvedStruct.NameFont = nameFont
    resolvedStruct.NameMode = (nameCfg and (nameCfg.Mode or nameCfg['Mode'])) or "Static"
    resolvedStruct.NameStaticTarget = (nameCfg and nameCfg.Static and nameCfg.Static.Target and nameCfg.Static.Target.Color) or (name_colors and (name_colors['Target Color'] or name_colors.Target)) or Color3.fromRGB(255, 170, 200)
    resolvedStruct.NameStaticNeutral = (nameCfg and nameCfg.Static and nameCfg.Static.Neutral and nameCfg.Static.Neutral.Color) or (name_colors and (name_colors['Normal Color'] or name_colors.Normal)) or Color3.fromRGB(255, 255, 255)
    resolvedStruct.NameGradTarget = ColorSequence.new(gradT1, gradT2)
    resolvedStruct.NameGradNeutral = ColorSequence.new(gradN1, gradN2)
    resolvedStruct.NameTransparency = (nameCfg and (nameCfg.Transparency or nameCfg['Transparency'])) or 0
end
local function resolve_health()
    local healthCfg = ConfigCache.healthCfg
    local nameCfg = ConfigCache.nameCfg
    local esp_cfg = ConfigCache.esp_cfg
    local visuals = ConfigCache.visuals
    local fontCfg = ConfigCache.fontCfg or ESPConfig.Font
    local esp_size = (esp_cfg and esp_cfg["Size"]) or (visuals and visuals["Size"])
    local health_size = (healthCfg and healthCfg["Size"]) or (type(esp_size) == "table" and esp_size["Health"]) or (type(esp_size) == "table" and not esp_size["Health"] and not esp_size["Armor"] and esp_size) or nil
    local legacy_mode = (type(health_size) == "table" and health_size["Mode"]) or (healthCfg and healthCfg["Size Mode"]) or "Manual"
    local legacy_l = tostring(legacy_mode):lower()
    local legacy_auto = legacy_l == "automatic" or legacy_l == "auto"
    local tgt_mode_raw = (type(health_size) == "table" and (health_size["Target Mode"] or health_size["target mode"])) or (healthCfg and (healthCfg["Target Mode"] or healthCfg["target mode"])) or legacy_mode
    local nontgt_mode_raw = (type(health_size) == "table" and (health_size["Non Target Mode"] or health_size["non target mode"] or health_size["Non-Target Mode"])) or (healthCfg and (healthCfg["Non Target Mode"] or healthCfg["non target mode"] or healthCfg["Non-Target Mode"])) or legacy_mode
    local tgt_mode_l = tostring(tgt_mode_raw):lower()
    local nontgt_mode_l = tostring(nontgt_mode_raw):lower()
    local tgt_auto = tgt_mode_l == "automatic" or tgt_mode_l == "auto"
    local nontgt_auto = nontgt_mode_l == "automatic" or nontgt_mode_l == "auto"
    if legacy_auto and tgt_mode_raw == legacy_mode then tgt_auto = true end
    if legacy_auto and nontgt_mode_raw == legacy_mode then nontgt_auto = true end
    local tbl_cfg = (type(health_size) == "table" and health_size["Target Size"]) or (healthCfg and healthCfg["Target Size"]) or (esp_cfg and esp_cfg["Target Size"]) or (visuals and visuals["Target Size"]) or 75
    local nbl_cfg = (type(health_size) == "table" and health_size["Non Target Size"]) or (healthCfg and healthCfg["Non Target Size"]) or (esp_cfg and esp_cfg["Non Target Size"]) or (visuals and visuals["Non Target Size"]) or 30
    resolvedStruct.HealthTargetMode_flag = tgt_auto and "Automatic" or "Manual"
    resolvedStruct.HealthNonTargetMode_flag = nontgt_auto and "Automatic" or "Manual"
    resolvedStruct.HealthSizeMode = (tgt_auto and nontgt_auto) and "Automatic" or ((not tgt_auto and not nontgt_auto) and "Manual" or "Mixed")
    resolvedStruct.HealthTargetSize = tonumber(tbl_cfg) or 75.0
    resolvedStruct.HealthNonTargetSize = tonumber(nbl_cfg) or 30.0
    resolvedStruct.TargetBarLength = resolvedStruct.HealthTargetSize
    resolvedStruct.NonTargetBarLength = nontgt_auto and "auto" or resolvedStruct.HealthNonTargetSize
    local hpPos = tostring((healthCfg and (healthCfg.Position or healthCfg['Position'])) or "Left"):lower()
    if hpPos == "right" then hpPos = "Right" elseif hpPos == "top" then hpPos = "Top" elseif hpPos == "bottom" then hpPos = "Bottom" else hpPos = "Left" end
    local dyn1 = (healthCfg and healthCfg.Dynamic and (healthCfg.Dynamic.Color1 or healthCfg.Dynamic['Color 1'] or healthCfg.Dynamic['Color1'])) or (healthCfg and (healthCfg.Color1 or healthCfg['Color 1'] or healthCfg['Color1'])) or Color3.fromRGB(135, 252, 124)
    local dyn2 = (healthCfg and healthCfg.Dynamic and (healthCfg.Dynamic.Color2 or healthCfg.Dynamic['Color 2'] or healthCfg.Dynamic['Color2'])) or (healthCfg and (healthCfg.Color2 or healthCfg['Color 2'] or healthCfg['Color2'])) or Color3.fromRGB(255, 0, 0)
    local dyn3 = (healthCfg and healthCfg.Dynamic and (healthCfg.Dynamic.Color3 or healthCfg.Dynamic['Color 3'] or healthCfg.Dynamic['Color3'])) or (healthCfg and (healthCfg.Color3 or healthCfg['Color 3'] or healthCfg['Color3'])) or Color3.fromRGB(255, 255, 255)
    resolvedStruct.HealthEnabled = ConfigCache.healthEnabled
    resolvedStruct.HealthTargetMode = (healthCfg and (healthCfg.Target or healthCfg['Target'] or healthCfg.Mode)) or "All"
    resolvedStruct.HealthMaxDist = (healthCfg and healthCfg.All and tonumber(healthCfg.All.Distance or healthCfg.All['Distance'])) or nil
    resolvedStruct.HealthPos = hpPos
    resolvedStruct.HealthWidth = (healthCfg and (healthCfg.Width or healthCfg['Width'])) or 2
    resolvedStruct.HealthGap = (healthCfg and (healthCfg.Gap or healthCfg['Gap'])) or 2
    resolvedStruct.HealthType = (healthCfg and (healthCfg.Type or healthCfg['Type'])) or "Dynamic"
    resolvedStruct.HealthColor = (healthCfg and (healthCfg.Color or healthCfg['Color'])) or Color3.fromRGB(135, 252, 124)
    resolvedStruct.HealthDyn1 = dyn1
    resolvedStruct.HealthDyn2 = dyn2
    resolvedStruct.HealthDyn3 = dyn3
    local numbers_allowed = ConfigCache.numbersEnabled
    if numbers_allowed == false then
        resolvedStruct.HealthShowText = false
    else
        local show_text = true
        if healthCfg then
            if healthCfg["Numbers"] ~= nil then
                show_text = (healthCfg["Numbers"] == true)
            end
        end
        resolvedStruct.HealthShowText = show_text and (numbers_allowed ~= false)
    end
    resolvedStruct.HealthHideWhenFull = healthCfg and healthCfg.HideWhenFullHP == true
    resolvedStruct.HealthTextFollowBar = not healthCfg or healthCfg.TextFollowBar ~= false
    resolvedStruct.HealthFollowColorText = not healthCfg or healthCfg.FollowGradientColorText ~= false
    resolvedStruct.HealthTextSize = tonumber(healthCfg and healthCfg.TextSize) or tonumber(fontCfg and fontCfg.HealthSize) or tonumber(fontCfg and fontCfg["ESP Numbers"] and type(fontCfg["ESP Numbers"]) == "table" and fontCfg["ESP Numbers"][3]) or 9
    resolvedStruct.HealthFont = (healthCfg and healthCfg.Font) or (fontCfg and fontCfg.Health) or (fontCfg and fontCfg["ESP Numbers"] and type(fontCfg["ESP Numbers"]) == "table" and (fontCfg["ESP Numbers"][2] or "Smallest Pixel-7")) or "Smallest Pixel-7"
end
local function resolve_armor_and_extras()
    local armorCfg = ConfigCache.armorCfg
    local esp_cfg = ConfigCache.esp_cfg
    local visuals = ConfigCache.visuals
    local boxesCfg = ConfigCache.boxesCfg
    local distanceCfg = ConfigCache.distanceCfg
    local weaponCfg = ConfigCache.weaponCfg
    local fontCfg = ConfigCache.fontCfg or ESPConfig.Font
    local esp_size = (esp_cfg and esp_cfg["Size"]) or (visuals and visuals["Size"])
    local armor_size = (armorCfg and armorCfg["Size"]) or (type(esp_size) == "table" and esp_size["Armor"]) or (type(esp_size) == "table" and not esp_size["Health"] and not esp_size["Armor"] and esp_size) or nil
    local legacy_mode_a = (type(armor_size) == "table" and armor_size["Mode"]) or (armorCfg and armorCfg["Size Mode"]) or "Manual"
    local legacy_l_a = tostring(legacy_mode_a):lower()
    local legacy_auto_a = legacy_l_a == "automatic" or legacy_l_a == "auto"
    local tgt_mode_raw_a = (type(armor_size) == "table" and (armor_size["Target Mode"] or armor_size["target mode"])) or (armorCfg and (armorCfg["Target Mode"] or armorCfg["target mode"])) or legacy_mode_a
    local nontgt_mode_raw_a = (type(armor_size) == "table" and (armor_size["Non Target Mode"] or armor_size["non target mode"] or armor_size["Non-Target Mode"])) or (armorCfg and (armorCfg["Non Target Mode"] or armorCfg["non target mode"] or armorCfg["Non-Target Mode"])) or legacy_mode_a
    local tgt_mode_l_a = tostring(tgt_mode_raw_a):lower()
    local nontgt_mode_l_a = tostring(nontgt_mode_raw_a):lower()
    local tgt_auto_a = tgt_mode_l_a == "automatic" or tgt_mode_l_a == "auto"
    local nontgt_auto_a = nontgt_mode_l_a == "automatic" or nontgt_mode_l_a == "auto"
    if legacy_auto_a and tgt_mode_raw_a == legacy_mode_a then tgt_auto_a = true end
    if legacy_auto_a and nontgt_mode_raw_a == legacy_mode_a then nontgt_auto_a = true end
    local tbl_cfg = (type(armor_size) == "table" and armor_size["Target Size"]) or (armorCfg and armorCfg["Target Size"]) or (esp_cfg and esp_cfg["Target Size"]) or (visuals and visuals["Target Size"]) or 75
    local nbl_cfg = (type(armor_size) == "table" and armor_size["Non Target Size"]) or (armorCfg and armorCfg["Non Target Size"]) or (esp_cfg and esp_cfg["Non Target Size"]) or (visuals and visuals["Non Target Size"]) or 30
    resolvedStruct.ArmorTargetMode_flag = tgt_auto_a and "Automatic" or "Manual"
    resolvedStruct.ArmorNonTargetMode_flag = nontgt_auto_a and "Automatic" or "Manual"
    resolvedStruct.ArmorSizeMode = (tgt_auto_a and nontgt_auto_a) and "Automatic" or ((not tgt_auto_a and not nontgt_auto_a) and "Manual" or "Mixed")
    resolvedStruct.ArmorTargetSize = tonumber(tbl_cfg) or 75.0
    resolvedStruct.ArmorNonTargetSize = tonumber(nbl_cfg) or 30.0
    local numbers_allowed = ConfigCache.numbersEnabled
    if numbers_allowed == false then
        resolvedStruct.ArmorShowText = false
    else
        local armor_numbers = true
        if armorCfg then
            if armorCfg["Numbers"] ~= nil then
                armor_numbers = (armorCfg["Numbers"] == true)
            end
        end
        resolvedStruct.ArmorShowText = armor_numbers and (numbers_allowed ~= false)
    end
    local defaultFont = (type(fontCfg) == "string" and fontCfg) or (type(fontCfg) == "table" and (fontCfg.Value or (fontCfg["ESP Names"] and type(fontCfg["ESP Names"]) == "table" and fontCfg["ESP Names"][2]) or "Proggy Clean")) or "Proggy Clean"
    local armPos = tostring((armorCfg and (armorCfg.Position or armorCfg['Position'])) or "Left"):lower()
    if armPos == "right" then armPos = "Right" elseif armPos == "top" then armPos = "Top" elseif armPos == "bottom" then armPos = "Bottom" else armPos = "Left" end
    resolvedStruct.ArmorEnabled = ConfigCache.armorEnabled
    resolvedStruct.ArmorTargetMode = (armorCfg and (armorCfg.Target or armorCfg['Target'] or armorCfg.Mode)) or "All"
    resolvedStruct.ArmorMaxDist = (armorCfg and armorCfg.All and tonumber(armorCfg.All.Distance or armorCfg.All['Distance'])) or nil
    resolvedStruct.ArmorPos = armPos
    resolvedStruct.ArmorWidth = (armorCfg and (armorCfg.Width or armorCfg['Width'])) or 2
    resolvedStruct.ArmorGap = (armorCfg and (armorCfg.Gap or armorCfg['Gap'])) or 2
    resolvedStruct.ArmorColor = (armorCfg and (armorCfg.Color or armorCfg['Color'])) or Color3.fromRGB(0, 162, 255)
    resolvedStruct.BoxesEnabled = ConfigCache.boxesEnabled
    resolvedStruct.BoxesColor = (boxesCfg and boxesCfg.Color) or Color3.fromRGB(255, 255, 255)
    resolvedStruct.BoxFillEnabled = ConfigCache.boxesEnabled and boxesCfg and boxesCfg.Fill and boxesCfg.Fill.Enabled == true
    resolvedStruct.BoxFillColor = (boxesCfg and boxesCfg.Fill and boxesCfg.Fill.Color1) or Color3.fromRGB(255, 255, 255)
    resolvedStruct.BoxFillTransparency = (boxesCfg and boxesCfg.Fill and boxesCfg.Fill.Transparency1) or 0.8
    resolvedStruct.DistanceEnabled = ConfigCache.distanceEnabled
    resolvedStruct.DistanceColor = (distanceCfg and distanceCfg.Color) or Color3.fromRGB(255, 255, 255)
    resolvedStruct.DistanceSize = tonumber(fontCfg and (fontCfg.Size or fontCfg['Size'])) or tonumber(fontCfg and fontCfg["ESP Names"] and type(fontCfg["ESP Names"]) == "table" and fontCfg["ESP Names"][3]) or 12
    resolvedStruct.DistanceFont = (fontCfg and fontCfg["ESP Names"] and type(fontCfg["ESP Names"]) == "table" and fontCfg["ESP Names"][2]) or defaultFont
    resolvedStruct.DistanceTransparency = (distanceCfg and distanceCfg.Transparency) or 0
    resolvedStruct.WeaponEnabled = ConfigCache.weaponEnabled
    resolvedStruct.WeaponColor = (weaponCfg and weaponCfg.Color) or Color3.fromRGB(255, 255, 255)
    resolvedStruct.WeaponSize = tonumber(fontCfg and (fontCfg.Size or fontCfg['Size'])) or tonumber(fontCfg and fontCfg["ESP Names"] and type(fontCfg["ESP Names"]) == "table" and fontCfg["ESP Names"][3]) or 12
    resolvedStruct.WeaponFont = (fontCfg and fontCfg["ESP Names"] and type(fontCfg["ESP Names"]) == "table" and fontCfg["ESP Names"][2]) or defaultFont
    resolvedStruct.WeaponTransparency = (weaponCfg and weaponCfg.Transparency) or 0
    resolvedStruct.TextOutlineStyle = ESPConfig.Outlines and ESPConfig.Outlines.Style or "Full"
    resolvedStruct.TextOutlineColor = ESPConfig.Outlines and ESPConfig.Outlines.Color or Color3.fromRGB(0, 0, 0)
end
resolve_runtime_esp_config = function()
    resolve_name_position()
    resolve_name_size()
    resolve_name_style()
    resolve_health()
    resolve_armor_and_extras()
end
local function update_tracked_instance(data, inst, camPos)
    if not inst or not inst.Parent then
        if data.espObj then data.espObj:Destroy() end
        TrackedInstances[inst] = nil
        return
    end
    local humanoid = data.humanoid
    if humanoid == nil or (typeof(humanoid) == "Instance" and humanoid.Parent ~= inst) then
        humanoid = not data.NonHuman and (inst:FindFirstChildOfClass("Humanoid") or inst:FindFirstChild("Humanoid")) or nil
        data.humanoid = humanoid
    end
    if humanoid and humanoid.Health <= 0 then
        if data.espObj.Container and data.espObj.Container.Visible then
            data.espObj.Container.Visible = false
        end
        return
    end
    local rootPart = data.rootPart
    if rootPart == nil or (typeof(rootPart) == "Instance" and rootPart.Parent ~= inst) then
        rootPart = GetSafeRootPart(inst)
        data.rootPart = rootPart
    end
    if rootPart then
        if not data.bodyParts then
            data.bodyParts = {}
            local head = inst:FindFirstChild("Head")
            if head and head:IsA("BasePart") then data.bodyParts[#data.bodyParts + 1] = head end
            local torso = inst:FindFirstChild("UpperTorso") or inst:FindFirstChild("Torso")
            if torso and torso:IsA("BasePart") then data.bodyParts[#data.bodyParts + 1] = torso end
            local lower = inst:FindFirstChild("LowerTorso") or inst:FindFirstChild("HumanoidRootPart")
            if lower and lower:IsA("BasePart") then data.bodyParts[#data.bodyParts + 1] = lower end
            local foot_left = inst:FindFirstChild("LeftFoot") or inst:FindFirstChild("Left Leg")
            if foot_left and foot_left:IsA("BasePart") then data.bodyParts[#data.bodyParts + 1] = foot_left end
            local foot_right = inst:FindFirstChild("RightFoot") or inst:FindFirstChild("Right Leg")
            if foot_right and foot_right:IsA("BasePart") then data.bodyParts[#data.bodyParts + 1] = foot_right end
        end
        local onscreen, pos2d, size2d = Get2DBoundingBox(inst, rootPart, humanoid, data.bodyParts)
        if onscreen and pos2d and size2d then
            local distanceStuds = (camPos - rootPart.Position).Magnitude
            local ok_esp, esp_err = pcall(UpdateESPObj, data.espObj, pos2d, size2d, data.name, distanceStuds, inst, humanoid, rootPart, resolvedStruct)
            if not ok_esp then
                log_print("[adderall ESP Update Error]: " .. tostring(esp_err))
            end
        else
            if data.espObj.Container and data.espObj.Container.Visible then
                data.espObj.Container.Visible = false
            end
        end
    else
        if data.espObj.Container and data.espObj.Container.Visible then
            data.espObj.Container.Visible = false
        end
    end
end
local RuntimeStep = LPH_JIT_MAX(WYNF_JIT_MAX(function()
    local now = tick()
    local wm_now = os.clock()
    wm_frame_count = (wm_frame_count or 0) + 1
    if not wm_last_time then wm_last_time = wm_now end
    if wm_now - wm_last_time >= 0.5 then
        wm_fps = math.floor(wm_frame_count / (wm_now - wm_last_time) + 0.5)
        wm_cpu = math.clamp(math.floor(wm_busy_accum / (wm_now - wm_last_time) * 100 + 0.5), 0, 100)
        wm_frame_count = 0
        wm_busy_accum = 0
        wm_last_time = wm_now
    end
    UpdatePanel()
    local config_refreshed = UpdateConfigCache(now)
    if config_refreshed or resolvedStruct._resolved_once ~= true then
        resolve_runtime_esp_config()
        resolvedStruct._resolved_once = true
    end
    local nameEnabled = ConfigCache.nameEnabled
    local healthEnabled = ConfigCache.healthEnabled
    local armorEnabled = ConfigCache.armorEnabled
    local boxesEnabled = ConfigCache.boxesEnabled
    local distanceEnabled = ConfigCache.distanceEnabled
    local weaponEnabled = ConfigCache.weaponEnabled
    local masterEspEnabled = ConfigCache.masterEspEnabled
    local isAnyEspEnabled = masterEspEnabled and (healthEnabled or armorEnabled or nameEnabled or distanceEnabled or weaponEnabled or boxesEnabled)
    if not isAnyEspEnabled and masterEspEnabled then
        isAnyEspEnabled = true
    end
    if masterEspEnabled then
        isAnyEspEnabled = true
    end
    if not isAnyEspEnabled then
        if espWasVisible then
            for inst, data in pairs(TrackedInstances) do
                if data.espObj and data.espObj.Container and data.espObj.Container.Visible then
                    data.espObj.Container.Visible = false
                end
            end
            espWasVisible = false
        end
        return
    end
    espWasVisible = true
    if ESPConfig.LimitFPS and ESPConfig.LimitFPS > 0 then
        if now - lastRender < (1 / ESPConfig.LimitFPS) then return end
        lastRender = now
    end
    if now - lastScan > 1 then
        lastScan = now
        pcall(ScanDirectories, isAnyEspEnabled)
        if not next(TrackedInstances) and isAnyEspEnabled then
            pcall(function()
                for _, player in ipairs(Players:GetPlayers()) do
                    if player == LocalPlayer then continue end
                    local char = player.Character
                    if not char then continue end
                    local humanoid = char:FindFirstChildOfClass("Humanoid")
                    if not humanoid or humanoid.Health <= 0 then continue end
                    if not TrackedInstances[char] then
                        local name = player.DisplayName or player.Name
                        local ok, espObj = pcall(CreateESPObj, name)
                        if ok and espObj then
                            TrackedInstances[char] = { espObj = espObj, name = name }
                        end
                    end
                end
            end)
        end
    end
    local cam = Workspace.CurrentCamera or Camera
    local camPos = cam and cam.CFrame.Position or Vector3.zero
    for inst, data in pairs(TrackedInstances) do
        update_tracked_instance(data, inst, camPos)
    end
end))
function ESP:Unload()
    for inst, data in pairs(TrackedInstances) do
        if data.espObj then
            data.espObj:Destroy()
        end
        TrackedInstances[inst] = nil
    end
    if PlayerRemovingConnection then
        PlayerRemovingConnection:Disconnect()
        PlayerRemovingConnection = nil
    end
    if InputBeganConnection then
        InputBeganConnection:Disconnect()
        InputBeganConnection = nil
    end
    if getgenv().Adderall_Loop then
        getgenv().Adderall_Loop:Disconnect()
        getgenv().Adderall_Loop = nil
    end
    if ScreenGui then
        ScreenGui:Destroy()
        ScreenGui = nil
    end
    PanelLabel = nil
    if ChamsContainer then
        ChamsContainer:Destroy()
        ChamsContainer = nil
    end
    if MeshChamsFolder then
        MeshChamsFolder:Destroy()
        MeshChamsFolder = nil
    end
    CleanupMeshChams(Workspace)
    for _, player in ipairs(BootstrapPlayers:GetPlayers()) do
        CleanupCharacterMeshChams(player.Character)
    end
    getgenv().Adderall_UI = nil
end
function ESP:Load(custom_cfg)
    self:Unload()
    local target_cfg = custom_cfg or shared["Adderall"] or config or {}
    _actualESPConfig = DeepMerge(DeepMerge(DeepCopy(DefaultESPConfig), target_cfg), build_esp_engine_view(type(target_cfg) == "table" and (target_cfg["Visuals"] or {}) or {}) or {})
    ESPConfig = createProxy(GetRootESPConfigNode, _actualESPConfig)
    EnsureRootInstances()
    CurrentRunId = HttpService:GenerateGUID(false)
    lastScan = 0
    lastRender = 0
    PlayerRemovingConnection = Players.PlayerRemoving:Connect(function(player)
        for inst, data in pairs(TrackedInstances) do
            if Players:GetPlayerFromCharacter(inst) == player then
                data.espObj:Destroy()
                TrackedInstances[inst] = nil
            end
        end
    end)
    InputBeganConnection = UserInputService.InputBegan:Connect(function(input, gpe)
        if not gpe and ESPConfig.Keybind and ESPConfig.Keybind.Enabled and input.KeyCode == ESPConfig.Keybind.Key then
            local target = GetRootESPConfigNode()
            local newState = false
            if target then
                target['Enabled'] = not target['Enabled']
                newState = target['Enabled']
            else
                _actualESPConfig.Enabled = not _actualESPConfig.Enabled
                newState = _actualESPConfig.Enabled
            end
            if type(_actualESPConfig.Name) == "table" then _actualESPConfig.Name.Enabled = newState end
            if type(_actualESPConfig.Names) == "table" then _actualESPConfig.Names.Enabled = newState end
            if type(_actualESPConfig.Health) == "table" then _actualESPConfig.Health.Enabled = newState end
            if type(_actualESPConfig.Armor) == "table" then _actualESPConfig.Armor.Enabled = newState end
        end
    end)
    getgenv().Adderall_Loop = RunService.RenderStepped:Connect(function()
        local wm_step_start = os.clock()
        local ok, err = pcall(RuntimeStep)
        if not ok then
            log_print("[adderall ESP RuntimeStep Error]: " .. tostring(err))
        end
        wm_busy_accum = wm_busy_accum + (os.clock() - wm_step_start)
    end)
    track_connection(RunService.Stepped:Connect(function()
        local wm_step_start = os.clock()
        local char = local_player.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then apply_velocity_fly(hum) end
            local held_tool = char:FindFirstChildOfClass("Tool")
            if held_tool then apply_infinite_ammo(held_tool) end
        end
        wm_busy_accum = wm_busy_accum + (os.clock() - wm_step_start)
    end))
    pcall(ScanDirectories)
    return self
end
function ESP:GetConfig()
    return ESPConfig
end
return ESP
end)()
local avatar_changer = (function()
    local copy_classes = {
        Shirt = true,
        Pants = true,
        ShirtGraphic = true,
        Accessory = true,
        Hat = true,
        BodyColors = true,
        CharacterMesh = true,
    }
    local body_size_presets = { Skinny = 0.5, Normal = 1, Fat = 1.25 }
    local body_scale_map = {
        BodyTypeScale = "BodyTypeScale",
        DepthScale = "BodyDepthScale",
        HeadScale = "HeadScale",
        HeightScale = "BodyHeightScale",
        ProportionScale = "BodyProportionScale",
        WidthScale = "BodyWidthScale",
    }
    local user_id_cache = {}
    local description_cache = {}
    local source_cache = {}
    local headless_cleanup = setmetatable({}, { __mode = "k" })
    local applied_clones = setmetatable({}, { __mode = "k" })
    local korblox_conns = {}
    local applied_signature = nil
    local applied_cosmetics = nil
    local running = true
    local function get_settings()
        local char_cfg = config["Character"] or {}
        return char_cfg["Avatar Changer"] or {}, char_cfg
    end
    local function resolve_user_id(raw)
        if type(raw) == "number" then
            return raw > 0 and raw or nil
        end
        if type(raw) ~= "string" then
            return nil
        end
        local num = tonumber(raw)
        if num and num > 0 then
            return num
        end
        if raw == "" then
            return nil
        end
        local name = raw:lower()
        if user_id_cache[name] then
            return user_id_cache[name]
        end
        local ok, id = pcall(function()
            return players:GetUserIdFromNameAsync(raw)
        end)
        if ok and type(id) == "number" and id > 0 then
            user_id_cache[name] = id
            return id
        end
        return nil
    end
    local function get_description(user_id)
        if description_cache[user_id] then
            return description_cache[user_id]
        end
        local ok, description = pcall(function()
            return players:GetHumanoidDescriptionFromUserIdAsync(user_id)
        end)
        if ok and description then
            description_cache[user_id] = description
            return description
        end
        return nil
    end
    local function build_options(settings)
        local mode = settings["Mode"] or "Full"
        if mode ~= "Full" and mode ~= "Character" and mode ~= "Animations" and mode ~= "Emotes" then
            mode = "Full"
        end
        local body_type = settings["Body Type"] or "Normal"
        if not body_size_presets[body_type] then
            body_type = "Normal"
        end
        return {
            body = mode == "Full" or mode == "Character",
            animations = mode == "Full" or mode == "Animations" or mode == "Emotes",
            body_type = body_type,
        }
    end
    local function prepare_description(description, options)
        pcall(function()
            description.UseAvatarSettings = false
        end)
        local size = body_size_presets[options.body_type]
        description.WidthScale = size
        description.DepthScale = size
        description.HeightScale = 1
        description.HeadScale = 1
    end
    local function get_source(user_id, rig_type, options)
        local need_model = options.body or options.animations
        local key = user_id .. ":" .. tostring(rig_type) .. ":" .. options.body_type
        local cached = source_cache[key]
        if cached and (cached.source_model or not need_model) then
            return cached.description, cached.source_model
        end
        local description = cached and cached.description
        if not description then
            local base = get_description(user_id)
            if not base then
                return nil, nil
            end
            description = base:Clone()
            if options.body then
                prepare_description(description, options)
            end
            cached = { description = description }
            source_cache[key] = cached
        end
        local source_model = cached.source_model
        if need_model and not source_model then
            local ok, model = pcall(function()
                return players:CreateHumanoidModelFromDescriptionAsync(description, rig_type)
            end)
            if ok and model then
                source_model = model
                cached.source_model = source_model
            end
        end
        return description, source_model
    end
    local function sync_attachments(local_part, source_part, old_size)
        local ratio = Vector3.new(
            local_part.Size.X / math.max(old_size.X, 0.000001),
            local_part.Size.Y / math.max(old_size.Y, 0.000001),
            local_part.Size.Z / math.max(old_size.Z, 0.000001)
        )
        for _, child in ipairs(local_part:GetChildren()) do
            if child:IsA("Attachment") and not child:IsA("Bone") then
                local source_attachment = source_part:FindFirstChild(child.Name)
                if source_attachment and source_attachment:IsA("Attachment") then
                    child.CFrame = CFrame.new(
                        source_attachment.CFrame.Position.X * ratio.X,
                        source_attachment.CFrame.Position.Y * ratio.Y,
                        source_attachment.CFrame.Position.Z * ratio.Z
                    ) * (source_attachment.CFrame - source_attachment.CFrame.Position)
                end
            end
        end
    end
    local function copy_scaling_metadata(local_obj, source_obj)
        for _, name in ipairs({ "OriginalSize", "OriginalPosition", "AvatarPartScaleType" }) do
            local src = source_obj:FindFirstChild(name)
            local dst = local_obj:FindFirstChild(name)
            if src then
                local clone = src:Clone()
                if dst then dst:Destroy() end
                clone.Parent = local_obj
            end
        end
    end
    local function relink_joints(character, old_part, new_part)
        for _, joint in ipairs(character:GetDescendants()) do
            if joint:IsA("Motor6D") or joint:IsA("Weld") then
                if joint.Part0 == old_part then
                    joint.Part0 = new_part
                end
                if joint.Part1 == old_part then
                    joint.Part1 = new_part
                end
            elseif joint:IsA("WeldConstraint") then
                if joint.Part0 == old_part then
                    joint.Part0 = new_part
                elseif joint.Part1 == old_part then
                    joint.Part1 = new_part
                end
            end
        end
    end
    local function swap_part(character, local_part, source_part)
        if local_part.Name == "HumanoidRootPart" or local_part == character.PrimaryPart then
            return local_part
        end
        local ok, new_part = pcall(function()
            return source_part:Clone()
        end)
        if not ok or not new_part then
            return local_part
        end
        new_part.Name = local_part.Name
        new_part.Anchored = false
        new_part.CFrame = local_part.CFrame
        pcall(function()
            new_part.CanCollide = local_part.CanCollide
            new_part.CanTouch = local_part.CanTouch
            new_part.CanQuery = local_part.CanQuery
            new_part.Massless = local_part.Massless
            new_part.Transparency = local_part.Transparency
        end)
        for _, child in ipairs(new_part:GetChildren()) do
            if
                child:IsA("JointInstance")
                or child:IsA("WeldConstraint")
                or (child:IsA("Attachment") and not child:IsA("Bone"))
            then
                child:Destroy()
            end
        end
        new_part.Parent = character
        for _, child in ipairs(local_part:GetChildren()) do
            if child:IsA("Attachment") and not child:IsA("Bone") then
                child.Parent = new_part
            elseif
                not (
                    child:IsA("Attachment")
                    or child:IsA("JointInstance")
                    or child:IsA("WeldConstraint")
                    or child:IsA("SpecialMesh")
                    or child:IsA("Decal")
                    or child:IsA("Texture")
                    or child:IsA("SurfaceAppearance")
                    or child:IsA("WrapTarget")
                    or child.Name == "OriginalSize"
                    or child.Name == "AvatarPartScaleType"
                )
            then
                pcall(function()
                    child.Parent = new_part
                end)
            end
        end
        relink_joints(character, local_part, new_part)
        pcall(function()
            local_part:Destroy()
        end)
        return new_part
    end
    local function copy_surface_layers(local_part, source_part)
        for _, child in ipairs(local_part:GetChildren()) do
            if
                child:IsA("SurfaceAppearance")
                or child:IsA("WrapTarget")
                or child:IsA("Bone")
                or child:IsA("FaceControls")
                or child:IsA("Decal")
                or child:IsA("Texture")
            then
                child:Destroy()
            end
        end
        for _, child in ipairs(source_part:GetChildren()) do
            if
                child:IsA("SurfaceAppearance")
                or child:IsA("WrapTarget")
                or child:IsA("FaceControls")
                or child:IsA("Decal")
                or child:IsA("Texture")
            then
                pcall(function()
                    child:Clone().Parent = local_part
                end)
            end
        end
    end
    local function copy_part_geometry(character, local_part, source_part)
        local old_size = local_part.Size
        local source_is_mesh = source_part:IsA("MeshPart")
        if source_is_mesh ~= local_part:IsA("MeshPart") then
            local_part = swap_part(character, local_part, source_part)
        elseif source_is_mesh and not pcall(function()
            local_part:ApplyMesh(source_part)
        end) then
            local_part = swap_part(character, local_part, source_part)
        end
        local source_mesh = source_part:FindFirstChildOfClass("SpecialMesh")
        local local_mesh = local_part:FindFirstChildOfClass("SpecialMesh")
        if local_mesh then
            local_mesh:Destroy()
        end
        if source_mesh then
            source_mesh:Clone().Parent = local_part
        end
        copy_surface_layers(local_part, source_part)
        local_part.Size = source_part.Size
        local_part.Color = source_part.Color
        local_part.Material = source_part.Material
        if source_is_mesh then
            pcall(function()
                local_part.TextureID = source_part.TextureID
            end)
        end
        copy_scaling_metadata(local_part, source_part)
        sync_attachments(local_part, source_part, old_size)
        return local_part
    end
    local function copy_body(character, source_model)
        for _, local_part in ipairs(character:GetChildren()) do
            if local_part:IsA("BasePart") and local_part.Name ~= "HumanoidRootPart" then
                local source_part = source_model:FindFirstChild(local_part.Name)
                if source_part and source_part:IsA("BasePart") then
                    copy_part_geometry(character, local_part, source_part)
                end
            end
        end
    end
    local function clear_copy_classes(character)
        for _, child in ipairs(character:GetChildren()) do
            if copy_classes[child.ClassName] then
                pcall(function()
                    child:Destroy()
                end)
            end
        end
    end
    local function retarget_weld(weld, character)
        local part0 = weld.Part0
        if part0 and not part0:IsDescendantOf(character) then
            local local_part = character:FindFirstChild(part0.Name)
            if local_part and local_part:IsA("BasePart") then
                weld.Part0 = local_part
            end
        end
        local part1 = weld.Part1
        if part1 and not part1:IsDescendantOf(character) then
            local local_part = character:FindFirstChild(part1.Name)
            if local_part and local_part:IsA("BasePart") then
                weld.Part1 = local_part
            end
        end
    end
    local function fit_accessories(character, source_model, accessories)
        for _, entry in ipairs(accessories) do
            local handle = entry.clone:FindFirstChild("Handle")
            local source_handle = entry.source:FindFirstChild("Handle")
            if handle and source_handle and not source_handle:FindFirstChildOfClass("WrapLayer") then
                local source_weld = source_handle:FindFirstChild("AccessoryWeld")
                local source_body = source_weld and source_weld.Part0
                local body = source_body and source_body.Parent == source_model and character:FindFirstChild(source_body.Name)
                if body and body:IsA("BasePart") then
                    local base_size, size = source_body.Size, body.Size
                    local ratio = Vector3.new(
                        size.X / math.max(base_size.X, 0.000001),
                        size.Y / math.max(base_size.Y, 0.000001),
                        size.Z / math.max(base_size.Z, 0.000001)
                    )
                    handle.Size = source_handle.Size * ratio
                    local mesh = handle:FindFirstChildOfClass("SpecialMesh")
                    local source_mesh = source_handle:FindFirstChildOfClass("SpecialMesh")
                    if mesh and source_mesh then
                        mesh.Scale = source_mesh.Scale * ratio
                        mesh.Offset = source_mesh.Offset * ratio
                    end
                    local weld = handle:FindFirstChild("AccessoryWeld")
                    if weld and weld:IsA("Weld") then
                        weld.Part0, weld.Part1 = body, handle
                        handle.CFrame = body.CFrame * source_weld.C0 * source_weld.C1:Inverse()
                    end
                end
            end
        end
    end
    local function fake_headless(character)
        if not character then
            return
        end
        if headless_cleanup[character] then
            headless_cleanup[character](true)
        end
        local head = character:FindFirstChild("Head")
        if not head then
            return
        end
        local face = head:FindFirstChild("face") or head:FindFirstChild("Face")
        if face then
            face.Parent = nil
        end
        local mesh = head:FindFirstChildOfClass("SpecialMesh")
        if mesh then
            mesh.Parent = nil
        end
        local function enforce()
            if head.Parent and head.Transparency ~= 1 then
                head.Transparency = 1
                head.LocalTransparencyModifier = 1
            end
        end
        enforce()
        local conn
        conn = run_service.RenderStepped:Connect(enforce)
        table.insert(korblox_conns, conn)
        headless_cleanup[character] = function(restore)
            if conn then conn:Disconnect() end
            headless_cleanup[character] = nil
            if not restore then
                return
            end
            if head.Parent then
                head.Transparency = 0
                head.LocalTransparencyModifier = 0
                if face and not (head:FindFirstChild("face") or head:FindFirstChild("Face")) then
                    face.Parent = head
                end
                if mesh and not head:FindFirstChildOfClass("SpecialMesh") then
                    mesh.Parent = head
                end
            end
        end
    end
    local function fake_korblox(character)
        if not character then
            return
        end
        local existing = character:FindFirstChild("AvatarKorbloxParts")
        if existing then
            existing:Destroy()
        end
        local right_upper = character:FindFirstChild("RightUpperLeg")
        local right_lower = character:FindFirstChild("RightLowerLeg")
        local right_foot = character:FindFirstChild("RightFoot")
        local folder = Instance.new("Folder")
        folder.Name = "AvatarKorbloxParts"
        folder.Parent = character
        local function create_mesh_part(parent)
            local part = Instance.new("Part")
            part.Size = Vector3.new(1, 1, 1)
            part.Transparency = 0
            part.CanCollide = false
            part.CanQuery = false
            part.CanTouch = false
            part.CastShadow = false
            part.Anchored = false
            part.Massless = true
            part.CFrame = parent.CFrame
            part.Parent = folder
            local mesh = Instance.new("SpecialMesh")
            mesh.MeshType = Enum.MeshType.FileMesh
            mesh.MeshId = "http://www.roblox.com/asset/?id=902942096"
            mesh.TextureId = "http://www.roblox.com/asset/?id=902843398"
            mesh.Scale = Vector3.new(0.6, 1.13, 0.6)
            mesh.Offset = Vector3.new(0, 0.25, 0)
            mesh.Parent = part
            local weld = Instance.new("WeldConstraint")
            weld.Part0 = parent
            weld.Part1 = part
            weld.Parent = part
            table.insert(korblox_conns, part.Destroying:Connect(function() end))
        end
        if right_upper then
            right_upper.Transparency = 1
            create_mesh_part(right_upper)
        end
        if right_lower then
            right_lower.Transparency = 1
        end
        if right_foot then
            right_foot.Transparency = 1
        end
    end
    local function remove_korblox(character)
        local folder = character and character:FindFirstChild("AvatarKorbloxParts")
        if folder then
            folder:Destroy()
        end
        if character then
            for _, name in ipairs({ "RightUpperLeg", "RightLowerLeg", "RightFoot" }) do
                local part = character:FindFirstChild(name)
                if part then
                    part.Transparency = 0
                end
            end
        end
    end
    local function apply_fake_cosmetics(character)
        if not character then
            return
        end
        local _, char_cfg = get_settings()
        local headless_enabled = char_cfg["Headless"] == true
        local korblox_enabled = char_cfg["Korblox"] == true
        task.spawn(function()
            if local_player.Character ~= character or not character.Parent then
                return
            end
            local current_cfg = config["Character"]
            if not (current_cfg and current_cfg["Headless"]) and headless_cleanup[character] then
                headless_cleanup[character](true)
            end
            if not (current_cfg and current_cfg["Korblox"]) then
                remove_korblox(character)
            end
            if headless_enabled and current_cfg and current_cfg["Headless"] then
                local ok, head = pcall(function()
                    return character:WaitForChild("Head", 5)
                end)
                if ok and head and local_player.Character == character and character.Parent then
                    task.wait(0.05)
                    if config["Character"] and config["Character"]["Headless"] then
                        fake_headless(character)
                    end
                end
            end
            if korblox_enabled and current_cfg and current_cfg["Korblox"] then
                pcall(function()
                    character:WaitForChild("RightUpperLeg", 5)
                    character:WaitForChild("RightLowerLeg", 5)
                    character:WaitForChild("RightFoot", 5)
                end)
                task.wait(0.05)
                if config["Character"] and config["Character"]["Korblox"] then
                    fake_korblox(character)
                end
            end
        end)
    end
    local function config_signature()
        local cfg = config["Character"]
        if type(cfg) ~= "table" then
            return "", ""
        end
        local spoofer = type(cfg["Avatar Changer"]) == "table" and cfg["Avatar Changer"] or {}
        return table.concat({
            tostring(spoofer["Enabled"]),
            tostring(spoofer["Target"]),
            tostring(spoofer["Mode"]),
            tostring(spoofer["Body Type"]),
        }, "|"),
            tostring(cfg["Headless"]) .. "|" .. tostring(cfg["Korblox"])
    end
    local function apply_appearance(character, settings, options)
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if not humanoid or not character.Parent or local_player.Character ~= character then
            return false
        end
        local user_id = resolve_user_id(settings["Target"])
        if not user_id then
            return false
        end
        local description, source_model = get_source(user_id, humanoid.RigType, options)
        if not description then
            return false
        end
        if options.body then
            if not source_model then
                return false
            end
            local source_humanoid = source_model:FindFirstChildOfClass("Humanoid")
            if not source_humanoid or source_humanoid.RigType ~= humanoid.RigType then
                return false
            end
            pcall(function()
                for key, name in pairs(body_scale_map) do
                    local value = humanoid:FindFirstChild(name)
                    if value and value:IsA("NumberValue") then
                        value.Value = description[key]
                    end
                end
            end)
            local saved_neck, saved_scaling = humanoid.RequiresNeck, humanoid.AutomaticScalingEnabled
            humanoid.RequiresNeck = false
            humanoid.AutomaticScalingEnabled = false
            copy_body(character, source_model)
            clear_copy_classes(character)
            local clones = {}
            for _, child in ipairs(source_model:GetChildren()) do
                if copy_classes[child.ClassName] then
                    local clone = child:Clone()
                    clone.Name = clone.Name .. "_AvatarClone"
                    clone.Parent = character
                    clones[#clones + 1] = { clone = clone, source = child }
                    for _, joint in ipairs(clone:GetDescendants()) do
                        if joint:IsA("JointInstance") or joint:IsA("WeldConstraint") then
                            retarget_weld(joint, character)
                        end
                    end
                end
            end
            applied_clones[character] = clones
            humanoid.AutomaticScalingEnabled = saved_scaling
            humanoid.RequiresNeck = saved_neck
            fit_accessories(character, source_model, clones)
            humanoid.HipHeight = source_humanoid.HipHeight
            if headless_cleanup[character] then
                headless_cleanup[character](false)
                if config["Character"] and config["Character"]["Headless"] then
                    fake_headless(character)
                end
            end
            if character:FindFirstChild("AvatarKorbloxParts") and config["Character"] and config["Character"]["Korblox"] then
                fake_korblox(character)
            end
        elseif options.animations and source_model then
            local animate = character:FindFirstChild("Animate")
            local source_animate = source_model:FindFirstChild("Animate")
            if animate and source_animate then
                for _, child in ipairs(source_animate:GetChildren()) do
                    local local_state = animate:FindFirstChild(child.Name)
                    if local_state then
                        for _, anim in ipairs(local_state:GetDescendants()) do
                            if anim:IsA("Animation") then
                                anim:Destroy()
                            end
                        end
                        for _, anim in ipairs(child:IsA("Animation") and { child } or child:GetDescendants()) do
                            if anim:IsA("Animation") then
                                anim:Clone().Parent = local_state
                            end
                        end
                    end
                end
            end
        end
        return true
    end
    local function apply(character)
        applied_signature, applied_cosmetics = config_signature()
        local settings, _ = get_settings()
        local mode = settings["Mode"] or "Full"
        local applied_ok = false
        if settings["Enabled"] == true then
            local options = build_options(settings)
            applied_ok = pcall(apply_appearance, character, settings, options)
        end
        if not applied_ok or not settings["Enabled"] or (mode ~= "Full" and mode ~= "Character") then
            apply_fake_cosmetics(character)
        end
    end
    local function remove_clones(character)
        local clones = applied_clones[character]
        if not clones then
            return
        end
        for _, entry in ipairs(clones) do
            if entry.clone and entry.clone.Parent then
                pcall(function()
                    entry.clone:Destroy()
                end)
            end
        end
        applied_clones[character] = nil
    end
    local function unload()
        running = false
        local character = local_player.Character
        for _, conn in ipairs(korblox_conns) do
            pcall(function()
                conn:Disconnect()
            end)
        end
        table.clear(korblox_conns)
        for cached in pairs(source_cache) do
            source_cache[cached] = nil
        end
        for _, cached in pairs({}) do end
        for key, cached in next, source_cache do
            source_cache[key] = nil
            if cached.source_model then
                pcall(function()
                    cached.source_model:Destroy()
                end)
            end
        end
        if not character then
            return
        end
        if headless_cleanup[character] then
            headless_cleanup[character](true)
        end
        remove_korblox(character)
        remove_clones(character)
    end
    local function start()
        task.spawn(function()
            while not local_player.Character do
                task.wait(0.25)
            end
            pcall(apply, local_player.Character)
        end)
        track_connection(local_player.CharacterAdded:Connect(function(character)
            task.wait(0.5)
            pcall(apply, character)
        end))
        track_connection(local_player.CharacterRemoving:Connect(function(character)
            if headless_cleanup[character] then
                headless_cleanup[character]()
            end
        end))
        while running do
            task.wait(0.5)
            local signature, cosmetics = config_signature()
            if signature ~= applied_signature then
                local character = local_player.Character
                if character then
                    remove_clones(character)
                    if headless_cleanup[character] then
                        headless_cleanup[character](true)
                    end
                    remove_korblox(character)
                    task.spawn(function()
                        pcall(apply, character)
                    end)
                end
            elseif cosmetics ~= applied_cosmetics then
                applied_cosmetics = cosmetics
                if local_player.Character then
                    apply_fake_cosmetics(local_player.Character)
                end
            end
        end
    end
    return {
        apply = apply,
        unload = unload,
        fake_headless = fake_headless,
        fake_korblox = fake_korblox,
    }
end)()
;(function()
Pcall = pcall
Type = type
Typeof = typeof
Tonumber = tonumber
Tostring = tostring
Pairs = pairs
Ipairs = ipairs
Next = next
InstanceNew = Instance.new
Vector3New = Vector3.new
Vector3Zero = Vector3.zero
CFrameNew = CFrame.new
CFrameAngles = CFrame.Angles
Color3FromRGB = Color3.fromRGB
Rad = math.rad
Pi = math.pi
MathRandom = math.random
Min = math.min
Max = math.max
Abs = math.abs
Huge = math.huge
Tick = os.clock
Clock = os.clock
StringFormat = string.format
StringGmatch = string.gmatch
TableConcat = table.concat
TableInsert = table.insert
TableFind = table.find
TableSort = table.sort
TableClone = table.clone
Wait = task.wait
Spawn = task.spawn
Delay = task.delay
Defer = task.defer
local function TrySetmetatable(Table, Metatable)
    local Ok, Result = pcall(setmetatable, Table, Metatable)
    if Ok then
        return Result
    end
    return Table
end
local function WeakKeys()
    return setmetatable({}, { __mode = "k" })
end
RunService = run_service
Workspace = workspace
Players = players
ReplicatedStorage = replicated_storage
HttpService = http_service
Debris = debris
KeyframeSequenceProvider = game:GetService("KeyframeSequenceProvider")
AnimationPriorityAction4 = Enum.AnimationPriority.Action4
Self = local_player
local Config = {}
Config.Values = config
Config.Changed = Instance.new("BindableEvent")
local Game = {}
function Game:Is(Name)
    local n = tostring(Name or ""):lower()
    if n == "da hood" then
        return game_support.is("da hood") or game_support.is("das hood") or game_support.is("der hood") or game_support.is("des hood") or (not game_support.uses("hoodcustoms") and not game_support.uses("voidfalls"))
    end
    return game_support.is(n)
end
function Game:Uses(Name)
    return game_support.uses(tostring(Name):lower())
end
local World = {
    Parents = { GunBeam = replicated_storage, SkinAssets = replicated_storage, Ignored = workspace, Bush = workspace },
    Cache = {},
}
function World:Get(Name)
    local Cached = World.Cache[Name]
    if Cached and Cached.Parent then
        return Cached
    end
    local Parent = World.Parents[Name]
    if not Parent then
        return nil
    end
    Cached = Parent:FindFirstChild(Name)
    World.Cache[Name] = Cached
    return Cached
end
local HoodCustoms = {
    KnifeTrails = {
        None = ColorSequence.new(Color3FromRGB(255, 255, 255)),
        Beta = ColorSequence.new(Color3FromRGB(255, 102, 204)),
        Fishbone = ColorSequence.new(Color3FromRGB(170, 0, 0)),
        Nightblade = ColorSequence.new(Color3FromRGB(85, 85, 255)),
    },
}
local skinchanger_cleanups = {}
local Runtime = { Alive = true }
function Runtime:Connect(Tag, Event, Function)
    local Connection = Event:Connect(Function)
    table.insert(script_connections, Connection)
    return Connection
end
function Runtime:Own(Table)
    return Table
end
function Runtime:Spawn(Tag, Function)
    return task.spawn(Function)
end
function Runtime:Track(Thing)
    if type(Thing) == "function" then
        table.insert(skinchanger_cleanups, Thing)
    elseif Thing and Thing.Disconnect then
        table.insert(script_connections, Thing)
    end
end
function Runtime:Report(Tag, Message)
end
setmetatable(applied_skins, { __mode = "k" })
setmetatable(knife_data, { __mode = "k" })
local tool_registry = setmetatable({}, { __mode = "k" })
local skin_data_url = "https://raw.githubusercontent.com/rdeeek/development/refs/heads/main/skinmodules.lua"
local skin_data_retry_at = 0
local source_mesh_cache = {}
local shoot_sound_cache = {}
local function refresh_skin_containers()
    local old_modules, old_assets = skin_modules, skin_assets
    if not skin_assets or not skin_assets.Parent then
        skin_assets = replicated_storage:FindFirstChild("SkinAssets")
    end
    if not skin_modules or not skin_modules.Parent then
        skin_modules = replicated_storage:FindFirstChild("SkinModules")
    end
    if not skin_modules and skin_assets then
        skin_modules = skin_assets:FindFirstChild("SkinModules")
    end
    if skin_modules ~= old_modules or skin_assets ~= old_assets then
        table.clear(source_mesh_cache)
        table.clear(shoot_sound_cache)
    end
    return skin_modules, skin_assets
end
refresh_skin_containers()
local is_da_hood_place = is_real_da_hood() or game_support.is("da hood") or replicated_storage:FindFirstChild("SkinAssets") ~= nil or replicated_storage:FindFirstChild("SkinModules") ~= nil or true
local function is_knife_skin(name)
    if not name or type(name) ~= "string" then return false end
    local n = name:lower():gsub(" ", "")
    return n == "goldenagetanto" or n == "gpo-knife" or n == "gpo-knifeprestige" or n == "heaven"
        or n == "lovekukri" or n == "purpledagger" or n == "bluedagger" or n == "greendagger" or n == "reddagger"
end
local function clean_knife(tool)
    local data = knife_data[tool]
    if data then
        if data.track then
            data.track:Stop()
            data.track:Destroy()
            data.track = nil
        end
        if data.welds then
            for _, w in next, data.welds do
                if w then w:Destroy() end
            end
        end
        if data.sounds then
            for _, s in next, data.sounds do
                if s and s.Parent then s:Destroy() end
            end
        end
    end
    local mesh = tool:FindFirstChild("Default")
    if mesh then
        for _, v in next, mesh:GetChildren() do
            if v.Name == "Handle.R" or v:IsA("Model") or (v:IsA("BasePart") and v.Name ~= "Default") then
                v:Destroy()
            end
        end
        mesh.Transparency = 0
    end
    knife_data[tool] = nil
end
local function apply_knife(character, tool, skin_name)
    refresh_skin_containers()
    if not is_knife_skin(skin_name) then return end
    if tool.Parent ~= character then return end
    local humanoid = character:FindFirstChild("Humanoid")
    local rhand = character:FindFirstChild("RightHand")
    if not humanoid or not rhand then return end
    local existing = knife_data[tool]
    if existing and existing.welds and #existing.welds > 0 then
        local handle_r = tool:FindFirstChild("Default") and tool:FindFirstChild("Default"):FindFirstChild("Handle.R")
        if handle_r and handle_r.Parent then
            local m6d = handle_r:FindFirstChildOfClass("Motor6D")
            if m6d then
                m6d.Part0 = rhand
            end
            local animator = humanoid:FindFirstChildOfClass("Animator")
            if animator then
                local n = skin_name:lower():gsub(" ", "")
                local anim_id, snd_id
                if n == "goldenagetanto" then
                    anim_id = "rbxassetid://13473404819"
                    snd_id = "rbxassetid://5917819099"
                elseif n == "gpo-knife" or n == "gpo-knifeprestige" then
                    anim_id = "rbxassetid://14014278925"
                    snd_id = "rbxassetid://4604390759"
                elseif n == "heaven" then
                    anim_id = "rbxassetid://14500266726"
                    snd_id = "rbxassetid://14489860007"
                elseif n == "purpledagger" then
                    anim_id = "rbxassetid://17824999722"
                    snd_id = "rbxassetid://17822743153"
                elseif n == "bluedagger" then
                    anim_id = "rbxassetid://17824995184"
                    snd_id = "rbxassetid://17822737046"
                elseif n == "greendagger" then
                    anim_id = "rbxassetid://17825004320"
                    snd_id = "rbxassetid://17822741762"
                elseif n == "reddagger" then
                    anim_id = "rbxassetid://17825008844"
                    snd_id = "rbxassetid://17822952417"
                end
                if anim_id then
                    if existing.track then
                        existing.track:Stop()
                        existing.track:Destroy()
                        existing.track = nil
                    end
                    local anim = Instance.new("Animation")
                    anim.AnimationId = anim_id
                    local track = animator:LoadAnimation(anim)
                    track.Looped = false
                    track:Play()
                    existing.track = track
                    anim:Destroy()
                    track.Ended:Once(function()
                        if existing.track == track then existing.track = nil end
                        track:Destroy()
                    end)
                end
                if snd_id then
                    local snd = Instance.new("Sound")
                    snd.SoundId = snd_id
                    snd.Parent = workspace
                    snd:Play()
                    table.insert(existing.sounds, snd)
                    snd.Ended:Connect(function()
                        snd:Destroy()
                    end)
                end
            end
            return
        end
    end
    clean_knife(tool)
    knife_data[tool] = { track = nil, welds = {}, sounds = {} }
    local data = knife_data[tool]
    local mesh = tool:FindFirstChild("Default")
    if not mesh then return end
    mesh.Transparency = 1
    local knives = (skin_modules and skin_modules:FindFirstChild("Knives")) or (skin_assets and (skin_assets:FindFirstChild("KnifeMeshes") or skin_assets:FindFirstChild("Knives")))
    if not knives then return end
    local skinmodel = knives:FindFirstChild(skin_name)
    if not skinmodel then return end
    local clone = skinmodel:Clone()
    clone.Name = skin_name
    local handr = Instance.new("Part")
    handr.Name = "Handle.R"
    handr.Transparency = 1
    handr.CanCollide = false
    handr.Anchored = false
    handr.Size = Vector3.new(0.001, 0.001, 0.001)
    handr.Massless = true
    handr.Parent = mesh
    local m6d = Instance.new("Motor6D")
    m6d.Name = "Handle.R"
    m6d.Part0 = rhand
    m6d.Part1 = handr
    m6d.Parent = handr
    local offset, anim_id, snd_id
    local n = skin_name:lower():gsub(" ", "")
    if n == "goldenagetanto" then
        offset = CFrame.new(0, -0.20, -1.2) * CFrame.Angles(math.rad(90), math.rad(263.7), math.rad(180))
        anim_id = "rbxassetid://13473404819"
        snd_id = "rbxassetid://5917819099"
    elseif n == "gpo-knife" or n == "gpo-knifeprestige" then
        offset = CFrame.new(0, -0.32, -1.07) * CFrame.Angles(math.rad(90), math.rad(-97.4), math.rad(90))
        anim_id = "rbxassetid://14014278925"
        snd_id = "rbxassetid://4604390759"
    elseif n == "heaven" then
        offset = CFrame.new(-0.02, -0.82, 0.20) * CFrame.Angles(math.rad(64.42), math.rad(3.79), math.rad(0))
        anim_id = "rbxassetid://14500266726"
        snd_id = "rbxassetid://14489860007"
    elseif n == "lovekukri" then
        offset = CFrame.new(-0.14, 0.14, -1.62) * CFrame.Angles(math.rad(-90), math.rad(180), math.rad(-4.97))
    elseif n == "purpledagger" then
        offset = CFrame.new(-0.13, -0.24, -1.80) * CFrame.Angles(math.rad(89.05), math.rad(96.63), math.rad(180))
        anim_id = "rbxassetid://17824999722"
        snd_id = "rbxassetid://17822743153"
    elseif n == "bluedagger" then
        offset = CFrame.new(-0.13, -0.24, -1.80) * CFrame.Angles(math.rad(89.05), math.rad(96.63), math.rad(180))
        anim_id = "rbxassetid://17824995184"
        snd_id = "rbxassetid://17822737046"
    elseif n == "greendagger" then
        offset = CFrame.new(-0.13, -0.24, -1.07) * CFrame.Angles(math.rad(89.05), math.rad(96.63), math.rad(180))
        anim_id = "rbxassetid://17825004320"
        snd_id = "rbxassetid://17822741762"
    elseif n == "reddagger" then
        offset = CFrame.new(-0.13, -0.24, -1.07) * CFrame.Angles(math.rad(89.05), math.rad(96.63), math.rad(180))
        anim_id = "rbxassetid://17825008844"
        snd_id = "rbxassetid://17822952417"
    end
    if not offset then return end
    if clone:IsA("Model") then
        if not clone.PrimaryPart then
            for _, c in next, clone:GetChildren() do
                if c:IsA("BasePart") then
                    clone.PrimaryPart = c
                    break
                end
            end
        end
        if clone.PrimaryPart then
            for _, p in next, clone:GetDescendants() do
                if p:IsA("BasePart") then
                    p.CanCollide = false
                    p.Massless = true
                    p.Anchored = false
                    local w = Instance.new("Weld")
                    w.Part0 = handr
                    w.Part1 = p
                    w.C0 = offset
                    w.C1 = p.CFrame:ToObjectSpace(clone.PrimaryPart.CFrame)
                    w.Parent = p
                    table.insert(data.welds, w)
                end
            end
        end
        clone.Parent = mesh
    elseif clone:IsA("BasePart") then
        clone.CanCollide = false
        clone.Massless = true
        clone.Anchored = false
        clone.Parent = mesh
        local w = Instance.new("Weld")
        w.Part0 = handr
        w.Part1 = clone
        w.C0 = offset
        w.Parent = clone
        table.insert(data.welds, w)
    end
    local animator = humanoid:FindFirstChildOfClass("Animator")
    if not animator then
        animator = Instance.new("Animator")
        animator.Parent = humanoid
    end
    if anim_id then
        local anim = Instance.new("Animation")
        anim.AnimationId = anim_id
        local track = animator:LoadAnimation(anim)
        track.Looped = false
        track:Play()
        data.track = track
        anim:Destroy()
        track.Ended:Once(function()
            if data.track == track then
                data.track = nil
            end
            track:Destroy()
        end)
    end
    if snd_id then
        local snd = Instance.new("Sound")
        snd.SoundId = snd_id
        snd.Parent = workspace
        snd:Play()
        table.insert(data.sounds, snd)
        snd.Ended:Connect(function()
            snd:Destroy()
        end)
    end
end
local function evaluate_skin_code(code, container)
    if type(code) ~= "string" or #code < 10 then return nil end
    if type(loadstring) ~= "function" then return nil end
    local fn = loadstring(code)
    if not fn then return nil end
    pcall(function()
        local fallback_proxy
        fallback_proxy = setmetatable({}, {
            __index = function() return fallback_proxy end,
            __tostring = function() return "" end
        })
        local target = container or fallback_proxy
        local base = (type(getfenv) == "function" and getfenv(fn)) or _G or {}
        local env = setmetatable({ script = target }, { __index = base })
        if type(setfenv) == "function" then
            setfenv(fn, env)
        end
    end)
    local ok, result = pcall(fn)
    if ok and type(result) == "table" then
        return result
    end
    return nil
end
local function collect_skin_paths(paths)
    if type(listfiles) ~= "function" then return end
    local function scan(root, depth)
        if depth < 0 then return end
        local ok, entries = pcall(listfiles, root)
        if not ok or type(entries) ~= "table" then return end
        for _, entry in ipairs(entries) do
            local text = tostring(entry)
            local lower = text:lower()
            if lower:find("skinmodule") then
                table.insert(paths, text)
            elseif depth > 0 and type(isfolder) == "function" then
                if lower:find("cache") or lower:find("adderall") or lower:find("skin") or lower:find("prosper") then
                    local ok_dir, is_dir = pcall(isfolder, text)
                    if ok_dir and is_dir then
                        scan(text, depth - 1)
                    end
                end
            end
        end
    end
    scan(".", 2)
    scan("cache", 1)
    scan(".cache", 1)
end

---@luau-version 3
local function get_embedded_skin_data()
    local dummy_script
    dummy_script = setmetatable({}, {
        __index = function(t, k)
            local base = replicated_storage:FindFirstChild('SkinModules') or replicated_storage:FindFirstChild('SkinAssets')
            if base then
                local found = base:FindFirstChild(k, true)
                if found then return found end
            end
            return dummy_script
        end,
        __tostring = function() return '' end
    })
    local script = dummy_script

-- https://lua.expert/
local t = { Color3.new(1, 0.560784, 0.956863), ColorSequence.new(Color3.new(1, 0.560784, 0.956863), Color3.new(1, 0.027451, 0.839216)) }
local t2 = { Color3.new(1, 0.027451, 0.839216), ColorSequence.new(Color3.new(0.0588235, 0.0313725, 0.054902), Color3.new(1, 0.027451, 0.839216)) }
local t3 = { Color3.new(255/255, 0/255, 102/255), ColorSequence.new(Color3.new(0.0588235, 0.0313725, 0.054902), Color3.new(1, 0.027451, 0.839216)) }
local t4 = { Color3.new(0.560784, 0.470588, 1), ColorSequence.new(Color3.new(0.560784, 0.470588, 1), Color3.new(0.576471, 0.380392, 1)) }
local t5 = { Color3.new(0, 0.270588, 0.67451), ColorSequence.new(Color3.new(0, 0.192157, 0.611765), Color3.new(0, 0.486275, 0.811765)) }
local t6 = { Color3.new(0.00392157, 0.486275, 1), ColorSequence.new(Color3.new(0, 0.235294, 0.611765), Color3.new(1, 0.188235, 0.129412)) }
local t7 = { Color3.new(1, 0.666667, 0), ColorSequence.new(Color3.new(1, 0.666667, 0), Color3.new(1, 0.286275, 0.0470588)) }
local t8 = { Color3.new(0, 0.482353, 1), ColorSequence.new(Color3.new(0, 0.482353, 1), Color3.new(1, 0.333333, 0)) }
local t9 = { Color3.new(1, 0.333333, 1), ColorSequence.new(Color3.new(1, 0.333333, 1), Color3.new(0.666667, 0.333333, 1)) }
local t10 = { Color3.new(1, 0.333333, 1), ColorSequence.new(Color3.new(1, 0.333333, 1), Color3.new(0.666667, 0.462745, 0.32549)) }
local t11 = { Color3.new(0.164706, 0.333333, 0.0862745), ColorSequence.new(Color3.new(1, 0.94902, 0.862745), Color3.new(0.196078, 0.333333, 0.0823529)) }
local t12 = { Color3.new(0, 0.47451, 0.709804), ColorSequence.new(Color3.new(1, 0.94902, 0.862745), Color3.new(0, 0.47451, 0.713725)) }
local t13 = { Color3.new(0, 0.984314, 1), ColorSequence.new(Color3.new(0/255, 255/255, 255/255), Color3.new(0, 1, 0.701961)) }
local t14 = { Color3.new(255/255, 255/255, 255/255), ColorSequence.new(Color3.new(255/255, 255/255, 255/255), Color3.new(0.705882, 0.705882, 0.705882)) }
local t15 = { Color3.new(1, 0.329412, 0.741176), ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.new(255/255, 0/255, 0/255)),
		ColorSequenceKeypoint.new(0.14285714285714285, Color3.new(1, 0.666667, 0)),
		ColorSequenceKeypoint.new(0.2857142857142857, Color3.new(255/255, 255/255, 0/255)),
		ColorSequenceKeypoint.new(0.42857142857142855, Color3.new(0.333333, 1, 0)),
		ColorSequenceKeypoint.new(0.5714285714285714, Color3.new(0, 0.333333, 1)),
		ColorSequenceKeypoint.new(0.7142857142857143, Color3.new(0.666667, 0.333333, 1)),
		ColorSequenceKeypoint.new(1, Color3.new(1, 0.333333, 1))
	}) }
local t16 = { Color3.new(255/255, 255/255, 255/255), ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.new(255/255, 255/255, 255/255)),
		ColorSequenceKeypoint.new(0.14285714285714285, Color3.new(255/255, 0/255, 0/255)),
		ColorSequenceKeypoint.new(0.2857142857142857, Color3.new(255/255, 255/255, 255/255)),
		ColorSequenceKeypoint.new(0.42857142857142855, Color3.new(255/255, 0/255, 0/255)),
		ColorSequenceKeypoint.new(0.5714285714285714, Color3.new(255/255, 255/255, 255/255)),
		ColorSequenceKeypoint.new(0.7142857142857143, Color3.new(255/255, 0/255, 0/255)),
		ColorSequenceKeypoint.new(1, Color3.new(255/255, 255/255, 255/255))
	}) }
local t17 = { Color3.new(0, 1, 0.498039), ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.new(0, 1, 0.498039)),
		ColorSequenceKeypoint.new(0.14285714285714285, Color3.new(0, 0.223529, 0.109804)),
		ColorSequenceKeypoint.new(0.2857142857142857, Color3.new(0, 1, 0.498039)),
		ColorSequenceKeypoint.new(0.42857142857142855, Color3.new(0, 0.223529, 0.109804)),
		ColorSequenceKeypoint.new(0.5714285714285714, Color3.new(0, 1, 0.498039)),
		ColorSequenceKeypoint.new(0.7142857142857143, Color3.new(0, 0.223529, 0.109804)),
		ColorSequenceKeypoint.new(1, Color3.new(0, 1, 0.498039))
	}) }
local t18 = { Color3.new(0.666667, 0, 1), ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.new(255/255, 255/255, 255/255)),
		ColorSequenceKeypoint.new(0.14285714285714285, Color3.new(0.666667, 0, 1)),
		ColorSequenceKeypoint.new(0.2857142857142857, Color3.new(255/255, 255/255, 255/255)),
		ColorSequenceKeypoint.new(0.42857142857142855, Color3.new(0.666667, 0, 1)),
		ColorSequenceKeypoint.new(0.5714285714285714, Color3.new(255/255, 255/255, 255/255)),
		ColorSequenceKeypoint.new(0.7142857142857143, Color3.new(0.666667, 0, 1)),
		ColorSequenceKeypoint.new(1, Color3.new(255/255, 255/255, 255/255))
	}) }
local t19 = { Color3.new(0/255, 255/255, 255/255), ColorSequence.new(Color3.new(0/255, 255/255, 255/255), Color3.new(0.666667, 1, 1)) }
local t20 = { Color3.new(0.415686, 0, 1), ColorSequence.new(Color3.new(0.431373, 0.0235294, 1), Color3.new(0.54902, 0, 1)) }
local t21 = { Color3.new(0.972549, 0.835294, 1), ColorSequence.new(Color3.new(0.952941, 0.866667, 1), Color3.new(0.913725, 0.647059, 1)) }
local t22 = { Color3.new(0/255, 0/255, 0/255), ColorSequence.new(Color3.new(0, 0.101961, 0.101961), Color3.new(0.113725, 0.113725, 0.113725)) }
local t23 = { Color3.new(0, 1, 0.498039), ColorSequence.new(Color3.new(0, 1, 0.498039), Color3.new(0, 0.729412, 0.352941)) }
local t24 = { Color3.new(255/255, 255/255, 0/255), ColorSequence.new(Color3.new(255/255, 255/255, 0/255), Color3.new(1, 0.85098, 0.00784314)) }
local t25 = { Color3.new(0.282353, 0.792157, 0.945098), ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.new(0.164706, 0.890196, 1)),
		ColorSequenceKeypoint.new(0.25, Color3.new(0.27451, 1, 0.164706)),
		ColorSequenceKeypoint.new(0.5, Color3.new(0.658824, 0.219608, 0.658824)),
		ColorSequenceKeypoint.new(1, Color3.new(0.341176, 1, 0.976471))
	}) }
local t26 = { Color3.new(0.917647, 0, 0), ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.new(255/255, 0/255, 0/255)),
		ColorSequenceKeypoint.new(0.25, Color3.new(0.615686, 0, 0)),
		ColorSequenceKeypoint.new(0.5, Color3.new(0.32549, 0, 0)),
		ColorSequenceKeypoint.new(1, Color3.new(0.196078, 0, 0))
	}) }
local t27 = { Color3.new(1, 0.690196, 0.882353), ColorSequence.new(Color3.new(1, 0.690196, 0.882353), Color3.new(1, 0.929412, 0.964706)) }
local t28 = { Color3.new(1, 0.666667, 0), ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(0/255, 255/255, 0/255)), ColorSequenceKeypoint.new(0.5, Color3.new(0.666667, 0.333333, 1)), ColorSequenceKeypoint.new(1, Color3.new(1, 0.666667, 0)) }) }
local t29 = { Color3.new(255/255, 0/255, 0/255), ColorSequence.new(Color3.new(255/255, 0/255, 0/255), Color3.new(255/255, 255/255, 255/255)) }
local t30 = { Color3.new(255/255, 0/255, 0/255), ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.new(0.74902, 0, 0)),
		ColorSequenceKeypoint.new(0.25, Color3.new(0.133333, 0.133333, 0.133333)),
		ColorSequenceKeypoint.new(0.5, Color3.new(0.486275, 0.243137, 0.729412)),
		ColorSequenceKeypoint.new(1, Color3.new(255/255, 255/255, 0/255))
	}) }
local t31 = { Color3.new(1, 0.666667, 0), ColorSequence.new(Color3.new(255/255, 255/255, 0/255), Color3.new(0.109804, 0.317647, 1)) }
local t32 = { Color3.new(0.235294, 1, 0), ColorSequence.new(Color3.new(255/255, 0/255, 0/255), Color3.new(0/255, 255/255, 0/255)) }
local t33 = { Color3.new(0.752941, 0.294118, 0.796078), ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(0.501961, 0.760784, 0.862745)), ColorSequenceKeypoint.new(0.5, Color3.new(0.823529, 0.839216, 0.870588)), ColorSequenceKeypoint.new(1, Color3.new(0.776471, 0.458824, 0.584314)) }) }
local t34 = { Color3.new(0.333333, 1, 0.498039), ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(0.333333, 1, 0.498039)), ColorSequenceKeypoint.new(0.5, Color3.new(255/255, 255/255, 0/255)), ColorSequenceKeypoint.new(1, Color3.new(255/255, 0/255, 255/255)) }) }
local t35 = { Color3.new(255/255, 255/255, 0/255), ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(255/255, 255/255, 0/255)), ColorSequenceKeypoint.new(0.5, Color3.new(1, 0.333333, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.333333, 0.666667, 1)) }) }
local t36 = { Color3.new(0.666667, 0.666667, 1), ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(0.666667, 0.666667, 1)), ColorSequenceKeypoint.new(0.5, Color3.new(0.666667, 0.333333, 1)), ColorSequenceKeypoint.new(1, Color3.new(0.333333, 0.333333, 1)) }) }
local t37 = { Color3.new(1, 0.372549, 0.0588235), ColorSequence.new(Color3.new(1, 0.333333, 0), Color3.new(0.8, 0.690196, 0.0666667)) }
local t38 = { Color3.new(0.45098, 0, 1), ColorSequence.new(Color3.new(0.501961, 0, 1), Color3.new(1, 0, 0.298039)) }
local t39 = { Color3.new(0.831373, 1, 0), ColorSequence.new(Color3.new(0.831373, 1, 0), Color3.new(0.945098, 0.839216, 0.231373)) }
local t40 = { Color3.new(0.643137, 0.952941, 1), ColorSequence.new(Color3.new(0.752941, 0.976471, 1), Color3.new(0.196078, 0.945098, 0.882353)) }
local t41 = { Color3.new(0.133333, 0.133333, 0.133333), ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(0.133333, 0.133333, 0.133333)), ColorSequenceKeypoint.new(0.5, Color3.new(0.972549, 0.203922, 1)), ColorSequenceKeypoint.new(1, Color3.new(255/255, 255/255, 255/255)) }) }
local t42 = { Color3.new(0.133333, 0.133333, 0.133333), ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.new(0, 1, 0.498039)), ColorSequenceKeypoint.new(0.5, Color3.new(0, 1, 0.498039)), ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0.498039)) }) }
local t43 = {
	["[Revolver]"] = {
		Valentine = {
			TextureID = "rbxassetid://12110413906",
			Rarity = "Exclusive",
			BorderColor = t
		},
		Testing = {
			DisplayName = "N/A",
			Rarity = "Exclusive",
			TextureID = script.Meshes.Testing,
			CFrame = CFrame.new(0, 0, 0),
			BorderColor = { Color3.new(0.945098, 1, 0.882353), ColorSequence.new(Color3.new(0.831373, 1, 0.756863), Color3.new(0.890196, 0.737255, 0.431373)) }
		},
		Shadow = {
			Rarity = "Exclusive",
			TextureID = script.Meshes.Shadow.RevolverGhost,
			CFrame = CFrame.new(0.0000152587891, 0, 0, 1, 0, 8.74227766e-8, 0, 1, 0, -8.74227766e-8, 0, 1),
			BorderColor = t4
		},
		["Battleworn Green"] = {
			TextureID = "rbxassetid://8174665752",
			Rarity = "Common"
		},
		["Battleworn Lilac"] = {
			TextureID = "rbxassetid://8175141275",
			Rarity = "Common"
		},
		["Battleworn Red"] = {
			TextureID = "rbxassetid://8175126370",
			Rarity = "Common"
		},
		["Battleworn Yellowish"] = {
			TextureID = "rbxassetid://8175111007",
			Rarity = "Common"
		},
		["Battleworn Purple"] = {
			TextureID = "rbxassetid://8174703251",
			Rarity = "Common"
		},
		["Battleworn Pink"] = {
			TextureID = "rbxassetid://8174725170",
			Rarity = "Common"
		},
		Danger = {
			TextureID = "rbxassetid://8174602579",
			Rarity = "Rare"
		},
		["Black & White"] = {
			TextureID = "rbxassetid://8174185468",
			Rarity = "Rare"
		},
		Future = {
			TextureID = "rbxassetid://8174245185",
			Rarity = "Rare"
		},
		Icey = {
			TextureID = "rbxassetid://8174472966",
			Rarity = "Epic"
		},
		Biohazard = {
			TextureID = "rbxassetid://8174086219",
			Rarity = "Epic"
		},
		["Red Death"] = {
			TextureID = "rbxassetid://8173928665",
			Rarity = "Legendary"
		},
		["Gold Glory"] = {
			TextureID = "rbxassetid://8173955378",
			Rarity = "Legendary"
		},
		["Jungle Blaster"] = {
			TextureID = "rbxassetid://9370252940",
			Rarity = "Common",
			Crate = 1
		},
		["1984"] = {
			TextureID = "rbxassetid://9370759030",
			Rarity = "Common",
			Crate = 1
		},
		["White Stripes"] = {
			TextureID = "rbxassetid://9378802766",
			Rarity = "Common",
			Crate = 1
		},
		Venom = {
			TextureID = "rbxassetid://9370655779",
			Rarity = "Rare",
			Crate = 1
		},
		["Red Tiger"] = {
			TextureID = "rbxassetid://9370881350",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Red"] = {
			TextureID = "rbxassetid://9381169424",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Yellow"] = {
			TextureID = "rbxassetid://9381205789",
			Rarity = "Rare",
			Crate = 1
		},
		["Pink Fuchsia"] = {
			TextureID = "rbxassetid://9379588832",
			Rarity = "Epic",
			Crate = 1
		},
		Patriot = {
			TextureID = "rbxassetid://9381087467",
			Rarity = "Epic",
			Crate = 1
		},
		Glassy = {
			TextureID = "rbxassetid://9381241993",
			Rarity = "Epic",
			Crate = 1
		},
		["Red Hot"] = {
			TextureID = "rbxassetid://9367918526",
			Rarity = "Epic",
			Crate = 1
		},
		Matrix = {
			TextureID = "rbxassetid://9380928144",
			Rarity = "Legendary",
			Crate = 1
		},
		Galaxy = {
			TextureID = "rbxassetid://9370936730",
			Rarity = "Legendary",
			Crate = 999
		},
		Inferno = {
			TextureID = "rbxassetid://9370404463",
			Rarity = "Legendary",
			Crate = 999
		},
		Luck = {
			TextureID = "rbxassetid://12804964131",
			Rarity = "Legendary",
			Crate = 1
		},
		["Golden Age"] = {
			Rarity = "Legendary",
			Crate = 999,
			TextureID = script.Meshes.GoldenAge.Revolver,
			CFrame = CFrame.new(0.0295257568, 0.0725820661, -0.000946044922, 1, -4.89858741e-16, -7.98081238e-23, 4.89858741e-16, 1, 3.2584137e-7, -7.98081238e-23, -3.2584137e-7, 1)
		},
		["Web-Hero II"] = {
			Rarity = "Legendary",
			Crate = 999,
			TextureID = script.Meshes.HERO.HeroWeb2,
			CFrame = CFrame.new(-0.0891418457, -0.0215809345, -0.0041809082, -1.99520325e-23, -1.62920685e-7, 1, 2.44929371e-16, 1, 1.62920685e-7, -1, 2.44929371e-16, 1.99520294e-23),
			BorderColor = t30
		},
		["Web-Hero III"] = {
			Rarity = "Legendary",
			Crate = 999,
			TextureID = script.Meshes.HERO.HeroWeb3,
			CFrame = CFrame.new(-0.0891418457, -0.0215809345, -0.0041809082, -1.99520325e-23, -1.62920685e-7, 1, 2.44929371e-16, 1, 1.62920685e-7, -1, 2.44929371e-16, 1.99520294e-23),
			BorderColor = t30
		},
		Dragon = {
			Rarity = "Legendary",
			Crate = 999,
			TextureID = script.Meshes.Dragon.DragonRev,
			CFrame = CFrame.new(0.0384216309, 0.0450432301, -0.000671386719, 1.87045402e-31, 4.21188801e-16, -0.99999994, 1.77635684e-15, 1, -4.21188827e-16, 1, 1.77635684e-15, -1.87045413e-31)
		},
		Heaven = {
			Rarity = "Legendary",
			Crate = 999,
			TextureID = script.Meshes.Heaven.Revolver,
			CFrame = CFrame.new(-0.0829315186, -0.0831851959, -0.00296020508, -0.999999881, 2.94089277e-17, 8.27179774e-25, -2.94089277e-17, 0.999999881, 6.85215614e-16, 8.27179922e-25, -6.85215667e-16, -1)
		},
		["Thunder II"] = {
			Rarity = "Legendary",
			Crate = 999,
			TextureID = script.Meshes.Stars.RevolverII,
			CFrame = CFrame.new(-0.0765533447, 0.0790345669, 0.00277709961, 1.99520325e-23, 1.62920685e-7, -1, 2.44929371e-16, 1, 1.62920685e-7, 1, -2.44929371e-16, -1.99520294e-23)
		},
		Void = {
			Rarity = "Legendary",
			Crate = 999,
			TextureID = script.Meshes.Void.rev,
			CFrame = CFrame.new(-0.00503540039, 0.0082899332, -0.00164794922, 0, 0, -1, 0, 1, 0, 1, 0, 0),
			BorderColor = t20
		},
		Raygun = {
			Rarity = "Legendary",
			Crate = 999,
			TextureID = script.Meshes.Raygun.rev,
			CFrame = CFrame.new(-0.130737305, -0.0714715123, 0.00900268555, -1, 0, 0, 0, 1, 0, 0, 0, -1)
		},
		["Purple Yellow Wrap"] = {
			TextureID = "rbxassetid://11691734370",
			Rarity = "Common",
			Crate = 3
		},
		["Blue Wrap"] = {
			TextureID = "rbxassetid://11691558717",
			Rarity = "Rare",
			Crate = 3
		},
		["Christmas Wrap"] = {
			TextureID = "rbxassetid://11691406715",
			Rarity = "Epic",
			Crate = 3
		},
		["Snow Wrap"] = {
			TextureID = "rbxassetid://11698051393",
			Rarity = "Legendary",
			Crate = 3
		}
	},
	["[DrumGun]"] = {
		Valentine = {
			TextureID = "rbxassetid://12110731451",
			Rarity = "Exclusive",
			BorderColor = t
		},
		Shadow = {
			Rarity = "Exclusive",
			TextureID = script.Meshes.Shadow.DrumgunGhost,
			CFrame = CFrame.new(0.0000114440918, 0, 0, 1, 0, 8.74227766e-8, 0, 1, 0, -8.74227766e-8, 0, 1),
			BorderColor = t4
		},
		["Battleworn Green"] = {
			TextureID = "rbxassetid://8185356861",
			Rarity = "Common"
		},
		["Battleworn Silver"] = {
			TextureID = "rbxassetid://8185395568",
			Rarity = "Common"
		},
		["Battleworn Red"] = {
			TextureID = "rbxassetid://8185380857",
			Rarity = "Common"
		},
		["Battleworn Orange"] = {
			TextureID = "rbxassetid://8185410368",
			Rarity = "Common"
		},
		["Battleworn Purple"] = {
			TextureID = "rbxassetid://8185370548",
			Rarity = "Common"
		},
		["Battleworn Pink"] = {
			TextureID = "rbxassetid://8200161894",
			Rarity = "Common"
		},
		Danger = {
			TextureID = "rbxassetid://8185515967",
			Rarity = "Rare"
		},
		["Black & White"] = {
			TextureID = "rbxassetid://8185562852",
			Rarity = "Rare"
		},
		Future = {
			TextureID = "rbxassetid://8185721916",
			Rarity = "Rare"
		},
		Icey = {
			TextureID = "rbxassetid://8185793923",
			Rarity = "Epic"
		},
		Biohazard = {
			TextureID = "rbxassetid://8185845811",
			Rarity = "Epic"
		},
		["Red Death"] = {
			TextureID = "rbxassetid://8186385983",
			Rarity = "Legendary"
		},
		["Gold Glory"] = {
			TextureID = "rbxassetid://8186168230",
			Rarity = "Legendary"
		},
		["Jungle Blaster"] = {
			TextureID = "rbxassetid://9381458764",
			Rarity = "Common",
			Crate = 1
		},
		["1984"] = {
			TextureID = "rbxassetid://9381540698",
			Rarity = "Common",
			Crate = 1
		},
		["White Stripes"] = {
			TextureID = "rbxassetid://9381571514",
			Rarity = "Common",
			Crate = 1
		},
		Venom = {
			TextureID = "rbxassetid://9381523079",
			Rarity = "Rare",
			Crate = 1
		},
		["Red Tiger"] = {
			TextureID = "rbxassetid://9381562454",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Red"] = {
			TextureID = "rbxassetid://9381636386",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Yellow"] = {
			TextureID = "rbxassetid://9381646935",
			Rarity = "Rare",
			Crate = 1
		},
		["Pink Fuchsia"] = {
			TextureID = "rbxassetid://9381588907",
			Rarity = "Epic",
			Crate = 1
		},
		Patriot = {
			TextureID = "rbxassetid://9381609962",
			Rarity = "Epic",
			Crate = 1
		},
		Glassy = {
			TextureID = "rbxassetid://9381654654",
			Rarity = "Epic",
			Crate = 1
		},
		["Red Hot"] = {
			TextureID = "rbxassetid://9381379210",
			Rarity = "Epic",
			Crate = 1
		},
		Matrix = {
			TextureID = "rbxassetid://9381601709",
			Rarity = "Legendary",
			Crate = 1
		},
		Galaxy = {
			TextureID = "rbxassetid://9381577172",
			Rarity = "Legendary",
			Crate = 999
		},
		Inferno = {
			TextureID = "rbxassetid://9381496666",
			Rarity = "Legendary",
			Crate = 999
		},
		Luck = {
			TextureID = "rbxassetid://12805073311",
			Rarity = "Legendary",
			Crate = 1
		},
		["Purple Yellow Wrap"] = {
			TextureID = "rbxassetid://11698166618",
			Rarity = "Common",
			Crate = 3
		},
		["Blue Wrap"] = {
			TextureID = "rbxassetid://11698163446",
			Rarity = "Rare",
			Crate = 3
		},
		["Christmas Wrap"] = {
			TextureID = "rbxassetid://11698156920",
			Rarity = "Epic",
			Crate = 3
		},
		["Snow Wrap"] = {
			TextureID = "rbxassetid://11698171250",
			Rarity = "Legendary",
			Crate = 3
		}
	},
	["[SMG]"] = {
		Valentine = {
			TextureID = "rbxassetid://12110803753",
			Rarity = "Exclusive",
			BorderColor = t
		},
		Shadow = {
			Rarity = "Exclusive",
			TextureID = script.Meshes.Shadow.SMGGhost,
			CFrame = CFrame.new(-0.0000114440918, 1.78813934e-7, -0.0263671875, 1, 0, 0, 0, 1, 0, 0, 0, 1),
			BorderColor = t4
		},
		["Battleworn Green"] = {
			TextureID = "rbxassetid://8199419655",
			Rarity = "Common"
		},
		["Battleworn Silver"] = {
			TextureID = "rbxassetid://8199458294",
			Rarity = "Common"
		},
		["Battleworn Red"] = {
			TextureID = "rbxassetid://8199451863",
			Rarity = "Common"
		},
		["Battleworn Orange"] = {
			TextureID = "rbxassetid://8199473055",
			Rarity = "Common"
		},
		["Battleworn Purple"] = {
			TextureID = "rbxassetid://8199431005",
			Rarity = "Common"
		},
		["Battleworn Pink"] = {
			TextureID = "rbxassetid://8199477007",
			Rarity = "Common"
		},
		Danger = {
			TextureID = "rbxassetid://8199481436",
			Rarity = "Rare"
		},
		["Black & White"] = {
			TextureID = "rbxassetid://8199502936",
			Rarity = "Rare"
		},
		Future = {
			TextureID = "rbxassetid://8199514095",
			Rarity = "Rare"
		},
		Icey = {
			TextureID = "rbxassetid://8199653818",
			Rarity = "Epic"
		},
		Biohazard = {
			TextureID = "rbxassetid://8199866150",
			Rarity = "Epic"
		},
		["Red Death"] = {
			TextureID = "rbxassetid://8199875638",
			Rarity = "Legendary"
		},
		["Gold Glory"] = {
			TextureID = "rbxassetid://8199883519",
			Rarity = "Legendary"
		},
		["Jungle Blaster"] = {
			TextureID = "rbxassetid://9383258180",
			Rarity = "Common",
			Crate = 1
		},
		["1984"] = {
			TextureID = "rbxassetid://9387602769",
			Rarity = "Common",
			Crate = 1
		},
		["White Stripes"] = {
			TextureID = "rbxassetid://9387673853",
			Rarity = "Common",
			Crate = 1
		},
		Venom = {
			TextureID = "rbxassetid://9387598203",
			Rarity = "Rare",
			Crate = 1
		},
		["Red Tiger"] = {
			TextureID = "rbxassetid://9387607679",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Red"] = {
			TextureID = "rbxassetid://9387692876",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Yellow"] = {
			TextureID = "rbxassetid://9387695275",
			Rarity = "Rare",
			Crate = 1
		},
		["Pink Fuchsia"] = {
			TextureID = "rbxassetid://9387676494",
			Rarity = "Epic",
			Crate = 1
		},
		Patriot = {
			TextureID = "rbxassetid://9387686285",
			Rarity = "Epic",
			Crate = 1
		},
		Glassy = {
			TextureID = "rbxassetid://9387705178",
			Rarity = "Epic",
			Crate = 1
		},
		["Red Hot"] = {
			TextureID = "rbxassetid://9383235024",
			Rarity = "Epic",
			Crate = 1
		},
		Matrix = {
			TextureID = "rbxassetid://9387681455",
			Rarity = "Legendary",
			Crate = 1
		},
		Galaxy = {
			TextureID = "rbxassetid://9387614760",
			Rarity = "Legendary",
			Crate = 999
		},
		Inferno = {
			TextureID = "rbxassetid://9387593777",
			Rarity = "Legendary",
			Crate = 999
		},
		Luck = {
			TextureID = "rbxassetid://12805137874",
			Rarity = "Legendary",
			Crate = 1
		},
		["Purple Yellow Wrap"] = {
			TextureID = "rbxassetid://11698181071",
			Rarity = "Common",
			Crate = 3
		},
		["Blue Wrap"] = {
			TextureID = "rbxassetid://11698185046",
			Rarity = "Rare",
			Crate = 3
		},
		["Christmas Wrap"] = {
			TextureID = "rbxassetid://11698177379",
			Rarity = "Epic",
			Crate = 3
		},
		["Snow Wrap"] = {
			TextureID = "rbxassetid://11698207341",
			Rarity = "Legendary",
			Crate = 3
		}
	},
	["[Shotgun]"] = {
		Valentine = {
			TextureID = "rbxassetid://12111111962",
			Rarity = "Exclusive",
			BorderColor = t
		},
		Fish = {
			TextureID = "rbxassetid://11990563033",
			Rarity = "Exclusive"
		},
		Shadow = {
			Rarity = "Exclusive",
			TextureID = script.Meshes.Shadow.ShotgunGhost,
			CFrame = CFrame.new(0.0000305175781, 0.199999928, 3.81469727e-6, -1, 0, -4.37113883e-8, 0, 1, 0, 4.37113883e-8, 0, -1),
			BorderColor = t4
		},
		["Battleworn Green"] = {
			TextureID = "rbxassetid://8200212723",
			Rarity = "Common"
		},
		["Battleworn Red"] = {
			TextureID = "rbxassetid://8200231458",
			Rarity = "Common"
		},
		["Battleworn Orange"] = {
			TextureID = "rbxassetid://8200235920",
			Rarity = "Common"
		},
		["Battleworn Purple"] = {
			TextureID = "rbxassetid://8200227785",
			Rarity = "Common"
		},
		["Battleworn Pink"] = {
			TextureID = "rbxassetid://8200239202",
			Rarity = "Common"
		},
		Danger = {
			TextureID = "rbxassetid://8200263229",
			Rarity = "Rare"
		},
		["Black & White"] = {
			TextureID = "rbxassetid://8200281207",
			Rarity = "Rare"
		},
		Future = {
			TextureID = "rbxassetid://8200452630",
			Rarity = "Rare"
		},
		Icey = {
			TextureID = "rbxassetid://8200567741",
			Rarity = "Epic"
		},
		Biohazard = {
			TextureID = "rbxassetid://8200611946",
			Rarity = "Epic"
		},
		["Red Death"] = {
			TextureID = "rbxassetid://8200647420",
			Rarity = "Legendary"
		},
		["Gold Glory"] = {
			TextureID = "rbxassetid://8200657428",
			Rarity = "Legendary"
		},
		["Jungle Blaster"] = {
			TextureID = "rbxassetid://9387823994",
			Rarity = "Common",
			Crate = 1
		},
		["1984"] = {
			TextureID = "rbxassetid://9387838948",
			Rarity = "Common",
			Crate = 1
		},
		["White Stripes"] = {
			TextureID = "rbxassetid://9387936870",
			Rarity = "Common",
			Crate = 1
		},
		Venom = {
			TextureID = "rbxassetid://9387835160",
			Rarity = "Rare",
			Crate = 1
		},
		["Red Tiger"] = {
			TextureID = "rbxassetid://9387930616",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Red"] = {
			TextureID = "rbxassetid://9387966449",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Yellow"] = {
			TextureID = "rbxassetid://9387971280",
			Rarity = "Rare",
			Crate = 1
		},
		["Pink Fuchsia"] = {
			TextureID = "rbxassetid://9387941195",
			Rarity = "Epic",
			Crate = 1
		},
		Patriot = {
			TextureID = "rbxassetid://9387953763",
			Rarity = "Epic",
			Crate = 1
		},
		Glassy = {
			TextureID = "rbxassetid://9387975634",
			Rarity = "Epic",
			Crate = 1
		},
		["Red Hot"] = {
			TextureID = "rbxassetid://9387819403",
			Rarity = "Epic",
			Crate = 1
		},
		Matrix = {
			TextureID = "rbxassetid://9387945198",
			Rarity = "Legendary",
			Crate = 1
		},
		Galaxy = {
			TextureID = "rbxassetid://9387933478",
			Rarity = "Legendary",
			Crate = 999
		},
		Inferno = {
			TextureID = "rbxassetid://9387831940",
			Rarity = "Legendary",
			Crate = 999
		},
		Luck = {
			TextureID = "rbxassetid://12805506654",
			Rarity = "Legendary",
			Crate = 1
		},
		["Purple Yellow Wrap"] = {
			TextureID = "rbxassetid://11698286812",
			Rarity = "Common",
			Crate = 3
		},
		["Blue Wrap"] = {
			TextureID = "rbxassetid://11698229652",
			Rarity = "Rare",
			Crate = 3
		},
		["Christmas Wrap"] = {
			TextureID = "rbxassetid://11698222649",
			Rarity = "Epic",
			Crate = 3
		},
		["Snow Wrap"] = {
			TextureID = "rbxassetid://11698280015",
			Rarity = "Legendary",
			Crate = 3
		}
	},
	["[Rifle]"] = {
		Valentine = {
			TextureID = "rbxassetid://12115564779",
			Rarity = "Exclusive",
			BorderColor = t
		},
		Shadow = {
			Rarity = "Exclusive",
			TextureID = script.Meshes.Shadow.RifleGhost,
			CFrame = CFrame.new(0.000244140625, -0.100267321, -0.0000915527344, 1, 0, 0, 0, 1, 0, 0, 0, 1),
			BorderColor = t4
		},
		["Battleworn Green"] = {
			TextureID = "rbxassetid://11005121335",
			Rarity = "Common"
		},
		["Battleworn Red"] = {
			TextureID = "rbxassetid://11004990352",
			Rarity = "Common"
		},
		["Battleworn Orange"] = {
			TextureID = "rbxassetid://11005088938",
			Rarity = "Common"
		},
		["Battleworn Purple"] = {
			TextureID = "rbxassetid://11005107116",
			Rarity = "Common"
		},
		["Battleworn Pink"] = {
			TextureID = "rbxassetid://11005005067",
			Rarity = "Common"
		},
		Danger = {
			TextureID = "rbxassetid://11004865054",
			Rarity = "Rare"
		},
		["Black & White"] = {
			TextureID = "rbxassetid://11003890838",
			Rarity = "Rare"
		},
		Future = {
			TextureID = "rbxassetid://11003588453",
			Rarity = "Rare"
		},
		Icey = {
			TextureID = "rbxassetid://11003474703",
			Rarity = "Epic"
		},
		Biohazard = {
			TextureID = "rbxassetid://11002735610",
			Rarity = "Epic"
		},
		["Red Death"] = {
			TextureID = "rbxassetid://11002464706",
			Rarity = "Legendary"
		},
		["Gold Glory"] = {
			TextureID = "rbxassetid://11002383233",
			Rarity = "Legendary"
		},
		["Jungle Blaster"] = {
			TextureID = "rbxassetid://11005316501",
			Rarity = "Common",
			Crate = 1
		},
		["1984"] = {
			TextureID = "rbxassetid://11005598085",
			Rarity = "Common",
			Crate = 1
		},
		["White Stripes"] = {
			TextureID = "rbxassetid://11005666467",
			Rarity = "Common",
			Crate = 1
		},
		Venom = {
			TextureID = "rbxassetid://11005542274",
			Rarity = "Rare",
			Crate = 1
		},
		["Red Tiger"] = {
			TextureID = "rbxassetid://11005631418",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Red"] = {
			TextureID = "rbxassetid://11005808616",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Yellow"] = {
			TextureID = "rbxassetid://11005835348",
			Rarity = "Rare",
			Crate = 1
		},
		["Pink Fuchsia"] = {
			TextureID = "rbxassetid://11005735080",
			Rarity = "Epic",
			Crate = 1
		},
		Patriot = {
			TextureID = "rbxassetid://11005714634",
			Rarity = "Epic",
			Crate = 1
		},
		Glassy = {
			TextureID = "rbxassetid://11005857694",
			Rarity = "Epic",
			Crate = 1
		},
		["Red Hot"] = {
			TextureID = "rbxassetid://11005271062",
			Rarity = "Epic",
			Crate = 1
		},
		Matrix = {
			TextureID = "rbxassetid://11005757368",
			Rarity = "Legendary",
			Crate = 1
		},
		Galaxy = {
			TextureID = "rbxassetid://11005648299",
			Rarity = "Legendary",
			Crate = 999
		},
		Inferno = {
			TextureID = "rbxassetid://11005464864",
			Rarity = "Legendary",
			Crate = 999
		},
		Luck = {
			TextureID = "rbxassetid://12806251553",
			Rarity = "Legendary",
			Crate = 1
		},
		["Purple Yellow Wrap"] = {
			TextureID = "rbxassetid://11698600572",
			Rarity = "Common",
			Crate = 3
		},
		["Blue Wrap"] = {
			TextureID = "rbxassetid://11698597549",
			Rarity = "Rare",
			Crate = 3
		},
		["Christmas Wrap"] = {
			TextureID = "rbxassetid://11698595906",
			Rarity = "Epic",
			Crate = 3
		},
		["Snow Wrap"] = {
			TextureID = "rbxassetid://11698603515",
			Rarity = "Legendary",
			Crate = 3
		}
	},
	["[TacticalShotgun]"] = {
		Valentine = {
			TextureID = "rbxassetid://12115525020",
			Rarity = "Exclusive",
			BorderColor = t
		},
		Shadow = {
			Rarity = "Exclusive",
			TextureID = script.Meshes.Shadow.TacticalShotgunGhost,
			CFrame = CFrame.new(-0.148262024, 0, 0, 1, 0, 8.74227766e-8, 0, 1, 0, -8.74227766e-8, 0, 1),
			BorderColor = t4
		},
		["Battleworn Green"] = {
			TextureID = "rbxassetid://9202807512",
			Rarity = "Common"
		},
		["Battleworn Red"] = {
			TextureID = "rbxassetid://9202860371",
			Rarity = "Common"
		},
		["Battleworn Orange"] = {
			TextureID = "rbxassetid://9202877794",
			Rarity = "Common"
		},
		["Battleworn Purple"] = {
			TextureID = "rbxassetid://9202833643",
			Rarity = "Common"
		},
		["Battleworn Pink"] = {
			TextureID = "rbxassetid://9202903532",
			Rarity = "Common"
		},
		Danger = {
			TextureID = "rbxassetid://9203188586",
			Rarity = "Rare"
		},
		["Black & White"] = {
			TextureID = "rbxassetid://9203220557",
			Rarity = "Rare"
		},
		Future = {
			TextureID = "rbxassetid://9203241308",
			Rarity = "Rare"
		},
		Icey = {
			TextureID = "rbxassetid://9203412138",
			Rarity = "Epic"
		},
		Biohazard = {
			TextureID = "rbxassetid://9203513612",
			Rarity = "Epic"
		},
		["Red Death"] = {
			TextureID = "rbxassetid://9203641766",
			Rarity = "Legendary"
		},
		["Gold Glory"] = {
			TextureID = "rbxassetid://9203647967",
			Rarity = "Legendary"
		},
		["Jungle Blaster"] = {
			TextureID = "rbxassetid://9402233425",
			Rarity = "Common",
			Crate = 1
		},
		["1984"] = {
			TextureID = "rbxassetid://9402269596",
			Rarity = "Common",
			Crate = 1
		},
		["White Stripes"] = {
			TextureID = "rbxassetid://9402283247",
			Rarity = "Common",
			Crate = 1
		},
		Venom = {
			TextureID = "rbxassetid://9402258939",
			Rarity = "Rare",
			Crate = 1
		},
		["Red Tiger"] = {
			TextureID = "rbxassetid://9402275753",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Red"] = {
			TextureID = "rbxassetid://9402318974",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Yellow"] = {
			TextureID = "rbxassetid://9402324986",
			Rarity = "Rare",
			Crate = 1
		},
		["Pink Fuchsia"] = {
			TextureID = "rbxassetid://9402291717",
			Rarity = "Epic",
			Crate = 1
		},
		Patriot = {
			TextureID = "rbxassetid://9402301039",
			Rarity = "Epic",
			Crate = 1
		},
		Glassy = {
			TextureID = "rbxassetid://9402335893",
			Rarity = "Epic",
			Crate = 1
		},
		["Red Hot"] = {
			TextureID = "rbxassetid://9402226585",
			Rarity = "Epic",
			Crate = 1
		},
		Matrix = {
			TextureID = "rbxassetid://9402295362",
			Rarity = "Legendary",
			Crate = 1
		},
		Galaxy = {
			TextureID = "rbxassetid://9402279010",
			Rarity = "Legendary",
			Crate = 999
		},
		Inferno = {
			TextureID = "rbxassetid://9402244359",
			Rarity = "Legendary",
			Crate = 999
		},
		Luck = {
			TextureID = "rbxassetid://12806214848",
			Rarity = "Legendary",
			Crate = 1
		},
		Void = {
			Rarity = "Legendary",
			Crate = 999,
			TextureID = script.Meshes.Void.tact,
			CFrame = CFrame.new(0.0505371094, -0.0487936139, 0.00158691406, 0, 0, 1, 0, 1, 0, -1, 0, 0),
			BorderColor = t20
		},
		["Purple Yellow Wrap"] = {
			TextureID = "rbxassetid://11698587778",
			Rarity = "Common",
			Crate = 3
		},
		["Blue Wrap"] = {
			TextureID = "rbxassetid://11698585498",
			Rarity = "Rare",
			Crate = 3
		},
		["Christmas Wrap"] = {
			TextureID = "rbxassetid://11698582341",
			Rarity = "Epic",
			Crate = 3
		},
		["Snow Wrap"] = {
			TextureID = "rbxassetid://11698590246",
			Rarity = "Legendary",
			Crate = 3
		}
	},
	["[RPG]"] = {
		Valentine = {
			TextureID = "rbxassetid://12114648605",
			Rarity = "Exclusive",
			BorderColor = t
		},
		Shadow = {
			Rarity = "Exclusive",
			TextureID = script.Meshes.Shadow.RPGGhost,
			CFrame = CFrame.new(0.000122070312, 0.0625389814, 0.00672149658, 1, 0, -8.74227766e-8, 5.00610797e-21, 1, 5.72632016e-14, 8.74227766e-8, 5.72632016e-14, 1),
			BorderColor = t4
		},
		["Battleworn Green"] = {
			TextureID = "rbxassetid://8200732479",
			Rarity = "Common"
		},
		["Battleworn Red"] = {
			TextureID = "rbxassetid://8200751938",
			Rarity = "Common"
		},
		["Battleworn Orange"] = {
			TextureID = "rbxassetid://8200757388",
			Rarity = "Common"
		},
		["Battleworn Purple"] = {
			TextureID = "rbxassetid://8200745198",
			Rarity = "Common"
		},
		["Battleworn Pink"] = {
			TextureID = "rbxassetid://8200764100",
			Rarity = "Common"
		},
		Danger = {
			TextureID = "rbxassetid://8200822253",
			Rarity = "Rare"
		},
		["Black & White"] = {
			TextureID = "rbxassetid://8200850424",
			Rarity = "Rare"
		},
		Future = {
			TextureID = "rbxassetid://8200866435",
			Rarity = "Rare"
		},
		Icey = {
			TextureID = "rbxassetid://8200890494",
			Rarity = "Epic"
		},
		Biohazard = {
			TextureID = "rbxassetid://8201028034",
			Rarity = "Epic"
		},
		["Red Death"] = {
			TextureID = "rbxassetid://8201055935",
			Rarity = "Legendary"
		},
		["Gold Glory"] = {
			TextureID = "rbxassetid://8201059812",
			Rarity = "Legendary"
		},
		["Jungle Blaster"] = {
			TextureID = "rbxassetid://9399823174",
			Rarity = "Common",
			Crate = 1
		},
		["1984"] = {
			TextureID = "rbxassetid://9399837867",
			Rarity = "Common",
			Crate = 1
		},
		["White Stripes"] = {
			TextureID = "rbxassetid://9399845630",
			Rarity = "Common",
			Crate = 1
		},
		Venom = {
			TextureID = "rbxassetid://9399835270",
			Rarity = "Rare",
			Crate = 1
		},
		["Red Tiger"] = {
			TextureID = "rbxassetid://9399840628",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Red"] = {
			TextureID = "rbxassetid://9399855314",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Yellow"] = {
			TextureID = "rbxassetid://9399857061",
			Rarity = "Rare",
			Crate = 1
		},
		["Pink Fuchsia"] = {
			TextureID = "rbxassetid://9399847783",
			Rarity = "Epic",
			Crate = 1
		},
		Patriot = {
			TextureID = "rbxassetid://9399852838",
			Rarity = "Epic",
			Crate = 1
		},
		Glassy = {
			TextureID = "rbxassetid://9399859827",
			Rarity = "Epic",
			Crate = 1
		},
		["Red Hot"] = {
			TextureID = "rbxassetid://9399820193",
			Rarity = "Epic",
			Crate = 1
		},
		Matrix = {
			TextureID = "rbxassetid://9399850204",
			Rarity = "Legendary",
			Crate = 1
		},
		Galaxy = {
			TextureID = "rbxassetid://9399842353",
			Rarity = "Legendary",
			Crate = 999
		},
		Inferno = {
			TextureID = "rbxassetid://9399831924",
			Rarity = "Legendary",
			Crate = 999
		},
		Luck = {
			TextureID = "rbxassetid://12805600861",
			Rarity = "Legendary",
			Crate = 1
		},
		["Purple Yellow Wrap"] = {
			TextureID = "rbxassetid://11698310571",
			Rarity = "Common",
			Crate = 3
		},
		["Blue Wrap"] = {
			TextureID = "rbxassetid://11698306888",
			Rarity = "Rare",
			Crate = 3
		},
		["Christmas Wrap"] = {
			TextureID = "rbxassetid://11698303361",
			Rarity = "Epic",
			Crate = 3
		},
		["Snow Wrap"] = {
			TextureID = "rbxassetid://11698313175",
			Rarity = "Legendary",
			Crate = 3
		}
	},
	["[P90]"] = {
		Valentine = {
			TextureID = "rbxassetid://12114736740",
			Rarity = "Exclusive",
			BorderColor = t
		},
		Shadow = {
			Rarity = "Exclusive",
			TextureID = script.Meshes.Shadow.P90Ghost,
			CFrame = CFrame.new(0.0000686645508, 0.000218153, 0.0000305175781, 1, 0, 0, 0, 1, 0, 0, 0, 1),
			BorderColor = t4
		},
		["Battleworn Green"] = {
			TextureID = "rbxassetid://8205069485",
			Rarity = "Common"
		},
		["Battleworn Red"] = {
			TextureID = "rbxassetid://8205089535",
			Rarity = "Common"
		},
		["Battleworn Orange"] = {
			TextureID = "rbxassetid://8205123590",
			Rarity = "Common"
		},
		["Battleworn Purple"] = {
			TextureID = "rbxassetid://8205076879",
			Rarity = "Common"
		},
		["Battleworn Pink"] = {
			TextureID = "rbxassetid://8205144857",
			Rarity = "Common"
		},
		Danger = {
			TextureID = "rbxassetid://8205219107",
			Rarity = "Rare"
		},
		["Black & White"] = {
			TextureID = "rbxassetid://8205257625",
			Rarity = "Rare"
		},
		Future = {
			TextureID = "rbxassetid://8205265666",
			Rarity = "Rare"
		},
		Icey = {
			TextureID = "rbxassetid://8205325456",
			Rarity = "Epic"
		},
		Biohazard = {
			TextureID = "rbxassetid://8205367433",
			Rarity = "Epic"
		},
		["Red Death"] = {
			TextureID = "rbxassetid://8205381104",
			Rarity = "Legendary"
		},
		["Gold Glory"] = {
			TextureID = "rbxassetid://8205397990",
			Rarity = "Legendary"
		},
		["Jungle Blaster"] = {
			TextureID = "rbxassetid://9399869525",
			Rarity = "Common",
			Crate = 1
		},
		["1984"] = {
			TextureID = "rbxassetid://9399883452",
			Rarity = "Common",
			Crate = 1
		},
		["White Stripes"] = {
			TextureID = "rbxassetid://9399890039",
			Rarity = "Common",
			Crate = 1
		},
		Venom = {
			TextureID = "rbxassetid://9399880968",
			Rarity = "Rare",
			Crate = 1
		},
		["Red Tiger"] = {
			TextureID = "rbxassetid://9399886010",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Red"] = {
			TextureID = "rbxassetid://9399899904",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Yellow"] = {
			TextureID = "rbxassetid://9399901738",
			Rarity = "Rare",
			Crate = 1
		},
		["Pink Fuchsia"] = {
			TextureID = "rbxassetid://9399892203",
			Rarity = "Epic",
			Crate = 1
		},
		Patriot = {
			TextureID = "rbxassetid://9399897656",
			Rarity = "Epic",
			Crate = 1
		},
		Glassy = {
			TextureID = "rbxassetid://9399907224",
			Rarity = "Epic",
			Crate = 1
		},
		["Red Hot"] = {
			TextureID = "rbxassetid://9399866877",
			Rarity = "Epic",
			Crate = 1
		},
		Matrix = {
			TextureID = "rbxassetid://9399894480",
			Rarity = "Legendary",
			Crate = 1
		},
		Galaxy = {
			TextureID = "rbxassetid://9399887933",
			Rarity = "Legendary",
			Crate = 999
		},
		Inferno = {
			TextureID = "rbxassetid://9399878713",
			Rarity = "Legendary",
			Crate = 999
		},
		Luck = {
			TextureID = "rbxassetid://12805653252",
			Rarity = "Legendary",
			Crate = 1
		},
		["Purple Yellow Wrap"] = {
			TextureID = "rbxassetid://11698324470",
			Rarity = "Common",
			Crate = 3
		},
		["Blue Wrap"] = {
			TextureID = "rbxassetid://11698322674",
			Rarity = "Rare",
			Crate = 3
		},
		["Christmas Wrap"] = {
			TextureID = "rbxassetid://11698320640",
			Rarity = "Epic",
			Crate = 3
		},
		["Snow Wrap"] = {
			TextureID = "rbxassetid://11698328153",
			Rarity = "Legendary",
			Crate = 3
		}
	},
	["[LMG]"] = {
		Valentine = {
			TextureID = "rbxassetid://12114906111",
			Rarity = "Exclusive",
			BorderColor = t
		},
		Shadow = {
			Rarity = "Exclusive",
			TextureID = script.Meshes.Shadow.LMGGhost,
			CFrame = CFrame.new(0.374502182, -0.25, -0.25, -1, 0, -1.31134158e-7, 0, 1, 0, 1.31134158e-7, 0, -1),
			BorderColor = t4
		},
		["Battleworn Green"] = {
			TextureID = "rbxassetid://8205498477",
			Rarity = "Common"
		},
		["Battleworn Red"] = {
			TextureID = "rbxassetid://8205510598",
			Rarity = "Common"
		},
		["Battleworn Orange"] = {
			TextureID = "rbxassetid://8205517033",
			Rarity = "Common"
		},
		["Battleworn Purple"] = {
			TextureID = "rbxassetid://8205505332",
			Rarity = "Common"
		},
		["Battleworn Pink"] = {
			TextureID = "rbxassetid://8205523035",
			Rarity = "Common"
		},
		Danger = {
			TextureID = "rbxassetid://8205558639",
			Rarity = "Rare"
		},
		["Black & White"] = {
			TextureID = "rbxassetid://8205575208",
			Rarity = "Rare"
		},
		Future = {
			TextureID = "rbxassetid://8205585472",
			Rarity = "Rare"
		},
		Icey = {
			TextureID = "rbxassetid://8205620131",
			Rarity = "Epic"
		},
		Biohazard = {
			TextureID = "rbxassetid://8205697183",
			Rarity = "Epic"
		},
		["Red Death"] = {
			TextureID = "rbxassetid://8205713344",
			Rarity = "Legendary"
		},
		["Gold Glory"] = {
			TextureID = "rbxassetid://8205719479",
			Rarity = "Legendary"
		},
		["Jungle Blaster"] = {
			TextureID = "rbxassetid://9400157516",
			Rarity = "Common",
			Crate = 1
		},
		["1984"] = {
			TextureID = "rbxassetid://9400165161",
			Rarity = "Common",
			Crate = 1
		},
		["White Stripes"] = {
			TextureID = "rbxassetid://9400173576",
			Rarity = "Common",
			Crate = 1
		},
		Venom = {
			TextureID = "rbxassetid://9400162704",
			Rarity = "Rare",
			Crate = 1
		},
		["Red Tiger"] = {
			TextureID = "rbxassetid://9400167413",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Red"] = {
			TextureID = "rbxassetid://9400184078",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Yellow"] = {
			TextureID = "rbxassetid://9400186284",
			Rarity = "Rare",
			Crate = 1
		},
		["Pink Fuchsia"] = {
			TextureID = "rbxassetid://9400176153",
			Rarity = "Epic",
			Crate = 1
		},
		Patriot = {
			TextureID = "rbxassetid://9400182123",
			Rarity = "Epic",
			Crate = 1
		},
		Glassy = {
			TextureID = "rbxassetid://9400188666",
			Rarity = "Epic",
			Crate = 1
		},
		["Red Hot"] = {
			TextureID = "rbxassetid://9399928853",
			Rarity = "Epic",
			Crate = 1
		},
		Matrix = {
			TextureID = "rbxassetid://9400178599",
			Rarity = "Legendary",
			Crate = 1
		},
		Galaxy = {
			TextureID = "rbxassetid://9400170566",
			Rarity = "Legendary",
			Crate = 999
		},
		Inferno = {
			TextureID = "rbxassetid://9400160302",
			Rarity = "Legendary",
			Crate = 999
		},
		Luck = {
			TextureID = "rbxassetid://12805709973",
			Rarity = "Legendary",
			Crate = 1
		},
		["Purple Yellow Wrap"] = {
			TextureID = "rbxassetid://11698342231",
			Rarity = "Common",
			Crate = 3
		},
		["Blue Wrap"] = {
			TextureID = "rbxassetid://11698339260",
			Rarity = "Rare",
			Crate = 3
		},
		["Christmas Wrap"] = {
			TextureID = "rbxassetid://11698336424",
			Rarity = "Epic",
			Crate = 3
		},
		["Snow Wrap"] = {
			TextureID = "rbxassetid://11698345931",
			Rarity = "Legendary",
			Crate = 3
		}
	},
	["[Flamethrower]"] = {
		Valentine = {
			TextureID = "rbxassetid://12114451976",
			Rarity = "Exclusive",
			BorderColor = t
		},
		Shadow = {
			Rarity = "Exclusive",
			TextureID = script.Meshes.Shadow.FlamethrowerGhost,
			CFrame = CFrame.new(-0.219947815, 0.339559376, 0.000274658203, 1, 0, 0, 0, 1, 0, 0, 0, 1),
			BorderColor = t4
		},
		["Battleworn Green"] = {
			TextureID = "rbxassetid://8205935393",
			Rarity = "Common"
		},
		["Battleworn Silver"] = {
			TextureID = "rbxassetid://8205943484",
			Rarity = "Common"
		},
		["Battleworn Orange"] = {
			TextureID = "rbxassetid://8205948312",
			Rarity = "Common"
		},
		["Battleworn Purple"] = {
			TextureID = "rbxassetid://8205939544",
			Rarity = "Common"
		},
		["Battleworn Pink"] = {
			TextureID = "rbxassetid://8206047590",
			Rarity = "Common"
		},
		Danger = {
			TextureID = "rbxassetid://8206051335",
			Rarity = "Rare"
		},
		["Black & White"] = {
			TextureID = "rbxassetid://8213235948",
			Rarity = "Rare"
		},
		Future = {
			TextureID = "rbxassetid://8206268974",
			Rarity = "Rare"
		},
		Icey = {
			TextureID = "rbxassetid://8206347935",
			Rarity = "Epic"
		},
		Biohazard = {
			TextureID = "rbxassetid://8206488418",
			Rarity = "Epic"
		},
		["Red Death"] = {
			TextureID = "rbxassetid://8206707126",
			Rarity = "Legendary"
		},
		["Gold Glory"] = {
			TextureID = "rbxassetid://8208010648",
			Rarity = "Legendary"
		},
		["Jungle Blaster"] = {
			TextureID = "rbxassetid://9400231739",
			Rarity = "Common",
			Crate = 1
		},
		["1984"] = {
			TextureID = "rbxassetid://9400536953",
			Rarity = "Common",
			Crate = 1
		},
		["White Stripes"] = {
			TextureID = "rbxassetid://9400569162",
			Rarity = "Common",
			Crate = 1
		},
		Venom = {
			TextureID = "rbxassetid://9400520290",
			Rarity = "Rare",
			Crate = 1
		},
		["Red Tiger"] = {
			TextureID = "rbxassetid://9400550556",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Red"] = {
			TextureID = "rbxassetid://9400770169",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Yellow"] = {
			TextureID = "rbxassetid://9400778632",
			Rarity = "Rare",
			Crate = 1
		},
		["Pink Fuchsia"] = {
			TextureID = "rbxassetid://9400576948",
			Rarity = "Epic",
			Crate = 1
		},
		Patriot = {
			TextureID = "rbxassetid://9400735643",
			Rarity = "Epic",
			Crate = 1
		},
		Glassy = {
			TextureID = "rbxassetid://9400780662",
			Rarity = "Epic",
			Crate = 1
		},
		["Red Hot"] = {
			TextureID = "rbxassetid://9400200285",
			Rarity = "Epic",
			Crate = 1
		},
		Matrix = {
			TextureID = "rbxassetid://9400582867",
			Rarity = "Legendary",
			Crate = 1
		},
		Galaxy = {
			TextureID = "rbxassetid://9400558000",
			Rarity = "Legendary",
			Crate = 999
		},
		Inferno = {
			TextureID = "rbxassetid://9400503673",
			Rarity = "Legendary",
			Crate = 999
		},
		Luck = {
			TextureID = "rbxassetid://12805759408",
			Rarity = "Legendary",
			Crate = 1
		},
		["Purple Yellow Wrap"] = {
			TextureID = "rbxassetid://11698374020",
			Rarity = "Common",
			Crate = 3
		},
		["Blue Wrap"] = {
			TextureID = "rbxassetid://11698368556",
			Rarity = "Rare",
			Crate = 3
		},
		["Christmas Wrap"] = {
			TextureID = "rbxassetid://11698359790",
			Rarity = "Epic",
			Crate = 3
		},
		["Snow Wrap"] = {
			TextureID = "rbxassetid://11698381683",
			Rarity = "Legendary",
			Crate = 3
		}
	},
	["[Double-Barrel SG]"] = {
		Valentine = {
			TextureID = "rbxassetid://12114956009",
			Rarity = "Exclusive",
			BorderColor = t
		},
		Shadow = {
			Rarity = "Exclusive",
			TextureID = script.Meshes.Shadow.DoubleBGhost,
			CFrame = CFrame.new(0.0250015259, -0.077037394, 0, 1, 0, 0, 0, 0.999998331, 0, 0, 0, 1),
			BorderColor = t4
		},
		["DH-Stars"] = {
			TextureID = "rbxassetid://9379871038",
			Rarity = "Exclusive"
		},
		["Battleworn Green"] = {
			TextureID = "rbxassetid://8212275962",
			Rarity = "Common"
		},
		["Battleworn Silver"] = {
			TextureID = "rbxassetid://8212286567",
			Rarity = "Common"
		},
		["Battleworn Orange"] = {
			TextureID = "rbxassetid://8212282697",
			Rarity = "Common"
		},
		["Battleworn Purple"] = {
			TextureID = "rbxassetid://8212279414",
			Rarity = "Common"
		},
		["Battleworn Pink"] = {
			TextureID = "rbxassetid://8212290557",
			Rarity = "Common"
		},
		Danger = {
			TextureID = "rbxassetid://8212316849",
			Rarity = "Rare"
		},
		["Black & White"] = {
			TextureID = "rbxassetid://8213280304",
			Rarity = "Rare"
		},
		Future = {
			TextureID = "rbxassetid://8212323155",
			Rarity = "Rare"
		},
		Icey = {
			TextureID = "rbxassetid://8212348203",
			Rarity = "Epic"
		},
		Biohazard = {
			TextureID = "rbxassetid://8212375936",
			Rarity = "Epic"
		},
		["Red Death"] = {
			TextureID = "rbxassetid://8212384179",
			Rarity = "Legendary"
		},
		["Gold Glory"] = {
			TextureID = "rbxassetid://8212394280",
			Rarity = "Legendary"
		},
		["Jungle Blaster"] = {
			TextureID = "rbxassetid://9401115062",
			Rarity = "Common",
			Crate = 1
		},
		["1984"] = {
			TextureID = "rbxassetid://9401429541",
			Rarity = "Common",
			Crate = 1
		},
		["White Stripes"] = {
			TextureID = "rbxassetid://9401449568",
			Rarity = "Common",
			Crate = 1
		},
		Venom = {
			TextureID = "rbxassetid://9401418244",
			Rarity = "Rare",
			Crate = 1
		},
		["Red Tiger"] = {
			TextureID = "rbxassetid://9401436298",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Red"] = {
			TextureID = "rbxassetid://9401505985",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Yellow"] = {
			TextureID = "rbxassetid://9401510373",
			Rarity = "Rare",
			Crate = 1
		},
		["Pink Fuchsia"] = {
			TextureID = "rbxassetid://9401454599",
			Rarity = "Epic",
			Crate = 1
		},
		Patriot = {
			TextureID = "rbxassetid://9401462565",
			Rarity = "Epic",
			Crate = 1
		},
		Glassy = {
			TextureID = "rbxassetid://9401514811",
			Rarity = "Epic",
			Crate = 1
		},
		["Red Hot"] = {
			TextureID = "rbxassetid://9400904953",
			Rarity = "Epic",
			Crate = 1
		},
		Matrix = {
			TextureID = "rbxassetid://9401457713",
			Rarity = "Legendary",
			Crate = 1
		},
		Galaxy = {
			TextureID = "rbxassetid://9401441647",
			Rarity = "Legendary",
			Crate = 999
		},
		Inferno = {
			TextureID = "rbxassetid://9401416743",
			Rarity = "Legendary",
			Crate = 999
		},
		Fish = {
			TextureID = "rbxassetid://11982219253",
			Rarity = "Legendary",
			Crate = 1
		},
		Luck = {
			TextureID = "rbxassetid://12805836044",
			Rarity = "Legendary",
			Crate = 1
		},
		["Golden Age"] = {
			Rarity = "Legendary",
			Crate = 999,
			TextureID = script.Meshes.GoldenAge["Double Barrel"],
			CFrame = CFrame.new(-0.00664520264, 0.0538104773, 0.0124816895, -1, 4.89858741e-16, 7.98081238e-23, 4.89858741e-16, 1, 3.2584137e-7, 7.98081238e-23, 3.2584137e-7, -1)
		},
		Dragon = {
			Rarity = "Legendary",
			Crate = 999,
			TextureID = script.Meshes.Dragon.DBDragon,
			CFrame = CFrame.new(-0.123794556, 0.0481165648, 0.00048828125, 7.14693442e-7, 3.13283705e-10, 1, -4.56658222e-9, 1, -3.13281678e-10, -1, -4.56658533e-9, 7.14693442e-7)
		},
		Heaven = {
			Rarity = "Legendary",
			Crate = 999,
			TextureID = script.Meshes.Heaven.DB,
			CFrame = CFrame.new(-0.0303955078, 0.022110641, 0.00296020508, -0.999997139, -7.05812226e-16, 7.85568618e-30, 7.05812226e-16, 0.999997139, -2.06501178e-14, 6.44518474e-30, 2.06501042e-14, -0.999999046)
		},
		["Purple Yellow Wrap"] = {
			TextureID = "rbxassetid://11698405675",
			Rarity = "Common",
			Crate = 3
		},
		["Blue Wrap"] = {
			TextureID = "rbxassetid://11698398802",
			Rarity = "Rare",
			Crate = 3
		},
		["Christmas Wrap"] = {
			TextureID = "rbxassetid://11698395299",
			Rarity = "Epic",
			Crate = 3
		},
		["Snow Wrap"] = {
			TextureID = "rbxassetid://11698411164",
			Rarity = "Legendary",
			Crate = 3
		}
	},
	["[Drum-Shotgun]"] = {
		["Jungle Blaster"] = {
			TextureID = "rbxassetid://16689483120",
			Rarity = "Common",
			Crate = 1
		},
		["1984"] = {
			TextureID = "rbxassetid://16689465255",
			Rarity = "Common",
			Crate = 1
		},
		["Light Camo"] = {
			TextureID = "rbxassetid://16689491845",
			Rarity = "Common",
			Crate = 1
		},
		["Battleworn Green"] = {
			TextureID = "rbxassetid://16677029205",
			Rarity = "Common",
			Crate = 1
		},
		["Battleworn Blue"] = {
			TextureID = "rbxassetid://16677041651",
			Rarity = "Common",
			Crate = 1
		},
		["Battleworn Orange"] = {
			TextureID = "rbxassetid://16677121846",
			Rarity = "Common",
			Crate = 1
		},
		["Battleworn Purple"] = {
			TextureID = "rbxassetid://16677050965",
			Rarity = "Common",
			Crate = 1
		},
		["Battleworn Pink"] = {
			TextureID = "rbxassetid://16677013306",
			Rarity = "Common",
			Crate = 1
		},
		["Battleworn Red"] = {
			TextureID = "rbxassetid://16677055685",
			Rarity = "Common",
			Crate = 1
		},
		["Black White"] = {
			TextureID = "rbxassetid://16677918724",
			Rarity = "Rare",
			Crate = 1
		},
		Rainbow = {
			TextureID = "rbxassetid://16677272911",
			Rarity = "Rare",
			Crate = 1
		},
		["Red Death"] = {
			TextureID = "rbxassetid://16677149439",
			Rarity = "Rare",
			Crate = 1
		},
		["Purple Yellow Wrap"] = {
			TextureID = "rbxassetid://16677910627",
			Rarity = "Common",
			Crate = 1
		},
		Icey = {
			TextureID = "rbxassetid://16677229978",
			Rarity = "Epic",
			Crate = 1
		},
		Patriot = {
			TextureID = "rbxassetid://16689431385",
			Rarity = "Epic",
			Crate = 1
		},
		["Pink Fuchsia"] = {
			TextureID = "rbxassetid://16689527835",
			Rarity = "Epic",
			Crate = 1
		},
		["Gold Glory"] = {
			TextureID = "rbxassetid://16677186951",
			Rarity = "Epic",
			Crate = 1
		},
		Galaxy = {
			TextureID = "rbxassetid://16677641392",
			Rarity = "Legendary",
			Crate = 1
		},
		Inferno = {
			TextureID = "rbxassetid://16689348102",
			Rarity = "Legendary",
			Crate = 1
		},
		Luck = {
			TextureID = "rbxassetid://16689728694",
			Rarity = "Legendary",
			Crate = 1
		}
	},
	["[Glock]"] = {
		Valentine = {
			TextureID = "rbxassetid://12115024879",
			Rarity = "Exclusive",
			BorderColor = t
		},
		Shadow = {
			Rarity = "Exclusive",
			TextureID = script.Meshes.Shadow.GlockGhost,
			CFrame = CFrame.new(0, 0, -0.200004578, 1, 0, 4.37113883e-8, 0, 1, 0, -4.37113883e-8, 0, 1),
			BorderColor = t4
		},
		["Battleworn Green"] = {
			TextureID = "rbxassetid://8212444417",
			Rarity = "Common"
		},
		["Battleworn Lilac"] = {
			TextureID = "rbxassetid://8212451534",
			Rarity = "Common"
		},
		["Battleworn Orange"] = {
			TextureID = "rbxassetid://8212455391",
			Rarity = "Common"
		},
		["Battleworn Purple"] = {
			TextureID = "rbxassetid://8212448336",
			Rarity = "Common"
		},
		["Battleworn Pink"] = {
			TextureID = "rbxassetid://8212459430",
			Rarity = "Common"
		},
		Danger = {
			TextureID = "rbxassetid://8212481264",
			Rarity = "Rare"
		},
		["Black & White"] = {
			TextureID = "rbxassetid://8213282241",
			Rarity = "Rare"
		},
		Future = {
			TextureID = "rbxassetid://8212487510",
			Rarity = "Rare"
		},
		Icey = {
			TextureID = "rbxassetid://8212534706",
			Rarity = "Epic"
		},
		Biohazard = {
			TextureID = "rbxassetid://8212630941",
			Rarity = "Epic"
		},
		["Red Death"] = {
			TextureID = "rbxassetid://8212637463",
			Rarity = "Legendary"
		},
		["Gold Glory"] = {
			TextureID = "rbxassetid://8212667115",
			Rarity = "Legendary"
		},
		["Jungle Blaster"] = {
			TextureID = "rbxassetid://9401623473",
			Rarity = "Common",
			Crate = 1
		},
		["1984"] = {
			TextureID = "rbxassetid://9401696528",
			Rarity = "Common",
			Crate = 1
		},
		["White Stripes"] = {
			TextureID = "rbxassetid://9401719450",
			Rarity = "Common",
			Crate = 1
		},
		Venom = {
			TextureID = "rbxassetid://9401683246",
			Rarity = "Rare",
			Crate = 1
		},
		["Red Tiger"] = {
			TextureID = "rbxassetid://9401714006",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Red"] = {
			TextureID = "rbxassetid://9401747845",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Yellow"] = {
			TextureID = "rbxassetid://9401750648",
			Rarity = "Rare",
			Crate = 1
		},
		["Pink Fuchsia"] = {
			TextureID = "rbxassetid://9401723658",
			Rarity = "Epic",
			Crate = 1
		},
		Patriot = {
			TextureID = "rbxassetid://9401734730",
			Rarity = "Epic",
			Crate = 1
		},
		Glassy = {
			TextureID = "rbxassetid://9401756373",
			Rarity = "Epic",
			Crate = 1
		},
		["Red Hot"] = {
			TextureID = "rbxassetid://9401611034",
			Rarity = "Epic",
			Crate = 1
		},
		Matrix = {
			TextureID = "rbxassetid://9401727978",
			Rarity = "Legendary",
			Crate = 1
		},
		Galaxy = {
			TextureID = "rbxassetid://9401709916",
			Rarity = "Legendary",
			Crate = 999
		},
		Inferno = {
			TextureID = "rbxassetid://9401670081",
			Rarity = "Legendary",
			Crate = 999
		},
		Luck = {
			TextureID = "rbxassetid://12805896214",
			Rarity = "Legendary",
			Crate = 1
		},
		["Purple Yellow Wrap"] = {
			TextureID = "rbxassetid://11698428136",
			Rarity = "Common",
			Crate = 3
		},
		["Blue Wrap"] = {
			TextureID = "rbxassetid://11698455542",
			Rarity = "Rare",
			Crate = 3
		},
		["Christmas Wrap"] = {
			TextureID = "rbxassetid://11698421659",
			Rarity = "Epic",
			Crate = 3
		},
		["Snow Wrap"] = {
			TextureID = "rbxassetid://11698450494",
			Rarity = "Legendary",
			Crate = 3
		}
	},
	["[Silencer]"] = {
		Valentine = {
			TextureID = "rbxassetid://12115024879",
			Rarity = "Exclusive",
			BorderColor = t
		},
		Shadow = {
			Rarity = "Exclusive",
			TextureID = script.Meshes.Shadow.GlockGhost,
			CFrame = CFrame.new(0, 0, -0.200004578, 1, 0, 4.37113883e-8, 0, 1, 0, -4.37113883e-8, 0, 1),
			BorderColor = t4
		},
		["Battleworn Green"] = {
			TextureID = "rbxassetid://8212444417",
			Rarity = "Common"
		},
		["Battleworn Lilac"] = {
			TextureID = "rbxassetid://8212451534",
			Rarity = "Common"
		},
		["Battleworn Orange"] = {
			TextureID = "rbxassetid://8212455391",
			Rarity = "Common"
		},
		["Battleworn Purple"] = {
			TextureID = "rbxassetid://8212448336",
			Rarity = "Common"
		},
		["Battleworn Pink"] = {
			TextureID = "rbxassetid://8212459430",
			Rarity = "Common"
		},
		Danger = {
			TextureID = "rbxassetid://8212481264",
			Rarity = "Rare"
		},
		["Black & White"] = {
			TextureID = "rbxassetid://8213282241",
			Rarity = "Rare"
		},
		Future = {
			TextureID = "rbxassetid://8212487510",
			Rarity = "Rare"
		},
		Icey = {
			TextureID = "rbxassetid://8212534706",
			Rarity = "Epic"
		},
		Biohazard = {
			TextureID = "rbxassetid://8212630941",
			Rarity = "Epic"
		},
		["Red Death"] = {
			TextureID = "rbxassetid://8212637463",
			Rarity = "Legendary"
		},
		["Gold Glory"] = {
			TextureID = "rbxassetid://8212667115",
			Rarity = "Legendary"
		},
		["Jungle Blaster"] = {
			TextureID = "rbxassetid://9401623473",
			Rarity = "Common",
			Crate = 1
		},
		["1984"] = {
			TextureID = "rbxassetid://9401696528",
			Rarity = "Common",
			Crate = 1
		},
		["White Stripes"] = {
			TextureID = "rbxassetid://9401719450",
			Rarity = "Common",
			Crate = 1
		},
		Venom = {
			TextureID = "rbxassetid://9401683246",
			Rarity = "Rare",
			Crate = 1
		},
		["Red Tiger"] = {
			TextureID = "rbxassetid://9401714006",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Red"] = {
			TextureID = "rbxassetid://9401747845",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Yellow"] = {
			TextureID = "rbxassetid://9401750648",
			Rarity = "Rare",
			Crate = 1
		},
		["Pink Fuchsia"] = {
			TextureID = "rbxassetid://9401723658",
			Rarity = "Epic",
			Crate = 1
		},
		Patriot = {
			TextureID = "rbxassetid://9401734730",
			Rarity = "Epic",
			Crate = 1
		},
		Glassy = {
			TextureID = "rbxassetid://9401756373",
			Rarity = "Epic",
			Crate = 1
		},
		["Red Hot"] = {
			TextureID = "rbxassetid://9401611034",
			Rarity = "Epic",
			Crate = 1
		},
		Matrix = {
			TextureID = "rbxassetid://9401727978",
			Rarity = "Legendary",
			Crate = 1
		},
		Galaxy = {
			TextureID = "rbxassetid://9401709916",
			Rarity = "Legendary",
			Crate = 999
		},
		Inferno = {
			TextureID = "rbxassetid://9401670081",
			Rarity = "Legendary",
			Crate = 999
		},
		Luck = {
			TextureID = "rbxassetid://12805896214",
			Rarity = "Legendary",
			Crate = 1
		},
		["Purple Yellow Wrap"] = {
			TextureID = "rbxassetid://11698428136",
			Rarity = "Common",
			Crate = 3
		},
		["Blue Wrap"] = {
			TextureID = "rbxassetid://11698455542",
			Rarity = "Rare",
			Crate = 3
		},
		["Christmas Wrap"] = {
			TextureID = "rbxassetid://11698421659",
			Rarity = "Epic",
			Crate = 3
		},
		["Snow Wrap"] = {
			TextureID = "rbxassetid://11698450494",
			Rarity = "Legendary",
			Crate = 3
		}
	},
	["[AUG]"] = {
		Valentine = {
			TextureID = "rbxassetid://12115122137",
			Rarity = "Exclusive",
			BorderColor = t
		},
		Shadow = {
			Rarity = "Exclusive",
			TextureID = script.Meshes.Shadow.AUGGhost,
			CFrame = CFrame.new(-7.62939453e-6, 0.0499991775, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
			BorderColor = t4
		},
		["Battleworn Green"] = {
			TextureID = "rbxassetid://8212698585",
			Rarity = "Common"
		},
		["Battleworn Red"] = {
			TextureID = "rbxassetid://8212702975",
			Rarity = "Common"
		},
		["Battleworn Orange"] = {
			TextureID = "rbxassetid://8212708853",
			Rarity = "Common"
		},
		["Battleworn Silver"] = {
			TextureID = "rbxassetid://8212718221",
			Rarity = "Common"
		},
		["Battleworn Purple"] = {
			TextureID = "rbxassetid://8212740914",
			Rarity = "Common"
		},
		["Battleworn Pink"] = {
			TextureID = "rbxassetid://8212725557",
			Rarity = "Common"
		},
		Danger = {
			TextureID = "rbxassetid://8212747403",
			Rarity = "Rare"
		},
		["Black & White"] = {
			TextureID = "rbxassetid://8213284596",
			Rarity = "Rare"
		},
		Future = {
			TextureID = "rbxassetid://8212749719",
			Rarity = "Rare"
		},
		Icey = {
			TextureID = "rbxassetid://8212763285",
			Rarity = "Epic"
		},
		Biohazard = {
			TextureID = "rbxassetid://8212784351",
			Rarity = "Epic"
		},
		["Red Death"] = {
			TextureID = "rbxassetid://8212802637",
			Rarity = "Legendary"
		},
		["Gold Glory"] = {
			TextureID = "rbxassetid://8212809463",
			Rarity = "Legendary"
		},
		["Jungle Blaster"] = {
			TextureID = "rbxassetid://9401790525",
			Rarity = "Common",
			Crate = 1
		},
		["1984"] = {
			TextureID = "rbxassetid://9401825845",
			Rarity = "Common",
			Crate = 1
		},
		["White Stripes"] = {
			TextureID = "rbxassetid://9401844534",
			Rarity = "Common",
			Crate = 1
		},
		Venom = {
			TextureID = "rbxassetid://9401812015",
			Rarity = "Rare",
			Crate = 1
		},
		["Red Tiger"] = {
			TextureID = "rbxassetid://9401836335",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Red"] = {
			TextureID = "rbxassetid://9401873003",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Yellow"] = {
			TextureID = "rbxassetid://9401877388",
			Rarity = "Rare",
			Crate = 1
		},
		["Pink Fuchsia"] = {
			TextureID = "rbxassetid://9401850278",
			Rarity = "Epic",
			Crate = 1
		},
		Patriot = {
			TextureID = "rbxassetid://9401860175",
			Rarity = "Epic",
			Crate = 1
		},
		Glassy = {
			TextureID = "rbxassetid://9401880668",
			Rarity = "Epic",
			Crate = 1
		},
		["Red Hot"] = {
			TextureID = "rbxassetid://9401784838",
			Rarity = "Epic",
			Crate = 1
		},
		Matrix = {
			TextureID = "rbxassetid://9401855319",
			Rarity = "Legendary",
			Crate = 1
		},
		Galaxy = {
			TextureID = "rbxassetid://9401832956",
			Rarity = "Legendary",
			Crate = 999
		},
		Inferno = {
			TextureID = "rbxassetid://9401802930",
			Rarity = "Legendary",
			Crate = 999
		},
		Luck = {
			TextureID = "rbxassetid://12806062046",
			Rarity = "Legendary",
			Crate = 1
		},
		["Purple Yellow Wrap"] = {
			TextureID = "rbxassetid://11698517061",
			Rarity = "Common",
			Crate = 3
		},
		["Blue Wrap"] = {
			TextureID = "rbxassetid://11698514224",
			Rarity = "Rare",
			Crate = 3
		},
		["Christmas Wrap"] = {
			TextureID = "rbxassetid://11698511107",
			Rarity = "Epic",
			Crate = 3
		},
		["Snow Wrap"] = {
			TextureID = "rbxassetid://11698520432",
			Rarity = "Legendary",
			Crate = 3
		}
	},
	["[AR]"] = {
		Valentine = {
			TextureID = "rbxassetid://12115236401",
			Rarity = "Exclusive",
			BorderColor = t
		},
		Shadow = {
			Rarity = "Exclusive",
			TextureID = script.Meshes.Shadow.ARGhost,
			CFrame = CFrame.new(0.116256714, 0.0750004649, 0.0000610351562, 1, 0, 0, 0, 1, 0, 0, 0, 1),
			BorderColor = t4
		},
		Halloween = {
			TextureID = "rbxassetid://11241216355",
			Rarity = "Exclusive"
		},
		["Battleworn Green"] = {
			TextureID = "rbxassetid://8212952678",
			Rarity = "Common"
		},
		["Battleworn Red"] = {
			TextureID = "rbxassetid://8212959581",
			Rarity = "Common"
		},
		["Battleworn Orange"] = {
			TextureID = "rbxassetid://8212975065",
			Rarity = "Common"
		},
		["Battleworn Blue"] = {
			TextureID = "rbxassetid://8212972476",
			Rarity = "Common"
		},
		["Battleworn Purple"] = {
			TextureID = "rbxassetid://8212955941",
			Rarity = "Common"
		},
		["Battleworn Pink"] = {
			TextureID = "rbxassetid://8212991595",
			Rarity = "Common"
		},
		Danger = {
			TextureID = "rbxassetid://8213019535",
			Rarity = "Rare"
		},
		["Black & White"] = {
			TextureID = "rbxassetid://8213155212",
			Rarity = "Rare"
		},
		Future = {
			TextureID = "rbxassetid://8213025576",
			Rarity = "Rare"
		},
		Icey = {
			TextureID = "rbxassetid://8213028694",
			Rarity = "Epic"
		},
		Biohazard = {
			TextureID = "rbxassetid://8213165917",
			Rarity = "Epic"
		},
		["Red Death"] = {
			TextureID = "rbxassetid://8213168054",
			Rarity = "Legendary"
		},
		["Gold Glory"] = {
			TextureID = "rbxassetid://8213175568",
			Rarity = "Legendary"
		},
		["Jungle Blaster"] = {
			TextureID = "rbxassetid://9401951892",
			Rarity = "Common",
			Crate = 1
		},
		["1984"] = {
			TextureID = "rbxassetid://9401997867",
			Rarity = "Common",
			Crate = 1
		},
		["White Stripes"] = {
			TextureID = "rbxassetid://9402011516",
			Rarity = "Common",
			Crate = 1
		},
		Venom = {
			TextureID = "rbxassetid://9401985175",
			Rarity = "Rare",
			Crate = 1
		},
		["Red Tiger"] = {
			TextureID = "rbxassetid://9402003717",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Red"] = {
			TextureID = "rbxassetid://9402044786",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Yellow"] = {
			TextureID = "rbxassetid://9402049161",
			Rarity = "Rare",
			Crate = 1
		},
		["Pink Fuchsia"] = {
			TextureID = "rbxassetid://9402014215",
			Rarity = "Epic",
			Crate = 1
		},
		Patriot = {
			TextureID = "rbxassetid://9402025791",
			Rarity = "Epic",
			Crate = 1
		},
		Glassy = {
			TextureID = "rbxassetid://9402055602",
			Rarity = "Epic",
			Crate = 1
		},
		["Red Hot"] = {
			TextureID = "rbxassetid://9401937265",
			Rarity = "Epic",
			Crate = 1
		},
		Matrix = {
			TextureID = "rbxassetid://9402023983",
			Rarity = "Legendary",
			Crate = 1
		},
		Galaxy = {
			TextureID = "rbxassetid://9402007158",
			Rarity = "Legendary",
			Crate = 999
		},
		Inferno = {
			TextureID = "rbxassetid://9401972413",
			Rarity = "Legendary",
			Crate = 999
		},
		Luck = {
			TextureID = "rbxassetid://12806134043",
			Rarity = "Legendary",
			Crate = 1
		},
		["Purple Yellow Wrap"] = {
			TextureID = "rbxassetid://11698536498",
			Rarity = "Common",
			Crate = 3
		},
		["Blue Wrap"] = {
			TextureID = "rbxassetid://11698534667",
			Rarity = "Rare",
			Crate = 3
		},
		["Christmas Wrap"] = {
			TextureID = "rbxassetid://11698532205",
			Rarity = "Epic",
			Crate = 3
		},
		["Snow Wrap"] = {
			TextureID = "rbxassetid://11698542283",
			Rarity = "Legendary",
			Crate = 3
		}
	},
	["[SilencerAR]"] = {
		Valentine = {
			TextureID = "rbxassetid://12115236401",
			Rarity = "Exclusive",
			BorderColor = t
		},
		Shadow = {
			Rarity = "Exclusive",
			TextureID = script.Meshes.Shadow.ARGhost,
			CFrame = CFrame.new(0.116256714, 0.0750004649, 0.0000610351562, 1, 0, 0, 0, 1, 0, 0, 0, 1),
			BorderColor = t4
		},
		["Battleworn Green"] = {
			TextureID = "rbxassetid://8212952678",
			Rarity = "Common"
		},
		["Battleworn Red"] = {
			TextureID = "rbxassetid://8212959581",
			Rarity = "Common"
		},
		["Battleworn Orange"] = {
			TextureID = "rbxassetid://8212975065",
			Rarity = "Common"
		},
		["Battleworn Blue"] = {
			TextureID = "rbxassetid://8212972476",
			Rarity = "Common"
		},
		["Battleworn Purple"] = {
			TextureID = "rbxassetid://8212955941",
			Rarity = "Common"
		},
		["Battleworn Pink"] = {
			TextureID = "rbxassetid://8212991595",
			Rarity = "Common"
		},
		Danger = {
			TextureID = "rbxassetid://8213019535",
			Rarity = "Rare"
		},
		["Black & White"] = {
			TextureID = "rbxassetid://8213155212",
			Rarity = "Rare"
		},
		Future = {
			TextureID = "rbxassetid://8213025576",
			Rarity = "Rare"
		},
		Icey = {
			TextureID = "rbxassetid://8213028694",
			Rarity = "Epic"
		},
		Biohazard = {
			TextureID = "rbxassetid://8213165917",
			Rarity = "Epic"
		},
		["Red Death"] = {
			TextureID = "rbxassetid://8213168054",
			Rarity = "Legendary"
		},
		["Gold Glory"] = {
			TextureID = "rbxassetid://8213175568",
			Rarity = "Legendary"
		},
		["Jungle Blaster"] = {
			TextureID = "rbxassetid://9401951892",
			Rarity = "Common",
			Crate = 1
		},
		["1984"] = {
			TextureID = "rbxassetid://9401997867",
			Rarity = "Common",
			Crate = 1
		},
		["White Stripes"] = {
			TextureID = "rbxassetid://9402011516",
			Rarity = "Common",
			Crate = 1
		},
		Venom = {
			TextureID = "rbxassetid://9401985175",
			Rarity = "Rare",
			Crate = 1
		},
		["Red Tiger"] = {
			TextureID = "rbxassetid://9402003717",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Red"] = {
			TextureID = "rbxassetid://9402044786",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Yellow"] = {
			TextureID = "rbxassetid://9402049161",
			Rarity = "Rare",
			Crate = 1
		},
		["Pink Fuchsia"] = {
			TextureID = "rbxassetid://9402014215",
			Rarity = "Epic",
			Crate = 1
		},
		Patriot = {
			TextureID = "rbxassetid://9402025791",
			Rarity = "Epic",
			Crate = 1
		},
		Glassy = {
			TextureID = "rbxassetid://9402055602",
			Rarity = "Epic",
			Crate = 1
		},
		["Red Hot"] = {
			TextureID = "rbxassetid://9401937265",
			Rarity = "Epic",
			Crate = 1
		},
		Matrix = {
			TextureID = "rbxassetid://9402023983",
			Rarity = "Legendary",
			Crate = 1
		},
		Galaxy = {
			TextureID = "rbxassetid://9402007158",
			Rarity = "Legendary",
			Crate = 999
		},
		Inferno = {
			TextureID = "rbxassetid://9401972413",
			Rarity = "Legendary",
			Crate = 999
		},
		Luck = {
			TextureID = "rbxassetid://12806134043",
			Rarity = "Legendary",
			Crate = 1
		},
		["Purple Yellow Wrap"] = {
			TextureID = "rbxassetid://11698536498",
			Rarity = "Common",
			Crate = 3
		},
		["Blue Wrap"] = {
			TextureID = "rbxassetid://11698534667",
			Rarity = "Rare",
			Crate = 3
		},
		["Christmas Wrap"] = {
			TextureID = "rbxassetid://11698532205",
			Rarity = "Epic",
			Crate = 3
		},
		["Snow Wrap"] = {
			TextureID = "rbxassetid://11698542283",
			Rarity = "Legendary",
			Crate = 3
		}
	},
	["[AK47]"] = {
		Valentine = {
			TextureID = "rbxassetid://12115438326",
			Rarity = "Exclusive",
			BorderColor = t
		},
		Shadow = {
			Rarity = "Exclusive",
			TextureID = script.Meshes.Shadow.AK47Ghost,
			CFrame = CFrame.new(-0.750015259, 4.76837158e-7, -0.0000305175781, 1, 0, 0, 0, 1, 0, 0, 0, 1),
			BorderColor = t4
		},
		["Battleworn Green"] = {
			TextureID = "rbxassetid://8213540594",
			Rarity = "Common"
		},
		["Battleworn Red"] = {
			TextureID = "rbxassetid://8213544761",
			Rarity = "Common"
		},
		["Battleworn Orange"] = {
			TextureID = "rbxassetid://8213558744",
			Rarity = "Common"
		},
		["Battleworn Blue"] = {
			TextureID = "rbxassetid://8213551140",
			Rarity = "Common"
		},
		["Battleworn Purple"] = {
			TextureID = "rbxassetid://8213553838",
			Rarity = "Common"
		},
		["Battleworn Pink"] = {
			TextureID = "rbxassetid://8213556073",
			Rarity = "Common"
		},
		Danger = {
			TextureID = "rbxassetid://8213561927",
			Rarity = "Rare"
		},
		["Black & White"] = {
			TextureID = "rbxassetid://8213564638",
			Rarity = "Rare"
		},
		Icey = {
			TextureID = "rbxassetid://8213567693",
			Rarity = "Epic"
		},
		Biohazard = {
			TextureID = "rbxassetid://8213570295",
			Rarity = "Epic"
		},
		["Red Death"] = {
			TextureID = "rbxassetid://8213572965",
			Rarity = "Legendary"
		},
		["Gold Glory"] = {
			TextureID = "rbxassetid://8213606202",
			Rarity = "Legendary"
		},
		["Jungle Blaster"] = {
			TextureID = "rbxassetid://9402075015",
			Rarity = "Common",
			Crate = 1
		},
		["1984"] = {
			TextureID = "rbxassetid://9402123344",
			Rarity = "Common",
			Crate = 1
		},
		["White Stripes"] = {
			TextureID = "rbxassetid://9402137566",
			Rarity = "Common",
			Crate = 1
		},
		Venom = {
			TextureID = "rbxassetid://9402109360",
			Rarity = "Rare",
			Crate = 1
		},
		["Red Tiger"] = {
			TextureID = "rbxassetid://9402128607",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Red"] = {
			TextureID = "rbxassetid://9402165796",
			Rarity = "Rare",
			Crate = 1
		},
		["Premium Yellow"] = {
			TextureID = "rbxassetid://9402168602",
			Rarity = "Rare",
			Crate = 1
		},
		["Pink Fuchsia"] = {
			TextureID = "rbxassetid://9402143081",
			Rarity = "Epic",
			Crate = 1
		},
		Patriot = {
			TextureID = "rbxassetid://9402153356",
			Rarity = "Epic",
			Crate = 1
		},
		Glassy = {
			TextureID = "rbxassetid://9402177431",
			Rarity = "Epic",
			Crate = 1
		},
		["Red Hot"] = {
			TextureID = "rbxassetid://9368888318",
			Rarity = "Epic",
			Crate = 1
		},
		Matrix = {
			TextureID = "rbxassetid://9402147406",
			Rarity = "Legendary",
			Crate = 1
		},
		Galaxy = {
			TextureID = "rbxassetid://9402132929",
			Rarity = "Legendary",
			Crate = 999
		},
		Inferno = {
			TextureID = "rbxassetid://9402094255",
			Rarity = "Legendary",
			Crate = 999
		},
		Luck = {
			TextureID = "rbxassetid://12806176107",
			Rarity = "Legendary",
			Crate = 1
		},
		["Purple Yellow Wrap"] = {
			TextureID = "rbxassetid://11698565005",
			Rarity = "Common",
			Crate = 3
		},
		["Blue Wrap"] = {
			TextureID = "rbxassetid://11698561489",
			Rarity = "Rare",
			Crate = 3
		},
		["Christmas Wrap"] = {
			TextureID = "rbxassetid://11698558392",
			Rarity = "Epic",
			Crate = 3
		},
		["Snow Wrap"] = {
			TextureID = "rbxassetid://11698567925",
			Rarity = "Legendary",
			Crate = 3
		}
	},
	["[Flintlock]"] = {},
	["[Deagle]"] = {},
	["[Knife]"] = {
		["Love Kukri"] = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(0.650018692, 0.419342041, -0.0283660889, 0, 1, 0, 0, 0, -1, -1, 0, 0),
			BorderColor = t
		},
		Shadow = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(1.1250186, 0.0000305175781, 0.000396728516, 0, 1, 0, 1, 0, -4.37113883e-8, -4.37113883e-8, 0, -1),
			BorderColor = t4
		},
		Katar = {
			Rarity = "Common",
			Crate = 2,
			CFrame = CFrame.new(-0.555824697, -0.533429861, 0.0668983459, 0, 1, 0, 0, 0, 1, 1, 0, 0)
		},
		Kunai = {
			Rarity = "Common",
			Crate = 2,
			CFrame = CFrame.new(0.0728008747, 0.0431479923, 0.0373959541, 0, -1, 0, -0.99999994, 0, 0, 0, 0, -1)
		},
		Pink = {
			Rarity = "Common",
			Crate = 2,
			CFrame = CFrame.new(-0.200906992, -0.0210727006, -0.00665473938, 0, 1, 0, -0.99999994, 0, 0, 0, 0, 1)
		},
		["Screw Driver"] = {
			Rarity = "Common",
			Crate = 2,
			CFrame = CFrame.new(0.109568655, -0.0280584544, 0.000621795654, 0, 1, 0, 0, 0, -0.99999994, -1, 0, 0)
		},
		Kitchen = {
			Rarity = "Common",
			Crate = 2,
			CFrame = CFrame.new(0.0464496613, -0.208359778, -0.0175123215, 0, 0, -1, 0, 1, 0, 1, 0, 0)
		},
		Buster = {
			Rarity = "Rare",
			Crate = 2,
			CFrame = CFrame.new(0.284334183, -0.00799623132, 0.0138845444, 0, 1, 0, 0, 0, 1, 1, 0, 0)
		},
		Scissor = {
			Rarity = "Rare",
			Crate = 2,
			CFrame = CFrame.new(0.0672817826, 0.0748512968, -0.0330171585, -1, 0, 0, 0, -0.99999994, 0, 0, 0, 1)
		},
		Boxcutter = {
			Rarity = "Rare",
			Crate = 2,
			CFrame = CFrame.new(0.133508801, -0.0368869603, 0.0361539125, 1, 0, 0, 0, -1, 0, 0, 0, -1)
		},
		["Bat Sharp"] = {
			Rarity = "Epic",
			Crate = 2,
			CFrame = CFrame.new(0.0205659866, 0.0712812394, -0.0301570892, 1, 0, 0, 0, -0.99999994, 0, 0, 0, -1)
		},
		["Red Tiger"] = {
			Rarity = "Epic",
			Crate = 2,
			CFrame = CFrame.new(0.176477551, 0.0276881456, 0.0265624225, 0, 1, 0, -1, 0, 0, 0, 0, 1)
		},
		["Golden Age Tanto"] = {
			Rarity = "Legendary",
			Crate = 999,
			CFrame = CFrame.new(0.395452857, -0.00876617432, -0.0173950195, 4.89857682e-16, 1, 1.62920671e-7, 1, -2.70329972e-14, 1.62920628e-7, 1.62920628e-7, 1.62920671e-7, -1)
		},
		Emerald = {
			Rarity = "Legendary",
			Crate = 999,
			CFrame = CFrame.new(0.154518723, 0.116676092, 0.000304222107, 0, 1, 0, -1, 0, 0, 0, 0, 1)
		},
		Golden = {
			Rarity = "Legendary",
			Crate = 2,
			CFrame = CFrame.new(0.269160748, 0.00606650487, -0.00481987, 0, 1, 0, 0, 0, -1, -1, 0, 0)
		},
		["Galactic-Red"] = {
			Rarity = "Legendary",
			Crate = 999,
			CFrame = CFrame.new(-0.261539459, 0.0143127441, 0.0307006836, 0, 1, 0, 0, 0, 1, 1, 0, 0)
		},
		Dragon = {
			Rarity = "Legendary",
			Crate = 999,
			CFrame = CFrame.new(0.171493769, -0.0721282959, -0.0171813965, 8.15480348e-7, 0.99999994, 4.55676854e-7, -1.00000203, 6.4963109e-7, 2.51534473e-8, 2.88709696e-8, -4.56442649e-7, 1.00000012)
		},
		Heaven = {
			Rarity = "Legendary",
			Crate = 999,
			CFrame = CFrame.new(0.147634387, 0.286956787, -0.00314331055, 8.88577406e-14, 0.798631966, 0.601811886, 1.75618051e-14, -0.601811886, 0.798631966, 1, 6.03960173e-14, 6.75013837e-14)
		},
		Void = {
			Rarity = "Legendary",
			Crate = 999,
			CFrame = CFrame.new(0.0116134882, 0.0246582031, 0.00231933594, 1, 0, 0, 0, 1, 0, 0, 0, 1),
			BorderColor = t20
		},
		Raygun = {
			Rarity = "Legendary",
			Crate = 999,
			CFrame = CFrame.new(-0.406901479, 0.0661621094, 0.0101928711, 1, 0, 0, 0, -1, 0, 0, 0, -1)
		},
		["RGB Butterfly"] = {
			Rarity = "Legendary",
			Crate = 2,
			CFrame = CFrame.new(0.129888415, 0.0243530273, -0.0148620605, 1, 0, 0, 0, -1, 0, 0, 0, -1)
		},
		["Emerald Butterfly"] = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(0.129888415, 0.0243530273, -0.0148620605, 1, 0, 0, 0, -1, 0, 0, 0, -1)
		},
		["Black Marker"] = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(0.0356717706, 0.0152872801, 0.023607254, 0, 1, 0, 0, 0, 1, 1, 0, 0)
		},
		["Red Marker"] = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(0.0356717706, 0.0152872801, 0.023607254, 0, 1, 0, 0, 0, 1, 1, 0, 0)
		},
		["Purple Marker"] = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(0.0356717706, 0.0152872801, 0.023607254, 0, 1, 0, 0, 0, 1, 1, 0, 0)
		},
		["Pink Marker"] = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(0.0356717706, 0.0152872801, 0.023607254, 0, 1, 0, 0, 0, 1, 1, 0, 0)
		},
		["Orange Marker"] = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(0.0356717706, 0.0152872801, 0.023607254, 0, 1, 0, 0, 0, 1, 1, 0, 0)
		},
		["Green Marker"] = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(0.0356717706, 0.0152872801, 0.023607254, 0, 1, 0, 0, 0, 1, 1, 0, 0)
		},
		["Brown Marker"] = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(0.0356717706, 0.0152872801, 0.023607254, 0, 1, 0, 0, 0, 1, 1, 0, 0)
		},
		["Blue Marker"] = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(0.0356717706, 0.0152872801, 0.023607254, 0, 1, 0, 0, 0, 1, 1, 0, 0)
		}
	},
	["[House]"] = {
		["House 2"] = {
			Rarity = "Common",
			Crate = 1
		},
		Brick = {
			Rarity = "Rare",
			Crate = 1
		},
		Town = {
			Rarity = "Epic",
			Crate = 1
		},
		["Classic 1"] = {
			Rarity = "Epic",
			Crate = 1
		},
		["Contemporary House"] = {
			Rarity = "Epic",
			Crate = 1
		},
		["Container House"] = {
			Rarity = "Epic",
			Crate = 1
		},
		["Da Restaurant"] = {
			Rarity = "Epic",
			Crate = 1
		},
		["Pink House II"] = {
			Rarity = "Legendary",
			Crate = 999
		},
		Modern = {
			Rarity = "Legendary",
			Crate = 1
		},
		["Studio House"] = {
			Rarity = "Legendary",
			Crate = 999
		},
		["Brick Modern"] = {
			Rarity = "Legendary",
			Crate = 1
		},
		Villa = {
			Rarity = "Legendary",
			Crate = 999
		},
		["Pink House"] = {
			Rarity = "Legendary",
			Crate = 999
		},
		["Cliff House"] = {
			Rarity = "Legendary",
			Crate = 999
		},
		["White Modern"] = {
			Rarity = "Legendary",
			Crate = 999
		},
		Duplex = {
			Rarity = "Legendary",
			Crate = 1
		},
		["Mary\'s Cottage"] = {
			Rarity = "Legendary",
			Crate = 1
		},
		["Trailer Park"] = {
			Rarity = "Legendary",
			Crate = 1
		},
		["A Frame House"] = {
			Rarity = "Legendary",
			Crate = 999
		}
	},
	["[Wallet]"] = {
		Bitcoin = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(0.0482025146, 0.0281861424, 0.00436401367, 0, 0, -1, 0, 1, 0, 1, 0, 0)
		},
		Pig = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(-0.0382080078, -0.05485636, 0.126846313, -1, 0, 0, 0, 1, 0, 0, 0, -1)
		},
		Designer = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(0.0162658691, -0.257393897, 0.0985870361, 0, 0, -1, 0, 1, 0, 1, 0, 0)
		},
		["Designer Pink"] = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(0.0162658691, -0.257393897, 0.0985870361, 0, 0, -1, 0, 1, 0, 1, 0, 0)
		},
		["Credit Card"] = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(-0.0554199219, -0.0202098489, -0.0571899414, 0, 0, 1, 0, -1, 0, 1, 0, 0)
		},
		["Credit Card Pink"] = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(-0.0554199219, -0.0202098489, -0.0571899414, 0, 0, 1, 0, -1, 0, 1, 0, 0)
		},
		Kin = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(0.0292358398, -0.706313014, 0.605987549, 0, 0, 1, 0, 1, 0, -1, 0, 0)
		},
		["Pink Purse"] = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(-0.00854492188, -0.838884234, 0.602813721, 0, 0, 1, 0, 1, 0, -1, 0, 0)
		},
		Stacks = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(-0.0927200317, 0.473638803, 0.502807617, 1, 0, 0, 0, 1, 0, 0, 0, 1)
		},
		["Pink Purse II"] = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(-0.00854492188, -0.838884234, 0.602813721, 0, 0, 1, 0, 1, 0, -1, 0, 0)
		},
		Turtle = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(-0.00854492188, -0.838884234, 0.602813721, 0, 0, 1, 0, 1, 0, -1, 0, 0)
		},
		Roblex = {
			Rarity = "Legendary",
			DisplayName = "Pepsi Roblex",
			Crate = 999,
			CFrame = CFrame.new(0.15, -0.55, 0.8, 0, 0, -1, 1, 0, 0, 0, -1, 0),
			BorderColor = t6
		},
		["Emerald Roblex"] = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(0.15, -0.55, 0.8, 0, 0, -1, 1, 0, 0, 0, -1, 0),
			BorderColor = t23
		},
		["Gold Roblex"] = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(0.15, -0.55, 0.8, 0, 0, -1, 1, 0, 0, 0, -1, 0),
			BorderColor = t24
		},
		["Rose Roblex"] = {
			Rarity = "Legendary",
			Crate = 999,
			CFrame = CFrame.new(0.15, -0.55, 0.8, 0, 0, -1, 1, 0, 0, 0, -1, 0),
			BorderColor = t
		},
		Audemoon = {
			Rarity = "Legendary",
			Crate = 999,
			CFrame = CFrame.new(0.165, -0.53, 0.8, 0, 0, -1, 1, 0, 0, 0, -1, 0),
			BorderColor = t5
		}
	},
	["[Bat]"] = {
		["Pink Spiked"] = {
			Rarity = "Exclusive",
			CFrame = CFrame.new(0.0482025146, 0.0281861424, 0.00436401367, 0, 0, -1, 0, 1, 0, 1, 0, 0),
			BorderColor = t
		}
	},
	["[Stomps]"] = {
		Apex = {
			Rarity = "Exclusive",
			DisplayName = "Apex"
		},
		UltraStomp = {
			Rarity = "Exclusive",
			DisplayName = "Ultra Stomp"
		},
		Arrest = {
			Rarity = "Exclusive",
			DisplayName = "Arrest"
		}
	},
	["[Vehicle]"] = {
		Moped = {
			Rarity = "Common",
			Crate = 999
		},
		Motorcycle = {
			Rarity = "Common",
			Crate = 999
		},
		["Motorcycle Side Seat"] = {
			Rarity = "Rare",
			Crate = 1
		},
		Car = {
			Rarity = "Exclusive"
		},
		Kart = {
			Rarity = "Rare",
			Crate = 1
		},
		["Golf Cart"] = {
			Rarity = "Rare",
			Crate = 1
		},
		Burger = {
			Rarity = "Exclusive",
			NoTrade = true
		},
		Luxe = {
			Rarity = "Exclusive"
		},
		Svj = {
			Rarity = "Exclusive"
		},
		Turbo = {
			DisplayName = "811 Turbo (G)",
			Rarity = "Exclusive",
			BorderColor = t7
		},
		TurboSCyan = {
			DisplayName = "811 Turbo S (C)",
			Rarity = "Exclusive",
			BorderColor = t7
		},
		TurboSOrange = {
			DisplayName = "811 Turbo S (O)",
			Rarity = "Legendary",
			Crate = 1,
			BorderColor = t7
		},
		McLaro = {
			Rarity = "Exclusive"
		},
		McLaroBlue = {
			Rarity = "Exclusive"
		},
		Cyber = {
			Rarity = "Legendary",
			Crate = 999
		},
		["School Bus"] = {
			Rarity = "Exclusive",
			NoTrade = true
		},
		["Dirt Bike"] = {
			Rarity = "Exclusive"
		},
		ATV = {
			Rarity = "Exclusive"
		},
		Reindeer = {
			Rarity = "Common",
			Crate = 999
		}
	},
	["[Mask]"] = {
		["Bandana Black"] = {
			Rarity = "Common"
		},
		["Bandana DH"] = {
			Rarity = "Common"
		},
		Hockey = {
			Rarity = "Common"
		},
		["Ski Mask"] = {
			Rarity = "Common"
		},
		["Ski Mask II"] = {
			Rarity = "Common"
		},
		["Hockey DH"] = {
			Rarity = "Rare"
		},
		["Hockey Gradient"] = {
			Rarity = "Rare"
		},
		["Ski Mask Saint"] = {
			Rarity = "Rare"
		},
		["Ski Mask DH"] = {
			Rarity = "Rare"
		},
		["Ski Mask Red Eye"] = {
			Rarity = "Rare"
		},
		["Ski Mask Saint II"] = {
			Rarity = "Rare"
		},
		["Ski Mask X)"] = {
			Rarity = "Rare"
		},
		["Ski Mask Half Green"] = {
			Rarity = "Epic"
		},
		["Ski Mask Blue"] = {
			Rarity = "Epic"
		},
		["Ski Mask II DH"] = {
			Rarity = "Epic"
		},
		["Ski Mask Pink"] = {
			Rarity = "Epic"
		},
		["Ski Mask Red"] = {
			Rarity = "Epic"
		},
		["Ski Mask Skull"] = {
			Rarity = "Epic"
		},
		["Ski Mask Horns"] = {
			Rarity = "Legendary"
		},
		["Ski Mask Horns DH"] = {
			Rarity = "Legendary"
		},
		["Ski Mask Horns Pink"] = {
			Rarity = "Legendary"
		},
		["Ski Mask Horns White"] = {
			Rarity = "Legendary"
		}
	}
}

t43["[Revolver]"].Rainbow = {
	TextureID = "rbxassetid://12898879990",
	Rarity = "Rare",
	Crate = 1,
	BorderColor = t15
}
t43["[DrumGun]"].Rainbow = {
	TextureID = "rbxassetid://12899291391",
	Rarity = "Rare",
	Crate = 1,
	BorderColor = t15
}
t43["[SMG]"].Rainbow = {
	TextureID = "rbxassetid://12899335260",
	Rarity = "Rare",
	Crate = 1,
	BorderColor = t15
}
t43["[Shotgun]"].Rainbow = {
	TextureID = "rbxassetid://12899388473",
	Rarity = "Rare",
	Crate = 1,
	BorderColor = t15
}
t43["[Rifle]"].Rainbow = {
	TextureID = "rbxassetid://12899704735",
	Rarity = "Rare",
	Crate = 1,
	BorderColor = t15
}
t43["[TacticalShotgun]"].Rainbow = {
	TextureID = "rbxassetid://12899678631",
	Rarity = "Rare",
	Crate = 1,
	BorderColor = t15
}
t43["[RPG]"].Rainbow = {
	TextureID = "rbxassetid://12899423289",
	Rarity = "Rare",
	Crate = 1,
	BorderColor = t15
}
t43["[P90]"].Rainbow = {
	TextureID = "rbxassetid://12899451616",
	Rarity = "Rare",
	Crate = 1,
	BorderColor = t15
}
t43["[LMG]"].Rainbow = {
	TextureID = "rbxassetid://12899469894",
	Rarity = "Rare",
	Crate = 1,
	BorderColor = t15
}
t43["[Flamethrower]"].Rainbow = {
	TextureID = "rbxassetid://12899496204",
	Rarity = "Rare",
	Crate = 1,
	BorderColor = t15
}
t43["[Double-Barrel SG]"].Rainbow = {
	TextureID = "rbxassetid://12899533307",
	Rarity = "Rare",
	Crate = 1,
	BorderColor = t15
}
t43["[Glock]"].Rainbow = {
	TextureID = "rbxassetid://12899580244",
	Rarity = "Rare",
	Crate = 1,
	BorderColor = t15
}
t43["[Silencer]"].Rainbow = {
	TextureID = "rbxassetid://12899580244",
	Rarity = "Rare",
	Crate = 1,
	BorderColor = t15
}
t43["[AUG]"].Rainbow = {
	TextureID = "rbxassetid://12899730688",
	Rarity = "Rare",
	Crate = 1,
	BorderColor = t15
}
t43["[AR]"].Rainbow = {
	TextureID = "rbxassetid://12899633890",
	Rarity = "Rare",
	Crate = 1,
	BorderColor = t15
}
t43["[SilencerAR]"].Rainbow = {
	TextureID = "rbxassetid://12899633890",
	Rarity = "Rare",
	Crate = 1,
	BorderColor = t15
}
t43["[AK47]"].Rainbow = {
	TextureID = "rbxassetid://12899655828",
	Rarity = "Rare",
	Crate = 1,
	BorderColor = t15
}
t43["[Revolver]"].Electric = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Electric.ElectricRevolver,
	CFrame = CFrame.new(0.185462952, 0.0312761068, 0.000610351562, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t19
}
t43["[DrumGun]"].Electric = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Electric.ElectricDrum,
	CFrame = CFrame.new(-0.471969604, 0.184426308, 0.075378418, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t19
}
t43["[SMG]"].Electric = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Electric.ElectricSMG,
	CFrame = CFrame.new(-0.0620956421, 0.109580457, 0.00729370117, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t19
}
t43["[Shotgun]"].Electric = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Electric.ElectricShotgun,
	CFrame = CFrame.new(0.0000610351562, 0.180232108, -0.624732971, 1, 0, -4.37113883e-8, 0, 1, 0, 4.37113883e-8, 0, 1),
	BorderColor = t19
}
t43["[Rifle]"].Electric = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Electric.ElectricRifle,
	CFrame = CFrame.new(0.181793213, -0.0415201783, 0.00421142578, 1.8189894e-12, 6.6174449e-24, 1, 7.27595761e-12, 1, 6.6174449e-24, -1, -7.27595761e-12, -1.8189894e-12),
	BorderColor = t19
}
t43["[TacticalShotgun]"].Electric = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Electric.ElectricTac,
	CFrame = CFrame.new(-0.0838031769, -0.0377542973, 0.00717163086, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t19
}
t43["[RPG]"].Electric = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Electric.ElectricRPG,
	CFrame = CFrame.new(-0.022277832, -0.0413781404, 0.00997161865, 1, -5.35309611e-24, -4.37113883e-8, 2.49770094e-21, 0.99999994, 5.72632016e-14, 4.37113883e-8, 5.72631948e-14, 1),
	BorderColor = t19
}
t43["[P90]"].Electric = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Electric.ElectricP90,
	CFrame = CFrame.new(0.166191101, -0.225557804, -0.0075378418, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t19
}
t43["[LMG]"].Electric = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Electric.ElectricLMG,
	CFrame = CFrame.new(0.142379761, 0.104723871, -0.303771973, -1, 0, -4.37113883e-8, 0, 1, 0, 4.37113883e-8, 0, -1),
	BorderColor = t19
}
t43["[Flamethrower]"].Electric = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Electric.ElectricFT,
	CFrame = CFrame.new(-0.158782959, 0.173444271, 0.00640869141, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t19
}
t43["[Double-Barrel SG]"].Electric = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Electric.ElectricDB,
	CFrame = CFrame.new(0.0755996704, -0.0420352221, 0.00543212891, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t19
}
t43["[Glock]"].Electric = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Electric.ElectricGlock,
	CFrame = CFrame.new(-0.00207519531, 0.0318723917, 0.0401077271, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t19
}
t43["[Silencer]"].Electric = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Electric.ElectricGlock,
	CFrame = CFrame.new(-0.00207519531, 0.0318723917, 0.0401077271, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t19
}
t43["[AUG]"].Electric = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Electric.ElectricAUG,
	CFrame = CFrame.new(0.331085205, -0.0117390156, 0.00155639648, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t19
}
t43["[AR]"].Electric = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Electric.ElectricAR,
	CFrame = CFrame.new(-0.16942215, 0.0508521795, 0.0669250488, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t19
}
t43["[SilencerAR]"].Electric = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Electric.ElectricAR,
	CFrame = CFrame.new(-0.16942215, 0.0508521795, 0.0669250488, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t19
}
t43["[AK47]"].Electric = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Electric.ElectricAK,
	CFrame = CFrame.new(0.155792236, 0.18423444, 0.00140380859, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t19
}
t43["[Revolver]"]["8-BIT"] = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.BIT8.RPixel,
	CFrame = CFrame.new(0.0261230469, -0.042888701, 0.00260925293, -1, 1.355249e-20, -3.55271071e-15, 1.355249e-20, 1, -1.81903294e-27, 3.55271071e-15, -1.81903294e-27, -1),
	BorderColor = t25
}
t43["[Flamethrower]"]["8-BIT"] = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.BIT8.FTPixel,
	CFrame = CFrame.new(-0.0906066895, -0.0161985159, -0.0117645264, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t25
}
t43["[Double-Barrel SG]"]["8-BIT"] = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.BIT8.DBPixel,
	CFrame = CFrame.new(-0.240386963, -0.127295256, -0.00776672363, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t25
}
t43["[RPG]"]["8-BIT"] = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.BIT8.RPGPixel,
	CFrame = CFrame.new(0.0102081299, 0.0659624338, 0.362945557, 4.37113883e-8, 0, 1, -5.72632016e-14, 1, 2.50305399e-21, -1, 5.72632016e-14, 4.37113883e-8),
	BorderColor = t25
}
t43["[Revolver]"]["Red Skull"] = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.RedSkull.RedSkullRev,
	CFrame = CFrame.new(-0.0043258667, 0.0084195137, -0.00238037109, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t26
}
t43["[Shotgun]"]["Red Skull"] = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.RedSkull.RedSkullShotgun,
	CFrame = CFrame.new(-0.00326538086, 0.0239292979, -0.039352417, -4.37113883e-8, 0, -1, 0, 1, 0, 1, 0, -4.37113883e-8),
	BorderColor = t26
}
t43["[Double-Barrel SG]"]["Red Skull"] = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.RedSkull.RedSkullDB,
	CFrame = CFrame.new(-0.0143432617, -0.151709318, 0.00820922852, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t26
}
t43["[RPG]"]["Red Skull"] = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.RedSkull.RedSkullRPG,
	CFrame = CFrame.new(-0.00149536133, 0.254377961, 0.804840088, -1, 0, 4.37113883e-8, -2.50305399e-21, 1, -5.72632016e-14, -4.37113883e-8, 5.72632016e-14, -1),
	BorderColor = t26
}
t43["[Revolver]"].Kitty = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Kitty.KittyRevolver,
	CFrame = CFrame.new(0.0310440063, 0.0737591386, 0.0226745605, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t27
}
t43["[Flamethrower]"].Kitty = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Kitty.KittyFT,
	CFrame = CFrame.new(-0.265670776, 0.115545571, 0.00997924805, -1, 9.74078034e-21, 5.47124086e-13, 9.74092898e-21, 1, 3.12638804e-13, -5.47126309e-13, 3.12638804e-13, -1),
	BorderColor = t27
}
t43["[RPG]"].Kitty = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Kitty.KittyRPG,
	CFrame = CFrame.new(0.0268554688, 0.0252066851, 0.117408752, -1, 2.51111284e-40, 4.37113883e-8, -3.7545812e-20, 1, -8.58948004e-13, -4.37113883e-8, 8.58948004e-13, -1),
	BorderColor = t27
}
t43["[Shotgun]"].Kitty = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Kitty.KittyShotgun,
	CFrame = CFrame.new(0.0233459473, 0.223892093, -0.0213623047, 4.37118963e-8, -6.53699317e-13, 1, 3.47284736e-20, 1, 7.38964445e-13, -0.999997139, 8.69506734e-21, 4.37119354e-8),
	BorderColor = t27
}
t43["[Revolver]"].Toy = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Toy.RevolverTOY,
	CFrame = CFrame.new(-0.0250854492, -0.144362092, -0.00266647339, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t28
}
t43["[LMG]"].Toy = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Toy.LMGTOY,
	CFrame = CFrame.new(-0.285247803, -0.0942560434, -0.270412445, 1, 0, 4.37113883e-8, 0, 1, 0, -4.37113883e-8, 0, 1),
	BorderColor = t28
}
t43["[Double-Barrel SG]"].Toy = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Toy.DBToy,
	CFrame = CFrame.new(-0.0484313965, -0.00164616108, -0.0190467834, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t28
}
t43["[RPG]"].Toy = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Toy.RPGToy,
	CFrame = CFrame.new(0.00121307373, 0.261434197, -0.318969727, 1, 2.5768439e-12, -4.37113883e-8, 2.57684412e-12, 1, 6.29895225e-12, 4.37113883e-8, 6.29895225e-12, 1),
	BorderColor = t28,
	LauncherCFrame = CFrame.new(-0.00020980835, 0.000125527382, -0.837677002, 1, 2.5768439e-12, -4.37113883e-8, 2.57684412e-12, 1, 6.29895225e-12, 4.37113883e-8, 6.29895225e-12, 1),
	LauncherMesh = script.Meshes.Toy.RPG_LAUNCHER
}
t43["[Revolver]"].Galactic = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Galactic.galacticRev,
	CFrame = CFrame.new(-0.049041748, 0.0399398208, -0.00772094727, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t29
}
t43["[TacticalShotgun]"].Galactic = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Galactic.TacticalGalactic,
	CFrame = CFrame.new(-0.0411682129, -0.0281000137, 0.00103759766, 0, 5.68434189e-14, 1, -1.91456822e-13, 1, 5.68434189e-14, -1, 1.91456822e-13, 0),
	BorderColor = t29
}
t43["[Knife]"].Galactic = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.261539459, 0.0143127441, 0.0307006836, 0, 1, 0, 0, 0, 1, 1, 0, 0),
	BorderColor = t19
}
t43["[Revolver]"]["Web-Hero"] = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.HERO.HeroWeb,
	CFrame = CFrame.new(-0.0891418457, -0.0215809345, -0.0041809082, -1.99520325e-23, -1.62920685e-7, 1, 2.44929371e-16, 1, 1.62920685e-7, -1, 2.44929371e-16, 1.99520294e-23),
	BorderColor = t30
}
t43["[Shotgun]"]["Bat-Hero"] = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.HERO.HeroBat,
	CFrame = CFrame.new(0.00122070312, 0.141189337, 0.146026611, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t30
}
t43["[Double-Barrel SG]"]["Angry-Hero"] = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.HERO.HeroAngry,
	CFrame = CFrame.new(-0.171646118, -0.0197404027, -0.00314331055, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t30
}
t43["[RPG]"]["Robot-Hero"] = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.HERO.HeroRobot,
	CFrame = CFrame.new(0.00689697266, -0.0342824459, 0.105255127, -1, -1.821688e-44, 4.37113883e-8, -2.50305399e-21, 1, -5.72632016e-14, -4.37113883e-8, 5.72632016e-14, -1),
	BorderColor = t30,
	LauncherCFrame = CFrame.new(0.00717163086, 0.000218987465, 0.119476318, 1, -2.44930165e-16, 0, 2.44929344e-16, 1, 1.19209346e-7, 0, -1.19209226e-7, 1),
	LauncherMesh = script.Meshes.HERO.RobotLauncher
}
t43["[Revolver]"].Water = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Water.WaterGunRevolver,
	CFrame = CFrame.new(-0.0440063477, 0.028675437, -0.00469970703, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t19
}
t43["[Double-Barrel SG]"].Water = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Water.DBWater,
	CFrame = CFrame.new(-0.0710754395, 0.00169920921, -0.0888671875, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t19
}
t43["[TacticalShotgun]"].Water = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Water.TactWater,
	CFrame = CFrame.new(0.0238037109, -0.00912904739, 0.00485229492, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t19
}
t43["[Flamethrower]"].Water = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Water.FTWater,
	CFrame = CFrame.new(0.0941314697, 0.593509138, 0.0191040039, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t19
}
t43["[Revolver]"].Tact = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Tact.Rev,
	CFrame = CFrame.new(-0.318634033, -0.055095911, 0.00491333008, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t8
}
t43["[TacticalShotgun]"].Tact = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Tact.Tact,
	CFrame = CFrame.new(-0.0687713623, -0.0684046745, 0.12701416, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t8
}
t43["[Shotgun]"].Tact = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Tact.Shotgun,
	CFrame = CFrame.new(-0.0610046387, 0.171100497, -0.00495910645, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t8
}
t43["[Double-Barrel SG]"].Tact = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Tact.DB,
	CFrame = CFrame.new(-0.0701141357, -0.0506889224, -0.0826416016, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t8
}
t43["[Silencer]"].Tact = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Tact.Silencer,
	CFrame = CFrame.new(0.0766601562, -0.0350288749, -0.648864746, 1, 0, -4.37113883e-8, 0, 1, 0, 4.37113883e-8, 0, 1),
	BorderColor = t8
}
t43["[SMG]"].Tact = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Tact.Uzi,
	CFrame = CFrame.new(0.0408782959, 0.0827783346, -0.0423583984, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t8
}
t43["[RPG]"]["GPO-Ice"] = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.GPO.Bazooka,
	CFrame = CFrame.new(-0.0184631348, 0.0707798004, 0.219360352, 4.37113883e-8, 1.07062025e-23, 1, -5.75081297e-14, 1, 1.14251725e-36, -1, 5.70182736e-14, 4.37113883e-8),
	BorderColor = t31,
	LauncherCFrame = CFrame.new(-0.044708252, -0.0522594452, -0.688751221, 4.37113883e-8, 1.07062025e-23, 1, -5.75081297e-14, 1, 1.14251725e-36, -1, 5.70182736e-14, 4.37113883e-8),
	LauncherMesh = script.Meshes.GPO.IceBoom
}
t43["[TacticalShotgun]"]["GPO-Magma"] = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.GPO.MaguTact,
	CFrame = CFrame.new(-0.282501221, 0.0472121239, -0.0065612793, -6.60624482e-6, 1.5649757e-8, -1, -5.68434189e-14, 1, -1.56486806e-8, 1, 5.68434189e-14, -6.60624482e-6),
	BorderColor = t31
}
t43["[Rifle]"]["GPO-Light"] = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.GPO.Rifle,
	CFrame = CFrame.new(-0.208007812, 0.185256913, 0.000610351562, -3.37081539e-14, 1.62803403e-7, -1.00000012, -8.74227695e-8, 0.999999881, 1.63036205e-7, 1, 8.74227766e-8, -1.94552524e-14),
	BorderColor = t31
}
t43["[Knife]"]["GPO-Knife"] = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.693048477, -0.0903320312, -0.00289916992, -1, 2.44929371e-16, 1.99520294e-23, 2.44929371e-16, 1, 1.62920685e-7, 1.99520325e-23, 1.62920685e-7, -1),
	BorderColor = t16
}
t43["[Knife]"]["GPO-Knife Prestige"] = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.693048477, -0.0903320312, -0.00289916992, -1, 2.44929371e-16, 1.99520294e-23, 2.44929371e-16, 1, 1.62920685e-7, 1.99520325e-23, 1.62920685e-7, -1),
	BorderColor = t18
}
t43["[Revolver]"].Devil = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.CyanPack.Devil,
	CFrame = CFrame.new(0.0185699463, 0.293397784, -0.00256347656, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t33
}
t43["[TacticalShotgun]"].Cloud = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.CyanPack.Cloud,
	CFrame = CFrame.new(0.0441589355, -0.0269355774, -0.000701904297, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t33
}
t43["[Double-Barrel SG]"].Flower = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.CyanPack.DB,
	CFrame = CFrame.new(-0.00828552246, 0.417651355, -0.00537109375, 4.18358377e-6, -1.62920685e-7, 1, 3.4104116e-13, 1, 1.62920685e-7, -1, 3.41041052e-13, -4.18358377e-6),
	BorderColor = t33
}
t43["[RPG]"].Cookie = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.CyanPack.rpg,
	CFrame = CFrame.new(0.00448608398, 0.211129785, 0.108352661, -1, -6.87656033e-15, 4.37113883e-8, 2.44926856e-16, 1, 1.62920628e-7, -4.37113883e-8, 1.62920742e-7, -1),
	BorderColor = t33,
	LauncherCFrame = CFrame.new(0.000183105469, 0.000218987465, -0.0145568848, 4.37113883e-8, -1.62920671e-7, 1, -5.70182736e-14, 1, 1.62920671e-7, -1, 5.03866426e-14, 4.37113883e-8),
	LauncherMesh = script.Meshes.CyanPack.Rocket
}
t43["[Knife]"].Frog = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.763793707, 0.0409240723, -0.0497436523, 0.37460658, 0.927183867, 1.51057435e-7, -0.927183867, 0.37460658, 6.10311588e-8, -1.99520325e-23, -1.62920685e-7, 1),
	BorderColor = t33
}
t43["[Knife]"].Cartoon = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.009542346, 0.0122070312, 0.00538635254, 2.38220323e-8, 1.00000095, -7.88475063e-10, -1.00000298, -2.35862601e-8, 1.92318112e-7, -1.9185245e-7, -7.88077159e-10, 1.00000429),
	BorderColor = t34
}
t43["[Revolver]"].Cartoon = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Cartoon.CartoonRev,
	CFrame = CFrame.new(-0.015411377, 0.0135096312, 0.00338745117, 1.00000095, 3.41326549e-13, 2.84217399e-14, 3.41326549e-13, 1.00000191, -9.89490712e-10, 2.84217399e-14, -9.89490712e-10, 1.00000191),
	BorderColor = t34
}
t43["[Double-Barrel SG]"].Cartoon = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Cartoon.DBCartoon,
	CFrame = CFrame.new(0.00927734375, -0.00691050291, 0.000732421875, -1, -2.79396772e-8, -9.31322797e-10, -2.79396772e-8, 1, 1.42607872e-8, 9.31322575e-10, 1.42607872e-8, -1),
	BorderColor = t34
}
t43["[RPG]"].Cartoon = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Cartoon.RPGCartoon,
	CFrame = CFrame.new(-0.0201721191, 0.289476752, -0.0727844238, 4.37113883e-8, 6.58276836e-37, 1, -5.72632016e-14, 1, 2.50305399e-21, -1, 5.72632016e-14, 4.37113883e-8),
	BorderColor = t34,
	LauncherCFrame = CFrame.new(-0.00137329102, 0.00280761719, -0.321243286, -1, -1.30858874e-16, 4.36997354e-8, -2.50242694e-21, 1, 2.99444292e-9, -4.36997354e-8, 2.99455749e-9, -1),
	LauncherMesh = script.Meshes.Cartoon.RPGCartoonLauncher
}
t43["[Flamethrower]"].Cartoon = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Cartoon.CartoonFT,
	CFrame = CFrame.new(-0.272186279, 0.197086751, 0.0440063477, -1, 4.8018768e-7, 8.7078952e-8, 4.80187623e-7, 1, -3.54779985e-7, -8.70791226e-8, -3.54779957e-7, -1),
	BorderColor = t34
}
t43["[Knife]"].Stars = {
	DisplayName = "Star",
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.983487725, 0.0367431641, -0.00146484375, 0, 1, 0, -1, 0, 0, 0, 0, 1),
	BorderColor = t35
}
t43["[Revolver]"].Stars = {
	DisplayName = "Thunder",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Stars.Revolver,
	CFrame = CFrame.new(-0.0765533447, 0.0790345669, 0.00277709961, 1.99520325e-23, 1.62920685e-7, -1, 2.44929371e-16, 1, 1.62920685e-7, 1, -2.44929371e-16, -1.99520294e-23),
	BorderColor = t35
}
t43["[Double-Barrel SG]"].Stars = {
	DisplayName = "Dino",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Stars.DB,
	CFrame = CFrame.new(0.0697937012, 0.0765505433, 0.00863647461, 7.54618668e-7, -1.62920685e-7, 1, 6.1716413e-14, 1, 1.62920685e-7, -1, 6.17164197e-14, -7.54618668e-7),
	BorderColor = t35
}
t43["[RPG]"].Stars = {
	DisplayName = "Speed",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Stars.RPG,
	CFrame = CFrame.new(-0.00457763672, -0.0361404419, -0.636352539, -1, -2.30390549e-28, 4.37113883e-8, -2.50305399e-21, 1, -5.72632084e-14, -4.37113883e-8, 5.72632084e-14, -1),
	BorderColor = t35,
	LauncherCFrame = CFrame.new(0.00271606445, -0.0138825178, -0.384429932, 4.37113883e-8, -2.30390549e-28, 1, -5.72632084e-14, 1, 2.50305399e-21, -1, 5.72632084e-14, 4.37113883e-8),
	LauncherMesh = script.Meshes.Stars.Rocket
}
t43["[Flamethrower]"].Stars = {
	DisplayName = "Starry",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Stars.Flamethrower,
	CFrame = CFrame.new(-0.0000610351562, 0.229534328, 0.0126647949, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t35
}
t43["[Revolver]"]["DH-Verified"] = {
	Rarity = "Exclusive",
	NoTrade = true,
	TextureID = script.Meshes.Popular.VERIFIEDREV,
	CFrame = CFrame.new(0.049407959, -0.0454721451, 0.00158691406, -1, 0, 0, 0, 1, 2.22044605e-15, 0, -2.22044605e-15, -1)
}
t43["[Revolver]"]["DH-Stars II"] = {
	Rarity = "Exclusive",
	NoTrade = true,
	TextureID = script.Meshes.Popular.STARSREV,
	CFrame = CFrame.new(0.0578613281, -0.0479719043, -0.00115966797, -1.00000405, 1.15596135e-16, 1.64267286e-30, -1.15596135e-16, 1, 2.99751983e-14, 1.66683049e-30, -2.99751983e-14, -1.00000405)
}
t43["[Revolver]"].Arcade = {
	Rarity = "Legendary",
	NoTrade = false,
	Crate = 999,
	TextureID = script.Meshes.Arcade.Rev,
	CFrame = CFrame.new(0.0578613281, -0.0479719043, -0.00115966797, -1.00000405, 1.15596135e-16, 1.64267286e-30, -1.15596135e-16, 1, 2.99751983e-14, 1.66683049e-30, -2.99751983e-14, -1.00000405)
}
t43["[Double-Barrel SG]"].Arcade = {
	Rarity = "Legendary",
	NoTrade = false,
	Crate = 999,
	TextureID = script.Meshes.Arcade.DB,
	CFrame = CFrame.new(0.0578613281, -0.0479719043, -0.00115966797, 1, 0, 0, 0, 1, 0, 0, 0, 1)
}
t43["[Revolver]"].Spectre = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Spectre.Rev,
	CFrame = CFrame.new(0.0578613281, -0.0479719043, -0.00115966797, -1.00000405, 1.15596135e-16, 1.64267286e-30, -1.15596135e-16, 1, 2.99751983e-14, 1.66683049e-30, -2.99751983e-14, -1.00000405)
}
t43["[Revolver]"].Blaze = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Blaze.Rev,
	CFrame = CFrame.new(0.3, -0.0479719043, -0.00115966797, 1.00000405, 1.15596135e-16, -1.64267286e-30, 1.15596135e-16, 1, -2.99751983e-14, -1.66683049e-30, -2.99751983e-14, 1.00000405),
	BorderColor = t19
}
t43["[Revolver]"].CandyCane = {
	DisplayName = "GPO-Rev",
	Rarity = "Exclusive",
	TextureID = script.Meshes.CandyCane.Rev,
	CFrame = CFrame.new(0.3, -0.0479719043, -0.00115966797, -1.00000405, 1.15596135e-16, 1.64267286e-30, -1.15596135e-16, 1, 2.99751983e-14, 1.66683049e-30, -2.99751983e-14, -1.00000405),
	BorderColor = t16
}
t43["[Revolver]"].PrestigeCandyCane = {
	DisplayName = "GPO-Rev Prestige",
	Rarity = "Exclusive",
	TextureID = script.Meshes.CandyCane.PrestigeRev,
	CFrame = CFrame.new(0.3, -0.0479719043, -0.00115966797, -1.00000405, 1.15596135e-16, 1.64267286e-30, -1.15596135e-16, 1, 2.99751983e-14, 1.66683049e-30, -2.99751983e-14, -1.00000405),
	BorderColor = t18
}
t43["[Knife]"].CyanKarambit = {
	DisplayName = "Cyan",
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.0699813366, -0.0199928284, 0.151672363, 6.21539241e-22, 1, 0, 1, 6.21539241e-22, -3.57623663e-17, 3.57623663e-17, 0, -1),
	BorderColor = t13
}
t43["[Knife]"].Mystical = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.146238923, 0.0104064941, -0.0165710449, -3.94430029e-31, 1, 0, 1.00000429, 0, 0, 0, 0, -1.00000429),
	BorderColor = t36
}
t43["[Revolver]"].Mystical = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Mystical.Revolver,
	CFrame = CFrame.new(-0.015838623, -0.0802496076, 0.00772094727, 1, 0, 4.37113883e-8, 0, 1, 0, -4.37113883e-8, 0, 1),
	BorderColor = t36
}
t43["[Double-Barrel SG]"].Mystical = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Mystical.DB,
	CFrame = CFrame.new(-0.00408935547, -0.021312356, 0.00366210938, -1, -1.95924309e-33, 2.03287907e-20, 1.95924309e-33, 1, 0, -2.0328781e-20, 0, -0.999999523),
	BorderColor = t36
}
t43["[RPG]"].Mystical = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Mystical.RPG,
	CFrame = CFrame.new(-0.0104980469, -0.132928133, 0.311920166, 4.37113883e-8, -3.72594783e-24, 1, -1.46422097e-10, 1, 6.40030916e-18, -1, 1.46422097e-10, 4.37113883e-8),
	BorderColor = t36,
	LauncherCFrame = CFrame.new(-0.00402832031, -0.00254774094, -0.735931396, -1, -3.30872245e-24, 4.37113883e-8, -6.40531526e-18, 1, -1.46536616e-10, -4.37113883e-8, 1.46536616e-10, -1),
	LauncherMesh = script.Meshes.Mystical.Launcher
}
t43["[Flamethrower]"].Mystical = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Mystical.Flamethrower,
	CFrame = CFrame.new(-0.192108154, 0.183631241, 0.0121765137, 1, -6.33751573e-17, 2.28174031e-8, 1.47408879e-18, 1.00000465, -1.34514666e-8, 1.35041773e-8, -7.12136439e-9, 1),
	BorderColor = t36
}
t43["[Knife]"]["RGB Karambit"] = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.147634387, 0.286956787, -0.00314331055, 8.88577406e-14, 0.798631966, 0.601811886, 1.75618051e-14, -0.601811886, 0.798631966, 1, 6.03960173e-14, 6.75013837e-14),
	BorderColor = t15
}
t43["[Knife]"].Candy = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.844940186, 0.132034421, -0.0134277344, -2.27373675e-13, 3.69608081e-26, -1, -4.33481159e-13, 0.999999523, -3.69608266e-26, 1, -4.33480942e-13, 2.27373675e-13),
	BorderColor = t36
}
t43["[Revolver]"].Candy = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Candy.RevolverCandy,
	CFrame = CFrame.new(0.35, -0.0681198835, 0.00198364258, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t36
}
t43["[Double-Barrel SG]"].Candy = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Candy.DBCandy,
	CFrame = CFrame.new(0.0430603027, -0.0375298262, -0.00198364258, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t36
}
t43["[LMG]"].Candy = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Candy.LMG,
	CFrame = CFrame.new(0.125213623, -0.30771935, -0.0625305176, -4.37113883e-8, 0, 1, 0, 1, 0, -1, 0, -4.37113883e-8),
	BorderColor = t36
}
t43["[RPG]"].Candy = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Candy.RPG,
	CFrame = CFrame.new(0.00387573242, -0.14110744, -0.552215576, -1, 5.55111512e-17, 4.37113883e-8, -5.58290533e-17, 1, -7.27279868e-12, -4.37113883e-8, 7.27279868e-12, -1),
	BorderColor = t36,
	LauncherCFrame = CFrame.new(0.00396728516, 0.00116837025, 0.855957031, -1, 5.55111479e-17, 4.37113883e-8, -5.58340561e-17, 1, -7.38732513e-12, -4.37113883e-8, 7.38732513e-12, -1),
	LauncherMesh = script.Meshes.Candy.RPGLAUNCHER
}
t43["[RPG]"].Cake = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Barbie.rpg,
	CFrame = CFrame.new(-0.0417480469, 0.253171682, 1.63067627, 4.37113883e-8, 3.46944654e-18, 1, -4.00865674e-13, 1, 3.48696912e-18, -1, 4.00865674e-13, 4.37113883e-8),
	BorderColor = t,
	LauncherCFrame = CFrame.new(-0.0161437988, 0.275420427, -0.27822876, 3.46944675e-18, -4.37113883e-8, 1, 1, 5.15392091e-13, 3.49197522e-18, 5.15392091e-13, 1, 4.37113883e-8),
	LauncherMesh = script.Meshes.Barbie.rpglaunhcher
}
t43["[Double-Barrel SG]"].Car = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Barbie.db,
	CFrame = CFrame.new(0.0457763672, 0.0508109927, 0.000579833984, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t
}
t43["[Revolver]"].Skeleton = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Barbie.Revol,
	CFrame = CFrame.new(0.0218505859, -0.0277693868, 0.0029296875, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t
}
t43["[Flamethrower]"].Doll = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Barbie.FT,
	CFrame = CFrame.new(-0.450744629, -0.232652962, 0.0798339844, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t
}
t43["[Knife]"].Banana = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.371171594, -0.131195068, 0.0763549805, 0, 1, 0, 0, 0, -1, -1, 0, 0)
}
t43["[RPG]"].Soul = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Soul.RPG,
	CFrame = CFrame.new(0.0071105957, -0.0523811579, -1.09643555, -4.37113883e-8, -1.16415322e-10, -1, 7.68569407e-6, 1, -1.16751275e-10, 1, -7.68569407e-6, -4.37113847e-8),
	BorderColor = t37,
	LauncherCFrame = CFrame.new(-0.0195617676, 0.0611854792, -0.0733947754, -4.37113883e-8, -1.16415322e-10, -1, 7.68569407e-6, 1, -1.16751275e-10, 1, -7.68569407e-6, -4.37113847e-8),
	LauncherMesh = script.Meshes.Soul.launcher
}
t43["[Double-Barrel SG]"].Soul = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Soul.db,
	CFrame = CFrame.new(0.405822754, 0.0975035429, -0.00506591797, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t37
}
t43["[Revolver]"].Soul = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Soul.rev,
	CFrame = CFrame.new(-0.0646362305, 0.2725088, -0.00242614746, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t37
}
t43["[TacticalShotgun]"].Soul = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Soul.tact,
	CFrame = CFrame.new(-0.347473145, 0.0268714428, 0.00553894043, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t37
}
t43["[Knife]"].Soul = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.129888415, 0.0243530273, -0.0148620605, 1, 0, 0, 0, -1, 0, 0, 0, -1),
	BorderColor = t37
}
t43["[Silencer]"].Mummy = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Raygun.mummy,
	CFrame = CFrame.new(0.0105285645, -0.00735360384, -0.277282715, -1, -2.44256403e-16, 4.37114309e-8, 0, 0.999999046, -5.58793545e-9, -4.37113883e-8, 5.58793545e-9, -1.00000095),
	BorderColor = t37
}
t43["[Revolver]"].Halloween23 = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Halloween.Rev,
	CFrame = CFrame.new(-0.0257873535, -0.0117108226, -0.00671386719, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t37
}
t43["[Knife]"].Halloween23 = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.293486953, -0.203857422, 0.0588989258, -6.05363013e-8, 1, -3.97904366e-13, 1, 6.05363013e-8, 9.94765387e-14, 9.94765658e-14, -3.97904366e-13, -1),
	BorderColor = t37
}
t43["[Double-Barrel SG]"].Halloween23 = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Halloween.DB,
	CFrame = CFrame.new(-0.00271606445, -0.0485508144, 0.000732421875, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t37
}
t43["[TacticalShotgun]"].Halloween23 = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Halloween.Tact,
	CFrame = CFrame.new(-0.0715637207, -0.0843618512, 0.00582885742, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t37
}
t43["[Shotgun]"].Halloween23 = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Halloween.SG,
	CFrame = CFrame.new(0.00573730469, 0.294590235, -0.115814209, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t37
}
t43["[RPG]"].Halloween23 = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Halloween.RPG,
	CFrame = CFrame.new(-0.0249633789, -0.048746109, 0.659362793, -1, 1.73472327e-18, 4.37113883e-8, -1.74223304e-18, 1, -1.7180124e-13, -4.37113883e-8, 1.7180124e-13, -1),
	BorderColor = t37,
	LauncherCFrame = CFrame.new(0.0485229492, 0.0587707758, -0.265991211, -1, 1.73472337e-18, 4.37113883e-8, -1.74723913e-18, 1, -2.86327629e-13, -4.37113883e-8, 2.86327629e-13, -1),
	LauncherMesh = script.Meshes.Halloween.Launcher
}
t43["[TacticalShotgun]"].Numbers = {
	Rarity = "Legendary",
	Crate = 999,
	TextureID = script.Meshes.Numbers.Tactical,
	CFrame = CFrame.new(-0.347015381, -0.101575613, -0.0437011719, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t37
}
t43["[Double-Barrel SG]"].Magma = {
	Rarity = "Legendary",
	Crate = 999,
	TextureID = script.Meshes.Numbers.MagmaDB,
	CFrame = CFrame.new(-0.750671387, 0.339070976, 0.0111999512, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t37
}
t43["[TacticalShotgun]"].Undead = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Undead.Tact,
	CFrame = CFrame.new(-0.558105469, -0.00996416807, 0.0152893066, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t37
}
t43["[RPG]"].Undead = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Undead.RPG,
	CFrame = CFrame.new(0.0429077148, 0.0559833646, 2.07913208, -4.37113883e-8, -7.27595761e-12, -1, 1.20086924e-7, 1, 7.27070834e-12, 1, 1.20086924e-7, -4.37113883e-8),
	BorderColor = t37,
	LauncherCFrame = CFrame.new(0.0203552246, -0.0671813488, 0.119415283, -4.37113883e-8, -7.27595761e-12, -1, 1.20087037e-7, 1, 7.27070834e-12, 1, 1.20087037e-7, -4.37113883e-8),
	LauncherMesh = script.Meshes.Undead.Rocket
}
t43["[Revolver]"].Undead = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Undead.rev,
	CFrame = CFrame.new(0.202331543, 0.0300472379, -0.00631713867, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t37
}
t43["[Knife]"].Undead = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.0730648041, 0.029083252, 0.00421142578, -1, 0, 0, 0, -1, 0, 0, 0, 1),
	BorderColor = t37
}
t43["[Double-Barrel SG]"].Undead = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Undead.AstroDB,
	CFrame = CFrame.new(-0.193084717, 0.17139101, 0.00225830078, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t37
}
t43["[Revolver]"].Spooky = {
	DisplayName = "Jason",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Spooky.rev,
	CFrame = CFrame.new(-0.0029296875, -0.0561903119, -0.011138916, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t37
}
t43["[TacticalShotgun]"].Spooky = {
	DisplayName = "Blood",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Spooky.tact,
	CFrame = CFrame.new(-0.199981689, -0.124790192, -0.00152587891, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t37
}
t43["[RPG]"].Spooky = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Spooky.Rocket,
	CFrame = CFrame.new(0.00857543945, -0.00493192673, -0.046875, -1, 2.8421706e-14, 4.37113883e-8, -2.90778652e-14, 1, -1.5011139e-8, -4.37113883e-8, 1.5011139e-8, -1),
	BorderColor = t37,
	LauncherCFrame = CFrame.new(-0.0168762207, 0.0170578957, 0.00112915039, -1, 2.84217043e-14, 4.37113883e-8, -2.9077872e-14, 1, -1.50112527e-8, -4.37113883e-8, 1.50112527e-8, -1),
	LauncherMesh = script.Meshes.Spooky.Launcher
}
t43["[Flamethrower]"].Spooky = {
	DisplayName = "Eye",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Spooky.FT,
	CFrame = CFrame.new(-0.415008545, 0.349902928, -0.00164794922, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t37
}
t43["[Double-Barrel SG]"].Spooky = {
	DisplayName = "Eye",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Spooky.DB,
	CFrame = CFrame.new(0.170593262, 0.0795405507, -0.0000610351562, 1, 0, 0, 0, 0.999999762, 0, 0, 0, 0.999999762),
	BorderColor = t37
}
t43["[Knife]"].Spooky = {
	DisplayName = "Magma",
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.10736084, -0.0247398615, -0.0214538574, 1.19212316e-7, 1, -2.78531907e-12, 0.999999523, -1.1921226e-7, 6.96321581e-13, 6.96321635e-13, -2.78531885e-12, -1),
	BorderColor = t37
}
t43["[Revolver]"].Etheral = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Etheral.Rev,
	CFrame = CFrame.new(0.0255432129, -0.0427106023, 0.0140380859, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t39
}
t43["[Double-Barrel SG]"].Etheral = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Etheral.db,
	CFrame = CFrame.new(-0.0578613281, -0.0133004785, 0.0168457031, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t39
}
t43["[Flamethrower]"].Etheral = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Etheral.ft,
	CFrame = CFrame.new(0.119934082, 0.0947337747, -0.00924682617, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t39
}
t43["[RPG]"].Etheral = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Etheral.RPG,
	CFrame = CFrame.new(-0.00695800781, 0.150677085, 0.714691162, 4.74366786e-8, -1.11847207e-16, 1, -6.00474408e-8, 1, 2.51291001e-15, -1, 6.00474408e-8, 3.9986098e-8),
	BorderColor = t39,
	LauncherCFrame = CFrame.new(-0.0138549805, -0.0158934593, 0.209564209, 4.74366786e-8, -1.11847313e-16, 1, -6.00475545e-8, 1, 2.51291467e-15, -1, 6.00475545e-8, 3.9986098e-8),
	LauncherMesh = script.Meshes.Etheral.Launcher
}
t43["[Knife]"].Etheral = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.540863037, -0.00247907639, 0.124786377, -1, 0, 0, 0, 0.999999523, 0, 0, 0, -1),
	BorderColor = t39
}
t43["[Revolver]"].Ice = {
	DisplayName = "Frozen",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Ice.rev,
	CFrame = CFrame.new(-0.0299072266, 0.0293902755, -0.0108032227, 1, 0, 0, 0, 0, 1, 0, -1, 0),
	BorderColor = t40
}
t43["[TacticalShotgun]"].Ice = {
	DisplayName = "Frozen",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Ice.tact,
	CFrame = CFrame.new(0.151062012, 0.0138154626, 0.000366210938, 1, 0, 0, 0, 0, 1, 0, -1, 0),
	BorderColor = t40
}
t43["[Knife]"]["Ice Sword"] = {
	DisplayName = "Ice Dagger",
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.248702049, 0.00454711914, -0.00390625, 2.44929371e-16, 1, 1.62920657e-7, 1.99519599e-23, 1.62920202e-7, -0.999997616, -1, 2.44929371e-16, 1.99520262e-23),
	BorderColor = t40
}
t43["[Double-Barrel SG]"].Ice = {
	DisplayName = "Frozen",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Ice.DB,
	CFrame = CFrame.new(-0.574920654, 0.309675515, 0.0344848633, -1, 0, 0, 0, 0, 1, 0, 1, 0),
	BorderColor = t40
}
t43["[RPG]"].Ice = {
	DisplayName = "Frozen",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Ice.RPG,
	CFrame = CFrame.new(-0.00628662109, -0.0235987902, -1.82954407, -4.37113883e-8, 1, 1.62920685e-7, 4.00923896e-13, -1.62920685e-7, 1, 1, 4.37113883e-8, 4.08045397e-13),
	BorderColor = t40,
	LauncherCFrame = CFrame.new(-0.00628662109, 0.00532734394, 0.364135742, -4.37113883e-8, 1, 0, 5.15450313e-13, 2.2531046e-20, 1, 1, 4.37113883e-8, 5.15450313e-13),
	LauncherMesh = script.Meshes.Ice.Launcher
}
t43["[Revolver]"].Hoodmas = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Hoodmas.revolver,
	CFrame = CFrame.new(0.00862121582, -0.000740110874, -0.0009765625, 1, 0, 0, 0, 1, 0, 0, 0, 1)
}
t43["[Double-Barrel SG]"].Hoodmas = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Hoodmas.db,
	CFrame = CFrame.new(0, 0, 0) * CFrame.Angles(0, math.pi, 0)
}
t43["[Shotgun]"].Hoodmas = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Hoodmas.shotgun,
	CFrame = CFrame.new(0, 0, 0) * CFrame.Angles(0, -1.5707963267948966, 0)
}
t43["[AR]"].Hoodmas = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Hoodmas.ar,
	CFrame = CFrame.new(0, 0, 0) * CFrame.Angles(0, math.pi, 0)
}
t43["[TacticalShotgun]"].Hoodmas = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Hoodmas.tact,
	CFrame = CFrame.new(0, 0, 0)
}
t43["[Flamethrower]"].Hoodmas = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Hoodmas.flamethrower,
	CFrame = CFrame.new(0, 0, 0) * CFrame.Angles(0, math.pi, 0)
}
t43["[RPG]"].Hoodmas = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Hoodmas.rpg,
	CFrame = CFrame.new(0, 0, 0) * CFrame.Angles(0, -1.5707963267948966, 0)
}
t43["[Knife]"].Hoodmas = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0, 0, 0)
}
t43["[Revolver]"].XMAS = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.XMAS.Rev,
	CFrame = CFrame.new(-0.0034942627, -0.0323467255, -0.000244140625, -1.00000095, 7.45058149e-9, 0, -7.45058149e-9, 0.999999523, 0, 0, 0, -1)
}
t43["[Knife]"].XMAS = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-1.27282023, -0.128097534, -0.0394134521, 2.75315642e-7, 0.719339967, 0.694658518, -4.80564211e-9, 0.694658518, -0.719339967, -1, 1.94707184e-7, 1.94707169e-7)
}
t43["[Flamethrower]"].XMAS = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.XMAS.Flamethrower,
	CFrame = CFrame.new(-0.528900146, 0.0900247097, 0.00065612793, 1, 0, 0, 0, 1, 0, 0, 0, 1)
}
t43["[RPG]"].XMAS = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.XMAS.rpg,
	CFrame = CFrame.new(0.0332183838, -0.105202198, -2.14428711, 4.37113883e-8, 0, 1, -5.72632016e-14, 1, 2.50305399e-21, -1, 5.72632016e-14, 4.37113883e-8),
	LauncherCFrame = CFrame.new(0.0412902832, 0.0782194138, -0.438598633, 4.37113883e-8, 8.14188054e-17, 1, -1.86270244e-9, 1, 2.50305399e-21, -1, -1.86258786e-9, 4.37113883e-8),
	LauncherMesh = script.Meshes.XMAS.Ornament
}
t43["[Double-Barrel SG]"].XMAS = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.XMAS.DB,
	CFrame = CFrame.new(1.39941406, 0.0596529841, -0.0409545898, 1, 0, 0, 0, 1, 0, 0, 0, 1)
}
t43["[Knife]"]["Crystal Karambit"] = {
	DisplayName = "King Karambit",
	Rarity = "Exclusive",
	CFrame = CFrame.new(-1.59968805, -0.0777282715, -0.0473022461, 0, 0.37460658, -0.927183867, 0, 0.927183867, 0.37460658, 1, 0, 0),
	BorderColor = t19
}
t43["[Knife]"]["Galaxy Karambit"] = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-1.28114009, -0.0814056396, -0.0313110352, -0.342020094, -0.939692557, 0, -0.939692557, 0.342020094, 0, -0, 0, -1),
	BorderColor = t20
}
t43["[Revolver]"]["Wild West"] = {
	Rarity = "Legendary",
	Crate = 999,
	TextureID = script.Meshes.WildWest.Rev,
	CFrame = CFrame.new(0.00323486328, -0.110876054, -0.00628662109, 0, 0, 0.999995708, 0, 1, 0, -1, 0, 0)
}
t43["[Double-Barrel SG]"]["Wild West"] = {
	Rarity = "Legendary",
	Crate = 999,
	TextureID = script.Meshes.WildWest.DB,
	CFrame = CFrame.new(-0.159378052, -0.123334587, -0.00241088867, 0, 0, -0.999995232, 0, 1, 0, 1, 0, 0)
}
t43["[Knife]"]["Wild West"] = {
	Rarity = "Legendary",
	Crate = 999,
	CFrame = CFrame.new(0.383782029, 0.0114746094, -0.00112915039, 0, -1, 0, 1, 0, 0, 0, 0, 1)
}
t43["[Knife]"].WinterKarambit = {
	Rarity = "Exclusive",
	DisplayName = "Ice Karambit",
	CFrame = CFrame.new(0.383782029, 0.0114746094, -0.00112915039, 0, -1, 0, 1, 0, 0, 0, 0, 1)
}
t43["[Revolver]"].Portal = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Portal.rev,
	BorderColor = t2,
	CFrame = CFrame.new(0.072303772, 0.0471935868, -0.0138244629, -1, 0, 0, 0, 0.99999994, 0, 0, 0, -1)
}
t43["[TacticalShotgun]"].Portal = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Portal.Tact,
	BorderColor = t2,
	CFrame = CFrame.new(-1.0434494, 0.0293064713, -0.063079834, -1, 0, 0, 0, 1, 0, 0, 0, -1)
}
t43["[Double-Barrel SG]"].Portal = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Portal.DB,
	BorderColor = t2,
	CFrame = CFrame.new(0.296951294, -0.054553628, 0.0379638672, 0.99999702, 0, 0, 0, 1, 0, 0, 0, 1)
}
t43["[Knife]"].Portal = {
	Rarity = "Exclusive",
	BorderColor = t2,
	CFrame = CFrame.new(-0.102067709, 0.150634766, -0.00653076172, 0, 0.999999225, 0, 0.999999166, 0, 0, 0, 0, -1)
}
t43["[RPG]"].Portal = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Portal.rpg,
	BorderColor = t2,
	CFrame = CFrame.new(0.00946044922, -0.19871664, 0.647293091, 4.37114167e-8, -6.46234854e-27, 1, -4.00862828e-13, 1, 1.75222655e-20, -1, 4.00862828e-13, 4.37113599e-8),
	LauncherCFrame = CFrame.new(-0.0126037598, 0.00348734856, -0.17477417, 4.37114167e-8, -8.07793567e-27, 1, -5.15389272e-13, 1, 2.2528369e-20, -1, 5.15389272e-13, 4.37113599e-8),
	LauncherMesh = script.Meshes.Portal.launcher
}
t43["[Revolver]"].Ninja = {
	Rarity = "Legendary",
	Crate = 999,
	TextureID = script.Meshes.Ninja.NinjaRev,
	CFrame = CFrame.new(0.0598754883, 0.102456093, 0.00305175781, 0, 0, -1, 0, 1, 0, 1, 0, 0)
}
t43["[Double-Barrel SG]"].Ninja = {
	Rarity = "Legendary",
	Crate = 999,
	TextureID = script.Meshes.Ninja.NinjaDB,
	CFrame = CFrame.new(-0.0128631592, 0.0259246826, -0.00207519531, 0, 0, 1, 0, 1, 0, -1, 0, 0)
}
t43["[Revolver]"].Love = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Love.rev,
	BorderColor = t,
	CFrame = CFrame.new(-0.0348358154, -0.112736881, 0.0156860352, 1, 0, 0, 0, 1, 0, 0, 0, 1)
}
t43["[TacticalShotgun]"].Love = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Love.Tact,
	BorderColor = t,
	CFrame = CFrame.new(-0.0231781006, -0.114733696, 0.0161743164, 0, 0, 0.999999821, 0, 0.999998748, 0, -1, 0, 0)
}
t43["[Double-Barrel SG]"].Love = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Love.DB,
	BorderColor = t,
	CFrame = CFrame.new(0.159469604, -0.16393137, -0.00659179688, -1, 0, 0, 0, 0.999999106, 0, 0, 0, -1)
}
t43["[RPG]"].Love = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Love.rpg,
	BorderColor = t,
	CFrame = CFrame.new(0.020324707, -0.0424976349, 0.149459839, -4.37113883e-8, -5.55111512e-17, -1, 3.60756173e-12, 1, 5.53534575e-17, 1, 3.60756173e-12, -4.37113883e-8),
	LauncherCFrame = CFrame.new(0.020690918, 0.02942276, -0.542907715, -4.37113883e-8, -5.55111512e-17, -1, 3.72208818e-12, 1, 5.53484481e-17, 1, 3.72208818e-12, -4.37113883e-8),
	LauncherMesh = script.Meshes.Love.Launcher
}
t43["[Flamethrower]"].Love = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Love.FT,
	CFrame = CFrame.new(0.306655884, -0.30743885, -0.00744628906, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t
}
t43["[Knife]"].Love = {
	Rarity = "Exclusive",
	BorderColor = t,
	CFrame = CFrame.new(-0.352311015, 0.0614624023, -0.0600585938, 5.96049716e-8, 1, 3.97904366e-13, -1, 5.96049716e-8, -9.94765387e-14, -9.94765658e-14, -3.97904366e-13, 1)
}
t43["[Revolver]"].Cupid = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Cupid.rev,
	BorderColor = t,
	CFrame = CFrame.new(0.0240020752, 0.229963183, -0.0170898438, 0, 0, -1, 0, 1, 0, 1, 0, 0)
}
t43["[Double-Barrel SG]"].Cupid = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Cupid.db,
	BorderColor = t,
	CFrame = CFrame.new(-0.0375976562, 0.048615396, 0.00555419922, 0, 0, 1, 0, 0.999998212, 0, -1, 0, 0)
}
t43["[Knife]"].Cupid = {
	Rarity = "Exclusive",
	BorderColor = t,
	CFrame = CFrame.new(0.248047352, -0.0400543213, -0.0659179688, 0, 1, 0, 0.999998093, 0, 0, 0, 0, -1)
}
t43["[RPG]"].Cupid = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Cupid.rpg,
	BorderColor = t,
	CFrame = CFrame.new(0.00213623047, 0.156091571, 1.50897217, -4.37113883e-8, 1, -8.8817842e-16, 1.4601792e-11, -8.87540127e-16, 1, 1, 4.37113883e-8, 1.4601792e-11),
	LauncherCFrame = CFrame.new(0.282226562, 0.142233849, -0.418685913, -4.37113883e-8, 1, -8.8817842e-16, 1.47163184e-11, -8.87535151e-16, 1, 1, 4.37113883e-8, 1.47163184e-11),
	LauncherMesh = script.Meshes.Cupid.Launcher
}
t43["[Revolver]"].Shader = {
	Rarity = "Exclusive",
	DisplayName = "Squid",
	TextureID = script.Meshes.Shader.Rev,
	CFrame = CFrame.new(0.00216674805, 0.0199100971, -0.00390625, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t25
}
t43["[Double-Barrel SG]"].Shader = {
	Rarity = "Exclusive",
	DisplayName = "Panda",
	TextureID = script.Meshes.Shader.DB,
	CFrame = CFrame.new(-0.0402069092, -0.0140712261, -0.0110473633, 0, 0, 1, 0, 0.999995232, 0, -1, 0, 0),
	BorderColor = t25
}
t43["[RPG]"].Shader = {
	Rarity = "Exclusive",
	DisplayName = "Arcade",
	TextureID = script.Meshes.Shader.RPG,
	CFrame = CFrame.new(-0.020324707, 0.0273060203, 0.97354126, 1, 0, -4.37113883e-8, 1.05004345e-14, 1, 2.40221937e-7, 4.37113883e-8, 2.40221937e-7, 1),
	LauncherCFrame = CFrame.new(-0.00769042969, -0.0627783537, -1.30299377, 1, 0, -4.37113883e-8, 1.05004396e-14, 1, 2.4022205e-7, 4.37113883e-8, 2.4022205e-7, 1),
	LauncherMesh = script.Meshes.Shader.Bear,
	BorderColor = t25
}
t43["[Knife]"].Shader = {
	Rarity = "Exclusive",
	DisplayName = "Chain",
	CFrame = CFrame.new(0.338645697, 0.000183105469, 0.0258331299, -1, 0, 0, 0, -1, 0, 0, 0, 1),
	BorderColor = t25
}
t43["[Flamethrower]"].Shader = {
	Rarity = "Exclusive",
	DisplayName = "Boba",
	TextureID = script.Meshes.Shader.FT,
	CFrame = CFrame.new(0.144821167, 0.0677314401, -0.00170898438, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t25
}
t43["[Knife]"]["Dual Bayonets"] = {
	Rarity = "Legendary",
	Crate = 999,
	CFrame = CFrame.new(-0.520424962, 0.0484008789, -0.00109863281, 0, 1, 0, 1, 0, 0, 0, 0, -1)
}
t43["[Knife]"]["RGB Dual Bayonets"] = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.520424962, 0.0484008789, -0.00109863281, 0, 1, 0, 1, 0, 0, 0, 0, -1),
	BorderColor = t15
}
t43["[Revolver]"].Military = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Military.Rev,
	CFrame = CFrame.new(-0.0181350708, -0.10841608, -0.00543212891, 0, 0, 1, 1.49010297e-8, 1, 0, -1, 1.49010297e-8, 0),
	BorderColor = t11
}
t43["[TacticalShotgun]"].Military = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Military.Tact,
	CFrame = CFrame.new(-0.916564941, -0.0996659398, 0.128448486, 0, 0, 0.999999642, 2.98023224e-8, 1.00000012, 0, -1.00000012, -2.98023224e-8, 0),
	BorderColor = t11
}
t43["[AUG]"].Military = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Military.Aug,
	CFrame = CFrame.new(0.108810425, 0.0431235433, 0.018737793, 0, 0, 1, 0, 1.00000012, 0, -1.00000012, 0, 0),
	BorderColor = t11
}
t43["[RPG]"].Military = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Military.RPG,
	BorderColor = t11,
	CFrame = CFrame.new(-0.0317993164, 0.0230810642, 0.252548218, -1, -4.06575815e-20, 4.37113883e-8, -3.3601404e-13, 1, -7.68710379e-6, -4.37113883e-8, -7.68710379e-6, -1),
	LauncherCFrame = CFrame.new(0.000793457031, 0.00350522995, 0.530632019, -1, -2.71050543e-20, 4.37113883e-8, -3.3601404e-13, 1, -7.68710379e-6, -4.37113883e-8, -7.68710379e-6, -1),
	LauncherMesh = script.Meshes.Military.Launcher
}
t43["[Double-Barrel SG]"].Military = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Military.db,
	CFrame = CFrame.new(0.547592163, 0.0359069705, -0.00466918945, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t11
}
t43["[Knife]"].Military = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.0253430605, 0.106079102, 0.000465393066, 0, 3.25960725e-9, -1, 0, 1, 3.25960747e-9, 1, 0, -0),
	BorderColor = t11
}
t43["[Vehicle]"]["Toy Tank"] = {
	Rarity = "Exclusive",
	BorderColor = t11
}
t43["[Vehicle]"].Tractor = {
	Rarity = "Exclusive",
	BorderColor = t11
}
t43["[Vehicle]"].Cow = {
	Rarity = "Exclusive",
	BorderColor = t11
}
t43["[Revolver]"].Ruby = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Ruby.rev,
	CFrame = CFrame.new(0.0331878662, -0.0243580937, 0.000518798828, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t3
}
t43["[Double-Barrel SG]"].Ruby = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Ruby.db,
	CFrame = CFrame.new(-0.0772705078, -0.0124946237, -0.00723266602, 0, 0, 0.999999642, 0, 1, 0, -1, 0, 0),
	BorderColor = t3
}
t43["[RPG]"].Ruby = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Ruby.RPG,
	CFrame = CFrame.new(-0.00457763672, 0.226767719, 0.190460205, 1, 5.82076609e-11, -4.37113883e-8, -5.78716935e-11, 1, 7.68612699e-6, 4.37113883e-8, -7.68612699e-6, 1),
	LauncherCFrame = CFrame.new(0.00180053711, 0.000730276108, 0.176605225, 1, 5.82076609e-11, -4.37113883e-8, -5.78716935e-11, 1, 7.68612699e-6, 4.37113883e-8, -7.68612699e-6, 1),
	LauncherMesh = script.Meshes.Ruby.Launcher,
	BorderColor = t3
}
t43["[Flamethrower]"].Ruby = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Ruby.ft,
	CFrame = CFrame.new(0.262329102, 0.352797449, -0.00415039062, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t3
}
t43["[Knife]"]["Ruby Fan"] = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.531107247, -0.00726318359, 0.0272521973, 0, 1, 0, -1, 0, 0, 0, 0, 1),
	BorderColor = t3
}
t43["[Vehicle]"].Beatle = {
	Rarity = "Exclusive"
}
t43["[Vehicle]"].TriWheel = {
	Rarity = "Exclusive"
}
t43["[Vehicle]"]["TriWheel Red"] = {
	Rarity = "Legendary",
	Crate = 999
}
t43["[House]"]["Modern Town"] = {
	Rarity = "Exclusive"
}
t43["[House]"]["Holiday Town"] = {
	Rarity = "Exclusive"
}
t43["[House]"]["Gingerbread House"] = {
	Rarity = "Exclusive"
}
t43["[Knife]"].Spatula = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.301204205, 0.0112304688, -0.0121459961, 0, 1, 0, 0, 0, -1, -1, 0, 0)
}
t43["[House]"]["Pizza Restaurant"] = {
	Rarity = "Exclusive"
}
t43["[Vehicle]"]["Delivery Moped"] = {
	Rarity = "Exclusive"
}
t43["[Vehicle]"]["Delivery Car"] = {
	Rarity = "Exclusive"
}
t43["[Revolver]"].Gothic = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.gothic.Rev,
	CFrame = CFrame.new(-0.0787200928, 0.0141905546, -0.00573730469, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t8
}
t43["[Double-Barrel SG]"].Gothic = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.gothic.db,
	CFrame = CFrame.new(-0.194915771, 0.174392939, -0.001953125, 0.999998927, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t8
}
t43["[Drum-Shotgun]"].Gothic = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.gothic.Drum,
	CFrame = CFrame.new(0.0383834839, 0.183659613, 0.00665283203, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t8
}
t43["[RPG]"].Gothic = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.gothic.rpg,
	CFrame = CFrame.new(0.0112915039, -0.00845080614, 0.563346863, 4.37113883e-8, 3.97903932e-13, 1, -2.4017919e-7, 1, 4.08402479e-13, -1, 2.4017919e-7, 4.37113883e-8),
	LauncherCFrame = CFrame.new(0.0000610351562, 0.00457000732, -0.492790222, 4.37113883e-8, 3.97903932e-13, 0.999999642, -2.40179304e-7, 1, 4.08402343e-13, -1, 2.40179304e-7, 4.37113741e-8),
	LauncherMesh = script.Meshes.gothic.Launcher,
	BorderColor = t8
}
t43["[Knife]"].Gothic = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.140083313, 0.0152206421, 0.00164794922, 0, 1, 0, 1, 0, 0, 0, 0, -1),
	BorderColor = t8
}
t43["[House]"]["Garage Home"] = {
	Rarity = "Exclusive"
}
t43["[Vehicle]"]["Muscle B"] = {
	Rarity = "Exclusive"
}
t43["[Vehicle]"]["Muscle B [Black]"] = {
	Rarity = "Legendary",
	Crate = 999
}
t43["[Vehicle]"]["Muscle C"] = {
	Rarity = "Exclusive"
}
t43["[Vehicle]"]["Muscle C [Black]"] = {
	Rarity = "Legendary",
	Crate = 999
}
t43["[Vehicle]"]["Muscle C [Purple]"] = {
	Rarity = "Legendary",
	Crate = 999
}
t43["[Vehicle]"]["SUV [Black]"] = {
	DisplayName = "PogiMobile [SUV]",
	Rarity = "Exclusive"
}
t43["[Vehicle]"].Police = {
	Rarity = "Exclusive"
}
t43["[Vehicle]"].Sedan = {
	Rarity = "Exclusive"
}
t43["[Vehicle]"]["GT Kart"] = {
	Rarity = "Legendary",
	Crate = 999
}
t43["[Vehicle]"]["Supe Kart"] = {
	Rarity = "Legendary",
	Crate = 999
}
t43["[Vehicle]"].McMelon = {
	Rarity = "Legendary",
	Crate = 999
}
t43["[Knife]"]["Blue Dagger"] = {
	DisplayName = "Blue Blaze",
	Rarity = "Exclusive",
	BorderColor = t19,
	CFrame = CFrame.new(0.672592163, -0.0405571461, -0.129821777, 5.96044032e-8, 0.999998093, -3.97903607e-13, -0.999990463, -5.96044032e-8, 9.94756171e-14, -9.94756171e-14, -3.97903607e-13, 1)
}
t43["[Knife]"]["Purple Dagger"] = {
	DisplayName = "Purple Blaze",
	Rarity = "Exclusive",
	BorderColor = t4,
	CFrame = CFrame.new(0.680389404, -0.0405454636, -0.0369262695, 5.96057674e-8, 0.999998093, 1.19371158e-12, 0.999990463, -1.78813664e-7, -2.98427868e-13, -9.94784563e-14, 3.97905884e-13, -1)
}
t43["[Knife]"]["Green Dagger"] = {
	DisplayName = "Green Blaze",
	Rarity = "Exclusive",
	BorderColor = t34,
	CFrame = CFrame.new(0.0952148438, -0.0405509472, -0.0215454102, 5.96057674e-8, 0.999998093, 1.19371158e-12, 0.999990463, -1.78813664e-7, -2.98427868e-13, -9.94784563e-14, 3.97905884e-13, -1)
}
t43["[Knife]"]["Red Dagger"] = {
	DisplayName = "Red Blaze",
	Rarity = "Exclusive",
	BorderColor = t26,
	CFrame = CFrame.new(0.105102539, -0.0555841923, -0.0150146484, -5.96057674e-8, 0.999998093, -1.19371158e-12, -0.999990463, -1.78813664e-7, 2.98427868e-13, 9.94784563e-14, 3.97905884e-13, 1)
}
t43["[Knife]"]["Penguin Ice Cream"] = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.0781555176, 0.0322579145, -0.172119141, -8.67361738e-19, 1, 4.18487431e-8, 1.86264515e-9, -4.55740334e-8, 1, 1, -8.22861671e-17, 1.86264515e-9),
	BorderColor = t12
}
t43["[Revolver]"].Penguin = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Penguin.rev,
	CFrame = CFrame.new(-0.202697754, 0.0907911062, 0.0120239258, 2.46913861e-12, -3.7252903e-8, 1, 2.98028908e-8, 1.00000191, -3.7252903e-8, -1, -2.98028908e-8, -2.46916289e-12),
	BorderColor = t12
}
t43["[Double-Barrel SG]"].Penguin = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Penguin.db,
	CFrame = CFrame.new(0.00805664062, 0.10456717, -0.0380859375, -2.87964097e-16, -9.31328259e-9, -0.99999994, 9.31322686e-10, 1.00000036, 8.38193159e-9, 1, 1.86264537e-9, 2.90566156e-16),
	BorderColor = t12
}
t43["[RPG]"].Penguin = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Penguin.rpg,
	CFrame = CFrame.new(-0.0556030273, 0.0265565515, 1.0914917, 1, 5.58498714e-9, -4.37113989e-8, 5.5850089e-9, 1.0000031, 4.9060327e-7, 4.37113918e-8, 4.90604634e-7, 1.00000024),
	LauncherCFrame = CFrame.new(-0.00408935547, -0.00542700291, 0.0866088867, 1, -4.37113883e-8, -9.28367105e-10, 9.283877e-10, 4.82221196e-7, -1.0000006, 4.37113883e-8, 1, -4.82221481e-7),
	LauncherMesh = script.Meshes.Penguin.Launcher,
	BorderColor = t12
}
t43["[Flamethrower]"].Penguin = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Penguin.FT,
	CFrame = CFrame.new(0.146240234, 0.487559378, -0.0191040039, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t12
}
t43["[Knife]"].Metal = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.273397565, 0.00601196289, 0.00988769531, 0, 1, 0, -0.999998927, 0, 0, 0, 0, 1)
}
t43["[Revolver]"].Metal = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Metal.rev,
	CFrame = CFrame.new(-0.0964050293, -0.0217685103, -0.000549316406, 1, 0, -1.50995803e-7, 0, 0.999999642, 0, 1.50995803e-7, 0, 1)
}
t43["[Double-Barrel SG]"].Metal = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Metal.db,
	CFrame = CFrame.new(-0.125686646, -0.135336846, 0.00628662109, 0, 0, -1, 0, 0.999998212, 0, 1, 0, 0)
}
t43["[Flamethrower]"].Metal = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Metal.ft,
	CFrame = CFrame.new(0.14163208, 0.573509276, 0.024230957, 0, 0, -1, 0, 0.999999046, 0, 1, 0, 0)
}
t43["[Rifle]"].Metal = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Metal.rifle,
	CFrame = CFrame.new(0.285713196, 0.0110580921, -0.000793457031, 2.01746307e-17, -2.32830588e-10, 1.00000024, -3.18550298e-17, 0.999999523, -2.32830644e-10, -1, 3.18550232e-17, -2.01746307e-17)
}
t43["[RPG]"].Metal = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Metal.rpg,
	CFrame = CFrame.new(-0.00189208984, 0.109036505, 0.657577515, -1, 8.88178314e-16, 4.37113741e-8, -9.08680958e-16, 0.999999881, -4.69042416e-10, -4.37113883e-8, 4.69042527e-10, -0.999999642),
	LauncherCFrame = CFrame.new(-0.00189208984, -0.000738143921, -0.14730072, -1, 8.8817842e-16, 4.37113812e-8, -9.0868604e-16, 0.999999881, -4.69157047e-10, -4.37113883e-8, 4.69157102e-10, -0.999999821),
	LauncherMesh = script.Meshes.Metal.launcher
}
t43["[Revolver]"]["Iced Out"] = {
	Rarity = "Legendary",
	Crate = 1,
	TextureID = script.Meshes.IcedOut.rev,
	CFrame = CFrame.new(-0.0419578552, -0.0496253371, -0.0009765625, 0, 0, -1, 0, 1, 0, 1, 0, 0)
}
t43["[Double-Barrel SG]"]["Iced Out"] = {
	Rarity = "Legendary",
	Crate = 1,
	TextureID = script.Meshes.IcedOut.db,
	CFrame = CFrame.new(-0.0154724121, -0.0110113621, -0.00543212891, 0, 0, 1.00000036, 0, 1.00000036, 0, -1, 0, 0)
}
t43["[Knife]"]["Iced Out"] = {
	Rarity = "Legendary",
	Crate = 1,
	CFrame = CFrame.new(-1.58911133, 0.185030937, -0.00385284424, -1.00000036, 0, 0, 0, 0.999999881, 0, 0, 0, -1)
}
t43["[Revolver]"].Cat = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Cat.Rev,
	BorderColor = t9,
	CFrame = CFrame.new(-0.0353851318, 0.0917409062, -0.001953125, 1, 0, 0, 0, 1, -3.25059848e-30, 0, -3.25059848e-30, 1)
}
t43["[RPG]"].Cat = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Cat.rpg,
	BorderColor = t9,
	CFrame = CFrame.new(-0.0182495117, 0.288909316, -0.0680465698, -4.37113883e-8, 4.54747351e-13, -1, 1.92143443e-6, 1, -5.3873594e-13, 1, 1.92143443e-6, -4.37113883e-8),
	LauncherCFrame = CFrame.new(0.00256347656, 0.0618466139, -0.43542099, -1, 4.54747351e-13, 0, -4.54747351e-13, 1, -1.92143443e-6, 0, 1.92143443e-6, -1),
	LauncherMesh = script.Meshes.Cat.Rocket
}
t43["[Drum-Shotgun]"].Cat = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Cat.drum,
	BorderColor = t9,
	CFrame = CFrame.new(-0.0637664795, 0.164270639, 0.00408935547, -1, 1.62920685e-7, 1.79568244e-22, 1.62920685e-7, 1, -2.44927253e-16, 1.99519584e-23, -2.44929794e-16, -1)
}
t43["[Knife]"].Cat = {
	Rarity = "Exclusive",
	BorderColor = t9,
	CFrame = CFrame.new(-1.25782871, 0.0180130005, 0.0354003906, 0, 5.96046448e-8, 1, 0, 1, -5.96046448e-8, -1, 0, 0)
}
t43["[Double-Barrel SG]"].Cat = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Cat.db,
	BorderColor = t9,
	CFrame = CFrame.new(-0.321357727, -0.021577239, -0.000366210938, -1, 0, 0, 0, 1, -3.25059773e-30, 0, 3.25059773e-30, -1)
}
t43["[Revolver]"].Unicorn = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Unicorn.rev,
	CFrame = CFrame.new(-0.105384827, 0.208259106, 0.00799560547, 1, -5.87381323e-27, 0, -5.87381323e-27, 1, 0, 0, 0, 1),
	BorderColor = t27
}
t43["[Knife]"].Unicorn = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.0699813366, -0.0199928284, 0.151672363, 6.21539241e-22, 1, 0, 1, 6.21539241e-22, -3.57623663e-17, 3.57623663e-17, 0, -1),
	BorderColor = t27
}
t43["[Double-Barrel SG]"].Unicorn = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Unicorn.db,
	CFrame = CFrame.new(0.204410553, 0.268578529, 0.0223999023, -1.00000572, 2.90278896e-27, 0, -2.90275526e-27, 0.999988556, 0, 0, 0, -0.999994278),
	BorderColor = t27
}
t43["[TacticalShotgun]"].Unicorn = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Unicorn.tact,
	CFrame = CFrame.new(-1.15197754, 0.214885235, 0.00622558594, 0.999999523, -5.68433918e-14, 1.8623002e-9, -8.04312603e-14, 1.00000012, -4.54747351e-12, 1.86229743e-9, 4.54747351e-12, 1.00000012),
	BorderColor = t27
}
t43["[RPG]"].Unicorn = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Unicorn.rpg,
	CFrame = CFrame.new(0.0617675781, 0.388903856, 0.322414398, -4.37113883e-8, 2.84217128e-14, -1, 1.20089595e-7, 1, -3.36709962e-14, 1, 1.20089595e-7, -4.37113883e-8),
	LauncherCFrame = CFrame.new(0.00793457031, -0.00685334206, 0.199073792, -4.37115126e-8, 2.84215908e-14, -0.999998569, 1.2009005e-7, 0.999995708, -3.36709556e-14, 1.00000286, 1.20089197e-7, -4.37113243e-8),
	LauncherMesh = script.Meshes.Unicorn.launcher,
	BorderColor = t27
}
t43["[Vehicle]"].Unicorn = {
	Rarity = "Exclusive",
	BorderColor = t27
}
t43["[Knife]"].Reptile = {
	Rarity = "Legendary",
	Crate = 1,
	CFrame = CFrame.new(0.117903709, 0.274299622, -0.0466308594, 1, 0, 0, 0, 0.999995708, 0, 0, 0, 0.999995708)
}
t43["[Revolver]"].Reptile = {
	Rarity = "Legendary",
	Crate = 1,
	TextureID = script.Meshes.Reptile.rev,
	CFrame = CFrame.new(0.0178756714, 0.0200323462, -0.00146484375, 1, 0, 0, 0, 0.999995708, 0, 0, 0, 0.999995708)
}
t43["[Double-Barrel SG]"].Reptile = {
	Rarity = "Legendary",
	Crate = 1,
	TextureID = script.Meshes.Reptile.db,
	CFrame = CFrame.new(-0.277816772, -0.0448647141, 0.0176391602, -1, 0, 0, 0, 0.999995708, 0, 0, 0, -0.999995708)
}
t43["[Knife]"].Boy = {
	Rarity = "Exclusive",
	DisplayName = "His",
	CFrame = CFrame.new(-0.0212402344, 0.169678688, -0.0283966064, -5.96044032e-8, 0.999998093, 3.97903607e-13, 0.999990463, -5.96044032e-8, -9.94756171e-14, 9.94756171e-14, -3.97903607e-13, -1),
	BorderColor = t19
}
t43["[Knife]"].Girl = {
	Rarity = "Exclusive",
	DisplayName = "Hers",
	CFrame = CFrame.new(0.168884277, 0.0223870277, 0.0336074829, 1.03316403e-7, 0.999998093, -8.7420851e-8, 0.999990463, -2.22523965e-7, -2.82794675e-13, -1.03298595e-13, -8.74220518e-8, -0.999997139),
	BorderColor = t
}
t43["[Vehicle]"]["Electric Car"] = {
	Rarity = "Legendary",
	Crate = 1
}
t43["[Vehicle]"].Ultra = {
	Rarity = "Legendary",
	Crate = 1
}
t43["[Vehicle]"].Rayliner = {
	Rarity = "Legendary",
	Crate = 1
}
t43["[Vehicle]"].Ranger = {
	Rarity = "Legendary",
	Crate = 1
}
t43["[Vehicle]"].Ambulance = {
	Rarity = "Exclusive"
}
t43["[Knife]"].Aqua = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.0699813366, -0.0199928284, 0.151672363, 6.21539241e-22, 1, 0, 1, 6.21539241e-22, -3.57623663e-17, 3.57623663e-17, 0, -1),
	BorderColor = t19
}
t43["[RPG]"].Aqua = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Aqua.rpg,
	CFrame = CFrame.new(-0.0422363281, 0.243108392, -0.243370056, -4.37113883e-8, 1.79695434e-18, -1, -5.64731205e-13, 1, -1.7722692e-18, 1, -5.64731205e-13, -4.37113883e-8),
	LauncherCFrame = CFrame.new(0.00384521484, 0.00943088531, -0.653934479, -1, 1.73472337e-18, 4.37113883e-8, -1.7772753e-18, 1, -9.73473906e-13, -4.37113883e-8, 9.73473906e-13, -1),
	LauncherMesh = script.Meshes.Aqua.Rocket,
	BorderColor = t19
}
t43["[Revolver]"].Aqua = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Aqua.rev,
	CFrame = CFrame.new(-0.105384827, 0.208259106, 0.00799560547, 1, -5.87381323e-27, 0, -5.87381323e-27, 1, 0, 0, 0, 1),
	BorderColor = t19
}
t43["[Double-Barrel SG]"].Aqua = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Aqua.db,
	CFrame = CFrame.new(0.204410553, 0.268578529, 0.0223999023, -1.00000572, 2.90278896e-27, 0, -2.90275526e-27, 0.999988556, 0, 0, 0, -0.999994278),
	BorderColor = t19
}
t43["[Knife]"].Wire = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.114868164, 0.13845396, -0.0218524933, 3.97903038e-13, 0.999998093, 4.0978243e-8, -9.94754816e-14, -7.07802172e-8, -0.999992371, -0.999998569, -3.97903607e-13, -9.94758068e-14),
	BorderColor = t19
}
t43["[Revolver]"].Wire = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Wire.rev,
	CFrame = CFrame.new(0.00971221924, 0.0132867098, 0.000122070312, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t19
}
t43["[Double-Barrel SG]"].Wire = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Wire.db,
	CFrame = CFrame.new(-0.12754631, -0.0147626996, -0.0191040039, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t19
}
t43["[SMG]"].Wire = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Wire.smg,
	CFrame = CFrame.new(0.228622437, -0.115716159, -0.0379638672, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t19
}
t43["[Flamethrower]"].Wire = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Wire.ft,
	CFrame = CFrame.new(0.484739304, 0.240048289, 0.0125732422, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t19
}
t43["[RPG]"].Wire = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Wire.rpg,
	CFrame = CFrame.new(-0.000854492188, 0.044478178, 0.30198288, -1, 2.27373621e-13, 4.37113883e-8, -2.27537661e-13, 1, -3.75266085e-9, -4.37113883e-8, 3.75266085e-9, -1),
	LauncherCFrame = CFrame.new(-0.000854492188, -0.00822412968, 0.0817947388, -1, 2.27373621e-13, 4.37113883e-8, -2.27537661e-13, 1, -3.75277542e-9, -4.37113883e-8, 3.75277542e-9, -1),
	LauncherMesh = script.Meshes.Wire.Rocket,
	BorderColor = t19
}
t43["[Knife]"].SoulII = {
	DisplayName = "Ghost",
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.0699813366, -0.0199928284, 0.151672363, 6.21539241e-22, 1, 0, 1, 6.21539241e-22, -3.57623663e-17, 3.57623663e-17, 0, -1),
	BorderColor = t38
}
t43["[RPG]"].SoulII = {
	DisplayName = "Ghost",
	Rarity = "Exclusive",
	TextureID = script.Meshes.SoulII.rpg,
	CFrame = CFrame.new(-0.0422363281, 0.243108392, -0.243370056, -4.37113883e-8, 1.79695434e-18, -1, -5.64731205e-13, 1, -1.7722692e-18, 1, -5.64731205e-13, -4.37113883e-8),
	LauncherCFrame = CFrame.new(0.00384521484, 0.00943088531, -0.653934479, -1, 1.73472337e-18, 4.37113883e-8, -1.7772753e-18, 1, -9.73473906e-13, -4.37113883e-8, 9.73473906e-13, -1),
	LauncherMesh = script.Meshes.SoulII.Rocket,
	BorderColor = t38
}
t43["[Revolver]"].SoulII = {
	DisplayName = "Ghost",
	Rarity = "Exclusive",
	TextureID = script.Meshes.SoulII.rev,
	CFrame = CFrame.new(-0.105384827, 0.208259106, 0.00799560547, 1, -5.87381323e-27, 0, -5.87381323e-27, 1, 0, 0, 0, 1),
	BorderColor = t38
}
t43["[Double-Barrel SG]"].SoulII = {
	DisplayName = "Ghost",
	Rarity = "Exclusive",
	TextureID = script.Meshes.SoulII.db,
	CFrame = CFrame.new(-0.15, 0, 0, -1.00000572, 2.90278896e-27, 0, -2.90275526e-27, 0.999988556, 0, 0, 0, -0.999994278),
	BorderColor = t38
}
t43["[Vehicle]"].SoulII = {
	DisplayName = "Ghost",
	Rarity = "Exclusive",
	BorderColor = t38
}
t43["[Knife]"].Nightmare = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.0172729492, 0.016535759, -0.0452766418, -3.97903607e-13, -5.96044032e-8, -0.999998093, 9.94756171e-14, 0.999990463, 5.96044032e-8, 1, 9.94756171e-14, 3.97903607e-13),
	BorderColor = t37
}
t43["[Revolver]"].Nightmare = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Nightmare.rev,
	CFrame = CFrame.new(0.200012207, -0.0815875828, 0.0110473633, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t37
}
t43["[Double-Barrel SG]"].Nightmare = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Nightmare.db,
	CFrame = CFrame.new(0.36031723, 0.00864857435, -0.00158691406, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t37
}
t43["[RPG]"].Nightmare = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Nightmare.rpg,
	CFrame = CFrame.new(0.00720214844, 0.0332263708, 0.887256622, -4.37113883e-8, -3.23117427e-27, -1, 8.58948112e-13, 1, -3.75458152e-20, 1, 8.58948112e-13, -4.37113883e-8),
	LauncherCFrame = CFrame.new(-0.0835571289, -0.00100052357, 0.105564117, 3.23117427e-27, -4.37113741e-8, -1, -1, 9.73474231e-13, -4.25519252e-20, -9.73474556e-13, 0.999999642, -4.37113883e-8),
	LauncherMesh = script.Meshes.Nightmare.launcher,
	BorderColor = t37
}
t43["[Flamethrower]"].Nightmare = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Nightmare.ft,
	CFrame = CFrame.new(0.395851135, 0.238022804, 0.079284668, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t37
}
t43["[Vehicle]"].Nightmare = {
	Rarity = "Exclusive",
	BorderColor = t37
}
t43["[Revolver]"].Butterfly = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Butterfly.Rev,
	CFrame = CFrame.new(0.0578613281, -0.0479719043, -0.00115966797, -1.00000405, 1.15596135e-16, 1.64267286e-30, -1.15596135e-16, 1, 2.99751983e-14, 1.66683049e-30, -2.99751983e-14, -1.00000405),
	BorderColor = t
}
t43["[Knife]"].Butterfly = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.248047352, -0.0400543213, -0.0659179688, 0, 1, 0, 0.999998093, 0, 0, 0, 0, -1),
	BorderColor = t
}
t43["[Double-Barrel SG]"].Butterfly = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Butterfly.DB,
	CFrame = CFrame.new(0.36031723, 0.00864857435, -0.00158691406, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t
}
t43["[Revolver]"].Emerald = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Emerald.Rev,
	CFrame = CFrame.new(0.200012207, -0.0815875828, 0.0110473633, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t23
}
t43["[Knife]"]["Emerald-Bayonet"] = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.248047352, -0.0400543213, -0.0659179688, 0, 1, 0, 0.999998093, 0, 0, 0, 0, -1),
	BorderColor = t23
}
t43["[Double-Barrel SG]"].Emerald = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Emerald.DB,
	CFrame = CFrame.new(0.200012207, -0.0815875828, 0.0110473633, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t23
}
t43["[AK47]"].Emerald = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Emerald.AK,
	CFrame = CFrame.new(0.200012207, -0.0815875828, 0.0110473633, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t23
}
t43["[Knife]"].GPOII = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.248047352, -0.0400543213, -0.0659179688, 0, 1, 0, 0.999998093, 0, 0, 0, 0, -1),
	BorderColor = t31
}
t43["[SMG]"].GPOII = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.GPOII.Uzi,
	CFrame = CFrame.new(-0.300012207, -0.0815875828, 0.0110473633, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t31
}
t43["[AK47]"].GPOII = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.GPOII.AK,
	CFrame = CFrame.new(-0.200012207, -0.0815875828, 0.0110473633, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t31
}
t43["[AUG]"].GPOII = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.GPOII.AUG,
	CFrame = CFrame.new(-0.200012207, -0.0815875828, 0.0110473633, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t31
}
t43["[RPG]"].GPOII = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.GPOII.RPG,
	CFrame = CFrame.new(-0.4, 0.2, 0.9, -4.37113883e-8, -3.23117427e-27, 1, 8.58948112e-13, 1, -3.75458152e-20, -1, 8.58948112e-13, -4.37113883e-8),
	LauncherCFrame = CFrame.new(-0.35, 0.3, -0.1, 0, 0, 1, 0, -1, 0, 1, 0, 0),
	LauncherMesh = script.Meshes.GPOII.Rocket,
	BorderColor = t31
}
t43["[Double-Barrel SG]"].GPOII = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.GPOII.DB,
	CFrame = CFrame.new(0.15, -0.0815875828, 0.0110473633, 1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t31
}
t43["[Knife]"].XMAS24 = {
	DisplayName = "Hoodmas24",
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.248047352, -1, -0.0659179688, 0, 1, 0, 0.999998093, 0, 0, 0, 0, -1),
	BorderColor = t32
}
t43["[Revolver]"].XMAS24 = {
	DisplayName = "Hoodmas24",
	Rarity = "Exclusive",
	TextureID = script.Meshes.XMAS24.Rev,
	CFrame = CFrame.new(0.15, -0.0815875828, 0.0110473633, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t32
}
t43["[AK47]"].XMAS24 = {
	DisplayName = "Hoodmas24",
	Rarity = "Exclusive",
	TextureID = script.Meshes.XMAS24.AK,
	CFrame = CFrame.new(-0.200012207, -0.0815875828, 0.0110473633, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t32
}
t43["[RPG]"].XMAS24 = {
	DisplayName = "Hoodmas24",
	Rarity = "Exclusive",
	TextureID = script.Meshes.XMAS24.RPG,
	CFrame = CFrame.new(-0.4, 0.3, 0.9, -4.37113883e-8, -3.23117427e-27, 1, 8.58948112e-13, 1, -3.75458152e-20, -1, 8.58948112e-13, -4.37113883e-8),
	LauncherCFrame = CFrame.new(-0.35, 0.15, -0.4, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	LauncherMesh = script.Meshes.XMAS24.Rocket,
	BorderColor = t32
}
t43["[Flamethrower]"].XMAS24 = {
	DisplayName = "Hoodmas24",
	Rarity = "Exclusive",
	TextureID = script.Meshes.XMAS24.Flamethrower,
	CFrame = CFrame.new(-0.200012207, -0.0815875828, 0.0110473633, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t32
}
t43["[Double-Barrel SG]"].XMAS24 = {
	DisplayName = "Hoodmas24",
	Rarity = "Exclusive",
	TextureID = script.Meshes.XMAS24.DB,
	CFrame = CFrame.new(0.05, -0.0815875828, 0.0110473633, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t32
}
t43["[Revolver]"].Grumpy = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Grumpy.rev,
	CFrame = CFrame.new(0.083902359, -0.000752657652, -0.00531005859, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t23
}
t43["[LMG]"].Grumpy = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Grumpy.lmg,
	CFrame = CFrame.new(-0.0024433136, -0.184990644, -0.284179688, 4.37113883e-8, 0, -1, 0, 1, 0, 1, 0, 4.37113883e-8),
	BorderColor = t23
}
t43["[Rifle]"].Grumpy = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Grumpy.rifle,
	CFrame = CFrame.new(-0.0986032486, 0.155781806, 0.00201416016, 2.01746307e-17, -2.32830644e-10, 1.00000024, -3.18550298e-17, 0.999999762, -2.32830644e-10, -1, 3.18550298e-17, -2.01746307e-17),
	BorderColor = t23
}
t43["[Double-Barrel SG]"].Grumpy = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Grumpy.db,
	CFrame = CFrame.new(-0.00919914246, -0.0474078655, 0.0112304688, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t23
}
t43["[Knife]"].Grumpy = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.0426330566, -0.0864753723, 0.0100708008, 0.00275234436, 1, 0, 1, -0.00275234436, 0, 0, 0, -1),
	BorderColor = t23
}
t43["[RPG]"].Grumpy = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Grumpy.rpg,
	CFrame = CFrame.new(0.0670776367, 0.0477321744, 0.919996262, 1, 1.1920929e-7, 1.58932565e-8, 1.1920929e-7, 1, 2.65151563e-8, 1.03316033e-7, 2.65151598e-8, 1),
	LauncherCFrame = CFrame.new(-0.164367676, 0.0731297731, -1.37745857, 1, 1.1920929e-7, 1.58932565e-8, 1.1920929e-7, 1, 2.651527e-8, 1.03316033e-7, 2.65152735e-8, 1),
	LauncherMesh = script.Meshes.Grumpy.launcher,
	BorderColor = t23
}
t43["[Revolver]"].Wrapped = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Wrapped.WrappedRev,
	CFrame = CFrame.new(0.0514059067, -0.0242098272, -0.00512695312, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t32
}
t43["[Revolver]"].Shrimp = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Shrimp.Rev,
	CFrame = CFrame.new(0.083902359, -0.000752657652, -0.00531005859, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t42
}
t43["[Flamethrower]"].Shrimp = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Shrimp.Flamethrower,
	CFrame = CFrame.new(0.06, 0.156, 0, -1.00000024, -2.32830644e-10, 2.01746307e-17, 2.32830644e-10, 0.999999762, -3.18550298e-17, 2.01746307e-17, 3.18550298e-17, -1),
	BorderColor = t42
}
t43["[Double-Barrel SG]"].Shrimp = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Shrimp.DB,
	CFrame = CFrame.new(0.18, -0.001, -0.005, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t42
}
t43["[Double-Barrel SG]"].ShrimpII = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Shrimp.DB2,
	CFrame = CFrame.new(0.083902359, -0.000752657652, -0.00531005859, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t42
}
t43["[RPG]"].Shrimp = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Shrimp.RPG,
	CFrame = CFrame.new(-0.3, 0.2, 0.5, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherCFrame = CFrame.new(-0.3, 0.25, -1.4, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherMesh = script.Meshes.Shrimp.Rocket,
	BorderColor = t42
}
t43["[Knife]"].Shrimp = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.142807961, -0.019982338, -0.0357666016, 0, 1, 0, 0, 0, -1, -1, 0, 0),
	BorderColor = t42
}
t43["[Mask]"].Shrimp = {
	Rarity = "Exclusive",
	BorderColor = t42
}
t43["[Mask]"].VIP = {
	Rarity = "Exclusive",
	BorderColor = t41
}
t43["[Revolver]"].VIP = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.VIP.rev,
	CFrame = CFrame.new(0.0300045013, -0.0102914572, -0.00360107422, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t41
}
t43["[Rifle]"].VIP = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.VIP.rifle,
	CFrame = CFrame.new(0.772966385, 0.218811929, -0.0607299805, 1.00000024, -2.32830644e-10, -2.01746307e-17, -2.32830644e-10, 0.999999762, 3.18550298e-17, -2.01746307e-17, 3.18550298e-17, 1),
	BorderColor = t41
}
t43["[Flamethrower]"].VIP = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.VIP.ft,
	CFrame = CFrame.new(0.394266129, 0.377692699, -0.0838623047, -1.00000036, 0, -3.57802492e-7, 0, 1, 0, -3.57802492e-7, 0, -1.00000083),
	BorderColor = t41
}
t43["[Knife]"].VIP = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.142807961, -0.019982338, -0.0357666016, 0, 1, 0, 0, 0, -1, -1, 0, 0),
	BorderColor = t41
}
t43["[Revolver]"]["Short Cake"] = {
	Rarity = "Exclusive",
	TextureID = script.Meshes["Short Cake"].rev,
	CFrame = CFrame.new(-0.0156040192, -0.0425030291, -0.00393676758, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t
}
t43["[Knife]"]["Short Cake"] = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.0201357603, -0.0473470688, -0.0000610351562, 1.94706445e-7, 0.999996185, -0.00275226892, -5.35878009e-10, -0.00275226892, -0.999996185, -1, 1.94707184e-7, -8.51092183e-15),
	BorderColor = t
}
t43["[Double-Barrel SG]"]["Short Cake"] = {
	Rarity = "Exclusive",
	TextureID = script.Meshes["Short Cake"].DB,
	CFrame = CFrame.new(-0.0057888031, -0.0116384625, -0.0263671875, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t
}
t43["[Flamethrower]"]["Short Cake"] = {
	Rarity = "Exclusive",
	TextureID = script.Meshes["Short Cake"].ft,
	CFrame = CFrame.new(0.162924767, -0.108296156, -0.00122070312, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t
}
t43["[RPG]"]["Short Cake"] = {
	Rarity = "Exclusive",
	TextureID = script.Meshes["Short Cake"].rpg,
	CFrame = CFrame.new(-0.0000610351562, 0.427747428, 1.7615099, -1, 8.88178526e-16, 4.37113883e-8, -1.0522162e-15, 1, -3.75274434e-9, -4.37113883e-8, 3.75274434e-9, -1),
	LauncherCFrame = CFrame.new(-0.0078125, 0.0242747664, -0.0585517883, -1, 8.88178526e-16, 4.37113883e-8, -1.05222128e-15, 1, -3.75285891e-9, -4.37113883e-8, 3.75285891e-9, -1),
	LauncherMesh = script.Meshes["Short Cake"].launcher,
	BorderColor = t
}
t43["[Revolver]"].Beary = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Beary.Rev,
	CFrame = CFrame.new(0.083902359, -0.000752657652, -0.00531005859, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t
}
t43["[Double-Barrel SG]"].Beary = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Beary.DB,
	CFrame = CFrame.new(0.18, -0.001, -0.005, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t
}
t43["[RPG]"].Beary = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Beary.RPG,
	CFrame = CFrame.new(-0.3, 0.2, 0.5, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	LauncherCFrame = CFrame.new(-0.3, 0.25, -1.27, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherMesh = script.Meshes.Beary.Rocket,
	BorderColor = t
}
t43["[Knife]"].Beary = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.1, -0.08, -1.8, 0, 1, 0, 1, 0, 0, 0, 0, -1),
	BorderColor = t
}
t43["[TacticalShotgun]"].Beary = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Beary.Tac,
	CFrame = CFrame.new(-0.02, -0.001, -0.005, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t
}
t43["[Vehicle]"].Beary = {
	Rarity = "Exclusive",
	BorderColor = t
}
t43["[Knife]"]["Ban Hammer"] = {
	Rarity = "Exclusive",
	NoTrade = true,
	CFrame = CFrame.new(-0.0201357603, -0.0473470688, -0.0000610351562, 1.94706445e-7, 0.999996185, -0.00275226892, -5.35878009e-10, -0.00275226892, -0.999996185, -1, 1.94707184e-7, -8.51092183e-15),
	BorderColor = t5
}
t43["[Knife]"].Blossom = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.599981308, 0.0271587372, -0.161071777, 0, 1, 0, -1, 0, 0, 0, 0, 1),
	BorderColor = t
}
t43["[Revolver]"].Blossom = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Blossom.rev,
	CFrame = CFrame.new(0.084897995, -0.0264527202, -0.00415039062, 1, 0, 0, 0, 0.999996185, 0, 0, 0, 1),
	BorderColor = t
}
t43["[Double-Barrel SG]"].Blossom = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Blossom.db,
	CFrame = CFrame.new(0.0497989655, -0.104448169, 0.0203857422, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t
}
t43["[Vehicle]"].Blossom = {
	Rarity = "Exclusive",
	BorderColor = t
}
t43["[Vehicle]"].Duck = {
	Rarity = "Exclusive",
	BorderColor = t24
}
t43["[Revolver]"].Duck = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Duck.Rev,
	CFrame = CFrame.new(-0.15, 0.15, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t24
}
t43["[Double-Barrel SG]"].Duck = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Duck.DB,
	CFrame = CFrame.new(0.5, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t24
}
t43["[RPG]"].Duck = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Duck.RPG,
	CFrame = CFrame.new(-0.1, 0.3, 0.7, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherCFrame = CFrame.new(-0.1, 0.1, -1.07, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	LauncherMesh = script.Meshes.Duck.Rocket,
	BorderColor = t24
}
t43["[Knife]"].Duck = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0, 0, 0, 0, 1, 0, -1, 0, 0, 0, 0, -1),
	BorderColor = t24
}
t43["[Flamethrower]"].Duck = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Duck.Flamethrower,
	CFrame = CFrame.new(-0.02, -0.001, -0.005, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t24
}
t43["[RPG]"].Skull = {
	DisplayName = "Midnight",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Skull.rpg,
	CFrame = CFrame.new(0.151672363, 0.272811234, 0.710029602, -4.37113883e-8, 2.84217094e-14, -1, 3.75293441e-9, 1, -2.8585756e-14, 1, 3.75293441e-9, -4.37113883e-8),
	LauncherCFrame = CFrame.new(-0.0116577148, 0.152510166, -0.45423317, 1, 2.84217094e-14, -4.37113883e-8, 2.85857628e-14, 1, 3.75304898e-9, 4.37113883e-8, 3.75304898e-9, 1),
	LauncherMesh = script.Meshes.Skull.Launcher
}
t43["[Revolver]"].Skull = {
	DisplayName = "Midnight",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Skull.rev,
	CFrame = CFrame.new(-0.0100040436, 0.00174093246, -0.156860352, 1, 0, 0, 0, 1, 0, 0, 0, 1)
}
t43["[Double-Barrel SG]"].Skull = {
	DisplayName = "Midnight",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Skull.db,
	CFrame = CFrame.new(0.818656921, -0.0885771513, 0.00787353516, -1, 0, 0, 0, 1, 0, 0, 0, -1)
}
t43["[Knife]"].Skull = {
	DisplayName = "Midnight",
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.599981308, -0.0305194855, -0.0527648926, 0, 1, 0, -1, 0, 0, 0, 0, 1)
}
t43["[Vehicle]"].Skull = {
	DisplayName = "Midnight",
	Rarity = "Exclusive"
}
t43["[Revolver]"].Sushi = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Sushi.Rev,
	CFrame = CFrame.new(0.2, 0.15, -0.1, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t24
}
t43["[Double-Barrel SG]"].Sushi = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Sushi.DB,
	CFrame = CFrame.new(0.5, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t24
}
t43["[TacticalShotgun]"].Sushi = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Sushi.Tact,
	CFrame = CFrame.new(0, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t24
}
t43["[RPG]"].Sushi = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Sushi.RPG,
	CFrame = CFrame.new(-0.1, 0.3, 0.7, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherCFrame = CFrame.new(-0.1, 0.2, -1.3, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	LauncherMesh = script.Meshes.Sushi.Rocket,
	BorderColor = t24
}
t43["[Knife]"].Sushi = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0, 0, 0, 0, 1, 0, -1, 0, 0, 0, 0, -1),
	BorderColor = t24
}
t43["[Knife]"].Arcane = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0, 0, 0, 0, 1, 0, -1, 0, 0, 0, 0, -1),
	BorderColor = t5
}
t43["[Revolver]"].Arcane = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Arcane.Rev,
	CFrame = CFrame.new(0.2, 0.15, -0.1, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t5
}
t43["[Vehicle]"].Arcane = {
	Rarity = "Exclusive",
	BorderColor = t5
}
t43["[Vehicle]"].ArcanePlus = {
	Rarity = "Exclusive",
	BorderColor = t5
}
t43["[Revolver]"].Samurai = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Samurai.Rev,
	CFrame = CFrame.new(-0.014251709, -0.0334861875, 0.00100708008, 0, 0, -1, 0, 1, 0, 1, 0, 0)
}
t43["[Double-Barrel SG]"].Samurai = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Samurai.DB,
	CFrame = CFrame.new(0.116455078, -0.106102258, 0.0293884277, 0, 0, 1, 0, 1, 0, -1, 0, 0)
}
t43["[Knife]"].Samurai = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.599975586, 0.0550231934, 0.0923461914, 0, 1, 0, 1, 0, 0, 0, 0, -1)
}
t43["[Vehicle]"].Samurai = {
	Rarity = "Exclusive"
}
t43["[House]"]["Classic 1"] = {
	Rarity = "Epic",
	Crate = 1
}
t43["[House]"]["Container House"] = {
	Rarity = "Epic",
	Crate = 1
}
t43["[House]"]["Contemporary House"] = {
	Rarity = "Epic",
	Crate = 1
}
t43["[House]"]["Studio House"] = {
	Rarity = "Legendary",
	Crate = 1
}
t43["[House]"]["Villa Oxa Lux"] = {
	Rarity = "Exclusive"
}
t43["[House]"]["Villa Nova"] = {
	Rarity = "Exclusive"
}
t43["[House]"]["Villa Nix"] = {
	Rarity = "Exclusive"
}
t43["[House]"]["Christmas House"] = {
	Rarity = "Exclusive"
}
t43["[House]"]["Edge Residence"] = {
	Rarity = "Exclusive"
}
t43["[House]"]["Halloween House"] = {
	Rarity = "Exclusive"
}
t43["[House]"]["Clout Villa"] = {
	Rarity = "Exclusive"
}
t43["[House]"]["Slope House"] = {
	Rarity = "Exclusive"
}
t43["[House]"]["Casa Contrast"] = {
	Rarity = "Exclusive"
}
t43["[Knife]"].Jellyfish = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0, 0, 0, 0, 1, 0, -1, 0, 0, 0, 0, -1),
	BorderColor = t20
}
t43["[Revolver]"].Jellyfish = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Jellyfish.Rev,
	CFrame = CFrame.new(0.2, 0.15, -0.1, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t20
}
t43["[Double-Barrel SG]"].Jellyfish = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Jellyfish.DB,
	CFrame = CFrame.new(0.2, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t20
}
t43["[TacticalShotgun]"].Jellyfish = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Jellyfish.Tact,
	CFrame = CFrame.new(-0.2, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t20
}
t43["[RPG]"].Jellyfish = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Jellyfish.RPG,
	CFrame = CFrame.new(-0.1, 0.3, 0.7, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherCFrame = CFrame.new(-0.1, 0.2, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	LauncherMesh = script.Meshes.Jellyfish.Rocket,
	BorderColor = t20
}
t43["[Vehicle]"].Jellyfish = {
	Rarity = "Exclusive",
	BorderColor = t20
}
t43["[Revolver]"].Summer = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Summer.Rev,
	CFrame = CFrame.new(0.2, 0.15, -0.1, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t13
}
t43["[TacticalShotgun]"].Summer = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Summer.Tac,
	CFrame = CFrame.new(-0.2, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t13
}
t43["[Revolver]"].Kingpin = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Kingpin.Rev,
	CFrame = CFrame.new(-0.0528564453, -0.0851585865, -0.00579833984, -1.99520325e-23, -1.62920685e-7, 1, 2.44929371e-16, 1, 1.62920685e-7, -1, 2.44929371e-16, 1.99520294e-23),
	BorderColor = t24
}
t43["[Double-Barrel SG]"].Kingpin = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Kingpin.DB,
	CFrame = CFrame.new(-0.3, -0.0851585865, -0.2579833984, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t24
}
t43["[AK47]"].Kingpin = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Kingpin.AK,
	CFrame = CFrame.new(0.9, -0.0851585865, -0.00579833984, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t24
}
t43["[Knife]"].Kingpin = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.599975586, 0.014465332, 0.00958251953, 0, 1, 0, 0, 0, -1, -1, 0, 0),
	BorderColor = t24
}
t43["[Vehicle]"].Truck = {
	Rarity = "Exclusive"
}
t43["[Knife]"].RoseKarambit = {
	DisplayName = "Rose",
	Rarity = "Legendary",
	Crate = 999,
	CFrame = CFrame.new(-0.0699813366, -0.0199928284, 0.151672363, 6.21539241e-22, 1, 0, 1, 6.21539241e-22, -3.57623663e-17, 3.57623663e-17, 0, -1),
	BorderColor = t
}
t43["[Revolver]"].Bubu = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Bubu.Rev,
	CFrame = CFrame.new(-0.0609436035, -0.0713346004, 0.000366210938, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t27
}
t43["[Double-Barrel SG]"].Bubu = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Bubu.DB,
	CFrame = CFrame.new(-0.25567627, 0.0182077289, -0.0701293945, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t27
}
t43["[Knife]"].Bubu = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.00598144531, 0.521871805, 0.0137939453, -4.76834288e-7, 1.31245104e-9, -0.999996185, 0.999997973, -2.41678208e-7, 4.76834259e-7, 2.41911039e-7, -0.999996066, 1.31245104e-9),
	BorderColor = t27
}
t43["[RPG]"].Bubu = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Bubu.RPG,
	CFrame = CFrame.new(-0.3609436035, -0.0713346004, 1.000366210938, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	LauncherCFrame = CFrame.new(-0.3152893066, 0.0218440592, 0.51171875, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	LauncherMesh = script.Meshes.Bubu.Rocket,
	BorderColor = t27
}
t43["[Knife]"]["RGB Bubu"] = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.00598144531, 0.521871805, 0.0137939453, -4.76834288e-7, 1.31245104e-9, -0.999996185, 0.999997973, -2.41678208e-7, 4.76834259e-7, 2.41911039e-7, -0.999996066, 1.31245104e-9),
	BorderColor = t15
}
t43["[Knife]"].Music = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0, 0, 0, 0, 1, 0, -1, 0, 0, 0, 0, -1),
	BorderColor = t7
}
t43["[Revolver]"].Music = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Music.Rev,
	CFrame = CFrame.new(0.2, 0.15, -0.1, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t7
}
t43["[Double-Barrel SG]"].Music = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Music.DB,
	CFrame = CFrame.new(0.2, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t7
}
t43["[Flintlock]"].Music = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Music.Flintlock,
	CFrame = CFrame.new(0.2, 0.15, -0.1, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t7
}
t43["[Drum-Shotgun]"].Music = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Music.Drum,
	CFrame = CFrame.new(-0.7, 0.25, 0.35, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t7
}
t43["[RPG]"].Music = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Music.RPG,
	CFrame = CFrame.new(-0.1, 0.3, 0.7, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherCFrame = CFrame.new(-0.1, 0.2, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	LauncherMesh = script.Meshes.Music.Rocket,
	BorderColor = t7
}
t43["[Vehicle]"].Music = {
	Rarity = "Exclusive",
	BorderColor = t7
}
t43["[Knife]"].Brainrot = {
	DisplayName = "Bananini",
	Rarity = "Exclusive",
	CFrame = CFrame.new(0, 0, 0, 0, 1, 0, -1, 0, 0, 0, 0, -1),
	BorderColor = t24
}
t43["[Revolver]"].Brainrot = {
	DisplayName = "Cappuccina",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Brainrot.Rev,
	CFrame = CFrame.new(0.2, 0.15, -0.1, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t10
}
t43["[Double-Barrel SG]"].Brainrot = {
	DisplayName = "Watermelini",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Brainrot.DB,
	CFrame = CFrame.new(0.2, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t17
}
t43["[TacticalShotgun]"].Brainrot = {
	DisplayName = "Tung",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Brainrot.Tac,
	CFrame = CFrame.new(0.2, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t24
}
t43["[Shotgun]"].Brainrot = {
	DisplayName = "Frulla",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Brainrot.Shotgun,
	CFrame = CFrame.new(0.2, 0, 0, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t7
}
t43["[RPG]"].Brainrot = {
	DisplayName = "Bombardino",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Brainrot.RPG,
	CFrame = CFrame.new(-0.1, 0.3, 0.7, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherCFrame = CFrame.new(-0.1, 0.3, -0.5, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherMesh = script.Meshes.Brainrot.ROCKET,
	BorderColor = t23
}
t43["[RPG]"].BrainrotShark = {
	DisplayName = "Tralalero",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Brainrot.SharkRPG,
	CFrame = CFrame.new(-0.1, 0.3, 0.7, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherCFrame = CFrame.new(-0.1, 0, -0.5, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherMesh = script.Meshes.Brainrot.SharkROCKET,
	BorderColor = t5
}
t43["[RPG]"].BrainrotSharkGolden = {
	DisplayName = "Tralalero",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Brainrot.SharkGoldRPG,
	CFrame = CFrame.new(-0.1, 0.3, 0.7, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherCFrame = CFrame.new(-0.1, 0, -0.5, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherMesh = script.Meshes.Brainrot.SharkGoldROCKET,
	BorderColor = t24
}
t43["[Double-Barrel SG]"].Ribbon = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Ribbon.DB,
	CFrame = CFrame.new(0.273925781, -0.0719049275, -0.0044708252, 1.59256203e-7, -1.28089744e-6, -1.00000286, 3.02059533e-9, 1.00000072, 1.60673972e-6, 1, 3.02062375e-9, -1.59256246e-7),
	BorderColor = t22
}
t43["[Revolver]"].Ribbon = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Ribbon.Rev,
	CFrame = CFrame.new(0.027923584, 0.012791872, -0.00779724121, -1.99520294e-23, -1.62920671e-7, 1, 2.44929371e-16, 1, 1.62920671e-7, -1, 2.44929371e-16, 1.99520294e-23),
	BorderColor = t22
}
t43["[RPG]"].Ribbon = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Ribbon.RPG,
	CFrame = CFrame.new(0.00366973877, 0.237731695, 0.447662354, 1, 1.32440608e-13, -1.9937153e-23, 1.32930451e-13, 1, 1.62920671e-7, -2.16371546e-20, -1.62920671e-7, 1),
	LauncherCFrame = CFrame.new(0, 0, -0.5, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherMesh = script.Meshes.Ribbon.Rocket,
	BorderColor = t22
}
t43["[Vehicle]"].Ribbon = {
	Rarity = "Exclusive",
	BorderColor = t22
}
t43["[Knife]"].Ribbon = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.0296325684, 0.5272789, -0.0353269577, 4.3711065e-8, -0.0000729402382, -1, 1, 1.59829455e-10, 4.37112142e-8, 7.69139682e-11, -1, 0.0000686496351),
	BorderColor = t22
}
t43["[Knife]"].Popsicle = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.0296325684, 0.5272789, -0.0353269577, 4.3711065e-8, -0.0000729402382, -1, 1, 1.59829455e-10, 4.37112142e-8, 7.69139682e-11, -1, 0.0000686496351),
	BorderColor = t13
}
t43["[Knife]"].Watermelon = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.160507202, 0.0066832304, 0.00640869141, 2.44929344e-16, 0.99999994, -7.54978942e-8, 9.24582452e-24, 7.54978942e-8, 0.99999994, 0.99999994, -2.44929344e-16, 9.2458261e-24),
	BorderColor = t23
}
t43["[Knife]"].Mochi = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.0296325684, 0.5272789, -0.0353269577, 4.3711065e-8, -0.0000729402382, -1, 1, 1.59829455e-10, 4.37112142e-8, 7.69139682e-11, -1, 0.0000686496351),
	BorderColor = t
}
t43["[Revolver]"].PurpleRedDualRev = {
	DisplayName = "Absolute Authority Revolvers",
	Rarity = "Exclusive",
	TextureID = script.Meshes.PurpleRedDualRev.DisplayRev,
	CFrame = CFrame.new(-0.520424962, 0.0484008789, -0.00109863281, 0, 1, 0, 1, 0, 0, 0, 0, -1)
}
t43["[Knife]"].Moon = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0, 0, 0, 0, 1, 0, -1, 0, 0, 0, 0, -1),
	BorderColor = t20
}
t43["[Knife]"].Solar = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0, 0, 0, 0, 1, 0, -1, 0, 0, 0, 0, -1),
	BorderColor = t24
}
t43["[Knife]"].Jade = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0, 0, 0, 0, 1, 0, -1, 0, 0, 0, 0, -1),
	BorderColor = t23
}
t43["[Double-Barrel SG]"].Wraith = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Wraith.DB,
	CFrame = CFrame.new(-0.1, -0.056758523, 0.016998291, 1, 2.44929371e-16, -1.99520325e-23, -2.44929371e-16, 1, -1.62920685e-7, -1.99520294e-23, 1.62920685e-7, 1),
	BorderColor = t26
}
t43["[Revolver]"].Wraith = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Wraith.Rev,
	CFrame = CFrame.new(0.2, 0.4128, -0.0078, -0, 0, 1, 0, 1, 0, -1, 0, -0),
	BorderColor = t26
}
t43["[Knife]"].Wraith = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0, 0, 0, 0, 1, 0, -1, 0, 0, 0, 0, -1),
	BorderColor = t26
}
t43["[Mask]"].Wraith = {
	Rarity = "Exclusive",
	BorderColor = t26
}
t43["[Vehicle]"].Wraith = {
	Rarity = "Exclusive",
	BorderColor = t26
}
t43["[Knife]"].PumpkinCat = {
	DisplayName = "Halloween25",
	Rarity = "Exclusive",
	CFrame = CFrame.new(0, 0, 0, 0, 1, 0, -1, 0, 0, 0, 0, -1),
	BorderColor = t37
}
t43["[Revolver]"].PumpkinCat = {
	DisplayName = "Halloween25",
	Rarity = "Exclusive",
	TextureID = script.Meshes.PumpkinCat.Rev,
	CFrame = CFrame.new(0.2, 0.15, -0.1, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t37
}
t43["[Double-Barrel SG]"].PumpkinCat = {
	DisplayName = "Halloween25",
	Rarity = "Exclusive",
	TextureID = script.Meshes.PumpkinCat.DB,
	CFrame = CFrame.new(0.2, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t37
}
t43["[RPG]"].PumpkinCat = {
	DisplayName = "Halloween25",
	Rarity = "Exclusive",
	TextureID = script.Meshes.PumpkinCat.RPG,
	CFrame = CFrame.new(-0.1, 0.3, 0.7, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherCFrame = CFrame.new(-0.1, 0, 0.5, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherMesh = script.Meshes.PumpkinCat.Explosion,
	BorderColor = t37
}
t43["[Vehicle]"].PumpkinCat = {
	DisplayName = "Halloween25",
	Rarity = "Exclusive",
	BorderColor = t37
}
t43["[Revolver]"].Paper = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Paper.Rev,
	CFrame = CFrame.new(0.2, 0.15, -0.1, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t14
}
t43["[Double-Barrel SG]"].Paper = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Paper.DB,
	CFrame = CFrame.new(0.2, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t14
}
t43["[RPG]"].Paper = {
	Rarity = "Exclusive",
	ShootAnimation = 92090024228161,
	TextureID = script.Meshes.Paper.RPG,
	CFrame = CFrame.new(-0.1, 0.3, 0.7, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherCFrame = CFrame.new(-0.1, -0.1, 0.5, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherMesh = script.Meshes.Paper.Rocket,
	BorderColor = t14
}
t43["[Knife]"].Paper = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0, 0, 0, 0, 1, 0, -1, 0, 0, 0, 0, -1),
	BorderColor = t14
}
t43["[Revolver]"].Block = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Block.Rev,
	CFrame = CFrame.new(-0.104034424, 0.0293453932, 0.0101318359, 1.50933559e-7, 8.94069672e-8, -1, 2.09807345e-11, 1, 8.94069672e-8, 1, 2.09894324e-11, 1.51058046e-7),
	BorderColor = t24
}
t43["[Double-Barrel SG]"].Block = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Block.DB,
	CFrame = CFrame.new(0.0315551758, 0.0530057549, 0.00366210938, -0.0000110949168, -1.62920685e-7, 1, 2.44929371e-16, 1, 1.62920685e-7, -1, 1.80783654e-12, -0.0000110949177),
	BorderColor = t24
}
t43["[TacticalShotgun]"].Block = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Block.Tact,
	CFrame = CFrame.new(-0.124694824, -0.0698990822, 0.0850219727, 1.51062673e-22, 7.29165436e-7, -1.00000143, 2.44929821e-16, 1.00000167, 1.29540945e-6, 1, -2.44929397e-16, -2.37417266e-23),
	BorderColor = t24
}
t43["[DrumGun]"].Block = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Block.Drum,
	CFrame = CFrame.new(0.156951904, 0.200253785, 0.0171508789, 1.50995803e-7, 7.54979013e-8, -1, -1.13998666e-14, 1, 7.54979013e-8, 1, -1.84916506e-23, 1.50995803e-7),
	BorderColor = t24
}
t43["[Rifle]"].Block = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Block.Rifle,
	CFrame = CFrame.new(0.169555664, 0.0486595631, -0.0192260742, -1.50995362e-7, -8.94069672e-8, 0.999997497, 9.23705556e-14, 0.999997497, 8.94069672e-8, -1, -1.04235454e-13, -1.50995859e-7),
	BorderColor = t24
}
t43["[AK47]"].Block = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Block.AK47,
	CFrame = CFrame.new(0.00985717773, 0.0976537466, -0.00799560547, -1.50996371e-7, -7.63684511e-8, 1.00000381, 1.02140518e-14, 1.00000381, 7.63684511e-8, -1, -2.15231987e-14, -1.50995803e-7),
	BorderColor = t24
}
t43["[SMG]"].Block = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Block.SMG,
	CFrame = CFrame.new(0.00442504883, 0.173258245, -0.00872802734, -1.24203946e-11, -1.63912773e-7, 1, 2.2774635e-10, 1, 1.63912773e-7, -1, -2.27745864e-10, 1.24203564e-11),
	BorderColor = t24
}
t43["[Knife]"].Block = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.419830322, -0.000917971134, 0.0198974609, -1.50997025e-7, 0.00275223562, -1, 4.15579432e-10, 1, 0.00275223562, 1, -4.72940846e-18, -1.50996996e-7),
	BorderColor = t24
}
t43["[Vehicle]"].Block = {
	DisplayName = "BlockBoat",
	Rarity = "Exclusive",
	BorderColor = t24
}
t43["[Double-Barrel SG]"].GingerBread = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Gingerbread.DB,
	CFrame = CFrame.new(0.0888671875, -0.0121414065, 0.0123901367, 1.99520309e-23, 1.62920685e-7, -1, 2.07710121e-16, 1, 1.62920699e-7, 1, -2.07710108e-16, -1.38882418e-23),
	BorderColor = t26
}
t43["[Revolver]"].GingerBread = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Gingerbread.Rev,
	CFrame = CFrame.new(-0.0711975098, -0.0356101692, -0.00689697266, -2.34649633e-10, -1.62918255e-7, 1.00000453, 2.56601855e-16, 1, 1.62923868e-7, -1.00000453, 1.95027642e-16, 2.34649633e-10),
	BorderColor = t26
}
t43["[TacticalShotgun]"].GingerBread = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Gingerbread.Tact,
	CFrame = CFrame.new(0.0204467773, 0.0533223748, 0.0176391602, -2.45869956e-7, -1.62920855e-7, 1.00000525, 1.88737914e-14, 1, 1.62921424e-7, -1.00000596, -5.86197757e-14, 2.45869956e-7),
	BorderColor = t26
}
t43["[RPG]"].GingerBread = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Gingerbread.RPG,
	CFrame = CFrame.new(0.00121307373, 0.261434197, -0.318969727, 1, 2.5768439e-12, -4.37113883e-8, 2.57684412e-12, 1, 6.29895225e-12, 4.37113883e-8, 6.29895225e-12, 1),
	BorderColor = t26,
	LauncherCFrame = CFrame.new(-0.0002, 0.45, -1.07, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	LauncherMesh = script.Meshes.Gingerbread.Launcher
}
t43["[Knife]"].GingerBread = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0.3, 0, 0, -0, 1, 0, 0, 0, -1, -1, -0, -0),
	BorderColor = t26
}
t43["[Revolver]"].Xmas25 = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Xmas25.Rev,
	CFrame = CFrame.new(0.7, 0.15, -0.1, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t32
}
t43["[Double-Barrel SG]"].Xmas25 = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Xmas25.DB,
	CFrame = CFrame.new(-0.3, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t32
}
t43["[Knife]"].Xmas25 = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0, 0, 0, 0, 1, 0, -1, 0, 0, 0, 0, -1),
	BorderColor = t32
}
t43["[RPG]"].Xmas25 = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Xmas25.RPG,
	CFrame = CFrame.new(-0.1, 0.3, 0.7, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherCFrame = CFrame.new(-0.1, 0.15, -0.5, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherMesh = script.Meshes.Xmas25.Rocket,
	BorderColor = t32
}
t43["[Revolver]"].Runic = {
	DisplayName = "Rune",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Runic.Rev,
	CFrame = CFrame.new(0.55, 0.15, -0.1, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t7
}
t43["[Knife]"].Runic = {
	Rarity = "Exclusive",
	DisplayName = "Rune",
	CFrame = CFrame.new(0, 0, 0, 0, 1, 0, -1, 0, 0, 0, 0, -1),
	BorderColor = t7
}
t43["[Revolver]"].Gift = {
	DisplayName = "Gift",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Gift.Rev,
	CFrame = CFrame.new(0.55, 0.15, -0.1, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t32
}
t43["[Revolver]"]["67"] = {
	DisplayName = "67",
	Rarity = "Exclusive",
	TextureID = script.Meshes["67"].Rev,
	CFrame = CFrame.new(0.55, 0.15, -0.1, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t13
}
t43["[Knife]"].Wither = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0, 0, 0, 0, 1, 0, -1, 0, 0, 0, 0, -1),
	BorderColor = t20
}
t43["[Knife]"].Sakura = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.8, 0, 0, 0, 1, 0, -1, 0, 0, 0, 0, -1),
	BorderColor = t
}
t43["[Vehicle]"].Gati = {
	DisplayName = "Gati",
	Rarity = "Exclusive",
	BorderColor = t20
}
t43["[Revolver]"].Petal = {
	DisplayName = "Petal",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Petal.rev,
	CFrame = CFrame.new(-0.105384827, 0.208259106, 0.00799560547, 1, -5.87381323e-27, 0, -5.87381323e-27, 1, 0, 0, 0, 1),
	BorderColor = t21
}
t43["[Double-Barrel SG]"].Petal = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Petal.db,
	CFrame = CFrame.new(0.204410553, 0.268578529, 0.0223999023, -1.00000572, 2.90278896e-27, 0, -2.90275526e-27, 0.999988556, 0, 0, 0, -0.999994278),
	BorderColor = t21
}
t43["[Knife]"].Petal = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.599981308, 0.0271587372, -0.161071777, 0, 1, 0, -1, 0, 0, 0, 0, 1),
	BorderColor = t21
}
t43["[Revolver]"].Heartbreak = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Heartbreak.Rev,
	CFrame = CFrame.new(0.7, 0.15, -0.1, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t
}
t43["[Double-Barrel SG]"].Heartbreak = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Heartbreak.DB,
	CFrame = CFrame.new(-0.3, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t
}
t43["[TacticalShotgun]"].Heartbreak = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Heartbreak.Tact,
	CFrame = CFrame.new(-0.3, 0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t
}
t43["[AK47]"].Heartbreak = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Heartbreak.AK,
	CFrame = CFrame.new(-0.3, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t
}
t43["[Knife]"].Heartbreak = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0, 0, 0, 0, 1, 0, -1, 0, 0, 0, 0, -1),
	BorderColor = t
}
t43["[Vehicle]"].Heartbreak = {
	Rarity = "Exclusive",
	BorderColor = t
}
t43["[RPG]"].Heartbreak = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Heartbreak.RPG,
	CFrame = CFrame.new(-0.1, 0.3, 0.7, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherCFrame = CFrame.new(-0.1, 0.15, -0.5, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherMesh = script.Meshes.Heartbreak.Rocket,
	BorderColor = t
}
t43["[Double-Barrel SG]"].Lovely = {
	DisplayName = "Lovely",
	Rarity = "Exclusive",
	TextureID = script.Meshes.Lovely.db,
	CFrame = CFrame.new(0.3054, 0.25, 0.008, -1, 0, -0, 0, 1, 0, 0, 0, -1),
	BorderColor = t
}
t43["[Revolver]"].Lovely = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Lovely.rev,
	CFrame = CFrame.new(0.12, 0.2083, 0.008, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t
}
t43["[TacticalShotgun]"].Lovely = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Lovely.tact,
	CFrame = CFrame.new(-0.59, 0.3608, 0.008, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t
}
t43["[AK47]"].Lovely = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Lovely.ak,
	CFrame = CFrame.new(0.4, 0.3608, 0.008, -1, 0, -0, 0, 1, -0, 0, 0, -1),
	BorderColor = t
}
t43["[Rifle]"].Lovely = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Lovely.rifle,
	CFrame = CFrame.new(0.05, 0.25, 0.008, -1, 0, -0, 0, 1, -0, 0, 0, -1),
	BorderColor = t
}
t43["[Shotgun]"].Lovely = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Lovely.shotgun,
	CFrame = CFrame.new(0, 0, -0.1, -0, 0, -1, 0, 1, -0, 1, 0, -0),
	BorderColor = t
}
t43["[DrumGun]"].Lovely = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Lovely.drum,
	CFrame = CFrame.new(0.1, 0.3, -0.1, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t
}
t43["[RPG]"].Lovely = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Lovely.rpg,
	CFrame = CFrame.new(-0.3, 0.2, 1.8, -0, 0, -1, 0, 1, -0, 1, 0, -0),
	LauncherCFrame = CFrame.new(-0.3, 0.2, 0.1, 0.999848, 0, 0.017452, 0, 1, 0, -0.017452, 0, 0.999848),
	LauncherMesh = script.Meshes.Lovely.launcher,
	BorderColor = t
}
t43["[Knife]"].Lovely = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.8, 0, 0, -1, 0, 0, -0, -0.984808, -0.173648, -0, -0.173648, 0.984808),
	BorderColor = t
}
t43["[Vehicle]"].Grand = {
	Rarity = "Exclusive",
	BorderColor = t
}
t43["[Vehicle]"]["Balloon Kart"] = {
	Rarity = "Exclusive",
	BorderColor = t5
}
t43["[Revolver]"].Balloon = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Balloon.Revolver,
	CFrame = CFrame.new(0.283187866, 0.175641909, 0.000518798828, -8.74227766e-8, 0, 1, 0, 1, 0, -1, 0, -8.74227766e-8),
	BorderColor = t5
}
t43["[Double-Barrel SG]"].Balloon = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Balloon["Double-Barrel"],
	CFrame = CFrame.new(0.0331878662, -0.0243580937, 0.000518798828, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t5
}
t43["[Flamethrower]"].Balloon = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Balloon.Flamethrower,
	CFrame = CFrame.new(-0.216812134, 0.475641906, 0.000518798828, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t5
}
t43["[Deagle]"].Balloon = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Balloon.Deagle,
	CFrame = CFrame.new(0.0331878662, -0.0243580937, 0.000518798828, -1, 0, 4.37113883e-8, 0, 1, 0, -4.37113883e-8, 0, -1),
	BorderColor = t5
}
t43["[DrumGun]"].Balloon = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Balloon.DrumGun,
	CFrame = CFrame.new(0.228030384, 0.234426305, 0.075378418, -4.37113883e-8, 0, 1, 0.453990519, 0.891006529, 1.98445562e-8, -0.891006529, 0.453990519, -3.89471317e-8),
	BorderColor = t5
}
t43["[Rifle]"].Balloon = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Balloon.Rifle,
	CFrame = CFrame.new(0.228030384, -0.365573704, 0.075378418, -4.37113883e-8, 0, -1, 0, 1, 0, 1, 0, -4.37113883e-8),
	BorderColor = t5
}
t43["[Flintlock]"].Balloon = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Balloon.Flintlock,
	CFrame = CFrame.new(-0.0219696164, 0.284426302, 0.275378406, -1, 0, -8.74227766e-8, 0, 1, 0, 8.74227766e-8, 0, -1),
	BorderColor = t5
}
t43["[AK47]"].Balloon = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Balloon.AK47,
	CFrame = CFrame.new(0, -0.0165419579, 0, -0.087155737, 8.74227766e-8, -0.99619472, 5.11644487e-8, 1, 8.32804119e-8, 0.99619472, -4.37113883e-8, -0.087155737),
	BorderColor = t5
}
t43["[Shotgun]"].Balloon = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Balloon.Shotgun,
	CFrame = CFrame.new(0.278030396, -0.26557368, -0.174621582, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t5
}
t43["[TacticalShotgun]"].Balloon = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Balloon.TacticalShotgun,
	CFrame = CFrame.new(0.378030419, 0.184426308, 0.075378418, -4.37113883e-8, 0, 1, 0, 1, 0, -1, 0, -4.37113883e-8),
	BorderColor = t5
}
t43["[RPG]"].Balloon = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Balloon.RPG,
	CFrame = CFrame.new(-0.198786929, 0.261434197, 1.43103027, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t5,
	LauncherCFrame = CFrame.new(-0.200209811, 0.300125539, 0.46232295, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	LauncherMesh = script.Meshes.Balloon.Launcher
}
t43["[Knife]"].Balloon = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(-0.706951499, 0.109667972, -0.00289916992, 4.37113883e-8, 1, 0, 1, -4.37113883e-8, -0, 0, 0, -1),
	BorderColor = t5
}
t43["[Deagle]"].Gold = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Gold.Deagle,
	CFrame = CFrame.new(0, 0, -0.85, 8.74227766e-8, 0, -1, 0, 1, 0, 1, 0, 8.74227766e-8),
	BorderColor = t24
}
t43["[Deagle]"].Sakura = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Sakura.Deagle,
	CFrame = CFrame.new(0, 0, 0, 8.74227766e-8, 0, -1, 0, 1, 0, 1, 0, 8.74227766e-8),
	BorderColor = t
}
t43["[Knife]"].DualCryptos = {
	Rarity = "Exclusive",
	BorderColor = t15,
	CFrame = CFrame.new(0.114868164, 0.13845396, -0.0218524933, 3.97903038e-13, 0.999998093, 4.0978243e-8, -9.94754816e-14, -7.07802172e-8, -0.999992371, -0.999998569, -3.97903607e-13, -9.94758068e-14)
}
t43["[Vehicle]"].Kawaii = {
	Rarity = "Exclusive",
	BorderColor = t
}
t43["[Double-Barrel SG]"].Kawaii = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Kawaii.db,
	CFrame = CFrame.new(0.0331878662, -0.0243580937, 0.000518798828, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	BorderColor = t
}
t43["[Deagle]"].Kawaii = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Kawaii.deagle,
	CFrame = CFrame.new(-0.16942215, 0.000852178782, 0.0669250488, -1, 0, 4.37113883e-8, 0, 1, 0, -4.37113883e-8, 0, -1),
	BorderColor = t
}
t43["[SilencerAR]"].Kawaii = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.Kawaii.ar,
	CFrame = CFrame.new(-0.25, -0.116541982, 0.100000001, 0, 0, -1, -4.37113883e-8, 1, -0, 1, 4.37113883e-8, 0),
	BorderColor = t
}
t43["[Knife]"].Kawaii = {
	Rarity = "Exclusive",
	BorderColor = t,
	CFrame = CFrame.new(-0.285131842, 0.0384539589, -0.0218524933, 8.74227766e-8, -1, -0, 0, 0, -1, 1, 8.74227766e-8, 0)
}
t43["[Vehicle]"].SpiderLily = {
	Rarity = "Exclusive",
	BorderColor = t26
}
t43["[Deagle]"].SpiderLily = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.SpiderLily.deagle,
	CFrame = CFrame.new(0, 0, 0, 0.999999464, 0, 0, 0, 0.99999994, 0, 1.04308128e-7, 0, 0.999999642),
	BorderColor = t26
}
t43["[Knife]"].SpiderLily = {
	Rarity = "Exclusive",
	BorderColor = t26,
	CFrame = CFrame.new(-0.599975586, 0.014465332, 0.00958251953, 0, 1, 0, 0, 0, -1, -1, 0, 0)
}
t43["[Revolver]"].World = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.World.Rev,
	CFrame = CFrame.new(0.3, 0.15, -0.1, 1, 0, 0, 0, 1, 0, 0, 0, 1),
	BorderColor = t23
}
t43["[Double-Barrel SG]"].World = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.World.DB,
	CFrame = CFrame.new(-0.3, 0, 0, -1, 0, 0, 0, 1, 0, 0, 0, -1),
	BorderColor = t23
}
t43["[Deagle]"].World = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.World.Deagle,
	CFrame = CFrame.new(-0.05, 0, 0, 0, 0, 1, 0, 1, 0, -1, 0, 0),
	BorderColor = t23
}
t43["[Knife]"].World = {
	Rarity = "Exclusive",
	CFrame = CFrame.new(0, 0, 0, 0, 1, 0, -1, 0, 0, 0, 0, -1),
	BorderColor = t23
}
t43["[RPG]"].World = {
	Rarity = "Exclusive",
	TextureID = script.Meshes.World.RPG,
	CFrame = CFrame.new(-0.35, 0.3, 0.7, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherCFrame = CFrame.new(-0.3, 0.29, -0.4, 0, 0, -1, 0, 1, 0, 1, 0, 0),
	LauncherMesh = script.Meshes.World.Rocket,
	BorderColor = t23
}
    return t43
end

local embedded_skin_data = nil
local function try_embedded_skin_data()
    if embedded_skin_data == nil then
        local ok, result = pcall(get_embedded_skin_data)
        if ok and type(result) == 'table' and next(result) then
            embedded_skin_data = result
        else
            embedded_skin_data = false
        end
    end
    if embedded_skin_data then return embedded_skin_data end
    return nil
end

function load_skin_data()
    if skin_data and next(skin_data) then return skin_data end
    local embedded_result = try_embedded_skin_data()
    if embedded_result then
        skin_data = embedded_result
        return skin_data
    end
    if not is_da_hood_place then return nil end
    if os.time() < skin_data_retry_at then return nil end
    refresh_skin_containers()
    local container = skin_modules or skin_assets
    if container and container:IsA("ModuleScript") then
        local ok, result = pcall(require, container)
        if ok and type(result) == "table" then
            skin_data = result
            return skin_data
        end
        local ok_clone, result_clone = pcall(function()
            local clone = container:Clone()
            clone.Parent = replicated_storage
            local ok_req, data = pcall(require, clone)
            clone:Destroy()
            if ok_req then return data end
            return nil
        end)
        if ok_clone and type(result_clone) == "table" then
            skin_data = result_clone
            return skin_data
        end
    end
    local paths = {
        ".cache/skinmodules.lua",
        "cache/skinmodules.lua",
        "skinmodules.lua",
        "skinmodules.txt",
        ".cache/SkinModules.lua",
    }
    if type(listfiles) == "function" then
        collect_skin_paths(paths)
    end
    if type(readfile) == "function" then
        for _, path in ipairs(paths) do
            local ok, code = pcall(readfile, path)
            if ok and type(code) == "string" and #code > 10 then
                local result = evaluate_skin_code(code, container)
                if result then
                    skin_data = result
                    return skin_data
                end
            end
        end
    end
    local ok_http, code = pcall(function()
        return game:HttpGet(skin_data_url)
    end)
    if ok_http and type(code) == "string" and #code > 10 then
        local result = evaluate_skin_code(code, container)
        if result then
            skin_data = result
            return skin_data
        end
    end
    if not skin_data then
        local request_fn = (syn and syn.request) or (http and http.request) or http_request or request
        if type(request_fn) == "function" then
            local ok_req, response = pcall(request_fn, { Url = skin_data_url, Method = "GET" })
            if ok_req and type(response) == "table" then
                local body = response.Body or response.body
                local result = evaluate_skin_code(body, container)
                if result then
                    skin_data = result
                    return skin_data
                end
            end
        end
    end
    if type(shared) == "table" then
        for _, key in ipairs({ "skin_modules", "skinmodules", "SkinModules" }) do
            local value = shared[key]
            if type(value) == "table" and next(value) then
                skin_data = value
                return skin_data
            end
        end
    end
    if type(getgenv) == "function" then
        local ok_env, genv = pcall(getgenv)
        if ok_env and type(genv) == "table" then
            for _, key in ipairs({ "skin_modules", "skinmodules", "SkinModules" }) do
                local value = genv[key]
                if type(value) == "table" and next(value) then
                    skin_data = value
                    return skin_data
                end
            end
        end
    end
    skin_data_retry_at = os.time() + 2
    return skin_data
end
function get_skin_info(weapon_name, skin_name)
    local data = load_skin_data()
    if not data then return nil end
    local weapon_skins = data[weapon_name]
    if not weapon_skins then
        local bracket_name = "[" .. weapon_name:gsub("%[", ""):gsub("%]", "") .. "]"
        weapon_skins = data[bracket_name]
    end
    if not weapon_skins then return nil end
    local info = weapon_skins[skin_name]
    if not info then
        info = weapon_skins[skin_name:gsub("-", " ")]
    end
    if not info then
        info = weapon_skins[skin_name:gsub("-", "")]
    end
    return info
end
local function find_source_mesh_uncached(skin_name, mesh_ref, is_knife)
    local container = replicated_storage:FindFirstChild("SkinModules") or replicated_storage:FindFirstChild("SkinAssets")
    if not container then return nil end
    if is_knife then
        local clean_skin = skin_name:lower():gsub(" ", "")
        local knives_folder = (skin_modules and skin_modules:FindFirstChild("Knives")) or (skin_assets and (skin_assets:FindFirstChild("KnifeMeshes") or skin_assets:FindFirstChild("Knives")))
        if knives_folder then
            for _, child in next, knives_folder:GetChildren() do
                if child:IsA("MeshPart") then
                    local clean_name = child.Name:lower():gsub(" ", "")
                    if child.Name == skin_name or clean_name == clean_skin then
                        return child
                    end
                elseif child:IsA("Folder") or child:IsA("Model") then
                    local clean_name = child.Name:lower():gsub(" ", "")
                    if child.Name == skin_name or clean_name == clean_skin then
                        for _, sub in next, child:GetChildren() do
                            if sub:IsA("MeshPart") then
                                return sub
                            end
                        end
                    end
                end
            end
        end
        return nil
    end
    local meshes_folder = (skin_modules and skin_modules:FindFirstChild("Meshes")) or (skin_assets and skin_assets:FindFirstChild("GunMeshes"))
    if not meshes_folder then return nil end
    local folder_names = { skin_name, skin_name:gsub(" ", ""), skin_name:gsub(" ", "_") }
    for _, folder_name in next, folder_names do
        local skin_folder = meshes_folder:FindFirstChild(folder_name)
        if skin_folder then
            if mesh_ref then
                for _, child in next, skin_folder:GetChildren() do
                    if child:IsA("MeshPart") then
                        local clean_child = child.Name:lower():gsub(" ", ""):gsub("-", "")
                        local clean_ref = mesh_ref:lower():gsub(" ", ""):gsub("-", "")
                        if child.Name == mesh_ref or clean_child == clean_ref then
                            return child
                        end
                    end
                end
            end
            for _, child in next, skin_folder:GetChildren() do
                if child:IsA("MeshPart") then
                    return child
                end
            end
        end
    end
    return nil
end
local function find_source_mesh(skin_name, mesh_ref, is_knife)
    refresh_skin_containers()
    if not skin_modules and not skin_assets then return nil end
    local cache_key = tostring(is_knife) .. "|" .. skin_name .. "|" .. tostring(mesh_ref)
    local cached = source_mesh_cache[cache_key]
    if cached == nil then
        cached = find_source_mesh_uncached(skin_name, mesh_ref, is_knife)
        if cached then
            source_mesh_cache[cache_key] = cached
        end
    end
    return cached
end
local function get_shoot_sound_uncached(weapon_name, skin_name)
    local gun_shoot_sounds = skin_assets:FindFirstChild("GunShootSounds")
    if not gun_shoot_sounds then return nil end
    local weapon_folder = gun_shoot_sounds:FindFirstChild(weapon_name)
    if not weapon_folder then return nil end
    local sound_value = weapon_folder:FindFirstChild(skin_name)
    if sound_value and sound_value:IsA("StringValue") then
        return sound_value.Value
    end
    return nil
end
local function get_shoot_sound(weapon_name, skin_name)
    refresh_skin_containers()
    if not skin_assets then return nil end
    local cache_key = weapon_name .. "|" .. skin_name
    local cached = shoot_sound_cache[cache_key]
    if cached == nil then
        cached = get_shoot_sound_uncached(weapon_name, skin_name)
        if cached then
            shoot_sound_cache[cache_key] = cached
        end
    end
    return cached
end
local function remove_skin_from_tool(tool)
    if not tool or not applied_skins[tool] then return end
    clean_knife(tool)
    local original = applied_skins[tool]
    if original.connections then
        for _, connection in next, original.connections do
            if connection and connection.connected then
                connection:Disconnect()
            end
        end
    end
    for _, child in next, original.cloned_children or {} do
        if child and child.Parent then
            child:Destroy()
        end
    end
    if original.default and original.default.Parent then
        for _, child in next, original.default:GetChildren() do
            if child.Name == "\0" then
                child:Destroy()
            end
        end
        original.default.Transparency = original.original_transparency or 0
        original.default.TextureID = original.original_texture_id or ""
    end
    if original.shoot_sound and original.original_shoot_sound_id then
        original.shoot_sound.SoundId = original.original_shoot_sound_id
    end
    local handle = tool:FindFirstChild("Handle")
    if handle then
        handle:SetAttribute("SkinName", original.original_skin_name or "")
    end
    applied_skins[tool] = nil
end
local function apply_skin_to_tool(tool, skin_name)
    if not tool or type(skin_name) ~= "string" then return end
    refresh_skin_containers()
    if not skin_data and not load_skin_data() then return end
    if applied_skins[tool] and applied_skins[tool].skin_name == skin_name then return end
    local handle = tool:FindFirstChild("Handle")
    if not handle then return end
    local default = tool:FindFirstChild("Default")
    if default and not default:IsA("MeshPart") then
        default = nil
    end
    if not default then
        default = handle:FindFirstChildOfClass("MeshPart")
    end
    local shoot_sound = nil
    if default then
        for _, child in next, tool:GetDescendants() do
            if child:IsA("Sound") and (child.Name == "Shoot" or child.Name == "ShootSound") then
                shoot_sound = child
                break
            end
        end
    else
        for _, child in next, tool:GetDescendants() do
            if child:IsA("MeshPart") then
                if not default then
                    default = child
                end
            elseif child:IsA("Sound") and (child.Name == "Shoot" or child.Name == "ShootSound") then
                shoot_sound = child
            end
            if default and shoot_sound then break end
        end
    end
    if not default then return end
    if applied_skins[tool] then
        remove_skin_from_tool(tool)
    end
    applied_skins[tool] = {
        skin_name = skin_name,
        original_texture_id = default.TextureID,
        original_transparency = default.Transparency,
        original_skin_name = handle:GetAttribute("SkinName") or "",
        default = default,
        shoot_sound = shoot_sound,
        original_shoot_sound_id = shoot_sound and shoot_sound.SoundId or nil,
        cloned_children = {},
        connections = {},
    }
    handle:SetAttribute("SkinName", skin_name)
    local attr_conn = handle:GetAttributeChangedSignal("SkinName"):Connect(function()
        if handle:GetAttribute("SkinName") ~= skin_name then
            handle:SetAttribute("SkinName", skin_name)
        end
    end)
    table.insert(applied_skins[tool].connections, attr_conn)
    local is_knife = tool.Name:lower():find("knife") ~= nil or tool.Name == "[Knife]"
    local weapon_name = tool.Name:lower():sub(2, -2)
    local skin_info = get_skin_info(tool.Name, skin_name)
    local existing_fake = default:FindFirstChildOfClass("MeshPart")
    if existing_fake then
        existing_fake:Destroy()
    end
    local mesh = nil
    if is_knife then
        mesh = find_source_mesh(skin_name, nil, true)
    else
        if skin_info and skin_info.TextureID and typeof(skin_info.TextureID) == "Instance" and skin_info.TextureID:IsA("MeshPart") then
            mesh = skin_info.TextureID
        elseif skin_modules then
            local meshes_folder = skin_modules:FindFirstChild("Meshes")
            if meshes_folder then
                local skin_folder = meshes_folder:FindFirstChild(skin_name)
                    or meshes_folder:FindFirstChild(skin_name:gsub(" ", ""))
                    or meshes_folder:FindFirstChild(skin_name:gsub(" ", "_"))
                    or meshes_folder:FindFirstChild(skin_name:gsub("-", " "))
                    or meshes_folder:FindFirstChild(skin_name:gsub("-", ""))
                if skin_folder then
                    if skin_folder:IsA("MeshPart") then
                        mesh = skin_folder
                    else
                        mesh = skin_folder:GetChildren()
                    end
                end
            end
            if not mesh then
                local gun_models = skin_modules:FindFirstChild("GunModels")
                if gun_models then
                    local model = gun_models:FindFirstChild(skin_name)
                        or gun_models:FindFirstChild("[" .. skin_name .. "]")
                        or gun_models:FindFirstChild(skin_name:gsub("-", " "))
                        or gun_models:FindFirstChild(skin_name:gsub("-", ""))
                    if model then
                        if model:IsA("MeshPart") then
                            mesh = model
                        elseif model:IsA("Model") then
                            mesh = model:FindFirstChildOfClass("MeshPart")
                        end
                    end
                end
            end
        end
    end
    if mesh then
        local new_mesh = nil
        if typeof(mesh) == "Instance" and mesh:IsA("MeshPart") then
            new_mesh = mesh
        elseif type(mesh) == "table" then
            for _, child in next, mesh do
                if typeof(child) == "Instance" and child:IsA("MeshPart") then
                    local lowered = child.Name:lower()
                    if lowered:find("rpg") and weapon_name == "rpg" then
                        new_mesh = child; break
                    elseif lowered:find("aug") and weapon_name == "aug" then
                        new_mesh = child; break
                    elseif lowered:find("tac") and (weapon_name == "tacticalshotgun" or weapon_name == "tacticalshotgun") then
                        new_mesh = child; break
                    elseif lowered:find("rev") and weapon_name == "revolver" then
                        new_mesh = child; break
                    elseif (lowered:find("db") or lowered:find("double")) and (weapon_name == "double-barrel sg" or weapon_name == "double-barrelsg") then
                        new_mesh = child; break
                    elseif lowered:find("knife") and is_knife then
                        new_mesh = child; break
                    elseif lowered:find("rifle") and weapon_name == "rifle" then
                        new_mesh = child; break
                    elseif lowered:find("flame") and weapon_name == "flamethrower" then
                        new_mesh = child; break
                    elseif (lowered:find("silencer") or lowered:find("uzi") or lowered:find("glock")) and (weapon_name == "silencer" or weapon_name == "glock") then
                        new_mesh = child; break
                    elseif lowered:find("smg") and weapon_name == "smg" then
                        new_mesh = child; break
                    elseif lowered:find("lmg") and weapon_name == "lmg" then
                        new_mesh = child; break
                    elseif lowered:find("p90") and weapon_name == "p90" then
                        new_mesh = child; break
                    elseif lowered:find("ak") and weapon_name == "ak47" then
                        new_mesh = child; break
                    elseif (lowered:find("ar") or lowered:find("silencerar")) and (weapon_name == "ar" or weapon_name == "silencerar") then
                        new_mesh = child; break
                    elseif lowered:find("shotgun") and weapon_name == "shotgun" then
                        new_mesh = child; break
                    elseif lowered:find("drum") and (weapon_name == "drum-shotgun" or weapon_name == "drumgun") then
                        new_mesh = child; break
                    end
                end
            end
            if not new_mesh then
                for _, child in next, mesh do
                    if typeof(child) == "Instance" and child:IsA("MeshPart") then
                        new_mesh = child; break
                    end
                end
            end
        end
        if new_mesh and not is_knife then
            local new_fake = new_mesh:Clone()
            new_fake.Anchored = false
            new_fake.CanCollide = false
            new_fake.CFrame = default.CFrame
            local skin_cframe = (skin_info and skin_info.CFrame and typeof(skin_info.CFrame) == "CFrame") and skin_info.CFrame or CFrame.new()
            local weld = Instance.new("Weld")
            weld.Part0 = new_fake
            weld.Part1 = default
            weld.C0 = skin_cframe:Inverse()
            weld.Name = "\0"
            weld.Parent = new_fake
            new_fake.Name = "\0"
            new_fake.Parent = tool
            default.Transparency = 1
        end
    else
        if skin_info then
            local texture_value = skin_info.TextureID
            if texture_value then
                if typeof(texture_value) == "Instance" and texture_value:IsA("MeshPart") then
                    local clone = texture_value:Clone()
                    clone.Anchored = false
                    clone.CanCollide = false
                    clone.CFrame = default.CFrame
                    clone.Name = "\0"
                    clone.Parent = tool
                    local skin_cframe = (skin_info.CFrame and typeof(skin_info.CFrame) == "CFrame") and skin_info.CFrame or CFrame.new()
                    local weld = Instance.new("Weld")
                    weld.Part0 = clone
                    weld.Part1 = default
                    weld.C0 = skin_cframe:Inverse()
                    weld.Name = "\0"
                    weld.Parent = clone
                    default.Transparency = 1
                elseif type(texture_value) == "string" then
                    default.TextureID = texture_value
                    default.Transparency = 0
                end
            end
        end
    end
    for _, child in next, handle:GetChildren() do
        if #child.Name == 0 then
            child:Destroy()
        end
    end
    if skin_assets then
        local gun_handle_particle = skin_assets:FindFirstChild("GunHandleParticle")
        if gun_handle_particle then
            local particle_folder = gun_handle_particle:FindFirstChild(skin_name)
                or gun_handle_particle:FindFirstChild(skin_name:gsub("-", " "))
                or gun_handle_particle:FindFirstChild(skin_name:gsub("-", ""))
            if particle_folder then
                local emitter = particle_folder:FindFirstChildOfClass("ParticleEmitter")
                if emitter then
                    local cloned_particle = emitter:Clone()
                    cloned_particle.Parent = handle
                    cloned_particle.Name = "\0"
                    table.insert(applied_skins[tool].cloned_children, cloned_particle)
                end
            end
        end
    end
    if is_knife and skin_assets then
        local skin_scripts = skin_assets:FindFirstChild("SkinScripts")
        if skin_scripts then
            for _, folder in next, skin_scripts:GetChildren() do
                if folder.Name:lower():gsub(" ", "") == skin_name:lower():gsub(" ", "") then
                    local sound = folder:FindFirstChildOfClass("Sound")
                    if sound then
                        local cloned = sound:Clone()
                        cloned.Name = "\0"
                        cloned.Parent = handle
                        cloned:Play()
                        debris:AddItem(cloned, 3)
                    end
                    for _, obj in next, folder:GetDescendants() do
                        if obj:IsA("Sound") or obj:IsA("StringValue") then
                            local obj_lower = obj.Name:lower():gsub(" ", "")
                            if obj_lower == "equipsfx" or obj_lower == "sfx" or obj_lower == "equip" or obj_lower == "tantoequip" then
                                applied_skins[tool].knife_equip_sound = obj:IsA("Sound") and obj.SoundId or obj.Value
                            elseif obj_lower == "attacksfx" or obj_lower == "attack" then
                                applied_skins[tool].knife_attack_sound = obj:IsA("Sound") and obj.SoundId or obj.Value
                            end
                        end
                    end
                    break
                end
            end
        end
        local skin_scripts_storage = skin_assets:FindFirstChild("SkinScriptsStorage")
        if skin_scripts_storage then
            for _, folder in next, skin_scripts_storage:GetChildren() do
                if folder.Name:lower():gsub(" ", "") == skin_name:lower():gsub(" ", "") then
                    for _, anim in next, folder:GetDescendants() do
                        if anim:IsA("Animation") then
                            local anim_lower = anim.Name:lower():gsub(" ", "")
                            if anim_lower == "knife" or anim_lower == "equipknife" or anim_lower == "knifeequip" or anim_lower == "tantoequip" then
                                applied_skins[tool].knife_equip_anim = anim
                                break
                            end
                        end
                    end
                    break
                end
            end
        end
        local knife_skin_animation = skin_assets:FindFirstChild("KnifeSkinAnimation")
        if knife_skin_animation then
            for _, folder in next, knife_skin_animation:GetChildren() do
                if folder.Name:lower():gsub(" ", "") == skin_name:lower():gsub(" ", "") then
                    for _, anim in next, folder:GetDescendants() do
                        if anim:IsA("Animation") then
                            applied_skins[tool].knife_attack_anim = anim
                            break
                        end
                    end
                    break
                end
            end
        end
    end
    if is_knife and skin_name:lower():gsub(" ", "") == "goldenagetanto" then
        if not applied_skins[tool].knife_equip_anim then
            local anim = Instance.new("Animation")
            anim.AnimationId = "rbxassetid://13473404819"
            applied_skins[tool].knife_equip_anim = anim
        else
            applied_skins[tool].knife_equip_anim.AnimationId = "rbxassetid://13473404819"
        end
    end
    if is_knife and (skin_name:lower():gsub(" ", "") == "gpoknife" or skin_name:lower():gsub(" ", "") == "gpoknifeprestige") then
        if not applied_skins[tool].knife_equip_anim then
            local anim = Instance.new("Animation")
            anim.AnimationId = "rbxassetid://102007904524177"
            applied_skins[tool].knife_equip_anim = anim
        else
            applied_skins[tool].knife_equip_anim.AnimationId = "rbxassetid://102007904524177"
        end
    end
    local sound_id = get_shoot_sound(tool.Name, skin_name)
    if sound_id and applied_skins[tool].shoot_sound then
        applied_skins[tool].shoot_sound.SoundId = sound_id
    end
end
local function process_tool(tool)
    if not tool or not tool.Parent then return end
    if tool_registry[tool] then return end
    local skin_changer_cfg = (config and config["Skin Changer"])
        or (shared["Adderall"] and (shared["Adderall"]["Skin Changer"] or shared["Adderall"]["skin_changer"]))
        or shared.skinchanger or {}
    local is_enabled = skin_changer_cfg["Enabled"]
    if is_enabled == nil then is_enabled = skin_changer_cfg["enabled"] end
    if is_enabled == nil then is_enabled = true end
    if not is_enabled then return end
    local skins = skin_changer_cfg["Weapons"] or skin_changer_cfg["weapons"] or skin_changer_cfg["Skins"] or skin_changer_cfg["skins"] or skin_changer_cfg["options"] or {}
    local configured_skin = skins[tool.Name]
    if not configured_skin then
        local stripped = tool.Name:gsub("%[", ""):gsub("%]", "")
        configured_skin = skins["[" .. stripped .. "]"] or skins[stripped]
    end
    if not configured_skin or configured_skin == "" or configured_skin == "None" then return end
    if type(configured_skin) ~= "string" or configured_skin:lower() == "default" then return end
    if not load_skin_data() then return end
    local is_knife = tool.Name:lower():find("knife") ~= nil or tool.Name == "[Knife]"
    if is_knife and is_knife_skin(configured_skin) then
        apply_skin_to_tool(tool, configured_skin)
        if not applied_skins[tool] then return end
        local equip_conn
        equip_conn = tool.Equipped:Connect(function()
            if not applied_skins[tool] then
                if equip_conn then equip_conn:Disconnect() end
                return
            end
            local char = tool.Parent
            if char ~= local_player.Character then return end
            apply_knife(char, tool, configured_skin)
        end)
        table.insert(applied_skins[tool].connections, equip_conn)
        if local_player.Character and tool.Parent == local_player.Character then
            apply_knife(local_player.Character, tool, configured_skin)
        end
        if applied_skins[tool].knife_attack_anim or applied_skins[tool].knife_attack_sound then
            local attack_connection
            attack_connection = tool.Activated:Connect(function()
                local s_data = applied_skins[tool]
                if not s_data then
                    if attack_connection then attack_connection:Disconnect() end
                    return
                end
                if s_data.knife_attack_sound then
                    local sound = Instance.new("Sound")
                    sound.SoundId = s_data.knife_attack_sound
                    sound.Volume = 1
                    sound.Parent = tool:FindFirstChild("Handle") or tool
                    sound:Play()
                    debris:AddItem(sound, 3)
                end
                if s_data.knife_attack_anim then
                    local char = local_player.Character
                    if char then
                        local humanoid = char:FindFirstChildOfClass("Humanoid")
                        if humanoid then
                            local animator = humanoid:FindFirstChildOfClass("Animator")
                            if not animator then
                                animator = Instance.new("Animator")
                                animator.Parent = humanoid
                            end
                            local anim = Instance.new("Animation")
                            anim.AnimationId = s_data.knife_attack_anim.AnimationId
                            local track = animator:LoadAnimation(anim)
                            track.Priority = Enum.AnimationPriority.Action
                            track:Play()
                            anim:Destroy()
                        end
                    end
                end
            end)
            table.insert(applied_skins[tool].connections, attack_connection)
        end
    else
        apply_skin_to_tool(tool, configured_skin)
        local eq_conn = tool.Equipped:Connect(function()
            local char = tool.Parent
            if char ~= local_player.Character then return end
            apply_skin_to_tool(tool, configured_skin)
        end)
        if applied_skins[tool] then
            if not applied_skins[tool].connections then
                applied_skins[tool].connections = {}
            end
            table.insert(applied_skins[tool].connections, eq_conn)
        else
            eq_conn:Disconnect()
        end
        if local_player.Character and tool.Parent == local_player.Character then
            apply_skin_to_tool(tool, configured_skin)
        end
    end
    tool_registry[tool] = true
end
local char_conns = setmetatable({}, { __mode = "k" })
local function process_character(character)
    if not character then return end
    for _, child in next, character:GetChildren() do
        if child:IsA("Tool") then
            process_tool(child)
        end
    end
    if not char_conns[character] then
        local char_child_conn = character.ChildAdded:Connect(function(child)
            if child:IsA("Tool") then
                task.wait(0.1)
                process_tool(child)
            end
        end)
        char_conns[character] = char_child_conn
        table.insert(skinchanger_cleanups, function() char_child_conn:Disconnect() end)
        table.insert(script_connections, char_child_conn)
    end
end
local backpack_conns = setmetatable({}, { __mode = "k" })
local function process_backpack(backpack)
    if not backpack then return end
    for _, tool in next, backpack:GetChildren() do
        if tool:IsA("Tool") then
            process_tool(tool)
        end
    end
    if not backpack_conns[backpack] then
        local bp_child_conn = backpack.ChildAdded:Connect(function(tool)
            if tool:IsA("Tool") then
                task.wait(0.1)
                process_tool(tool)
            end
        end)
        backpack_conns[backpack] = bp_child_conn
        table.insert(skinchanger_cleanups, function() bp_child_conn:Disconnect() end)
        table.insert(script_connections, bp_child_conn)
    end
end
local function reload_skins()
    local to_reprocess = {}
    for tool in pairs(tool_registry) do
        table.insert(to_reprocess, tool)
    end
    for _, tool in ipairs(to_reprocess) do
        remove_skin_from_tool(tool)
        tool_registry[tool] = nil
        if tool.Parent then
            local handle = tool:FindFirstChild("Handle")
            if handle then
                for _, child in ipairs(handle:GetChildren()) do
                    if child.Name == "\0" or child.Name == "SkinMesh" then
                        pcall(function() child:Destroy() end)
                    end
                end
            end
            local default = tool:FindFirstChild("Default")
            if default then
                for _, child in ipairs(default:GetChildren()) do
                    if child.Name == "\0" or child:IsA("Model") then
                        pcall(function() child:Destroy() end)
                    end
                end
            end
        end
    end
    task.wait()
    local char = local_player.Character
    if char then
        for _, child in ipairs(char:GetChildren()) do
            if child:IsA("Tool") then process_tool(child) end
        end
    end
    local bp = local_player:FindFirstChildOfClass("Backpack")
    if bp then
        for _, child in ipairs(bp:GetChildren()) do
            if child:IsA("Tool") then process_tool(child) end
        end
    end
end
_G.AdderallReloadSkins = reload_skins
_G.adderall_reload_skins = reload_skins
local function init_skin_changer()
    pcall(load_skin_data)
    refresh_skin_containers()
    local char = local_player.Character or (local_player.CharacterAdded and local_player.CharacterAdded:Wait())
    local bp = local_player:FindFirstChildOfClass("Backpack") or (local_player.WaitForChild and local_player:WaitForChild("Backpack", 5))
    if char then pcall(process_character, char) end
    if bp then pcall(process_backpack, bp) end
    local ca_conn = local_player.CharacterAdded:Connect(function(new_char)
        task.wait(0.5)
        pcall(process_character, new_char)
        local new_bp = local_player:FindFirstChildOfClass("Backpack") or local_player:WaitForChild("Backpack", 5)
        if new_bp then pcall(process_backpack, new_bp) end
    end)
    table.insert(skinchanger_cleanups, function() ca_conn:Disconnect() end)
    table.insert(script_connections, ca_conn)
end
task.spawn(function()
    pcall(init_skin_changer)
end)
task.spawn(function()
    local waited = false
    for _ = 1, 120 do
        if skin_data then break end
        waited = true
        task.wait(0.5)
        if not skin_data then
            refresh_skin_containers()
            pcall(load_skin_data)
        end
    end
    if skin_data and waited then
        pcall(reload_skins)
    end
end)
task.spawn(function()
    local LastSignature = nil
    while true do
        task.wait(0.5)
        local Settings = config["Skin Changer"] or (shared["Adderall"] and shared["Adderall"]["Skin Changer"])
        if type(Settings) ~= "table" then
            continue
        end
        local Signature = tostring(Settings["Enabled"] or Settings["enabled"]) .. "|"
        for Key, Value in pairs(Settings["Weapons"] or Settings["weapons"] or Settings["Skins"] or Settings["skins"] or Settings["options"] or {}) do
            Signature = Signature .. tostring(Key) .. "=" .. tostring(Value) .. ";"
        end
        if LastSignature ~= nil and Signature ~= LastSignature then
            pcall(reload_skins)
        end
        LastSignature = Signature
    end
end)
local skinchanger_unload = function()
    Runtime.Alive = false
    pcall(function()
        for tool in pairs(tool_registry) do
            remove_skin_from_tool(tool)
        end
    end)
    for Index = #skinchanger_cleanups, 1, -1 do
        pcall(skinchanger_cleanups[Index])
        skinchanger_cleanups[Index] = nil
    end
end
local Avatar = {}
Avatar.CopyClasses = {
    Shirt = true,
    Pants = true,
    ShirtGraphic = true,
    Accessory = true,
    Hat = true,
    BodyColors = true,
    CharacterMesh = true,
}
Avatar.ScalingMetadataNames = { "OriginalSize", "OriginalPosition", "AvatarPartScaleType" }
Avatar.Requests = TrySetmetatable({}, { __mode = "k" })
Avatar.StableRigs = TrySetmetatable({}, { __mode = "k" })
Avatar.RagdollCleanup = WeakKeys()
Avatar.JointSyncCleanup = WeakKeys()
Avatar.HeadlessCleanup = WeakKeys()
Avatar.BodyRequests = TrySetmetatable({}, { __mode = "k" })
Avatar.OriginalAnimationIds = WeakKeys()
Avatar.DescriptionBackups = WeakKeys()
Avatar.AnimationStates = {
    idle = true,
    walk = true,
    run = true,
    jump = true,
    fall = true,
    climb = true,
    swim = true,
    swimidle = true,
    mood = true,
}
Avatar.DescriptionAnimationProps = {
    "IdleAnimation",
    "WalkAnimation",
    "RunAnimation",
    "JumpAnimation",
    "FallAnimation",
    "ClimbAnimation",
    "SwimAnimation",
    "MoodAnimation",
}
Avatar.SourceCache = {}
Avatar.DescriptionCache = {}
Avatar.UserIdCache = {}
Avatar.Pending = {}
Avatar.BodySizePresets = { Skinny = 0.5, Normal = 1, Fat = 1.25 }
Avatar.BodyScaleMap = {
    BodyTypeScale = "BodyTypeScale",
    DepthScale = "BodyDepthScale",
    HeadScale = "HeadScale",
    HeightScale = "BodyHeightScale",
    ProportionScale = "BodyProportionScale",
    WidthScale = "BodyWidthScale",
}
Avatar.AnimIdUrl = "rbxassetid://"
local function self_knocked()
    local character = Self.Character
    if not character then
        return false
    end
    local effects = character:FindFirstChild("BodyEffects")
    if not effects then
        return false
    end
    local knocked = effects:FindFirstChild("K.O") or effects:FindFirstChild("KO")
    return knocked ~= nil and knocked.Value == true
end
function Avatar:IsCopyClass(class_name)
    return Avatar.CopyClasses[class_name] == true
end
function Avatar:AwaitPending(key)
    local pending = Avatar.Pending[key]
    if not pending then
        return false
    end
    repeat
        Wait()
    until pending.Done
    return true
end
function Avatar:RunPending(key, fetch)
    local pending = { Done = false }
    Avatar.Pending[key] = pending
    local ok, first, second = Pcall(fetch)
    pending.Done = true
    if Avatar.Pending[key] == pending then
        Avatar.Pending[key] = nil
    end
    if not ok then
        error(first, 0)
    end
    return first, second
end
function Avatar:ResolveUserId(raw)
    if Type(raw) == "number" then
        return raw > 0 and raw or nil
    end
    if Type(raw) ~= "string" then
        return nil
    end
    local num = Tonumber(raw)
    if num and num > 0 then
        return num
    end
    local name = raw:lower()
    repeat
        local known = Avatar.UserIdCache[name]
        if known then
            return known
        end
    until not Avatar:AwaitPending(name)
    return Avatar:RunPending(name, function()
        local ok, id = Pcall(function()
            return Players:GetUserIdFromNameAsync(raw)
        end)
        if ok and Type(id) == "number" and id > 0 then
            Avatar.UserIdCache[name] = id
            return id
        end
        return nil
    end)
end
function Avatar:SourceVariant(options)
    if options.Own then
        return "own"
    end
    return options.Body and options.BodyType or "raw"
end
function Avatar:GetDescription(user_id)
    repeat
        local cached = Avatar.DescriptionCache[user_id]
        if cached then
            return cached
        end
    until not Avatar:AwaitPending(user_id)
    return Avatar:RunPending(user_id, function()
        local description = Players:GetHumanoidDescriptionFromUserIdAsync(user_id)
        Avatar.DescriptionCache[user_id] = description
        return description
    end)
end
function Avatar:GetSource(user_id, rig_type, options)
    local need_model = options.Body or options.Animations
    local key = user_id .. ":" .. Tostring(rig_type) .. ":" .. Avatar:SourceVariant(options)
    repeat
        local cached = Avatar.SourceCache[key]
        if cached and (cached.SourceModel or not need_model) then
            return cached.Description, cached.SourceModel
        end
    until not Avatar:AwaitPending(key)
    return Avatar:RunPending(key, function()
        local cached = Avatar.SourceCache[key]
        local description = cached and cached.Description
        if not description then
            description = Avatar:GetDescription(user_id):Clone()
            if options.Body and not options.Own then
                Avatar:PrepareDescription(description, options)
            end
            Avatar.SourceCache[key] = { Description = description }
        end
        local source_model = cached and cached.SourceModel
        if need_model and not source_model then
            source_model = Players:CreateHumanoidModelFromDescriptionAsync(description, rig_type)
            Avatar.SourceCache[key] = { Description = description, SourceModel = source_model }
        end
        return description, source_model
    end)
end
function Avatar:Prefetch(target, rig_type, options)
    Spawn(Pcall, function()
        local user_id = Avatar:ResolveUserId(target)
        if user_id then
            Avatar:GetSource(user_id, rig_type, options)
        end
    end)
end
function Avatar:Options(settings)
    local mode = settings.Mode or "Full"
    if mode ~= "Full" and mode ~= "Character" and mode ~= "Animations" and mode ~= "Emotes" then
        error("avatar: Invalid mode " .. Tostring(mode))
    end
    local body_type = settings["Body Type"] or (settings.Skinny and "Skinny" or "Normal")
    if body_type == "Target" or body_type == "Original" or body_type == "Classic" then
        body_type = "Normal"
    end
    if not Avatar.BodySizePresets[body_type] then
        error("avatar: Invalid body type " .. Tostring(body_type))
    end
    return {
        Body = mode == "Full" or mode == "Character",
        Animations = mode == "Full" or mode == "Animations",
        Emotes = mode == "Full" or mode == "Emotes",
        BodyType = body_type,
    }
end
function Avatar:PrepareDescription(description, options)
    Pcall(function()
        description.UseAvatarSettings = false
    end)
    local size = assert(Avatar.BodySizePresets[options.BodyType], "avatar: Invalid body size")
    description.WidthScale = size
    description.DepthScale = size
    description.HeightScale = 1
    description.HeadScale = 1
end
function Avatar:CaptureJointAnchors(character)
    local anchors, used, joints, constraints, links = {}, {}, {}, {}, {}
    for _, object in Ipairs(character:GetDescendants()) do
        if object:IsA("Motor6D") then
            joints[#joints + 1] = object
        elseif object:IsA("BallSocketConstraint") or object:IsA("HingeConstraint") then
            constraints[#constraints + 1] = object
        end
    end
    for index, joint in Ipairs(joints) do
        local part0, part1 = joint.Part0, joint.Part1
        for side = 0, 1 do
            local part = side == 0 and part0 or part1
            if not part or part.Parent ~= character then
                continue
            end
            local cf = side == 0 and joint.C0 or joint.C1
            local pivot = cf.Position
            local size = part.Size
            for _, attachment in Ipairs(part:GetChildren()) do
                if
                    attachment:IsA("Attachment")
                    and not attachment:IsA("Bone")
                    and not used[attachment]
                    and (attachment.Position - pivot).Magnitude < 0.01
                then
                    anchors[#anchors + 1] = {
                        Attachment = attachment,
                        Joint = joint,
                        Side = side,
                        Offset = cf:ToObjectSpace(attachment.CFrame),
                        Size = size,
                    }
                    used[attachment] = true
                end
            end
        end
        if part0 and part1 and part0.Parent == character and part1.Parent == character then
            local row = links[part0]
            if not row then
                row = {}
                links[part0] = row
            end
            if not row[part1] then
                row[part1] = index
            end
        end
    end
    for _, constraint in Ipairs(constraints) do
        local a0, a1 = constraint.Attachment0, constraint.Attachment1
        if not a0 or not a1 then
            continue
        end
        local parent0, parent1 = a0.Parent, a1.Parent
        if not parent0 or not parent1 then
            continue
        end
        local forward_index = links[parent0] and links[parent0][parent1]
        local reverse_index = links[parent1] and links[parent1][parent0]
        local index = forward_index and reverse_index and Min(forward_index, reverse_index) or forward_index or reverse_index
        if not index then
            continue
        end
        local joint = joints[index]
        local forward = parent0 == joint.Part0 and parent1 == joint.Part1
        for side = 0, 1 do
            local attachment = (side == 0) == forward and a0 or a1
            local cf = attachment.CFrame
            anchors[#anchors + 1] = { Attachment = attachment, Joint = joint, Side = side, Rotation = cf - cf.Position }
        end
    end
    return anchors
end
function Avatar:RestoreJointAnchors(anchors)
    for _, entry in Ipairs(anchors) do
        local attachment, joint = entry.Attachment, entry.Joint
        if not attachment.Parent or not joint.Parent then
            continue
        end
        if entry.Rotation then
            attachment.CFrame = entry.Rotation + (entry.Side == 0 and joint.C0 or joint.C1).Position
        else
            local size = attachment.Parent.Size
            local offset = Avatar:ScaleJointCFrame(
                entry.Offset,
                size.X / Max(entry.Size.X, 1e-6),
                size.Y / Max(entry.Size.Y, 1e-6),
                size.Z / Max(entry.Size.Z, 1e-6)
            )
            attachment.CFrame = (entry.Side == 0 and joint.C0 or joint.C1) * offset
        end
    end
end
function Avatar:WatchRagdoll(character, request)
    if Avatar.RagdollCleanup[character] then
        Avatar.RagdollCleanup[character]()
    end
    local pivots, constraints, connections = {}, {}, {}
    local function track(object)
        if
            object:IsA("Motor6D")
            and object.Part0
            and object.Part1
            and object.Part0.Parent == character
            and object.Part1.Parent == character
        then
            pivots[object.Part0] = pivots[object.Part0] or {}
            pivots[object.Part1] = pivots[object.Part1] or {}
            pivots[object.Part0][object.Part1] = { Joint = object, Flipped = false }
            pivots[object.Part1][object.Part0] = { Joint = object, Flipped = true }
            return true
        elseif object:IsA("BallSocketConstraint") or object:IsA("HingeConstraint") then
            constraints[object] = true
            return true
        end
        return false
    end
    for _, object in Ipairs(character:GetDescendants()) do
        track(object)
    end
    local function cleanup()
        for _, connection in Ipairs(connections) do
            connection:Disconnect()
        end
        table.clear(connections)
        if Avatar.RagdollCleanup[character] == cleanup then
            Avatar.RagdollCleanup[character] = nil
        end
    end
    Avatar.RagdollCleanup[character] = cleanup
    connections[#connections + 1] = Runtime:Connect("Avatar", character.DescendantAdded, function(object)
        if track(object) or not object:IsA("Motor6D") then
            return
        end
        Spawn(function()
            for _ = 1, 5 do
                Wait(0.05)
                if not object.Parent or Avatar.BodyRequests[character] ~= request then
                    return
                end
                if track(object) then
                    return
                end
            end
        end)
    end)
    connections[#connections + 1] = Runtime:Connect("Avatar", character.DescendantRemoving, function(object)
        constraints[object] = nil
    end)
    connections[#connections + 1] = Runtime:Connect("Avatar", RunService.PreSimulation, function()
        if Self.Character ~= character or not character.Parent or Avatar.BodyRequests[character] ~= request then
            cleanup()
            return
        end
        for constraint in Pairs(constraints) do
            local a0, a1 = constraint.Attachment0, constraint.Attachment1
            if not a0 or not a1 then
                continue
            end
            local row = pivots[a0.Parent]
            local pair = row and row[a1.Parent]
            local joint = pair and pair.Joint
            if joint and joint.Parent then
                local first, second = joint.C0.Position, joint.C1.Position
                if pair.Flipped then
                    first, second = second, first
                end
                local cf0, cf1 = a0.CFrame, a1.CFrame
                local position0, position1 = cf0.Position, cf1.Position
                if (position0 - first).Magnitude > 1e-5 then
                    a0.CFrame = (cf0 - position0) + first
                end
                if (position1 - second).Magnitude > 1e-5 then
                    a1.CFrame = (cf1 - position1) + second
                end
            end
        end
    end)
end
function Avatar:CopyScalingMetadata(local_object, source_object)
    for _, name in Ipairs(Avatar.ScalingMetadataNames) do
        local source_value = source_object:FindFirstChild(name)
        local local_value = local_object:FindFirstChild(name)
        if local_value then
            local_value:Destroy()
        end
        if source_value then
            source_value:Clone().Parent = local_object
        end
    end
end
function Avatar:SyncAttachments(local_part, source_part, old_size)
    if not local_part or not source_part then
        return
    end
    if old_size then
        local size = local_part.Size
        local ratio =
            Vector3New(size.X / Max(old_size.X, 1e-6), size.Y / Max(old_size.Y, 1e-6), size.Z / Max(old_size.Z, 1e-6))
        for _, attachment in Ipairs(local_part:GetChildren()) do
            if attachment:IsA("Attachment") and not attachment:IsA("Bone") then
                local cf = attachment.CFrame
                attachment.CFrame = (cf - cf.Position) + cf.Position * ratio
            end
        end
    end
    for _, source_att in Ipairs(source_part:GetChildren()) do
        if source_att:IsA("Attachment") and not source_att:IsA("Bone") then
            local local_att = local_part:FindFirstChild(source_att.Name)
            if local_att and local_att:IsA("Attachment") then
                Pcall(function()
                    local_att.CFrame = source_att.CFrame
                    Avatar:CopyScalingMetadata(local_att, source_att)
                end)
            elseif not local_att then
                source_att:Clone().Parent = local_part
            end
        end
    end
end
function Avatar:ScaleJointCFrame(joint, width, height, depth)
    local position = joint.Position
    return (joint - position) + Vector3New(position.X * width, position.Y * height, position.Z * depth)
end
function Avatar:SyncJoints(character, source_model)
    local sources = {}
    for _, joint in Ipairs(source_model:GetDescendants()) do
        if joint:IsA("Motor6D") and joint.Part0 and joint.Part1 then
            sources[joint.Name .. ":" .. joint.Part0.Name .. ":" .. joint.Part1.Name] = joint
        end
    end
    for _, joint in Ipairs(character:GetDescendants()) do
        if
            joint:IsA("Motor6D")
            and joint.Part0
            and joint.Part1
            and joint.Part0.Parent == character
            and joint.Part1.Parent == character
        then
            local source = sources[joint.Name .. ":" .. joint.Part0.Name .. ":" .. joint.Part1.Name]
            if source then
                joint.C0, joint.C1 = source.C0, source.C1
            end
        end
    end
    return sources
end
function Avatar:WatchJointSync(character, sources, request)
    if Avatar.JointSyncCleanup[character] then
        Avatar.JointSyncCleanup[character]()
    end
    local templates, connections = {}, {}
    for key, joint in Pairs(sources) do
        templates[key] = { C0 = joint.C0, C1 = joint.C1 }
    end
    local function sync(joint)
        if not joint:IsA("Motor6D") or not joint.Part0 or not joint.Part1 then
            return false
        end
        if joint.Part0.Parent ~= character or joint.Part1.Parent ~= character then
            return false
        end
        local template = templates[joint.Name .. ":" .. joint.Part0.Name .. ":" .. joint.Part1.Name]
        if not template then
            return false
        end
        joint.C0, joint.C1 = template.C0, template.C1
        return true
    end
    local function cleanup()
        for _, connection in Ipairs(connections) do
            connection:Disconnect()
        end
        table.clear(connections)
        if Avatar.JointSyncCleanup[character] == cleanup then
            Avatar.JointSyncCleanup[character] = nil
        end
    end
    Avatar.JointSyncCleanup[character] = cleanup
    connections[#connections + 1] = Runtime:Connect("Avatar", character.DescendantAdded, function(object)
        if not object:IsA("Motor6D") then
            return
        end
        Spawn(function()
            for _ = 1, 5 do
                if not object.Parent or Avatar.BodyRequests[character] ~= request then
                    return
                end
                if sync(object) then
                    return
                end
                Wait(0.05)
            end
        end)
    end)
    if Self.Character ~= character or not character.Parent or Avatar.BodyRequests[character] ~= request then
        cleanup()
        return
    end
    for _, joint in Ipairs(character:GetDescendants()) do
        sync(joint)
    end
end
function Avatar:RelinkJoints(character, old_part, new_part)
    for _, joint in Ipairs(old_part:GetChildren()) do
        if joint:IsA("JointInstance") or joint:IsA("WeldConstraint") or joint:IsA("NoCollisionConstraint") then
            Pcall(function()
                joint.Parent = new_part
            end)
        end
    end
    for _, joint in Ipairs(character:GetDescendants()) do
        if joint:IsA("JointInstance") or joint:IsA("WeldConstraint") or joint:IsA("NoCollisionConstraint") then
            Pcall(function()
                if joint.Part0 == old_part then
                    joint.Part0 = new_part
                end
                if joint.Part1 == old_part then
                    joint.Part1 = new_part
                end
            end)
        end
    end
end
function Avatar:SwapPart(character, local_part, source_part)
    if local_part.Name == "HumanoidRootPart" or local_part == character.PrimaryPart then
        return local_part
    end
    local cloned, new_part = Pcall(function()
        return source_part:Clone()
    end)
    if not cloned or not new_part then
        return local_part
    end
    new_part.Name = local_part.Name
    new_part.Anchored = false
    new_part.CFrame = local_part.CFrame
    Pcall(function()
        new_part.CanCollide = local_part.CanCollide
        new_part.CanTouch = local_part.CanTouch
        new_part.CanQuery = local_part.CanQuery
        new_part.Massless = local_part.Massless
        new_part.CustomPhysicalProperties = local_part.CustomPhysicalProperties
        new_part.Transparency = local_part.Transparency
        new_part.CollisionGroup = local_part.CollisionGroup
        new_part.AssemblyLinearVelocity = local_part.AssemblyLinearVelocity
        new_part.AssemblyAngularVelocity = local_part.AssemblyAngularVelocity
    end)
    local attributes = {}
    Pcall(function()
        attributes = local_part:GetAttributes()
    end)
    for name, value in Pairs(attributes) do
        Pcall(function()
            new_part:SetAttribute(name, value)
        end)
    end
    for _, child in Ipairs(new_part:GetChildren()) do
        if
            child:IsA("JointInstance")
            or child:IsA("WeldConstraint")
            or (child:IsA("Attachment") and not child:IsA("Bone"))
        then
            child:Destroy()
        end
    end
    new_part.Parent = character
    for _, child in Ipairs(local_part:GetChildren()) do
        if child:IsA("Attachment") and not child:IsA("Bone") then
            child.Parent = new_part
        elseif
            not (
                child:IsA("Attachment")
                or child:IsA("JointInstance")
                or child:IsA("WeldConstraint")
                or child:IsA("SpecialMesh")
                or child:IsA("Decal")
                or child:IsA("Texture")
                or child:IsA("SurfaceAppearance")
                or child:IsA("WrapTarget")
                or child.Name == "OriginalSize"
                or child.Name == "AvatarPartScaleType"
            )
        then
            Pcall(function()
                child.Parent = new_part
            end)
        end
    end
    Avatar:RelinkJoints(character, local_part, new_part)
    Pcall(function()
        local_part:Destroy()
    end)
    return new_part
end
function Avatar:CopySurfaceLayers(local_part, source_part)
    for _, child in Ipairs(local_part:GetChildren()) do
        if
            child:IsA("SurfaceAppearance")
            or child:IsA("WrapTarget")
            or child:IsA("Bone")
            or child:IsA("FaceControls")
            or child:IsA("Decal")
            or child:IsA("Texture")
        then
            child:Destroy()
        end
    end
    for _, child in Ipairs(source_part:GetChildren()) do
        if
            child:IsA("SurfaceAppearance")
            or child:IsA("WrapTarget")
            or child:IsA("Bone")
            or child:IsA("FaceControls")
            or child:IsA("Decal")
            or child:IsA("Texture")
        then
            Pcall(function()
                local clone = child:Clone()
                if clone then
                    clone.Parent = local_part
                end
            end)
        end
    end
end
function Avatar:CopyPartGeometry(character, local_part, source_part)
    local old_size = local_part.Size
    local source_is_mesh = source_part:IsA("MeshPart")
    if source_is_mesh ~= local_part:IsA("MeshPart") then
        local_part = Avatar:SwapPart(character, local_part, source_part)
        if local_part:IsA("MeshPart") ~= source_is_mesh then
            error("avatar: Body part replacement failed")
        end
    elseif source_is_mesh and not Pcall(function()
        local_part:ApplyMesh(source_part)
    end) then
        local previous = local_part
        local_part = Avatar:SwapPart(character, local_part, source_part)
        if local_part == previous then
            error("avatar: Mesh replacement failed")
        end
    end
    local source_mesh = source_part:FindFirstChildOfClass("SpecialMesh")
    local local_mesh = local_part:FindFirstChildOfClass("SpecialMesh")
    if local_mesh then
        local_mesh:Destroy()
    end
    if source_mesh then
        source_mesh:Clone().Parent = local_part
    end
    Avatar:CopySurfaceLayers(local_part, source_part)
    local_part.Size, local_part.Color, local_part.Material = source_part.Size, source_part.Color, source_part.Material
    if source_is_mesh then
        Pcall(function()
            if local_part.TextureID ~= source_part.TextureID then
                local_part.TextureID = source_part.TextureID
            end
        end)
    end
    Avatar:CopyScalingMetadata(local_part, source_part)
    Avatar:SyncAttachments(local_part, source_part, old_size)
    return local_part
end
function Avatar:CopyBody(character, source_model)
    for _, local_part in Ipairs(character:GetChildren()) do
        if local_part:IsA("BasePart") and local_part.Name ~= "Head" and local_part.Name ~= "HumanoidRootPart" then
            local source_part = source_model:FindFirstChild(local_part.Name)
            if source_part and source_part:IsA("BasePart") then
                Avatar:CopyPartGeometry(character, local_part, source_part)
            end
        end
    end
end
function Avatar:ClearCopyClasses(character)
    for _, child in Ipairs(character:GetChildren()) do
        if Avatar:IsCopyClass(child.ClassName) then
            Pcall(function()
                child:Destroy()
            end)
        end
    end
end
function Avatar:RetargetWeld(weld, character)
    local part0 = weld.Part0
    if part0 and not part0:IsDescendantOf(character) then
        local local_part = character:FindFirstChild(part0.Name)
        if local_part and local_part:IsA("BasePart") then
            weld.Part0 = local_part
        end
    end
    local part1 = weld.Part1
    if part1 and not part1:IsDescendantOf(character) then
        local local_part = character:FindFirstChild(part1.Name)
        if local_part and local_part:IsA("BasePart") then
            weld.Part1 = local_part
        end
    end
end
function Avatar:FitAccessories(character, source_model, accessories)
    for _, entry in Ipairs(accessories) do
        local handle = entry.Local:FindFirstChild("Handle")
        local source_handle = entry.Source:FindFirstChild("Handle")
        if not handle or not source_handle or source_handle:FindFirstChildOfClass("WrapLayer") then
            continue
        end
        local source_weld = source_handle:FindFirstChild("AccessoryWeld")
        local source_body = source_weld and source_weld.Part0
        local body = source_body and source_body.Parent == source_model and character:FindFirstChild(source_body.Name)
        if not body or not body:IsA("BasePart") then
            continue
        end
        local base_size, size = source_body.Size, body.Size
        local x, y, z = size.X / Max(base_size.X, 1e-6), size.Y / Max(base_size.Y, 1e-6), size.Z / Max(base_size.Z, 1e-6)
        local ratio = Vector3New(x, y, z)
        handle.Size = source_handle.Size * ratio
        local mesh, source_mesh =
            handle:FindFirstChildOfClass("SpecialMesh"), source_handle:FindFirstChildOfClass("SpecialMesh")
        if mesh and source_mesh then
            mesh.Scale, mesh.Offset = source_mesh.Scale * ratio, source_mesh.Offset * ratio
        end
        for _, attachment in Ipairs(source_handle:GetChildren()) do
            if attachment:IsA("Attachment") and not attachment:IsA("Bone") then
                local local_attachment = handle:FindFirstChild(attachment.Name)
                if local_attachment and local_attachment:IsA("Attachment") then
                    local_attachment.CFrame = Avatar:ScaleJointCFrame(attachment.CFrame, x, y, z)
                end
            end
        end
        local weld = handle:FindFirstChild("AccessoryWeld")
        if weld and weld:IsA("Weld") then
            weld.Part0, weld.Part1 = body, handle
            weld.C0 = Avatar:ScaleJointCFrame(source_weld.C0, x, y, z)
            weld.C1 = Avatar:ScaleJointCFrame(source_weld.C1, x, y, z)
            for _, attachment in Ipairs(source_handle:GetChildren()) do
                if attachment:IsA("Attachment") and not attachment:IsA("Bone") then
                    local body_attachment = body:FindFirstChild(attachment.Name)
                    local handle_attachment = handle:FindFirstChild(attachment.Name)
                    if body_attachment and body_attachment:IsA("Attachment") and handle_attachment then
                        weld.C0, weld.C1 = body_attachment.CFrame, handle_attachment.CFrame
                        break
                    end
                end
            end
            handle.CFrame = body.CFrame * weld.C0 * weld.C1:Inverse()
        end
    end
end
function Avatar:NumericId(raw_id)
    if raw_id == nil then
        return nil
    end
    local numeric = Tonumber(Tostring(raw_id):match("%d+"))
    if numeric and numeric > 0 then
        return numeric
    end
    return nil
end
function Avatar:ApplyHead(character, body_source)
    local head, source_head = character:FindFirstChild("Head"), body_source:FindFirstChild("Head")
    if head and source_head then
        Avatar:CopyPartGeometry(character, head, source_head)
    end
end
function Avatar:GetAnimMapFromAnimate(animate)
    local map = {}
    if not animate then
        return map
    end
    for _, child in Ipairs(animate:GetChildren()) do
        if Avatar.AnimationStates[child.Name] then
            local entry = { ByName = {}, Order = {} }
            local list = child:IsA("Animation") and { child } or child:GetDescendants()
            for _, animation in Ipairs(list) do
                if animation:IsA("Animation") then
                    local id = Avatar:NumericId(animation.AnimationId)
                    if id then
                        entry.Order[#entry.Order + 1] = id
                        if entry.ByName[animation.Name] == nil then
                            entry.ByName[animation.Name] = id
                        end
                    end
                end
            end
            if entry.Order[1] then
                map[child.Name] = entry
            end
        end
    end
    return map
end
function Avatar:GetTargetCharacterAnimate(user_id)
    local ok, target = Pcall(function()
        return Players:GetPlayerByUserId(Tonumber(user_id))
    end)
    if ok and target and target.Character then
        return target.Character:FindFirstChild("Animate")
    end
    return nil
end
function Avatar:BackupDescription(humanoid, hd)
    if Avatar.DescriptionBackups[humanoid] then
        return
    end
    local backup = { Props = {} }
    Pcall(function()
        backup.Emotes = hd:GetEmotes()
    end)
    Pcall(function()
        backup.Equipped = hd:GetEquippedEmotes()
    end)
    for _, prop in Ipairs(Avatar.DescriptionAnimationProps) do
        Pcall(function()
            backup.Props[prop] = hd[prop]
        end)
    end
    Avatar.DescriptionBackups[humanoid] = backup
end
function Avatar:RestoreDescription(humanoid, options)
    local backup = humanoid and Avatar.DescriptionBackups[humanoid]
    local hd = backup and humanoid:FindFirstChildOfClass("HumanoidDescription")
    if not hd then
        return
    end
    if not (options and options.Emotes) then
        if backup.Emotes then
            Pcall(function()
                hd:SetEmotes(backup.Emotes)
            end)
        end
        if backup.Equipped then
            Pcall(function()
                hd:SetEquippedEmotes(backup.Equipped)
            end)
        end
    end
    if not (options and options.Animations) then
        for prop, value in Pairs(backup.Props) do
            Pcall(function()
                hd[prop] = value
            end)
        end
    end
end
function Avatar:UpdateLocalHumanoidDescription(humanoid, target_description, options)
    local hd = humanoid:FindFirstChildOfClass("HumanoidDescription")
    if not hd then
        hd = humanoid:GetAppliedDescription()
        hd.Parent = humanoid
    end
    Avatar:BackupDescription(humanoid, hd)
    if options.Emotes then
        Pcall(function()
            hd:SetEmotes(target_description:GetEmotes())
        end)
        Pcall(function()
            hd:SetEquippedEmotes(target_description:GetEquippedEmotes())
        end)
    end
    if options.Animations then
        for _, prop in Ipairs(Avatar.DescriptionAnimationProps) do
            Pcall(function()
                hd[prop] = target_description[prop]
            end)
        end
    end
end
function Avatar:RestartAnimate(animate_script, request, extra_ids)
    local character = animate_script.Parent
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local animator = humanoid and humanoid:FindFirstChildOfClass("Animator")
    local function current()
        return animate_script.Parent == character and (request == nil or Avatar.Requests[character] == request)
    end
    local function stop_owned_tracks()
        if not animator then
            return
        end
        for _, track in Ipairs(animator:GetPlayingAnimationTracks()) do
            local animation = track.Animation
            if
                animation
                and (
                    animation:IsDescendantOf(animate_script)
                    or (extra_ids and extra_ids[Avatar:NumericId(animation.AnimationId)])
                )
            then
                track:Stop(0.1)
            end
        end
    end
    stop_owned_tracks()
    if animate_script.Disabled then
        return
    end
    animate_script.Disabled = true
    Delay(0.05, function()
        if animate_script.Parent == character then
            animate_script.Disabled = false
        end
        for _ = 1, 3 do
            Wait(0.3)
            if not current() or not humanoid or humanoid.Health <= 0 or not animator then
                return
            end
            local root = character:FindFirstChild("HumanoidRootPart")
            local velocity = root and root.AssemblyLinearVelocity or Vector3Zero
            local moving = Vector3New(velocity.X, 0, velocity.Z).Magnitude > 4
                and humanoid.MoveDirection.Magnitude > 0.1
            if not moving then
                return
            end
            for _, track in Ipairs(animator:GetPlayingAnimationTracks()) do
                local animation = track.Animation
                local group = animation and animation.Parent
                if
                    group
                    and animation:IsDescendantOf(animate_script)
                    and (group.Name == "walk" or group.Name == "run")
                then
                    return
                end
            end
            stop_owned_tracks()
            animate_script.Disabled = true
            Wait(0.05)
            if animate_script.Parent == character then
                animate_script.Disabled = false
            end
        end
    end)
end
function Avatar:ApplyAnimations(animate_script, movement_map, request)
    if not animate_script or not (movement_map and Next(movement_map)) then
        return
    end
    local replaced_ids = {}
    local changed = false
    for state, entry in Pairs(movement_map) do
        local state_obj = animate_script:FindFirstChild(state)
        if state_obj then
            local list = state_obj:IsA("Animation") and { state_obj } or state_obj:GetDescendants()
            local index = 0
            for _, animation in Ipairs(list) do
                if animation:IsA("Animation") then
                    index += 1
                    local id = entry.ByName[animation.Name] or entry.Order[index] or entry.Order[1]
                    local old_id = Avatar:NumericId(animation.AnimationId)
                    if id and old_id ~= id then
                        if Avatar.OriginalAnimationIds[animation] == nil then
                            Avatar.OriginalAnimationIds[animation] = animation.AnimationId
                        end
                        if old_id then
                            replaced_ids[old_id] = true
                        end
                        animation.AnimationId = Avatar.AnimIdUrl .. id
                        changed = true
                    end
                end
            end
        end
    end
    if changed then
        Avatar:RestartAnimate(animate_script, request, replaced_ids)
    end
end
function Avatar:RestoreAnimations(character)
    local animate_script = character and character:FindFirstChild("Animate")
    if not animate_script then
        return
    end
    local old_ids, changed = {}, false
    for _, animation in Ipairs(animate_script:GetDescendants()) do
        local original = animation:IsA("Animation") and Avatar.OriginalAnimationIds[animation]
        if original then
            local id = Avatar:NumericId(animation.AnimationId)
            if id then
                old_ids[id] = true
            end
            animation.AnimationId = original
            Avatar.OriginalAnimationIds[animation] = nil
            changed = true
        end
    end
    if changed then
        Avatar:RestartAnimate(animate_script, nil, old_ids)
    end
end
function Avatar:ApplyAppearance(character, user_id, options, request)
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local function current()
        return character == Self.Character
            and character.Parent
            and humanoid
            and humanoid.Parent == character
            and humanoid.Health > 0
            and Avatar.Requests[character] == request
    end
    if not current() then
        return false
    end
    user_id = Avatar:ResolveUserId(user_id)
    if not user_id then
        error("avatar: Invalid target user")
    end
    local description, source_model
    local saved_neck, saved_scaling, changed_rig
    local ok, result = Pcall(function()
        description, source_model = Avatar:GetSource(user_id, humanoid.RigType, options)
        if not current() then
            return false
        end
        local body_ok, body_result = true, nil
        if options.Body then
            body_ok, body_result = Pcall(function()
                local deadline = Clock() + 15
                while
                    current()
                    and (
                        humanoid.PlatformStand
                        or self_knocked()
                        or humanoid:GetState() == Enum.HumanoidStateType.Physics
                        or humanoid:GetState() == Enum.HumanoidStateType.Ragdoll
                    )
                do
                    if Clock() >= deadline then
                        error("avatar: Wait until your character leaves ragdoll, then retry")
                    end
                    Wait()
                end
                if not current() then
                    return false
                end
                Avatar.BodyRequests[character] = request
                if Avatar.JointSyncCleanup[character] then
                    Avatar.JointSyncCleanup[character]()
                end
                if Avatar.RagdollCleanup[character] then
                    Avatar.RagdollCleanup[character]()
                end
                local source_humanoid = source_model:FindFirstChildOfClass("Humanoid")
                if not source_humanoid or source_humanoid.RigType ~= humanoid.RigType then
                    error("avatar: Incompatible source rig")
                end
                local anchors = Avatar:CaptureJointAnchors(character)
                saved_neck, saved_scaling = humanoid.RequiresNeck, humanoid.AutomaticScalingEnabled
                changed_rig = true
                humanoid.RequiresNeck, humanoid.AutomaticScalingEnabled = false, false
                for key, name in Pairs(Avatar.BodyScaleMap) do
                    local value = humanoid:FindFirstChild(name)
                    if value and value:IsA("NumberValue") then
                        value.Value = description[key]
                    end
                end
                Avatar:CopyBody(character, source_model)
                Avatar:ApplyHead(character, source_model)
                local stale_headless = Avatar.HeadlessCleanup[character]
                if stale_headless then
                    Pcall(stale_headless)
                    Pcall(Avatar.FakeHeadless, Avatar, character)
                end
                if character:FindFirstChild("KorbloxMeshParts") then
                    Pcall(Avatar.FakeKorblox, Avatar, character)
                end
                local root, source_root =
                    character:FindFirstChild("HumanoidRootPart"), source_model:FindFirstChild("HumanoidRootPart")
                if root and source_root then
                    local old_size = root.Size
                    root.Size = source_root.Size
                    Avatar:CopyScalingMetadata(root, source_root)
                    Avatar:SyncAttachments(root, source_root, old_size)
                end
                local joint_sources = Avatar:SyncJoints(character, source_model)
                Avatar:RestoreJointAnchors(anchors)
                humanoid.HipHeight = source_humanoid.HipHeight
                Avatar:ClearCopyClasses(character)
                local accessories = {}
                for _, child in Ipairs(source_model:GetChildren()) do
                    if Avatar:IsCopyClass(child.ClassName) then
                        local clone = child:Clone()
                        clone.Parent = character
                        if child:IsA("Accessory") or child:IsA("Hat") then
                            accessories[#accessories + 1] = { Local = clone, Source = child }
                        end
                        for _, joint in Ipairs(clone:GetDescendants()) do
                            if joint:IsA("JointInstance") or joint:IsA("WeldConstraint") then
                                Avatar:RetargetWeld(joint, character)
                            end
                        end
                    end
                end
                humanoid.AutomaticScalingEnabled = saved_scaling
                humanoid.RequiresNeck = saved_neck
                changed_rig = false
                Avatar:FitAccessories(character, source_model, accessories)
                Wait(0.05)
                if not current() then
                    return false
                end
                Avatar:FitAccessories(character, source_model, accessories)
                Avatar:RestoreJointAnchors(anchors)
                if options.Own then
                    Avatar.BodyRequests[character] = nil
                else
                    Avatar:WatchJointSync(character, joint_sources, request)
                    Avatar:WatchRagdoll(character, request)
                end
                return nil
            end)
        end
        if not current() then
            return false
        end
        Avatar:UpdateLocalHumanoidDescription(humanoid, description, options)
        if options.Animations and source_model then
            local movement_map = Avatar:GetAnimMapFromAnimate(source_model:FindFirstChild("Animate"))
            local target_animate = Avatar:GetTargetCharacterAnimate(user_id)
            local target_humanoid = target_animate and target_animate.Parent:FindFirstChildOfClass("Humanoid")
            if target_humanoid and target_humanoid.RigType == humanoid.RigType then
                for state, entry in Pairs(Avatar:GetAnimMapFromAnimate(target_animate)) do
                    if movement_map[state] == nil then
                        movement_map[state] = entry
                    end
                end
            end
            Avatar:ApplyAnimations(character:FindFirstChild("Animate"), movement_map, request)
        end
        if current() and options.Body then
            Avatar:ApplyFakeCosmetics(character)
        end
        if not body_ok then
            error(body_result)
        end
        return current() and true or false
    end)
    if changed_rig and humanoid.Parent then
        Pcall(function()
            humanoid.AutomaticScalingEnabled = saved_scaling
        end)
        Pcall(function()
            humanoid.RequiresNeck = saved_neck
        end)
    end
    if not ok then
        error(result)
    end
    return result
end
function Avatar:ApplyToCharacter(character)
    if not character then
        return
    end
    local settings = Config.Values["Character"] and Config.Values["Character"]["Avatar Changer"] or {}
    local request = {}
    Avatar.Requests[character] = request
    local options = settings.Enabled and Avatar:Options(settings) or nil
    if not (options and options.Animations) then
        Avatar:RestoreAnimations(character)
    end
    Avatar:RestoreDescription(character:FindFirstChildOfClass("Humanoid"), options)
    local own_options
    if Avatar.BodyRequests[character] ~= nil and not (options and options.Body) then
        own_options = { Body = true, Animations = false, Emotes = false, BodyType = "Normal", Own = true }
    end
    if not options and not own_options then
        return
    end
    local user_id = settings.Target
    local function rig_signature()
        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if not humanoid or not character:FindFirstChild("HumanoidRootPart") or not character:FindFirstChild("Head") then
            return nil
        end
        local names = {}
        for _, joint in Ipairs(character:GetDescendants()) do
            if joint:IsA("Motor6D") then
                local part0, part1 = joint.Part0, joint.Part1
                if part0 and part1 and part0.Parent == character and part1.Parent == character then
                    names[#names + 1] = joint.Name .. ":" .. part0.Name .. ":" .. part1.Name
                elseif not (part0 and part1) then
                    local owner = joint.Parent
                    if owner and owner.Parent == character and owner:IsA("BasePart") then
                        return nil
                    end
                end
            end
        end
        if #names < (humanoid.RigType == Enum.HumanoidRigType.R15 and 15 or 6) then
            return nil
        end
        TableSort(names)
        return TableConcat(names, "|")
    end
    Spawn(function()
        Pcall(function()
            local humanoid = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid", 5)
            if not humanoid then
                return
            end
            if own_options then
                Avatar:Prefetch(Self.UserId, humanoid.RigType, own_options)
            end
            if options then
                Avatar:Prefetch(user_id, humanoid.RigType, options)
            end
            local known = Avatar.StableRigs[character]
            local deadline, last_signature, stable_samples = Clock() + 10, nil, 0
            while Self.Character == character and Avatar.Requests[character] == request and Clock() < deadline do
                local signature = Self:HasAppearanceLoaded() and rig_signature()
                if signature and (signature == last_signature or signature == known) then
                    stable_samples = signature == known and 3 or stable_samples + 1
                else
                    stable_samples = 0
                end
                last_signature = signature
                if stable_samples >= 3 then
                    break
                end
                Wait(0.1)
            end
            if stable_samples >= 3 then
                Avatar.StableRigs[character] = last_signature
            end
            if stable_samples >= 3 and own_options then
                for attempt = 1, 3 do
                    if Self.Character ~= character or Avatar.Requests[character] ~= request then
                        return
                    end
                    local applied, result = Pcall(function()
                        return Avatar:ApplyAppearance(character, Self.UserId, own_options, request)
                    end)
                    if applied and result then
                        break
                    end
                    if attempt < 3 then
                        Wait(attempt * 0.25)
                    end
                end
            end
            if not options then
                return
            end
            if stable_samples >= 3 then
                for attempt = 1, 3 do
                    if Self.Character ~= character or Avatar.Requests[character] ~= request then
                        return
                    end
                    local applied, result = Pcall(function()
                        return Avatar:ApplyAppearance(character, user_id, options, request)
                    end)
                    if applied and result then
                        return
                    end
                    if attempt < 3 then
                        Wait(attempt * 0.25)
                    end
                end
            end
            if options.Body and Self.Character == character and Avatar.Requests[character] == request then
                Avatar:ApplyFakeCosmetics(character)
            end
        end)
    end)
end
function Avatar:FakeHeadless(character)
    if not character then
        return
    end
    if Avatar.HeadlessCleanup[character] then
        Avatar.HeadlessCleanup[character](true)
    end
    local head = character:FindFirstChild("Head")
    if not head then
        return
    end
    local face = head:FindFirstChild("face") or head:FindFirstChild("Face")
    if face then
        face.Parent = nil
    end
    local mesh = head:FindFirstChildOfClass("SpecialMesh")
    if mesh then
        mesh.Parent = nil
    end
    local function enforce()
        if head.Transparency ~= 1 then
            head.Transparency = 1
        end
    end
    enforce()
    local connection = Runtime:Connect("Avatar", head:GetPropertyChangedSignal("Transparency"), enforce)
    Avatar.HeadlessCleanup[character] = function(restore)
        connection:Disconnect()
        Avatar.HeadlessCleanup[character] = nil
        if not restore then
            return
        end
        head.Transparency = 0
        if face and not (head:FindFirstChild("face") or head:FindFirstChild("Face")) then
            face.Parent = head
        end
        if mesh and not head:FindFirstChildOfClass("SpecialMesh") then
            mesh.Parent = head
        end
    end
end
function Avatar:FakeKorblox(character)
    if not character then
        return
    end
    local existing = character:FindFirstChild("KorbloxMeshParts")
    if existing then
        existing:Destroy()
    end
    local right_upper = character:FindFirstChild("RightUpperLeg")
    local right_lower = character:FindFirstChild("RightLowerLeg")
    local right_foot = character:FindFirstChild("RightFoot")
    local folder = InstanceNew("Folder")
    folder.Name = "KorbloxMeshParts"
    folder.Parent = character
    local function create_mesh_part(parent, mesh_id, texture_id)
        local part = InstanceNew("Part")
        part.Size = Vector3New(1, 1, 1)
        part.Transparency = 0
        part.CanCollide = false
        part.CanQuery = false
        part.CanTouch = false
        part.CastShadow = false
        part.Anchored = true
        part.CFrame = parent.CFrame
        part.Parent = folder
        local mesh = InstanceNew("SpecialMesh")
        mesh.MeshType = Enum.MeshType.FileMesh
        mesh.MeshId = mesh_id
        mesh.TextureId = texture_id
        mesh.Scale = Vector3New(0.6, 1.13, 0.6)
        mesh.Offset = Vector3New(0, 0.25, 0)
        mesh.Parent = part
        local conn
        conn = Runtime:Connect("Avatar", RunService.RenderStepped, function()
            if part.Parent and parent.Parent == character and character.Parent then
                part.CFrame = parent.CFrame
            else
                conn:Disconnect()
                if part.Parent then
                    part:Destroy()
                end
            end
        end)
    end
    if right_upper then
        right_upper.Transparency = 1
        create_mesh_part(
            right_upper,
            "http://www.roblox.com/asset/?id=902942096",
            "http://www.roblox.com/asset/?id=902843398"
        )
    end
    if right_lower then
        right_lower.Transparency = 1
    end
    if right_foot then
        right_foot.Transparency = 1
    end
end
function Avatar:ApplyFakeCosmetics(character)
    if not character then
        return
    end
    local cfg = Config.Values["Character"]
    if not cfg then
        return
    end
    local headless_enabled = cfg["Headless"]
    local korblox_enabled = cfg["Korblox"]
    Spawn(function()
        if not Runtime.Alive or Self.Character ~= character or not character.Parent then
            return
        end
        local current_cfg = Config.Values["Character"]
        if not (current_cfg and current_cfg["Headless"]) and Avatar.HeadlessCleanup[character] then
            Avatar.HeadlessCleanup[character](true)
        end
        if not (current_cfg and current_cfg["Korblox"]) then
            local folder = character:FindFirstChild("KorbloxMeshParts")
            if folder then
                folder:Destroy()
                for _, name in Ipairs({ "RightUpperLeg", "RightLowerLeg", "RightFoot" }) do
                    local leg = character:FindFirstChild(name)
                    if leg then
                        leg.Transparency = 0
                    end
                end
            end
        end
        if headless_enabled and current_cfg and current_cfg["Headless"] then
            local ok, head = Pcall(function()
                return character:WaitForChild("Head", 5)
            end)
            if ok and head and Self.Character == character and character.Parent then
                Wait(0.05)
                current_cfg = Config.Values["Character"]
                if
                    Runtime.Alive
                    and Self.Character == character
                    and character.Parent
                    and current_cfg
                    and current_cfg["Headless"]
                then
                    Avatar:FakeHeadless(character)
                end
            end
        end
        current_cfg = Config.Values["Character"]
        if korblox_enabled and current_cfg and current_cfg["Korblox"] then
            Pcall(function()
                character:WaitForChild("RightUpperLeg", 5)
            end)
            Pcall(function()
                character:WaitForChild("RightLowerLeg", 5)
            end)
            Pcall(function()
                character:WaitForChild("RightFoot", 5)
            end)
            Wait(0.05)
            current_cfg = Config.Values["Character"]
            if
                Runtime.Alive
                and Self.Character == character
                and character.Parent
                and current_cfg
                and current_cfg["Korblox"]
            then
                Avatar:FakeKorblox(character)
            end
        end
    end)
end
function Avatar:ConfigSignature()
    local cfg = Config.Values["Character"]
    if Type(cfg) ~= "table" then
        return "", ""
    end
    local spoofer = Type(cfg["Avatar Changer"]) == "table" and cfg["Avatar Changer"] or {}
    return TableConcat({
        Tostring(spoofer.Enabled),
        Tostring(spoofer.Target),
        Tostring(spoofer.Mode),
        Tostring(spoofer["Body Type"]),
    }, "|"),
        Tostring(cfg["Headless"]) .. "|" .. Tostring(cfg["Korblox"])
end
function Avatar:Apply(character)
    Avatar.AppliedSignature, Avatar.AppliedCosmetics = Avatar:ConfigSignature()
    local cfg = Config.Values["Character"]
    if not cfg then
        return
    end
    local spoofer = cfg["Avatar Changer"] or {}
    local mode = spoofer.Mode or "Full"
    local applied = Pcall(Avatar.ApplyToCharacter, Avatar, character)
    if not applied or not spoofer.Enabled or (mode ~= "Full" and mode ~= "Character") then
        Avatar:ApplyFakeCosmetics(character)
    end
end
function Avatar:Start()
    if Self.Character then
        Spawn(function()
            Avatar:Apply(Self.Character)
        end)
    end
    Runtime:Connect("Avatar", Self.CharacterAdded, function(character)
        Avatar:Apply(character)
    end)
    Runtime:Connect("Avatar", Self.CharacterRemoving, function(character)
        Avatar.Requests[character] = nil
        Avatar.BodyRequests[character] = nil
        Avatar.StableRigs[character] = nil
        if Avatar.RagdollCleanup[character] then
            Avatar.RagdollCleanup[character]()
        end
        if Avatar.JointSyncCleanup[character] then
            Avatar.JointSyncCleanup[character]()
        end
        if Avatar.HeadlessCleanup[character] then
            Avatar.HeadlessCleanup[character]()
        end
    end)
    task.spawn(function()
        while true do
            Wait(0.5)
            Pcall(function()
                local signature, cosmetics = Avatar:ConfigSignature()
                if signature == Avatar.AppliedSignature then
                    if cosmetics == Avatar.AppliedCosmetics then
                        return
                    end
                    Avatar.AppliedCosmetics = cosmetics
                    if Self.Character then
                        Avatar:ApplyFakeCosmetics(Self.Character)
                    end
                    return
                end
                if Self.Character then
                    Spawn(function()
                        Avatar:Apply(Self.Character)
                    end)
                end
            end)
        end
    end)
end
local function avatar_unload()
    table.clear(Avatar.Requests)
    for key, cached in Pairs(Avatar.SourceCache) do
        Avatar.SourceCache[key] = nil
        if cached.SourceModel then
            Pcall(function()
                cached.SourceModel:Destroy()
            end)
        end
    end
    local character = Self.Character
    if not character then
        return
    end
    Pcall(Avatar.RestoreAnimations, Avatar, character)
    Pcall(Avatar.RestoreDescription, Avatar, character:FindFirstChildOfClass("Humanoid"), nil)
    if Avatar.HeadlessCleanup[character] then
        Avatar.HeadlessCleanup[character](true)
    end
    local korblox = character:FindFirstChild("KorbloxMeshParts")
    if not korblox then
        return
    end
    korblox:Destroy()
    for _, name in Ipairs({ "RightUpperLeg", "RightLowerLeg", "RightFoot" }) do
        local part = character:FindFirstChild(name)
        if part then
            part.Transparency = 0
        end
    end
end
local function avatar_start()
    Avatar:Start()
end
task.spawn(function()
    pcall(avatar_start)
end)
local function full_unload()
    if getgenv().adderall_unloading then return end
    getgenv().adderall_unloading = true
    if fov_circle and fov_circle.Remove then
        pcall(function() fov_circle:Remove() end)
    end
    if trigger_fov_circle and trigger_fov_circle.Remove then
        pcall(function() trigger_fov_circle:Remove() end)
    end
    for _, conn in ipairs(script_connections) do
        if conn and conn.Disconnect then
            pcall(function() conn:Disconnect() end)
        end
    end
    table.clear(script_connections)
    pcall(skinchanger_unload)
    pcall(avatar_unload)
    pcall(bullet_tp.restore)
    pcall(function()
        if das_map_wallbang and das_map_wallbang.moved and das_map_wallbang.original then
            local ignored_folder = workspace:FindFirstChild("Ignored")
            local map = ignored_folder and ignored_folder:FindFirstChild("MAP")
            if map then map.Parent = das_map_wallbang.original end
        end
    end)
    pcall(function()
        run_service:UnbindFromRenderStep("adderall_camlock")
    end)
    pcall(function()
        if ESP and type(ESP.Unload) == "function" then
            ESP:Unload()
        end
    end)
    pcall(function()
        local web = (type(getgenv) == "function" and getgenv().adderall_web) or nil
        if web and type(web.stop) == "function" then
            web.stop()
        end
    end)
    getgenv().adderall_unloading = nil
end
getgenv().adderall_unload = full_unload
getgenv().Adderall_Unload = full_unload
task.spawn(function()
    ESP:Load()
    if LuaEngine and type(LuaEngine.LoadAll) == "function" then
        pcall(LuaEngine.LoadAll)
    end
end)
pcall(function() web_config.publish_executed(false) end)
return ESP
end)()
return ESP

--print("[niggerniggernigger] loaded | " .. GAME.name .. " | booty derek nigger")
