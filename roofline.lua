local RS, UIS, PPS, VU, TS, HS, Plrs, Lgt = game:GetService("RunService"), game:GetService("UserInputService"), game:GetService("ProximityPromptService"), game:GetService("VirtualUser"), game:GetService("TweenService"), game:GetService("HttpService"), game:GetService("Players"), game:GetService("Lighting")
local lp, cam, mouse, cg = Plrs.LocalPlayer, workspace.CurrentCamera, Plrs.LocalPlayer:GetMouse(), game:GetService("CoreGui")
if cg:FindFirstChild("ApexHub") then cg.ApexHub:Destroy() end

local cfgFile = "ApexHub_RoofLine.json"
local st = {noclip=false, fly=false, inst=false, afk=false, esp=false, god=false, infJ=false, ctp=false, fb=false, reach=false, min=false, fSpd=60, wSpd=0, jPwr=50, savedCF=nil, thIdx=1}
local binds = {nc=Enum.KeyCode.N, fl=Enum.KeyCode.F, ij=nil, ctp=nil, inst=nil, esp=nil, save=nil, load=nil, min=Enum.KeyCode.G}
local bindBtns, listeningBind = {}, nil

if isfile and readfile and isfile(cfgFile) then
    pcall(function()
        local d = HS:JSONDecode(readfile(cfgFile))
        if d.st then for k,v in pairs(d.st) do if k ~= "fly" and k ~= "noclip" and k ~= "min" then st[k] = v end end end
        if d.binds then for k,v in pairs(d.binds) do binds[k] = (v ~= "None" and Enum.KeyCode[v]) or nil end end
    end)
end

local function saveConfig()
    if not writefile then return end
    pcall(function()
        local bSave, sSave = {}, {}
        for k,v in pairs(binds) do bSave[k] = v and v.Name or "None" end
        for k,v in pairs(st) do if k ~= "savedCF" and k ~= "fly" and k ~= "noclip" and k ~= "min" then sSave[k] = v end end
        writefile(cfgFile, HS:JSONEncode({st=sSave, binds=bSave}))
    end)
end

local themes = {
    {name="Неон", bg=Color3.fromRGB(16,17,22), top=Color3.fromRGB(22,25,35), btn=Color3.fromRGB(25,27,36), txt=Color3.fromRGB(235,240,255), acc=Color3.fromRGB(65,130,245)},
    {name="Красный", bg=Color3.fromRGB(20,14,16), top=Color3.fromRGB(32,18,22), btn=Color3.fromRGB(30,20,24), txt=Color3.fromRGB(255,235,240), acc=Color3.fromRGB(235,55,80)},
    {name="Изумруд", bg=Color3.fromRGB(14,20,18), top=Color3.fromRGB(18,30,26), btn=Color3.fromRGB(20,30,27), txt=Color3.fromRGB(230,255,245), acc=Color3.fromRGB(45,205,135)},
    {name="Светлая", bg=Color3.fromRGB(235,238,245), top=Color3.fromRGB(220,225,235), btn=Color3.fromRGB(245,247,252), txt=Color3.fromRGB(25,28,38), acc=Color3.fromRGB(55,115,235)}
}

local function rnd(o, r) local c = Instance.new("UICorner", o); c.CornerRadius = UDim.new(0, r or 10) end
local function strk(o, col, th) local s = Instance.new("UIStroke", o); s.Color = col; s.Thickness = th or 1.5; s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; return s end
local curTh = themes[st.thIdx] or themes[1]
local sg = Instance.new("ScreenGui", cg); sg.Name = "ApexHub"; sg.ResetOnSpawn = false
local fr = Instance.new("Frame", sg); fr.Size = UDim2.new(0,390,0,530); fr.Position = UDim2.new(0,30,0.15,0); fr.BackgroundColor3 = curTh.bg; fr.ClipsDescendants = true; fr.Active = true; fr.Draggable = true
rnd(fr, 14); local mainStrk = strk(fr, curTh.acc, 2)

local top = Instance.new("Frame", fr); top.Size = UDim2.new(1,0,0,46); top.BackgroundColor3 = curTh.top; top.BorderSizePixel = 0; rnd(top, 14)
local tl = Instance.new("TextLabel", top); tl.Size = UDim2.new(1,-50,1,0); tl.Position = UDim2.new(0,16,0,0); tl.BackgroundTransparency = 1; tl.TextColor3 = curTh.txt; tl.Font = Enum.Font.GothamBold; tl.TextSize = 16; tl.Text = "▲ APEX HUB v3.2"; tl.TextXAlignment = Enum.TextXAlignment.Left
local mb = Instance.new("TextButton", top); mb.Size = UDim2.new(0,32,0,32); mb.Position = UDim2.new(1,-39,0,7); mb.BackgroundColor3 = curTh.btn; mb.TextColor3 = curTh.txt; mb.Font = Enum.Font.GothamBold; mb.TextSize = 18; mb.Text = "–"; rnd(mb, 8)

local gSearch = Instance.new("TextBox", fr); gSearch.Size = UDim2.new(1,-24,0,36); gSearch.Position = UDim2.new(0,12,0,54); gSearch.BackgroundColor3 = curTh.btn; gSearch.TextColor3 = curTh.txt; gSearch.PlaceholderText = "Поиск функции или игрока..."; gSearch.PlaceholderColor3 = Color3.fromRGB(130,135,155); gSearch.Font = Enum.Font.GothamSemibold; gSearch.TextSize = 14; gSearch.Text = ""; rnd(gSearch, 9); strk(gSearch, Color3.fromRGB(55,62,82), 1.2)

local tabBar = Instance.new("Frame", fr); tabBar.Size = UDim2.new(1,-24,0,36); tabBar.Position = UDim2.new(0,12,0,98); tabBar.BackgroundColor3 = curTh.top; rnd(tabBar, 9)
local pages, tabBtns, curTab = {}, {}, 1
local function mkTab(name, idx)
    local p = Instance.new("Frame", fr); p.Size = UDim2.new(1,0,1,-142); p.Position = UDim2.new(0,0,0,142); p.BackgroundTransparency = 1; p.Visible = (idx == 1); pages[idx] = p
    local b = Instance.new("TextButton", tabBar); b.Size = UDim2.new(0.25,-5,1,-6); b.Position = UDim2.new((idx-1)*0.25,2.5,0,3); b.BackgroundColor3 = idx==1 and curTh.acc or curTh.top; b.TextColor3 = idx==1 and Color3.new(1,1,1) or Color3.fromRGB(150,160,180); b.Font = Enum.Font.GothamBold; b.TextSize = 12; b.Text = name; rnd(b, 7); tabBtns[idx] = b
    b.MouseButton1Click:Connect(function()
        curTab = idx; gSearch.Text = ""; local th = themes[st.thIdx]
        for i,pg in ipairs(pages) do pg.Visible = (i==idx); tabBtns[i].BackgroundColor3 = (i==idx) and th.acc or th.top; tabBtns[i].TextColor3 = (i==idx) and Color3.new(1,1,1) or Color3.fromRGB(150,160,180) end
    end)
    return p
end

local pMove, pWorld, pPlr, pBinds = mkTab("Движение", 1), mkTab("Мир", 2), mkTab("Игроки", 3), mkTab("Бинды", 4)
local pSearch = Instance.new("ScrollingFrame", fr); pSearch.Size = UDim2.new(1,0,1,-100); pSearch.Position = UDim2.new(0,0,0,98); pSearch.BackgroundTransparency = 1; pSearch.ScrollBarThickness = 4; pSearch.Visible = false
local themedBtns, themedInputs, allItems = {}, {}, {}
local function regSearch(title, actionFn) table.insert(allItems, {name=title, fn=actionFn}) end

local function mkToggle(parent, t, y, acc, initVal)
    local b = Instance.new("TextButton", parent); b.Size = UDim2.new(1,-24,0,40); b.Position = UDim2.new(0,12,0,y); b.BackgroundColor3 = curTh.btn; b.TextColor3 = curTh.txt; b.Font = Enum.Font.GothamSemibold; b.TextSize = 14; b.Text = "    "..t; b.TextXAlignment = Enum.TextXAlignment.Left; rnd(b, 10)
    local s = strk(b, initVal and acc or Color3.fromRGB(48,54,70), 1.2)
    local dot = Instance.new("Frame", b); dot.Size = UDim2.new(0,13,0,13); dot.Position = UDim2.new(1,-26,0.5,-6.5); dot.BackgroundColor3 = initVal and acc or Color3.fromRGB(70,76,95); rnd(dot, 12)
    local state = initVal or false; table.insert(themedBtns, {btn=b, strk=s, getState=function() return state end, acc=acc})
    return function(on)
        state = on; local th = themes[st.thIdx]
        TS:Create(b, TweenInfo.new(0.15), {BackgroundColor3 = th.btn, TextColor3 = th.txt}):Play()
        TS:Create(dot, TweenInfo.new(0.15), {BackgroundColor3 = on and acc or Color3.fromRGB(70,76,95)}):Play(); s.Color = on and acc or Color3.fromRGB(48,54,70)
    end, b
end

local function mkInput(parent, t, d, y)
    local row = Instance.new("Frame", parent); row.Size = UDim2.new(1,-24,0,40); row.Position = UDim2.new(0,12,0,y); row.BackgroundColor3 = curTh.btn; rnd(row, 10); strk(row, Color3.fromRGB(48,54,70), 1.2)
    local l = Instance.new("TextLabel", row); l.Size = UDim2.new(0,220,1,0); l.Position = UDim2.new(0,14,0,0); l.BackgroundTransparency = 1; l.TextColor3 = curTh.txt; l.Font = Enum.Font.GothamSemibold; l.TextSize = 14; l.Text = t; l.TextXAlignment = Enum.TextXAlignment.Left
    local x = Instance.new("TextBox", row); x.Size = UDim2.new(0,85,0,26); x.Position = UDim2.new(1,-95,0.5,-13); x.BackgroundColor3 = curTh.bg; x.TextColor3 = Color3.fromRGB(70,225,145); x.Font = Enum.Font.GothamBold; x.TextSize = 14; x.Text = tostring(d); x.ClearTextOnFocus = false; rnd(x, 7); strk(x, Color3.fromRGB(60,68,90), 1.2)
    table.insert(themedInputs, {row=row, lbl=l, box=x}); return x
end

local setNc, bNc = mkToggle(pMove, "NoClip (Сквозь стены)", 4, Color3.fromRGB(65,215,125), false)
local setFl, bFl = mkToggle(pMove, "Полёт (Fly)", 50, Color3.fromRGB(70,165,255), false)
local setIj, bIj = mkToggle(pMove, "Бесконечный прыжок", 96, Color3.fromRGB(75,210,200), st.infJ)
local setCtp, bCtp = mkToggle(pMove, "Click TP (Ctrl + ЛКМ)", 142, Color3.fromRGB(115,140,255), st.ctp)
local boxSpd, boxFly, boxJmp = mkInput(pMove, "Ускорение бега:", st.wSpd, 188), mkInput(pMove, "Скорость полёта:", st.fSpd, 234), mkInput(pMove, "Высота прыжка:", st.jPwr, 280)

local setIn, bIn = mkToggle(pWorld, "Мгновенное [E]", 4, Color3.fromRGB(245,165,65), st.inst)
local setRch, bRch = mkToggle(pWorld, "Дальность [E] (Reach)", 48, Color3.fromRGB(255,130,85), st.reach)
local setEs, bEs = mkToggle(pWorld, "ESP (Лут и Игроки)", 92, Color3.fromRGB(250,215,75), st.esp)
local setFb, bFb = mkToggle(pWorld, "Ночное зрение (FullBright)", 136, Color3.fromRGB(110,190,255), st.fb)
local setGd, bGd = mkToggle(pWorld, "Стамина и Анти-урон", 180, Color3.fromRGB(240,80,105), st.god)
local setAf, bAf = mkToggle(pWorld, "Анти-АФК защита", 224, Color3.fromRGB(175,110,250), st.afk)

local bSave = Instance.new("TextButton", pWorld); bSave.Size = UDim2.new(0.48,-12,0,34); bSave.Position = UDim2.new(0,12,0,270); bSave.BackgroundColor3 = Color3.fromRGB(35,135,95); bSave.TextColor3 = Color3.new(1,1,1); bSave.Font = Enum.Font.GothamBold; bSave.TextSize = 12; bSave.Text = "Сохр. точку"; rnd(bSave, 8)
local bLoad = Instance.new("TextButton", pWorld); bLoad.Size = UDim2.new(0.48,-12,0,34); bLoad.Position = UDim2.new(0.52,0,0,270); bLoad.BackgroundColor3 = Color3.fromRGB(45,115,215); bLoad.TextColor3 = Color3.new(1,1,1); bLoad.Font = Enum.Font.GothamBold; bLoad.TextSize = 12; bLoad.Text = "Вернуться на точку"; rnd(bLoad, 8)
local bTheme = Instance.new("TextButton", pWorld); bTheme.Size = UDim2.new(0.48,-12,0,34); bTheme.Position = UDim2.new(0,12,0,310); bTheme.BackgroundColor3 = curTh.acc; bTheme.TextColor3 = Color3.new(1,1,1); bTheme.Font = Enum.Font.GothamBold; bTheme.TextSize = 12; bTheme.Text = "Тема: " .. curTh.name; rnd(bTheme, 8)
local bCfg = Instance.new("TextButton", pWorld); bCfg.Size = UDim2.new(0.48,-12,0,34); bCfg.Position = UDim2.new(0.52,0,0,310); bCfg.BackgroundColor3 = Color3.fromRGB(65,75,95); bCfg.TextColor3 = Color3.new(1,1,1); bCfg.Font = Enum.Font.GothamBold; bCfg.TextSize = 12; bCfg.Text = "Сохр. конфиг"; rnd(bCfg, 8)

local searchBox = Instance.new("TextBox", pPlr); searchBox.Size = UDim2.new(1,-24,0,38); searchBox.Position = UDim2.new(0,12,0,4); searchBox.BackgroundColor3 = curTh.btn; searchBox.TextColor3 = curTh.txt; searchBox.PlaceholderText = "Поиск игрока по нику..."; searchBox.PlaceholderColor3 = Color3.fromRGB(130,135,155); searchBox.Font = Enum.Font.GothamSemibold; searchBox.TextSize = 13; searchBox.Text = ""; rnd(searchBox, 9); strk(searchBox, Color3.fromRGB(55,62,82), 1.2)
local plrScroll = Instance.new("ScrollingFrame", pPlr); plrScroll.Size = UDim2.new(1,-24,1,-52); plrScroll.Position = UDim2.new(0,12,0,50); plrScroll.BackgroundTransparency = 1; plrScroll.ScrollBarThickness = 4; plrScroll.CanvasSize = UDim2.new(0,0,0,0)
local bindScroll = Instance.new("ScrollingFrame", pBinds); bindScroll.Size = UDim2.new(1,-24,1,-10); bindScroll.Position = UDim2.new(0,12,0,4); bindScroll.BackgroundTransparency = 1; bindScroll.ScrollBarThickness = 4
local bindRows = {
    {id="nc", name="NoClip (Сквозь стены)"}, {id="fl", name="Полёт (Fly)"}, {id="ij", name="Бесконечный прыжок"},
    {id="ctp", name="Click TP (Ctrl + ЛКМ)"}, {id="inst", name="Мгновенное [E]"}, {id="esp", name="ESP (Лут и Игроки)"},
    {id="save", name="Сохранить точку"}, {id="load", name="Вернуться на точку"}, {id="min", name="Скрыть / Показать меню"}
}
for i,info in ipairs(bindRows) do
    local y = (i-1)*42
    local row = Instance.new("Frame", bindScroll); row.Size = UDim2.new(1,-8,0,36); row.Position = UDim2.new(0,0,0,y); row.BackgroundColor3 = curTh.btn; rnd(row, 8); strk(row, Color3.fromRGB(48,54,70), 1)
    local l = Instance.new("TextLabel", row); l.Size = UDim2.new(1,-105,1,0); l.Position = UDim2.new(0,12,0,0); l.BackgroundTransparency = 1; l.TextColor3 = curTh.txt; l.Font = Enum.Font.GothamSemibold; l.TextSize = 13; l.Text = info.name; l.TextXAlignment = Enum.TextXAlignment.Left
    local b = Instance.new("TextButton", row); b.Size = UDim2.new(0,88,0,26); b.Position = UDim2.new(1,-94,0.5,-13); b.BackgroundColor3 = curTh.bg; b.TextColor3 = curTh.acc; b.Font = Enum.Font.GothamBold; b.TextSize = 12; b.Text = binds[info.id] and binds[info.id].Name or "Нет"; rnd(b, 6); strk(b, Color3.fromRGB(60,68,90), 1)
    bindBtns[info.id] = {btn=b, row=row, lbl=l}
    b.MouseButton1Click:Connect(function() listeningBind = info.id; b.Text = "Нажми..." end)
end
bindScroll.CanvasSize = UDim2.new(0,0,0,#bindRows*42)

local function notify(msg)
    local th = themes[st.thIdx]; local n = Instance.new("Frame", sg); n.Size = UDim2.new(0,260,0,48); n.Position = UDim2.new(1,10,1,-65); n.BackgroundColor3 = th.top; rnd(n, 11); strk(n, th.acc, 1.8)
    local l = Instance.new("TextLabel", n); l.Size = UDim2.new(1,-20,1,0); l.Position = UDim2.new(0,10,0,0); l.BackgroundTransparency = 1; l.TextColor3 = th.txt; l.Font = Enum.Font.GothamBold; l.TextSize = 13; l.Text = "▲ "..msg; l.TextXAlignment = Enum.TextXAlignment.Left
    TS:Create(n, TweenInfo.new(0.3, Enum.EasingStyle.Back), {Position = UDim2.new(1,-275,1,-65)}):Play()
    task.delay(3, function() TS:Create(n, TweenInfo.new(0.3), {Position = UDim2.new(1,10,1,-65)}):Play(); task.wait(0.35); n:Destroy() end)
end

local function applyTheme()
    local th = themes[st.thIdx]; fr.BackgroundColor3 = th.bg; mainStrk.Color = th.acc; top.BackgroundColor3 = th.top; tl.TextColor3 = th.txt
    mb.BackgroundColor3 = th.btn; mb.TextColor3 = th.txt; gSearch.BackgroundColor3 = th.btn; gSearch.TextColor3 = th.txt
    tabBar.BackgroundColor3 = th.top; searchBox.BackgroundColor3 = th.btn; searchBox.TextColor3 = th.txt; bTheme.BackgroundColor3 = th.acc; bTheme.Text = "Тема: " .. th.name
    for i,tb in ipairs(tabBtns) do tb.BackgroundColor3 = (i==curTab) and th.acc or th.top; tb.TextColor3 = (i==curTab) and Color3.new(1,1,1) or Color3.fromRGB(150,160,180) end
    for _,item in ipairs(themedBtns) do item.btn.BackgroundColor3 = th.btn; item.btn.TextColor3 = th.txt; item.strk.Color = item.getState() and item.acc or Color3.fromRGB(48,54,70) end
    for _,inp in ipairs(themedInputs) do inp.row.BackgroundColor3 = th.btn; inp.lbl.TextColor3 = th.txt; inp.box.BackgroundColor3 = th.bg end
    for _,bb in pairs(bindBtns) do bb.row.BackgroundColor3 = th.btn; bb.lbl.TextColor3 = th.txt; bb.btn.BackgroundColor3 = th.bg; bb.btn.TextColor3 = th.acc end
    saveConfig(); notify("Тема: " .. th.name)
end
bTheme.MouseButton1Click:Connect(function() st.thIdx = (st.thIdx % #themes) + 1; applyTheme() end)
bCfg.MouseButton1Click:Connect(function() saveConfig(); notify("Конфиг сохранён!") end)

local function refreshPlayers()
    for _,c in ipairs(plrScroll:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
    local q = string.lower(searchBox.Text); local y = 0; local th = themes[st.thIdx]
    for _,p in ipairs(Plrs:GetPlayers()) do
        if p ~= lp and (q == "" or string.find(string.lower(p.Name), q) or string.find(string.lower(p.DisplayName), q)) then
            local b = Instance.new("TextButton", plrScroll); b.Size = UDim2.new(1,-8,0,36); b.Position = UDim2.new(0,0,0,y); b.BackgroundColor3 = th.btn; b.TextColor3 = th.txt; b.Font = Enum.Font.GothamSemibold; b.TextSize = 13; b.Text = "   ТП → "..p.DisplayName.." (@"..p.Name..")"; b.TextXAlignment = Enum.TextXAlignment.Left; rnd(b, 8)
            b.MouseButton1Click:Connect(function() local mR = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart"); local tR = p.Character and p.Character:FindFirstChild("HumanoidRootPart"); if mR and tR then mR.CFrame = tR.CFrame + Vector3.new(0,3,0); notify("ТП к "..p.Name) end end); y += 42
        end
    end; plrScroll.CanvasSize = UDim2.new(0,0,0,y)
end
searchBox:GetPropertyChangedSignal("Text"):Connect(refreshPlayers); Plrs.PlayerAdded:Connect(refreshPlayers); Plrs.PlayerRemoving:Connect(refreshPlayers); refreshPlayers()

boxSpd.FocusLost:Connect(function() local n = tonumber(boxSpd.Text); if n then st.wSpd = math.max(0,n) end; boxSpd.Text = tostring(st.wSpd); saveConfig() end)
boxFly.FocusLost:Connect(function() local n = tonumber(boxFly.Text); if n then st.fSpd = math.max(1,n) end; boxFly.Text = tostring(st.fSpd); saveConfig() end)
boxJmp.FocusLost:Connect(function() local n = tonumber(boxJmp.Text); if n then st.jPwr = math.max(10,n) end; boxJmp.Text = tostring(st.jPwr); saveConfig() end)

local function applyWorldStates()
    if st.inst then for _,p in ipairs(workspace:GetDescendants()) do if p:IsA("ProximityPrompt") then p.HoldDuration = 0 end end end
    for _,p in ipairs(workspace:GetDescendants()) do if p:IsA("ProximityPrompt") then p.MaxActivationDistance = st.reach and 35 or 10 end end
    if st.fb then Lgt.Brightness = 2; Lgt.ClockTime = 14; Lgt.FogEnd = 1e5; Lgt.GlobalShadows = false end
    for _,o in ipairs(workspace:GetDescendants()) do if o.Name == "RL_HL" then o:Destroy() end end
    if st.esp then
        for _,p in ipairs(Plrs:GetPlayers()) do if p ~= lp and p.Character then local h = Instance.new("Highlight", p.Character); h.Name = "RL_HL"; h.FillColor = Color3.fromRGB(0,170,255); h.FillTransparency = 0.6 end end
        for _,pr in ipairs(workspace:GetDescendants()) do if pr:IsA("ProximityPrompt") and pr.Parent then local t = pr.Parent:IsA("Model") and pr.Parent or pr.Parent.Parent; if t and not t:FindFirstChild("RL_HL") and not Plrs:GetPlayerFromCharacter(t) then local h = Instance.new("Highlight", t); h.Name = "RL_HL"; h.FillColor = Color3.fromRGB(255,200,0); h.FillTransparency = 0.5 end end end
    end
end
applyWorldStates()

local function togMin() st.min = not st.min; mb.Text = st.min and "+" or "–"; TS:Create(fr, TweenInfo.new(0.22, Enum.EasingStyle.Quad), {Size = UDim2.new(0,390,0,st.min and 46 or 530)}):Play() end
local function togNc() st.noclip = not st.noclip; setNc(st.noclip); notify("NoClip: "..(st.noclip and "ВКЛ" or "ВЫКЛ")); if not st.noclip and lp.Character then for _,p in ipairs(lp.Character:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = true end end end end
local function togFl() st.fly = not st.fly; setFl(st.fly); notify("Полёт: "..(st.fly and "ВКЛ" or "ВЫКЛ")); if lp.Character and lp.Character:FindFirstChild("Humanoid") then lp.Character.Humanoid.PlatformStand = st.fly end end
local function togIj() st.infJ = not st.infJ; setIj(st.infJ); saveConfig(); notify("Беск. прыжок: "..(st.infJ and "ВКЛ" or "ВЫКЛ")) end
local function togCtp() st.ctp = not st.ctp; setCtp(st.ctp); saveConfig(); notify("Click TP: "..(st.ctp and "ВКЛ" or "ВЫКЛ")) end
local function togIn() st.inst = not st.inst; setIn(st.inst); applyWorldStates(); saveConfig(); notify("Быстрое E: "..(st.inst and "ВКЛ" or "ВЫКЛ")) end
local function togRch() st.reach = not st.reach; setRch(st.reach); applyWorldStates(); saveConfig(); notify("Дальность E: "..(st.reach and "ВКЛ" or "ВЫКЛ")) end
local function togFb() st.fb = not st.fb; setFb(st.fb); applyWorldStates(); saveConfig(); notify("Ночное зрение: "..(st.fb and "ВКЛ" or "ВЫКЛ")) end
local function togGd() st.god = not st.god; setGd(st.god); saveConfig(); notify("Стамина/Урон: "..(st.god and "ВКЛ" or "ВЫКЛ")) end
local function togAf() st.afk = not st.afk; setAf(st.afk); saveConfig(); notify("Анти-АФК: "..(st.afk and "ВКЛ" or "ВЫКЛ")) end
local function togEs() st.esp = not st.esp; setEs(st.esp); applyWorldStates(); saveConfig(); notify("ESP: "..(st.esp and "ВКЛ" or "ВЫКЛ")) end
local function savePt() local r = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart"); if r then st.savedCF = r.CFrame; notify("Точка сохранена!") end end
local function loadPt() local r = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart"); if r and st.savedCF then r.CFrame = st.savedCF; notify("Возврат на точку!") end end

mb.MouseButton1Click:Connect(togMin); bNc.MouseButton1Click:Connect(togNc); bFl.MouseButton1Click:Connect(togFl); bIj.MouseButton1Click:Connect(togIj); bCtp.MouseButton1Click:Connect(togCtp)
bIn.MouseButton1Click:Connect(togIn); bRch.MouseButton1Click:Connect(togRch); bFb.MouseButton1Click:Connect(togFb); bGd.MouseButton1Click:Connect(togGd); bAf.MouseButton1Click:Connect(togAf); bEs.MouseButton1Click:Connect(togEs)
bSave.MouseButton1Click:Connect(savePt); bLoad.MouseButton1Click:Connect(loadPt)
regSearch("NoClip", togNc); regSearch("Полёт", togFl); regSearch("Бесконечный прыжок", togIj); regSearch("Click TP", togCtp)
regSearch("Мгновенное E", togIn); regSearch("Дальность E", togRch); regSearch("ESP", togEs); regSearch("Ночное зрение", togFb)
regSearch("Стамина и Анти-урон", togGd); regSearch("Анти-АФК", togAf); regSearch("Сохранить точку", savePt); regSearch("Вернуться", loadPt)
regSearch("Сменить тему", function() st.thIdx = (st.thIdx % #themes) + 1; applyTheme() end); regSearch("Сохранить конфиг", function() saveConfig(); notify("Конфиг сохранён!") end)

gSearch:GetPropertyChangedSignal("Text"):Connect(function()
    local q = string.lower(gSearch.Text); local th = themes[st.thIdx]
    for _,c in ipairs(pSearch:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
    if q == "" then pSearch.Visible = false; tabBar.Visible = true; for i,pg in ipairs(pages) do pg.Visible = (i == curTab) end; return end
    tabBar.Visible = false; for _,pg in ipairs(pages) do pg.Visible = false end; pSearch.Visible = true; local y = 4
    for _,it in ipairs(allItems) do
        if string.find(string.lower(it.name), q) then
            local b = Instance.new("TextButton", pSearch); b.Size = UDim2.new(1,-24,0,38); b.Position = UDim2.new(0,12,0,y); b.BackgroundColor3 = th.btn; b.TextColor3 = th.txt; b.Font = Enum.Font.GothamSemibold; b.TextSize = 13; b.Text = "   ⚡ "..it.name; b.TextXAlignment = Enum.TextXAlignment.Left; rnd(b, 9); strk(b, th.acc, 1.2)
            b.MouseButton1Click:Connect(it.fn); y += 44
        end
    end
    pSearch.CanvasSize = UDim2.new(0,0,0,y)
end)

local bindActions = {nc=togNc, fl=togFl, ij=togIj, ctp=togCtp, inst=togIn, esp=togEs, save=savePt, load=loadPt, min=togMin}
UIS.InputBegan:Connect(function(i, gp)
    if listeningBind then
        if i.KeyCode ~= Enum.KeyCode.Unknown then
            if i.KeyCode == Enum.KeyCode.Backspace then binds[listeningBind] = nil; bindBtns[listeningBind].btn.Text = "Нет"
            else binds[listeningBind] = i.KeyCode; bindBtns[listeningBind].btn.Text = i.KeyCode.Name end
            listeningBind = nil; saveConfig(); notify("Бинд сохранён!")
        end
        return
    end
    if gp or i.KeyCode == Enum.KeyCode.Unknown then return end
    for id, key in pairs(binds) do if key == i.KeyCode and bindActions[id] then bindActions[id]() end end
end)

mouse.Button1Down:Connect(function() if st.ctp and UIS:IsKeyDown(Enum.KeyCode.LeftControl) and mouse.Target then local r = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart"); if r then r.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0,3,0)) end end end)
UIS.JumpRequest:Connect(function() if st.infJ and lp.Character and lp.Character:FindFirstChildOfClass("Humanoid") then lp.Character:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping) end end)
lp.Idled:Connect(function() if st.afk then VU:CaptureController(); VU:ClickButton2(Vector2.new()) end end)
PPS.PromptButtonHoldBegan:Connect(function(p) if st.inst and fireproximityprompt then fireproximityprompt(p) end end)
workspace.DescendantAdded:Connect(function(o) if o:IsA("ProximityPrompt") then if st.inst then o.HoldDuration = 0 end if st.reach then o.MaxActivationDistance = 35 end end end)

task.spawn(function() while task.wait(0.2) do if st.god and getgc then for _,v in ipairs(getgc(true)) do if type(v)=="table" then if type(rawget(v,"Stamina"))=="number" then v.Stamina=100 end if type(rawget(v,"stamina"))=="number" then v.stamina=100 end if type(rawget(v,"Energy"))=="number" then v.Energy=100 end end end end end end)

RS.Stepped:Connect(function()
    local c = lp.Character; if not c then return end
    if st.noclip then for _,p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") and p.CanCollide then p.CanCollide = false end end end
    local h, r = c:FindFirstChild("Humanoid"), c:FindFirstChild("HumanoidRootPart")
    if h then
        if st.jPwr ~= 50 then h.UseJumpPower = true; h.JumpPower = st.jPwr end
        if st.god then if h.Health < h.MaxHealth and h.Health > 0 then h.Health = h.MaxHealth end for _,obj in ipairs({lp,c,h}) do for a,val in pairs(obj:GetAttributes()) do if type(val)=="number" and string.find(string.lower(a),"stam") then obj:SetAttribute(a,100) end end end end
    end
    if st.god and r and r.Velocity.Y < -55 then r.Velocity = Vector3.new(r.Velocity.X,-20,r.Velocity.Z) end
end)

RS.Heartbeat:Connect(function(dt)
    local c = lp.Character; local r = c and c:FindFirstChild("HumanoidRootPart"); if not r then return end
    if st.fly then
        workspace.Gravity = 0
        local d = Vector3.zero
        if UIS:IsKeyDown(Enum.KeyCode.W) then d += cam.CFrame.LookVector end if UIS:IsKeyDown(Enum.KeyCode.S) then d -= cam.CFrame.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then d -= cam.CFrame.RightVector end if UIS:IsKeyDown(Enum.KeyCode.D) then d += cam.CFrame.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then d += Vector3.yAxis end if UIS:IsKeyDown(Enum.KeyCode.LeftShift) then d -= Vector3.yAxis end
        if d.Magnitude > 0 then d = d.Unit end
        r.AssemblyLinearVelocity = Vector3.zero; r.AssemblyAngularVelocity = Vector3.zero
        r.CFrame = CFrame.new(r.Position + d * st.fSpd * dt, r.Position + d * st.fSpd * dt + cam.CFrame.LookVector)
    else
        if workspace.Gravity == 0 then workspace.Gravity = 196.2 end
        if st.wSpd > 0 then
            local m = Vector3.zero
            if UIS:IsKeyDown(Enum.KeyCode.W) then m += Vector3.new(cam.CFrame.LookVector.X,0,cam.CFrame.LookVector.Z) end if UIS:IsKeyDown(Enum.KeyCode.S) then m -= Vector3.new(cam.CFrame.LookVector.X,0,cam.CFrame.LookVector.Z) end
            if UIS:IsKeyDown(Enum.KeyCode.A) then m -= Vector3.new(cam.CFrame.RightVector.X,0,cam.CFrame.RightVector.Z) end if UIS:IsKeyDown(Enum.KeyCode.D) then m += Vector3.new(cam.CFrame.RightVector.X,0,cam.CFrame.RightVector.Z) end
            if m.Magnitude > 0 then r.CFrame = r.CFrame + (m.Unit * st.wSpd * dt) end
        end
    end
end)
notify("Apex Hub v3.2 загружен!")
