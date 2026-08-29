local TriggerJumpscareV1 = loadstring(game:HttpGet("https://raw.githubusercontent.com/arkanzulfadliputra-oss/DoorsMod/refs/heads/main/Games/Doors/Custom%20Jumpscare/Source.lua"))()

local jumpscareConfigV1 = {
    Image1     = "rbxassetid://example",
    Image2     = "rbxassetid://example",
    Sound1     = {"rbxassetid://example", 1},
    Sound2     = {"rbxassetid://example", 2},
    GitHubSound1 = "",
    GitHubSound2 = "",
    Tease      = {Min = 3, Max = 8},
    Flashing   = {true, Color3.fromRGB(255, 0, 0)},
    Shake      = true,
    Background = {true, Color3.fromRGB(20, 0, 0)},
}

TriggerJumpscare(jumpscareConfigV1, characterPlayer, player.PlayerGui)
