-- VIRAAT V5 - CLASSIC WORKING VERSION
‎local Players, TextChatService, UserInputService = game:GetService("Players"), game:GetService("TextChatService"), game:GetService("UserInputService")
‎local player, OWNER_NAME = Players.LocalPlayer, "VIRAAT SINGH"
‎local playerGui = player:WaitForChild("PlayerGui")
‎if playerGui:FindFirstChild("VIRAAT V5") then playerGui["VIRAAT V5"]:Destroy() end
‎
‎local screenGui = Instance.new("ScreenGui")
‎screenGui.Name, screenGui.ResetOnSpawn, screenGui.DisplayOrder = "VIRAAT V5", false, 999
‎screenGui.Parent = playerGui
‎
‎local frame = Instance.new("Frame")
‎frame.Size, frame.Position = UDim2.new(0, 350, 0, 350), UDim2.new(0.5, -175, 0.5, -175)
‎frame.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
‎frame.BorderSizePixel = 2
‎frame.BorderColor3 = Color3.fromRGB(180, 20, 20)
‎frame.Active, frame.Draggable = true, true
‎frame.Parent = screenGui
‎
‎local corner = Instance.new("UICorner")
‎corner.CornerRadius = UDim.new(0, 12)
‎corner.Parent = frame
‎
‎local title = Instance.new("TextLabel")
‎title.Size = UDim2.new(1, 0, 0, 35)
‎title.BackgroundTransparency = 1
‎title.Text = "VIRAAT V5"
‎title.TextColor3 = Color3.fromRGB(255, 255, 255)
‎title.Font = Enum.Font.GothamBlack
‎title.TextSize = 24
‎title.Parent = frame
‎
‎task.spawn(function() 
‎    while task.wait(0.1) and title.Parent do 
‎        title.TextColor3 = Color3.fromHSV(tick() % 5 / 5, 0.8, 1) 
‎    end 
‎end)
‎
‎local textBox = Instance.new("TextBox")
‎textBox.Size = UDim2.new(1, -30, 0, 40)
‎textBox.Position = UDim2.new(0, 15, 0, 45)
‎textBox.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
‎textBox.PlaceholderText = "ENTER PUSSY NAME"
‎textBox.Text = ""
‎textBox.TextColor3 = Color3.new(1, 1, 1)
‎textBox.Font = Enum.Font.GothamSemibold
‎textBox.TextSize = 17
‎textBox.ClearTextOnFocus = false
‎textBox.Parent = frame
‎
‎local textBoxCorner = Instance.new("UICorner")
‎textBoxCorner.CornerRadius = UDim.new(0, 10)
‎textBoxCorner.Parent = textBox
‎
‎local patternLabel = Instance.new("TextLabel")
‎patternLabel.Size = UDim2.new(1, -30, 0, 25)
‎patternLabel.Position = UDim2.new(0, 15, 0, 90)
‎patternLabel.BackgroundTransparency = 1
‎patternLabel.Text = "PATTERN:"
‎patternLabel.TextColor3 = Color3.new(1, 1, 1)
‎patternLabel.Font = Enum.Font.GothamBold
‎patternLabel.TextSize = 14
‎patternLabel.TextXAlignment = Enum.TextXAlignment.Left
‎patternLabel.Parent = frame
‎
‎local currentPattern = "@@"
‎local patternButtons = {}
‎local patternData = {
‎    {text="--", pattern="-_"},
‎    {text="###", pattern="##"},
‎    {text="__", pattern="_"},
‎    {text="@@@@", pattern="@@", default=true},
‎    {text="$$$", pattern="$$"},
‎    {text="!!!", pattern="!!"},
‎    {text="???", pattern="??"},
‎    {text="3_3_3", pattern="3_3"},
‎    {text="✓✓✓✓", pattern="✓✓"},
‎    {text="**", pattern="~*"},
‎    {text="+-+-", pattern="+-"},
‎    {text="8_8_", pattern="8_"},
‎    {text="0_0_", pattern="0_"},
‎    {text="#-#-", pattern="#-"},
‎    {text="@@", pattern="@_"},
‎    {text="()()", pattern="()"},
‎    {text="&-&-", pattern="&-"},
‎    {text="==", pattern="="},
‎    {text="__", pattern="*_"},
‎    {text="=-=", pattern="=-"}
‎}
‎
‎for i, data in ipairs(patternData) do
‎    local row = math.floor((i-1)/5)
‎    local col = (i-1) % 5
‎    
‎    local btn = Instance.new("TextButton")
‎    btn.Size = UDim2.new(0, 60, 0, 25)
‎    btn.Position = UDim2.new(0, 15 + col*65, 0, 115 + row*30)
‎    btn.BackgroundColor3 = data.default and Color3.fromRGB(200, 30, 30) or Color3.fromRGB(70, 70, 80)
‎    btn.Text = data.text
‎    btn.TextColor3 = Color3.new(1, 1, 1)
‎    btn.Font = Enum.Font.GothamBold
‎    btn.TextSize = 14
‎    btn.Parent = frame
‎    
‎    local btnCorner = Instance.new("UICorner")
‎    btnCorner.CornerRadius = UDim.new(0, 6)
‎    btnCorner.Parent = btn
‎    
‎    btn.MouseButton1Click:Connect(function()
‎        currentPattern = data.pattern
‎        for _, b in ipairs(patternButtons) do
‎            b.BackgroundColor3 = Color3.fromRGB(70, 70, 80)
‎        end
‎        btn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
‎    end)
‎    
‎    patternButtons[i] = btn
‎end
‎
‎local startBtn = Instance.new("TextButton")
‎startBtn.Size = UDim2.new(0, 150, 0, 35)
‎startBtn.Position = UDim2.new(0, 15, 1, -50)
‎startBtn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
‎startBtn.Text = "START"
‎startBtn.TextColor3 = Color3.new(1, 1, 1)
‎startBtn.Font = Enum.Font.GothamBold
‎startBtn.TextSize = 18
‎startBtn.Parent = frame
‎
‎local startCorner = Instance.new("UICorner")
‎startCorner.CornerRadius = UDim.new(0, 10)
‎startCorner.Parent = startBtn
‎
‎local stopBtn = Instance.new("TextButton")
‎stopBtn.Size = UDim2.new(0, 150, 0, 35)
‎stopBtn.Position = UDim2.new(1, -165, 1, -50)
‎stopBtn.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
‎stopBtn.Text = "STOP"
‎stopBtn.TextColor3 = Color3.new(1, 1, 1)
‎stopBtn.Font = Enum.Font.GothamBold
‎stopBtn.TextSize = 18
‎stopBtn.Parent = frame
‎
‎local stopCorner = Instance.new("UICorner")
‎stopCorner.CornerRadius = UDim.new(0, 10)
‎stopCorner.Parent = stopBtn
‎
‎local closeBtn = Instance.new("TextButton")
‎closeBtn.Size = UDim2.new(0, 30, 0, 30)
‎closeBtn.Position = UDim2.new(1, -40, 0, 8)
‎closeBtn.BackgroundColor3 = Color3.fromRGB(220, 0, 0)
‎closeBtn.Text = "X"
‎closeBtn.TextColor3 = Color3.new(1, 1, 1)
‎closeBtn.Font = Enum.Font.GothamBold
‎closeBtn.TextSize = 20
‎closeBtn.Parent = frame
‎
‎local closeCorner = Instance.new("UICorner")
‎closeCorner.CornerRadius = UDim.new(0, 8)
‎closeCorner.Parent = closeBtn
‎
‎closeBtn.MouseButton1Click:Connect(function()
‎    frame.Visible = false
‎end)
‎
‎UserInputService.InputBegan:Connect(function(input, gp)
‎    if not gp and input.KeyCode == Enum.KeyCode.Insert then
‎        frame.Visible = not frame.Visible
‎    end
‎end)
‎
‎local warningLabel = Instance.new("TextLabel")
‎warningLabel.Size = UDim2.new(1, -20, 0, 50)
‎warningLabel.Position = UDim2.new(0, 10, 0.5, 60)
‎warningLabel.BackgroundTransparency = 1
‎warningLabel.Text = ""
‎warningLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
‎warningLabel.Font = Enum.Font.GothamBold
‎warningLabel.TextSize = 20
‎warningLabel.TextWrapped = true
‎warningLabel.Visible = false
‎warningLabel.Parent = frame
‎
‎local function showWarning()
‎    warningLabel.Text = "DONT TRY TO WRITE YOUR FATHER NAME"
‎    warningLabel.Visible = true
‎    task.delay(4, function()
‎        warningLabel.Visible = false
‎    end)
‎end
‎
‎textBox.FocusLost:Connect(function()
‎    local text = textBox.Text:upper()
‎    local cleaned = string.lower(text:gsub("[%s%*%-%_%^%!@#%$%%&%(%)%.%,%?]", ""):gsub("0","o"):gsub("1","i"):gsub("3","e"):gsub("4","a"):gsub("5","s"):gsub("7","t"):gsub("@","a"):gsub("!","i"))
‎    
‎    if cleaned:find("viraat") or cleaned:find("mafia") then
‎        textBox.Text = ""
‎        showWarning()
‎    end
‎end)
‎
‎local IS_LOCKED = false
‎local IS_MUTED = false
‎local muteTask = nil
‎local isSpamming = false
‎local spamTask = nil
‎
‎local function isForbiddenName(name)
‎    if name == "" then return false end
‎    local cleaned = string.lower(name:gsub("[%s%*%-%_%^%!@#%$%%&%(%)%.%,%?]", ""):gsub("0","o"):gsub("1","i"):gsub("3","e"):gsub("4","a"):gsub("5","s"):gsub("7","t"):gsub("@","a"):gsub("!","i"))
‎    return cleaned:find("mafia") or cleaned:find("viraat")
‎end
‎
‎local function getPatternWithName(name, tag)
‎    local suffix = name .. " TMKX MAI " .. tag
‎    local available = 200 - #suffix
‎    local repeats = math.max(0, math.floor(available / #currentPattern))
‎    return string.rep(currentPattern, repeats) .. suffix
‎end
‎
‎local function getCreditPattern()
‎    local suffix = "made by VIRAAT PAPA~👾"
‎    local available = 200 - #suffix
‎    local repeats = math.max(0, math.floor(available / #currentPattern))
‎    return string.rep(currentPattern, repeats) .. suffix
‎end
‎
‎local function sendChatMessage(msg)
‎    if IS_MUTED or #msg == 0 then return end
‎    if #msg > 200 then msg = msg:sub(1, 200) end
‎    local success, channel = pcall(function() 
‎        return TextChatService.TextChannels:WaitForChild("RBXGeneral", 5) 
‎    end)
‎    if success and channel then 
‎        pcall(function() channel:SendAsync(msg) end) 
‎    end
‎end
‎
‎local scientificConcepts = {
‎    "GRAVITY","QUANTUM","ENTROPY","EVOLUTION","DNA","NEURON","PHOTOSYNTHESIS","BLACK HOLE",
‎    "RELATIVITY","OXIDATION","FUSION","FISSION","GENETICS","MITOCHONDRIA","CELL","ATOM",
‎    "MOLECULE","PROTON","NEUTRON","ELECTRON","PHOTON","WAVE FUNCTION","BIG BANG","DARK MATTER",
‎    "DARK ENERGY","SUPERNOVA","NEUTRON STAR","QUASAR","HYPERSONIC","THERMODYNAMICS","DOOR",
‎    "HONEY","TOY","AIR","BAG","AIR CONDITIONER","KADDA","REHMAN DAIKAT","ALLAH","PAKISTAN",
‎    "REMOTE","TABLE","TV","CAR","TYRE","SHOES","WIFI","CHASHMA","EARPHONE","BALLS OF STEEL",
‎    "DIO","SUZUKI ACCESS 125","PERFUME","SCREEN","PANIPURI","PILLOW","FAN","BAR","HOSTEL",
‎    "THHUK","BMW-S1000RR"," REDMI","XIAOMI","POTTY","BLOOD","TEETH","TISSUE","BOOKS","WOWWW",
‎    "BILLI","VEGETA","CRAZE","SPICES","MASALA","HONDA","DHURANDAR","VACCUM","GRIPER KI BIWI",
‎    "PEN","INK","VWS","TATTI","LAITRING","UNGLI","HEHEHE","BHAR BHAR DAPABIM","TUNG TUNG SAHUR",
‎    "EGG","MOUNTAIN","CHHADI","LIPSTICK"
‎}
‎
‎local function updateUI()
‎    if IS_LOCKED then
‎        stopBtn.Text = "LOCKED"
‎        stopBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
‎    else
‎        stopBtn.Text = "STOP"
‎        stopBtn.BackgroundColor3 = Color3.fromRGB(220, 40, 40)
‎    end
‎    
‎    if isSpamming then
‎        startBtn.Text = "RUNNING"
‎        startBtn.BackgroundColor3 = Color3.fromRGB(255, 140, 0)
‎    else
‎        startBtn.Text = "START"
‎        startBtn.BackgroundColor3 = Color3.fromRGB(200, 30, 30)
‎    end
‎end
‎
‎local function startSpam(name)
‎    if isSpamming or isForbiddenName(name) or IS_MUTED then return end
‎    isSpamming = true
‎    textBox.Text = name
‎    updateUI()
‎    
‎    spamTask = task.spawn(function()
‎        -- FIRST: Send "made by" message
‎        sendChatMessage(getCreditPattern())
‎        task.wait(2)
‎        
‎        local i = 1
‎        local count = 0
‎        while isSpamming and not IS_MUTED do
‎            count = count + 1
‎            local tag = scientificConcepts[i]
‎            sendChatMessage(getPatternWithName(name, tag))
‎            task.wait(2)
‎            i = (i % #scientificConcepts) + 1
‎            if count >= math.random(8,12) then
‎                task.wait(0.5)
‎                sendChatMessage(getCreditPattern())
‎                task.wait(2)
‎                count = 0
‎            end
‎        end
‎        if IS_MUTED then 
‎            stopSpam() 
‎        end
‎    end)
‎end
‎
‎local function stopSpam()
‎    isSpamming = false
‎    if spamTask then 
‎        task.cancel(spamTask) 
‎        spamTask = nil
‎    end
‎    updateUI()
‎end
‎
‎startBtn.MouseButton1Click:Connect(function()
‎    if IS_LOCKED or IS_MUTED then return end
‎    local name = textBox.Text:match("^%s*(.-)%s*$")
‎    if name == "" then return end
‎    if isForbiddenName(name) then 
‎        showWarning() 
‎        return 
‎    end
‎    startSpam(name)
‎end)
‎
‎stopBtn.MouseButton1Click:Connect(function()
‎    if IS_LOCKED then return end
‎    stopSpam()
‎end)
‎
‎task.spawn(function()
‎    local success, channel = pcall(function() 
‎        return TextChatService.TextChannels:WaitForChild("RBXGeneral", 15) 
‎    end)
‎    if not success or not channel then return end
‎    
‎    local copycatTarget = nil
‎    
‎    channel.MessageReceived:Connect(function(msg)
‎        if not msg.TextSource then return end
‎        local sender = Players:GetPlayerByUserId(msg.TextSource.UserId)
‎        if not sender then return end
‎        
‎        if copycatTarget and sender.Name == copycatTarget then
‎            sendChatMessage(msg.Text)
‎        end
‎        
‎        if sender.Name ~= OWNER_NAME then return end
‎        
‎        local text = msg.Text
‎        local low = text:lower()
‎        
‎        if low == "!stop" then
‎            IS_LOCKED = false
‎            copycatTarget = nil
‎            stopSpam()
‎            
‎        elseif low:sub(1,6) == "!spam " then
‎            local target = text:sub(7):match("^%s*(.-)%s*$")
‎            if target and target ~= "" and not isForbiddenName(target) then
‎                IS_LOCKED = true
‎                stopSpam()
‎                startSpam(target:upper())
‎            end
‎            
‎        elseif low:sub(1,5) == "!say " then
‎            local message = text:sub(6):match("^%s*(.-)%s*$")
‎            if message and message ~= "" then 
‎                sendChatMessage(message) 
‎            end
‎            
‎        elseif low:sub(1,9) == "!copycat " then
‎            copycatTarget = text:sub(10):match("^%s*(.-)%s*$") or nil
‎            
‎        elseif low == "!uncopycat" then
‎            copycatTarget = nil
‎            
‎        elseif low:sub(1,6) == "!kick " then
‎            local targetName = text:sub(7):match("^%s*(.-)%s*$")
‎            if targetName and string.lower(player.Name) == string.lower(targetName) then
‎                player:Kick("\nKicked by Griper0_0\nDont come back loser")
‎            end
‎            
‎        elseif low:sub(1,6) == "!mute " then
‎            if string.lower(player.Name) == string.lower(OWNER_NAME) then return end
‎            
‎            local rest = text:sub(7)
‎            local targetName = rest:match("^(%S+)")
‎            if not targetName or string.lower(player.Name) ~= string.lower(targetName) then return end
‎            
‎            local timePart = rest:match("^%S+%s+(.+)$")
‎            local duration = nil
‎            
‎            if timePart then
‎                local num = timePart:match("^(%d+)")
‎                local unit = timePart:match("%s*(%a+)%s*$")
‎                if num and unit then
‎                    num = tonumber(num)
‎                    if unit:find("minute") then
‎                        duration = num * 60
‎                    elseif unit:find("hour") then
‎                        duration = num * 3600
‎                    end
‎                end
‎            end
‎            
‎            IS_MUTED = true
‎            stopSpam()
‎            if muteTask then task.cancel(muteTask) end
‎            
‎            if duration then
‎                muteTask = task.delay(duration, function()
‎                    IS_MUTED = false
‎                    muteTask = nil
‎                end)
‎            end
‎            
‎        elseif low == "!unmute" then
‎            IS_MUTED = false
‎            if muteTask then task.cancel(muteTask) end
‎            muteTask = nil
‎            
‎        elseif low:sub(1,6) == "!kill " then
‎            local target = text:sub(7):match("^%s*(.-)%s*$")
‎            if target and target ~= "" then
‎                local kills = {
‎                    target.." DIED FROM L",
‎                    target.." GOT KILLED BY VIRAAT",
‎                    target.." IS DEAD LOL",
‎                    target.." RIP BOZO",
‎                    target.." DIED HAHA",
‎                    "GG "..target.." YOU DIED"
‎                }
‎                for _, m in ipairs(kills) do
‎                    sendChatMessage(m)
‎                    task.wait(2)
‎                end
‎            end
‎        end
‎    end)
‎end)
‎
‎updateUI()
‎
‎print("VIRAAT V5 - Classic Working Version | Ready")
‎print("Press INSERT to toggle GUI")
‎print("20 patterns available")
‎
