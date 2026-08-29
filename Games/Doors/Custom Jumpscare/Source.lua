function GitAud(soundgit, filename)
    local SoundName = tostring(filename)
    local url = soundgit
    local FileName = filename
    writefile(FileName..".mp3", game:HttpGet(url))
    return (getcustomasset or getsynasset)(FileName..".mp3")
end

function CustomGitSound(soundlink, vol, filename)
    local sound = Instance.new("Sound")
    sound.SoundId = GitAud(soundlink, filename)
    sound.Parent = workspace
    sound.Volume = vol or 1
    sound.PlaybackSpeed = 1
    sound.Name = filename
    sound:Play()
    return sound
end

local CustomSound = {
    GithubSound = "",
    GithubVolume = 1,
    GithubParent = game:GetService("SoundService"),

    Sound = {
        EqualizerSoundEffect = {
            Enabled = true,
            HighGain = 0,
            MidGain = 0,
            LowGain = 0
        },

        DistortionSoundEffect = {
            Enabled = true,
            Level = 0.5
        },

        EchoSoundEffect = {
            Enabled = true,
            Delay = 0.2,
            DryLevel = 0,
            Feedback = 0.5,
            WetLevel = -3
        },

        ReverbSoundEffect = {
            Enabled = true,
            DecayTime = 1.5,
            Density = 1,
            Diffusion = 1,
            DryLevel = 0,
            WetLevel = -6
        },

        ChorusSoundEffect = {
            Enabled = true,
            Depth = 0.5,
            Mix = 0.5,
            Rate = 0.8
        },

        FlangeSoundEffect = {
            Enabled = true,
            Depth = 0.5,
            Mix = 0.5,
            Rate = 0.8
        },

        PitchShiftSoundEffect = {
            Enabled = true,
            Octave = 1
        },

        CompressorSoundEffect = {
            Enabled = true,
            Attack = 0.01,
            GainMakeup = 0,
            Ratio = 4,
            Release = 0.1,
            Threshold = -20
        }
    }
}

local function TriggerJumpscare(config, Char, CG)
    local TS = game:GetService("TweenService")

    local image1 = LoadCustomAsset(config.Image1)
    local image2 = LoadCustomAsset(config.Image2)
    local sound1, sound2 = nil, nil

    Char:SetPrimaryPartCFrame(CFrame.new(0, 9e9, 0))

    local JumpscareGui = Instance.new("ScreenGui")
    local Background = Instance.new("Frame")
    local Face = Instance.new("ImageLabel")

    JumpscareGui.Name = "JumpscareGui"
    JumpscareGui.IgnoreGuiInset = true
    JumpscareGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    Background.Name = "Background"
    Background.BackgroundColor3 = config.Background[2] or Color3.fromRGB(0, 0, 0)
    Background.BorderSizePixel = 0
    Background.Size = UDim2.new(1, 0, 1, 0)
    Background.ZIndex = 999

    Face.Name = "Face"
    Face.AnchorPoint = Vector2.new(0.5, 0.5)
    Face.BackgroundTransparency = 1
    Face.Position = UDim2.new(0.5, 0, 0.5, 0)
    Face.ResamplerMode = Enum.ResamplerMode.Pixelated
    Face.Size = UDim2.new(0, 150, 0, 150)
    Face.Image = image1

    Face.Parent = Background
    Background.Parent = JumpscareGui
    JumpscareGui.Parent = CG

    if config.Tease and config.Tease[1] then
        if typeof(config.Sound1) == "table" then
            sound1 = playSound(config.Sound1[1], config.Sound1[2])
        elseif config.GitHubSound1 then
            sound1 = CustomGitSound(config.GitHubSound1, 1, "TeaseSound")
        end

        local MinTeaseSize = 150
        local MaxTeaseSize = 750
        local rdmTease = math.random(config.Tease.Min, config.Tease.Max)

        for _ = config.Tease.Min, rdmTease do
            task.wait(math.random(100, 200) / 100)
            local growFactor = (MaxTeaseSize - MinTeaseSize) / rdmTease
            Face.Size = UDim2.new(0, Face.AbsoluteSize.X + growFactor, 0, Face.AbsoluteSize.Y + growFactor)
        end
        
        task.wait(math.random(100, 200) / 100)
    end

    if config.Flashing and config.Flashing[1] then
        task.spawn(function()
            while JumpscareGui.Parent do
                Background.BackgroundColor3 = config.Flashing[2]
                task.wait(math.random(25, 100) / 1000)
                Background.BackgroundColor3 = Color3.new(0, 0, 0)
                task.wait(math.random(25, 100) / 1000)
            end
        end)
    end

    if config.Shake then
        task.spawn(function()
            local origin = Face.Position
            while JumpscareGui.Parent do
                Face.Position = origin + UDim2.new(0, math.random(-10, 10), 0, math.random(-10, 10))
                Face.Rotation = math.random(-5, 5)
                task.wait()
            end
        end)
    end

    if typeof(config.Sound2) == "table" then
        sound2 = playSound(config.Sound2[1], config.Sound2[2])
    elseif config.GitHubSound2 then
        sound2 = CustomGitSound(config.GitHubSound2, 2, "ScareSound")
    end

    Face.Image = image2
    Face.Size = UDim2.new(0, 750, 0, 750)

    TS:Create(Face, TweenInfo.new(0.75), { 
        Size = UDim2.new(0, 2000, 0, 2000), 
        ImageTransparency = 0.5 
    }):Play()
    
    task.wait(0.75)
    JumpscareGui:Destroy()

    if sound1 then sound1:Stop() end
    if sound2 then sound2:Stop() end
end
