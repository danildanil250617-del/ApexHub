local RS, UIS, PPS, VU, TS, HS, Plrs, Lgt = game:GetService("RunService"), game:GetService("UserInputService"), game:GetService("ProximityPromptService"), game:GetService("VirtualUser"), game:GetService("TweenService"), game:GetService("HttpService"), game:GetService("Players"), game:GetService("Lighting")
local lp, cam, mouse, cg = Plrs.LocalPlayer, workspace.CurrentCamera, Plrs.LocalPlayer:GetMouse(), game:GetService("CoreGui")
if cg:FindFirstChild("ApexHub") then cg.ApexHub:Destroy() end

local dbFile = "ApexHub_Profiles_v4.json"
local db = {auto="Default", list={Default={st={infJ=false,ctp=false,inst=false,reach=false,esp=false,fb=false,god=true,afk=true,fSpd=60,wSpd=0,jPwr=50,thIdx=1}, binds={nc="N",fl="F",ij="None",ctp="None",inst="None",esp="None",save="None",load="None",min="G"}}}}

if isfile and readfile and isfile(dbFile) then
    pcall(function() local d = HS:JSONDecode(readfile(dbFile)); if d and d.list then db = d end end)
end

local function flushDB() if writefile then pcall(function() writefile(dbFile, HS:JSONEncode(db)) end) end end

local st = {noclip=false, fly=false, inst=false, afk=false, esp=false, god=false, infJ=false, ctp=false, fb=false, reach=false, min=false, fSpd=60, wSpd=0, jPwr=50, savedCF=nil, thIdx=1}
local binds = {nc=Enum.KeyCode.N, fl=Enum.KeyCode.F, ij=nil, ctp=nil, inst=nil, esp=nil, save=nil, load=nil, min=Enum.KeyCode.G}
local activeCfg = db.auto or "Default"

local function unpackProfile(name)
    local p = db.list[name]; if not p then return false end
    if p.st then for k,v in pairs(p.st) do if k~="fly" and k~="noclip" and k~="min" then st[k] = v end end end
    if p.binds then for k,v in pairs(p.binds) do binds[k] = (v ~= "None" and Enum.KeyCode[v]) or nil end end
    activeCfg = name; return true
end
unpackProfile(activeCfg)

local function packProfile(name)
    local bSave, sSave = {}, {}
    for k,v in pairs(binds) do bSave[k] = v and v.Name or "None" end
    for k,v in pairs(st) do if k~="savedCF" and k~="fly" and k~="noclip" and k~="min" then sSave[k] = v end end
    db.list[name] = {st=sSave, binds=bSave}; activeCfg = name; flushDB()
end

local themes = {
    {name="Obsidian Blue", bg=Color3.fromRGB(13,14,19), side=Color3.fromRGB(18,20,27), card=Color3.fromRGB(23,26,35), txt=Color3.fromRGB(238,242,255), sub=Color3.fromRGB(135,145,170), acc=Color3.fromRGB(65,135,255), acc2=Color3.fromRGB(115,85,255)},
    {name="Crimson Dark", bg=Color3.fromRGB(17,12,14), side=Color3.fromRGB(24,16,19), card=Color3.fromRGB(32,20,24), txt=Color3.fromRGB(255,235,240), sub=Color3.fromRGB(170,130,140), acc=Color3.fromRGB(240,55,85), acc2=Color3.fromRGB(255,115,65)},
    {name="Emerald Matrix", bg=Color3.fromRGB(12,18,16), side=Color3.fromRGB(16,25,22), card=Color3.fromRGB(21,33,29), txt=Color3.fromRGB(230,255,245), sub=Color3.fromRGB(125,165,150), acc=Color3.fromRGB(40,210,135), acc2=Color3.fromRGB(45,180,215)},
    {name="Arctic Light", bg=Color3.fromRGB(236,240,248), side=Color3.fromRGB(224,230,242), card=Color3.fromRGB(248,250,255), txt=Color3.fromRGB(22,26,36), sub=Color3.fromRGB(105,115,135), acc=Color3.fromRGB(50,115,240), acc2=Color3.fromRGB(110,75,235)}
}

local function rnd(o, r) local c = Instance.new("UICorner", o); c.CornerRadius = UDim.new(0, r or 10) end
local function strk(o, col, th) local s = Instance.new("UIStroke", o); s.Color = col; s.Thickness = th or 1.2; s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; return s end
local function grad(o, c1, c2) local g = Instance.new("UIGradient", o); g.Color = ColorSequence.new(c1, c2); return g end
local curTh = themes[st.thIdx] or themes[1]
local sg = Instance.new("ScreenGui", cg); sg.Name = "ApexHub"; sg.ResetOnSpawn = false
local fr = Instance.new("Frame", sg); fr.Size = UDim2.new(0,530,0,415); fr.Position = UDim2.new(0.5,-265,0.5,-207); fr.BackgroundColor3 = curTh.bg; fr.ClipsDescendants = true; fr.Active = true; fr.Draggable = true
rnd(fr, 14); local mainStrk = strk(fr, curTh.acc, 1.8)

local side = Instance.new("Frame", fr); side.Size = UDim2.new(0,148,1,0); side.BackgroundColor3 = curTh.side; side.BorderSizePixel = 0; rnd(side, 14)
local logo = Instance.new("TextLabel", side); logo.Size = UDim2.new(1,-16,0,28); logo.Position = UDim2.new(0,14,0,14); logo.BackgroundTransparency = 1; logo.TextColor3 = curTh.txt; logo.Font = Enum.Font.GothamBlack; logo.TextSize = 16; logo.Text = "▲ APEX HUB"; logo.TextXAlignment = Enum.TextXAlignment.Left
local ver = Instance.new("TextLabel", side); ver.Size = UDim2.new(1,-16,0,16); ver.Position = UDim2.new(0,14,0,38); ver.BackgroundTransparency = 1; ver.TextColor3 = curTh.acc; ver.Font = Enum.Font.GothamBold; ver.TextSize = 11; ver.Text = "v4.0 • ROOFLINE"; ver.TextXAlignment = Enum.TextXAlignment.Left

local topBar = Instance.new("Frame", fr); topBar.Size = UDim2.new(1,-164,0,40); topBar.Position = UDim2.new(0,156,0,10); topBar.BackgroundColor3 = curTh.card; rnd(topBar, 10); local topStrk = strk(topBar, Color3.fromRGB(45,50,68), 1)
local gSearch = Instance.new("TextBox", topBar); gSearch.Size = UDim2.new(1,-46,1,0); gSearch.Position = UDim2.new(0,12,0,0); gSearch.BackgroundTransparency = 1; gSearch.TextColor3 = curTh.txt; gSearch.PlaceholderText = "Быстрый поиск по всем функциям..."; gSearch.PlaceholderColor3 = curTh.sub; gSearch.Font = Enum.Font.GothamSemibold; gSearch.TextSize = 13; gSearch.Text = ""; gSearch.TextXAlignment = Enum.TextXAlignment.Left
local mb = Instance.new("TextButton", topBar); mb.Size = UDim2.new(0,28,0,28); mb.Position = UDim2.new(1,-34,0,6); mb.BackgroundColor3 = curTh.side; mb.TextColor3 = curTh.txt; mb.Font = Enum.Font.GothamBold; mb.TextSize = 16; mb.Text = "–"; rnd(mb, 7)

local pages, navBtns, curTab = {}, {}, 1
local function mkNav(title, icon, idx)
    local p = Instance.new("ScrollingFrame", fr); p.Size = UDim2.new(1,-164,1,-64); p.Position = UDim2.new(0,156,0,58); p.BackgroundTransparency = 1; p.ScrollBarThickness = 3; p.Visible = (idx==1); p.CanvasSize = UDim2.new(0,0,0,0); pages[idx] = p
    local b = Instance.new("TextButton", side); b.Size = UDim2.new(1,-18,0,38); b.Position = UDim2.new(0,9,0,68 + (idx-1)*44); b.BackgroundColor3 = idx==1 and curTh.acc or curTh.side; b.TextColor3 = idx==1 and Color3.new(1,1,1) or curTh.sub; b.Font = Enum.Font.GothamBold; b.TextSize = 12; b.Text = "  "..icon.."  "..title; b.TextXAlignment = Enum.TextXAlignment.Left; rnd(b, 9); navBtns[idx] = b
    b.MouseButton1Click:Connect(function()
        curTab = idx; gSearch.Text = ""; local th = themes[st.thIdx]
        for i,pg in ipairs(pages) do pg.Visible = (i==idx); navBtns[i].BackgroundColor3 = (i==idx) and th.acc or th.side; navBtns[i].TextColor3 = (i==idx) and Color3.new(1,1,1) or th.sub end
    end)
    return p
end

local pMove = mkNav("Движение", "⚡", 1)
local pWorld = mkNav("Мир и Темы", "🌍", 2)
local pPlr = mkNav("Игроки", "👥", 3)
local pBinds = mkNav("Бинды", "⌨", 4)
local pCfgs = mkNav("Конфиги", "💾", 5)

local pSearch = Instance.new("ScrollingFrame", fr); pSearch.Size = UDim2.new(1,-164,1,-64); pSearch.Position = UDim2.new(0,156,0,58); pSearch.BackgroundTransparency = 1; pSearch.ScrollBarThickness = 3; pSearch.Visible = false
local themedCards, themedInputs, toggleUpdaters, allItems = {}, {}, {}, {}
local function regSearch(title, fn) table.insert(allItems, {name=title, fn=fn}) end

local function mkToggle(parent, id, title, desc, y, acc, initVal)
    local card = Instance.new("TextButton", parent); card.Size = UDim2.new(1,-8,0,48); card.Position = UDim2.new(0,0,0,y); card.BackgroundColor3 = curTh.card; card.Text = ""; rnd(card, 10)
    local s = strk(card, initVal and acc or Color3.fromRGB(45,50,68), 1.2)
    local t1 = Instance.new("TextLabel", card); t1.Size = UDim2.new(1,-70,0,22); t1.Position = UDim2.new(0,14,0,5); t1.BackgroundTransparency = 1; t1.TextColor3 = curTh.txt; t1.Font = Enum.Font.GothamBold; t1.TextSize = 13; t1.Text = title; t1.TextXAlignment = Enum.TextXAlignment.Left
    local t2 = Instance.new("TextLabel", card); t2.Size = UDim2.new(1,-70,0,16); t2.Position = UDim2.new(0,14,0,26); t2.BackgroundTransparency = 1; t2.TextColor3 = curTh.sub; t2.Font = Enum.Font.GothamSemibold; t2.TextSize = 11; t2.Text = desc; t2.TextXAlignment = Enum.TextXAlignment.Left
    local pill = Instance.new("Frame", card); pill.Size = UDim2.new(0,42,0,22); pill.Position = UDim2.new(1,-54,0.5,-11); pill.BackgroundColor3 = initVal and acc or Color3.fromRGB(52,58,76); rnd(pill, 12)
    local knob = Instance.new("Frame", pill); knob.Size = UDim2.new(0,16,0,16); knob.Position = initVal and UDim2.new(1,-19,0.5,-8) or UDim2.new(0,3,0.5,-8); knob.BackgroundColor3 = Color3.new(1,1,1); rnd(knob, 10)
    local state = initVal or false
    local function setFn(on)
        state = on; local th = themes[st.thIdx]
        TS:Create(pill, TweenInfo.new(0.18), {BackgroundColor3 = on and acc or Color3.fromRGB(52,58,76)}):Play()
        TS:Create(knob, TweenInfo.new(0.18), {Position = on and UDim2.new(1,-19,0.5,-8) or UDim2.new(0,3,0.5,-8)}):Play()
        s.Color = on and acc or Color3.fromRGB(45,50,68)
    end
    table.insert(themedCards, {card=card, t1=t1, t2=t2, strk=s, getState=function() return state end, acc=acc})
    if id then toggleUpdaters[id] = setFn end
    return setFn, card
end

local function mkInput(parent, title, defVal, y)
    local row = Instance.new("Frame", parent); row.Size = UDim2.new(1,-8,0,42); row.Position = UDim2.new(0,0,0,y); row.BackgroundColor3 = curTh.card; rnd(row, 10); local s = strk(row, Color3.fromRGB(45,50,68), 1.2)
    local l = Instance.new("TextLabel", row); l.Size = UDim2.new(1,-105,1,0); l.Position = UDim2.new(0,14,0,0); l.BackgroundTransparency = 1; l.TextColor3 = curTh.txt; l.Font = Enum.Font.GothamBold; l.TextSize = 13; l.Text = title; l.TextXAlignment = Enum.TextXAlignment.Left
    local box = Instance.new("TextBox", row); box.Size = UDim2.new(0,80,0,28); box.Position = UDim2.new(1,-90,0.5,-14); box.BackgroundColor3 = curTh.bg; box.TextColor3 = curTh.acc; box.Font = Enum.Font.GothamBold; box.TextSize = 13; box.Text = tostring(defVal); box.ClearTextOnFocus = false; rnd(box, 7); strk(box, Color3.fromRGB(58,66,88), 1.2)
    table.insert(themedInputs, {row=row, lbl=l, box=box, strk=s}); return box
end

local setNc, bNc = mkToggle(pMove, "nc", "NoClip (Сквозь стены)", "Отключает коллизию персонажа", 0, Color3.fromRGB(55,215,130), false)
local setFl, bFl = mkToggle(pMove, "fl", "Полёт (Fly)", "Зависание в воздухе без гравитации", 54, Color3.fromRGB(65,165,255), false)
local setIj, bIj = mkToggle(pMove, "ij", "Бесконечный прыжок", "Прыжки в воздухе по нажатию Space", 108, Color3.fromRGB(70,215,205), st.infJ)
local setCtp, bCtp = mkToggle(pMove, "ctp", "Click TP (Ctrl + ЛКМ)", "Мгновенный телепорт в точку клика", 162, Color3.fromRGB(125,135,255), st.ctp)
local boxSpd = mkInput(pMove, "Ускорение бега (CFrame):", st.wSpd, 216)
local boxFly = mkInput(pMove, "Скорость полёта:", st.fSpd, 264)
local boxJmp = mkInput(pMove, "Высота прыжка:", st.jPwr, 312)
pMove.CanvasSize = UDim2.new(0,0,0,362)

local setIn, bIn = mkToggle(pWorld, "inst", "Мгновенное [E]", "Убирает задержку удержания кнопок", 0, Color3.fromRGB(245,165,65), st.inst)
local setRch, bRch = mkToggle(pWorld, "reach", "Дальность [E] (Reach)", "Открытие дверей и лута издалека", 54, Color3.fromRGB(255,125,85), st.reach)
local setEs, bEs = mkToggle(pWorld, "esp", "ESP (Лут и Игроки)", "Подсветка игроков и ящиков сквозь стены", 108, Color3.fromRGB(250,210,70), st.esp)
local setFb, bFb = mkToggle(pWorld, "fb", "Ночное зрение (FullBright)", "Максимальная яркость в темноте", 162, Color3.fromRGB(115,195,255), st.fb)
local setGd, bGd = mkToggle(pWorld, "god", "Стамина и Анти-урон", "Бесконечный бег и защита от падений", 216, Color3.fromRGB(240,80,105), st.god)
local setAf, bAf = mkToggle(pWorld, "afk", "Анти-АФК защита", "Защита от кика за 20 минут бездействия", 270, Color3.fromRGB(175,110,250), st.afk)

local bSave = Instance.new("TextButton", pWorld); bSave.Size = UDim2.new(0.32,-4,0,36); bSave.Position = UDim2.new(0,0,0,326); bSave.BackgroundColor3 = Color3.fromRGB(35,140,95); bSave.TextColor3 = Color3.new(1,1,1); bSave.Font = Enum.Font.GothamBold; bSave.TextSize = 12; bSave.Text = "Сохр. точку"; rnd(bSave, 9)
local bLoad = Instance.new("TextButton", pWorld); bLoad.Size = UDim2.new(0.32,-4,0,36); bLoad.Position = UDim2.new(0.33,0,0,326); bLoad.BackgroundColor3 = Color3.fromRGB(45,115,220); bLoad.TextColor3 = Color3.new(1,1,1); bLoad.Font = Enum.Font.GothamBold; bLoad.TextSize = 12; bLoad.Text = "Вернуться"; rnd(bLoad, 9)
local bTheme = Instance.new("TextButton", pWorld); bTheme.Size = UDim2.new(0.33,-6,0,36); bTheme.Position = UDim2.new(0.66,0,0,326); bTheme.BackgroundColor3 = curTh.acc; bTheme.TextColor3 = Color3.new(1,1,1); bTheme.Font = Enum.Font.GothamBold; bTheme.TextSize = 11; bTheme.Text = "Сменить тему"; rnd(bTheme, 9)
pWorld.CanvasSize = UDim2.new(0,0,0,372)
local searchBox = Instance.new("TextBox", pPlr); searchBox.Size = UDim2.new(1,-8,0,38); searchBox.Position = UDim2.new(0,0,0,0); searchBox.BackgroundColor3 = curTh.card; searchBox.TextColor3 = curTh.txt; searchBox.PlaceholderText = "Введите ник игрока для телепорта..."; searchBox.PlaceholderColor3 = curTh.sub; searchBox.Font = Enum.Font.GothamSemibold; searchBox.TextSize = 13; searchBox.Text = ""; rnd(searchBox, 9); strk(searchBox, Color3.fromRGB(55,62,82), 1.2)
local plrScroll = Instance.new("ScrollingFrame", pPlr); plrScroll.Size = UDim2.new(1,-8,1,-46); plrScroll.Position = UDim2.new(0,0,0,46); plrScroll.BackgroundTransparency = 1; plrScroll.ScrollBarThickness = 3; plrScroll.CanvasSize = UDim2.new(0,0,0,0)

local bindRows = {
    {id="nc", name="NoClip (Сквозь стены)"}, {id="fl", name="Полёт (Fly)"}, {id="ij", name="Бесконечный прыжок"},
    {id="ctp", name="Click TP (Ctrl + ЛКМ)"}, {id="inst", name="Мгновенное [E]"}, {id="esp", name="ESP (Лут и Игроки)"},
    {id="save", name="Сохранить точку"}, {id="load", name="Вернуться на точку"}, {id="min", name="Скрыть / Показать меню"}
}
for i,info in ipairs(bindRows) do
    local y = (i-1)*42
    local row = Instance.new("Frame", pBinds); row.Size = UDim2.new(1,-8,0,36); row.Position = UDim2.new(0,0,0,y); row.BackgroundColor3 = curTh.card; rnd(row, 8); local s = strk(row, Color3.fromRGB(45,50,68), 1)
    local l = Instance.new("TextLabel", row); l.Size = UDim2.new(1,-105,1,0); l.Position = UDim2.new(0,12,0,0); l.BackgroundTransparency = 1; l.TextColor3 = curTh.txt; l.Font = Enum.Font.GothamSemibold; l.TextSize = 13; l.Text = info.name; l.TextXAlignment = Enum.TextXAlignment.Left
    local b = Instance.new("TextButton", row); b.Size = UDim2.new(0,88,0,26); b.Position = UDim2.new(1,-94,0.5,-13); b.BackgroundColor3 = curTh.bg; b.TextColor3 = curTh.acc; b.Font = Enum.Font.GothamBold; b.TextSize = 12; b.Text = binds[info.id] and binds[info.id].Name or "Нет"; rnd(b, 6); strk(b, Color3.fromRGB(58,66,88), 1)
    bindBtns[info.id] = {btn=b, row=row, lbl=l, strk=s}
    b.MouseButton1Click:Connect(function() listeningBind = info.id; b.Text = "Нажми..." end)
end
pBinds.CanvasSize = UDim2.new(0,0,0,#bindRows*42)

local cfgInput = Instance.new("TextBox", pCfgs); cfgInput.Size = UDim2.new(1,-112,0,38); cfgInput.Position = UDim2.new(0,0,0,0); cfgInput.BackgroundColor3 = curTh.card; cfgInput.TextColor3 = curTh.txt; cfgInput.PlaceholderText = "Название нового конфига..."; cfgInput.PlaceholderColor3 = curTh.sub; cfgInput.Font = Enum.Font.GothamSemibold; cfgInput.TextSize = 13; cfgInput.Text = ""; rnd(cfgInput, 9); strk(cfgInput, Color3.fromRGB(55,62,82), 1.2)
local bCreateCfg = Instance.new("TextButton", pCfgs); bCreateCfg.Size = UDim2.new(0,98,0,38); bCreateCfg.Position = UDim2.new(1,-104,0,0); bCreateCfg.BackgroundColor3 = curTh.acc; bCreateCfg.TextColor3 = Color3.new(1,1,1); bCreateCfg.Font = Enum.Font.GothamBold; bCreateCfg.TextSize = 12; bCreateCfg.Text = "+ Создать"; rnd(bCreateCfg, 9)
local cfgScroll = Instance.new("ScrollingFrame", pCfgs); cfgScroll.Size = UDim2.new(1,-8,1,-46); cfgScroll.Position = UDim2.new(0,0,0,46); cfgScroll.BackgroundTransparency = 1; cfgScroll.ScrollBarThickness = 3; cfgScroll.CanvasSize = UDim2.new(0,0,0,0)

local function notify(msg)
    local th = themes[st.thIdx]; local n = Instance.new("Frame", sg); n.Size = UDim2.new(0,260,0,46); n.Position = UDim2.new(1,10,1,-60); n.BackgroundColor3 = th.card; rnd(n, 10); strk(n, th.acc, 1.8)
    local l = Instance.new("TextLabel", n); l.Size = UDim2.new(1,-20,1,0); l.Position = UDim2.new(0,10,0,0); l.BackgroundTransparency = 1; l.TextColor3 = th.txt; l.Font = Enum.Font.GothamBold; l.TextSize = 12; l.Text = "▲ "..msg; l.TextXAlignment = Enum.TextXAlignment.Left
    TS:Create(n, TweenInfo.new(0.28, Enum.EasingStyle.Back), {Position = UDim2.new(1,-275,1,-60)}):Play()
    task.delay(2.8, function() TS:Create(n, TweenInfo.new(0.28), {Position = UDim2.new(1,10,1,-60)}):Play(); task.wait(0.3); n:Destroy() end)
end

local refreshConfigs
local function applyTheme(silent)
    local th = themes[st.thIdx]; fr.BackgroundColor3 = th.bg; mainStrk.Color = th.acc; side.BackgroundColor3 = th.side; logo.TextColor3 = th.txt; ver.TextColor3 = th.acc
    topBar.BackgroundColor3 = th.card; gSearch.BackgroundColor3 = th.card; gSearch.TextColor3 = th.txt; mb.BackgroundColor3 = th.side; mb.TextColor3 = th.txt
    searchBox.BackgroundColor3 = th.card; searchBox.TextColor3 = th.txt; cfgInput.BackgroundColor3 = th.card; cfgInput.TextColor3 = th.txt
    bTheme.BackgroundColor3 = th.acc; bCreateCfg.BackgroundColor3 = th.acc
    for i,nb in ipairs(navBtns) do nb.BackgroundColor3 = (i==curTab) and th.acc or th.side; nb.TextColor3 = (i==curTab) and Color3.new(1,1,1) or th.sub end
    for _,c in ipairs(themedCards) do c.card.BackgroundColor3 = th.card; c.t1.TextColor3 = th.txt; c.t2.TextColor3 = th.sub; c.strk.Color = c.getState() and c.acc or Color3.fromRGB(45,50,68) end
    for _,inp in ipairs(themedInputs) do inp.row.BackgroundColor3 = th.card; inp.lbl.TextColor3 = th.txt; inp.box.BackgroundColor3 = th.bg; inp.box.TextColor3 = th.acc end
    for _,bb in pairs(bindBtns) do bb.row.BackgroundColor3 = th.card; bb.lbl.TextColor3 = th.txt; bb.btn.BackgroundColor3 = th.bg; bb.btn.TextColor3 = th.acc end
    if refreshConfigs then refreshConfigs() end
    if not silent then notify("Тема: " .. th.name) end
end
regSearch("Сменить тему", function() st.thIdx = (st.thIdx % #themes) + 1; packProfile(activeCfg); applyTheme() end)

gSearch:GetPropertyChangedSignal("Text"):Connect(function()
    local q = string.lower(gSearch.Text); local th = themes[st.thIdx]
    for _,c in ipairs(pSearch:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
    if q == "" then pSearch.Visible = false; for i,pg in ipairs(pages) do pg.Visible = (i == curTab) end; return end
    for _,pg in ipairs(pages) do pg.Visible = false end; pSearch.Visible = true; local y = 0
    for _,it in ipairs(allItems) do
        if string.find(string.lower(it.name), q) then
            local b = Instance.new("TextButton", pSearch); b.Size = UDim2.new(1,-8,0,38); b.Position = UDim2.new(0,0,0,y); b.BackgroundColor3 = th.card; b.TextColor3 = th.txt; b.Font = Enum.Font.GothamSemibold; b.TextSize = 13; b.Text = "   ⚡ "..it.name; b.TextXAlignment = Enum.TextXAlignment.Left; rnd(b, 9); strk(b, th.acc, 1.2)
            b.MouseButton1Click:Connect(it.fn); y += 44
        end
    end; pSearch.CanvasSize = UDim2.new(0,0,0,y)
end)

local bindActions = {nc=togNc, fl=togFl, ij=togIj, ctp=togCtp, inst=togIn, esp=togEs, save=savePt, load=loadPt, min=togMin}
UIS.InputBegan:Connect(function(i, gp)
    if listeningBind then
        if i.KeyCode ~= Enum.KeyCode.Unknown then
            if i.KeyCode == Enum.KeyCode.Backspace then binds[listeningBind] = nil; bindBtns[listeningBind].btn.Text = "Нет"
            else binds[listeningBind] = i.KeyCode; bindBtns[listeningBind].btn.Text = i.KeyCode.Name end
            listeningBind = nil; packProfile(activeCfg); notify("Бинд сохранён!")
        end; return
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
notify("Apex Hub v4.0 • Конфиг: "..activeCfg)
