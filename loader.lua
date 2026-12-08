--flux was here :)
--stop tryna snoop big dawg

if not isfolder("bxor") then
    makefolder("bxor")
end

if not isfile("bxor/logo.png") then
    local imageData = game:HttpGet("https://bxor.lol/files/destiny-white-logo.png")
    writefile("bxor/logo.png", imageData)
end

local luaProt = loadstring(game:HttpGet("https://sdk.luaprot.net/"))()
luaProt.scriptId = "17743889819936184205"

local function checkKey(key)
    if type(key) ~= "string" or not key:find("%S") then
        return false, "Enter your key first."
    end

    local ok, result = pcall(function()
        return luaProt:checkKey(key)
    end)

    if not ok or type(result) ~= "table" then
        return false, "Could not reach LuaProt. Try again."
    end

    if result.status == "VALID" then
        return true
    end

    return false, result.message or result.status or "Key rejected."
end

local function loadScript()
    loadstring(game:HttpGet("https://luaprot.net/api/v3/loaders/get/17743889819936184205"))()
end

local suppliedKey = lp_key

if type(suppliedKey) == "string" and suppliedKey:find("%S") then
    local valid, reason = checkKey(suppliedKey)

    if valid then
        return loadScript()
    end
end

local Ophyn = loadstring(game:HttpGet('https://raw.githubusercontent.com/bxordevs/destiny-public/refs/heads/main/key-ui.lua'))()

Ophyn.new({
    Title = "Project Destiny",
    Description = "Key System",
    Logo = getcustomasset("bxor/logo.png"),
    Theme = "Carmim",
    Folder = "bxor",

    getkey = true,

    Intro = "true",
    startintro_size = 80,
    squareintro_time = 0.5,

    Changelogocolor = true,
    Changeiconscolor = true,
    ChangeTheme = true,
    NotifStyle = "1",
    TabsStyle = "1",

    discord_link = "discord.gg/robloxhack",
    website_link = "bxor.lol",

    Discord = "true",
    Website = "true",

    SupportedGames = {
        [2534724415] = true,
    },

    KeySystem = {
        SaveKey = true,
        API = {
            {
                Type = "custom",

                GetKeyLink = function()
                    return "https://bxor.lol/get-lite"
                end,

                CheckKey = checkKey,
            },
        },
    },

    Callback = function(key)
        loadScript()
    end,
})
