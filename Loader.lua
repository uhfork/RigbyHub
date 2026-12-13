if not game:IsLoaded() then
    game.Loaded:Wait()
end

local id = game.GameId
local ws = workspace
local plr = game:GetService("Players").LocalPlayer
local cg = game:GetService("CoreGui")
local rs = game:GetService("ReplicatedStorage")

local games = {
    [66654135] = "e062f6ab0fcdb411/cab1ae17efd47c82",
    [10370802481] = "e062f6ab0fcdb411/1190bb2c9e62710f",
    [10775182046] = "e062f6ab0fcdb411/c56ca6dbc95e0bae",

}
-- pileton's stuff
local catboxGames = {
    [9277195104] = "https://files.catbox.moe/6s082h.lua",
    [7516718402] = "https://files.catbox.moe/ix9eun.lua",
    [9210599831] = "https://files.catbox.moe/69wl6q.txt",
}

local function kick(msg)
    setclipboard("https://rigbyhub.xyz/discord")
    plr:Kick(msg)
    task.wait()
    local pr = cg.RobloxPromptGui.promptOverlay.ErrorPrompt
    pr.TitleFrame.ErrorTitle.Text = "Rigby Hub"
    pr.MessageArea.ErrorFrame.ErrorMessage.Text = msg
    end
end

if ws:FindFirstChild("LoadLobby")
    and ws:FindFirstChild("ServerVersion")
    and rs:FindFirstChild("Remotes")
    and (
        (rs.Remotes:FindFirstChild("Gameplay")
            and rs.Remotes.Gameplay:FindFirstChild("GetCurrentPlayerData"))
        or
        (rs.Remotes:FindFirstChild("Extras")
            and rs.Remotes.Extras:FindFirstChild("GetPlayerData"))
    )
then
    id = 66654135
end

if games[id] then
    loadstring(game:HttpGet("https://api.polsec.net/loader/" .. games[id]))()
elseif catboxGames[id] then
    loadstring(game:HttpGet(catboxGames[id]))()
else
    kick("This game is not supported by Rigby Hub.\n\nIf you think this is a mistake, make a bug report in rigbyhub.xyz/discord.")
end
